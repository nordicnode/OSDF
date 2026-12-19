extends SceneTree
## Multithreading: batch pathfinding must be identical to serial
## find_path (input-order assembly, per-worker scratch), and faster
## on multicore. Also twin-sim determinism unchanged.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(1337)
	var cz: int = sim.world.surface_z
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	lines.append("processors=%d world=%dx%dx%d" % [OS.get_processor_count(), sim.world.width, sim.world.height, sim.world.depth])
	# Deterministic query set: rings around camp, mixed budgets/adjacent.
	var queries: Array = []
	for i in range(96):
		var ang: float = float(i) * 2.399963
		var r1: int = 6 + (i % 5) * 7
		var r2: int = 10 + (i % 7) * 6
		queries.append({
			"sx": clampi(cx + int(cos(ang) * r1), 1, sim.world.width - 2),
			"sy": clampi(cy + int(sin(ang) * r1), 1, sim.world.height - 2),
			"sz": cz,
			"tx": clampi(cx - int(cos(ang) * r2), 1, sim.world.width - 2),
			"ty": clampi(cy - int(sin(ang) * r2), 1, sim.world.height - 2),
			"tz": cz,
			"adjacent_ok": i % 3 == 0,
			"max_nodes": 4096 if i % 2 == 0 else 260,
		})
	# Serial reference.
	var t0 := Time.get_ticks_msec()
	var serial: Array = []
	for q in queries:
		serial.append(sim.find_path(q["sx"], q["sy"], q["sz"], q["tx"], q["ty"], q["tz"], q["adjacent_ok"], q["max_nodes"]))
	var serial_ms := Time.get_ticks_msec() - t0
	# Parallel batch, forced (min_parallel=1), repeated for timing.
	var rounds := 10
	t0 = Time.get_ticks_msec()
	var batch: Array = []
	for r in range(rounds):
		batch = sim.find_paths_batch(queries, 1)
	var batch_ms := Time.get_ticks_msec() - t0
	t0 = Time.get_ticks_msec()
	for r in range(rounds):
		for q in queries:
			sim.find_path(q["sx"], q["sy"], q["sz"], q["tx"], q["ty"], q["tz"], q["adjacent_ok"], q["max_nodes"])
	var serial_rounds_ms := Time.get_ticks_msec() - t0
	var nonempty := 0
	var total_steps := 0
	for i in range(queries.size()):
		if str(serial[i]) != str(batch[i]):
			fails += 1
			lines.append("MISMATCH query %d serial=%d steps batch=%d steps" % [i, serial[i].size(), batch[i].size()])
		if not serial[i].is_empty():
			nonempty += 1
			total_steps += serial[i].size()
	lines.append("queries=%d nonempty=%d total_steps=%d serial_once=%dms serial_x%d=%dms parallel_x%d=%dms" % [queries.size(), nonempty, total_steps, serial_ms, rounds, serial_rounds_ms, rounds, batch_ms])
	# Native GDExtension backend: identical at 1 thread and multicore.
	lines.append("native_available=%s" % str(Simulation.native_astar_available()))
	if Simulation.native_astar_available():
		for tc in [1, OS.get_processor_count()]:
			t0 = Time.get_ticks_msec()
			var native_batch: Array = []
			for r in range(rounds):
				native_batch = sim.find_paths_batch(queries, 1, tc)
			var native_ms := Time.get_ticks_msec() - t0
			var native_mismatch := 0
			for i in range(queries.size()):
				if str(serial[i]) != str(native_batch[i]):
					native_mismatch += 1
			lines.append("native_threads=%d native_x%d=%dms mismatches=%d" % [tc, rounds, native_ms, native_mismatch])
			if native_mismatch > 0:
				fails += 1; lines.append("native batch mismatch threads=%d" % tc)
		# Larger batch: multicore scaling where dispatch amortises.
		var big: Array = []
		for r in range(8):
			big.append_array(queries)
		for tc in [1, OS.get_processor_count()]:
			t0 = Time.get_ticks_msec()
			var big_batch: Array = []
			for r in range(5):
				big_batch = sim.find_paths_batch(big, 1, tc)
			var big_ms := Time.get_ticks_msec() - t0
			var big_mismatch := 0
			for i in range(big.size()):
				if str(serial[i % queries.size()]) != str(big_batch[i]):
					big_mismatch += 1
			lines.append("native_big queries=%d threads=%d x5=%dms mismatches=%d" % [big.size(), tc, big_ms, big_mismatch])
			if big_mismatch > 0:
				fails += 1; lines.append("native big batch mismatch threads=%d" % tc)
	else:
		fails += 1; lines.append("native extension not loaded (build native/, see native/README.md)")
	if nonempty < 20:
		fails += 1; lines.append("too few successful paths to prove equivalence")
	# Small batch stays serial and still correct.
	var small: Array = sim.find_paths_batch(queries.slice(0, 4))
	for i in range(4):
		if str(small[i]) != str(serial[i]):
			fails += 1; lines.append("small batch mismatch %d" % i)
	# Twin determinism: parallel batch must not perturb sim state/RNG.
	var a = Simulation.new(4242)
	var b = Simulation.new(4242)
	b.find_paths_batch(queries, 1)
	for i in range(300):
		a.step_tick(); b.step_tick()
	var ha := hash(str(a.creatures) + str(a.tick) + str(a.announcements.size()))
	var hb := hash(str(b.creatures) + str(b.tick) + str(b.announcements.size()))
	lines.append("twin hash a=%d b=%d tick=%d" % [ha, hb, a.tick])
	if ha != hb:
		fails += 1; lines.append("twin divergence after parallel batch")
	lines.append("verify_parallel_pathfinding_gate %s fails=%d" % ["PASS" if fails == 0 else "FAIL", fails])
	for l in lines:
		print(l)
	quit(1 if fails > 0 else 0)
