extends SceneTree
## Z-switch perf bench (Mikey mandate 2026-12-19): fortress render cost
## per z-level switch, paused and running, seeded camp. Budget at the
## web grid (90x37): running avg <= 8ms, max <= 60ms on the VM bench
## host; cold first visit to an air level <= 80ms. Prints PASS/FAIL.
## Run: godot --headless --path . --script tools/perf_zswitch.gd
func _init() -> void:
	var sim = Simulation.new(1337)
	var r = FortressRenderer.new()
	var surf: int = sim.world.surface_z
	var fails := 0
	for dims in [[90, 37], [200, 75]]:
		var grid = TerminalGrid.new()
		grid.size = Vector2(dims[0] * TerminalGrid.BASE_CELL_W, dims[1] * TerminalGrid.BASE_CELL_H)
		grid._rebuild_grid_size()
		sim.camera.z = surf
		r.render(grid, sim, {"mode": "main", "paused": true})
		for mode_name in ["paused", "running"]:
			var times: Array = []
			for round_i in range(3):
				for zoff in [1, 2, 3, 4, 5, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -4, -3, -2, -1, 0]:
					if mode_name == "running":
						sim.tick += 1
					sim.camera.z = clampi(surf + zoff, 0, sim.world.depth - 1)
					var t0 := Time.get_ticks_usec()
					r.render(grid, sim, {"mode": "main", "paused": mode_name == "paused"})
					times.append((Time.get_ticks_usec() - t0) / 1000.0)
			times.sort()
			var total := 0.0
			for t in times:
				total += t
			var avg: float = total / times.size()
			print("ZSWITCH ", dims, " ", mode_name, " avg_ms=", snappedf(avg, 0.01),
				" median_ms=", snappedf(times[times.size() / 2], 0.01),
				" p90_ms=", snappedf(times[int(times.size() * 0.9)], 0.01),
				" max_ms=", snappedf(times[-1], 0.01))
			if dims[0] == 90 and mode_name == "running" and (avg > 8.0 or times[-1] > 60.0):
				fails += 1
				print("ZSWITCH BUDGET FAIL running avg/max over budget")
	# Cold first visit per air level, fresh renderer each time.
	for zoff in [1, 2, 3, 5, 0, -3]:
		var r2 = FortressRenderer.new()
		var grid2 = TerminalGrid.new()
		grid2.size = Vector2(90 * TerminalGrid.BASE_CELL_W, 37 * TerminalGrid.BASE_CELL_H)
		grid2._rebuild_grid_size()
		sim.camera.z = clampi(surf + zoff, 0, sim.world.depth - 1)
		var t0 := Time.get_ticks_usec()
		r2.render(grid2, sim, {"mode": "main", "paused": true})
		var ms: float = (Time.get_ticks_usec() - t0) / 1000.0
		print("ZSWITCH cold [90, 37] z", zoff, " ms=", snappedf(ms, 0.01))
		if ms > 80.0:
			fails += 1
			print("ZSWITCH BUDGET FAIL cold z", zoff)
	print("perf_zswitch ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
