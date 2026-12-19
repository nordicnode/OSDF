extends SceneTree
## Prompt 16.3 gate PARTIAL: [t] flags branch pinned ref 61,
## nesting/empty interim VRF-16.3-t-nesting/t-empty-forms open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/building_contents.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(160163)
	# Flags branch: all four toggle on still seeds / forge goblinite.
	var seeds := {"id": 1, "name": "plump helmet spawn"}
	var sword := {"id": 2, "name": "copper short sword"}
	for row in M.FLAG_ROWS:
		if not M.toggle_flag(seeds, str(row["key"])): fails += 1; lines.append("toggle " + str(row["key"]))
		if not bool(seeds.get(str(row["flag"]), false)): fails += 1; lines.append("flag set " + str(row["flag"]))
		M.toggle_flag(seeds, str(row["key"]))
		if bool(seeds.get(str(row["flag"]), true)): fails += 1; lines.append("flag unset " + str(row["flag"]))
	if M.toggle_flag(sword, "z"): fails += 1; lines.append("bad key toggled")
	# Order + nesting + cage occupant.
	var barrel := {"id": 3, "name": "oak barrel", "contents": [{"id": 4, "name": "dwarven wine"}]}
	var rows: Array = M.contents_rows([seeds, barrel], {"name": "Stray Cat", "species": "cat"})
	lines.append("rows=%d first=%s" % [rows.size(), str(rows[0]["text"]) if not rows.is_empty() else ""])
	if rows.size() != 4: fails += 1; lines.append("row count")
	elif str(rows[0]["kind"]) != "occupant" or int(rows[3]["indent"]) != 2: fails += 1; lines.append("occupant/nesting")
	if M.empty_form("cage") != "Empty cage." or M.empty_form("workshop") != "No items.":
		fails += 1; lines.append("empty forms")
	# Stockpile/floor deliberate outcome, Enter return position.
	if M.target_outcome(false) != "No Buildings Nearby" or M.target_outcome(true) != "":
		fails += 1; lines.append("target outcome")
	if M.return_position(2, 5) != 2 or M.return_position(9, 5) != 4:
		fails += 1; lines.append("return position")
	# Persistence: flag state survives serialize round-trip.
	var it: Dictionary = {}
	for cand in sim.items:
		it = cand; break
	if not it.is_empty():
		M.toggle_flag(it, "f")
		var data: Dictionary = sim.serialize()
		var sim2 = Simulation.deserialize(data)
		var found := false
		for cand2 in sim2.items:
			if int(cand2.get("id", -1)) == int(it.get("id", -2)):
				found = bool(cand2.get("forbidden", false))
		if not found: fails += 1; lines.append("flag persistence")
	# Negative census + register once each.
	var src: String = FileAccess.get_file_as_string("res://scripts/building_contents.gd")
	for tok in ["hover_card", "click_to_inspect", "invented_listing"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-16.3-t-branch", "VRF-16.3-t-nesting", "VRF-16.3-t-empty-forms", "VRF-16.3-t-footer"]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_16_3_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
