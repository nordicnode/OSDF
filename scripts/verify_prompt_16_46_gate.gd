extends SceneTree
## Prompt 16.46 gate PARTIAL: panel
## propagation forms, source and
## medium, spread rule, reach, speed,
## attenuation, barrier and extinction
## table. Interim rulings are project-
## chosen, non-classic behind the 1
## open row
## VERIFY-66-01-F22-16-46-propagation
## and template 70.61; a selection
## never propagates into a parent or
## sibling panel that never received
## it, a closed panel's state never
## resurfaces on reopen to confirm an
## unchosen action, spread never
## resumes after save/load from a
## source rowed extinct, and latency is
## never mistaken for extinction. Host
## 16.45 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.45 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_propagation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 or int(c["steps"]) != 4 or int(c["rows"]) != 220 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["medium_rows"]) != 20 \
			or int(c["spread_rows"]) != 20 \
			or int(c["reach_rows"]) != 20 \
			or int(c["speed_rows"]) != 20 \
			or int(c["attenuation_rows"]) != 20 \
			or int(c["barrier_rows"]) != 20 \
			or int(c["amplification_rows"]) != 20 \
			or int(c["extinction_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.propagation_row(surface, form, step)
				if  \
						str(r["panel_propagation"]).is_empty() or str(r["propagation_form"]).is_empty() \
						or not str(r["propagating_subject"]).contains("subject") \
					or not str(r["source_origin"]).contains("source") \
					or not str(r["medium_carrier"]).contains("medium") \
					or not str(r["spread_rule"]).contains("spread") \
					or not str(r["direction_reach"]).contains("reach") \
					or not str(r["speed_rate"]).contains("speed") \
					or not str(r["attenuation_decay"]).contains("attenuation") \
					or not str(r["barrier_blocking"]).contains("barrier") \
					or not str(r["amplification"]).contains("amplification") \
					or not str(r["extinction_end_condition"]).contains("extinction") \
					or not str(r["propagation_recording"]).contains("recording") \
						or not str(r["unknown_no_propagation"]).contains("never shown as propagating") or not str(r["propagation_surface"]).contains("no invented source, medium, speed or attenuation") \
						or str(r["template_cited"]) != "70.61" or str(r["host_cited"]) != "16.45" \
						or str(r["parallel_registers_cited"]) != "140.46 and 444.43 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-66-01-F22-16-46-propagation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.propagation_row("selection_confirmation", "propagating_subject", "spread")["propagating_subject"]).contains("a selection made in one panel propagating into a parent or sibling panel that never received it is rejected") \
			or not str(M.propagation_row("nested_panel_return", "propagating_subject", "extinct")["propagating_subject"]).contains("a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected"):
		fails += 1; lines.append("sibling closed rows")
	if not str(M.propagation_row("panel_opening_closing", "source_origin", "extinct")["source_origin"]).contains("spread resuming after save/load from a source already rowed extinct is rejected") \
			or not str(M.propagation_row("panel_state_resize_mode_change", "extinction_end_condition", "extinct")["extinction_end_condition"]).contains("latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected") \
			or not str(M.propagation_row("menu_list_navigation", "medium_carrier", "origin")["medium_carrier"]).contains("spread through an unrowed medium is rejected"):
		fails += 1; lines.append("extinct latent medium rows")
	if not str(M.propagation_row("menu_list_navigation", "speed_rate", "spread")["speed_rate"]).contains("speed invented contrary to rows is rejected") \
			or not str(M.propagation_row("panel_opening_closing", "attenuation_decay", "spread")["attenuation_decay"]).contains("attenuation invented contrary to rows is rejected"):
		fails += 1; lines.append("speed attenuation rows")
	if not str(M.propagation_row("panel_opening_closing", "propagating_subject", "extinct")["behaviour"]).contains("neither restarts extinct spread nor silently extends live spread beyond its rowed reach") \
			or not str(M.propagation_row("menu_list_navigation", "propagating_subject", "origin")["behaviour"]).contains("no-propagation each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.propagation_row("nope", "propagating_subject", "origin")["standing"]) != "rejected_unknown_surface" \
			or str(M.propagation_row("menu_list_navigation", "nope", "origin")["standing"]) != "rejected_unknown_form" \
			or str(M.propagation_row("menu_list_navigation", "propagating_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["selection_one_panel_propagates_parent_sibling_never_received",
			"closed_panel_state_resurfaces_reopen_confirms_unchosen_action",
			"spread_resumes_save_load_source_rowed_extinct",
			"latency_mistaken_extinction_dormant_discarded_promised_later_spread"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 4:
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
		"res://scripts/panel_propagation_forms.gd")
	for tok in ["classic propagation is", "debug_propagation",
			"second_propagation_model", "var propagation_id",
			"spread_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.61"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-66-01-F22-16-46-propagation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_46_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
