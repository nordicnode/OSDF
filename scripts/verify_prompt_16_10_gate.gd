extends SceneTree
## Prompt 16.10 gate PARTIAL: building material
## partitions, fabric, contents, fuel, staged inputs
## and products, partition table only. Interim rulings
## are candidate, project-chosen, non-classic behind
## the 1 open row VERIFY-30.7-building-partitions;
## contents actions reach only permitted partitions,
## protected partitions refuse with feedback, exactly
## 1 partition per item. Neighbours 16, 16.1, 16.2,
## 16.3, 16.4, 16.5, 16.6, 16.7, 16.8, 16.9 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/building_material_partitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 6 partitions, 4 protected and 2
	# permitted, 5 flags, 6 tuples, 10 transitions,
	# 8 fixture legs.
	var c: Dictionary = M.census()
	if int(c["partitions"]) != 6 \
			or int(c["protected_partitions"]) != 4 \
			or int(c["permitted_partitions"]) != 2 \
			or int(c["flags"]) != 5 \
			or int(c["tuples"]) != 6 \
			or int(c["transitions"]) != 10 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for partition in M.PARTITIONS:
		var row: Dictionary = M.PARTITION_ROWS[partition]
		for field in ["listing", "deconstruction_fate",
				"destruction_fate", "reservation"]:
			if str(row.get(field, "")).is_empty():
				fails += 1
				lines.append("row " + partition)
		for flag in M.FLAGS:
			if str(row["flags"].get(flag, "")) not in [
					"permitted", "refused"]:
				fails += 1
				lines.append("flag " + partition + flag)
		var tuple: Dictionary = M.TUPLES[partition]
		for field in ["input", "consumer", "exactness",
				"retained", "byproduct", "provenance"]:
			if str(tuple.get(field, "")).is_empty():
				fails += 1
				lines.append("tuple " + partition)
	var items: Array = [
		{"name": "workshop stone fabric",
			"partitions": ["construction_fabric"]},
		{"name": "stored bucket",
			"partitions": ["stored_contents"]},
		{"name": "loaded charcoal",
			"partitions": ["loaded_fuel"]},
		{"name": "staged iron bar",
			"partitions": ["staged_ingredients"]},
		{"name": "finished iron door",
			"partitions": ["products_awaiting_hauling"]},
		{"name": "trap mechanism",
			"partitions": ["mechanism_or_ammunition"]}]
	# The spec Check in table form: forbid, dump and
	# melt over the whole contents list reach stored
	# contents and products only; fabric, fuel, staged
	# inputs and mechanism refuse with printed feedback.
	for flag in ["forbid", "dump", "melt", "hide",
			"claim"]:
		var result: Dictionary = M.apply_flag(items, flag)
		if result["outcomes"].size() != 6:
			fails += 1; lines.append(flag + " outcomes")
		for outcome in result["outcomes"]:
			var partition := str(outcome["partition"])
			if partition in ["stored_contents",
					"products_awaiting_hauling"]:
				if str(outcome["outcome"]) != "applied":
					fails += 1
					lines.append(flag + " permitted "
						+ partition)
			elif str(outcome["outcome"]) != "refused" \
					or not str(outcome["feedback"]) \
						.contains(partition):
				fails += 1
				lines.append(flag + " protected "
					+ partition)
		if str(result["hazard_ruling"]) != \
				"repaired_interim_verify_flagged" \
				or str(result["contents_decision_cited"]) \
					!= "16.3" \
				or str(result["substitution_cited"]) \
					!= "12.43" \
				or result["verify"] != [
					"VERIFY-30.7-building-partitions"] \
				or not bool(result["interim"]):
			fails += 1; lines.append(flag + " citations")
	# Exactly 1 partition: none, two and bogus reject,
	# never resolved by list order.
	if M.partition_of({"partitions": []}) != "" \
			or M.partition_of({"partitions": [
				"stored_contents", "loaded_fuel"]}) != "" \
			or M.partition_of({"partitions": [
				"bogus"]}) != "":
		fails += 1; lines.append("single partition")
	var rejected: Dictionary = M.apply_flag(
		[{"name": "double item", "partitions": [
			"stored_contents", "staged_ingredients"]}],
		"melt")
	if str(rejected["outcomes"][0]["outcome"]) != \
			"rejected_no_single_partition":
		fails += 1; lines.append("double rejected")
	# Listing: fabric [B] first citing 16.3, then
	# contents, fuel, staged, products, mechanism.
	var shuffled: Array = [items[5], items[3], items[0],
		items[4], items[1], items[2]]
	var listed_partitions := []
	for item in M.listing_order(shuffled):
		listed_partitions.append(M.partition_of(item))
	if listed_partitions != M.PARTITIONS:
		fails += 1
		lines.append("listing " + str(listed_partitions))
	if not str(M.PARTITION_ROWS["construction_fabric"][
			"listing"]).contains("16.3"):
		fails += 1; lines.append("fabric listing cite")
	# Deconstruction and destruction fate plus
	# reservation release per partition.
	var expected := {
		"construction_fabric": ["recovered_as_material",
			"rubble", "none_building_fabric"],
		"stored_contents": ["dropped", "dropped",
			"follows_the_item"],
		"loaded_fuel": ["released_dropped",
			"unburned_released_burned_ash",
			"released_with_fuel"],
		"staged_ingredients": ["released_dropped",
			"released_dropped",
			"released_to_pool_never_stranded"],
		"products_awaiting_hauling": ["preserved_dropped",
			"preserved_dropped",
			"haul_reservation_follows_product"],
		"mechanism_or_ammunition": ["recovered",
			"mechanism_recovered_ammunition_scattered",
			"none_installed"]}
	for partition in M.PARTITIONS:
		var decon: Dictionary = M.exit_fate(partition,
			"deconstruction")
		var destr: Dictionary = M.exit_fate(partition,
			"destruction")
		if str(decon["fate"]) != expected[partition][0] \
				or str(destr["fate"]) != \
					expected[partition][1] \
				or str(decon["reservation"]) != \
					expected[partition][2] \
				or str(decon["exit_fates_cited"]) \
					!= "16.13" \
				or str(decon["title_rights_cited"]) \
					!= "16.14":
			fails += 1; lines.append("fate " + partition)
	# Transitions are ruled acts only.
	if not M.transition_allowed("load_fuel",
			"stored_contents", "loaded_fuel") \
			or not M.transition_allowed("reaction_product",
				"staged_ingredients",
				"products_awaiting_hauling") \
			or M.transition_allowed("load_fuel",
				"construction_fabric", "loaded_fuel") \
			or M.transition_allowed("invented_act",
				"stored_contents", "loaded_fuel"):
		fails += 1; lines.append("transitions")
	# Fixture legs: 8 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty():
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Negative controls: no classic partition claim, no
	# silent skip, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/building_material_partitions.gd")
	for tok in ["classic partition", "silent_skip",
			"debug_panel"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.9 down to 16/16.1.
	var neighbours := {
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
	# Register: 1 VERIFY row once, owner 16.10 (never
	# published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-30.7-building-partitions") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_10_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
