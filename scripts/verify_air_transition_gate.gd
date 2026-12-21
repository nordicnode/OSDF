extends SceneTree
## Air transition regression (user reports 2026-12-19, two passes): blue
## must arrive gradually per z-level as canopy shrinks, never normal ->
## fully blue. Genuine 0.47.05 evil-forest census (map cells): stipple
## +2 56%, +3 51%, +4 56%, +5 83%, +6 100%; canopy radius ~3 at +2/+3,
## radius 2 at +4, black tops +5, canopy gaps black not stipple, +1
## branch networks radius ~3. Seeded OSDF embark (seed 1337, hills,
## bands below vs audit19 staged genuine census 2026-12-20.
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
	var stip: Array[float] = []
	var branch_pct := 0.0
	for lvl in range(0, 7):
		var s := 0
		var branch := 0
		var total := 0
		for y in w.height:
			for x in w.width:
				var c: Array = r._sample_tile_glyph(sim, x, y, w.surface_z + lvl, false)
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
	# Staged genuine heavily-forested per-column stipple +2 20.34
	# +3 22.97 +4 28.19 (audit19-staged-census); fixed-z OSDF
	# bands centred above those (relief/tree% differ), PARTIAL.
	var bands := {2: [12.0, 32.0], 3: [25.0, 48.0], 4: [32.0, 55.0], 5: [58.0, 85.0]}
	for lvl in bands:
		var lo: float = bands[lvl][0]
		var hi: float = bands[lvl][1]
		if stip[lvl] < lo or stip[lvl] > hi:
			fails += 1; print("FAIL stipple band at +", lvl, " ", stip[lvl], " not in ", lo, "..", hi)
		if not (stip[lvl] > stip[lvl - 1]):
			fails += 1; print("FAIL gradual rise at +", lvl)
	if stip[6] < 90.0:
		fails += 1; print("FAIL +6 near-full stipple ", stip[6])
	print("AIR_TRANSITION_GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
