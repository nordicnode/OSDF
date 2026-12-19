extends SceneTree
## Prompt 19.50 gate PARTIAL naming
## VERIFY-41.01-19-50-lifecycle (template 70.36).
## Every state/transition/interruption, terminal
## reversal attempts, residue survival, part-done
## negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"livestock_lifecycle_state_machine.gd")
	var rows: Array = O.census()
	if rows.size() != 248:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "animal_state",
				"transition", "predecessor",
				"successor", "entry_guard",
				"exit_guard", "reversibility",
				"interrupted_fate", "residue_ledger",
				"pending_orders_claims",
				"training_level_decay",
				"save_load_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	# 6 committed-interrupt impossibles plus
	# state/transition guard impossibles.
	if impossible <= 6:
		fails += 1
		print("FAIL impossible ", impossible)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")
	# Birth -> growth guard -> adult.
	var a: Dictionary = O.new_animal(1, "male")
	a = O.apply(a, "birth")["animal"]
	if str(a["state"]) != "juvenile":
		fails += 1
		print("FAIL birth")
	if bool(O.apply(a, "growth").get("ok", true)):
		fails += 1
		print("FAIL early growth admitted")
	a = O.apply(a, "growth",
		{"age_ready": true})["animal"]
	# Train twice, decay once: level 1, still trained;
	# decay again: level 0, back to adult (reversible).
	a = O.apply(a, "train")["animal"]
	a = O.apply(a, "train")["animal"]
	if int(a["training_level"]) != 2:
		fails += 1
		print("FAIL train level")
	a = O.apply(a, "training_decay",
		{"decay_ready": true})["animal"]
	if int(a["training_level"]) != 1 or \
			str(a["state"]) != "trained":
		fails += 1
		print("FAIL decay step")
	a = O.apply(a, "training_decay",
		{"decay_ready": true})["animal"]
	if int(a["training_level"]) != 0 or \
			str(a["state"]) != "adult":
		fails += 1
		print("FAIL decay floor")
	# Cage/pasture/mark reverse only by guards.
	a = O.apply(a, "cage")["animal"]
	if bool(O.apply(a, "pasture").get("ok", true)):
		fails += 1
		print("FAIL caged pasture admitted")
	a = O.apply(a, "cage_release")["animal"]
	a = O.apply(a, "pasture")["animal"]
	a = O.apply(a, "pasture_remove")["animal"]
	a = O.apply(a, "mark")["animal"]
	a = O.apply(a, "unmark")["animal"]
	if str(a["state"]) != "adult":
		fails += 1
		print("FAIL reversible cycle")
	# Interrupted gelding mid-session, cancelled:
	# part-done stands, fertility lost, not gelded,
	# never whole; resume completes to gelded.
	var g: Dictionary = O.new_animal(2, "male")
	g = O.apply(g, "arrival")["animal"]
	var gi: Dictionary = O.interrupt(g, "geld",
		"mid_session", "cancel")
	g = gi["animal"]
	if str(g["part_done"]) != "gelding_part_done" or \
			bool(g["fertile"]) or \
			str(g["state"]) == "gelded" or \
			bool(gi["whole"]):
		fails += 1
		print("FAIL geld part-done")
	g = O.interrupt(g, "geld", "mid_session",
		"resume")["animal"]
	if str(g["state"]) != "gelded" or \
			bool(g["fertile"]):
		fails += 1
		print("FAIL geld resume")
	if bool(O.reverse_attempt(g,
			"fertility").get("ok", true)):
		fails += 1
		print("FAIL fertility reversed")
	# Female and pet gelding refused.
	var f: Dictionary = O.new_animal(3, "female")
	f = O.apply(f, "arrival")["animal"]
	if bool(O.apply(f, "geld").get("ok", true)):
		fails += 1
		print("FAIL female gelded")
	f["orders"] = ["slaughter", "geld", "train"]
	f = O.apply(f, "adopt")["animal"]
	if f["orders"] != ["train"]:
		fails += 1
		print("FAIL adoption orders ", f["orders"])
	if bool(O.apply(f, "slaughter").get("ok", true)):
		fails += 1
		print("FAIL pet slaughtered")
	# Interrupted slaughter abandoned: wounded, alive,
	# not whole, not slaughtered; resume completes.
	var s: Dictionary = O.new_animal(4, "female")
	s = O.apply(s, "arrival")["animal"]
	s["claims"] = ["claim:7"]
	s = O.apply(s, "mark")["animal"]
	var si: Dictionary = O.interrupt(s, "slaughter",
		"mid_session", "abandon")
	s = si["animal"]
	if str(s["part_done"]) != "wounded_part_done" or \
			str(s["state"]) == "slaughtered" or \
			bool(si["whole"]):
		fails += 1
		print("FAIL slaughter part-done")
	s = O.interrupt(s, "slaughter", "mid_session",
		"resume")["animal"]
	if str(s["state"]) != "slaughtered" or \
			"corpse" not in s["residue"] or \
			s["claims"] != ["claim:7"]:
		fails += 1
		print("FAIL slaughter residue/claims")
	if bool(O.reverse_attempt(s,
			"life").get("ok", true)):
		fails += 1
		print("FAIL slaughter reversed")
	# Butchery exactly once; claims clear at commit.
	s = O.apply(s, "butcher")["animal"]
	if "parts" not in s["residue"] or \
			"corpse" in s["residue"] or \
			not (s["claims"] as Array).is_empty():
		fails += 1
		print("FAIL butchery residue")
	if bool(O.apply(s, "butcher").get("ok", true)):
		fails += 1
		print("FAIL butchery duplicated")
	# Decay guard, then bones/history persist.
	if bool(O.apply(s, "decay").get("ok", true)):
		fails += 1
		print("FAIL early decay admitted")
	s = O.apply(s, "decay",
		{"decay_ready": true})["animal"]
	if str(s["state"]) != "decayed" or \
			"bones" not in s["residue"] or \
			"parts" in s["residue"]:
		fails += 1
		print("FAIL decay residue")
	# Death of pet: grief residue, orders cancelled.
	var p: Dictionary = O.new_animal(5, "female")
	p = O.apply(p, "arrival")["animal"]
	p = O.apply(p, "adopt")["animal"]
	p["orders"] = ["train"]
	p = O.apply(p, "death")["animal"]
	if "pet_grief" not in p["residue"] or \
			not (p["orders"] as Array).is_empty():
		fails += 1
		print("FAIL pet death residue")
	# Training interruption: progress retained, level
	# unchanged until resume completes.
	var t: Dictionary = O.new_animal(6, "male")
	t = O.apply(t, "arrival")["animal"]
	t = O.interrupt(t, "train", "mid_session",
		"cancel")["animal"]
	if int(t["training_level"]) != 0 or \
			str(t["part_done"]) != \
				"training_part_done":
		fails += 1
		print("FAIL training part-done")
	t = O.interrupt(t, "train", "mid_session",
		"resume")["animal"]
	if int(t["training_level"]) != 1:
		fails += 1
		print("FAIL training resume")
	# Before-commit interruption leaves whole;
	# after-commit cancel refused.
	var b: Dictionary = O.new_animal(7, "male")
	b = O.apply(b, "arrival")["animal"]
	var bi: Dictionary = O.interrupt(b, "geld",
		"before_commit", "cancel")
	if not bool(bi["whole"]) or \
			not bool(bi["animal"]["fertile"]):
		fails += 1
		print("FAIL before-commit whole")
	if bool(O.interrupt(b, "geld", "after_commit",
			"cancel").get("ok", true)):
		fails += 1
		print("FAIL committed cancel admitted")
	# Save/load preserves part-done and timers exactly,
	# advancing nothing.
	var saved: Dictionary = O.save_state(s)
	var loaded: Dictionary = O.load_state(saved)
	if loaded != s:
		fails += 1
		print("FAIL save/load")
	# Unknown transition/interruption refused, no
	# mutation of the input animal.
	var before: Dictionary = b.duplicate(true)
	if bool(O.apply(b, "resurrect").get("ok", true)):
		fails += 1
		print("FAIL resurrect admitted")
	if b != before:
		fails += 1
		print("FAIL input mutated")
	print("verify_prompt_19_50_gate census=",
		rows.size(), " impossible=", impossible,
		" PASS PARTIAL fails=", fails)
	quit(1 if fails > 0 else 0)
