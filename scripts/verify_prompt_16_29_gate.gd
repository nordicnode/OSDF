extends SceneTree
## Prompt 16.29 gate PARTIAL: panel
## equivalence forms, room/zone equivalence,
## furnishing substitution and value/function
## loss. Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-49.22-16-29-equivalence and template
## 70.44; exact equivalence needs type, tile
## count, furnishing set and owner matching,
## near substitutes only where function is
## present at printed value/function loss and
## never at full value, substitute occupants
## never become owners, and overlap,
## reassignment, furnishing removal, resizing
## and owner change break equivalence.
## Neighbours 16, 16.1 to 16.28 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_equivalence_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 surfaces x 6 forms x 3
	# steps = 72 rows (9 class/fungibility, 12
	# counts-as, 9 substitution, 12 near/exact,
	# 12 breaking, 12 persistence, 6
	# impossible); 4 hazards; 5 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 6 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 72 \
			or int(c["class_fungibility_rows"]) != 9 \
			or int(c["counts_as_rows"]) != 12 \
			or int(c["substitution_rows"]) != 9 \
			or int(c["near_exact_rows"]) != 12 \
			or int(c["breaking_rows"]) != 12 \
			or int(c["persistence_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.equivalence_row(surface, form, step)
				if str(r["thing_equivalence_classes"]).is_empty() \
						or str(r["standing"]) not in ["equivalence_class_definition", "counts_as_definition", "substitution_loss_definition", "near_exact_definition", "breaking_definition", "persistence_definition", "equivalence_class_value", "counts_as_value", "near_exact_value", "breaking_value", "persistence_value", "counts_as_occupant", "substitution_loss_occupant", "near_exact_occupant", "breaking_occupant", "persistence_occupant", "equivalence_class_edit", "counts_as_edit", "substitution_loss_edit", "near_exact_edit", "breaking_edit", "persistence_edit", "impossible"] \
						or str(r["equivalence_form"]).is_empty() \
						or str(r["counts_as_rule_scope_purpose"]).is_empty() \
						or str(r["fungible_vs_individual"]).is_empty() \
						or str(r["exact_vs_near_differing_fields"]).is_empty() \
						or str(r["substitution_cost_loss"]).is_empty() \
						or not str(r["symmetry_transitivity"]).contains("round 44") \
						or str(r["breaking_events_detection"]).is_empty() \
						or not str(r["equivalence_persistence"]).contains("exactly as rowed") \
						or not str(r["non_equivalence_unknown"]).contains("3 distinct representations") \
						or not str(r["joint_equivalence"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented counts-as claim") \
						or str(r["template_cited"]) != "70.44" \
						or str(r["host_cited"]) != "16.28" \
						or r["verify"] != ["VERIFY-49.22-16-29-equivalence"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: exact-equivalent
	# fields, near furnishing substitution at
	# printed loss with refusal without function,
	# value purpose split, substitute occupant
	# never owner, breaking on overlap,
	# reassignment, resizing and furnishing
	# removal, persistence across save, load,
	# transform and transfer.
	if not str(M.equivalence_row("room_zone_definition_assignment", "near_vs_exact", "standing")["exact_vs_near_differing_fields"]).contains("type and use, tile count, furnishing set and owner") \
			or not str(M.equivalence_row("room_zone_definition_assignment", "equivalence_class_fungibility", "standing")["fungible_vs_individual"]).contains("never fungible"):
		fails += 1; lines.append("definition rows")
	if not str(M.equivalence_row("room_zone_definition_assignment", "substitution_cost_loss", "on_substitution")["substitution_cost_loss"]).contains("never the required thing's value") \
			or not str(M.equivalence_row("room_zone_definition_assignment", "substitution_cost_loss", "on_substitution")["substitution_cost_loss"]).contains("refused rather than accepted at a loss"):
		fails += 1; lines.append("substitution rows")
	if not str(M.equivalence_row("value_calculation", "counts_as", "standing")["counts_as_rule_scope_purpose"]).contains("not automatically equivalent for value, rent or need satisfaction") \
			or str(M.equivalence_row("value_calculation", "substitution_cost_loss", "standing")["standing"]) != "impossible":
		fails += 1; lines.append("value rows")
	if not str(M.equivalence_row("occupant_assignment", "substitution_cost_loss", "on_substitution")["substitution_cost_loss"]).contains("never treated as the assigned owner") \
			or str(M.equivalence_row("occupant_assignment", "equivalence_class_fungibility", "standing")["standing"]) != "impossible":
		fails += 1; lines.append("occupant rows")
	if not str(M.equivalence_row("panel_edits", "equivalence_breaking", "standing")["breaking_events_detection"]).contains("overlap, reassignment, furnishing removal, resizing and owner change") \
			or not str(M.equivalence_row("value_calculation", "equivalence_persistence", "across_boundary")["behaviour"]).contains("never upgrade near to exact"):
		fails += 1; lines.append("breaking persistence rows")
	if str(M.equivalence_row("nope", "counts_as", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.equivalence_row("panel_edits", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.equivalence_row("panel_edits", "counts_as", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["near_equivalent_satisfying_at_full_value",
			"overlapping_reassigned_rooms_retaining_equivalence",
			"substitute_occupants_treated_as_owner",
			"value_carried_over_after_furnishing_removal"]:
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
		"res://scripts/panel_equivalence_forms.gd")
	for tok in ["classic equivalence is", "debug_equivalence",
			"second_equivalence_model", "var equivalence_id",
			"near_upgrades_to_exact"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.44"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.28 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.29
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-49.22-16-29-equivalence") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_29_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
