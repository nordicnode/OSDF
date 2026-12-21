extends SceneTree
## Audit19b OSDF census vs staged genuine (audit19-staged-census):
## genuine heavily-forested relief z hist 1.5/20.1/78.4 over 3 levels,
## tree 2.66% sapling 3.99% shrub 7.50% cols, stipple per-column
## ground+1 0%, +2 20.34%, +3 22.97%, +4 28.19%.
func _init() -> void:
	CP437.init_palette(); InitConfig.init_config()
	for biome in ["temperate_grassland", "dense_forest"]:
		var sim = Simulation.new(1337, {"primary_biome": biome, "embark_blocks_x": 4, "embark_blocks_y": 4})
		var w = sim.world
		var r = FortressRenderer.new()
		var cols: float = float(w.width * w.height)
		var trees := 0; var saps := 0; var shrubs := 0
		var species := {}
		var ground_hist := {}
		for y in w.height:
			for x in w.width:
				var gz: int = w.surface_z
				for z in range(w.depth - 1, w.surface_z - 1, -1):
					var i: int = w.idx(x, y, z)
					if w.shape[i] == SimWorld.SHAPE_FLOOR or w.shape[i] == SimWorld.SHAPE_RAMP:
						gz = z; break
				ground_hist[gz - w.surface_z] = int(ground_hist.get(gz - w.surface_z, 0)) + 1
				var i0: int = w.idx(x, y, w.surface_z)
				var fl: int = w.flora[i0]
				if GlyphTable.is_flora_tree(fl):
					trees += 1; species[fl] = int(species.get(fl, 0)) + 1
				elif fl == SimWorld.FLORA_SAPLING: saps += 1
				elif fl != SimWorld.FLORA_NONE: shrubs += 1
		print(biome, " map=", w.width, "x", w.height, " tree%=", snappedf(100.0*trees/cols,2),
			" sap%=", snappedf(100.0*saps/cols,2), " shrub%=", snappedf(100.0*shrubs/cols,2),
			" ground_hist=", ground_hist, " species=", species)
		for lvl in range(0, 7):
			var s := 0
			for y in w.height:
				for x in w.width:
					var c: Array = r._sample_tile_glyph(sim, x, y, w.surface_z + lvl, false)
					if int(c[0]) == CP437.G_SHADE_DARK and int(c[1]) == CP437.CYAN and int(c[2]) == CP437.BLACK: s += 1
			print(biome, " stipple +", lvl, " ", snappedf(100.0*s/cols,2), "%")
	quit(0)
