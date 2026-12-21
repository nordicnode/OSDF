extends SceneTree
## Adventure starting hall z-filter gate PASS PARTIAL
## Mikey live 2026-12-20: starting building appeared at every z-level.
## Hall exists only at spawn surface_z; other levels sample real tiles.
func _hall_wall_cells(grid: TerminalGrid) -> int:
	var n := 0
	for y in range(grid.rows):
		for x in range(grid.cols):
			var c: Dictionary = grid.get_cell_debug(x, y)
			if int(c.get("glyph", -1)) == CP437.G_SHADE_DARK and int(c.get("fg", -1)) == CP437.YELLOW and int(c.get("bg", -1)) == CP437.BROWN:
				n += 1
	return n

func _init() -> void:
	CP437.init_palette()
	InitConfig.init_config()
	var sim := Simulation.new(1337)
	sim.game_mode = "adventurer"
	var renderer := FortressRenderer.new()
	var sz: int = sim.world.surface_z
	var fails: Array = []
	var counts := {}
	for dz in [-5, -1, 0, 1, 5]:
		var grid := TerminalGrid.new()
		grid.size = Vector2(160 * TerminalGrid.BASE_CELL_W, 50 * TerminalGrid.BASE_CELL_H)
		grid._rebuild_grid_size()
		var ui := {
			"adv_x": sim.world.camp_x, "adv_y": sim.world.camp_y,
			"adv_z": sz + dz, "adv_name": "Test", "adv_group": "Test",
			"adv_turns": 0, "intro_open": false, "inventory_open": false,
		}
		TitleRenderer.render_adventurer(grid, renderer, sim, ui)
		counts[dz] = _hall_wall_cells(grid)
	print("hall wall cells by dz: ", counts)
	if int(counts[0]) == 0:
		fails.append("hall missing at spawn z")
	for dz in [-5, -1, 1, 5]:
		if int(counts[dz]) != 0:
			fails.append("hall leaked to dz=%d (%d cells)" % [dz, int(counts[dz])])
	if fails.is_empty():
		print("verify_adventure_hall_z_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails:
			printerr("FAIL ", f)
		quit(1)
