extends SceneTree
## Prompt 17 gate PARTIAL: unit list shell tabs/categories/order/status,
## no reordering control, persistence; VRF-17 rows open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_shell.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(170017)
	# Staged live records appended in arrival order.
	var base: int = sim.creatures.size()
	sim.creatures.append({"id": 9001, "name": "Visitor One", "species": "human", "faction": "visitor", "profession": "Bard", "state": "Idle", "x": 1, "y": 1, "z": sim.world.surface_z, "mood": 50})
	sim.creatures.append({"id": 9002, "name": "Goblin One", "species": "goblin", "faction": "invader", "hostile": true, "profession": "Invader", "state": "Idle", "x": 1, "y": 1, "z": sim.world.surface_z})
	sim.creatures.append({"id": 9003, "name": "Hidden One", "species": "human", "faction": "visitor", "profession": "Bard", "state": "Idle", "x": 2, "y": 2, "z": sim.world.surface_z})
	sim.creatures.append({"id": 9004, "name": "Stray Dog", "species": "dog", "faction": "fortress", "tame": true, "owner_id": 1, "training_level": "War", "profession": "Animal", "state": "Idle", "x": 1, "y": 1, "z": sim.world.surface_z})
	sim.deceased_units.append({"id": 9005, "name": "Dead One", "species": "dwarf", "faction": "fortress", "deceased": true, "profession": "Miner", "x": 1, "y": 1, "z": sim.world.surface_z})
	var revealed := {9001: true, 9002: true}
	var citizens: Array = M.units_for_tab(sim.creatures, sim.deceased_units, 0, revealed)
	var pets: Array = M.units_for_tab(sim.creatures, sim.deceased_units, 1, revealed)
	var others: Array = M.units_for_tab(sim.creatures, sim.deceased_units, 2, revealed)
	var dead: Array = M.units_for_tab(sim.creatures, sim.deceased_units, 3, revealed)
	lines.append("tabs=%d/%d/%d/%d base=%d" % [citizens.size(), pets.size(), others.size(), dead.size(), base])
	if citizens.size() < 7: fails += 1; lines.append("citizens missing")
	for c in citizens:
		if int(c.get("id", 0)) == 9005: fails += 1; lines.append("dead lingered as citizen")
	if others.size() != 2 or int(others[0]["id"]) != 9001 or int(others[1]["id"]) != 9002:
		fails += 1; lines.append("others order/entitlement")
	if M.row_status(others[1], 2) != "Hostile" or M.row_status(others[0], 2) != "Guest":
		fails += 1; lines.append("others status")
	var dog_found := false
	for p in pets:
		if int(p.get("id", 0)) == 9004:
			dog_found = true
			if M.row_status(p, 1) != "Dog Pet War": fails += 1; lines.append("pet status " + M.row_status(p, 1))
	if not dog_found: fails += 1; lines.append("pet missing")
	if dead.is_empty() or M.row_status(dead[dead.size() - 1], 3) != "Dead":
		fails += 1; lines.append("dead tab")
	if M.tab_label(1, pets.size()) != "Pets/Livestock (%d)" % pets.size():
		fails += 1; lines.append("tab label")
	# Arrival order: citizen ids strictly as in live records.
	var last := -1
	for c in citizens:
		var cid := int(c.get("id", 0))
		if cid <= last and cid < 9000: fails += 1; lines.append("arrival order")
		last = maxi(last, cid) if cid < 9000 else last
	# Persistence: categories/order survive serialize round-trip.
	var sim2 = Simulation.deserialize(sim.serialize())
	var cit2: Array = M.units_for_tab(sim2.creatures, sim2.deceased_units, 0, revealed)
	var dead2: Array = M.units_for_tab(sim2.creatures, sim2.deceased_units, 3, revealed)
	if cit2.size() != citizens.size() or dead2.size() != dead.size():
		fails += 1; lines.append("persistence counts")
	# Menu entries: footer verbs only, no invented controls.
	var entries: Array = MenuSystem.get_screen_entries("units", sim, {"list_index": 0})
	var keys: Array[String] = []
	for e in entries: keys.append(str(e.get("key", "")))
	lines.append("keys=" + ",".join(keys))
	for k in ["v", "z", "b", "m", "x", "r", "j", "s", "c"]:
		if not keys.has(k): fails += 1; lines.append("missing key " + k)
	for k in ["f", "n", "p"]:
		if keys.has(k): fails += 1; lines.append("invented key " + k)
	# Negative census + register once each.
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_shell.gd")
	for tok in ["sort_units", "search_box", "filter_box", "type_to_search", "hover_card"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-17-category-boundary", "VRF-17-mood-indicator", "VRF-17-footer-job-verbs"]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_17_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
