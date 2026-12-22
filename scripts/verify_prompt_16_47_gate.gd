extends SceneTree
## Prompt 16.47 gate PARTIAL: panel
## redundancy forms, primary and
## backup, equivalence, activation,
## switchover, degradation and
## restoration table. Interim rulings
## are project-chosen, non-classic
## behind the 1 open row
## VERIFY-67-01-F22-16-47-redundancy
## and template 70.62; 2 panels never
## both accept input for 1 keypress, a
## degraded abbreviated panel is never
## presented as the full primary, a
## backup never activates from an
## unrowed trigger, an ineligible
## substitute is never accepted,
## switchover cost is never invented,
## and restoration never collapses
## into switchover. Host 16.46 cited
## exactly as spec states.
## Neighbours 16, 16.1 to 16.46 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_redundancy_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["primary_rows"]) != 24 \
			or int(c["backup_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["equivalence_rows"]) != 24 \
			or int(c["activation_rows"]) != 24 \
			or int(c["switchover_rows"]) != 24 \
			or int(c["degraded_rows"]) != 24 \
			or int(c["restoration_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.redundancy_row(surface, form, step)
				if  \
						str(r["panel_redundancy"]).is_empty() or str(r["redundancy_form"]).is_empty() \
					or not str(r["primary_subject"]).contains("primary") \
					or not str(r["backup_substitute_subject"]).contains("backup") \
					or not str(r["redundancy_kind"]).contains("kind") \
					or not str(r["equivalence_requirement"]).contains("equivalence") \
					or not str(r["activation_trigger"]).contains("activation") \
					or not str(r["switchover_rule_cost"]).contains("switchover") \
					or not str(r["degraded_capability"]).contains("degraded") \
					or not str(r["restoration_rule"]).contains("restoration") \
					or not str(r["redundancy_recording"]).contains("recording") \
						or not str(r["unknown_no_backup"]).contains("never shown as primary-active") or not str(r["redundancy_surface"]).contains("no invented backup, trigger, cost or equivalence") \
						or str(r["template_cited"]) != "70.62" or str(r["host_cited"]) != "16.46" \
						or str(r["parallel_registers_cited"]) != "140.47 and 444.44 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-67-01-F22-16-47-redundancy"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.redundancy_row("main_menu_panel", "primary_subject", "primary")["primary_subject"]).contains("two panels both accepting input for one keypress is rejected") \
			or not str(M.redundancy_row("status_stocks_panels", "degraded_capability", "switchover")["degraded_capability"]).contains("a degraded abbreviated panel presented as the full primary panel is rejected"):
		fails += 1; lines.append("dual degraded rows")
	if not str(M.redundancy_row("designation_menus", "activation_trigger", "backup")["activation_trigger"]).contains("backup activated from an unrowed trigger is rejected") \
			or not str(M.redundancy_row("unit_building_panels", "equivalence_requirement", "backup")["equivalence_requirement"]).contains("an ineligible substitute accepted is rejected") \
			or not str(M.redundancy_row("help_text_panels", "switchover_rule_cost", "switchover")["switchover_rule_cost"]).contains("switchover cost silently invented contrary to rows is rejected"):
		fails += 1; lines.append("trigger equivalence cost rows")
	if not str(M.redundancy_row("panel_scrolling_exit", "restoration_rule", "restore")["restoration_rule"]).contains("restoration collapsed into switchover so return to primary happens instantly and free is rejected") \
			or not str(M.redundancy_row("panel_scrolling_exit", "primary_subject", "restore")["behaviour"]).contains("neither activates a backup from an unrowed trigger nor restores instantly and free contrary to rows"):
		fails += 1; lines.append("restoration boundary rows")
	if not str(M.redundancy_row("main_menu_panel", "primary_subject", "primary")["behaviour"]).contains("contested-substitute each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.redundancy_row("nope", "primary_subject", "primary")["standing"]) != "rejected_unknown_surface" \
			or str(M.redundancy_row("main_menu_panel", "nope", "primary")["standing"]) != "rejected_unknown_form" \
			or str(M.redundancy_row("main_menu_panel", "primary_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["two_panels_both_accept_input_one_keypress_degraded_presented_full_primary",
			"backup_activated_unrowed_trigger_ineligible_substitute_accepted",
			"switchover_cost_silently_invented_contrary_rows",
			"restoration_collapsed_switchover_return_instant_free"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 4:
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
		"res://scripts/panel_redundancy_forms.gd")
	for tok in ["classic redundancy is", "debug_redundancy",
			"second_redundancy_model", "var redundancy_id",
			"activate_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.62"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-67-01-F22-16-47-redundancy") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_47_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
