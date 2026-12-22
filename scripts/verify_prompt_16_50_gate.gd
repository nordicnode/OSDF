extends SceneTree
## Prompt 16.50 gate PARTIAL: panel allocation
## forms, allocated subject and recipient pool,
## share, rule, reallocation, remainder and
## over-allocation table. Interim rulings are
## project-chosen, non-classic behind the 1 open
## row VERIFY-70-01-F22-16-50-allocation and
## template 70.65; the whole screen layout is
## never allocated to one panel while a second
## panel remainder is clipped without a row,
## focus shares are never over-allocated to two
## panels with the conflict shown as shared, a
## recipient is never declared by an unrowed
## allocation rule, a share is never counted
## without its rowed quota, and rotation is
## never invented contrary to rows. Host 16.49
## cited exactly as spec states. Neighbours 16,
## 16.1 to 16.49 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_allocation_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 5 or int(c["rows"]) != 225 \
			or int(c["subject_rows"]) != 25 \
			or int(c["pool_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["share_rows"]) != 25 \
			or int(c["rule_rows"]) != 25 \
			or int(c["trigger_rows"]) != 25 \
			or int(c["remainder_rows"]) != 25 \
			or int(c["over_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.allocation_row(surface, form, step)
				if  \
						str(r["panel_allocation"]).is_empty() or str(r["allocation_form"]).is_empty() \
					or not str(r["allocated_subject"]).contains("allocated") \
					or not str(r["recipient_pool"]).contains("recipient") \
					or not str(r["allocation_kind"]).contains("kind") \
					or not str(r["share_quota"]).contains("share") \
					or not str(r["allocation_rule"]).contains("allocation rule") \
					or not str(r["reallocation_trigger"]).contains("reallocation") \
					or not str(r["remainder_handling"]).contains("remainder") \
					or not str(r["over_allocation_handling"]).contains("over-allocation") \
					or not str(r["allocation_recording"]).contains("recording") \
						or not str(r["unknown_no_allocation"]).contains("never shown as unallocated") or not str(r["allocation_surface"]).contains("no invented allocated subject, recipient pool, share, allocation rule or rotation") \
						or str(r["template_cited"]) != "70.65" or str(r["host_cited"]) != "16.49" \
						or str(r["parallel_registers_cited"]) != "140.50 and 444.47 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-70-01-F22-16-50-allocation"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.allocation_row("panel_resize_layout", "remainder_handling", "reallocate")["behaviour"]).contains("the whole screen layout allocated to one panel while a second panel remainder is clipped without a row is rejected") \
			or not str(M.allocation_row("input_focus_routing", "over_allocation_handling", "withdraw")["behaviour"]).contains("focus shares over-allocated to two panels with the conflict shown as shared is rejected"):
		fails += 1; lines.append("whole screen focus rows")
	if not str(M.allocation_row("menu_list_panel_display", "allocation_rule", "share")["allocation_rule"]).contains("a recipient declared by an unrowed allocation rule is rejected") \
			or not str(M.allocation_row("selection_highlight_assignment", "share_quota", "allocate")["share_quota"]).contains("a share counted without its rowed quota is rejected") \
			or not str(M.allocation_row("panel_paging_scrolling", "allocation_kind", "rotate")["behaviour"]).contains("rotation invented contrary to rows is rejected"):
		fails += 1; lines.append("rule share rotation rows")
	if not str(M.allocation_row("panel_paging_scrolling", "allocated_subject", "withdraw")["behaviour"]).contains("neither declares a recipient by an unrowed allocation rule nor counts a share without its rowed quota contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.allocation_row("menu_list_panel_display", "allocated_subject", "allocate")["behaviour"]).contains("no-allocation each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.allocation_row("nope", "allocated_subject", "allocate")["standing"]) != "rejected_unknown_surface" \
			or str(M.allocation_row("menu_list_panel_display", "nope", "allocate")["standing"]) != "rejected_unknown_form" \
			or str(M.allocation_row("menu_list_panel_display", "allocated_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["whole_screen_one_panel_remainder_clipped_focus_over_allocated_shown_shared",
			"recipient_unrowed_allocation_rule_share_without_quota",
			"rotation_invented_contrary_rows"]:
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
		"res://scripts/panel_allocation_forms.gd")
	for tok in ["classic allocation is", "debug_allocation",
			"second_allocation_model", "var allocation_id",
			"rotate_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.65"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
			"16.1": "res://scripts/view_mode_actions.gd"
		}
	for label in neighbours:
		var neighbour = load(neighbours[label])
		if not neighbour.validate().is_empty():
			fails += 1; lines.append(label + " neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-70-01-F22-16-50-allocation") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_50_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
