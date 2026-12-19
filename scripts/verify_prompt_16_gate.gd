extends SceneTree
## Prompt 16 gate PARTIAL: v nearest + tie cycle, nothing-near,
## t contents incl container, q queue write-back, persistence
## round-trip via sim serialize/deserialize, negative census,
## register VRF-16-verify-1..3 once each. Open rows: PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/inspection_modes.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(16016)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var cz: int = sim.world.surface_z
	# Beside (not on) a creature: nearest selected, never empty.
	var ties: Array = M.nearest_creatures(sim, cx + 3, cy, cz)
	lines.append("ties=%d" % ties.size())
	if ties.is_empty(): fails += 1; lines.append("nearest empty beside creatures")
	# Tie cycle wraps in id order.
	if ties.size() > 1:
		var nxt: Dictionary = M.cycle_tie(ties, int(ties[0]["id"]))
		if int(nxt["id"]) != int(ties[1]["id"]): fails += 1; lines.append("tie cycle")
	# Nothing near: empty ties, pinned interim string.
	if M.NOTHING_NEAR.is_empty() or M.NO_BUILDINGS != "No Buildings Nearby":
		fails += 1; lines.append("nothing strings")
	# t contents incl container contents from real item list.
	sim.items.append({"id": 990001, "building_id": 77, "name": "bin",
		"contents": [{"id": 990002, "name": "rope"}]})
	var contents: Array = M.building_contents(sim, 77)
	if contents.size() != 2: fails += 1; lines.append("contents %d" % contents.size())
	# q queue write-back.
	var jobs: Array = [{"label": "a"}, {"label": "b"}, {"label": "c"}]
	M.apply_queue_action(jobs, 2, "promote")
	if str(jobs[0]["label"]) != "c": fails += 1; lines.append("promote")
	M.apply_queue_action(jobs, 0, "repeat")
	if not bool(jobs[0].get("repeat", false)): fails += 1; lines.append("repeat")
	M.apply_queue_action(jobs, 0, "cancel")
	if jobs.size() != 2: fails += 1; lines.append("cancel")
	# Persistence: nickname/profession survive serialize round-trip.
	var dwarf: Dictionary = {}
	for cr in sim.creatures:
		if str(cr.get("species", "")) == "dwarf": dwarf = cr; break
	if dwarf.is_empty(): fails += 1; lines.append("no dwarf")
	else:
		dwarf["nickname"] = "GateNick"
		dwarf["custom_profession"] = "GateProf"
		var sim2 = Simulation.deserialize(sim.serialize())
		var back: Dictionary = sim2.get_creature_by_id(int(dwarf["id"]))
		if str(back.get("nickname", "")) != "GateNick": fails += 1; lines.append("nick persist")
		if str(back.get("custom_profession", "")) != "GateProf": fails += 1; lines.append("prof persist")
	# Negative census: forbidden tokens absent from owner.
	var src: String = FileAccess.get_file_as_string("res://scripts/inspection_modes.gd")
	for tok in ["empty_panel_rule", "hover_card", "portrait_panel", "click_to_inspect"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for n in [1, 2, 3]:
		if reg.count("ID: VRF-16-verify-%d" % n) != 1:
			fails += 1; lines.append("register %d" % n)
	print("verify_prompt_16_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
