extends SceneTree
## Prompt 16.43 gate PARTIAL: panel
## granularity forms, level and unit of
## account, quantisation, threshold,
## promotion/demotion, detail loss and
## cross-scale table. Interim rulings
## are project-chosen, non-classic
## behind the 1 open row
## VERIFY-63-01-F22-16-43-granularity
## and template 70.58; a category total
## never disagrees with the sum of its
## expanded rows, a profession grouping
## never hides unassigned citizens below
## its threshold, a header count never
## rounds or truncates so the last page
## appears empty, refined detail never
## contradicts the coarse record or
## re-rolls where stability is promised,
## and promotion or demotion never runs
## on an unrowed trigger or loses detail
## promised recoverable. Host 16.42
## cited exactly as spec states.
## Neighbours 16, 16.1 to 16.42 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_granularity_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 10 or int(c["steps"]) != 5 or int(c["rows"]) != 300 \
			or int(c["subject_rows"]) != 30 or int(c["level_rows"]) != 30 or int(c["unit_rows"]) != 30 \
			or int(c["quantisation_rows"]) != 30 or int(c["threshold_rows"]) != 30 or int(c["trigger_rows"]) != 30 \
			or int(c["loss_rows"]) != 30 or int(c["invention_rows"]) != 30 or int(c["consistency_rows"]) != 30 \
			or int(c["recording_rows"]) != 30 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.granularity_row(surface, form, step)
				if  \
						str(r["panel_granularity"]).is_empty() or str(r["granularity_form"]).is_empty() \
						or not str(r["granular_subject"]).contains("subject") or not str(r["granularity_level"]).contains("level") \
						or not str(r["unknown_no_granularity"]).contains("never shown as fine") or not str(r["feedback_surface"]).contains("no invented subject, level, quantum or trigger") \
						or str(r["template_cited"]) != "70.58" or str(r["host_cited"]) != "16.42" \
						or str(r["parallel_registers_cited"]) != "140.43 and 444.40 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-63-01-F22-16-43-granularity"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.granularity_row("status_stocks_panels", "cross_scale_consistency", "coarsen")["cross_scale_consistency"]).contains("a category total disagreeing with the sum of its expanded rows is rejected") \
			or not str(M.granularity_row("unit_job_lists", "aggregation_threshold", "coarsen")["aggregation_threshold"]).contains("a profession grouping hiding unassigned citizens below its threshold is rejected"):
		fails += 1; lines.append("total and grouping rows")
	if not str(M.granularity_row("summary_counts_headers", "cross_scale_consistency", "quantise")["cross_scale_consistency"]).contains("a header count rounding or truncating so the last page appears empty is rejected") \
			or not str(M.granularity_row("status_stocks_panels", "detail_invention", "refine")["detail_invention"]).contains("refined detail contradicting the coarse record") \
			or not str(M.granularity_row("panel_scrolling_paging", "promotion_demotion_trigger", "promote")["promotion_demotion_trigger"]).contains("promotion or demotion on an unrowed trigger is rejected"):
		fails += 1; lines.append("header refined trigger rows")
	if not str(M.granularity_row("status_stocks_panels", "granular_subject", "demote")["behaviour"]).contains("never silently coarsen, refine, quantise, promote, demote or invent") \
			or not str(M.granularity_row("status_stocks_panels", "granular_subject", "coarsen")["behaviour"]).contains("no-granularity each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.granularity_row("nope", "granular_subject", "coarsen")["standing"]) != "rejected_unknown_surface" \
			or str(M.granularity_row("status_stocks_panels", "nope", "coarsen")["standing"]) != "rejected_unknown_form" \
			or str(M.granularity_row("status_stocks_panels", "granular_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["category_total_disagrees_sum_expanded_rows",
			"profession_grouping_hides_unassigned_below_threshold",
			"header_count_rounds_truncates_last_page_empty",
			"refined_detail_contradicts_coarse_or_rerolled",
			"promotion_demotion_unrowed_trigger_or_recoverable_detail_lost"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 5:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 10:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 10:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_granularity_forms.gd")
	for tok in ["classic granularity is", "debug_granularity",
			"second_granularity_model", "var granularity_id",
			"coarsen_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.58"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-63-01-F22-16-43-granularity") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_43_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
