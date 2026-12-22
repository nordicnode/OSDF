extends SceneTree
## Prompt 16.28 gate PARTIAL: panel
## provenance forms, room/zone value
## derivation and assignment lineage. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-48.22-16-28-provenance and template
## 70.43; copied definitions carry source and
## generation and never present as originals,
## values derive auditable to present
## contributors only, inherited and acquired
## stay split, and lineage survives
## boundaries exactly as rowed. Neighbours
## 16, 16.1 to 16.27 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_provenance_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 surfaces x 6 forms x 3
	# steps = 72 rows (12 origin chain, 12
	# source, 6 copied/original, 12
	# inherited/acquired, 12 loss/forgery, 12
	# lineage, 6 impossible); 4 hazards; 5
	# fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 6 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 72 \
			or int(c["origin_chain_rows"]) != 12 \
			or int(c["source_rows"]) != 12 \
			or int(c["copied_original_rows"]) != 6 \
			or int(c["inherited_acquired_rows"]) != 12 \
			or int(c["loss_forgery_rows"]) != 12 \
			or int(c["lineage_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.provenance_row(surface, form, step)
				if str(r["thing_provenance_classes"]).is_empty() \
						or str(r["standing"]) not in ["origin_chain_definition", "source_attributed_definition", "copied_definition_generation", "inherited_acquired_definition", "loss_forgery_detected_definition", "lineage_preserved_definition", "value_derivation_chain", "source_attributed_value", "inherited_acquired_value", "loss_forgery_detected_value", "lineage_preserved_value", "assignment_origin_chain", "source_attributed_assignment", "inherited_acquired_assignment", "loss_forgery_detected_assignment", "lineage_preserved_assignment", "edit_extends_chain", "source_attributed_edit", "copied_edit_generation", "inherited_acquired_edit", "loss_forgery_detected_edit", "lineage_preserved_edit", "impossible"] \
						or str(r["provenance_form"]).is_empty() \
						or str(r["origin_event_originator"]).is_empty() \
						or str(r["derivation_chain_steps"]).is_empty() \
						or str(r["source_attribution"]).is_empty() \
						or str(r["copied_vs_original_generation"]).is_empty() \
						or str(r["inherited_vs_acquired"]).is_empty() \
						or str(r["loss_forgery_detection"]).is_empty() \
						or not str(r["lineage_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unattributable"]).contains("3 distinct representations") \
						or not str(r["joint_provenance"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented attribution") \
						or str(r["template_cited"]) != "70.43" \
						or str(r["host_cited"]) != "16.27" \
						or r["verify"] != ["VERIFY-48.22-16-28-provenance"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: original and
	# copied definitions with generation,
	# inherited/acquired split on resize and
	# reassign, value derivation excluding
	# removed furniture and departed occupants,
	# forged and lost distinct, lineage across
	# save/load, transform and transfer.
	if not str(M.provenance_row("room_zone_definition_assignment", "copied_vs_original", "at_origin")["copied_vs_original_generation"]).contains("source generation plus 1") \
			or not str(M.provenance_row("room_zone_definition_assignment", "inherited_vs_acquired", "during_derivation")["inherited_vs_acquired"]).contains("never conflated"):
		fails += 1; lines.append("definition rows")
	if not str(M.provenance_row("value_calculation", "origin_derivation_chain", "during_derivation")["derivation_chain_steps"]).contains("auditable to its sources") \
			or not str(M.provenance_row("value_calculation", "provenance_loss_forgery", "across_boundary")["loss_forgery_detection"]).contains("removed furniture or departed occupants"):
		fails += 1; lines.append("value rows")
	if not str(M.provenance_row("occupant_assignment", "inherited_vs_acquired", "during_derivation")["inherited_vs_acquired"]).contains("inherits nothing from the prior occupant") \
			or str(M.provenance_row("occupant_assignment", "copied_vs_original", "at_origin")["standing"]) != "impossible":
		fails += 1; lines.append("assignment rows")
	if not str(M.provenance_row("panel_edits", "origin_derivation_chain", "during_derivation")["derivation_chain_steps"]).contains("without rewriting prior steps") \
			or not str(M.provenance_row("panel_edits", "copied_vs_original", "at_origin")["copied_vs_original_generation"]).contains("never presents as the original edit"):
		fails += 1; lines.append("edit rows")
	if str(M.provenance_row("value_calculation", "copied_vs_original", "during_derivation")["standing"]) != "impossible" \
			or not str(M.provenance_row("value_calculation", "lineage_persistence", "across_boundary")["behaviour"]).contains("never upgrade, fill or clear"):
		fails += 1; lines.append("impossible boundary rows")
	if str(M.provenance_row("nope", "copied_vs_original", "at_origin")["standing"]) != "rejected_unknown_surface" \
			or str(M.provenance_row("panel_edits", "nope", "at_origin")["standing"]) != "rejected_unknown_form" \
			or str(M.provenance_row("panel_edits", "copied_vs_original", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["copied_definitions_presented_as_originals",
			"values_retaining_removed_furniture_or_departed_occupants",
			"inherited_terms_conflated_with_acquired_edits",
			"value_provenance_lost_across_resize_reassign_save_load"]:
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
		"res://scripts/panel_provenance_forms.gd")
	for tok in ["classic provenance is", "debug_provenance",
			"second_provenance_model", "var provenance_id",
			"copy_upgrades_to_original"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.43"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.27 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.28
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-48.22-16-28-provenance") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_28_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
