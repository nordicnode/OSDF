extends SceneTree
## Prompt 20.23 gate PARTIAL: save materialisation
## partition. 5 classes, 5 transitions, 25 cells, 0
## impossible, 3 absent-form cells, 3 hazards repaired,
## sampled fields never re-rolled, pools invent nobody,
## detail archived not dropped, conservation exact,
## observation changes nothing. Cited owners never
## re-owned. Interim rows behind the 1 open verification
## row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/save_materialisation_partition.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 5 or int(c["transitions"]) != 5 \
			or int(c["cells"]) != 25 \
			or int(c["impossible"]) != 0 \
			or int(c["absent_form_cells"]) != 3 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["full_individual", "abstract_record",
		"counted_pool", "seed_regenerated",
		"derived_state"]
	for entity_class in classes:
		var r: Dictionary = M.row(entity_class)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.23-save-materialisation-partition"] \
				or str(r["grain"]).is_empty() \
				or str(r["loss_ledger"]).is_empty() \
				or str(r["boundary"]).is_empty() \
				or "=" not in str(r["conservation"]) \
				or str(r["remainder"]).is_empty() \
				or str(r["surface"]).is_empty():
			fails += 1; lines.append("row " + entity_class)
		for transition in ["saving", "loading",
				"autosaving", "migrating",
				"tier_mismatch_load"]:
			var cell: Dictionary = M.cell(entity_class,
				transition)
			if cell.is_empty() \
					or not bool(cell["possible"]) \
					or str(cell["before"]).is_empty() \
					or str(cell["after"]).is_empty():
				fails += 1
				lines.append("cell %s %s"
					% [entity_class, transition])
	if not M.row("shadow_tier").is_empty() \
			or not M.cell("full_individual",
				"shadow_transition").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	if not bool(M.action_allowed("counted_pool",
			"save_as_count", "saver")["granted"]) \
			or bool(M.action_allowed("counted_pool",
				"save_in_full", "saver")["granted"]) \
			or bool(M.action_allowed("full_individual",
				"save_as_count", "saver")["granted"]) \
			or not bool(M.action_allowed("seed_regenerated",
				"regenerate_from_seed", "loader")
				["granted"]) \
			or bool(M.action_allowed("derived_state",
				"save_in_full", "saver")["granted"]) \
			or bool(M.action_allowed("full_individual",
				"save_in_full", "observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture: every tier, marked individuals and a
	# counted remainder staged across the grain boundary.
	var o = M.new()
	var fixture := [
		["full_individual", 1, {"fields":
			{"name": "marked dwarf", "skill": 7}}],
		["abstract_record", 1, {"sampled":
			{"name": "tracked noble", "title": "baron",
				"kills": 3}}],
		["counted_pool", 1, {"count": 100, "marked":
			[{"id": 11, "fields": {"name": "named wolf"}},
				{"id": 12, "fields":
					{"name": "kept trader"}}]}],
		["seed_regenerated", 1, {"seed": 4242,
			"params": {"salt": 5},
			"delta": {"generated_a": 999}}],
		["derived_state", 1, {"inputs":
			{"stored_a": 4, "stored_b": 6}}],
	]
	for f in fixture:
		var out: Dictionary = o.register_entity(
			str(f[0]), int(f[1]), f[2])
		if str(out["standing"]) != "registered":
			fails += 1; lines.append("register %s" % str(f))
	if o.total_accounted() != 104 \
			or o.remainder("counted_pool", 1) != 98:
		fails += 1; lines.append("fixture totals %d %d"
			% [o.total_accounted(),
				o.remainder("counted_pool", 1)])
	# Private fields, unknown class, duplicate and
	# count below marked refused.
	if str(o.register_entity("full_individual", 2,
			{"my_tier": 1})["standing"]) \
			!= "rejected_private_field" \
			or str(o.register_entity("shadow", 1,
				{})["standing"]) \
			!= "rejected_unknown_class" \
			or str(o.register_entity("full_individual", 1,
				{})["standing"]) \
			!= "rejected_duplicate_entity" \
			or str(o.register_entity("counted_pool", 2,
				{"count": 1, "marked":
					[{"id": 1, "fields": {}},
						{"id": 2, "fields": {}}]})
				["standing"]) \
			!= "rejected_count_below_marked" \
			or str(o.private_tier_field("counted_pool")
				["standing"]) \
			!= "rejected_private_tier_field":
		fails += 1; lines.append("private field refusals")
	# Observation changes nothing and prints no finer
	# grain than the row produced.
	var before_observe: Dictionary = o.save_snapshot()
	var pool_surface: Dictionary = o.observe(
		"counted_pool", 1)
	if int(pool_surface["count"]) != 100 \
			or int(pool_surface["marked"]) != 2 \
			or int(pool_surface["remainder"]) != 98 \
			or pool_surface.has("fields") \
			or o.save_snapshot() != before_observe:
		fails += 1; lines.append("observation purity")
	# Save partition forms exact per class.
	var snapshot: Dictionary = o.save_snapshot()
	if str(snapshot["full_individual|1"]["form"]) != "full" \
			or str(snapshot["abstract_record|1"]["form"]) \
				!= "abstract" \
			or str(snapshot["counted_pool|1"]["form"]) \
				!= "counted" \
			or int(snapshot["counted_pool|1"]
				["remainder"]) != 98 \
			or str(snapshot["seed_regenerated|1"]["form"]) \
				!= "seed" \
			or snapshot["seed_regenerated|1"].has("fields") \
			or str(snapshot["derived_state|1"]["form"]) \
				!= "absent_derived" \
			or snapshot["derived_state|1"].has("fields"):
		fails += 1; lines.append("save partition forms")
	var accounted: Dictionary = o.account_size(snapshot)
	if int(accounted["entities"]) != 5 \
			or int(accounted["total_accounted"]) != 104 \
			or (accounted["forms"] as Dictionary).size() != 5:
		fails += 1; lines.append("size accounting")
	# Round trip twice: sampled fields never re-rolled,
	# seed regenerates identical, derived re-derives,
	# pool invents nobody, totals conserved, idempotent.
	var loaded: Dictionary = o.load_snapshot(snapshot)
	var abstract_after: Dictionary = o.entity(
		"abstract_record", 1)
	var seed_fields_1: Dictionary = o.entity(
		"seed_regenerated", 1)["fields"]
	var derived_fields: Dictionary = o.entity(
		"derived_state", 1)["fields"]
	if str(loaded["standing"]) != "loaded" \
			or int(loaded["invented"]) != 0 \
			or int(loaded["total_accounted"]) != 104 \
			or int(abstract_after["sampled"]["kills"]) != 3 \
			or str(abstract_after["sampled"]["title"]) \
				!= "baron" \
			or int(seed_fields_1["generated_a"]) != 999 \
			or int(derived_fields["derived_total"]) != 10 \
			or o.remainder("counted_pool", 1) != 98:
		fails += 1; lines.append("first round trip")
	var snapshot2: Dictionary = o.save_snapshot()
	if snapshot2 != snapshot:
		fails += 1; lines.append("save load save idempotent")
	o.load_snapshot(snapshot2)
	if o.entity("seed_regenerated", 1)["fields"] \
			!= seed_fields_1 \
			or o.total_accounted() != 104:
		fails += 1; lines.append("second round trip")
	# Tier-mismatch load, finer: marked materialise,
	# remainder kept counted, 0 invented, notice shown.
	var o2 = M.new()
	var finer: Dictionary = o2.load_snapshot(snapshot,
		{"counted_pool|1": "full_individual"})
	if int(finer["invented"]) != 0 \
			or int(finer["total_accounted"]) != 104 \
			or o2.remainder("counted_pool", 1) != 98 \
			or (o2.entity("counted_pool", 1)["marked"]
				as Array).size() != 2 \
			or (finer["notices"] as Array).size() != 1:
		fails += 1; lines.append("tier mismatch finer")
	# Tier-mismatch load, coarser: detail archived in
	# the loss ledger, never dropped silently.
	var o3 = M.new()
	var coarser: Dictionary = o3.load_snapshot(snapshot,
		{"full_individual|1": "abstract_record"})
	var coarsened: Dictionary = o3.entity(
		"full_individual", 1)
	if str(coarsened["archived_detail"]["name"]) \
			!= "marked dwarf" \
			or (coarsened["loss_ledger"] as Array).size() != 1 \
			or (coarser["notices"] as Array).size() != 1 \
			or int(coarser["total_accounted"]) != 104:
		fails += 1; lines.append("tier mismatch coarser")
	# Materialise and dematerialise across the boundary:
	# conservation exact, overshoot and no-trigger
	# refused, dematerialised fields archived.
	var mat: Dictionary = o.materialise_marked(1, 13,
		{"name": "arriving migrant"}, "local arrival")
	if str(mat["standing"]) != "materialised_marked" \
			or int(mat["marked"]) != 3 \
			or int(mat["remainder"]) != 97 \
			or int(mat["total_accounted"]) != 104 \
			or str(o.materialise_marked(1, 13, {},
				"again")["standing"]) \
			!= "rejected_duplicate_marked" \
			or str(o.materialise_marked(1, 14, {},
				"")["standing"]) \
			!= "rejected_no_trigger":
		fails += 1; lines.append("materialise marked")
	var demat: Dictionary = o.dematerialise_marked(1, 13)
	if str(demat["standing"]) != "dematerialised_counted" \
			or int(demat["marked"]) != 2 \
			or int(demat["remainder"]) != 98 \
			or int(demat["total_accounted"]) != 104 \
			or not o.entity("counted_pool", 1)[
				"archived_detail"].has("13"):
		fails += 1; lines.append("dematerialise marked")
	# Empty remainder refuses materialisation.
	var o4 = M.new()
	o4.register_entity("counted_pool", 1,
		{"count": 1, "marked":
			[{"id": 1, "fields": {"name": "only one"}}]})
	if str(o4.materialise_marked(1, 2, {},
			"arrival")["standing"]) \
			!= "rejected_empty_remainder":
		fails += 1; lines.append("empty remainder")
	# Clone carries the partition, source untouched.
	var cloned: Dictionary = o.clone_partition()
	cloned["copy"].materialise_marked(1, 21,
		{"name": "copy only"}, "copy arrival")
	if str(cloned["standing"]) \
			!= "cloned_partition_carried" \
			or o.remainder("counted_pool", 1) != 98:
		fails += 1; lines.append("clone partition")
	# Later class row: full tuple accepted, incomplete
	# and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed partition row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["grain"] = "rival tier grain"
	if str(o.add_class_row("later_class", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_class_row("later_class",
				tuple).get("standing", "")) \
				!= "rejected_duplicate_class" \
			or str(o.add_class_row("thin_class", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_class_row("rival_class",
				rival).get("standing", "")) \
				!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later class rows")
	# Neighbour preserved: ownership persistence 20.22.
	if not load(
			"res://scripts/ownership_persistence_record.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.22 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.23-save-materialisation-partition") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.23-save-materialisation-partition"))
	if reg.count("ID: VRF-20.22-ownership-persistence-record") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.22-ownership-persistence-record"))
	if fails == 0:
		print("Prompt 20.23 gate PASS PARTIAL fails=0 rows=5 transitions=5 cells=25 impossible=0 absent_form=3 hazards_repaired=3 invented=0 rerolled=none dropped=none")
	else:
		print("Prompt 20.23 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
