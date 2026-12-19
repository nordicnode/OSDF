extends SceneTree
## Prompt 19.24 gate PARTIAL naming VERIFY-30.12-seed-return.
## Fixture in-memory only (6.14), cleanup by dropping dicts.
## Negative: cook must not return seed; rotten must not
## display in viable count; species must not generalise.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/seed_provenance_chain.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var plant := {"species": "plump helmet",
		"seed_bearing": true, "quality": 3}
	for t in ["eat_raw", "brew_plant", "brew_fruit",
			"mill_plant", "process_to_bag",
			"process_to_barrel", "process_to_thread",
			"make_sheet_from_plant",
			"make_slurry_from_plant"]:
		var r: Dictionary = O.apply(t, plant)
		if str(r["verdict"]) != "returned" \
				or str(r["returned_seed"]["species"]) \
				!= "plump helmet" \
				or int(r["returned_seed"]["quality"]) != 0:
			fails += 1; print("return ", t, r)
	for t in ["cook", "mill_seeds_to_paste",
			"press_oil_from_seed", "press_honeycomb",
			"extract_from_plant", "plant_seed"]:
		var r2: Dictionary = O.apply(t, plant)
		if str(r2["verdict"]) == "returned" \
				or r2.has("returned_seed"):
			fails += 1; print("must not return ", t, r2)
	# Non-seed-bearing returns nothing even on brew.
	var nb: Dictionary = O.apply("brew_plant",
		{"species": "meat", "seed_bearing": false})
	if str(nb["verdict"]) != "none" or nb.has("returned_seed"):
		fails += 1; print("nonbearing ", nb)
	if O.apply("nope", plant)["ok"]:
		fails += 1; print("unknown accepted")
	# Storage across degradation boundary: refuse rotten
	# not viable/plantable; bag/forbidden/carried viable.
	if O.storage_verdict("refuse", true)["viable"]:
		fails += 1; print("rotten viable")
	if not O.storage_verdict("contained_in_bag", false)["plantable"]:
		fails += 1; print("bag not plantable")
	var fb: Dictionary = O.storage_verdict("forbidden", false)
	if not fb["viable"] or fb["plantable"]:
		fails += 1; print("forbidden ", fb)
	# Caps genuine 200/3000.
	var cap: Dictionary = O.cap_excess(250, 3100)
	if int(cap["specific_excess"]) != 50 \
			or int(cap["fortress_excess"]) != 100:
		fails += 1; print("cap ", cap)
	# Display count only, rotten excluded, no band.
	var dc: Dictionary = O.display_count([
		{"stack_count": 10}, {"stack_count": 5,
		"rotten": true}])
	if int(dc["displayed"]) != 10 or dc["viability_band"]:
		fails += 1; print("display ", dc)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-30.12-seed-return") != 1:
		fails += 1; print("register count")
	print("PROMPT19_24_GATE ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
