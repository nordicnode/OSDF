extends SceneTree
## Prompt 16.36 gate PARTIAL: panel
## capacity forms, room and zone occupancy
## capacity, bed, seat and table
## allocation, stockpile and workshop
## quota and resizing. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-56.22-16-36-capacity and
## template 70.51; a room resized smaller
## never keeps occupants beyond the new
## quota unrecorded, a reserved bed is
## never allocated to another occupant
## while the reservation stands,
## overlapping zones never double-count
## tiles toward 2 capacities, and stored
## goods never overflow a full stockpile
## with no queueing or refusal record.
## Host 16.35 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.35 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_capacity_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 165 \
			or int(c["holder_rows"]) != 15 \
			or int(c["basis_rows"]) != 15 \
			or int(c["quota_rows"]) != 15 \
			or int(c["occupancy_rows"]) != 15 \
			or int(c["headroom_rows"]) != 15 \
			or int(c["allocation_rows"]) != 15 \
			or int(c["overflow_rows"]) != 15 \
			or int(c["queueing_rows"]) != 15 \
			or int(c["sharing_rows"]) != 15 \
			or int(c["expansion_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.capacity_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["capacity_form"]).is_empty() \
						or not str(r["allocation_reservation"]).contains("reserved") \
						or not str(r["sharing_contention"]).contains("2 capacities") \
						or not str(r["capacity_basis"]).contains("no invented classic") \
						or not str(r["unknown_unmapped"]).contains("never shown as unlimited") \
						or not str(r["feedback_surface"]).contains("no invented quota, headroom or allocation") \
						or str(r["template_cited"]) != "70.51" \
						or str(r["host_cited"]) != "16.35" \
						or str(r["parallel_registers_cited"]) != "140.36 and 444.33 by label only" \
						or r["verify"] != ["VERIFY-56.22-16-36-capacity"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.capacity_row("assignment_resizing", "expansion_contraction", "standing")["expansion_contraction"]).contains("occupants keeping places beyond the new quota unrecorded is rejected") \
			or not str(M.capacity_row("beds_tables_seats_offices", "allocation_reservation", "standing")["allocation_reservation"]).contains("allocating a reserved bed to another occupant while the reservation stands is rejected"):
		fails += 1; lines.append("resize and reserved bed rows")
	if not str(M.capacity_row("zone_designation", "sharing_contention", "standing")["sharing_contention"]).contains("double-counting the same tiles toward 2 capacities is rejected") \
			or not str(M.capacity_row("stockpile_workshop_panels", "overflow_full", "standing")["overflow_full"]).contains("overflow with no queueing or refusal record is rejected"):
		fails += 1; lines.append("overlap and overflow rows")
	if not str(M.capacity_row("rooms_zones", "quota_limit", "across_boundary")["behaviour"]).contains("never silently create, end, allocate, reserve, release, admit, waitlist, displace or expand") \
			or not str(M.capacity_row("rooms_zones", "capacity_holder", "standing")["behaviour"]).contains("no-capacity each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.capacity_row("nope", "capacity_holder", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.capacity_row("rooms_zones", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.capacity_row("rooms_zones", "capacity_holder", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["room_resized_smaller_occupants_beyond_quota_unrecorded",
			"owner_reserved_bed_allocated_another_reservation_stands",
			"overlapping_zones_double_count_tiles_two_capacities",
			"stored_goods_overflow_full_stockpile_no_queue_refusal"]:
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
		"res://scripts/panel_capacity_forms.gd")
	for tok in ["classic capacity is", "debug_capacity",
			"second_capacity_model", "var capacity_id",
			"double_count_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.51"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-56.22-16-36-capacity") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_36_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
