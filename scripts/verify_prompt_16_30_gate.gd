extends SceneTree
## Prompt 16.30 gate PARTIAL: panel
## selection forms, room/zone candidate
## pools, assignment eligibility and ranking.
## Interim rulings are project-chosen,
## non-classic behind the 1 open row
## VERIFY-50.22-16-30-selection and template
## 70.45; hard filters apply in order before
## ranking, ineligible top-ranked and
## excluded candidates are never selected,
## exact ties break by stable identity never
## list order with no random draw, claimed
## furnishings are reserved against rivals,
## empty pools invent nothing, and sticky
## assignments re-select at most 1 time per
## invalidation, never on value change alone.
## Neighbours 16, 16.1 to 16.29 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/panel_selection_forms.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 4 surfaces x 6 forms x 3
	# steps = 72 rows (9 pool, 12 filters, 12
	# ranking, 12 tie-break, 9 exclusion, 12
	# persistence, 6 impossible); 4 hazards;
	# 6 fixture legs.
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 6 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 72 \
			or int(c["pool_rows"]) != 9 \
			or int(c["filter_rows"]) != 12 \
			or int(c["ranking_rows"]) != 12 \
			or int(c["tie_break_rows"]) != 12 \
			or int(c["exclusion_rows"]) != 9 \
			or int(c["persistence_rows"]) != 12 \
			or int(c["impossible_rows"]) != 6 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.FORMS:
			for step in M.STEPS:
				var r: Dictionary = M.selection_row(surface, form, step)
				if str(r["selection_site_chooser"]).is_empty() \
						or str(r["standing"]) not in ["pool_definition", "filters_definition", "ranking_definition", "tie_break_definition", "exclusion_definition", "persistence_definition", "pool_furnishing", "filters_furnishing", "ranking_furnishing", "tie_break_furnishing", "exclusion_furnishing", "persistence_furnishing", "pool_assignment", "filters_assignment", "ranking_assignment", "tie_break_assignment", "exclusion_assignment", "persistence_assignment", "filters_value", "ranking_value", "tie_break_value", "persistence_value", "impossible"] \
						or str(r["selection_form"]).is_empty() \
						or str(r["candidate_pool_timing"]).is_empty() \
						or not str(r["eligibility_filters_order"]).contains("round 40") \
						or not str(r["ranking_criteria_combination"]).contains("rounds 36 and 44") \
						or not str(r["tie_breaking"]).contains("round 38") \
						or not str(r["tie_breaking"]).contains("never by presentation or list order") \
						or str(r["exclusion_kinds_release"]).is_empty() \
						or not str(r["empty_pool_outcome"]).contains("no eligible candidate") \
						or not str(r["persistence_invalidation_reselection"]).contains("at most 1 re-selection") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unrankable"]).contains("3 distinct representations") \
						or not str(r["joint_selection"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented pool, filter or ranking") \
						or str(r["template_cited"]) != "70.45" \
						or str(r["host_cited"]) != "16.29" \
						or r["verify"] != ["VERIFY-50.22-16-30-selection"] \
						or not bool(r["interim"]):
					fails += 1
					lines.append("row " + surface + form + step)
	# Spec Check in table form: empty and
	# single pools, clear winner and exact tie,
	# ineligible top-ranked filtered before
	# ranking, excluded and overlap-claimed
	# deferred with release, claimed furnishing
	# reserved against rivals, furnishing-change
	# invalidation, value change alone sticky,
	# persistence across save, load, transform
	# and transfer.
	if not str(M.selection_row("room_zone_definition", "eligibility_filters", "standing")["eligibility_filters_order"]).contains("enclosure, overlap and existing claim, reachability") \
			or not str(M.selection_row("room_zone_definition", "exclusion_kind", "standing")["exclusion_kinds_release"]).contains("claimed by that definition and deferred for any rival"):
		fails += 1; lines.append("definition rows")
	if not str(M.selection_row("furnishing", "exclusion_kind", "on_selection")["exclusion_kinds_release"]).contains("reserved against every rival room") \
			or not str(M.selection_row("furnishing", "persistence_reselection", "on_selection")["persistence_invalidation_reselection"]).contains("never persists after the furnishing that defined it was removed"):
		fails += 1; lines.append("furnishing rows")
	if not str(M.selection_row("owner_user_assignment", "tie_breaking", "on_selection")["tie_breaking"]).contains("stable citizen identity ascending") \
			or not str(M.selection_row("owner_user_assignment", "ranking_criteria", "on_selection")["ranking_criteria_combination"]).contains("ineligible top-ranked candidate is filtered before ranking") \
			or not str(M.selection_row("owner_user_assignment", "pool_definition_timing", "standing")["empty_pool_outcome"]).contains("no owner or user is invented"):
		fails += 1; lines.append("assignment rows")
	if not str(M.selection_row("room_value", "persistence_reselection", "standing")["persistence_invalidation_reselection"]).contains("value change alone never invalidates") \
			or str(M.selection_row("room_value", "pool_definition_timing", "standing")["standing"]) != "impossible" \
			or str(M.selection_row("room_value", "exclusion_kind", "standing")["standing"]) != "impossible":
		fails += 1; lines.append("value rows")
	if not str(M.selection_row("furnishing", "persistence_reselection", "across_boundary")["behaviour"]).contains("never re-run selection") \
			or not str(M.selection_row("room_zone_definition", "pool_definition_timing", "standing")["behaviour"]).contains("an empty pool print as themselves"):
		fails += 1; lines.append("boundary empty rows")
	if str(M.selection_row("nope", "ranking_criteria", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(M.selection_row("furnishing", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(M.selection_row("furnishing", "ranking_criteria", "nope")["standing"]) != "rejected_unknown_step":
		fails += 1; lines.append("rejects")
	for hazard in ["overlapping_unenclosed_claimed_tile_defining_room",
			"claimed_furnishing_taken_by_rival_room",
			"owner_ties_breaking_by_list_order",
			"assignment_persisting_after_defining_furnishing_removed"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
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
		"res://scripts/panel_selection_forms.gd")
	for tok in ["classic selection is", "debug_selection",
			"second_selection_model", "var selection_id",
			"tie_breaks_by_list_order"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.45"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.29 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.30
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-50.22-16-30-selection") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_30_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
