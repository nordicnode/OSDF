extends SceneTree
## Audit19c OSDF census vs staged genuine (audit19-staged-census2):
## broadleaf forest relief 3 levels 4.9/58.5/36.6, tree 3.04%
## sapling 4.63% shrub 8.54% cols, per-column stipple +1 0%
## +2 18.02% +3 20.92% +4 25.18% +5 32.82% +6 44.36%.
## Savanna relief 4 levels, tree 0.43% sapling 0.08% shrub 2.92%,
## stipple +2 83.21%. Badlands relief 4 levels, zero flora,
## stipple +2.. 100%. Census3: grassland tree 0.54 sap 0.17
## shrub 1.15 stipple+2 78.21; shrubland 1.13/0.56/4.02, +2
## 62.14; sand desert 0.06/0/0.59, +2 98.83; tundra 0/0/0.59,
## flat 1 level, +2.. 100. Per-column = ground-relative.
## Audit19d: glyph composition per level vs genuine forest
## +1 59/29.4 172/26.8 O/6.8 box/5.2; +2 59/30.6 172/28.7
## O/6.4 249/4.0 box/7.1; +6 59/26.1 172/13.0 249/14.9.
## Relief hist relative modal, slope1, ramp% (genuine forest
## -1/0/+1 4.9/58.5/36.6 slope 12.34 ramp 4.46).
func _init() -> void:
	CP437.init_palette(); InitConfig.init_config()
	var only: Array = OS.get_cmdline_user_args()
	for biome in ["temperate_grassland", "dense_forest", "desert", "tundra"]:
		if not only.is_empty() and not only.has(biome): continue
		var sim = Simulation.new(1337, {"primary_biome": biome, "embark_blocks_x": 4, "embark_blocks_y": 4})
		var w = sim.world
		var r = FortressRenderer.new()
		var cols: float = float(w.width * w.height)
		var trees := 0; var saps := 0; var shrubs := 0
		var species := {}
		var ground_hist := {}
		var grounds := {}
		for y in w.height:
			for x in w.width:
				var gz: int = w.surface_z
				for z in range(w.depth - 1, w.surface_z - 2, -1):
					var i: int = w.idx(x, y, z)
					if w.shape[i] == SimWorld.SHAPE_FLOOR or w.shape[i] == SimWorld.SHAPE_RAMP:
						gz = z; break
				grounds[y * w.width + x] = gz
				ground_hist[gz - w.surface_z] = int(ground_hist.get(gz - w.surface_z, 0)) + 1
				var fl: int = w.flora[w.idx(x, y, gz)]
				if GlyphTable.is_flora_tree(fl):
					trees += 1; species[fl] = int(species.get(fl, 0)) + 1
				elif fl == SimWorld.FLORA_SAPLING: saps += 1
				elif fl != SimWorld.FLORA_NONE: shrubs += 1
		var slope1 := 0; var slope2 := 0; var pairs := 0
		for y in w.height:
			for x in w.width:
				for d in [[1, 0], [0, 1]]:
					var nx: int = x + d[0]; var ny: int = y + d[1]
					if nx >= w.width or ny >= w.height: continue
					pairs += 1
					var dz: int = absi(int(grounds[ny * w.width + nx]) - int(grounds[y * w.width + x]))
					if dz == 1: slope1 += 1
					elif dz >= 2: slope2 += 1
		var ramps := 0
		for k3 in grounds:
			var gx3: int = int(k3) % w.width; var gy3: int = int(k3) / w.width
			if w.shape[w.idx(gx3, gy3, int(grounds[k3]))] == SimWorld.SHAPE_RAMP: ramps += 1
		print(biome, " ramp%=", snappedf(100.0 * ramps / cols, 0.01))
		print(biome, " map=", w.width, "x", w.height, " tree%=", snappedf(100.0 * trees / cols, 0.01),
			" sap%=", snappedf(100.0 * saps / cols, 0.01), " shrub%=", snappedf(100.0 * shrubs / cols, 0.01),
			" ground_hist=", ground_hist, " slope1%=", snappedf(100.0 * slope1 / pairs, 0.01),
			" slope2+=", slope2, " species=", species)
		var by_ground := {}
		for k in grounds:
			var gk: int = int(grounds[k])
			if not by_ground.has(gk): by_ground[gk] = []
			by_ground[gk].append(k)
		for lvl in range(1, 7):
			var s := 0
			var comp := {}
			for gz2 in by_ground:
				for k2 in by_ground[gz2]:
					var x: int = int(k2) % w.width; var y: int = int(k2) / w.width
					var c: Array = r._sample_tile_glyph(sim, x, y, int(gz2) + lvl, false)
					if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN and int(c[2]) == CP437.BLACK: s += 1
					var ck: String = str(int(c[0])) + "/" + str(int(c[1]))
					comp[ck] = int(comp.get(ck, 0)) + 1
			var top: Array = comp.keys()
			top.sort_custom(func(a2: String, b2: String) -> bool: return int(comp[a2]) > int(comp[b2]))
			var top_s: String = ""
			for ti in range(mini(8, top.size())):
				top_s += " " + top[ti] + "=" + str(snappedf(100.0 * int(comp[top[ti]]) / cols, 0.1))
			print(biome, " per-column stipple +", lvl, " ", snappedf(100.0 * s / cols, 0.01), "% comp:", top_s)
	quit(0)
