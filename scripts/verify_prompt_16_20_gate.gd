extends SceneTree
## Prompt 16.20 gate PARTIAL: view-screen
## knowledge ceilings by subject discovery
## state, the knowledge layer only. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-40.26-16-20-knowledge and template
## 70.34; undiscovered subjects refuse
## neither-confirm-nor-deny with wording
## identical to absent, disguised subjects
## show believed identity only and no
## thoughts, unexamined subjects show coarse
## forms until examination or diagnosis, and
## known fields go stale-as-of rather than
## refreshing silently from live truth.
## Neighbours 16, 16.1 to 16.19 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/view_screen_knowledge_ceilings.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 7 field classes x 4 subject
	# states = 28 rows (8 none NCND, 3 believed
	# identity only, 9 coarse, 7 exact, 1
	# impossible); 3 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["field_classes"]) != 7 \
			or int(c["subject_states"]) != 4 \
			or int(c["rows"]) != 28 \
			or int(c["none_ncnd_rows"]) != 8 \
			or int(c["believed_identity_only_rows"]) != 3 \
			or int(c["coarse_rows"]) != 9 \
			or int(c["exact_rows"]) != 7 \
			or int(c["impossible_rows"]) != 1 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for field_class in M.FIELD_CLASSES:
		for subject_state in M.SUBJECT_STATES:
			var r: Dictionary = M.knowledge_row(
				field_class, subject_state)
			if str(r["subject_fact_and_host"]).is_empty() \
					or str(r["ceiling"]) not in ["none_ncnd", "believed_identity_only", "coarse", "exact", "impossible"] \
					or str(r["exactness_shown"]).is_empty() \
					or str(r["knower_set_and_state"]).is_empty() \
					or str(r["learning_channel_and_moment"]).is_empty() \
					or str(r["surface_ceilings"]).is_empty() \
					or str(r["reachability_disclosure"]).is_empty() \
					or str(r["leakage_verdict"]).is_empty() \
					or str(r["propagation_rumour"]).is_empty() \
					or str(r["persistence_decay_forgetting"]).is_empty() \
					or str(r["correction_channel"]).is_empty() \
					or str(r["stale_refresh_moment"]).is_empty() \
					or str(r["comparison_channel"]).is_empty() \
					or str(r["save_load_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.34" \
					or str(r["host_cited"]) != "16" \
					or r["verify"] != ["VERIFY-40.26-16-20-knowledge"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + field_class + subject_state)
	# Undiscovered: every field NCND, identical
	# refusal, reachability confirms nothing.
	for field_class in M.FIELD_CLASSES:
		var r: Dictionary = M.knowledge_row(field_class, "undiscovered")
		if str(r["ceiling"]) != "none_ncnd" \
				or not str(r["refusal_wording"]).contains("Nothing to view."):
			fails += 1; lines.append("undiscovered " + field_class)
	# Spec Check in table form.
	if str(M.knowledge_row("identity", "disguised")["ceiling"]) != "believed_identity_only" \
			or str(M.knowledge_row("thoughts", "disguised")["ceiling"]) != "none_ncnd" \
			or str(M.knowledge_row("relationships", "disguised")["ceiling"]) != "believed_identity_only":
		fails += 1; lines.append("disguised")
	var health: Dictionary = M.knowledge_row("health", "unexamined")
	if str(health["ceiling"]) != "coarse" \
			or not str(health["neighbours_cited"]).contains("19.48") \
			or not str(health["correction_channel"]).contains("diagnosis"):
		fails += 1; lines.append("unexamined health")
	var known: Dictionary = M.knowledge_row("inventory", "known")
	if str(known["ceiling"]) != "exact" \
			or not str(known["exactness_shown"]).contains("stale-as-of") \
			or not str(known["stale_refresh_moment"]).contains("never silently on screen open"):
		fails += 1; lines.append("known stale")
	if str(M.knowledge_row("building_contents", "disguised")["ceiling"]) != "impossible":
		fails += 1; lines.append("building impossible")
	if str(M.knowledge_row("nope", "known")["ceiling"]) != "rejected_unknown_field_class" \
			or str(M.knowledge_row("health", "nope")["ceiling"]) != "rejected_unknown_subject_state":
		fails += 1; lines.append("rejects")
	for hazard in ["field_exceeding_its_ceiling",
			"screen_reachability_confirming_an_undiscovered_subject",
			"stale_fields_refreshing_silently_from_live_truth"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/view_screen_knowledge_ceilings.gd")
	for tok in ["classic ceiling is", "debug_knowledge",
			"second_knowledge_model", "var ceiling_id",
			"read_live_truth"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.34"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.19 down to 16/16.1.
	var neighbours := {
		"16.19": "res://scripts/relationship_edge_identity.gd",
		"16.18": "res://scripts/panel_invalidation_precedence.gd",
		"16.17": "res://scripts/building_contents_scale.gd",
		"16.16": "res://scripts/unit_panel_scale_tier.gd",
		"16.15": "res://scripts/unit_property_panel.gd",
		"16.14": "res://scripts/building_property_partitions.gd",
		"16.13": "res://scripts/building_exit_fates.gd",
		"16.12": "res://scripts/panel_sub_reference_cleanup.gd",
		"16.11": "res://scripts/observable_intent.gd",
		"16.10": "res://scripts/building_material_partitions.gd",
		"16.9": "res://scripts/thought_panel_provenance.gd",
		"16.8": "res://scripts/profile_identity_continuity.gd",
		"16.7": "res://scripts/panel_fact_provenance.gd",
		"16.6": "res://scripts/panel_subject_invalidation.gd",
		"16.5": "res://scripts/view_unit_disclosure.gd",
		"16.4": "res://scripts/view_creature_subviews.gd",
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.20
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-40.26-16-20-knowledge") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_20_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
