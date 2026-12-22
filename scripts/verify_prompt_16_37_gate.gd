extends SceneTree
## Prompt 16.37 gate PARTIAL: panel
## reversibility forms, room and zone
## designation undo, acted-on point of no
## return, designation restoration
## exactness. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-57-01-F22-16-37-
## reversibility and template 70.52; goods
## hauled under interim settings are never
## teleported back on undo, a removed
## designation is never restored with
## bounds no row preserved, an absent
## prior occupant is never silently
## replaced in a restored assignment, and
## value gained during interim use is
## never erased by designation undo.
## Host 16.36 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.36 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_reversibility_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 120 \
			or int(c["subject_rows"]) != 12 \
			or int(c["mode_rows"]) != 12 \
			or int(c["noreturn_rows"]) != 12 \
			or int(c["window_rows"]) != 12 \
			or int(c["reverser_rows"]) != 12 \
			or int(c["exactness_rows"]) != 12 \
			or int(c["retained_rows"]) != 12 \
			or int(c["partial_rows"]) != 12 \
			or int(c["redo_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.reversibility_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["reversibility_form"]).is_empty() \
						or not str(r["exactness_restoration"]).contains("exact") \
						or not str(r["side_effects_retained"]).contains("retained") \
						or not str(r["reverser"]).contains("no-reversal rows carry no mode, window or reverser") \
						or not str(r["unknown_unmapped"]).contains("never shown as a general undo") \
						or not str(r["feedback_surface"]).contains("no invented mode, window or reverser") \
						or str(r["template_cited"]) != "70.52" \
						or str(r["host_cited"]) != "16.36" \
						or str(r["parallel_registers_cited"]) != "140.37 and 444.34 by label only" \
						or r["verify"] != ["VERIFY-57-01-F22-16-37-reversibility"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.reversibility_row("stockpile_workshop_settings", "side_effects_retained", "standing")["side_effects_retained"]).contains("goods hauled under interim settings teleported back on undo is rejected") \
			or not str(M.reversibility_row("room_zone_designation_removal", "exactness_restoration", "standing")["exactness_restoration"]).contains("a removed designation restored with bounds no row preserved is rejected"):
		fails += 1; lines.append("teleport and bounds rows")
	if not str(M.reversibility_row("bed_seat_table_assignment", "exactness_restoration", "standing")["exactness_restoration"]).contains("an absent prior occupant silently replaced in a restored assignment is rejected") \
			or not str(M.reversibility_row("panel_resizing_redesignation", "side_effects_retained", "standing")["side_effects_retained"]).contains("value gained during interim use erased by designation undo is rejected"):
		fails += 1; lines.append("absent occupant and value rows")
	if not str(M.reversibility_row("room_zone_designation_removal", "reversal_mode", "across_boundary")["behaviour"]).contains("never silently reverse, restore, compensate, redo, expire or invent") \
			or not str(M.reversibility_row("room_zone_designation_removal", "reversible_subject", "standing")["behaviour"]).contains("no-reversal each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.reversibility_row("nope", "reversible_subject", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.reversibility_row("room_zone_designation_removal", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.reversibility_row("room_zone_designation_removal", "reversible_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["goods_hauled_interim_teleported_back_undo",
			"removed_designation_restored_bounds_no_row",
			"absent_prior_occupant_silently_replaced_restored",
			"value_gained_interim_erased_undo"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 4:
		fails += 1; lines.append("hazard count %d" % M.HAZARDS.size())
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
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
		"res://scripts/panel_reversibility_forms.gd")
	for tok in ["classic undo is", "debug_reversibility",
			"second_reversibility_model", "var reversibility_id",
			"teleport_back_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.52"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-57-01-F22-16-37-reversibility") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_37_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
