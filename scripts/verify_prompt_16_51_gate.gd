extends SceneTree
## Prompt 16.51 gate PARTIAL: panel aggregation
## forms, aggregated subject and member set,
## grouping key, inclusion, weighting,
## empty-group and disaggregation table.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-71-01-F22-16-51-aggregation and
## template 70.66; a filtered panel total
## never counts entries the filter excludes, a
## category average never weights each
## category equally where rows weight by
## member count, an aggregate is never
## declared by an unrowed aggregation rule, a
## total is never counted without its rowed
## member set, and weighting is never invented
## contrary to rows. Host 16.50 cited exactly
## as spec states. Earlier Prompt 16.26 panel
## aggregation owner kept distinct.
## Neighbours 16, 16.1 to 16.50 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_aggregation_composition_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 5 or int(c["rows"]) != 250 \
			or int(c["subject_rows"]) != 25 \
			or int(c["members_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["key_rows"]) != 25 \
			or int(c["inclusion_rows"]) != 25 \
			or int(c["weighting_rows"]) != 25 \
			or int(c["empty_rows"]) != 25 \
			or int(c["overflow_rows"]) != 25 \
			or int(c["disaggregation_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.aggregation_row(surface, form, step)
				if  \
						str(r["panel_aggregation"]).is_empty() or str(r["aggregation_form"]).is_empty() \
					or not str(r["aggregated_subject"]).contains("aggregated") \
					or not str(r["member_set"]).contains("member") \
					or not str(r["aggregation_kind"]).contains("kind") \
					or not str(r["grouping_key"]).contains("grouping key") \
					or not str(r["inclusion_rule"]).contains("inclusion rule") \
					or not str(r["weighting"]).contains("weighting") \
					or not str(r["empty_group_handling"]).contains("empty-group") \
					or not str(r["overflow_rounding_handling"]).contains("overflow") \
					or not str(r["disaggregation_rule"]).contains("disaggregation") \
					or not str(r["aggregation_recording"]).contains("recording") \
						or not str(r["unknown_no_aggregation"]).contains("never shown as unaggregated") or not str(r["aggregation_surface"]).contains("no invented aggregated subject, member set, grouping key, inclusion rule or weighting") \
						or str(r["template_cited"]) != "70.66" or str(r["host_cited"]) != "16.50" \
						or str(r["parallel_registers_cited"]) != "140.51 and 444.48 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-71-01-F22-16-51-aggregation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.aggregation_row("filtered_list_summaries", "inclusion_rule", "round")["behaviour"]).contains("a filtered panel total counting entries the filter excludes, so heading and visible members never reconcile, is rejected") \
			or not str(M.aggregation_row("category_counts", "weighting", "disaggregate")["behaviour"]).contains("a category average weighting each category equally where rows weight by member count is rejected"):
		fails += 1; lines.append("filtered average rows")
	if not str(M.aggregation_row("menu_list_headings", "inclusion_rule", "group")["inclusion_rule"]).contains("an aggregate declared by an unrowed aggregation rule is rejected") \
			or not str(M.aggregation_row("stock_citizen_panel_totals", "member_set", "aggregate")["member_set"]).contains("a total counted without its rowed member set is rejected") \
			or not str(M.aggregation_row("category_counts", "weighting", "weight")["behaviour"]).contains("weighting invented contrary to rows is rejected"):
		fails += 1; lines.append("rule member weighting rows")
	if not str(M.aggregation_row("scroll_position_selection_counts", "aggregated_subject", "disaggregate")["behaviour"]).contains("neither declares an aggregate by an unrowed aggregation rule nor counts a total without its rowed member set contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.aggregation_row("menu_list_headings", "aggregated_subject", "aggregate")["behaviour"]).contains("no-aggregation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.aggregation_row("nope", "aggregated_subject", "aggregate")["standing"]) != "rejected_unknown_surface" \
			or str(M.aggregation_row("menu_list_headings", "nope", "aggregate")["standing"]) != "rejected_unknown_form" \
			or str(M.aggregation_row("menu_list_headings", "aggregated_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["filtered_total_counts_excluded_category_average_equal_weighted",
			"aggregate_unrowed_rule_total_without_member_set",
			"weighting_invented_contrary_rows"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 3:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 9:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 9:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_aggregation_composition_forms.gd")
	for tok in ["classic aggregation is", "debug_aggregation",
			"second_aggregation_model", "var aggregation_id",
			"weight_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.66"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.50": "res://scripts/panel_allocation_forms.gd",
			"16.49": "res://scripts/panel_contention_forms.gd",
			"16.48": "res://scripts/panel_synchronisation_forms.gd",
			"16.47": "res://scripts/panel_redundancy_forms.gd",
			"16.46": "res://scripts/panel_propagation_forms.gd",
			"16.45": "res://scripts/panel_feedback_forms.gd",
			"16.44": "res://scripts/panel_interruption_forms.gd",
			"16.43": "res://scripts/panel_granularity_forms.gd",
			"16.42": "res://scripts/panel_correspondence_forms.gd",
			"16.41": "res://scripts/panel_custody_forms.gd",
			"16.40": "res://scripts/panel_dependency_forms.gd",
			"16.39": "res://scripts/panel_representation_forms.gd",
			"16.38": "res://scripts/panel_identity_forms.gd",
			"16.37": "res://scripts/panel_reversibility_forms.gd",
			"16.36": "res://scripts/panel_capacity_forms.gd",
			"16.35": "res://scripts/panel_cost_forms.gd",
			"16.34": "res://scripts/panel_risk_forms.gd",
			"16.33": "res://scripts/panel_obligation_forms.gd",
			"16.32": "res://scripts/panel_authority_forms.gd",
			"16.31": "res://scripts/panel_topology_forms.gd",
			"16.30": "res://scripts/panel_selection_forms.gd",
			"16.29": "res://scripts/panel_equivalence_forms.gd",
			"16.28": "res://scripts/panel_provenance_forms.gd",
			"16.27": "res://scripts/panel_failure_forms.gd",
			"16.26": "res://scripts/panel_aggregation_forms.gd",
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
			"16/16.2": "res://scripts/inspection_modes.gd",
			"16.1": "res://scripts/view_mode_actions.gd"
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-71-01-F22-16-51-aggregation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_51_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
