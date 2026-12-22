extends SceneTree
## Prompt 16.54 gate PARTIAL: panel naming
## forms, labelled subject and label source,
## assignment, renaming trigger, collision
## handling and display table. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-74-01-F22-16-54-naming and template
## 70.69; 2 panel entries sharing 1 displayed
## label while their subjects differ are
## never named by the shared label alone, a
## renamed panel entry never reverts to a
## generic label after reload where the rowed
## kind was proper, a label is never assigned
## from an unrowed source, never renamed
## without its rowed trigger, and descriptive
## is never invented contrary to rows. Host
## 16.53 cited exactly as spec states.
## Earlier naming owners kept distinct.
## Neighbours 16, 16.1 to 16.53 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_naming_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 8 or int(c["steps"]) != 4 or int(c["rows"]) != 192 \
			or int(c["subject_rows"]) != 24 \
			or int(c["source_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["assignment_rows"]) != 24 \
			or int(c["renaming_rows"]) != 24 \
			or int(c["collision_rows"]) != 24 \
			or int(c["display_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.naming_row(surface, form, step)
				if  \
						str(r["panel_naming"]).is_empty() or str(r["naming_form"]).is_empty() \
					or not str(r["labelled_subject"]).contains("labelled") \
					or not str(r["label_source"]).contains("label source") \
					or not str(r["label_kind"]).contains("kind") \
					or not str(r["label_assignment_rule"]).contains("label assignment rule") \
					or not str(r["renaming_trigger"]).contains("renaming trigger") \
					or not str(r["label_collision_handling"]).contains("label collision handling") \
					or not str(r["label_display_rule"]).contains("label display rule") \
					or not str(r["label_recording"]).contains("recording") \
						or not str(r["unknown_no_label"]).contains("never shown as unlabelled") or not str(r["naming_surface"]).contains("no invented labelled subject, label source, label assignment rule, renaming trigger or label collision handling") \
						or str(r["template_cited"]) != "70.69" or str(r["host_cited"]) != "16.53" \
						or str(r["parallel_registers_cited"]) != "140.54 and 444.51 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-74-01-F22-16-54-naming"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.naming_row("list_entry_labels", "label_collision_handling", "assign")["behaviour"]).contains("2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected") \
			or not str(M.naming_row("panel_headings", "renaming_trigger", "rename")["behaviour"]).contains("a renamed panel entry reverting to a generic label after reload where the rowed kind was proper is rejected"):
		fails += 1; lines.append("shared reverted rows")
	if not str(M.naming_row("panel_headings", "label_source", "label")["label_source"]).contains("a label assigned from an unrowed source is rejected") \
			or not str(M.naming_row("tab_labels", "renaming_trigger", "rename")["renaming_trigger"]).contains("renamed without its rowed trigger is rejected") \
			or not str(M.naming_row("detail_headings", "label_kind", "label")["behaviour"]).contains("descriptive invented contrary to rows is rejected"):
		fails += 1; lines.append("source trigger descriptive rows")
	if not str(M.naming_row("filter_labels", "labelled_subject", "collide")["behaviour"]).contains("neither assigns a label from an unrowed source nor renames without its rowed trigger contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.naming_row("panel_headings", "labelled_subject", "label")["behaviour"]).contains("no-label each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.naming_row("nope", "labelled_subject", "label")["standing"]) != "rejected_unknown_surface" \
			or str(M.naming_row("panel_headings", "nope", "label")["standing"]) != "rejected_unknown_form" \
			or str(M.naming_row("panel_headings", "labelled_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["shared_label_differing_subjects_renamed_reverts_generic",
			"label_unrowed_source_renamed_without_trigger",
			"descriptive_invented_contrary_rows"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	if M.HAZARDS.size() != 3:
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
				or (leg["negative_assertions"] as Array).size() != 9:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/panel_naming_forms.gd")
	for tok in ["classic naming is", "debug_naming",
			"second_naming_model", "var naming_id",
			"name_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.69"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
			"16.53": "res://scripts/panel_ordering_forms.gd",
			"16.52": "res://scripts/panel_partitioning_forms.gd",
			"16.51": "res://scripts/panel_aggregation_composition_forms.gd",
			"16.50": "res://scripts/panel_allocation_forms.gd",
			"16.49": "res://scripts/panel_contention_forms.gd",
			"16.48": "res://scripts/panel_synchronisation_forms.gd",
			"16.47": "res://scripts/panel_redundancy_forms.gd",
			"16.46": "res://scripts/panel_propagation_forms.gd",
			"16.45": "res://scripts/panel_feedback_forms.gd",
			"16.44": "res://scripts/panel_interruption_forms.gd",
			"16.43": "res://scripts/panel_granularity_forms.gd",
			"16.42": "res://scripts/panel_correspondence_forms.gd",
			"16.41": "res://scripts/panel_custody_forms.gd",
			"16.40": "res://scripts/panel_dependency_forms.gd",
			"16.39": "res://scripts/panel_representation_forms.gd",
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
			"16.1": "res://scripts/view_mode_actions.gd",
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	for earlier in ["res://scripts/look_panel_naming_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier naming owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-74-01-F22-16-54-naming") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_54_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
