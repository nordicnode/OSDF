extends SceneTree
## Prompt 16.26 gate PARTIAL: panel aggregation
## forms, room/zone value rollups, occupant
## totals and contents composition. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-46.22-16-26-aggregation and template
## 70.41; room value is weighted plus stated
## emergent and never a plain sum, shared
## contents attribute once with stated
## overlap, and assigned and present occupant
## counts never conflate. Neighbours 16, 16.1
## to 16.25 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_aggregation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 8 forms =
	# 40 rows (5 whole-part, 3 sum, 4 average,
	# 1 weighted, 2 extremum, 4 count, 1
	# emergent, 5 shared, 15 impossible);
	# 4 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 8 \
			or int(c["rows"]) != 40 \
			or int(c["whole_part_rows"]) != 5 \
			or int(c["sum_rows"]) != 3 \
			or int(c["average_rows"]) != 4 \
			or int(c["weighted_rows"]) != 1 \
			or int(c["extremum_rows"]) != 2 \
			or int(c["count_rows"]) != 4 \
			or int(c["emergent_rows"]) != 1 \
			or int(c["shared_rows"]) != 5 \
			or int(c["impossible_rows"]) != 15 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			var r: Dictionary = M.aggregation_row(surface, form)
			if str(r["whole_member_classes"]).is_empty() \
					or str(r["standing"]) not in ["whole_part", "sum", "average_derived", "weighted_rollup", "extremum_member", "count", "emergent_total", "shared_member", "impossible"] \
					or str(r["aggregation_form"]).is_empty() \
					or str(r["member_set_exclusions"]).is_empty() \
					or str(r["shared_member_rule"]).is_empty() \
					or str(r["part_whole_attribution"]).is_empty() \
					or str(r["behaviour"]).is_empty() \
					or str(r["emergent_divergence"]).is_empty() \
					or str(r["decomposition_loss"]).is_empty() \
					or not str(r["recomposition"]).contains("restores the total") \
					or not str(r["display_vs_member_truth"]).contains("no invented figure") \
					or str(r["rounding"]).is_empty() \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("no reassigning shared contents") \
					or str(r["template_cited"]) != "70.41" \
					or str(r["host_cited"]) != "16.25" \
					or r["verify"] != ["VERIFY-46.22-16-26-aggregation"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + surface + form)
	# Spec Check in table form: weighted plus
	# emergent room value, shared attribution
	# once, occupant sets distinct, assignment
	# totals separate, decomposition exact.
	if not str(M.aggregation_row("room_value", "weighted_rollup")["behaviour"]).contains("weight 0.5") \
			or not str(M.aggregation_row("room_value", "emergent_total")["behaviour"]).contains("10 percent") \
			or str(M.aggregation_row("room_value", "sum")["standing"]) != "impossible":
		fails += 1; lines.append("room value rows")
	if not str(M.aggregation_row("contents_value_composition", "shared_member_attribution")["shared_member_rule"]).contains("exactly 1 owner") \
			or not str(M.aggregation_row("zone_totals", "shared_member_attribution")["shared_member_rule"]).contains("deduplicates"):
		fails += 1; lines.append("shared rows")
	if not str(M.aggregation_row("occupant_counts", "count")["whole_member_classes"]).contains("never substituted") \
			or not str(M.aggregation_row("assignment_totals", "shared_member_attribution")["shared_member_rule"]).contains("several assignments"):
		fails += 1; lines.append("occupant assignment rows")
	if not str(M.aggregation_row("room_value", "average")["behaviour"]).contains("denominator the tile count") \
			or not str(M.aggregation_row("contents_value_composition", "sum")["decomposition_loss"]).contains("no decomposition loss"):
		fails += 1; lines.append("average decomposition rows")
	if str(M.aggregation_row("occupant_counts", "average")["standing"]) != "impossible" \
			or str(M.aggregation_row("zone_totals", "emergent_total")["standing"]) != "impossible" \
			or str(M.aggregation_row("assignment_totals", "weighted_rollup")["standing"]) != "impossible":
		fails += 1; lines.append("impossible rows")
	if str(M.aggregation_row("nope", "sum")["standing"]) != "rejected_unknown_surface" \
			or str(M.aggregation_row("room_value", "nope")["standing"]) != "rejected_unknown_form":
		fails += 1; lines.append("rejects")
	for hazard in ["overlapping_rooms_claiming_shared_contents_in_full_unstated",
			"room_value_presented_as_sum_where_weighted_or_emergent",
			"assigned_and_present_occupant_counts_conflated",
			"totals_that_cannot_decompose_to_parts"]:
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
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_aggregation_forms.gd")
	for tok in ["classic aggregation is", "debug_aggregation",
			"second_aggregation_model", "var aggregate_id",
			"double_count_shared_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.41"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.25 down to 16/16.1.
	var neighbours := {
		"16.25": "res://scripts/panel_boundary_forms.gd",
		"16.24": "res://scripts/panel_symmetry_forms.gd",
		"16.23": "res://scripts/panel_absence_forms.gd",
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
	# Register: 1 VERIFY row once, owner 16.26
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-46.22-16-26-aggregation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_26_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
