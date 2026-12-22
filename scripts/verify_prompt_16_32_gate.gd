extends SceneTree
## Prompt 16.32 gate PARTIAL: panel
## authority forms, who may designate,
## assign, resize or revoke rooms, zones,
## stockpiles, burrows and locations.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-52.22-16-32-authority and template
## 70.47; overlap is contested control
## resolved by rowed rule citing round 35,
## never by drawing order, burrow binding
## only under a grant row with alert
## override only under an alert grant,
## refusal distinct from no-authority and
## overridden, revoked distinct from
## expired citing round 47 mid-act.
## Host 16.31 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.31 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_authority_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 7 forms x 3
	# steps = 105 rows (15 holder, 15 grant,
	# 15 contested, 15 override, 15 transfer,
	# 15 boundary, 15 toggles, 0 impossible);
	# exactly 3 hazards; 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 7 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 105 \
			or int(c["holder_rows"]) != 15 \
			or int(c["grant_rows"]) != 15 \
			or int(c["contested_rows"]) != 15 \
			or int(c["override_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["boundary_rows"]) != 15 \
			or int(c["toggle_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.authority_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["standing"]) not in ["holder_rooms", "grant_rooms", "contested_rooms", "override_rooms", "transfer_rooms", "boundary_rooms", "toggles_rooms", "holder_zones", "grant_zones", "contested_zones", "override_zones", "transfer_zones", "boundary_zones", "toggles_zones", "holder_stockpiles", "grant_stockpiles", "contested_stockpiles", "override_stockpiles", "transfer_stockpiles", "boundary_stockpiles", "toggles_stockpiles", "holder_burrows", "grant_burrows", "contested_burrows", "override_burrows", "transfer_burrows", "boundary_burrows", "toggles_burrows", "holder_location", "grant_location", "contested_location", "override_location", "transfer_location", "boundary_location", "toggles_location"] \
						or str(r["authority_form"]).is_empty() \
						or not str(r["holder_source_scope"]).contains("source player") \
						or not str(r["grant_delegation_revocation"]).contains("round 47") \
						or not str(r["contested_control"]).contains("round 35") \
						or not str(r["contested_control"]).contains("drawing order") \
						or not str(r["override_refusal"]).contains("no-authority") \
						or not str(r["transfer_death_appointment_absence"]).contains("appointment") \
						or not str(r["player_simulation_boundary"]).contains("player acts recorded as authority acts") \
						or not str(r["forbidden_allowed_toggles"]).contains("authority act naming holder, source and scope") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as authorised") \
						or not str(r["joint_authority"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented holder, grant or transfer") \
						or str(r["template_cited"]) != "70.47" \
						or str(r["host_cited"]) != "16.31" \
						or str(r["parallel_registers_cited"]) != "140.32 and 444.29 by label only" \
						or r["verify"] != ["VERIFY-52.22-16-32-authority"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: granted,
	# delegated, revoked, contested,
	# overridden, refused, expired and
	# no-authority cases, room refusal and
	# death, overlap never by drawing order,
	# burrow grant and alert override,
	# location vacancy, persistence.
	if not str(M.authority_row("rooms", "override_refusal", "standing")["override_refusal"]).contains("assigned owner may refuse a room") \
			or not str(M.authority_row("rooms", "transfer_death_appointment_absence", "standing")["transfer_death_appointment_absence"]).contains("no inheritance") \
			or not str(M.authority_row("rooms", "holder_source_scope", "standing")["holder_source_scope"]).contains("never the power to designate, resize or revoke"):
		fails += 1; lines.append("room rows")
	if not str(M.authority_row("zones", "contested_control", "on_change")["contested_control"]).contains("never by drawing order") \
			or not str(M.authority_row("stockpiles", "contested_control", "standing")["contested_control"]).contains("whose settings override whose") \
			or not str(M.authority_row("burrows", "holder_source_scope", "standing")["holder_source_scope"]).contains("only under that grant row"):
		fails += 1; lines.append("contested burrow rows")
	if not str(M.authority_row("burrows", "contested_control", "standing")["contested_control"]).contains("alert burrow the player has granted overrides") \
			or not str(M.authority_row("location_designation", "transfer_death_appointment_absence", "standing")["transfer_death_appointment_absence"]).contains("role prints vacant") \
			or not str(M.authority_row("burrows", "grant_delegation_revocation", "standing")["grant_delegation_revocation"]).contains("expired, never revoked"):
		fails += 1; lines.append("alert location rows")
	if not str(M.authority_row("burrows", "grant_delegation_revocation", "across_boundary")["behaviour"]).contains("never silently grant, revoke, expire, transfer or unbind") \
			or not str(M.authority_row("rooms", "holder_source_scope", "standing")["behaviour"]).contains("no-authority each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.authority_row("nope", "contested_control", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.authority_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.authority_row("rooms", "contested_control", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["designation_seized_or_revoked_by_unrowed_actor",
			"overlapping_designations_resolved_by_drawing_order",
			"burrow_authority_binding_citizens_with_no_grant_row"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 3:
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
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_authority_forms.gd")
	for tok in ["classic authority is", "debug_authority",
			"second_authority_model", "var authority_id",
			"last_drawn_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.47"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.31 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.32
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-52.22-16-32-authority") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_32_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
