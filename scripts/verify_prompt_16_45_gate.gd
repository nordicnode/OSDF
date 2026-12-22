extends SceneTree
## Prompt 16.45 gate PARTIAL: panel
## feedback forms, sensed variable
## and setpoint, comparator,
## controller, response, gain, delay
## and stability table. Interim
## rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-65-01-F22-16-45-feedback
## and template 70.60; a list never
## re-sorts under the selection so
## the highlighted entry changes
## without input, displayed totals
## never drive a correction against a
## stale value, filter saturation
## never hides entries while the
## panel presents as showing the
## full regulated set, a loop never
## responds to an unsensed variable
## or unrowed setpoint, and gain or
## delay is never invented contrary
## to rows. Host 16.44 cited exactly
## as spec states. Neighbours 16,
## 16.1 to 16.44 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_feedback_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 12 or int(c["steps"]) != 4 or int(c["rows"]) != 288 \
			or int(c["subject_rows"]) != 24 or int(c["sensed_rows"]) != 24 or int(c["sensor_rows"]) != 24 \
			or int(c["setpoint_rows"]) != 24 or int(c["comparator_rows"]) != 24 or int(c["controller_rows"]) != 24 \
			or int(c["response_rows"]) != 24 or int(c["gain_rows"]) != 24 or int(c["delay_rows"]) != 24 \
			or int(c["stability_rows"]) != 24 or int(c["saturation_rows"]) != 24 or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 11:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.feedback_row(surface, form, step)
				if  \
						str(r["panel_feedback"]).is_empty() or str(r["feedback_form"]).is_empty() \
						or not str(r["regulated_subject"]).contains("subject") or not str(r["sensed_variable"]).contains("sensed") \
						or not str(r["sensor_source"]).contains("sensor") or not str(r["setpoint_target"]).contains("setpoint") \
						or not str(r["comparator_threshold"]).contains("comparator") or not str(r["controller_decision_rule"]).contains("controller") \
						or not str(r["response_actuator"]).contains("response") or not str(r["gain_response_strength"]).contains("gain") \
						or not str(r["delay_lag"]).contains("delay") or not str(r["stability_oscillation_overshoot"]).contains("stability") \
						or not str(r["saturation"]).contains("saturation") or not str(r["feedback_recording"]).contains("recording") \
						or not str(r["unknown_no_feedback"]).contains("never shown as regulated") or not str(r["feedback_surface"]).contains("no invented sensed variable, setpoint, gain or delay") \
						or str(r["template_cited"]) != "70.60" or str(r["host_cited"]) != "16.44" \
						or str(r["parallel_registers_cited"]) != "140.45 and 444.42 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-65-01-F22-16-45-feedback"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.feedback_row("sorting_filtering_list_panels", "regulated_subject", "respond")["regulated_subject"]).contains("a list re-sorting under the selection so the highlighted entry changes without any input is rejected") \
			or not str(M.feedback_row("status_stocks_panels", "sensor_source", "sense")["sensor_source"]).contains("displayed totals lagging the sensed state and driving a correction against a stale value is rejected"):
		fails += 1; lines.append("resort stale rows")
	if not str(M.feedback_row("noble_justice_panels", "saturation", "respond")["saturation"]).contains("filter saturation hiding entries while the panel presents as showing the full regulated set is rejected") \
			or not str(M.feedback_row("unit_job_lists", "sensed_variable", "sense")["sensed_variable"]).contains("a loop responding to an unsensed variable is rejected") \
			or not str(M.feedback_row("military_squad_panels", "setpoint_target", "compare")["setpoint_target"]).contains("a loop responding to an unrowed setpoint is rejected"):
		fails += 1; lines.append("saturation unsensed rows")
	if not str(M.feedback_row("panel_refresh_state_change", "gain_response_strength", "respond")["gain_response_strength"]).contains("gain invented contrary to rows is rejected") \
			or not str(M.feedback_row("panel_refresh_state_change", "delay_lag", "respond")["delay_lag"]).contains("delay invented contrary to rows is rejected"):
		fails += 1; lines.append("gain delay rows")
	if not str(M.feedback_row("status_stocks_panels", "regulated_subject", "respond")["behaviour"]).contains("never silently sense, compare, decide, respond or saturate") \
			or not str(M.feedback_row("unit_job_lists", "regulated_subject", "sense")["behaviour"]).contains("no-feedback each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.feedback_row("nope", "regulated_subject", "sense")["standing"]) != "rejected_unknown_surface" \
			or str(M.feedback_row("unit_job_lists", "nope", "sense")["standing"]) != "rejected_unknown_form" \
			or str(M.feedback_row("unit_job_lists", "regulated_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["list_resorts_under_selection_highlight_changes_without_input",
			"displayed_totals_lag_sensed_state_correction_against_stale_value",
			"filter_saturation_hides_entries_panel_presents_full_regulated_set",
			"loop_responds_to_unsensed_variable_or_unrowed_setpoint",
			"gain_or_delay_invented_contrary_to_rows"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 5:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 11:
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
		"res://scripts/panel_feedback_forms.gd")
	for tok in ["classic feedback is", "debug_feedback",
			"second_feedback_model", "var feedback_id",
			"regulate_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.60"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-65-01-F22-16-45-feedback") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_45_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
