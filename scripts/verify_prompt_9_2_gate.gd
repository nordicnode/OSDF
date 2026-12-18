extends SceneTree
## Exact DF scroll/zoom/font gate (supersedes interim 9.2 candidate).
## Evidence: interface.txt BUTTON 5/4, F10/F12/F11; init ZOOM_SPEED:10
## TRUETYPE:24; g_src/renderer_2d.hpp formula; live captures 1600x900.
func _init() -> void:
	var fails := 0
	var dc = load("res://scripts/display_controls.gd")
	if dc.WHEEL_ACTIVE_DEFAULT != 1: fails += 1; print("wheel pinned")
	if dc.BRACKET_ACTIVE_DEFAULT != 0: fails += 1; print("bracket unbound")
	if dc.wheel_dir(5) != 1 or dc.wheel_dir(4) != -1: fails += 1; print("wheel dir down=in up=out")
	# Captured cell sequence 1600x900 font 8x12
	var expect_in: Array = [[8,12],[8,12],[8,12],[9,13],[10,15],[10,15],[11,16],[12,18],[13,19],[14,21],[16,24],[17,25],[20,30],[20,30],[20,30]]
	var steps := 0
	for i in range(expect_in.size()):
		if i > 0: steps = dc.apply_zoom_steps(1600, 900, 8, 12, steps, 1, 10)
		var cell: Vector2i = dc.reshape(1600, 900, 8, 12, steps)["cell"]
		if [cell.x, cell.y] != expect_in[i]: fails += 1; print("in ", i, " ", cell, " != ", expect_in[i])
	if steps != -140: fails += 1; print("in cap steps ", steps)
	var expect_out: Array = [[8,12],[7,10],[6,10],[6,9],[6,9],[6,9],[6,9],[5,8],[5,8],[5,8],[5,8],[4,7],[4,7],[4,7],[4,7],[4,6]]
	steps = 0
	for i in range(expect_out.size()):
		if i > 0: steps = dc.apply_zoom_steps(1600, 900, 8, 12, steps, -1, 10)
		var shape: Dictionary = dc.reshape(1600, 900, 8, 12, steps)
		var cell2: Vector2i = shape["cell"]
		if [cell2.x, cell2.y] != expect_out[i]: fails += 1; print("out ", i, " ", cell2, " != ", expect_out[i])
		var grid: Vector2i = shape["grid"]
		if grid.x < 80 or grid.x > 256 or grid.y < 25 or grid.y > 256: fails += 1; print("grid bounds ", grid)
	# TTF threshold TRUETYPE:24 exact
	if dc.ttf_active(23, "24") or not dc.ttf_active(24, "24"): fails += 1; print("ttf threshold")
	if not dc.ttf_active(12, "YES") or dc.ttf_active(48, "NO"): fails += 1; print("ttf force")
	if dc.toggle_ttf("24", false) != "YES" or dc.toggle_ttf("24", true) != "NO": fails += 1; print("f12 auto")
	if dc.toggle_ttf("YES", true) != "NO" or dc.toggle_ttf("NO", false) != "YES": fails += 1; print("f12 force")
	# Reset + bounds revert
	if dc.apply_zoom_steps(1600, 900, 8, 12, -100, 0, 10) != 0: fails += 1; print("reset")
	# Fullscreen font 10x12 (curses_800x600) natural grid
	var nat: Vector2i = dc.natural_grid(1600, 900, 10, 12)
	if nat != Vector2i(160, 75): fails += 1; print("fullfont natural ", nat)
	# Init tokens parse
	var ic = load("res://scripts/init_config.gd")
	var parsed: Dictionary = ic.parse_init_txt_string("[ZOOM_SPEED:10]\n[TRUETYPE:24]\n[FULLFONT:curses_800x600.png]\n")
	if int(parsed["zoom_speed"]) != 10 or str(parsed["truetype"]) != "24": fails += 1; print("init zoom tokens")
	# Live wiring: global wheel + F10/F12, no list-scroll zoom, no V cycle
	var main_src = FileAccess.get_file_as_string("res://scripts/main.gd")
	if not main_src.contains("_apply_display_zoom(DisplayControls.wheel_dir"): fails += 1; print("wheel wiring")
	if not main_src.contains("KEY_F12"): fails += 1; print("f12 wiring")
	if main_src.contains("terminal.zoom_step = (terminal.zoom_step"): fails += 1; print("V cycle remains")
	var save_src = FileAccess.get_file_as_string("res://scripts/world_save_store.gd")
	if save_src.contains("zoom_steps"): fails += 1; print("zoom in save")
	print("PROMPT_9_2_GATE %s fails=%d" % ["PASS" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
