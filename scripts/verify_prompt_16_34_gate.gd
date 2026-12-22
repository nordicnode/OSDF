extends SceneTree
## Prompt 16.34 gate PARTIAL: panel risk
## forms, unsafe-designation exposure for
## occupants and stores, occupancy windows,
## mitigation and residual risk. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-54.22-16-34-risk and template
## 70.49; an occupant gathered into danger
## by their own zone gets a warning before
## designation takes effect, a burrow over
## its hazard does not exclude it,
## hazardous stockpile adjacency always has
## a warning row, and realised harm inside
## a refuge is never recorded as though the
## refuge had held. Host 16.33 cited exactly
## as spec states. Neighbours 16, 16.1 to
## 16.33 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_risk_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 surfaces x 11 forms x 3
	# steps = 165 rows (15 hazard, 15 exposed,
	# 15 window, 15 probability, 15 severity,
	# 15 warning, 15 mitigation, 15 residual,
	# 15 acceptance, 15 transfer, 15 realised,
	# 0 impossible); exactly 4 hazards;
	# 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 165 \
			or int(c["hazard_rows"]) != 15 \
			or int(c["exposed_rows"]) != 15 \
			or int(c["window_rows"]) != 15 \
			or int(c["probability_rows"]) != 15 \
			or int(c["severity_rows"]) != 15 \
			or int(c["warning_rows"]) != 15 \
			or int(c["mitigation_rows"]) != 15 \
			or int(c["residual_rows"]) != 15 \
			or int(c["acceptance_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["realised_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.risk_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["standing"]) not in ["hazard_rooms", "exposed_rooms", "window_rooms", "probability_rooms", "severity_rooms", "warning_rooms", "mitigation_rooms", "residual_rooms", "acceptance_rooms", "transfer_rooms", "realised_rooms", "hazard_zones", "exposed_zones", "window_zones", "probability_zones", "severity_zones", "warning_zones", "mitigation_zones", "residual_zones", "acceptance_zones", "transfer_zones", "realised_zones", "hazard_stockpiles", "exposed_stockpiles", "window_stockpiles", "probability_stockpiles", "severity_stockpiles", "warning_stockpiles", "mitigation_stockpiles", "residual_stockpiles", "acceptance_stockpiles", "transfer_stockpiles", "realised_stockpiles", "hazard_burrows", "exposed_burrows", "window_burrows", "probability_burrows", "severity_burrows", "warning_burrows", "mitigation_burrows", "residual_burrows", "acceptance_burrows", "transfer_burrows", "realised_burrows", "hazard_location", "exposed_location", "window_location", "probability_location", "severity_location", "warning_location", "mitigation_location", "residual_location", "acceptance_location", "transfer_location", "realised_location"] \
						or str(r["risk_form"]).is_empty() \
						or not str(r["hazard_source"]).contains("hazard source interim") \
						or not str(r["exposed_party_asset"]).contains("exposed party") \
						or not str(r["exposed_party_asset"]).contains("stored asset") \
						or not str(r["exposure_window_pathway"]).contains("exposure window") \
						or not str(r["exposure_window_pathway"]).contains("occupancy window") \
						or not str(r["probability_likelihood_basis"]).contains("no invented classic risk numbers") \
						or not str(r["severity_consequence"]).contains("severity") \
						or not str(r["detectability_warning"]).contains("warning") \
						or not str(r["mitigation_prevention"]).contains("mitigation") \
						or not str(r["mitigation_prevention"]).contains("round 53") \
						or not str(r["residual_risk"]).contains("residual risk") \
						or not str(r["residual_risk"]).contains("distinct from accepted") \
						or not str(r["risk_acceptance_tolerance"]).contains("acceptance") \
						or not str(r["risk_acceptance_tolerance"]).contains("tolerance") \
						or not str(r["transfer_sharing"]).contains("unnamed party is rejected") \
						or not str(r["realised_harm_recording"]).contains("realised harm") \
						or not str(r["realised_harm_recording"]).contains("distinct from averted") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as safe") \
						or not str(r["joint_risk"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented hazard, warning, mitigation or tolerance") \
						or str(r["template_cited"]) != "70.49" \
						or str(r["host_cited"]) != "16.33" \
						or str(r["parallel_registers_cited"]) != "140.34 and 444.31 by label only" \
						or r["verify"] != ["VERIFY-54.22-16-34-risk"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: exposed,
	# unexposed, mitigated, residual, accepted,
	# realised, averted and no-risk cases, zone
	# gathering warning, burrow over hazard,
	# stockpile adjacency warning, realised
	# harm in refuge, persistence.
	if not str(M.risk_row("zones", "detectability_warning", "standing")["detectability_warning"]).contains("before the designation taking effect") \
			or not str(M.risk_row("zones", "hazard_source", "standing")["hazard_source"]).contains("occupant gathered into danger by their own zone") \
			or not str(M.risk_row("burrows", "hazard_source", "standing")["hazard_source"]).contains("does not exclude it"):
		fails += 1; lines.append("zone burrow rows")
	if not str(M.risk_row("stockpiles", "detectability_warning", "standing")["detectability_warning"]).contains("hazardous stockpile adjacency with no warning row is rejected") \
			or not str(M.risk_row("stockpiles", "mitigation_prevention", "standing")["mitigation_prevention"]).contains("separation") \
			or not str(M.risk_row("burrows", "realised_harm_recording", "standing")["realised_harm_recording"]).contains("never recorded as though the refuge had held"):
		fails += 1; lines.append("stockpile refuge rows")
	if not str(M.risk_row("rooms", "exposure_window_pathway", "standing")["exposure_window_pathway"]).contains("occupancy window") \
			or not str(M.risk_row("location_designation", "risk_acceptance_tolerance", "standing")["risk_acceptance_tolerance"]).contains("never accepts risk merely by attending") \
			or not str(M.risk_row("burrows", "exposure_window_pathway", "standing")["exposure_window_pathway"]).contains("merely names a refuge"):
		fails += 1; lines.append("room location rows")
	if not str(M.risk_row("burrows", "realised_harm_recording", "across_boundary")["behaviour"]).contains("never silently create, end, mitigate, accept, transfer or realise") \
			or not str(M.risk_row("rooms", "hazard_source", "standing")["behaviour"]).contains("no-risk each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.risk_row("nope", "hazard_source", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.risk_row("rooms", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.risk_row("rooms", "hazard_source", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["occupant_gathered_into_danger_by_own_zone",
			"burrow_designated_over_hazard_meant_to_exclude",
			"hazardous_stockpile_adjacency_no_warning_row",
			"realised_harm_in_refuge_recorded_refuge_held"]:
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
		"res://scripts/panel_risk_forms.gd")
	for tok in ["classic risk is", "debug_risk",
			"second_risk_model", "var risk_id",
			"refuge_held_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.49"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.33 down to 16/16.1.
	var neighbours := {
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
		"16.3": "res://scripts/building_contents.gd",
		"16/16.2": "res://scripts/inspection_modes.gd",
		"16.1": "res://scripts/view_mode_actions.gd"}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	# Register: 1 VERIFY row once, owner 16.34
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-54.22-16-34-risk") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_34_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
