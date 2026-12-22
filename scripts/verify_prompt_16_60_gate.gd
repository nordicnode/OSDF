extends SceneTree
## Prompt 16.60 gate PARTIAL: panel escalation
## forms, escalated subject and escalation
## source, escalation kind, trigger, step,
## ceiling, de-escalation and display table.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-80-01-F22-16-60-escalation and
## template 70.75; a panel list never displays
## a peak escalation for a panel entry whose
## rowed escalation was resolved while a second
## case silently shares that escalation, a
## suppressed panel escalation never returns as
## merely dormant after save/load where no
## dormancy was rowed, a case is never
## escalated from an unrowed source or stepped
## by an unrowed trigger, and ceiling is never
## invented contrary to rows. Host 16.59 cited
## exactly as spec states. Earlier escalation
## owners kept distinct. Neighbours 16, 16.1 to
## 16.59 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_escalation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 180 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["threshold_rows"]) != 20 \
			or int(c["step_rows"]) != 20 \
			or int(c["ceiling_rows"]) != 20 \
			or int(c["deescalation_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.escalation_row(surface, form, step)
				if str(r["panel_escalation"]).is_empty() or str(r["escalation_form"]).is_empty() \
						or not str(r["escalated_subject"]).contains("escalated subject") \
						or not str(r["escalation_source"]).contains("escalation source") \
						or not str(r["escalation_kind"]).contains("escalation kind") \
						or not str(r["trigger_threshold"]).contains("trigger threshold") \
						or not str(r["escalation_step"]).contains("escalation step") \
						or not str(r["ceiling_cap"]).contains("ceiling or cap") \
						or not str(r["de_escalation_trigger"]).contains("de-escalation trigger") \
						or not str(r["escalation_display_rule"]).contains("escalation display rule") \
						or not str(r["escalation_recording"]).contains("recording") \
						or not str(r["unknown_no_escalation"]).contains("never shown as dormant") or not str(r["escalation_surface"]).contains("no invented escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger, escalation display rule or escalation recording") \
						or str(r["template_cited"]) != "70.75" or str(r["host_cited"]) != "16.59" \
						or str(r["parallel_registers_cited"]) != "140.60 and 444.57 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-80-01-F22-16-60-escalation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.escalation_row("list_selection_panels", "de_escalation_trigger", "step")["behaviour"]).contains("a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected") \
			or not str(M.escalation_row("panel_navigation_entries", "de_escalation_trigger", "de_escalate")["behaviour"]).contains("a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected"):
		fails += 1; lines.append("peak resolved suppressed dormant rows")
	if not str(M.escalation_row("side_menu_panels", "escalation_source", "trigger")["escalation_source"]).contains("a case escalated from an unrowed source is rejected") \
			or not str(M.escalation_row("status_summary_panels", "escalation_step", "step")["escalation_step"]).contains("a case stepped by an unrowed trigger is rejected") \
			or not str(M.escalation_row("help_reference_panels", "ceiling_cap", "peak")["behaviour"]).contains("ceiling invented contrary to rows is rejected"):
		fails += 1; lines.append("source step ceiling rows")
	if not str(M.escalation_row("help_reference_panels", "escalated_subject", "de_escalate")["behaviour"]).contains("neither escalates a case from an unrowed source nor steps it by an unrowed trigger contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.escalation_row("side_menu_panels", "escalated_subject", "trigger")["behaviour"]).contains("no-escalation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.escalation_row("nope", "escalated_subject", "trigger")["standing"]) != "rejected_unknown_surface" \
			or str(M.escalation_row("side_menu_panels", "nope", "trigger")["standing"]) != "rejected_unknown_form" \
			or str(M.escalation_row("side_menu_panels", "escalated_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["peak_resolved_second_shares_suppressed_dormant_no_dormancy",
			"case_unrowed_source_unrowed_step_trigger",
			"ceiling_invented_contrary_rows"]:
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
		"res://scripts/panel_escalation_forms.gd")
	for tok in ["classic escalation is", "debug_escalation",
			"second_escalation_model", "var escalation_id",
			"escalate_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.75"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.59": "res://scripts/panel_exception_forms.gd",
			"16.58": "res://scripts/panel_retention_forms.gd",
			"16.57": "res://scripts/panel_signalling_forms.gd",
			"16.56": "res://scripts/panel_scope_forms.gd",
			"16.55": "res://scripts/panel_classification_forms.gd",
			"16.54": "res://scripts/panel_naming_forms.gd",
			"16.53": "res://scripts/panel_ordering_forms.gd",
			"16.52": "res://scripts/panel_partitioning_forms.gd",
			"16.51": "res://scripts/panel_aggregation_composition_forms.gd",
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
			"16.1": "res://scripts/view_mode_actions.gd",
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	for earlier in ["res://scripts/look_panel_escalation_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier escalation owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-80-01-F22-16-60-escalation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_60_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
