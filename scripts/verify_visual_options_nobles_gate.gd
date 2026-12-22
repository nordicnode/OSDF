extends SceneTree
## Wave V3b/V4 visual fix gate PASS PARTIAL (2026-12-22).
## Genuine 0.47.05 fixture 80x25 captures: options ae1571ea
## (7 entries, col 27, rows 2-8, selected WHITE, rest LGRAY),
## siege reference 20-options-esc (6 entries, Music and Sound
## DGRAY, "Succumb to the Invasion"), nobles 76c4c7e3 (tags
## [REQUIRE][DEMAND][MANDATE] cols 53-78, holder truncated).
## PARTIAL: music submenu strings unverified vs genuine; nobles
## scroll glyphs 8293 vs arrows still open; tag colours when
## requirements exist unproven.
const TerminalGridScript = preload("res://scripts/terminal_grid.gd")

func _grid():
	var grid = TerminalGridScript.new()
	grid.size = Vector2(80 * TerminalGridScript.BASE_CELL_W, 25 * TerminalGridScript.BASE_CELL_H)
	grid._rebuild_grid_size()
	return grid

func _row(grid, y: int) -> String:
	var s := ""
	for x in range(grid.cols):
		s += char(int(grid.get_cell_debug(x, y).get("glyph", 32)))
	return s

func _fg(grid, x: int, y: int) -> int:
	return int(grid.get_cell_debug(x, y).get("fg", -1))

func _labels(entries: Array) -> Array:
	var out: Array = []
	for e in entries:
		out.append(str(e.get("label", "")))
	return out

func _init() -> void:
	var fails: Array[String] = []
	var sim = Simulation.new(1337)
	var peace: Array = ["Return to Game", "Save Game", "Key Bindings",
		"Export Local Image", "Music and Sound",
		"Retire the Fortress (for the time being)",
		"Abandon the Fortress to Ruin"]
	var siege_rows: Array = ["Return to Game", "Save Game", "Key Bindings",
		"Export Local Image", "Music and Sound", "Succumb to the Invasion"]
	var ui: Dictionary = {"has_active_fortress": true, "list_index": 0}
	if _labels(MenuSystem.get_screen_entries("options", sim, ui)) != peace:
		fails.append("options peacetime exact 7/order")
	var ui_siege: Dictionary = {"has_active_fortress": true, "siege": true}
	var siege_entries: Array = MenuSystem.get_screen_entries("options", sim, ui_siege)
	if _labels(siege_entries) != siege_rows:
		fails.append("options siege exact 6/order")
	if bool(siege_entries[4].get("available", true)):
		fails.append("siege Music and Sound greyed")
	if TitleEscIntro.esc_rows(false) != peace or TitleEscIntro.esc_rows(true) != siege_rows:
		fails.append("pinned esc rows match live menu")
	# Rendered options exact placement/colours, no helper text.
	var r = FortressRenderer.new()
	var grid = _grid()
	r._render_options_overlay(grid, sim, ui)
	if _row(grid, 0).find("Dwarf Fortress Options") != 29:
		fails.append("options title col29: " + _row(grid, 0))
	for i in range(peace.size()):
		var y := 2 + i
		if _row(grid, y).find(str(peace[i])) != 27:
			fails.append("options row %d col27 exact: %s" % [y, _row(grid, y)])
		var want: int = CP437.WHITE if i == 0 else CP437.LGRAY
		if _fg(grid, 27, y) != want:
			fails.append("options row %d colour" % y)
	for y in range(9, 24):
		if _row(grid, y).strip_edges() != "":
			fails.append("options helper text row %d: %s" % [y, _row(grid, y)])
	# Siege rendered: music DGRAY, succumb last row 7.
	var sgrid = _grid()
	r._render_options_overlay(sgrid, sim, ui_siege)
	if _fg(sgrid, 27, 6) != CP437.DGRAY:
		fails.append("siege music rendered DGRAY")
	if _row(sgrid, 7).find("Succumb to the Invasion") != 27:
		fails.append("siege succumb row7 col27")
	# Nobles: tags present cols 53-78 even with a long holder name.
	var ngrid = _grid()
	r._render_nobles_overlay(ngrid, sim, {"list_index": 0})
	var nrow := _row(ngrid, 2)
	if nrow.find("[REQUIRE][DEMAND][MANDATE]") != 53:
		fails.append("nobles tags col53-78: " + nrow)
	if _fg(ngrid, 53, 2) != CP437.DGRAY:
		fails.append("nobles REQUIRE DGRAY no-requirement")
	print("verify_visual_options_nobles_gate %s PARTIAL fails=%d" % [
		"PASS" if fails.is_empty() else "FAIL", fails.size()])
	for f in fails:
		print("FAIL ", f)
	quit(1 if not fails.is_empty() else 0)
