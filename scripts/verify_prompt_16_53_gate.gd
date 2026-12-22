extends SceneTree
## Prompt 16.53 gate PARTIAL: panel ordering
## forms, ordered subject and ordering key,
## comparison, tie-break, insertion position
## and reordering table. Interim rulings are
## project-chosen, non-classic behind the 1
## open row VERIFY-73-01-F22-16-53-ordering
## and template 70.68; panel rows tied on
## their ordering key are never presented as
## unordered, a newly added option is never
## inserted at either end contrary to its
## rowed insertion position, an order is
## never declared by an unrowed key, a tie is
## never broken without its rowed rule, and
## descending is never invented contrary to
## rows. Host 16.52 cited exactly as spec
## states. Earlier ordering owners kept
## distinct. Neighbours 16, 16.1 to 16.52 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_ordering_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 8 or int(c["steps"]) != 4 or int(c["rows"]) != 160 \
			or int(c["subject_rows"]) != 20 \
			or int(c["key_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["comparison_rows"]) != 20 \
			or int(c["tiebreak_rows"]) != 20 \
			or int(c["insertion_rows"]) != 20 \
			or int(c["reordering_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.ordering_row(surface, form, step)
				if  \
						str(r["panel_ordering"]).is_empty() or str(r["ordering_form"]).is_empty() \
					or not str(r["ordered_subject"]).contains("ordered") \
					or not str(r["ordering_key"]).contains("ordering key") \
					or not str(r["order_kind"]).contains("kind") \
					or not str(r["comparison_rule"]).contains("comparison rule") \
					or not str(r["tie_break_rule"]).contains("tie-break rule") \
					or not str(r["insertion_position_rule"]).contains("insertion position rule") \
					or not str(r["reordering_trigger"]).contains("reordering trigger") \
					or not str(r["order_recording"]).contains("recording") \
						or not str(r["unknown_no_order"]).contains("never shown as unordered") or not str(r["ordering_surface"]).contains("no invented ordered subject, ordering key, comparison rule, tie-break rule or insertion position") \
						or str(r["template_cited"]) != "70.68" or str(r["host_cited"]) != "16.52" \
						or str(r["parallel_registers_cited"]) != "140.53 and 444.50 by label only" or not str(r["neighbours_cited"]).contains("by label only") \
						or r["verify"] != ["VERIFY-73-01-F22-16-53-ordering"] or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	if not str(M.ordering_row("menu_submenu_rows", "tie_break_rule", "tie")["behaviour"]).contains("panel rows tied on their ordering key presented as unordered, so which row the player reaches first depends on arrival accident rather than a rowed tie-break, is rejected") \
			or not str(M.ordering_row("option_toggle_entries", "insertion_position_rule", "insert")["behaviour"]).contains("a newly added option inserted at either end contrary to its rowed insertion position, silently shifting established neighbours and any position-based selection with them, is rejected"):
		fails += 1; lines.append("tied insertion rows")
	if not str(M.ordering_row("menu_submenu_rows", "ordering_key", "order")["ordering_key"]).contains("an order declared by an unrowed key is rejected") \
			or not str(M.ordering_row("status_summary_lines", "tie_break_rule", "tie")["tie_break_rule"]).contains("a tie broken without its rowed rule is rejected") \
			or not str(M.ordering_row("help_text_lines", "order_kind", "order")["behaviour"]).contains("descending invented contrary to rows is rejected"):
		fails += 1; lines.append("key tiebreak descending rows")
	if not str(M.ordering_row("panel_refresh_sequences", "ordered_subject", "reorder")["behaviour"]).contains("neither declares an order by an unrowed key nor breaks a tie without its rowed rule contrary to rows"):
		fails += 1; lines.append("boundary rows")
	if not str(M.ordering_row("menu_submenu_rows", "ordered_subject", "order")["behaviour"]).contains("no-order each print as themselves"):
		fails += 1; lines.append("variant rows")
	if str(M.ordering_row("nope", "ordered_subject", "order")["standing"]) != "rejected_unknown_surface" \
			or str(M.ordering_row("menu_submenu_rows", "nope", "order")["standing"]) != "rejected_unknown_form" \
			or str(M.ordering_row("menu_submenu_rows", "ordered_subject", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["tied_presented_unordered_insertion_either_end",
			"order_unrowed_key_tie_without_rule",
			"descending_invented_contrary_rows"]:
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
		"res://scripts/panel_ordering_forms.gd")
	for tok in ["classic ordering is", "debug_ordering",
			"second_ordering_model", "var ordering_id",
			"sort_anyway"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.68"):
		fails += 1; lines.append("template uncited")
	var neighbours := {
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
	for earlier in ["res://scripts/look_panel_ordering_table_forms.gd"]:
		var earlier_owner = load(earlier)
		if not earlier_owner.validate().is_empty():
			fails += 1; lines.append(earlier + " earlier ordering owner")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-73-01-F22-16-53-ordering") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_53_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
