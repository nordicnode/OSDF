extends SceneTree
## Prompt 16.9 gate PARTIAL: thought-panel provenance,
## whose thoughts are readable and alias leakage,
## visibility table only. Interim rulings are
## candidate, project-chosen, non-classic behind the 1
## open row VERIFY-29.14-thought-visibility; no class
## inherits citizen visibility, alias content never
## leaks, omniscient narration is labelled a ruling.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5, 16.6,
## 16.7, 16.8 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/thought_panel_provenance.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 7 unit classes, 5 visible in some
	# form and 2 invisible, 1 omniscient ruling class,
	# 7 channel tuples, 4 alias-leak categories, 8 legs.
	var c: Dictionary = M.census()
	if int(c["unit_classes"]) != 7 \
			or int(c["visible_classes"]) != 5 \
			or int(c["invisible_classes"]) != 2 \
			or int(c["omniscient_ruling_classes"]) != 1 \
			or int(c["channel_tuples"]) != 7 \
			or int(c["alias_leak_categories"]) != 4 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for unit_class in M.UNIT_CLASSES:
		var row: Dictionary = M.CLASS_ROWS[unit_class]
		for field in ["visibility", "depth", "staleness",
				"provenance", "absence_form"]:
			if str(row.get(field, "")).is_empty():
				fails += 1
				lines.append("class row " + unit_class)
		var tuple: Dictionary = M.CHANNEL_TUPLES[unit_class]
		for field in ["source", "channel",
				"range_occlusion", "perceiver", "delay",
				"failure", "cadence", "error"]:
			if str(tuple.get(field, "")).is_empty():
				fails += 1
				lines.append("tuple " + unit_class)
		if unit_class != "citizen" and (
				str(row["visibility"]) == "visible_full"
				or str(row["provenance"]) == \
					"player_omniscient_narration_ruling"):
			fails += 1
			lines.append("citizen inheritance " + unit_class)
	var thoughts: Array = [
		{"text": "dwelt on a recent meal",
			"category": "ordinary", "depth": "recent"},
		{"text": "remembered an old loss",
			"category": "ordinary", "depth": "remembered"},
		{"text": "is really Hidden True Name",
			"category": "true_identity",
			"depth": "remembered"},
		{"text": "serves a hidden master",
			"category": "true_affiliations",
			"depth": "recent"},
		{"text": "confessed to stealing a gem",
			"category": "confessed", "depth": "recent"},
		{"text": "reported a plot",
			"category": "reported", "depth": "recent"}]
	# Citizen control full; resident, visitor, merchant
	# recent surface only; prisoner confessed/reported
	# only; invader and animal invisible with printed
	# absence form.
	var citizen: Dictionary = M.thought_panel("citizen",
		thoughts)
	if not (citizen["rendered"] as Array).has(
			"remembered an old loss") \
			or str(citizen["provenance"]) != \
				"player_omniscient_narration_ruling":
		fails += 1; lines.append("citizen full")
	for unit_class in ["long_term_resident", "visitor",
			"merchant"]:
		var panel: Dictionary = M.thought_panel(
			unit_class, thoughts)
		if (panel["rendered"] as Array).has(
				"remembered an old loss") \
				or not (panel["rendered"] as Array).has(
					"dwelt on a recent meal"):
			fails += 1
			lines.append("surface only " + unit_class)
	var prisoner: Dictionary = M.thought_panel("prisoner",
		thoughts)
	if (prisoner["rendered"] as Array).has(
			"dwelt on a recent meal") \
			or not (prisoner["rendered"] as Array).has(
				"confessed to stealing a gem"):
		fails += 1; lines.append("prisoner confessed only")
	for unit_class in ["invader", "animal"]:
		var panel: Dictionary = M.thought_panel(
			unit_class, thoughts)
		if not (panel["rendered"] as Array).is_empty() \
				or str(panel["absence_form"]) != \
					"thoughts_not_readable_line" \
				or str(panel["visibility"]) != "invisible":
			fails += 1; lines.append("invisible " + unit_class)
	# Provenance channels and error forms ruled per
	# class: inferred can be wrong, confessed can lie,
	# overheard can be misheard, omniscient neither.
	if str(M.CHANNEL_TUPLES["visitor"]["error"]) != \
			"can_be_mistaken_or_performed" \
			or str(M.CHANNEL_TUPLES["prisoner"]["failure"]) \
				!= "confession_can_be_a_lie" \
			or str(M.CHANNEL_TUPLES["merchant"]["channel"]) \
				!= "overheard_speech" \
			or str(M.CHANNEL_TUPLES["citizen"]["error"]) != \
				"neither_wrong_nor_lie_ruling" \
			or str(M.CHANNEL_TUPLES["prisoner"]["cadence"]) \
				!= "on_confession_or_report_event":
		fails += 1; lines.append("channel error forms")
	# Alias guard under every visible class: true name
	# and affiliations nowhere, absence leaves no count
	# or marker and matches a genuinely clean panel.
	for unit_class in ["citizen", "long_term_resident",
			"visitor", "prisoner", "merchant"]:
		var aliased: Dictionary = M.thought_panel(
			unit_class, thoughts, false)
		for text in aliased["rendered"]:
			if str(text).contains("Hidden True Name") \
					or str(text).contains(
						"hidden master"):
				fails += 1
				lines.append("alias leak " + unit_class)
		if bool(aliased["suppressed_count_shown"]) \
				or bool(aliased[
					"suppression_marker_shown"]):
			fails += 1
			lines.append("suppression trace " + unit_class)
	var aliased_citizen: Dictionary = M.thought_panel(
		"citizen", thoughts, false)
	var clean: Dictionary = M.thought_panel("citizen", [
		{"text": "dwelt on a recent meal",
			"category": "ordinary", "depth": "recent"},
		{"text": "remembered an old loss",
			"category": "ordinary", "depth": "remembered"},
		{"text": "confessed to stealing a gem",
			"category": "confessed", "depth": "recent"},
		{"text": "reported a plot",
			"category": "reported", "depth": "recent"}],
		false)
	if aliased_citizen["rendered"] != clean["rendered"]:
		fails += 1
		lines.append("absence indistinguishable")
	# Exposure unlocks only covered rows.
	var exposed: Dictionary = M.thought_panel("citizen",
		thoughts, false, ["true_identity"])
	if not (exposed["rendered"] as Array).has(
			"is really Hidden True Name") \
			or (exposed["rendered"] as Array).has(
				"serves a hidden master"):
		fails += 1; lines.append("exposure covered only")
	# Citations exact, interim labelled, verify row named.
	if str(citizen["ignorance_rows_cited"]) != "16.5" \
			or str(citizen["false_identity_cited"]) \
				!= "55.6" \
			or str(citizen["profile_continuity_cited"]) \
				!= "16.8" \
			or str(citizen["fact_provenance_cited"]) \
				!= "16.7" \
			or citizen["verify"] != [
				"VERIFY-29.14-thought-visibility"] \
			or not bool(citizen["interim"]):
		fails += 1; lines.append("citations")
	# Fixture legs: 8 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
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
	# Negative controls: no classic thought claim, no
	# telepathy surface, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/thought_panel_provenance.gd")
	for tok in ["classic thought visibility",
			"telepathy_surface", "debug_panel",
			"suppressed_count_shown\": true",
			"suppression_marker_shown\": true"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.8, 16.7, 16.6, 16.5, 16.4,
	# 16.3, 16/16.2, 16.1.
	var n168 = load(
		"res://scripts/profile_identity_continuity.gd")
	if not n168.validate().is_empty():
		fails += 1; lines.append("16.8 neighbour")
	var n167 = load("res://scripts/panel_fact_provenance.gd")
	if not n167.validate().is_empty():
		fails += 1; lines.append("16.7 neighbour")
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
	# Register: 1 VERIFY row once, owner 16.9 (never
	# published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-29.14-thought-visibility") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_9_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
