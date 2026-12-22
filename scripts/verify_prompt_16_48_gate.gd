extends SceneTree
## Prompt 16.48 gate PARTIAL: panel
## synchronisation forms, barrier and
## rendezvous, readiness, wait,
## release, skew and late/missing
## handling table. Interim rulings
## are project-chosen, non-classic
## behind the 1 open row
## VERIFY-68-01-F22-16-48-synchronisation
## and template 70.63; a panel
## refresh never shows state ahead of
## the change it reports, selection is
## never released before the list
## settles, a missing list entry is
## never treated as late, release
## never happens from an unrowed
## trigger, a participant is never
## counted ready without its rowed
## readiness condition, and wait/hold
## is never invented contrary to rows.
## Host 16.47 cited exactly as spec
## states. Neighbours 16, 16.1 to
## 16.47 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_synchronisation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["subjects_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["rendezvous_rows"]) != 24 \
			or int(c["readiness_rows"]) != 24 \
			or int(c["wait_rows"]) != 24 \
			or int(c["release_rows"]) != 24 \
			or int(c["skew_rows"]) != 24 \
			or int(c["handling_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.synchronisation_row(surface, form, step)
				if  \
						str(r["panel_synchronisation"]).is_empty() or str(r["synchronisation_form"]).is_empty() \
					or not str(r["coordinating_subjects"]).contains("coordinating") \
					or not str(r["synchronisation_kind"]).contains("kind") \
					or not str(r["rendezvous_phase_point"]).contains("rendezvous") \
					or not str(r["readiness_condition"]).contains("readiness") \
					or not str(r["wait_hold_rule"]).contains("wait") \
					or not str(r["release_trigger"]).contains("release") \
					or not str(r["skew_tolerance_window"]).contains("skew") \
					or not str(r["late_early_missing_handling"]).contains("missing") \
					or not str(r["synchronisation_recording"]).contains("recording") \
						or not str(r["unknown_no_synchronisation"]).contains("never shown as synchronised") or not str(r["synchronisation_surface"]).contains("no invented barrier, rendezvous, readiness, wait, release trigger or tolerance") \
						or str(r["template_cited"]) != "70.63" or str(r["host_cited"]) != "16.47" \
						or str(r["parallel_registers_cited"]) != "140.48 and 444.45 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-68-01-F22-16-48-synchronisation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.synchronisation_row("panel_refresh_state_change", "skew_tolerance_window", "skew")["behaviour"]).contains("a panel refresh showing state ahead of the change it reports is rejected") \
			or not str(M.synchronisation_row("list_selection_scrolling", "release_trigger", "release")["release_trigger"]).contains("selection released before the list settles is rejected") \
			or not str(M.synchronisation_row("list_selection_scrolling", "late_early_missing_handling", "desynchronise")["late_early_missing_handling"]).contains("a missing list entry treated as late is rejected"):
		fails += 1; lines.append("refresh selection missing rows")
	if not str(M.synchronisation_row("menu_panel_entry_exit", "release_trigger", "release")["release_trigger"]).contains("release from an unrowed trigger is rejected") \
			or not str(M.synchronisation_row("building_placement_panels", "readiness_condition", "wait")["readiness_condition"]).contains("a participant counted ready without its rowed readiness condition is rejected") \
			or not str(M.synchronisation_row("designation_panel_modes", "wait_hold_rule", "wait")["wait_hold_rule"]).contains("wait/hold invented contrary to rows is rejected"):
		fails += 1; lines.append("trigger readiness wait rows")
	if not str(M.synchronisation_row("status_stocks_panels", "coordinating_subjects", "desynchronise")["behaviour"]).contains("neither releases from an unrowed trigger nor counts a participant ready without its rowed readiness condition contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.synchronisation_row("menu_panel_entry_exit", "coordinating_subjects", "wait")["behaviour"]).contains("no-synchronisation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.synchronisation_row("nope", "coordinating_subjects", "wait")["standing"]) != "rejected_unknown_surface" \
			or str(M.synchronisation_row("menu_panel_entry_exit", "nope", "wait")["standing"]) != "rejected_unknown_form" \
			or str(M.synchronisation_row("menu_panel_entry_exit", "coordinating_subjects", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["refresh_ahead_of_change_selection_released_before_list_settles_missing_treated_late",
			"release_unrowed_trigger_participant_ready_without_readiness_condition",
			"wait_hold_invented_contrary_rows"]:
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
		"res://scripts/panel_synchronisation_forms.gd")
	for tok in ["classic synchronisation is", "debug_synchronisation",
			"second_synchronisation_model", "var synchronisation_id",
			"release_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.63"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-68-01-F22-16-48-synchronisation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_48_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
