extends SceneTree
## Audit20 fix batch B gate PARTIAL: fortress soil contour
## orange-brown (not pale pink/grey 176 fg4 bg7) and minimap
## dense elevation stipple (not sparse dots + white blobs on
## black). Genuine evidence: audit20 compare-02 fortress
## (orange contour band, red/brown+green+blue minimap strip,
## grey unrevealed hill mass), compare-25 rooms inset and
## compare-34 air+1 (full red/brown elevation checker),
## compare-39 air+6 cyan, under-3 solid grey. Exact per-soil
## and per-elevation-band cells remain PARTIAL/unpinned.
func _init() -> void:
	var fails := 0
	var sim = Simulation.new(1337)
	var r = FortressRenderer.new()
	var w = sim.world
	var surf: int = w.surface_z
	# Contour census over the whole surface.
	var pale := 0
	var orange := 0
	var contour := 0
	for y in range(w.height):
		for x in range(w.width):
			var i: int = w.idx(x, y, surf)
			if w.shape[i] != SimWorld.SHAPE_WALL or not w.is_revealed_idx(i):
				continue
			var cell: Array = r._sample_tile_glyph(sim, x, y, surf, false)
			if cell[2] == CP437.BLACK:
				continue
			contour += 1
			if cell[0] == CP437.G_SHADE_LIGHT and cell[1] == CP437.RED and cell[2] == CP437.LGRAY:
				pale += 1
			if cell[0] == CP437.G_SHADE_MED and cell[1] == CP437.LIGHT_RED and cell[2] == CP437.BROWN:
				orange += 1
	print("contour cells ", contour, " orange177/12/6 ", orange, " pale176/4/7 ", pale)
	if contour == 0 or pale != 0 or orange == 0:
		fails += 1
	# Minimap point-sample census, surface and air+1.
	for zoff in [0, 1, -3]:
		var z: int = clampi(surf + zoff, 0, w.depth - 1)
		var sparse := 0
		var dense := 0
		var grey := 0
		var grey_revealed := 0
		var elev := 0
		var total := 0
		for my in range(22):
			for mx in range(22):
				var wx: int = clampi(int(floor((float(mx) + 0.5) * float(w.width) / 22.0)), 0, w.width - 1)
				var wy: int = clampi(int(floor((float(my) + 0.5) * float(w.height) / 22.0)), 0, w.height - 1)
				var info: Array = r._sample_minimap_block(sim, wx, wy, wx + 1, wy + 1, z, 1, 1)
				total += 1
				if info[2] == CP437.BLACK and info[0] in [CP437.G_DOT, CP437.G_COMMA, CP437.G_MID_DOT, CP437.G_SPADE, CP437.G_CLUB]:
					sparse += 1
				if info[0] == CP437.G_PLUS or info[0] == CP437.G_SHADE_MED or info[0] == CP437.G_WAVES or info[2] == CP437.LGRAY:
					dense += 1
				if info[0] == CP437.G_SPACE and info[2] == CP437.LGRAY:
					grey += 1
					if w.is_revealed_idx(w.idx(wx, wy, z)):
						grey_revealed += 1
				if info[0] == CP437.G_PLUS and info[1] in [CP437.RED, CP437.BROWN] and info[2] == CP437.BLACK:
					elev += 1
		print("minimap z", zoff, " dense ", dense, "/", total, " sparse ", sparse, " grey ", grey, " grey_revealed ", grey_revealed, " elev_red_brown ", elev)
		if sparse != 0 or grey_revealed != 0:
			fails += 1
		if zoff == 0 and dense < total * 9 / 10:
			fails += 1
		if zoff == 1 and elev < total / 4:
			fails += 1
		if zoff == -3 and grey < total / 2:
			fails += 1
	print("verify_visual_audit20b_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
