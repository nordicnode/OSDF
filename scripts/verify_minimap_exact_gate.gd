extends SceneTree
## Minimap exact audit gate (2026-12-18): real DF 0.47.05 captures
## minimap-capture 200x75 + 80x25, z+15/+5/+2/+1/0/-1/-3/-10.
## Content 22 wide in 23 pane, embark-aspect height centred, solid
## light-grey unrevealed underground, point sampling, air stipple
## with terrain tint, single yellow X on black.
func _init() -> void:
	var fails := 0
	var sim = Simulation.new(1337)
	var r = FortressRenderer.new()
	# Geometry both grid sizes: pane from layout, content pane-1 wide.
	for dims in [[200, 75], [80, 25]]:
		var lay: Dictionary = FortressLayoutTable.compute_layout_from_grid(dims[0], dims[1], 0)
		var pane: Rect2i = lay["minimap_rect"]
		var draw: Rect2i = r.compute_minimap_draw_rect(sim, pane)
		var expect_h: int = clampi(int(round(22.0 * float(sim.world.height) / float(sim.world.width))), 1, pane.size.y)
		if pane.size.x != 23 or draw.size.x != 22 or draw.size.y != expect_h \
				or draw.position.x != pane.position.x \
				or draw.position.y != pane.position.y + (pane.size.y - expect_h) / 2:
			fails += 1; print("geometry ", dims, " pane ", pane, " draw ", draw)
	# Render censuses at air/surface/underground.
	var grid = TerminalGrid.new()
	grid.size = Vector2(200 * TerminalGrid.BASE_CELL_W, 75 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var surf: int = sim.world.surface_z
	for zoff in [15, 5, 0, -3]:
		sim.camera.z = clampi(surf + zoff, 0, sim.world.depth - 1)
		r.render(grid, sim, {"mode": "main", "paused": true})
		var rect: Rect2i = r.minimap_rect
		var lgray := 0; var cyan_stip := 0; var xs := 0; var total := 0
		for y in range(rect.position.y, rect.position.y + rect.size.y):
			for x in range(rect.position.x, rect.position.x + rect.size.x):
				var i: int = y * grid.cols + x
				total += 1
				if grid._bgs[i] == CP437.LGRAY: lgray += 1
				if grid._glyphs[i] == CP437.G_SHADE_DARK and grid._fgs[i] == CP437.CYAN: cyan_stip += 1
				if grid._glyphs[i] == CP437.G_X_UPPER and grid._fgs[i] == CP437.YELLOW: xs += 1
		print("z", zoff, " rect ", rect, " lgray ", lgray, "/", total, " cyan ", cyan_stip, " X ", xs)
		if xs != 1:
			fails += 1; print("X count z", zoff, " ", xs)
		if zoff == -3 and lgray < total / 2:
			fails += 1; print("underground not grey mass ", lgray, "/", total)
		if zoff >= 5 and cyan_stip < total / 3:
			fails += 1; print("air not cyan stipple ", cyan_stip, "/", total)
	print("verify_minimap_exact_gate ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
