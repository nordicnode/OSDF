extends SceneTree
## Prompt 19.48 gate PARTIAL naming
## VERIFY-40.02-19-48-knowledge (template 70.34).
## Hidden/visible/absent conditions, diagnosis
## withheld then granted, recovery/worsening stale,
## re-diagnosis correction, NCND negative controls.
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/diagnosis_knowledge_partition.gd")
	var rows: Array = O.census()
	if rows.size() != 125:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["subject_host", "condition_class",
				"knower", "stage", "knower_set",
				"per_knower_state",
				"learning_channel",
				"discovery_moment",
				"ceiling_per_surface",
				"list_visibility_before_diagnosis",
				"order_visibility_before_diagnosis",
				"leakage_verdict", "inference_bound",
				"propagation_rule",
				"persistence_decay_forgetting",
				"correction_channel",
				"stale_false_action",
				"save_load_mode_transfer",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	if impossible != 20:
		fails += 1
		print("FAIL impossible ", impossible)
	if O.HAZARDS.size() != 3:
		fails += 1
		print("FAIL hazards")
	if not O.validate().is_empty():
		fails += 1
		print("FAIL validate ", O.validate())
	# Hidden internal injury: symptom teaches patient/
	# fortress/player believed-true only; diagnoser and
	# treater stay unknown despite player screen.
	var s: Dictionary = O.new_state(7, "internal_injury")
	s = O.apply_event(s, "symptom")["state"]
	if str(s["belief"]["diagnoser"]) != "unknown" or \
			str(s["belief"]["treater"]) != "unknown":
		fails += 1
		print("FAIL screen leaked to dwarves")
	var e: Dictionary = O.list_entry(s)
	if str(e["label"]) != "Undiagnosed" or \
			bool(e["treatment_offered"]):
		fails += 1
		print("FAIL undiagnosed list ", e)
	# NCND: absent control identical refusal/list.
	var a: Dictionary = O.new_state(8, "absent")
	if O.list_entry(a) != e:
		fails += 1
		print("FAIL absent list differs")
	if O.request_treatment(s, "internal_injury") != \
			O.request_treatment(a, "internal_injury"):
		fails += 1
		print("FAIL refusal confirms/denies")
	# Diagnosis teaches exactly named knowers.
	s = O.apply_event(s, "diagnose")["state"]
	for k in ["diagnoser", "treater", "fortress",
			"player"]:
		if str(s["belief"][k]) != "known":
			fails += 1
			print("FAIL diagnosis knower ", k)
	if not bool(O.request_treatment(s,
			"internal_injury")["offered"]):
		fails += 1
		print("FAIL treatment after diagnosis")
	if bool(O.request_treatment(s, "infection")["offered"]):
		fails += 1
		print("FAIL undiagnosed second condition offered")
	# Recovery makes diagnosis stale; listing/treatment
	# only as printed until re-diagnosis corrects all.
	var r: Dictionary = O.apply_event(s, "recover")["state"]
	if str(r["stage"]) != "stale_after_recovery" or \
			str(r["belief"]["treater"]) != "stale-as-of":
		fails += 1
		print("FAIL stale after recovery")
	r = O.apply_event(r, "rediagnose")["state"]
	if str(r["diagnosed_condition"]) != "" or \
			str(r["belief"]["fortress"]) != "unknown":
		fails += 1
		print("FAIL correction did not reach fortress")
	# Worsening stale, then re-diagnosis restores known.
	var w: Dictionary = O.apply_event(s, "worsen")["state"]
	if str(w["stage"]) != "stale_after_worsening":
		fails += 1
		print("FAIL stale after worsening")
	w = O.apply_event(w, "rediagnose")["state"]
	if str(w["belief"]["diagnoser"]) != "known" or \
			int(w["severity"]) != 2:
		fails += 1
		print("FAIL worsening correction")
	# Visible wound control + save/load round-trip:
	# truth and belief separately preserved.
	var v: Dictionary = O.new_state(9, "visible_wound")
	v = O.apply_event(v, "diagnose")["state"]
	var back: Dictionary = JSON.parse_string(
		JSON.stringify(v))
	if int(back["patient_id"]) != 9 or \
			str(back["condition"]) != "visible_wound" or \
			str(back["stage"]) != "diagnosed" or \
			str(back["belief"]["treater"]) != "known" or \
			not bool(back["present"]):
		fails += 1
		print("FAIL save/load")
	# Unknown event refused without mutation.
	var u: Dictionary = O.apply_event(v, "telepathy")
	if bool(u["ok"]) or u["state"] != v:
		fails += 1
		print("FAIL unknown event")
	# Wiring via health screen.
	var H = load("res://scripts/health_screen.gd")
	var c: Dictionary = H.diagnosis_knowledge_census()
	if int(c["rows"]) != 125 or \
			str(c["verify_row"]) != O.VERIFY_ID:
		fails += 1
		print("FAIL wiring ", c)
	# Register row exactly once.
	var f := FileAccess.open(
		"res://data/init/verify_register.txt",
		FileAccess.READ)
	var n := 0
	while not f.eof_reached():
		if f.get_line().strip_edges() == \
				"ID: " + O.VERIFY_ID:
			n += 1
	if n != 1:
		fails += 1
		print("FAIL register rows ", n)
	print("PROMPT19.48 ", "PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails, " census=", rows.size())
	quit(1 if fails else 0)
