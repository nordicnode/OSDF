extends SceneTree
## Prompt 16.1 gate PARTIAL: six distinct v routes exact binds,
## p-l labor route stated (toggle owned elsewhere), t action
## toggles write back (ref 61), stale selection cleared,
## nickname/profession persistence, negative census, register
## VRF-16.1-verify-1..3 once each. Open rows: PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/view_mode_actions.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	# Six routes distinct, exact keys, g skills vs p-l labors.
	var keys: Array = []
	for r in M.ROUTES: keys.append(str(r["key"]))
	if keys != ["g", "i", "p", "w", "z", "Enter"]:
		fails += 1; lines.append("route keys %s" % str(keys))
	if str(M.route_for_key("g")["shows"]) != "skills": fails += 1; lines.append("g skills")
	if str(M.route_for_key("z")["shows"]) == str(M.route_for_key("Enter")["shows"]):
		fails += 1; lines.append("z/Enter collapsed")
	if str(M.PREF_KEYS["l"]) != "UNITVIEW_PRF_PROF": fails += 1; lines.append("p-l")
	if str(M.PREF_KEYS["e"]) != "UNITVIEW_PRF_EXPEL": fails += 1; lines.append("pref e expel")
	# t toggles write back and toggle off again.
	var item: Dictionary = {"id": 1, "name": "anvil"}
	for k in ["f", "d", "m", "h"]:
		if not M.toggle_item_flag(item, k): fails += 1; lines.append("toggle " + k)
	if not (bool(item["forbidden"]) and bool(item["dump"]) and bool(item["melt"]) and bool(item["hidden"])):
		fails += 1; lines.append("flags set")
	M.toggle_item_flag(item, "f")
	if bool(item["forbidden"]): fails += 1; lines.append("flag untoggle")
	if M.toggle_item_flag(item, "q"): fails += 1; lines.append("bad key accepted")
	# Beside-dwarf nearest (16 rule), stale selection, persistence.
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(160161)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var cz: int = sim.world.surface_z
	var IM = load("res://scripts/inspection_modes.gd")
	var ties: Array = IM.nearest_creatures(sim, cx + 3, cy, cz)
	if ties.is_empty(): fails += 1; lines.append("nearest beside empty")
	var dwarf: Dictionary = {}
	for cr in sim.creatures:
		if str(cr.get("species", "")) == "dwarf": dwarf = cr; break
	if dwarf.is_empty(): fails += 1; lines.append("no dwarf")
	else:
		if M.live_selection(sim, int(dwarf["id"])).is_empty():
			fails += 1; lines.append("live selection")
		dwarf["alive"] = false
		if not M.live_selection(sim, int(dwarf["id"])).is_empty():
			fails += 1; lines.append("stale dead shown")
		dwarf["alive"] = true
		dwarf["nickname"] = "GateNick161"
		dwarf["custom_profession"] = "GateProf161"
		var sim2 = Simulation.deserialize(sim.serialize())
		var back: Dictionary = sim2.get_creature_by_id(int(dwarf["id"]))
		if str(back.get("nickname", "")) != "GateNick161": fails += 1; lines.append("nick persist")
		if str(back.get("custom_profession", "")) != "GateProf161": fails += 1; lines.append("prof persist")
	# Negative census.
	var src: String = FileAccess.get_file_as_string("res://scripts/view_mode_actions.gd")
	for tok in ["empty_panel_rule", "labor_tab", "portrait_panel", "mouse_first"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for n in [1, 2, 3]:
		if reg.count("ID: VRF-16.1-verify-%d" % n) != 1:
			fails += 1; lines.append("register %d" % n)
	print("verify_prompt_16_1_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
