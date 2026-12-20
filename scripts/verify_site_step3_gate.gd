extends SceneTree
## Vertical slice Step 3 gate PASS PARTIAL (site selection + finder)
const WorldGen = preload("res://scripts/world_generation.gd")
const Owner = preload("res://scripts/site_selection.gd")

func _init() -> void:
	var fails: Array = []
	if Owner.MODES != ["biome", "neighbors", "civilization",
			"elevation", "cliff"]:
		fails.append("tab modes")
	for k in ["band_thresholds_evidenced",
			"geology_probabilities_evidenced",
			"notes_contents_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)

	var params: Dictionary = WorldGen.basic_params(
		{"size_idx": 2, "history_idx": 0, "civs_idx": 2,
		"sites_idx": 2, "beasts_idx": 2, "savagery_idx": 2,
		"minerals_idx": 2})
	var state: Dictionary = WorldGen.generate(params, 4242)
	var section: Dictionary = WorldGen.record_section(state)
	if not Owner.has_fields(section): fails.append("has fields")
	var b: Dictionary = Owner.bundle(section)
	if int(b["dim_x"]) != 65: fails.append("dim 65")

	# Cursor lands on land, readout from actual tile
	var cur: Vector2i = Owner.initial_cursor(b)
	var t: Dictionary = Owner.tile(b, cur.x, cur.y)
	if not bool(t["land"]): fails.append("cursor land")
	var r: Dictionary = Owner.readout(b, cur.x, cur.y)
	if str(r["biome_label"]) == "": fails.append("biome label")
	if str(r["temperature_label"]) not in ["Freezing", "Cold",
			"Temperate", "Warm", "Hot", "Scorching"]:
		fails.append("temperature vocab")
	if str(r["trees_label"]) not in ["None", "Scarce", "Sparse",
			"Woodland", "Heavily Forested"]:
		fails.append("trees vocab")
	if str(r["surroundings_label"]) not in ["Serene", "Mirthful",
			"Joyous Wilds", "Calm", "Wilderness", "Untamed Wilds",
			"Sinister", "Haunted", "Terrifying"]:
		fails.append("surroundings vocab")
	# Readout changes with cursor (not canned): scan for two labels
	var labels := {}
	for y in range(0, 65, 4):
		for x in range(0, 65, 4):
			var rr: Dictionary = Owner.readout(b, x, y)
			labels[str(rr["biome_label"])] = true
	if labels.size() < 3: fails.append("readout varies by tile")

	# Geology deterministic + soil vocabulary
	var g1: Dictionary = Owner.geology(b, t)
	var g2: Dictionary = Owner.geology(b, t)
	if g1 != g2: fails.append("geology deterministic")
	if Owner.soil_label(1) != "Little soil" \
			or Owner.soil_label(4) != "Very deep soil":
		fails.append("soil vocab")

	# Local biomes cover rectangle exactly, dominant first
	var lbs: Array = Owner.local_biomes(b, cur.x, cur.y, 3, 9, 4, 4)
	var cells := 0
	for lb in lbs: cells += (lb["cells"] as Array).size()
	if cells != 16: fails.append("local biome cells 16")
	if lbs.is_empty(): fails.append("local biomes nonempty")

	# Finder: N/A inert, perfect match for cursor's own bands,
	# impossible combo still returns best candidate on land
	var crit_na: Array = [
		{"label": "X Dimension", "values": ["2", "4"], "idx": 1},
		{"label": "Savagery", "values": ["N/A", "Low"], "idx": 0}]
	var s0: Dictionary = Owner.search(b, crit_na)
	if int(s0["active"]) != 0 or not bool(s0["perfect"]):
		fails.append("finder N/A inert")
	var sav_want: String = "Low" if int(t["savagery"]) < 34 \
		else ("Medium" if int(t["savagery"]) <= 66 else "High")
	var crit: Array = [
		{"label": "X Dimension", "values": ["2", "4", "16"], "idx": 2},
		{"label": "Y Dimension", "values": ["2", "4", "16"], "idx": 0},
		{"label": "Savagery",
			"values": ["N/A", "Low", "Medium", "High"],
			"idx": ["N/A", "Low", "Medium", "High"].find(sav_want)},
		{"label": "River", "values": ["N/A", "Yes", "No"],
			"idx": 1 if bool(g1["river"]) else 2},
		{"label": "Clay", "values": ["N/A", "Yes", "No"],
			"idx": 1 if bool(g1["clay"]) else 2}]
	var s1: Dictionary = Owner.search(b, crit)
	if not bool(s1["perfect"]): fails.append("finder perfect exists")
	if (s1["matches"] as Array).is_empty():
		fails.append("finder matches marked")
	var best: Dictionary = s1["best"]
	var bt: Dictionary = Owner.tile(b, int(best["x"]), int(best["y"]))
	if not bool(bt["land"]): fails.append("finder best land")
	# Best actually satisfies criteria
	var bg: Dictionary = Owner.geology(b, bt)
	if bool(bg["river"]) != bool(g1["river"]):
		fails.append("finder river honoured")
	var crit_hard: Array = [
		{"label": "Temperature",
			"values": ["N/A", "Low", "Medium", "High"], "idx": 1},
		{"label": "Aquifer (Heavy)",
			"values": ["N/A", "Yes", "No"], "idx": 1},
		{"label": "Shallow Metal",
			"values": ["N/A", "None", "Yes", "Multiple"], "idx": 3}]
	var s2: Dictionary = Owner.search(b, crit_hard)
	if int((s2["best"] as Dictionary)["x"]) < 0:
		fails.append("finder candidate fallback")

	if fails.is_empty():
		print("verify_site_step3_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails: printerr("FAIL: " + str(f))
		print("verify_site_step3_gate FAIL PARTIAL")
		quit(1)
