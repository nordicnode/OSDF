extends SceneTree
## Prompt 16.38 gate PARTIAL: panel
## identity forms, room, zone and
## assignment bearer, overlapping
## duplicates and mistaken assignment
## targets. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-58-01-F22-16-38-
## identity and template 70.53;
## overlapping zones never double-count
## one bearer, an assignment never moves
## to an identical bed or room, a resized
## zone never mints a duplicate that
## retains the owner, and a removed room
## assignment never survives onto its
## successor. Host 16.37 cited exactly as
## spec states. Neighbours 16, 16.1 to
## 16.37 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_identity_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 8 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 96 \
			or int(c["bearer_rows"]) != 12 \
			or int(c["marks_rows"]) != 12 \
			or int(c["continuity_rows"]) != 12 \
			or int(c["duplicates_rows"]) != 12 \
			or int(c["mistaken_rows"]) != 12 \
			or int(c["recognition_rows"]) != 12 \
			or int(c["loss_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.identity_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["identity_form"]).is_empty() \
						or not str(r["identity_bearer"]).contains("bearer") \
						or not str(r["identifying_marks"]).contains("marks") \
						or not str(r["unknown_unmapped"]).contains("never shown as the same bearer") \
						or not str(r["feedback_surface"]).contains("no invented bearer, marks or recognition") \
						or str(r["template_cited"]) != "70.53" \
						or str(r["host_cited"]) != "16.37" \
						or str(r["parallel_registers_cited"]) != "140.38 and 444.35 by label only" \
						or str(r["neighbour_cited"]) != "70.29 by label only" \
						or r["verify"] != ["VERIFY-58-01-F22-16-38-identity"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.identity_row("room_zone_designation_removal", "duplicates_copies", "standing")["continuity_through_change"]).contains("overlapping zones double-counting one bearer is rejected") \
			or not str(M.identity_row("bed_seat_table_assignment", "mistaken_identity", "standing")["mistaken_identity"]).contains("an assignment moving to an identical bed or room is rejected"):
		fails += 1; lines.append("overlap and identical rows")
	if not str(M.identity_row("panel_resizing_redesignation", "duplicates_copies", "standing")["duplicates_copies"]).contains("a resized zone minting a duplicate that retains the owner is rejected") \
			or not str(M.identity_row("room_zone_designation_removal", "identity_loss_transfer", "standing")["identity_loss_transfer"]).contains("a removed room assignment surviving onto its successor is rejected"):
		fails += 1; lines.append("duplicate owner and successor rows")
	if not str(M.identity_row("room_zone_designation_removal", "identity_bearer", "across_boundary")["behaviour"]).contains("never silently duplicate, copy, mistake, recognise, lose, transfer or invent") \
			or not str(M.identity_row("room_zone_designation_removal", "identity_bearer", "standing")["behaviour"]).contains("no-identity each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.identity_row("nope", "identity_bearer", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.identity_row("room_zone_designation_removal", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.identity_row("room_zone_designation_removal", "identity_bearer", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["overlapping_zones_double_counting_one_bearer",
			"assignment_moving_identical_bed_room",
			"resized_zone_duplicate_retains_owner",
			"removed_room_assignment_surviving_successor"]:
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
				or (leg["negative_assertions"] as Array).size() != 10:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_identity_forms.gd")
	for tok in ["classic identity is", "debug_identity",
			"second_identity_model", "var identity_id",
			"rebind_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.53"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-58-01-F22-16-38-identity") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_38_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
