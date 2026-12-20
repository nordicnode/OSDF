extends SceneTree
## Audit18 debt fix gate PASS PARTIAL.
## Pinned: F1 "Gate" Zoom at wagon (DF2014:Hotkeys + ref42 capture);
## Building List rooms/buildings/stockpiles/zones each once, wagon
## once (DF2014 Controls guide); welcome native != translated.
const Hotkeys = preload("res://scripts/hotkey_slots.gd")
const Names = preload("res://scripts/name_generator.gd")
const Intro = preload("res://scripts/fortress_intro.gd")

func _init() -> void:
	var fails: Array = []
	var slots: Array = Hotkeys.fresh_slots(0, Vector3i(10, 20, 30))
	if slots.size() != 16: fails.append("16 slots")
	if str(slots[0].name) != "Gate": fails.append("F1 name Gate exact")
	if str(slots[0].mode) != "zoom" or not bool(slots[0].is_set): fails.append("F1 zoom set")
	if int(slots[0].x) != 10 or int(slots[0].y) != 20 or int(slots[0].z) != 30: fails.append("F1 at wagon")
	for i in range(1, 16):
		if str(slots[i].name) != "Hotkey %d" % (i + 1): fails.append("slot %d name" % i)
		if bool(slots[i].is_set): fails.append("slot %d unset" % i)
	var table: Array = Hotkeys.printed_table()
	if str(table[0].default_name) != "Gate" or str(table[0].mode) != "Zoom": fails.append("table Gate Zoom")
	# Native/translated split: distinct for many seeds, welcome prints both.
	for seed_v in range(1, 60):
		var rng = SeededRng.new(seed_v, 404)
		var translated: String = Names.generate_fortress_name(rng)
		var native: String = Names.generate_fortress_native_name(rng, translated)
		if native.is_empty() or native.to_lower() == translated.to_lower():
			fails.append("native distinct seed %d" % seed_v)
	var paras := Intro.paragraphs("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled")
	if not paras[1].ends_with("Nishthosbut, \"Tradedrilled\". Strike the earth!"):
		fails.append("welcome native+translated exact")
	# Building list: fresh sim has exactly one Wagon row; stockpile and
	# zone rows appear once each when present.
	var sim = Simulation.new(1337, {})
	var rows: Array = FortressRenderer.get_rooms_building_list(sim)
	var wagons := 0
	for r in rows:
		if str(r.label) == "Wagon": wagons += 1
	if wagons != 1: fails.append("exactly one Wagon row, got %d" % wagons)
	sim.stockpile_defs.append({"name": "Food Stockpile #1", "kind": "food", "x": 1, "y": 2, "z": 3})
	sim.zones.append({"id": 99, "name": "Meeting Area", "kind": "Meeting Area", "x": 1, "y": 2, "z": 3})
	rows = FortressRenderer.get_rooms_building_list(sim)
	var labels: Array = []
	for r in rows: labels.append(str(r.label))
	if labels.count("Food Stockpile #1") != 1: fails.append("stockpile row once")
	if labels.count("Meeting Area") != 1: fails.append("zone row once")
	if labels.count("Wagon") != 1: fails.append("wagon still once")
	if sim.fortress_native_name.to_lower() == sim.fortress_name.to_lower():
		fails.append("sim native != translated")
	if LookPanelGeometry.SELECTED_FG != 9: fails.append("look selected LBLUE slot 9")
	if InitConfig.get_texture_param() != "LINEAR": fails.append("TEXTURE_PARAM LINEAR default")
	var parsed: Dictionary = InitConfig.parse_init_txt_string("[TEXTURE_PARAM:NEAREST]", "gate", false)
	if str(parsed.get("texture_param", "")) != "NEAREST": fails.append("TEXTURE_PARAM NEAREST parses")
	# Canopy: renderer source must not contain old square/height cliff.
	var src: String = FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	if src.contains("fresh temperate +6 full stipple"): fails.append("canopy +6 cliff removed")
	if not src.contains("per-tree"): fails.append("canopy per-tree colour")
	if not src.contains("DOUBLE-line branch"): fails.append("branch double-line")
	if not src.contains("FRIENDLY_COLOR"): fails.append("civ map friendly colours")
	if src.contains("Organic contour jitter"): fails.append("civ hash terrain removed")
	if fails.is_empty():
		print("PASS PARTIAL audit18 debt gate: Gate/wagon-once/stockpile/zone/native-split exact")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
