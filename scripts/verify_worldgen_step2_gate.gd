extends SceneTree
## Vertical slice Step 2 gate PASS PARTIAL (real world record/fields)
const Owner = preload("res://scripts/world_generation.gd")

func _init() -> void:
	var fails: Array = []
	# Genuine tables exact
	if Owner.SIZES != [17, 33, 65, 129, 257]: fails.append("sizes")
	if Owner.HISTORY_YEARS != [5, 125, 250, 550, 1050]:
		fails.append("history years")
	if Owner.MINERAL_SCARCITY != [50000, 10000, 2500, 500, 100]:
		fails.append("mineral scarcity")
	if Owner.PRESETS.size() != 10: fails.append("preset count")
	if int(Owner.PRESETS[0]["dim"]) != 257 or int(Owner.PRESETS[9]["dim"]) != 17:
		fails.append("preset dims")
	for k in ["exact_fractal_algorithm_evidenced",
			"savagery_bias_evidenced", "rejection_thresholds_evidenced",
			"history_simulation_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)

	# Basic params: every row consumed, exact values
	var cfg := {"size_idx": 3, "history_idx": 2, "civs_idx": 2,
		"sites_idx": 2, "beasts_idx": 2, "savagery_idx": 4,
		"minerals_idx": 3, "world_name": "Test"}
	var p: Dictionary = Owner.basic_params(cfg)
	if int(p["dim_x"]) != 129 or int(p["dim_y"]) != 129: fails.append("dim 129")
	if int(p["end_year"]) != 250: fails.append("end year 250")
	if int(p["total_civ_number"]) != 24: fails.append("civs 24")
	if int(p["site_cap"]) != 1040: fails.append("sites 1040")
	if int(p["megabeast_cap"]) != 18 or int(p["semimegabeast_cap"]) != 37 \
			or int(p["titan_number"]) != 9: fails.append("beasts 18/37/9")
	if int(p["mineral_scarcity"]) != 500: fails.append("mineral 500")
	if int(p["savagery_bias"]) != 30: fails.append("savagery bias")
	if int(p["embark_points"]) != 1504: fails.append("embark points")

	# Advanced params consumed
	var ap: Dictionary = Owner.advanced_params(2,
		{"end_year": 550, "embark_points": 2000, "site_cap": 500,
		"pop_cap": 9000}, {"world_name": "Adv"})
	if int(ap["dim_x"]) != 129 or not bool(ap["island"]):
		fails.append("adv preset medium island")
	if int(ap["end_year"]) != 550 or int(ap["embark_points"]) != 2000 \
			or int(ap["site_cap"]) != 500 \
			or int(ap["total_civ_population"]) != 9000:
		fails.append("adv params consumed")

	# Generation deterministic, fields sized, biome from fields
	var small: Dictionary = Owner.basic_params(
		{"size_idx": 1, "history_idx": 0, "civs_idx": 2, "sites_idx": 2,
		"beasts_idx": 2, "savagery_idx": 2, "minerals_idx": 2})
	var a: Dictionary = Owner.generate(small, 1337)
	var b: Dictionary = Owner.generate(small, 1337)
	var c: Dictionary = Owner.generate(small, 2048)
	if not bool(a.get("accepted", false)): fails.append("small accepted")
	if a["elevation"] != b["elevation"] or a["biome"] != b["biome"]:
		fails.append("determinism same seed")
	if a["elevation"] == c["elevation"]: fails.append("seed matters")
	if (a["elevation"] as PackedByteArray).size() != 33 * 33 * 2:
		fails.append("elevation size")
	for f in ["temperature", "rainfall", "drainage", "savagery",
			"volcanism", "evil", "biome"]:
		if (a[f] as PackedByteArray).size() != 33 * 33:
			fails.append("field size " + f)
	var tallies: Dictionary = Owner.field_tallies(a)
	if int(tallies["land_tiles"]) + int(tallies["ocean_tiles"]) != 33 * 33:
		fails.append("tally total")
	if int(tallies["land_tiles"]) == 0: fails.append("has land")

	# Record section round-trip
	var section: Dictionary = Owner.record_section(a)
	if Owner.decode_field(section, "biome") != a["biome"]:
		fails.append("b64 round trip")
	if Owner.biome_at(section, -1, 0) != "": fails.append("biome oob")
	if Owner.biome_at(section, 16, 16) == "": fails.append("biome centre")
	if Owner.primary_biome(section) == "ocean": fails.append("primary land")

	# Savagery row actually shifts field
	var calm: Dictionary = Owner.generate(Owner.basic_params(
		{"size_idx": 1, "savagery_idx": 0}), 99)
	var wild: Dictionary = Owner.generate(Owner.basic_params(
		{"size_idx": 1, "savagery_idx": 4}), 99)
	var calm_sum := 0
	var wild_sum := 0
	for i in range(33 * 33):
		calm_sum += calm["savagery"][i]
		wild_sum += wild["savagery"][i]
	if wild_sum <= calm_sum: fails.append("savagery consumed")

	# Rejection: impossible peak demand rejects every attempt
	var hard: Dictionary = small.duplicate(true)
	hard["peak_min"] = 100000
	var r: Dictionary = Owner.generate(hard, 1337, 3)
	if bool(r.get("accepted", true)): fails.append("rejection fires")
	if int(r.get("rejected", 0)) != 3: fails.append("rejected count")

	# Large dims generate (257) within reason
	var large: Dictionary = Owner.generate(Owner.basic_params(
		{"size_idx": 4, "history_idx": 4}), 7, 5)
	if (large["biome"] as PackedByteArray).size() != 257 * 257:
		fails.append("large biome size")

	if fails.is_empty():
		print("verify_worldgen_step2_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails: print("FAIL: ", f)
		quit(1)
