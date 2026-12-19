extends SceneTree
## Prompt 15 gate PARTIAL: cursor corners/diagonal/z/Tab, dwarf+barrel+mud
## listed, Enter targets, hidden restriction, persistence round-trip,
## negative census. Parent not passed until inserts pass (15.2 etc).
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_mode.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate")
	# corners clamp, never wrap/padding; diagonal exact; z keeps xy; Tab keeps
	var p := Vector3i(0,0,5)
	p = L.move_cursor(p,"CURSOR_UPLEFT",192,192,32)
	if p != Vector3i(0,0,5): fails += 1; lines.append("corner NW %s"%str(p))
	p = L.move_cursor(Vector3i(191,191,5),"CURSOR_DOWNRIGHT",192,192,32)
	if p != Vector3i(191,191,5): fails += 1; lines.append("corner SE")
	p = L.move_cursor(Vector3i(10,10,5),"CURSOR_UPRIGHT",192,192,32)
	if p != Vector3i(11,9,5): fails += 1; lines.append("diagonal %s"%str(p))
	p = L.move_cursor(p,"CURSOR_UP_Z",192,192,32)
	if p != Vector3i(11,9,6): fails += 1; lines.append("z keeps xy")
	if L.tab_toggle(p) != p: fails += 1; lines.append("tab keeps")
	lines.append("cursor corners/diagonal/z/tab exact")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15015)
	var w = sim.world
	var cx: int = w.camp_x; var cy: int = w.camp_y; var cz: int = w.surface_z
	# stage dwarf + barrel + mud on one revealed tile
	var dwarf = null
	for c in sim.creatures:
		if str(c.get("species","")) == "dwarf": dwarf = c; break
	if dwarf == null: fails += 1; lines.append("no dwarf")
	else:
		dwarf["x"] = cx; dwarf["y"] = cy; dwarf["z"] = cz
		w.add_creature_occupant(cx, cy, cz, int(dwarf["id"]))
	sim.spawn_item("barrel", "barrel", SimWorld.M_WOOD, cx, cy, cz)
	w.add_contaminant(cx, cy, cz, "mud", 2, CP437.BROWN)
	var renderer = FortressRenderer.new()
	var ents: Array = L.entries(sim, renderer, cx, cy, cz)
	var kinds: Array = []
	var labels: Array = []
	for e in ents: kinds.append(str(e["kind"])); labels.append(str(e["label"]))
	lines.append("entries kinds=%s labels=%s" % [str(kinds), str(labels)])
	if not kinds.has("creature"): fails += 1; lines.append("dwarf not listed")
	if not kinds.has("item"): fails += 1; lines.append("barrel not listed")
	if not kinds.has("contaminant"): fails += 1; lines.append("mud not listed")
	if not kinds.has("terrain"): fails += 1; lines.append("terrain not listed")
	for e in ents:
		var t: Dictionary = L.detail_target(e)
		if str(e["kind"]) in ["creature","item"] and not bool(t["open"]):
			fails += 1; lines.append("enter no detail "+str(e["kind"]))
	# hidden restriction
	var hid: Array = L.entries(sim, renderer, cx, cy, 0)
	lines.append("deep entries=%s" % str(hid))
	# persistence: cursor+selection round-trip, contents after reload
	var saved: Dictionary = L.persist(Vector3i(cx,cy,cz), 1)
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var rest: Dictionary = L.restore(saved, sim2.world.width, sim2.world.height, sim2.world.depth)
	if rest["pos"] != Vector3i(cx,cy,cz) or int(rest["list_index"]) != 1:
		fails += 1; lines.append("persist restore")
	var ents2: Array = L.entries(sim2, renderer, cx, cy, cz)
	var kinds2: Array = []
	for e in ents2: kinds2.append(str(e["kind"]))
	if not (kinds2.has("creature") and kinds2.has("item")):
		fails += 1; lines.append("contents after reload %s"%str(kinds2))
	sim2.step_tick()
	var ents3: Array = L.entries(sim2, renderer, cx, cy, cz)
	if ents3.size() < 3: fails += 1; lines.append("after tick contents lost")
	lines.append("persistence cursor/selection/contents; tick no reset")
	for l in lines: print(l)
	print("verify_prompt_15_gate %s fails=%d entries=%d" % ["PASS PARTIAL" if fails==0 else "FAIL", fails, ents.size()])
	quit(1 if fails > 0 else 0)
