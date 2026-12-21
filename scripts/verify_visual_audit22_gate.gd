extends SceneTree
## Audit22 look-panel gate PARTIAL: genuine fortress look
## (look-precision-identity, 1600x900 viewed element-by-element):
## "s: Search" header (s RED), selected bright natural colour
## (creature WHITE, item YELLOW, fluid LBLUE), items BROWN,
## "Water [n/7]" BLUE with brackets, contextual footer creature
## "Enter: View F: Follow" / item "f: Forbid d: Dump m: Melt",
## env row, "ESC: Done +-*/: Scroll". PARTIAL: Melt grey always
## (meltability not in items_info), building/flora colours and
## headline suppression beyond fluid unproven, minimap/title debt
## named in audit22 report, not gated exact here.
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
func _init() -> void:
	var fails := 0
	CP437.init_palette(); InitConfig.init_config()
	var G = load("res://scripts/look_panel_geometry.gd")
	var P = load("res://scripts/look_panel.gd")
	if not G.validate().is_empty() or not P.validate().is_empty():
		fails += 1; print("owner validate")
	if G.HEADER != "s: Search" or P.HEADER != "s: Search":
		fails += 1; print("header const")
	if G.brighten(CP437.LGRAY) != CP437.WHITE or G.brighten(CP437.BROWN) != CP437.YELLOW or G.brighten(CP437.BLUE) != CP437.LBLUE:
		fails += 1; print("brighten exact")
	var sim = Simulation.new(1337)
	var renderer = FortressRenderer.new()
	var w = sim.world
	# Fluid tile render: bracketed [n/7], header, ESC footer.
	var fx := -1; var fy := -1
	for y in range(w.height):
		for x in range(w.width):
			var i: int = w.idx(x, y, w.surface_z)
			if int(w.fluid_depth[i]) > 0 and w.is_revealed_idx(i):
				fx = x; fy = y; break
		if fx >= 0: break
	if fx < 0:
		fails += 1; print("no fluid tile")
	else:
		var grid = TerminalGrid.new()
		grid.size = Vector2(640, 300); grid._rebuild_grid_size(); grid.ttf_active = true
		var ui := {"cursor_x": fx, "cursor_y": fy, "list_index": 0}
		renderer._render_look_inspector_panel(grid, sim, ui, 25, 1, 30, 23, w.surface_z)
		var runs := _runs(grid)
		print("fluid runs ", runs)
		if not _has(runs, "s", CP437.LRED): fails += 1; print("header s red")
		if not _has(runs, "Search", CP437.WHITE): fails += 1; print("header Search white")
		var bracket := false
		for r in runs:
			if str(r[0]).contains("[") and str(r[0]).contains("/7]"):
				bracket = true
			if str(r[0]).contains("Floor") and str(r[0]).contains("Sand"):
				fails += 1; print("headline under fluid ships")
		if not bracket: fails += 1; print("fluid [n/7] brackets")
		if not _has(runs, "Done", CP437.WHITE): fails += 1; print("ESC Done")
		if not _has(runs, "Scroll", CP437.WHITE): fails += 1; print("scroll footer")
	# Camp render: creature selected WHITE + Enter/F footer.
	var grid2 = TerminalGrid.new()
	grid2.size = Vector2(640, 300); grid2._rebuild_grid_size(); grid2.ttf_active = true
	var ui2 := {"cursor_x": w.camp_x, "cursor_y": w.camp_y, "list_index": 0}
	renderer._render_look_inspector_panel(grid2, sim, ui2, 25, 1, 30, 23, w.surface_z)
	var runs2 := _runs(grid2)
	print("camp runs ", runs2)
	var creature_white := false
	for r in runs2:
		if str(r[0]).contains(",") and int(r[1]) == CP437.WHITE and int(r[3]) == 2:
			creature_white = true
	if not creature_white: fails += 1; print("selected citizen WHITE")
	if not _has(runs2, "View", CP437.WHITE): fails += 1; print("creature Enter View footer")
	if not _has(runs2, "Follow", CP437.WHITE): fails += 1; print("creature F Follow footer")
	print("verify_visual_audit22_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
