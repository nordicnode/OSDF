extends SceneTree
## Prompt 16.27 gate PARTIAL: panel failure
## forms, failed room/zone assignment and
## value-recalculation recovery. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-47.22-16-27-failure and template
## 70.42; partial zones roll back whole,
## prior assignments are restored never
## cleared silently, stale values are marked
## stale never current, and refused edits
## surface why. Neighbours 16, 16.1 to 16.26
## kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_failure_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 surfaces x 8 forms x 3
	# failure points = 96 rows (8 partial or
	# prior-restored, 12 atomicity, 4 rollback,
	# 4 forward-repair-only, 12 retry, 4
	# degraded, 12 corruption, 12 surfaced, 12
	# recovery, 16 impossible); 4 hazards; 5
	# fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 8 \
			or int(c["failure_points"]) != 3 \
			or int(c["rows"]) != 96 \
			or int(c["partial_zone_rolled_back_rows"]) != 2 \
			or int(c["partial_recalc_discarded_rows"]) != 2 \
			or int(c["prior_assignment_restored_rows"]) != 2 \
			or int(c["partial_edit_refused_rows"]) != 2 \
			or int(c["atomic_rows"]) != 12 \
			or int(c["rollback_rows"]) != 4 \
			or int(c["forward_repair_only_rows"]) != 4 \
			or int(c["idempotent_retry_rows"]) != 12 \
			or int(c["degraded_rows"]) != 4 \
			or int(c["corruption_rows"]) != 12 \
			or int(c["surfaced_rows"]) != 12 \
			or int(c["recovery_rows"]) != 12 \
			or int(c["impossible_rows"]) != 16 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for point in M.FAILURE_POINTS:
				var r: Dictionary = M.failure_row(surface, form, point)
				if str(r["operation_failure_classes"]).is_empty() \
						or str(r["standing"]) not in ["partial_zone_rolled_back", "partial_recalc_discarded", "prior_assignment_restored", "partial_edit_refused", "atomic_whole_zone", "atomic_whole_recalc", "atomic_single_assignment", "atomic_single_edit", "rollback_whole", "rollback_last_value", "rollback_prior_assignment", "rollback_whole_edit", "forward_repair_only", "idempotent_retry", "degraded_room_function", "degraded_stale_value", "corruption_detected", "surfaced_with_reason", "recovery_invariant", "impossible"] \
						or str(r["failure_form"]).is_empty() \
						or str(r["atomicity_unit_intermediates"]).is_empty() \
						or str(r["persisted_vs_undone"]).is_empty() \
						or str(r["rollback_vs_forward_repair"]).is_empty() \
						or str(r["behaviour"]).is_empty() \
						or not str(r["retry_idempotence_bound_loop"]).contains("bound is 3 attempts") \
						or str(r["degraded_mode_bounds"]).is_empty() \
						or str(r["corruption_detection"]).is_empty() \
						or not str(r["error_surfacing_vs_swallow"]).contains("no invented outcome") \
						or str(r["recovery_procedure_invariants"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or str(r["feedback_surface"]).is_empty() \
						or not str(r["save_load_retire_mode_fate"]).contains("never cleared by loading") \
						or str(r["template_cited"]) != "70.42" \
						or str(r["host_cited"]) != "16.26" \
						or r["verify"] != ["VERIFY-47.22-16-27-failure"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + point)
	# Spec Check in table form: overlap and
	# invalid tiles roll back whole, prior
	# assignment restored, corrupt value inputs
	# refuse with stale marked, refused edits
	# surface why, retry idempotent bounded.
	if not str(M.failure_row("room_zone_definition_assignment", "partial_failure", "during")["rollback_vs_forward_repair"]).contains("rolls back the partial zone whole") \
			or not str(M.failure_row("room_zone_definition_assignment", "corruption_detection", "during")["corruption_detection"]).contains("orphaned tiles"):
		fails += 1; lines.append("zone failure rows")
	if not str(M.failure_row("occupant_assignment", "partial_failure", "during")["persisted_vs_undone"]).contains("prior assignment persists") \
			or str(M.failure_row("occupant_assignment", "degraded_operation", "during")["standing"]) != "impossible":
		fails += 1; lines.append("occupant rows")
	if not str(M.failure_row("value_calculation", "degraded_operation", "after")["degraded_mode_bounds"]).contains("marked stale") \
			or not str(M.failure_row("value_calculation", "corruption_detection", "before")["corruption_detection"]).contains("value-contradicting"):
		fails += 1; lines.append("value rows")
	if not str(M.failure_row("panel_edits", "error_surfacing_vs_silent_swallow", "before")["error_surfacing_vs_swallow"]).contains("why assignment was refused") \
			or not str(M.failure_row("panel_edits", "retry_idempotence", "after")["behaviour"]).contains("changes nothing further"):
		fails += 1; lines.append("edit retry rows")
	if str(M.failure_row("room_zone_definition_assignment", "partial_failure", "before")["standing"]) != "impossible" \
			or str(M.failure_row("value_calculation", "rollback_vs_forward_repair", "after")["standing"]) != "forward_repair_only" \
			or str(M.failure_row("panel_edits", "degraded_operation", "during")["standing"]) != "impossible":
		fails += 1; lines.append("impossible rows")
	if str(M.failure_row("nope", "partial_failure", "during")["standing"]) != "rejected_unknown_surface" \
			or str(M.failure_row("panel_edits", "nope", "during")["standing"]) != "rejected_unknown_form" \
			or str(M.failure_row("panel_edits", "partial_failure", "nope")["standing"]) != "rejected_unknown_failure_point":
		fails += 1; lines.append("rejects")
	for hazard in ["partial_zones_left_standing_without_a_row",
			"failed_assignment_clearing_prior_assignment_silently",
			"stale_values_presented_as_current",
			"refused_edits_with_no_reason_surfaced"]:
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
		"res://scripts/panel_failure_forms.gd")
	for tok in ["classic failure is", "debug_failure",
			"second_failure_model", "var failure_id",
			"silent_swallow_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.42"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.26 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.27
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-47.22-16-27-failure") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_27_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
