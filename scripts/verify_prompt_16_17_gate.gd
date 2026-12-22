extends SceneTree
## Prompt 16.17 gate PARTIAL: building contents
## aggregate without a contents-scale contract,
## scale layer only. Interim rulings are candidate,
## project-chosen, non-classic behind the 1 open
## row VERIFY-34.9-scale; pooling retains identity,
## quality, ownership and wear, stacking merges
## only identical items with identical fields,
## de-pooling returns the same individuals under
## the printed selection rule, and capacity counts
## in exactly 1 named unit per class. Neighbours
## 16, 16.1, 16.2, 16.3, 16.4, 16.5, 16.6, 16.7,
## 16.8, 16.9, 16.10, 16.11, 16.12, 16.13, 16.14,
## 16.15, 16.16 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/building_contents_scale.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 5 classes, 6 transitions, 30
	# rows (26 applicable, 4 impossible printed), 4
	# pooling, 3 stacking, 5 itemised storage, 5
	# partial removal, 4 de-pooling, 5 capacity
	# accounting; 3 hazards; 4 fixture legs.
	var c: Dictionary = M.census()
	if int(c["classes"]) != 5 \
			or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 30 \
			or int(c["applicable_rows"]) != 26 \
			or int(c["impossible_rows"]) != 4 \
			or int(c["pooling_rows"]) != 4 \
			or int(c["stacking_rows"]) != 3 \
			or int(c["itemised_rows"]) != 5 \
			or int(c["partial_removal_rows"]) != 5 \
			or int(c["de_pooling_rows"]) != 4 \
			or int(c["capacity_rows"]) != 5 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	# Every row: full 70.26 tuple, citations exact,
	# pooling field fate, selection rule and
	# capacity unit printed, nothing sampled.
	for klass in M.CLASSES:
		for transition in M.TRANSITIONS:
			var r: Dictionary = M.contents_row(
				klass, transition)
			if str(r["grain"]).is_empty() \
					or str(r["loss_ledger"]).is_empty() \
					or str(r["conservation_equation"]).is_empty() \
					or str(r["contents_representation"]).is_empty() \
					or str(r["de_pool_selection_rule"]).is_empty() \
					or str(r["capacity_accounting_unit"]).is_empty() \
					or str(r["remainder_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.26" \
					or str(r["host_cited"]) != "16.10" \
					or str(r["title_cited"]) != "16.14" \
					or str(r["job_input_rights_cited"]) != "18.13" \
					or r["verify"] != ["VERIFY-34.9-scale"] \
					or not bool(r["interim"]):
				fails += 1
				lines.append("row " + klass + transition)
	# The spec Check in table form: marked
	# heterogeneous items pooled, subsets removed in
	# varied orders, conservation and selection per
	# container class across pooling, save and
	# de-pooling.
	var bin_pool: Dictionary = M.contents_row(
		"bin_and_container", "pooling")
	if str(bin_pool["outcome"]) \
			!= "pooled_aggregate_identity_retained" \
			or not str(bin_pool["fields_lost_or_kept_on_pooling"]) \
				.contains("all kept"):
		fails += 1; lines.append("bin pooling")
	var bin_depool: Dictionary = M.contents_row(
		"bin_and_container", "de_pooling")
	if str(bin_depool["outcome"]) \
			!= "depool_same_individuals_selection_row" \
			or not str(bin_depool["de_pool_selection_rule"]) \
				.contains("oldest contained"):
		fails += 1; lines.append("bin de-pooling")
	var stock_stack: Dictionary = M.contents_row(
		"stockpile", "stacking")
	if str(stock_stack["outcome"]) \
			!= "identical_stack_only_fields_kept" \
			or not str(stock_stack["boundary_trigger"]) \
				.contains("differing field blocks"):
		fails += 1; lines.append("stockpile stacking")
	var queue_itemised: Dictionary = M.contents_row(
		"workshop_queue", "itemised_storage")
	if str(queue_itemised["outcome"]) \
			!= "itemised_individuals_retained":
		fails += 1; lines.append("queue itemised")
	for transition in ["pooling", "stacking",
			"de_pooling"]:
		if str(M.contents_row("workshop_queue",
				transition)["outcome"]) \
				!= "impossible_printed":
			fails += 1
			lines.append("queue " + transition)
	if str(M.contents_row(
			"other_contents_holding_buildings",
			"stacking")["outcome"]) != "impossible_printed":
		fails += 1; lines.append("other stacking")
	var depot_capacity: Dictionary = M.contents_row(
		"trade_depot", "capacity_accounting")
	if str(depot_capacity["outcome"]) \
			!= "capacity_single_named_unit" \
			or not str(depot_capacity["capacity_accounting_unit"]) \
				.contains("1 unit only"):
		fails += 1; lines.append("depot capacity")
	var units := {}
	for klass in M.CLASSES:
		units[str(M.contents_row(klass,
			"capacity_accounting")["capacity_accounting_unit"])] = true
	if units.size() != 5:
		fails += 1; lines.append("capacity units")
	if str(M.contents_row("nope", "pooling")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(M.contents_row("stockpile", "nope")["outcome"]) \
				!= "rejected_unknown_transition":
		fails += 1; lines.append("rejects")
	# Hazards: all 3 ruled repaired, interim.
	for hazard in [
			"pooling_silently_destroying_quality_ownership_or_wear",
			"de_pooling_returning_different_individuals_than_pooled_with_no_selection_row",
			"capacity_counted_in_mixed_units"]:
		if str(M.HAZARDS[hazard]) != "repaired":
			fails += 1; lines.append("hazard " + hazard)
	# Fixture legs: 4 legs, 6.14 descriptors,
	# negative assertions, cleanup,
	# PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 4:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 7:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic scale claim,
	# interim labelled, no rival tier vocabulary, no
	# cadence rate claimed here.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/building_contents_scale.gd")
	for tok in ["classic grain is", "debug_tier",
			"second_scale_model", "var tier_id",
			"ticks_per_update"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	if not src.contains("70.26"):
		fails += 1; lines.append("template uncited")
	# Neighbours preserved: 16.16 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.17
	# (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-34.9-scale") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_17_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
