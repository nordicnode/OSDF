extends SceneTree
## Embark readout colours gate PASS PARTIAL.
## Censused 2026-12-20 from classic embark captures: wiki
## Embark.jpg (clay/soil/aquifer/shallow/deep), osradar PNG
## (Temperate/None/Thick/Wilderness/Brook/Deep metal exact RGB),
## halestrom (flux = deep-metal grey), girder (Untamed Wilds),
## volcano PNG (Haunted LMAGENTA, vegetation None LRED exact).
## Interim gradient values remain VERIFY in site_selection.gd.
const Owner = preload("res://scripts/site_selection.gd")
const WorldGen = preload("res://scripts/world_generation.gd")

func _init() -> void:
	var fails: Array = []
	var layers := {
		"Clay": 4, "Shallow Clay": 4,
		"Little soil": 6, "Some soil": 6, "Deep soil": 6,
		"Very deep soil": 6,
		"Light aquifer": 1, "Heavy aquifer": 1,
		"Shallow metal": 15, "Shallow metals": 15,
		"Deep metal": 7, "Deep metals": 7,
		"Flux stone layer": 7}
	for k in layers:
		if Owner.layer_colour(k) != int(layers[k]):
			fails.append("layer " + k)
	if Owner.temperature_colour("Temperate") != 10:
		fails.append("temperate")
	if Owner.temperature_colour("Warm") != 14: fails.append("warm")
	if Owner.trees_colour("None") != 12: fails.append("trees none")
	if Owner.trees_colour("Sparse") != 7: fails.append("trees sparse")
	if Owner.vegetation_colour("None") != 12: fails.append("veg none")
	if Owner.vegetation_colour("Moderate") != 7:
		fails.append("veg moderate")
	if Owner.vegetation_colour("Thick") != 10: fails.append("veg thick")
	if Owner.surroundings_colour("Wilderness") != 2:
		fails.append("wilderness")
	if Owner.surroundings_colour("Untamed Wilds") != 14:
		fails.append("untamed")
	if Owner.surroundings_colour("Haunted") != 13:
		fails.append("haunted")
	# Genuine layer order across a generated world: clay < soil <
	# aquifer < shallow < deep < flux wherever present.
	var rank := func(s: String) -> int:
		if s.contains("Clay"): return 0
		if s.contains("soil"): return 1
		if s.contains("aquifer"): return 2
		if s.begins_with("Shallow metal"): return 3
		if s.begins_with("Deep metal"): return 4
		return 5
	var params: Dictionary = WorldGen.basic_params(
		{"size_idx": 1, "history_idx": 0, "civs_idx": 2,
		"sites_idx": 2, "beasts_idx": 2, "savagery_idx": 2,
		"minerals_idx": 2})
	var section: Dictionary = WorldGen.record_section(
		WorldGen.generate(params, 4242))
	var b: Dictionary = Owner.bundle(section)
	var seen := 0
	for y in range(int(b["dim_y"])):
		for x in range(int(b["dim_x"])):
			var r: Dictionary = Owner.readout(b, x, y)
			var last := -1
			for layer in r["layers"]:
				var rk: int = rank.call(str(layer))
				if rk <= last: fails.append("order " + str(r["layers"]))
				last = rk
				seen += 1
	if seen == 0: fails.append("no layers seen")
	if fails.is_empty():
		print("EMBARK READOUT COLOURS GATE PASS PARTIAL layers=", seen)
		quit(0)
	else:
		for f in fails.slice(0, 20): print("FAIL ", f)
		quit(1)
