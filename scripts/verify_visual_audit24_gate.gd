extends SceneTree
## Audit24 gate PARTIAL: genuine look-panel row order (audit22 genuine
## panels re-viewed at audit24): creatures, items (BROWN, selected
## YELLOW), flora ("common reed" BLUE), fluid last ("Water [3/7]"
## BLUE, selected LBLUE), floor headline suppressed under fluid.
## OSDF had fluid before flora, inverting reed/water rows.
## PARTIAL: building/flora look colours beyond reed, headline
## suppression beyond fluid, fortress uniform green carpet, air+1
## canopy/teal density, minimap grey-mass shape, rooms Wagon-only
## content remain unproven (audit24 report).
func _runs(grid) -> Array:
	var out: Array = []
	for r in grid._ttf_runs:
		out.append([str(r["text"]), int(r["fg"]), int(r["x"]), int(r["y"])])
	return out
func _row_of(runs: Array, text: String) -> int:
	for r in runs:
		if str(r[0]).contains(text):
			return int(r[3])
	return -1
func _fg_of(runs: Array, text: String) -> int:
	for r in runs:
		if str(r[0]).contains(text):
			return int(r[1])
	return -1
func _init() -> void:
	var fails := 0
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(1337)
	var renderer = FortressRenderer.new()
	var w = sim.world
	# Stage a revealed flora tile with water + an item on it.
	var fx := -1; var fy := -1
	for y in range(w.height):
		for x in range(w.width):
			var i: int = w.idx(x, y, w.surface_z)
			if int(w.flora[i]) != SimWorld.FLORA_NONE and w.is_revealed_idx(i) \
					and not w.tile_buildings.has(i) and not w.tile_creatures.has(i):
				fx = x; fy = y; break
		if fx >= 0: break
	if fx < 0:
		print("verify_visual_audit24_gate FAIL no flora tile")
		quit(1); return
	var fi: int = w.idx(fx, fy, w.surface_z)
	w.fluid_type[fi] = SimWorld.F_WATER
	w.fluid_depth[fi] = 3
	sim.spawn_item("stone", "granite", SimWorld.M_GRANITE, fx, fy, w.surface_z)
	var info: Dictionary = renderer.describe_tile_for_look(sim, fx, fy, w.surface_z)
	var rec: Dictionary = info.get("record", {})
	var flora_name := str(rec.get("flora_name", ""))
	print("staged tile ", fx, ",", fy, " flora=", flora_name, " headline=", str(info.get("headline", "")))
	if flora_name.is_empty():
		fails += 1; print("flora_name empty")
	# Rows: item, flora, Water [3/7] last; headline suppressed.
	var grid = TerminalGrid.new()
	grid.size = Vector2(640, 300); grid._rebuild_grid_size(); grid.ttf_active = true
	var ui := {"cursor_x": fx, "cursor_y": fy, "list_index": 0}
	renderer._render_look_inspector_panel(grid, sim, ui, 25, 1, 30, 23, w.surface_z)
	var runs := _runs(grid)
	print("runs ", runs)
	var item_row := _row_of(runs, "granite")
	var flora_row := _row_of(runs, flora_name)
	var water_row := _row_of(runs, "Water [3/7]")
	if item_row < 0: fails += 1; print("item row missing")
	if flora_row < 0: fails += 1; print("flora row missing")
	if water_row < 0: fails += 1; print("Water [3/7] row missing")
	if item_row >= 0 and flora_row >= 0 and item_row >= flora_row:
		fails += 1; print("item above flora")
	if flora_row >= 0 and water_row >= 0 and flora_row >= water_row:
		fails += 1; print("flora above fluid (genuine reed above Water)")
	if _fg_of(runs, "Water [3/7]") != CP437.BLUE:
		fails += 1; print("unselected Water BLUE exact")
	var headline := str(info.get("headline", ""))
	if not headline.is_empty() and headline != flora_name and _row_of(runs, headline) >= 0:
		fails += 1; print("floor headline suppressed under fluid: ", headline)
	# Select the fluid row (last): brightens BLUE -> LBLUE exact.
	var n_rows: int = (info.get("creatures_info", []) as Array).size() \
		+ (info.get("building_labels", []) as Array).size() \
		+ (info.get("items_info", []) as Array).size() + 1 # + flora; fluid is next
	var grid2 = TerminalGrid.new()
	grid2.size = Vector2(640, 300); grid2._rebuild_grid_size(); grid2.ttf_active = true
	var ui2 := {"cursor_x": fx, "cursor_y": fy, "list_index": n_rows}
	renderer._render_look_inspector_panel(grid2, sim, ui2, 25, 1, 30, 23, w.surface_z)
	var runs2 := _runs(grid2)
	print("fluid-selected runs ", runs2)
	if _fg_of(runs2, "Water [3/7]") != CP437.LBLUE:
		fails += 1; print("selected Water LBLUE exact")
	print("verify_visual_audit24_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
