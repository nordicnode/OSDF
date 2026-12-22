extends SceneTree
## Prompt 16.23 gate PARTIAL: panel absence
## forms, empty lists, ownerless units,
## unassigned buildings/rooms and vacant
## positions. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-43.22-16-23-absence and
## template 70.38; known-empty asserts
## checked-and-empty and never renders as
## unknown, unassigned defaults to nobody,
## and a vacant position shows no
## placeholder holder. Neighbours 16, 16.1
## to 16.22 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_absence_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 surfaces x 4 forms =
	# 24 rows (4 known-empty, 2 unassigned, 2
	# vacant, 6 unknown/withheld, 10
	# impossible); 4 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 \
			or int(c["forms"]) != 4 \
			or int(c["rows"]) != 24 \
			or int(c["known_empty_rows"]) != 4 \
			or int(c["unassigned_rows"]) != 2 \
			or int(c["vacant_rows"]) != 2 \
			or int(c["unknown_withheld_rows"]) != 6 \
			or int(c["impossible_rows"]) != 10 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			var r: Dictionary = M.absence_row(surface, form)
			if str(r["subject_surface_class"]).is_empty() \
					or str(r["standing"]) not in ["known_empty", "unassigned", "vacant", "unknown_withheld", "impossible"] \
					or str(r["absence_form"]).is_empty() \
					or str(r["empty_list_container_site"]).is_empty() \
					or str(r["no_target_owner_witness_diagnoser_worker"]).is_empty() \
					or str(r["missing_entity_reference_per_consumer"]).is_empty() \
					or str(r["behaviour"]).is_empty() \
					or str(r["empty_state_text_and_count"]).is_empty() \
					or str(r["negation_wording"]).is_empty() \
					or not str(r["default_owner_assignee_rule"]).contains("no default") \
					or str(r["action_availability"]).is_empty() \
					or str(r["persistence_auto_clear"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or not str(r["shared_display_equation"]).contains("no shared display") \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["save_load_retire_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.38" \
					or str(r["host_cited"]) != "16.22" \
					or r["verify"] != ["VERIFY-43.22-16-23-absence"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + surface + form)
	# Known-empty and unknown share no text on
	# any surface, and unknown never prints
	# count 0 or explicit none as its text.
	for surface in M.SURFACES:
		var unk: Dictionary = M.absence_row(surface, "unknown_withheld")
		if not str(unk["empty_state_text_and_count"]).contains("not known") \
				or str(unk["negation_wording"]).contains("none recorded interim for"):
			fails += 1; lines.append("unknown text " + surface)
	for surface in ["inventory", "thoughts", "relationships", "room_building_assignment"]:
		var emp: Dictionary = M.absence_row(surface, "present_but_empty")
		var unk2: Dictionary = M.absence_row(surface, "unknown_withheld")
		if str(emp["standing"]) != "known_empty" \
				or str(emp["empty_state_text_and_count"]) == str(unk2["empty_state_text_and_count"]):
			fails += 1; lines.append("empty vs unknown " + surface)
	# Spec Check in table form.
	if not str(M.absence_row("owner_employer", "unassigned_ownerless")["default_owner_assignee_rule"]).contains("never defaults to a fortress") \
			or not str(M.absence_row("position_holder", "vacant")["no_target_owner_witness_diagnoser_worker"]).contains("no placeholder") \
			or not str(M.absence_row("room_building_assignment", "unassigned_ownerless")["negation_wording"]).contains("not assigned"):
		fails += 1; lines.append("unassigned vacant")
	if not str(M.absence_row("inventory", "present_but_empty")["empty_state_text_and_count"]).contains("count 0") \
			or not str(M.absence_row("position_holder", "vacant")["negation_wording"]).contains("not held") \
			or not str(M.absence_row("owner_employer", "unassigned_ownerless")["negation_wording"]).contains("not owned"):
		fails += 1; lines.append("negation wording")
	if str(M.absence_row("inventory", "vacant")["standing"]) != "impossible" \
			or str(M.absence_row("owner_employer", "present_but_empty")["standing"]) != "impossible" \
			or str(M.absence_row("position_holder", "unassigned_ownerless")["standing"]) != "impossible":
		fails += 1; lines.append("impossible rows")
	if str(M.absence_row("nope", "vacant")["standing"]) != "rejected_unknown_surface" \
			or str(M.absence_row("inventory", "nope")["standing"]) != "rejected_unknown_form":
		fails += 1; lines.append("rejects")
	for hazard in ["unassigned_defaulting_to_a_named_owner",
			"empty_and_withheld_fields_rendering_identically",
			"vacant_positions_showing_a_placeholder_holder",
			"ownerless_collapsing_into_unknown"]:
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
		"res://scripts/panel_absence_forms.gd")
	for tok in ["classic absence is", "debug_absence",
			"second_absence_model", "var owner_id",
			"placeholder_holder_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.38"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.22 down to 16/16.1.
	var neighbours := {
		"16.22": "res://scripts/unit_record_attribution.gd",
		"16.21": "res://scripts/building_lifecycle_transitions.gd",
		"16.20": "res://scripts/view_screen_knowledge_ceilings.gd",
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
	# Register: 1 VERIFY row once, owner 16.23
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-43.22-16-23-absence") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_23_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
