extends SceneTree
## Prompt 19.51 gate PARTIAL naming
## VERIFY-41.02-19-51-lifecycle (template 70.36).
## Each condition class through recovery,
## impairment, relapse and death, interrupting
## treatment mid-step; terminal reversal, residue
## survival and part-done negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"patient_lifecycle_transitions.gd")
	var rows: Array = O.census()
	if rows.size() != 474:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "condition_class",
				"patient_state", "transition",
				"predecessor", "successor",
				"entry_guard", "exit_guard",
				"reversibility", "interrupted_fate",
				"residue_ledger",
				"queued_treatment_supplies",
				"treatment_step", "save_load_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	if O.HAZARDS.size() != 3:
		fails += 1
		print("FAIL hazards")

	# Wound: onset -> diagnose -> treat, interrupt
	# mid-step (supply consumed, part-done left,
	# still queued), resume, complete, recover;
	# scar and history survive recovery.
	var p: Dictionary = O.new_patient(1, "wound")
	for t in ["onset", "diagnose", "begin_treatment"]:
		var r: Dictionary = O.apply(p, t)
		if not r["ok"]:
			fails += 1
			print("FAIL wound ", t, " ", r)
		p = r["patient"]
	var ri: Dictionary = O.interrupt(p, "dressing",
		"mid_step", "abandon")
	if not ri["ok"]:
		fails += 1
		print("FAIL interrupt ", ri)
	p = ri["patient"]
	if int(p["supply_consumed"]) != 1 or \
			str(p["part_done"]) != "half_done_dressing" or \
			not ("part_done_dressing" in p["residue"]):
		fails += 1
		print("FAIL part-done ", p)
	# Abandonment cleared queue, part-done persists;
	# completing now still leaves residue.
	var rc: Dictionary = O.apply(p,
		"complete_treatment")
	p = rc["patient"]
	var rr: Dictionary = O.apply(p, "recover")
	if not rr["ok"]:
		fails += 1
		print("FAIL recover ", rr)
	p = rr["patient"]
	if not ("scar" in p["residue"]) or \
			not ("medical_history" in p["residue"]) or \
			int(p["supply_consumed"]) < 1:
		fails += 1
		print("FAIL residue after recovery ", p)

	# Relapse needs its trigger; with it, residue
	# and history are not reset to onset.
	var no_trig: Dictionary = O.apply(p, "relapse")
	if no_trig["ok"]:
		fails += 1
		print("FAIL relapse without trigger")
	var rel: Dictionary = O.apply(p, "relapse",
		{"relapse_trigger": true})
	if not rel["ok"] or \
			not ("scar" in rel["patient"]["residue"]) or \
			int(rel["patient"]["episodes"]) != 2:
		fails += 1
		print("FAIL relapse ", rel)

	# Permanent loss: recover impossible, impair is
	# resting, reversal refused, relapse refused.
	var q: Dictionary = O.new_patient(2,
		"permanent_loss")
	for t in ["onset", "diagnose", "begin_treatment",
			"complete_treatment"]:
		q = O.apply(q, t)["patient"]
	if O.apply(q, "recover")["ok"]:
		fails += 1
		print("FAIL permanent_loss recovered")
	q = O.apply(q, "impair")["patient"]
	if not ("missing_part" in q["residue"]) or \
			not ("crutch_dependence" in q["residue"]):
		fails += 1
		print("FAIL impairment residue ", q)
	if O.reverse_attempt(q, "healthy")["ok"]:
		fails += 1
		print("FAIL amputation reversed")
	if O.apply(q, "relapse",
			{"relapse_trigger": true})["ok"]:
		fails += 1
		print("FAIL permanent_loss relapsed")

	# Death absorbing; corpse handover once; queued
	# treatment cancels, claims release.
	var d: Dictionary = O.new_patient(3, "infection")
	for t in ["onset", "diagnose", "begin_treatment"]:
		d = O.apply(d, t)["patient"]
	d = O.apply(d, "die")["patient"]
	if str(d["list_presence"]) != "corpse" or \
			not d["queued_steps"].is_empty() or \
			int(d["supply_claimed"]) != 0:
		fails += 1
		print("FAIL death residue ", d)
	if O.apply(d, "diagnose")["ok"] or \
			O.reverse_attempt(d, "healthy")["ok"]:
		fails += 1
		print("FAIL death reversed")
	d = O.apply(d, "corpse_handover")["patient"]
	if O.apply(d, "corpse_handover")["ok"]:
		fails += 1
		print("FAIL double handover")

	# Before-commit interruption consumes nothing;
	# after-commit cannot unapply.
	var b: Dictionary = O.new_patient(4, "fracture")
	for t in ["onset", "diagnose", "begin_treatment"]:
		b = O.apply(b, t)["patient"]
	var rb: Dictionary = O.interrupt(b, "bone_setting",
		"before_commit", "resume")
	if int(rb["patient"]["supply_consumed"]) != 0:
		fails += 1
		print("FAIL before_commit consumed")
	var ra: Dictionary = O.interrupt(b, "bone_setting",
		"after_commit", "abandon")
	if int(ra["patient"]["supply_consumed"]) != 1:
		fails += 1
		print("FAIL after_commit ", ra)

	# Refused transition changes nothing.
	var h: Dictionary = O.new_patient(5, "illness")
	var refused: Dictionary = O.apply(h, "recover")
	if refused["ok"] or \
			JSON.stringify(refused["patient"]) != \
			JSON.stringify(h):
		fails += 1
		print("FAIL refusal mutated")

	# Save/load preserves state, part-done, residue.
	var saved: Dictionary = O.save_state(p)
	var loaded: Dictionary = O.load_state(saved)
	if JSON.stringify(O.save_state(loaded)) != JSON.stringify(saved):
		fails += 1
		print("FAIL save/load")

	print("verify_prompt_19_51_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size(),
		" impossible=", impossible)
	quit(1 if fails > 0 else 0)
