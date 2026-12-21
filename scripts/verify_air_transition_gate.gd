extends SceneTree
## Air transition vs audit19b staged genuine broadleaf forest,
## PER-COLUMN (ground-relative) stipple: +1 0%, +2 18.02%,
## +3 20.92%, +4 25.18%, +5 32.82%, +6 44.36%. Fixed-z sampling
## is not comparable (relief mixes ground offsets) -- audit19c.
## Bands below centre on genuine; PARTIAL, one staged site.
func _init() -> void:
	CP437.init_palette(); InitConfig.init_config()
	var fails := 0
	# Exact stipple identity: glyph 178, fg CYAN slot = RGB 0,128,128.
	if CP437.G_SHADE_DARK != 178:
		fails += 1; print("FAIL stipple glyph must be 178")
	if CP437.rgb8(CP437.CYAN) != Vector3i(0, 128, 128):
		fails += 1; print("FAIL cyan RGB ", CP437.rgb8(CP437.CYAN))
	var sim = Simulation.new(1337, {"primary_biome": "dense_forest", "embark_blocks_x": 4, "embark_blocks_y": 4})
	var r = FortressRenderer.new()
	var w = sim.world
	var grounds := {}
	for y0 in w.height:
		for x0 in w.width:
			var gz: int = w.surface_z
			for z0 in range(w.depth - 1, w.surface_z - 1, -1):
				var i0: int = w.idx(x0, y0, z0)
				if w.shape[i0] == SimWorld.SHAPE_FLOOR or w.shape[i0] == SimWorld.SHAPE_RAMP:
					gz = z0; break
			grounds[y0 * w.width + x0] = gz
	var by_ground := {}
	for k in grounds:
		var gk: int = int(grounds[k])
		if not by_ground.has(gk): by_ground[gk] = []
		by_ground[gk].append(k)
	var stip: Array[float] = []
	var branch_pct := 0.0
	for lvl in range(0, 7):
		var s := 0
		var branch := 0
		var total := 0
		for gz in by_ground:
			for k2 in by_ground[gz]:
				var x: int = int(k2) % w.width; var y: int = int(k2) / w.width
				var c: Array = r._sample_tile_glyph(sim, x, y, int(gz) + lvl, false)
				total += 1
				if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN and int(c[2]) == CP437.BLACK:
					s += 1
				if lvl == 1 and int(c[1]) == CP437.BROWN and int(c[0]) in [CP437.G_O_UPPER, CP437.G_BOX_H, CP437.G_BOX_V, CP437.G_SEMICOLON]:
					branch += 1
		stip.append(100.0 * s / total)
		if lvl == 1:
			branch_pct = 100.0 * branch / total
		print("air lvl +", lvl, " stipple_pct=", snappedf(stip[lvl], 0.1))
	print("air lvl +1 branch_pct=", snappedf(branch_pct, 0.1))
	if stip[1] != 0.0:
		fails += 1; print("FAIL +1 must have no stipple")
	if branch_pct < 2.0:
		fails += 1; print("FAIL +1 branch networks too sparse")
	# Bands centred on staged genuine per-column values above.
	var bands := {2: [11.0, 27.0], 3: [13.0, 30.0], 4: [17.0, 35.0], 5: [24.0, 43.0], 6: [34.0, 56.0]}
	for lvl in bands:
		var lo: float = bands[lvl][0]
		var hi: float = bands[lvl][1]
		if stip[lvl] < lo or stip[lvl] > hi:
			fails += 1; print("FAIL stipple band at +", lvl, " ", stip[lvl], " not in ", lo, "..", hi)
		if not (stip[lvl] > stip[lvl - 1]):
			fails += 1; print("FAIL gradual rise at +", lvl)
	if stip[6] >= 90.0:
		fails += 1; print("FAIL +6 stipple must stay canopy-broken, genuine 44.36 ", stip[6])
	print("AIR_TRANSITION_GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
