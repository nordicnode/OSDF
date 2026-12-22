extends SceneTree
## Prompt 16.7 gate PARTIAL: panel fact provenance and
## supersession, provenance table only. Interim rulings are
## candidate, project-chosen, non-classic behind the 1 open
## row VRF-16.7-panel-provenance; thought recency framing
## pinned as as-of form, not provenance.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5, 16.6 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_fact_provenance.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 fact classes x 4 source classes,
	# 21 possible cells, 3 impossible, 6 distinguished.
	var cells := 0
	for fact_class in M.FACT_CLASSES:
		for source_class in M.SOURCE_CLASSES:
			cells += 1
			if M.possible(fact_class, source_class) \
					and str(M.SOURCE_LABELS[
						source_class]).is_empty():
				fails += 1
				lines.append("label " + fact_class
					+ "/" + source_class)
	if cells != 24:
		fails += 1; lines.append("cells %d" % cells)
	var c: Dictionary = M.census()
	if int(c["possible_cells"]) != 21 \
			or int(c["impossible_cells"]) != 3 \
			or int(c["distinguished_classes"]) != 6 \
			or int(c["supersession_pairs"]) != 16:
		fails += 1; lines.append("census %s" % str(c))
	# Possible/impossible spot checks.
	if M.possible("thoughts", "directly_observed") \
			or M.possible("thoughts", "rumoured") \
			or M.possible("alias_facts",
				"directly_observed") \
			or not M.possible("wounds", "rumoured") \
			or not M.possible("alias_facts", "inferred") \
			or not M.possible("thoughts", "reported"):
		fails += 1; lines.append("possible cells")
	# Rendering: distinct text labels, rumour never observed,
	# inferred never observed, thought recency exactly once.
	var rumour: Dictionary = M.fact_record("wounds",
		"rumoured", "wounded", 100, true)
	if M.render_row(rumour) != "[rumoured] wounded":
		fails += 1; lines.append("rumour row")
	var inferred: Dictionary = M.fact_record(
		"preferences", "inferred", "likes plump helmets",
		100, true)
	if M.render_row(inferred) \
			!= "[inferred] likes plump helmets" \
			or bool(inferred["hidden_inputs_shown"]) \
			or bool(inferred["hidden_source_shown"]) \
			or str(inferred["inference_inputs_general"]) \
				!= "observed choices in general terms":
		fails += 1; lines.append("inferred row/leak")
	var thought: Dictionary = M.fact_record("thoughts",
		"reported", "dwelling on a loss", 200, true,
		"Within the last season")
	if M.render_row(thought).count(
			"Within the last season") != 1 \
			or bool(M.THOUGHT_RECENCY["is_provenance"]) \
			or not bool(M.THOUGHT_RECENCY["preserved"]) \
			or bool(M.THOUGHT_RECENCY["duplicated"]):
		fails += 1; lines.append("thought recency")
	# Supersession legs: rumoured wound then observed
	# healthy, newer report, rumour after observation,
	# fact changed after observation; 1 current form only,
	# history marked with as-of, never rewritten.
	var healthy: Dictionary = M.fact_record("wounds",
		"directly_observed", "healthy", 300, true)
	var s1: Dictionary = M.supersede(rumour, healthy)
	if str(s1["current_row"]) != "[observed] healthy" \
			or not str(s1["history_row"]).contains(
				"superseded, as of 100") \
			or int(s1["simultaneous_current_forms"]) != 1 \
			or bool(s1["history_rewritten"]):
		fails += 1; lines.append("rumour->observed")
	var s2: Dictionary = M.supersede(
		M.fact_record("age", "reported", "age 40", 100, true),
		M.fact_record("age", "reported", "age 41", 200, true))
	if str(s2["current"]["value"]) != "age 41" \
			or str(s2["history"][0]["value"]) != "age 40":
		fails += 1; lines.append("newer report")
	var s3: Dictionary = M.supersede(healthy,
		M.fact_record("wounds", "rumoured",
			"wounded again", 400, true))
	if str(s3["current"]["value"]) != "healthy" \
			or str(s3["history"][0][
				"supersession_state"]) \
				!= "contradicted_not_current":
		fails += 1; lines.append("rumour after observed")
	var s4: Dictionary = M.supersede(
		M.fact_record("wounds", "directly_observed",
			"wounded", 100, true), healthy)
	if str(s4["current"]["value"]) != "healthy" \
			or int(s4["history"][0]["as_of"]) != 100:
		fails += 1; lines.append("fact changed")
	# Every ordered source pair resolves to 1 current form.
	for a in M.SOURCE_CLASSES:
		for b in M.SOURCE_CLASSES:
			var s: Dictionary = M.supersede(
				M.fact_record("wounds", a, "first",
					100, true),
				M.fact_record("wounds", b, "second",
					200, true))
			if int(s["simultaneous_current_forms"]) != 1:
				fails += 1
				lines.append("pair " + a + "/" + b)
	# Entitlement: unentitled renders no row or label;
	# citations exact, interim labelled, verify row named.
	var unentitled: Dictionary = M.fact_record(
		"alias_facts", "rumoured", "true name", 100, false)
	if not M.render_row(unentitled).is_empty() \
			or str(unentitled["supersession_state"]) \
				!= "absent_unentitled":
		fails += 1; lines.append("unentitled")
	if str(rumour["entitlement_cited"]) != "16.5" \
			or str(rumour["rumour_grades_cited"]) != "70.6" \
			or str(rumour["knowledge_schema_cited"]) \
				!= "63.14" \
			or str(rumour["monochrome_cited"]) != "5.7" \
			or rumour["verify"] != [
				"VRF-16.7-panel-provenance"] \
			or not bool(rumour["interim"]):
		fails += 1; lines.append("citations")
	# Fixture legs: 5 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty():
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Persistence exact: record survives duplicate.
	if rumour.duplicate(true) != rumour:
		fails += 1; lines.append("persistence exact")
	# Negative controls: no classic provenance claim, no
	# rival panel/rumour/schema register, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_fact_provenance.gd")
	for tok in ["classic provenance", "hover_card",
			"click_to_inspect", "debug_panel",
			"source_identity_shown"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen, non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.6, 16.5, 16.4, 16.3,
	# 16/16.2, 16.1.
	var n166 = load(
		"res://scripts/panel_subject_invalidation.gd")
	if not n166.validate().is_empty():
		fails += 1; lines.append("16.6 neighbour")
	var n165 = load("res://scripts/view_unit_disclosure.gd")
	if not n165.validate().is_empty():
		fails += 1; lines.append("16.5 neighbour")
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
	# Register: 1 VRF row once, owner 16.7 (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-16.7-panel-provenance") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_7_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
