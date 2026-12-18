extends SceneTree
## Stuck leaver: failed exit search must try other edges, cache the
## failure with backoff (invalidated by path_revision), and never
## teleport a genuinely sealed creature off-map (real DF keeps it).
func _ring(sim, cx: int, cy: int, cz: int, r: int) -> void:
	for dx in range(-r, r + 1):
		for dy in range(-r, r + 1):
			if maxi(absi(dx), absi(dy)) == r:
				sim.world.set_shape(cx + dx, cy + dy, cz, SimWorld.SHAPE_WALL)
func _mk_leaver(sim, pos: Vector3i, target: Vector3i) -> Dictionary:
	return sim.spawn_creature("wolf", "Stuck Wolf", "Wild Animal", "wildlife", "leaving", pos,
		{"state": "Leaving", "move_cd": 0, "exit_target": [target.x, target.y, target.z]})
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	CP437.init_palette(); InitConfig.init_config()
	# 1) Sealed creature: bounded searches over 240 ticks, stays on map.
	var sim = Simulation.new(1337)
	var cz: int = sim.world.surface_z
	var pos := Vector3i(sim.world.camp_x + 12, sim.world.camp_y, cz)
	_ring(sim, pos.x, pos.y, cz, 2)
	var c := _mk_leaver(sim, pos, Vector3i(0, pos.y, cz))
	var t0 := Time.get_ticks_msec()
	for i in 240:
		sim.tick += 1
		if sim.get_creature_by_id(int(c["id"])).is_empty(): break
		sim._step_edge_visitor_ai(c)
	var sealed_ms := Time.get_ticks_msec() - t0
	lines.append("sealed searches=%d ms=%d pos=%d,%d retry=%d fails=%d" % [sim.repath_count, sealed_ms, int(c["x"]), int(c["y"]), int(c.get("exit_retry_tick", -1)), int(c.get("exit_fail_count", -1))])
	if sim.get_creature_by_id(int(c["id"])).is_empty():
		fails += 1; lines.append("sealed creature teleported/departed")
	if sim.repath_count > 30:
		fails += 1; lines.append("sealed re-search thrash searches=%d" % sim.repath_count)
	# 2) Opening the ring invalidates cache: departs without waiting out backoff+travel.
	sim.world.set_shape(pos.x - 2, pos.y, cz, SimWorld.SHAPE_FLOOR)
	var departed := false
	for i in 800:
		sim.tick += 1
		if sim.get_creature_by_id(int(c["id"])).is_empty():
			departed = true; break
		sim._step_edge_visitor_ai(c)
	lines.append("opened departed=%s tick=%d searches=%d" % [departed, sim.tick, sim.repath_count])
	if not departed:
		fails += 1; lines.append("opened ring did not depart")
	# 3) Chosen exit sealed, other edges open: picks a new exit and departs.
	var sim2 = Simulation.new(1337)
	var cz2: int = sim2.world.surface_z
	var pos2 := Vector3i(sim2.world.camp_x + 12, sim2.world.camp_y, cz2)
	_ring(sim2, 2, pos2.y, cz2, 2)
	var c2 := _mk_leaver(sim2, pos2, Vector3i(0, pos2.y, cz2))
	var t1 := Time.get_ticks_msec()
	var departed2 := false
	for i in 1200:
		sim2.tick += 1
		if sim2.get_creature_by_id(int(c2["id"])).is_empty():
			departed2 = true; break
		sim2._step_edge_visitor_ai(c2)
	lines.append("alternate departed=%s tick=%d searches=%d ms=%d target=%s" % [departed2, sim2.tick, sim2.repath_count, Time.get_ticks_msec() - t1, str(c2.get("exit_target", []))])
	if not departed2:
		fails += 1; lines.append("alternate exit not taken")
	# 4) Normal leaver still departs promptly.
	var sim3 = Simulation.new(1337)
	var cz3: int = sim3.world.surface_z
	var pos3 := Vector3i(6, sim3.world.camp_y, cz3)
	var c3 := _mk_leaver(sim3, pos3, Vector3i(0, pos3.y, cz3))
	var departed3 := false
	for i in 200:
		sim3.tick += 1
		if sim3.get_creature_by_id(int(c3["id"])).is_empty():
			departed3 = true; break
		sim3._step_edge_visitor_ai(c3)
	lines.append("normal departed=%s tick=%d searches=%d" % [departed3, sim3.tick, sim3.repath_count])
	if not departed3:
		fails += 1; lines.append("normal leaver stuck")
	for l in lines: print(l)
	print("STUCK_LEAVER_GATE %s fails=%d" % ["PASS" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
