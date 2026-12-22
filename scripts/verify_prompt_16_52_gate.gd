extends SceneTree
## Prompt 16.52 gate PARTIAL: panel partitioning
## forms, partitioned subject and partition
## set, boundary, segment assignment,
## remainder, merge and split table. Interim
## rulings are project-chosen, non-classic
## behind the 1 open row
## VERIFY-72-01-F22-16-52-partitioning and
## template 70.67; 1 option is never shown in
## 2 sidebar segments where the rowed kind was
## disjoint, options past the last full page
## are never dropped as a remainder, a
## partition is never declared by an unrowed
## boundary rule, a segment is never assigned
## without its rowed partition set, and
## overlapping is never invented contrary to
## rows. Host 16.51 cited exactly as spec
## states. Earlier partitioning owners kept
## distinct. Neighbours 16, 16.1 to 16.51 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_partitioning_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 5 or int(c["rows"]) != 225 \
			or int(c["subject_rows"]) != 25 \
			or int(c["set_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["boundary_rows"]) != 25 \
			or int(c["assignment_rows"]) != 25 \
			or int(c["remainder_rows"]) != 25 \
			or int(c["merge_rows"]) != 25 \
			or int(c["split_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.partitioning_row(surface, form, step)
				if  \
						str(r["panel_partitioning"]).is_empty() or str(r["partitioning_form"]).is_empty() \
					or not str(r["partitioned_subject"]).contains("partitioned") \
					or not str(r["partition_set"]).contains("partition set") \
					or not str(r["partition_kind"]).contains("kind") \
					or not str(r["boundary_rule"]).contains("boundary rule") \
					or not str(r["segment_assignment_rule"]).contains("segment assignment rule") \
					or not str(r["remainder_segment_handling"]).contains("remainder") \
					or not str(r["merge_rule"]).contains("merge rule") \
					or not str(r["split_trigger"]).contains("split trigger") \
					or not str(r["partition_recording"]).contains("recording") \
						or not str(r["unknown_no_partition"]).contains("never shown as unpartitioned") or not str(r["partitioning_surface"]).contains("no invented partitioned subject, partition set, boundary rule, segment assignment rule or remainder segment") \
						or str(r["template_cited"]) != "70.67" or str(r["host_cited"]) != "16.51" \
						or str(r["parallel_registers_cited"]) != "140.52 and 444.49 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-72-01-F22-16-52-partitioning"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.partitioning_row("sidebar_segments", "segment_assignment_rule", "assign")["behaviour"]).contains("1 option shown in 2 sidebar segments where the rowed kind was disjoint, so selecting either copy drives a different row, is rejected") \
			or not str(M.partitioning_row("list_pages", "remainder_segment_handling", "remainder")["behaviour"]).contains("options past the last full page dropped as a remainder, so the final partial page reads as unpartitioned instead of a remainder segment, is rejected"):
		fails += 1; lines.append("sidebar remainder rows")
	if not str(M.partitioning_row("menu_panels", "boundary_rule", "partition")["boundary_rule"]).contains("a partition declared by an unrowed boundary rule is rejected") \
			or not str(M.partitioning_row("status_panels", "partition_set", "assign")["partition_set"]).contains("a segment assigned without its rowed partition set is rejected") \
			or not str(M.partitioning_row("option_groups", "partition_kind", "partition")["behaviour"]).contains("overlapping invented contrary to rows is rejected"):
		fails += 1; lines.append("boundary set overlapping rows")
	if not str(M.partitioning_row("option_groups", "partitioned_subject", "split")["behaviour"]).contains("neither declares a partition by an unrowed boundary rule nor assigns a segment without its rowed partition set contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.partitioning_row("menu_panels", "partitioned_subject", "partition")["behaviour"]).contains("no-partition each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.partitioning_row("nope", "partitioned_subject", "partition")["standing"]) != "rejected_unknown_surface" \
			or str(M.partitioning_row("menu_panels", "nope", "partition")["standing"]) != "rejected_unknown_form" \
			or str(M.partitioning_row("menu_panels", "partitioned_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["option_two_segments_disjoint_remainder_dropped",
			"partition_unrowed_boundary_segment_without_set",
			"overlapping_invented_contrary_rows"]:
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
		"res://scripts/panel_partitioning_forms.gd")
	for tok in ["classic partitioning is", "debug_partitioning",
			"second_partitioning_model", "var partitioning_id",
			"overlap_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.67"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-72-01-F22-16-52-partitioning") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_52_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
