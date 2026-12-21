extends SceneTree
## Air transition vs audit19b staged genuine broadleaf forest,
## PER-COLUMN (ground-relative) stipple: +1 0%, +2 18.02%,
## +3 20.92%, +4 25.18%, +5 32.82%, +6 44.36%. Composition
## +1 twig59 29.35 branch172 26.78 trunkO 6.80 brownbox 5.22;
## +2 59 30.59/172 28.70/O 6.44/dot249 3.95/box ~7.1; +6
## 59 26.09/172 13.03/249 14.86. Audit19d lobe crowns +
## branch-box network + sapling twigs. PARTIAL; census4/5 forest +2 27.41/19.94, bands cover 3-site spread 18.02-27.41.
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
			for z0 in range(w.depth - 1, w.surface_z - 10, -1):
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
	var comp_pct := {} # "lvl:glyph" -> pct, fg-specific where noted
	for lvl in range(0, 7):
		var s := 0
		var total := 0
		var comp := {}
		for gz in by_ground:
			for k2 in by_ground[gz]:
				var x: int = int(k2) % w.width; var y: int = int(k2) / w.width
				var c: Array = r._sample_tile_glyph(sim, x, y, int(gz) + lvl, false)
				total += 1
				if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN and int(c[2]) == CP437.BLACK:
					s += 1
				var g: int = int(c[0]); var fg: int = int(c[1])
				var key: String = ""
				if g == 59 and fg == CP437.GREEN: key = "twig"
				elif g == 172 and fg == CP437.GREEN: key = "branch"
				elif g == CP437.G_O_UPPER and fg == CP437.BROWN: key = "trunk"
				elif g == 249 and fg == CP437.GREEN: key = "dot249"
				elif fg == CP437.BROWN and g in [127, 179, 191, 192, 196, 197, 206, 217, 218]: key = "box"
				if key != "":
					comp[key] = int(comp.get(key, 0)) + 1
		stip.append(100.0 * s / total)
		for key2 in comp:
			comp_pct[str(lvl) + ":" + key2] = 100.0 * int(comp[key2]) / total
		print("air lvl +", lvl, " stipple_pct=", snappedf(stip[lvl], 0.1), " comp=", comp)
	if stip[1] != 0.0:
		fails += 1; print("FAIL +1 must have no stipple")
	# Composition bands vs genuine (header), audit19d.
	var comp_bands := {
		"1:twig": [22.0, 36.0], "1:branch": [19.0, 34.0], "1:trunk": [3.5, 10.0], "1:box": [2.0, 9.0],
		"2:twig": [22.0, 37.0], "2:branch": [20.0, 36.0], "2:trunk": [3.5, 10.0], "2:dot249": [1.5, 8.0], "2:box": [2.5, 11.0],
		"6:twig": [17.0, 34.0], "6:branch": [7.0, 20.0], "6:dot249": [8.0, 22.0],
	}
	for ck in comp_bands:
		var v: float = float(comp_pct.get(ck, 0.0))
		if v < comp_bands[ck][0] or v > comp_bands[ck][1]:
			fails += 1; print("FAIL comp ", ck, " ", v, " not in ", comp_bands[ck])
	# Bands centred on staged genuine per-column values above.
	# Bands cover 3-site genuine spread (+2 18.02-27.41).
	var bands := {2: [15.0, 25.0], 3: [18.0, 27.0], 4: [21.0, 30.0], 5: [28.0, 39.0], 6: [38.0, 51.0]} # audit19h pooled genuine 19.18/22.11/26.13/33.80/44.78; OSDF 19.8/23.4/26.7/33.5/44.2
	for lvl in bands:
		var lo: float = bands[lvl][0]
		var hi: float = bands[lvl][1]
		if stip[lvl] < lo or stip[lvl] > hi:
			fails += 1; print("FAIL stipple band at +", lvl, " ", stip[lvl], " not in ", lo, "..", hi)
		if stip[lvl] < stip[lvl - 1] - 1.5:
			fails += 1; print("FAIL gradual rise at +", lvl)
	if stip[6] >= 90.0:
		fails += 1; print("FAIL +6 stipple must stay canopy-broken, genuine 44.36 ", stip[6])
	print("AIR_TRANSITION_GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
