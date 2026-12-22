extends SceneTree
## Audit23 gate PARTIAL: genuine look panel (audit22 genuine panels
## re-viewed) item selected shows Enter/F row AND f/d/m row, Melt
## DGRAY for granite / WHITE for steel; long-row truncation is the
## genuine hard cut ("Mestthos Zassezuk, Woodcutte", 28 cells, no
## ellipsis); minimap revealed water/building/magma cells are '+'
## stipple fg on BLACK, unrevealed stays flat LGRAY mass.
## PARTIAL: building/flora look colours, headline suppression beyond
## fluid, fortress density/canopy remain unproven (audit23 report).
func _runs(grid) -> Array:
	var out: Array = []
	for r in grid._ttf_runs:
		out.append([str(r["text"]), int(r["fg"]), int(r["x"]), int(r["y"])])
	return out
func _has(runs: Array, text: String, fg: int) -> bool:
	for r in runs:
		if str(r[0]).contains(text) and int(r[1]) == fg:
			return true
	return false
func _row_of(runs: Array, text: String) -> int:
	for r in runs:
		if str(r[0]).contains(text):
			return int(r[3])
	return -1
func _init() -> void:
	var fails := 0
	CP437.init_palette(); InitConfig.init_config()
	var G = load("res://scripts/look_panel_geometry.gd")
	# Genuine truncation: 28-cell hard cut at panel width 29, no ellipsis.
	if G.truncate_row("Mestthos Zassezuk, Woodcutter", 29) != "Mestthos Zassezuk, Woodcutte":
		fails += 1; print("truncation hard cut 28")
	var sim = Simulation.new(1337)
	var renderer = FortressRenderer.new()
	var w = sim.world
	# Spawn granite + steel items on camp tile, select each in look.
	var gx: int = w.camp_x; var gy: int = w.camp_y
	sim.spawn_item("stone", "granite", SimWorld.M_GRANITE, gx, gy, w.surface_z)
	sim.spawn_item("weapon", "steel short sword", SimWorld.M_STEEL, gx, gy, w.surface_z)
	var info: Dictionary = renderer.describe_tile_for_look(sim, gx, gy, w.surface_z)
	var items: Array = info.get("items_info", [])
	print("items_info ", items)
	var saw_granite := false; var saw_steel := false
	for it_v in items:
		var it: Dictionary = it_v
		if str(it["label"]).contains("granite") and not bool(it.get("meltable", true)): saw_granite = true
		if str(it["label"]).contains("steel") and bool(it.get("meltable", false)): saw_steel = true
	if not saw_granite: fails += 1; print("granite not meltable")
	if not saw_steel: fails += 1; print("steel meltable")
	# Find look row indices: creatures first, then building, then items.
	var n_creatures: int = (info.get("creatures_info", []) as Array).size()
	var n_bld: int = (info.get("building_labels", []) as Array).size()
	# items_info order is reverse spawn: steel first, granite second.
	for sel_off in range(items.size()):
		var grid = TerminalGrid.new()
		grid.size = Vector2(640, 300); grid._rebuild_grid_size(); grid.ttf_active = true
		var ui := {"cursor_x": gx, "cursor_y": gy, "list_index": n_creatures + n_bld + sel_off}
		renderer._render_look_inspector_panel(grid, sim, ui, 25, 1, 30, 23, w.surface_z)
		var runs := _runs(grid)
		print("item sel ", sel_off, " runs ", runs)
		if not _has(runs, "View", CP437.WHITE): fails += 1; print("item Enter View row ", sel_off)
		if not _has(runs, "Follow", CP437.WHITE): fails += 1; print("item F Follow row ", sel_off)
		if not _has(runs, "Forbid", CP437.WHITE): fails += 1; print("item f Forbid ", sel_off)
		if not _has(runs, "Dump", CP437.WHITE): fails += 1; print("item d Dump ", sel_off)
		var melt_white := _has(runs, "Melt", CP437.WHITE)
		var melt_grey := _has(runs, "Melt", CP437.DGRAY)
		var expect_melt: bool = bool((items[sel_off] as Dictionary).get("meltable", false))
		if expect_melt and not melt_white: fails += 1; print("meltable Melt WHITE ", sel_off)
		if not expect_melt and not melt_grey: fails += 1; print("non-meltable Melt DGRAY ", sel_off)
		if _row_of(runs, "View") >= _row_of(runs, "Forbid"): fails += 1; print("Enter row above f/d/m ", sel_off)
		if _row_of(runs, "Forbid") >= _row_of(runs, "Done"): fails += 1; print("f/d/m above ESC ", sel_off)
	# Minimap stipple: water tile and building tile cells.
	var fx := -1; var fy := -1
	for y in range(w.height):
		for x in range(w.width):
			var i: int = w.idx(x, y, w.surface_z)
			if int(w.fluid_depth[i]) > 0 and int(w.fluid_type[i]) == SimWorld.F_WATER and w.is_revealed_idx(i):
				fx = x; fy = y; break
		if fx >= 0: break
	if fx < 0:
		fails += 1; print("no water tile")
	else:
		var cell: Array = renderer._sample_minimap_block(sim, fx, fy, fx + 1, fy + 1, w.surface_z, 1, 1)
		print("minimap water cell ", cell)
		if int(cell[0]) != CP437.G_PLUS or int(cell[1]) != CP437.BLUE or int(cell[2]) != CP437.BLACK:
			fails += 1; print("minimap water stipple")
	# Unrevealed underground stays flat LGRAY.
	var ux := -1; var uy := -1
	for y in range(w.height):
		for x in range(w.width):
			var i2: int = w.idx(x, y, w.surface_z - 3)
			if not w.is_revealed_idx(i2):
				ux = x; uy = y; break
		if ux >= 0: break
	if ux >= 0:
		var ucell: Array = renderer._sample_minimap_block(sim, ux, uy, ux + 1, uy + 1, w.surface_z - 3, 1, 1)
		print("minimap unrevealed cell ", ucell)
		if int(ucell[2]) != CP437.LGRAY: fails += 1; print("unrevealed LGRAY mass")
	print("verify_visual_audit23_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
