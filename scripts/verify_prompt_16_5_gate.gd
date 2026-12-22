extends SceneTree
## Prompt 16.5 gate PARTIAL: view-unit panels under ignorance,
## disclosure table only. Interim grades are candidate,
## project-chosen, non-classic behind the 1 open row
## VRF-16.5-view-unit-disclosure. Neighbours 16, 16.1, 16.2,
## 16.3, 16.4 owners preserved.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/view_unit_disclosure.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 10 fields x 5 subjects, grades in vocabulary.
	var cells := 0
	for field in M.FIELDS:
		for subject_class in M.SUBJECTS:
			cells += 1
			if M.grade(field, subject_class) not in M.GRADES:
				fails += 1
				lines.append("grade " + field + "/" + subject_class)
	if cells != 50:
		fails += 1; lines.append("cells %d" % cells)
	# Schema row: 12.17 keys, knower/surface/naming, VERIFY named.
	var row: Dictionary = M.disclosure("age_birth", "alias",
		{"entity": "visitor 7"})
	for key in ["entity", "knower", "surface", "timing", "grade",
			"as_of", "staleness", "naming_form"]:
		if not row.has(key):
			fails += 1; lines.append("schema key " + key)
	if str(row["grade"]) != "stale" \
			or not str(row["naming_form"]).contains("assumed") \
			or row["verify"] != ["VRF-16.5-view-unit-disclosure"] \
			or not bool(row["interim"]):
		fails += 1; lines.append("alias age row")
	# Tells preserved, secret never certified.
	if M.grade("thoughts_preferences", "citizen") != "exact" \
			or M.grade("thoughts_preferences", "alias") != "exact" \
			or M.grade("age_birth", "citizen") != "exact" \
			or M.grade("relationships_family", "visitor") \
				!= "rounded":
		fails += 1; lines.append("tells rounded away")
	if M.grade("knowledge_tab", "alias") != "hidden" \
			or M.grade("knowledge_tab", "hostile") != "hidden" \
			or M.grade("thoughts_preferences", "hostile") \
				!= "hidden":
		fails += 1; lines.append("secret certified")
	for label in ["vampire", "werebeast", "agent"]:
		if not M.identifies_secret(label, "alias"):
			fails += 1; lines.append("secret label " + label)
	# Missing reads unknown, dead freezes stale.
	var miss: Dictionary = M.disclosure("age_birth",
		"dead_or_missing", {"missing": true})
	var dead: Dictionary = M.disclosure("age_birth",
		"dead_or_missing", {})
	if str(miss["grade"]) != "unknown" \
			or str(dead["grade"]) != "stale":
		fails += 1; lines.append("dead/missing grades")
	# Thought window/retention boundaries and absence tell.
	if not bool(M.thought_disclosure(M.THOUGHT_RETENTION_TICKS,
			"citizen")["visible"]):
		fails += 1; lines.append("thought at retention")
	if bool(M.thought_disclosure(M.THOUGHT_RETENTION_TICKS + 1,
			"citizen")["visible"]):
		fails += 1; lines.append("thought past retention")
	if bool(M.thought_disclosure(0, "hostile")["visible"]):
		fails += 1; lines.append("hostile thought visible")
	if not M.absence_is_tell(M.THOUGHT_WINDOW_TICKS, "citizen") \
			or M.absence_is_tell(M.THOUGHT_WINDOW_TICKS - 1,
				"citizen"):
		fails += 1; lines.append("absence tell window")
	# Wounds vs diagnosis: undiagnosed hidden internals/cause/
	# syndrome, examined rounded, diagnosed exact, all subjects.
	for ws in M.WOUND_SUBJECTS:
		var und: Dictionary = M.wound_disclosure(ws,
			"undiagnosed", "vampire_bite")
		if str(und["external_grade"]) != "rounded" \
				or str(und["internal_grade"]) != "hidden" \
				or str(und["cause_grade"]) != "hidden" \
				or str(und["syndrome_grade"]) != "hidden" \
				or str(und["treatment_grade"]) != "hidden" \
				or str(und["prognosis_grade"]) != "hidden":
			fails += 1; lines.append("undiagnosed leak " + ws)
		var exa: Dictionary = M.wound_disclosure(ws,
			"examined", "transformation")
		if str(exa["internal_grade"]) != "rounded" \
				or str(exa["syndrome_grade"]) != "stale":
			fails += 1; lines.append("examined grades " + ws)
		var dia: Dictionary = M.wound_disclosure(ws,
			"diagnosed", "vampire_bite")
		if str(dia["internal_grade"]) != "exact" \
				or str(dia["cause_grade"]) != "exact" \
				or str(dia["syndrome_grade"]) != "exact":
			fails += 1; lines.append("diagnosed grades " + ws)
	# Revelation flips: interrogation flip set, death identity
	# only, accusation nothing, never-flip stale, witness-only.
	for field in M.FLIP_FIELDS:
		if not bool(M.revelation_flip(field,
				"interrogation")["flips"]):
			fails += 1; lines.append("interrogation flip " + field)
	for field in M.FLIP_FIELDS + M.NEVER_FLIP_FIELDS:
		if bool(M.revelation_flip(field, "accusation")["flips"]):
			fails += 1; lines.append("accusation flip " + field)
	for field in M.NEVER_FLIP_FIELDS:
		var nf: Dictionary = M.revelation_flip(field,
			"interrogation")
		if bool(nf["flips"]) \
				or str(nf["result_grade"]) != "stale":
			fails += 1; lines.append("never-flip " + field)
	if not bool(M.revelation_flip("name", "death")["flips"]) \
			or bool(M.revelation_flip("profession_cover",
				"death")["flips"]):
		fails += 1; lines.append("death flip set")
	if bool(M.revelation_flip("name", "interrogation",
			false)["flips"]):
		fails += 1; lines.append("non-witness learned")
	# Fixture legs: 6.14 descriptors, negative assertions,
	# cleanup, PARTIAL-until-identity-engine, no leak surface.
	var legs: Array = M.fixture_legs()
	if legs.size() != 3:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-identity-engine" \
				or (leg["negative_assertions"] as Array).is_empty():
			fails += 1; lines.append("fixture leg " \
				+ str(leg["leg"]))
	# Persistence exact: rows survive duplicate round-trip.
	var copy: Dictionary = row.duplicate(true)
	if copy != row:
		fails += 1; lines.append("persistence exact")
	# Negative controls: no classic claim, no rival panel/layout,
	# interim labelled in source.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/view_unit_disclosure.gd")
	for tok in ["classic grade", "hover_card", "click_to_inspect",
			"debug_panel"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen, non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.4, 16.3, 16/16.2, 16.1 validate.
	var n164 = load("res://scripts/view_creature_subviews.gd")
	if not n164.validate().is_empty():
		fails += 1; lines.append("16.4 neighbour")
	var n163 = load("res://scripts/building_contents.gd")
	if not n163.validate().is_empty():
		fails += 1; lines.append("16.3 neighbour")
	var n162 = load("res://scripts/inspection_modes.gd")
	if not n162.validate().is_empty():
		fails += 1; lines.append("16/16.2 neighbour")
	var n161 = load("res://scripts/view_mode_actions.gd")
	if not n161.validate().is_empty():
		fails += 1; lines.append("16.1 neighbour")
	# Register: 1 VRF row once, knowledge-class, owner 16.5.
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-16.5-view-unit-disclosure") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(M.census()))
	print("verify_prompt_16_5_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
