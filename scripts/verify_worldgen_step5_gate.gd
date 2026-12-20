extends SceneTree
## Vertical slice Step 5 gate PASS PARTIAL (advanced parameters).
const Owner = preload("res://scripts/world_gen_params.gd")
const WorldGen = preload("res://scripts/world_generation.gd")

func _init() -> void:
	var fails: Array = []
	for k in ["editor_order_past_first_screen_evidenced",
			"all_ranges_evidenced", "nullify_evidenced",
			"all_params_consumed_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)
	# Shipped census exact.
	var sets: Array = Owner.shipped_sets()
	if sets.size() != 10: fails.append("10 shipped sets")
	var titles: Array = []
	for s in sets:
		titles.append(str(s["title"]))
		if (s["values"] as Dictionary).size() != 85:
			fails.append("85 values " + str(s["title"]))
		if (s["region_counts"] as Dictionary).size() != 9:
			fails.append("9 region counts " + str(s["title"]))
	if titles != ["LARGE ISLAND", "LARGE REGION", "MEDIUM ISLAND",
			"MEDIUM REGION", "SMALL ISLAND", "SMALL REGION",
			"SMALLER ISLAND", "SMALLER REGION", "POCKET ISLAND",
			"POCKET REGION"]:
		fails.append("titles order " + str(titles))
	# Same-size sets differ (spec Prompt 31 example).
	if Owner.get_int(sets[0], "SUBREGION_MAX", 0, 0) != 3500 \
			or Owner.get_int(sets[1], "SUBREGION_MAX", 0, 0) != 2750 \
			or Owner.get_int(sets[0], "CULL_HISTORICAL_FIGURES", 0, 9) != 0 \
			or Owner.get_int(sets[1], "CULL_HISTORICAL_FIGURES", 0, 9) != 1 \
			or Owner.get_int(sets[0], "COMPLETE_OCEAN_EDGE_MIN", 0, 9) != 4 \
			or Owner.get_int(sets[1], "COMPLETE_OCEAN_EDGE_MIN", 0, 9) != 0:
		fails.append("large island vs region pins")
	if Owner.TOKEN_ORDER.size() != 86:
		fails.append("86 tokens")
	# Editor census: every token reachable, consumption labelled.
	var defs: Array = Owner.param_defs()
	var seen := {}
	for d in defs:
		seen[str(d["token"]).split(":")[0]] = true
		if str(d["consumed"]) not in ["consumed", "record", "pending"]:
			fails.append("consumption label " + str(d["key"]))
	for tok in Owner.TOKEN_ORDER:
		if tok == "DIM": continue # dims edited on preset screen iupo
		if not seen.has(tok): fails.append("token not in editor " + tok)
	var census: Dictionary = Owner.consumption_census()
	if int(census["total"]) != defs.size() \
			or int(census["pending"]) == 0:
		fails.append("census honest " + str(census))
	# First-screen order/labels exact (capture 06).
	var head_labels: Array = []
	for i in range(16): head_labels.append(str(defs[i]["label"]))
	if head_labels != ["Use Seed", "Seed", "Use History Seed", "Seed",
			"Use Name Seed", "Seed", "Use Creature Seed", "Seed",
			"Embark Points", "End Year",
			"Population Cap After Civ Creation",
			"Site Cap After Civ Creation",
			"Percentage Beasts Dead For Stoppage",
			"Year to Begin Checking Megabeast Percentage",
			"Cull Unimportant Historical Figures",
			"Reveal All Historical Events"]:
		fails.append("first screen labels " + str(head_labels))
	# Round-trip lossless incl unknown token + seeds + custom name.
	var edited: Dictionary = sets[2].duplicate(true)
	edited["values"]["SEED"] = "31337"
	edited["values"]["CUSTOM_NAME"] = "Realm of Tests"
	edited["extra"] = [["FUTURE_TOKEN", "7:8"]]
	Owner.set_part(edited, "EMBARK_POINTS", 0, "2000")
	var text: String = Owner.serialize_sets([edited] + sets.slice(0, 2))
	var back: Array = Owner.parse_sets(text)
	if back.size() != 3: fails.append("round-trip set count")
	var same := true
	for k in edited["values"]:
		if str(back[0]["values"].get(k, "")) != str(edited["values"][k]):
			same = false
	if back[0]["values"].size() != edited["values"].size():
		same = false
	for k in edited["region_counts"]:
		if str(back[0]["region_counts"].get(k, "")) \
				!= str(edited["region_counts"][k]):
			same = false
	if str(back[0]["extra"]) != str(edited["extra"]):
		same = false
	if not same:
		fails.append("round-trip values identical")
	if Owner.serialize_sets(back) != text:
		fails.append("round-trip text identical")
	# Save/load file genuine format.
	var path := "user://world_gen_step5_gate.txt"
	if not Owner.save_sets(sets, path): fails.append("save sets")
	var loaded: Array = Owner.load_sets(path)
	if loaded.size() != 10 \
			or Owner.serialize_sets(loaded) != Owner.serialize_sets(sets):
		fails.append("file round-trip")
	# Editing: adjust clamps, typed, nullify, pole, mesh display.
	var s0: Dictionary = sets[0].duplicate(true)
	var by_key := {}
	for d in defs: by_key[str(d["key"])] = d
	Owner.adjust(s0, by_key["EMBARK_POINTS"], 1)
	if Owner.get_int(s0, "EMBARK_POINTS", 0, 0) != 1514:
		fails.append("adjust step")
	if not Owner.set_typed(s0, by_key["END_YEAR"], "99999") \
			or Owner.get_int(s0, "END_YEAR", 0, 0) != 10000:
		fails.append("typed clamp")
	Owner.nullify(s0, by_key["PEAK_NUMBER_MIN"])
	if Owner.get_int(s0, "PEAK_NUMBER_MIN", 0, 9) != 0:
		fails.append("nullify zero")
	if Owner.display_value(s0, by_key["ELEVATION_FREQUENCY.0"]) != "Ignore":
		fails.append("mesh ignore display")
	Owner.adjust(s0, by_key["POLE"], 1)
	if str(s0["values"]["POLE"]) == "NORTH_AND_OR_SOUTH":
		fails.append("pole cycles")
	# Dimension resize resets to nearest shipped base, keeps title.
	var rs: Dictionary = Owner.resized_set(sets[0], 65, 65)
	if Owner.get_int(rs, "DIM", 0, 0) != 65 \
			or str(rs["title"]) != "LARGE ISLAND":
		fails.append("resize dim/title")
	# Generation params consume the set exactly.
	var params: Dictionary = Owner.generation_params(edited, {})
	if int(params["dim_x"]) != 129 or int(params["embark_points"]) != 2000 \
			or str(params["world_name"]) != "Realm of Tests" \
			or int(params["total_civ_number"]) != 24:
		fails.append("generation params from set")
	# Consumption: terrain max + region-count rejection bite.
	var pocket: Dictionary = sets[9].duplicate(true)
	Owner.set_part(pocket, "ELEVATION", 1, "150")
	Owner.set_part(pocket, "PEAK_NUMBER_MIN", 0, "0")
	Owner.set_part(pocket, "VOLCANO_MIN", 0, "0")
	Owner.set_part(pocket, "COMPLETE_OCEAN_EDGE_MIN", 0, "0")
	for kind in Owner.REGION_KINDS:
		pocket["region_counts"][kind] = "0:0:0"
	for tok in ["ELEVATION_RANGES", "RAIN_RANGES", "DRAINAGE_RANGES",
			"SAVAGERY_RANGES", "VOLCANISM_RANGES"]:
		pocket["values"][tok] = "0:0:0"
	pocket["values"]["SUBREGION_MAX"] = "5000"
	var p2: Dictionary = Owner.generation_params(pocket, {})
	var st: Dictionary = WorldGen.generate(p2, 777)
	if not bool(st.get("accepted", false)):
		fails.append("relaxed pocket accepted " + str(st.get("rejection", "")))
	var elev: PackedByteArray = st["elevation"]
	var max_e := 0
	for i in range(elev.size() / 2):
		max_e = maxi(max_e, elev[i * 2] | (elev[i * 2 + 1] << 8))
	if max_e > 150: fails.append("elevation maximum consumed %d" % max_e)
	Owner.set_part(pocket, "REGION_COUNTS:MOUNTAINS", 0, "99999")
	var p3: Dictionary = Owner.generation_params(pocket, {})
	var st3: Dictionary = WorldGen.generate(p3, 777, 3)
	if bool(st3.get("accepted", true)) \
			or not str(st3.get("rejection", "")).begins_with("region_count"):
		fails.append("region count rejection consumed")
	if fails.is_empty():
		print("verify_worldgen_step5_gate PASS PARTIAL defs=%d census=%s" % [
			defs.size(), str(census)])
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
