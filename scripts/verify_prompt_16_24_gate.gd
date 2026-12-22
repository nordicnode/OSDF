extends SceneTree
## Prompt 16.24 gate PARTIAL: panel symmetry
## forms, owner/owned and assignment
## reciprocity, unassign inverse asymmetry.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-44.22-16-24-symmetry and template
## 70.39; one-way never renders as mutual,
## unassign restores nothing no row
## preserved, and no spouse or noble link
## shows a back-reference it does not
## carry. Neighbours 16, 16.1 to 16.23 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_symmetry_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 surfaces x 4 forms =
	# 16 rows (3 reciprocal back-reference, 3
	# one-way, 4 asymmetric visibility, 3
	# inverse pair, 3 impossible); 3 hazards;
	# 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 4 \
			or int(c["rows"]) != 16 \
			or int(c["reciprocal_back_reference_rows"]) != 3 \
			or int(c["one_way_rows"]) != 3 \
			or int(c["asymmetric_visibility_rows"]) != 4 \
			or int(c["inverse_pair_rows"]) != 3 \
			or int(c["impossible_rows"]) != 3 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			var r: Dictionary = M.symmetry_row(surface, form)
			if str(r["subject_surface_class"]).is_empty() \
					or str(r["standing"]) not in ["reciprocal_back_reference", "one_way", "asymmetric_visibility", "inverse_pair", "impossible"] \
					or str(r["parties_or_sides"]).is_empty() \
					or str(r["direction_form"]).is_empty() \
					or str(r["forward_rule_effect"]).is_empty() \
					or str(r["reverse_rule_effect"]).is_empty() \
					or str(r["back_reference_and_rendering_per_side"]).is_empty() \
					or str(r["reciprocal_obligation"]).is_empty() \
					or not str(r["mirrored_rotated_sign_orientation"]).contains("no mirrored") \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("without symmetrising") \
					or str(r["template_cited"]) != "70.39" \
					or str(r["host_cited"]) != "16.23" \
					or r["verify"] != ["VERIFY-44.22-16-24-symmetry"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + surface + form)
	# Spec Check in table form: one-way never
	# mutual, unassign restores nothing,
	# spouse reciprocal, noble never mutual,
	# visibility asymmetry is not existence
	# asymmetry.
	if not str(M.symmetry_row("room_building_assignment", "one_way")["reverse_rule_effect"]).contains("never rendering the relation as mutual") \
			or not str(M.symmetry_row("owner_owned", "one_way")["reverse_rule_effect"]).contains("no reverse effect") \
			or not str(M.symmetry_row("noble_subject", "one_way")["reciprocal_obligation"]).contains("no reciprocal obligation"):
		fails += 1; lines.append("one way rows")
	if not str(M.symmetry_row("room_building_assignment", "assign_unassign_inverse")["forward_rule_effect"]).contains("names what it displaces") \
			or not str(M.symmetry_row("room_building_assignment", "assign_unassign_inverse")["reverse_rule_effect"]).contains("restores nothing") \
			or not str(M.symmetry_row("owner_owned", "assign_unassign_inverse")["direction_form"]).contains("never an exact undo"):
		fails += 1; lines.append("inverse asymmetry")
	if str(M.symmetry_row("spouse", "reciprocal")["standing"]) != "reciprocal_back_reference" \
			or not str(M.symmetry_row("spouse", "reciprocal")["reverse_rule_effect"]).contains("same standing") \
			or not str(M.symmetry_row("noble_subject", "asymmetric_visibility")["direction_form"]).contains("apart from asymmetric existence"):
		fails += 1; lines.append("spouse noble visibility")
	if str(M.symmetry_row("noble_subject", "reciprocal")["standing"]) != "impossible" \
			or str(M.symmetry_row("spouse", "one_way")["standing"]) != "impossible" \
			or str(M.symmetry_row("spouse", "assign_unassign_inverse")["standing"]) != "impossible":
		fails += 1; lines.append("impossible rows")
	if str(M.symmetry_row("nope", "one_way")["standing"]) != "rejected_unknown_surface" \
			or str(M.symmetry_row("spouse", "nope")["standing"]) != "rejected_unknown_form":
		fails += 1; lines.append("rejects")
	for hazard in ["one_way_assignment_rendering_as_mutual",
			"unassign_restoring_unpreserved_prior_state",
			"spouse_or_noble_back_reference_not_carried"]:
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
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_symmetry_forms.gd")
	for tok in ["classic symmetry is", "debug_symmetry",
			"second_symmetry_model", "var owner_id",
			"mutual_assignment_wins"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.39"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.23 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.24
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-44.22-16-24-symmetry") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_24_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
