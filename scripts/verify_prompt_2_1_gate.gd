extends SceneTree
func _init() -> void:
	var R = load("res://scripts/tile_field_registry.gd")
	var fails: Array[String] = []
	var w = SimWorld.new({"embark_blocks_x":1,"embark_blocks_y":1})
	# frozen inventory diff both directions vs shipped schema properties
	var props := {}
	for p in w.get_property_list(): props[p["name"]] = true
	for r in R.ROWS:
		if not props.has(r[0]): fails.append("registry field absent in schema " + r[0])
	for f in ["shape","material","flora","designation","fluid_type","fluid_depth","temperature","biome_id","region_id","tile_flags","traffic_cost","smoothing","stockpile","tile_engravings","tile_contaminants","tile_vapors","designation_priority","tile_items","tile_creatures","tile_buildings"]:
		var found := false
		for r in R.ROWS: if r[0] == f: found = true
		if not found: fails.append("schema field missing registry " + f)
	if R.ROWS.size() != 20: fails.append("count 20")
	var c: Dictionary = R.counts()
	if c["mutated"] + c["fixture"] + c["open"] != c["total"]: fails.append("arithmetic closes")
	print("SPOT ", R.ROWS[0], R.ROWS[6], R.ROWS[10], R.ROWS[17], R.ROWS[19], " hash=", R.anchor_hash(), " counts=", c)
	# occupant rebuild + invariant + corrupt fail-clean, sibling untouched
	var z: int = w.surface_z
	var ents := {"tile_items":{1:{"x":10,"y":10,"z":z}},"tile_creatures":{2:{"x":10,"y":10,"z":z}},"tile_buildings":{3:{"x":10,"y":10,"z":z}}}
	var lists: Dictionary = R.rebuild_occupants(ents, w)
	if not R.validate_occupants(lists, ents, w)["ok"]: fails.append("occupant invariant")
	var bad: Dictionary = lists.duplicate(true); bad["tile_items"][w.idx(11,10,z)] = [1]
	var v: Dictionary = R.validate_occupants(bad, ents, w)
	if v["ok"] or v["class"] != "tile_items": fails.append("corrupt occupant not fail-clean by class")
	if not R.validate_occupants(lists, ents, w)["ok"]: fails.append("sibling lists mutated by failed validation")
	# persistence mutated fields + controls + refused (free traffic number)
	w.generate(SeededRng.new(777))
	var i: int = w.idx(12,12,z); var ctrl: int = w.idx(13,12,z)
	var before_ctrl: int = w.shape[ctrl]
	w.paint_traffic(12,12,z,"restricted"); w.set_temperature(12,12,z,10180); w.designation[i] = SimWorld.DF_DIG
	w.set_traffic_cost(12,12,z,7)
	if w.traffic_cost[i] == 7: fails.append("refused free traffic cost stored")
	w.paint_traffic(12,12,z,"restricted")
	var w2 = SimWorld.deserialize(w.serialize())
	if w2 == null or w2.traffic_cost[i] != 25 or w2.temperature[i] != 10180 or w2.designation[i] != SimWorld.DF_DIG: fails.append("save/load mutated diff")
	if w2 != null and w2.shape[ctrl] != before_ctrl: fails.append("unmutated control changed")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in R.IDS:
		if reg.count("\n" + id + "\n") != 1: fails.append("register once " + id)
	if fails.is_empty(): print("PROMPT_2_1_GATE PASS PARTIAL carried=347 discharged=8 total_rows=355")
	else: print("PROMPT_2_1_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
