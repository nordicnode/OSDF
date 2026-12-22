extends SceneTree
## Prompt 16.33 gate PARTIAL: panel
## obligation forms, duties created by room,
## zone, burrow and location assignment and
## breach or excuse on non-compliance.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-53.22-16-33-obligation and template
## 70.48; a burrow assignee excused for
## leaving to eat is never sanctioned, an
## unstaffed location always has a named
## appointment obligor, a stockpile duty
## never duplicates across zones, and a dead
## assignee's room duty transfers at once.
## Host 16.32 cited exactly as spec states.
## Neighbours 16, 16.1 to 16.32 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_obligation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 11 forms x 3
	# steps = 165 rows (15 source, 15 obligor,
	# 15 standard, 15 discharge, 15 breach,
	# 15 excuse, 15 sanction, 15 delegation,
	# 15 transfer, 15 conflict, 15 boundary,
	# 0 impossible); exactly 4 hazards;
	# 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 165 \
			or int(c["source_rows"]) != 15 \
			or int(c["obligor_rows"]) != 15 \
			or int(c["standard_rows"]) != 15 \
			or int(c["discharge_rows"]) != 15 \
			or int(c["breach_rows"]) != 15 \
			or int(c["excuse_rows"]) != 15 \
			or int(c["sanction_rows"]) != 15 \
			or int(c["delegation_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["conflict_rows"]) != 15 \
			or int(c["boundary_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.obligation_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["standing"]) not in ["source_rooms", "obligor_rooms", "standard_rooms", "discharge_rooms", "breach_rooms", "excuse_rooms", "sanction_rooms", "delegation_rooms", "transfer_rooms", "conflict_rooms", "boundary_rooms", "source_zones", "obligor_zones", "standard_zones", "discharge_zones", "breach_zones", "excuse_zones", "sanction_zones", "delegation_zones", "transfer_zones", "conflict_zones", "boundary_zones", "source_stockpiles", "obligor_stockpiles", "standard_stockpiles", "discharge_stockpiles", "breach_stockpiles", "excuse_stockpiles", "sanction_stockpiles", "delegation_stockpiles", "transfer_stockpiles", "conflict_stockpiles", "boundary_stockpiles", "source_burrows", "obligor_burrows", "standard_burrows", "discharge_burrows", "breach_burrows", "excuse_burrows", "sanction_burrows", "delegation_burrows", "transfer_burrows", "conflict_burrows", "boundary_burrows", "source_location", "obligor_location", "standard_location", "discharge_location", "breach_location", "excuse_location", "sanction_location", "delegation_location", "transfer_location", "conflict_location", "boundary_location"] \
						or str(r["obligation_form"]).is_empty() \
						or not str(r["duty_source"]).contains("duty source interim") \
						or not str(r["obligor_obligee"]).contains("obligor") \
						or not str(r["obligor_obligee"]).contains("obligee") \
						or not str(r["performance_standard_deadline"]).contains("deadline") \
						or not str(r["discharge_fulfilment"]).contains("fulfilled is distinct from discharged") \
						or not str(r["breach_default"]).contains("breached is distinct from excused") \
						or not str(r["excuse_impossibility"]).contains("excused is distinct from no-obligation") \
						or not str(r["sanction_remedy"]).contains("no sanction is recorded in words") \
						or not str(r["sanction_remedy"]).contains("never sanctioned") \
						or not str(r["delegation_substitution"]).contains("substitut") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("death") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("appointment") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("absence") \
						or not str(r["conflicting_duties"]).contains("round 35") \
						or not str(r["player_simulation_boundary"]).contains("player acts") \
						or not str(r["player_simulation_boundary"]).contains("never invents") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as binding") \
						or not str(r["joint_obligation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented obligor, deadline or sanction") \
						or str(r["template_cited"]) != "70.48" \
						or str(r["host_cited"]) != "16.32" \
						or str(r["parallel_registers_cited"]) != "140.33 and 444.30 by label only" \
						or r["verify"] != ["VERIFY-53.22-16-33-obligation"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: fulfilled,
	# pending, overdue, breached, excused,
	# discharged, transferred and
	# no-obligation cases, dead assignee room
	# duty transfer, stockpile duty never
	# duplicated, burrow eat excuse never
	# sanctioned, location obligor,
	# persistence.
	if not str(M.obligation_row("rooms", "transfer_inheritance_death_appointment_absence", "standing")["transfer_inheritance_death_appointment_absence"]).contains("never left on the dead assignee") \
			or not str(M.obligation_row("rooms", "duty_source", "standing")["duty_source"]).contains("duty to occupy") \
			or not str(M.obligation_row("rooms", "delegation_substitution", "standing")["delegation_substitution"]).contains("occupancy is personal"):
		fails += 1; lines.append("room rows")
	if not str(M.obligation_row("stockpiles", "duty_source", "standing")["duty_source"]).contains("never duplicates across zones") \
			or not str(M.obligation_row("stockpiles", "obligor_obligee", "standing")["obligor_obligee"]).contains("exactly 1 obligor") \
			or not str(M.obligation_row("burrows", "excuse_impossibility", "standing")["excuse_impossibility"]).contains("leaving to eat"):
		fails += 1; lines.append("stockpile burrow rows")
	if not str(M.obligation_row("burrows", "sanction_remedy", "standing")["sanction_remedy"]).contains("left to eat where excuse was rowed, is never sanctioned") \
			or not str(M.obligation_row("location_designation", "obligor_obligee", "standing")["obligor_obligee"]).contains("never unstaffed with no obligor") \
			or not str(M.obligation_row("location_designation", "breach_default", "standing")["breach_default"]).contains("never breached against nobody"):
		fails += 1; lines.append("sanction location rows")
	if not str(M.obligation_row("burrows", "excuse_impossibility", "across_boundary")["behaviour"]).contains("never silently create, discharge, breach, excuse, sanction, delegate or transfer") \
			or not str(M.obligation_row("rooms", "duty_source", "standing")["behaviour"]).contains("no-obligation each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.obligation_row("nope", "duty_source", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.obligation_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.obligation_row("rooms", "duty_source", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["burrow_assignee_sanctioned_leaving_to_eat_excuse_rowed",
			"location_unstaffed_no_obligor",
			"stockpile_duty_duplicating_across_zones",
			"dead_assignee_room_duty_never_transferred"]:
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
		"res://scripts/panel_obligation_forms.gd")
	for tok in ["classic obligation is", "debug_obligation",
			"second_obligation_model", "var obligation_id",
			"sanctioned_for_eating"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.48"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.32 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.33
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-53.22-16-33-obligation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_33_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
