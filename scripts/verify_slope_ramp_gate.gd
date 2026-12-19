extends SceneTree
## Slope/ramp display audit gate (2026-12-18, Mikey report): every sloped
## hillside tile displays its slope. Real DF 0.47.05: continuous ▲ band
## along the whole contour (▼ from above; cf. river-bank ▼ every tile,
## df-screenshots/zlevels/20, minimap-capture real-200x75-z0 green ▼ bands).
## Bug was worldgen placing ramps only every 6th row (y % 6 == 0).
func _init() -> void:
	var fails := 0
	for seed_v in [1337, 42, 2026]:
		var sim = Simulation.new(seed_v)
		var w = sim.world
		var surf: int = w.surface_z
		var ramps := 0
		var missing := 0
		var slope_tiles := 0
		for y in range(w.height):
			for x in range(w.width):
				var i: int = w.idx(x, y, surf)
				if w.shape[i] == SimWorld.SHAPE_RAMP:
					ramps += 1
				# A dry surface floor 8-adjacent to a hillside wall (floor on
				# top) is sloped ground and must be a ramp, no exceptions.
				if w.shape[i] != SimWorld.SHAPE_FLOOR or w.fluid_type[i] != SimWorld.F_NONE:
					continue
				var sloped := false
				for oy in range(-1, 2):
					for ox in range(-1, 2):
						var nx: int = x + ox
						var ny: int = y + oy
						if nx >= 0 and nx < w.width and ny >= 0 and ny < w.height:
							if w.shape[w.idx(nx, ny, surf)] == SimWorld.SHAPE_WALL and w.shape[w.idx(nx, ny, surf + 1)] == SimWorld.SHAPE_FLOOR:
								sloped = true
				if sloped:
					slope_tiles += 1
					missing += 1
		print("seed ", seed_v, " ramps=", ramps, " missing_slope=", missing, " height=", w.height)
		if missing != 0:
			fails += 1; print("missing slope indicators seed ", seed_v, " ", missing)
		# Continuous band: at least one ramp per hillside row.
		if ramps < w.height:
			fails += 1; print("ramp band not continuous seed ", seed_v, " ramps ", ramps)
	# Rendered glyph census: every flora-free ramp tile renders ▲ at surface
	# and ▼ from the level above.
	var sim2 = Simulation.new(1337)
	var r = FortressRenderer.new()
	var w2 = sim2.world
	var surf2: int = w2.surface_z
	var checked := 0
	var bad := 0
	for y in range(w2.height):
		for x in range(w2.width):
			var i2: int = w2.idx(x, y, surf2)
			if w2.shape[i2] != SimWorld.SHAPE_RAMP or w2.flora[i2] != SimWorld.FLORA_NONE:
				continue
			checked += 1
			var vis: Dictionary = r.resolve_map_tile_visual(sim2, x, y, surf2, {})
			if int(vis["glyph"]) != CP437.G_TRI_UP:
				bad += 1
			var vis_above: Dictionary = r.resolve_map_tile_visual(sim2, x, y, surf2 + 1, {})
			if int(vis_above["glyph"]) != CP437.G_TRI_DOWN:
				bad += 1
	print("rendered ramp tiles checked=", checked, " bad_glyph=", bad)
	if checked == 0 or bad != 0:
		fails += 1
	print("verify_slope_ramp_gate ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
