extends SceneTree
## Wave V1 visual census fix gate PASS PARTIAL (2026-12-22).
## Genuine freeze 80x25, 640x300, curses 8x12: title pixel-identical
## except random subtitle row 5 (861 px, cols 21-58); load-game
## fixture entry exact strings below; intro frames 227/268 pixel
## diff 0 vs genuine t16/t20 captures (matched-elapsed divergence
## was genuine startup offset crossing scene cuts, not frame data).
## Fixed here: D3 load right-string comma -> period, D6 Godot splash
## off. Still PARTIAL/BLOCKED: D1 genuine world.sav import/listing,
## D4 live-window Escape input delivery unreproduced (handler exact
## in main _handle_non_fortress_key intro branch), D5 stretch
## disabled is genuine-like grid expansion, not a defect.
const Renderer = preload("res://scripts/title_renderer.gd")
const CP437 = preload("res://scripts/cp437.gd")
const DisplayControls = preload("res://scripts/display_controls.gd")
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

func _init() -> void:
	var fails: Array[String] = []
	# D6 splash + D5 stretch settings exact.
	if bool(ProjectSettings.get_setting("application/boot_splash/show_image", true)):
		fails.append("boot splash image still shown")
	if str(ProjectSettings.get_setting("display/window/stretch/mode", "")) != "disabled":
		fails.append("stretch mode not disabled")
	var shape: Dictionary = DisplayControls.reshape(1280, 600, 8, 12, 0)
	var g1280: Vector2i = shape["grid"]
	var c1280: Vector2i = shape["cell"]
	if g1280.x * c1280.x > 1280 or g1280.y * c1280.y > 600:
		fails.append("1280x600 reshape overflows window")
	if g1280.x <= 80 and c1280.x <= 8:
		fails.append("1280x600 reshape neither expands grid nor cell")
	# Title exact (subtitle pattern only, random both sides).
	var entries: Array[Dictionary] = []
	for label in ["Continue Playing", "Create New World!",
			"Design New World with Advanced Parameters",
			"Object Testing Arena", "About DF", "Quit"]:
		entries.append({"label": label, "available": true, "reason": ""})
	var grid = _grid()
	if grid.cols != 80 or grid.rows != 25:
		fails.append("grid not 80x25: %dx%d" % [grid.cols, grid.rows])
	Renderer.render_title(grid, entries, 1, "", CP437.WHITE)
	if _row(grid, 2).strip_edges() != "Slaves to Armok:  God of Blood":
		fails.append("title row2 exact")
	if _fg(grid, _row(grid, 2).find("Slaves"), 2) != CP437.LRED:
		fails.append("title row2 LRED")
	if _row(grid, 3).strip_edges() != "Chapter II: Dwarf Fortress":
		fails.append("title row3 exact")
	var sub := _row(grid, 5).strip_edges()
	var parts := sub.split(" ")
	if parts.size() != 5 or parts[0] != "Histories" or parts[1] != "of" or parts[3] != "and":
		fails.append("subtitle pattern: " + sub)
	elif not (parts[2] in Renderer.SUBTITLE_FIRST and parts[4] in Renderer.SUBTITLE_SECOND):
		fails.append("subtitle pool: " + sub)
	for i in range(entries.size()):
		var y := 8 + i
		if _row(grid, y).strip_edges() != str(entries[i]["label"]):
			fails.append("menu row %d exact" % y)
		var want: int = CP437.WHITE if i == 1 else CP437.DGRAY
		if _fg(grid, _row(grid, y).find(str(entries[i]["label"])), y) != want:
			fails.append("menu row %d colour" % y)
	if _row(grid, 17).strip_edges() != "Press Enter to select an option.  8293 scroll.":
		fails.append("footer row17 exact: " + _row(grid, 17).strip_edges())
	if _fg(grid, _row(grid, 17).find("8293"), 17) != CP437.LGREEN:
		fails.append("footer 8293 LGREEN (pixel-identical genuine)")
	if _row(grid, 18).strip_edges() != "Press ESC at any time for options, including key bindings.":
		fails.append("footer row18 exact")
	if _row(grid, 19).strip_edges() != "Press ? at any time for the manual.":
		fails.append("footer row19 exact")
	if _row(grid, 22).find("Programmed by Tarn Adams") != 8:
		fails.append("credits left x8")
	if _row(grid, 23).find("Designed by Tarn and Zach Adams") != 4:
		fails.append("credits left2 x4")
	if _row(grid, 22).find("Visit Bay 12 Games") != 51:
		fails.append("credits right row22 col51 ends68: " + _row(grid, 22))
	if _row(grid, 24).strip_edges() != "v0.47.05":
		fails.append("version row24 exact")
	# Load game exact, fixture-shaped entry (D1 import still BLOCKED;
	# renderer must match genuine once such an entry exists).
	var saves: Array[Dictionary] = [{
		"fortress_name": "Erushtathtat", "mode_label": "Dwarf Fortress",
		"world_name": "Ilassil", "year": 125,
		"folder": "region2-00125-04-01",
	}, {
		"fortress_name": "Cragwatch", "mode_label": "Dwarf Fortress",
		"world_name": "The Lands of Spires", "year": 251,
		"folder": "region99",
	}]
	var lgrid = _grid()
	Renderer.render_continue_list(lgrid, saves, 0)
	if _row(lgrid, 0).find("Dwarf Fortress Options: Load Game") != 23:
		fails.append("load title row0 col23")
	if _row(lgrid, 2).find("Erushtathtat, Dwarf Fortress") != 2:
		fails.append("load entry left x2")
	# Claim401 genuine census supersedes Wave V1 D3 measurement:
	# "Ilassil, 125" comma glyph 44, fixed x50-61, unmatched 0.
	var right := "Ilassil, 125"
	if _row(lgrid, 2).find(right) != 50:
		fails.append("load right comma string col50 ends61: " + _row(lgrid, 2))
	if _row(lgrid, 2).find("Ilassil.") >= 0:
		fails.append("load right period regression claim401")
	if _fg(lgrid, 2, 2) != CP437.WHITE:
		fails.append("load selected WHITE")
	if _row(lgrid, 3).find("Folder: region2-00125-04-01") != 3:
		fails.append("load folder row3 x3")
	if _fg(lgrid, 2, 4) != CP437.LGRAY:
		fails.append("load unselected LGRAY 192")
	if _row(lgrid, 5).find("Folder: region99") != 3:
		fails.append("load second folder row5")
	for y in range(6, 25):
		if not _row(lgrid, y).strip_edges().is_empty():
			fails.append("load footer/extra row %d" % y)
	# Intro exact frames: census hash of rendered 80x25 cells.
	# Frame start ticks 576/781/987 at 50fps; genuine captures
	# t12/t16/t20 best-match frames 188/227/268, diff 96/0/0 px.
	if absf(Renderer.intro_duration() - 27.98) > 0.001:
		fails.append("intro duration 27.98")
	var expect := {188: 502461856, 227: 657960409, 268: 749536700}
	var starts := {188: 576, 227: 781, 268: 987}
	for idx in [188, 227, 268]:
		var igrid = _grid()
		Renderer._intro_last_idx = -1
		if not Renderer.render_intro(igrid, float(starts[idx] + 1) / 50.0, 27.98):
			fails.append("intro frame %d not drawn" % idx)
		var h := 0
		for y in range(25):
			for x in range(80):
				var c: Dictionary = igrid.get_cell_debug(x, y)
				h = (h + (int(c["glyph"]) * 31 + int(c["fg"]) * 7 + int(c["bg"])) * (y * 80 + x + 1)) % 1000000007
		if h != int(expect[idx]):
			fails.append("intro frame %d census %d != %d" % [idx, h, int(expect[idx])])
	print("WAVE_V1 subtitle=", sub, " reshape1280 grid=", g1280, " cell=", c1280)
	if fails.is_empty():
		print("verify_wave_v1_visual_gate PASS PARTIAL")
	else:
		for f in fails:
			print("FAIL ", f)
		print("verify_wave_v1_visual_gate FAIL")
	quit(0 if fails.is_empty() else 1)
