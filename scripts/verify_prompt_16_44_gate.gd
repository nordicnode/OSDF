extends SceneTree
## Prompt 16.44 gate PARTIAL: panel
## interruption forms, source and
## priority, suspension point, saved
## state, resumption and nesting table.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-64-01-F22-16-44-interruption
## and template 70.59; a resumed panel
## never restores a stale selection as
## current, nested interruption never
## corrupts the outer panel stack or
## outer suspension, an abandoned panel
## never silently applies its pending
## choice, and work is never
## interrupted by an unrowed source or
## at an unrowed priority. Host 16.43
## cited exactly as spec states.
## Neighbours 16, 16.1 to 16.43 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_interruption_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 or int(c["steps"]) != 6 or int(c["rows"]) != 240 \
			or int(c["subject_rows"]) != 24 or int(c["source_rows"]) != 24 or int(c["priority_rows"]) != 24 \
			or int(c["suspension_rows"]) != 24 or int(c["saved_rows"]) != 24 or int(c["trigger_rows"]) != 24 \
			or int(c["resumption_rows"]) != 24 or int(c["cost_rows"]) != 24 or int(c["nesting_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.interruption_row(surface, form, step)
				if  \
						str(r["panel_interruption"]).is_empty() or str(r["interruption_form"]).is_empty() \
						or not str(r["interruptible_subject"]).contains("subject") or not str(r["interruption_source"]).contains("source") \
						or not str(r["preemption_priority"]).contains("priority") or not str(r["suspension_point"]).contains("suspension") \
						or not str(r["state_saved_on_suspension"]).contains("saved") or not str(r["resumption_trigger"]).contains("trigger") \
						or not str(r["resumption_point"]).contains("resumption") or not str(r["interruption_cost"]).contains("cost") \
						or not str(r["nested_interruption_handling"]).contains("nesting") or not str(r["interruption_recording"]).contains("recording") \
						or not str(r["unknown_no_interruption"]).contains("never shown as running") or not str(r["feedback_surface"]).contains("no invented source, priority, suspension point or trigger") \
						or str(r["template_cited"]) != "70.59" or str(r["host_cited"]) != "16.43" \
						or str(r["parallel_registers_cited"]) != "140.44 and 444.41 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-64-01-F22-16-44-interruption"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.interruption_row("panel_selection", "state_saved_on_suspension", "resume")["state_saved_on_suspension"]).contains("a resumed panel restoring a stale selection as current is rejected") \
			or not str(M.interruption_row("nested_panel_navigation", "nested_interruption_handling", "suspend")["nested_interruption_handling"]).contains("nested interruption corrupting the outer panel stack or the outer suspension is rejected"):
		fails += 1; lines.append("stale and stack rows")
	if not str(M.interruption_row("panel_opening_closing", "nested_interruption_handling", "abandon")["nested_interruption_handling"]).contains("an abandoned panel silently applying its pending choice is rejected") \
			or not str(M.interruption_row("panel_paging_scrolling", "interruption_source", "interrupt")["interruption_source"]).contains("work interrupted by an unrowed source is rejected") \
			or not str(M.interruption_row("panel_selection", "preemption_priority", "preempt")["preemption_priority"]).contains("work interrupted at an unrowed priority is rejected"):
		fails += 1; lines.append("pending unrowed rows")
	if not str(M.interruption_row("panel_opening_closing", "interruptible_subject", "abandon")["behaviour"]).contains("never silently interrupt, preempt, suspend, resume, restart, abandon or compensate") \
			or not str(M.interruption_row("panel_selection", "interruptible_subject", "interrupt")["behaviour"]).contains("no-interruption each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.interruption_row("nope", "interruptible_subject", "interrupt")["standing"]) != "rejected_unknown_surface" \
			or str(M.interruption_row("panel_selection", "nope", "interrupt")["standing"]) != "rejected_unknown_form" \
			or str(M.interruption_row("panel_selection", "interruptible_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["resumed_panel_restores_stale_selection_as_current",
			"nested_interruption_corrupts_outer_panel_stack",
			"abandoned_panel_silently_applies_pending_choice",
			"interrupted_by_unrowed_source_or_unrowed_priority",
			"nested_interruption_corrupts_outer_suspension"]:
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
		"res://scripts/panel_interruption_forms.gd")
	for tok in ["classic interruption is", "debug_interruption",
			"second_interruption_model", "var interruption_id",
			"interrupt_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.59"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-64-01-F22-16-44-interruption") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_44_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
