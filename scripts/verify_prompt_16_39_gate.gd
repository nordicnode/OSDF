extends SceneTree
## Prompt 16.39 gate PARTIAL: panel
## representation forms, room, zone and
## assignment panel notation, value and
## quality numbers, owner text and
## stored assignment record. Interim
## rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-59-01-F22-16-39-
## representation and template 70.54;
## panel rounding never presents an
## approximate room value as the stored
## value, overlapping assignments never
## render as a single assignment, owner
## text ambiguously matching several
## citizens never resolves silently, and
## a legacy assignment record never
## parses onto the wrong room or zone.
## Host 16.38 cited exactly as spec
## states. Neighbours 16, 16.1 to 16.38
## kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_representation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 or int(c["steps"]) != 3 or int(c["rows"]) != 120 \
			or int(c["subject_rows"]) != 12 or int(c["medium_rows"]) != 12 or int(c["encoding_rows"]) != 12 \
			or int(c["notation_rows"]) != 12 or int(c["canonical_rows"]) != 12 or int(c["fidelity_rows"]) != 12 \
			or int(c["parsing_rows"]) != 12 or int(c["divergence_rows"]) != 12 or int(c["versioning_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.representation_row(surface, form, step)
				if  \
						str(r["designated_area_representation"]).is_empty()or str(r["representation_form"]).is_empty() \
						or not str(r["represented_subject"]).contains("subject") or not str(r["representation_medium_form"]).contains("medium") \
						or not str(r["unknown_unmapped"]).contains("never shown as exact") or not str(r["feedback_surface"]).contains("no invented glyph, text, number, colour, sound or record") \
						or str(r["template_cited"]) != "70.54" or str(r["host_cited"]) != "16.38" \
						or str(r["parallel_registers_cited"]) != "140.39 and 444.36 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-59-01-F22-16-39-representation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.representation_row("value_quality_display", "fidelity_loss_ambiguity", "standing")["fidelity_loss_ambiguity"]).contains("panel rounding presenting an approximate room value as the stored value is rejected") \
			or not str(M.representation_row("room_zone_creation_panel_display", "encoding_scheme", "standing")["represented_subject"]).contains("overlapping assignments rendered as a single assignment is rejected"):
		fails += 1; lines.append("rounding and overlap rows")
	if not str(M.representation_row("assignment_editing", "parsing_decoding", "standing")["fidelity_loss_ambiguity"]).contains("owner text ambiguously matching several citizens stays ambiguous") \
			or not str(M.representation_row("assignment_persistence_save_load", "format_versioning_migration", "standing")["parsing_decoding"]).contains("a legacy assignment record parsed onto the wrong room or zone is rejected"):
		fails += 1; lines.append("owner and legacy rows")
	if not str(M.representation_row("room_zone_creation_panel_display", "represented_subject", "across_boundary")["behaviour"]).contains("never silently approximate, lose, ambiguate, upgrade, downgrade or invent") \
			or not str(M.representation_row("room_zone_creation_panel_display", "represented_subject", "standing")["behaviour"]).contains("no-representation each print as themselves"):
		fails += 1; lines.append("boundary variant rows")
	if str(M.representation_row("nope", "represented_subject", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.representation_row("room_zone_creation_panel_display", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.representation_row("room_zone_creation_panel_display", "represented_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["panel_rounding_approximate_value_as_stored",
			"overlapping_assignments_rendered_single",
			"owner_text_ambiguous_several_citizens",
			"legacy_record_parsed_wrong_room_zone"]:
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
		"res://scripts/panel_representation_forms.gd")
	for tok in ["classic representation is", "debug_representation",
			"second_representation_model", "var representation_id",
			"resolve_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.54"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	if reg.count("ID: VERIFY-59-01-F22-16-39-representation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_39_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
