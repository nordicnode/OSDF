extends SceneTree
## Air transition regression (user report 2026-12-19): blue must arrive
## gradually per z-level as canopy shrinks, never normal -> fully blue.
## Genuine 0.47.05 census (evil forest, map cells): stipple +2 56%,
## +3 51%, +4 56%, +5 83%, +6 100%. Seeded OSDF embark has hills, so
## absolute percentages differ; the invariant is monotonic gradual rise
## with canopy present at +2..+5 and none at +6.
func _init() -> void:
	CP437.init_palette(); InitConfig.init_config()
	var fails := 0
	var sim = Simulation.new(1337)
	var r = FortressRenderer.new()
	var w = sim.world
	var stip: Array[float] = []
	for lvl in range(0, 7):
		var s := 0
		var total := 0
		for y in w.height:
			for x in w.width:
				var c: Array = r._sample_tile_glyph(sim, x, y, w.surface_z + lvl, false)
				total += 1
				if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN:
					s += 1
		stip.append(100.0 * s / total)
		print("air lvl +", lvl, " stipple_pct=", snappedf(stip[lvl], 0.1))
	if stip[1] != 0.0:
		fails += 1; print("FAIL +1 must have no stipple")
	for lvl in range(2, 6):
		if not (stip[lvl] > stip[lvl - 1] and stip[lvl] < 95.0):
			fails += 1; print("FAIL gradual rise at +", lvl)
	if stip[6] != 100.0:
		fails += 1; print("FAIL +6 fully stipple")
	print("AIR_TRANSITION_GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
