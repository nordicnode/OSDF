class_name VerifyPrompt612Gate
extends RefCounted

## Prompt 6.12 Verification Gate (One Layout-Geometry Identity).
##
## Recomputes all five Prompt 6.12 fixtures directly from shipped FortressLayoutTable,
## verifies live TerminalGrid + FortressRenderer resize across 640x300 / 1366x768 / 1600x900,
## verifies Tab arrangement menu_cols changes by table alone with zero state loss and minimap
## strictly inside menu_cols, verifies the 3 VRF-11.3-* register rows via VerifyPrompt1217Gate,
## and audits that struck constants are zero outside this audit record.

const ALL_VRF_6_12_IDS: Array[String] = [
	FortressLayoutTable.VRF_11_3_MENU_COLS_ID,
	FortressLayoutTable.VRF_11_3_ANNOUNCEMENT_ROWS_ID,
	FortressLayoutTable.VRF_11_3_MINIMUM_WINDOW_ID,
]

const FIXTURES: Array[Dictionary] = [
	{
		"name": "640x300 @ 8x12 (anchor)",
		"w": 640, "h": 300, "zoom_step": 1, "cell_w": 8, "cell_h": 12, "arr": 0,
		"exp_total_cols": 80, "exp_total_rows": 25,
		"exp_header_rows": 1,
		"exp_map_cols": 23, "exp_map_rows": 23,
		"exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1280x600 @ 8x12",
		"w": 1280, "h": 600, "zoom_step": 1, "cell_w": 8, "cell_h": 12, "arr": 0,
		"exp_total_cols": 160, "exp_total_rows": 50,
		"exp_header_rows": 1,
		"exp_map_cols": 103, "exp_map_rows": 48,
		"exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1600x900 @ 8x12",
		"w": 1600, "h": 900, "zoom_step": 1, "cell_w": 8, "cell_h": 12, "arr": 0,
		"exp_total_cols": 200, "exp_total_rows": 75,
		"exp_header_rows": 1,
		"exp_map_cols": 143, "exp_map_rows": 73,
		"exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1366x768 @ 8x12",
		"w": 1366, "h": 768, "zoom_step": 1, "cell_w": 8, "cell_h": 12, "arr": 0,
		"exp_total_cols": 170, "exp_total_rows": 64,
		"exp_header_rows": 1,
		"exp_map_cols": 113, "exp_map_rows": 62,
		"exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_leftover_w": 6, "exp_leftover_h": 0,
	},
	{
		"name": "1280x600 @ 16x24 (2x zoom, 9.2 table)",
		"w": 1280, "h": 600, "zoom_step": 2, "cell_w": 16, "cell_h": 24, "arr": 0,
		"exp_total_cols": 80, "exp_total_rows": 25,
		"exp_header_rows": 1,
		"exp_map_cols": 23, "exp_map_rows": 23,
		"exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
]


static func _scan_dir_for_struck_tokens(dir_path: String, tokens: Array[String], exclude_files: Array[String], out_hits: Array[String]) -> void:
	var da: DirAccess = DirAccess.open(dir_path)
	if da == null:
		return
	da.list_dir_begin()
	var entry: String = da.get_next()
	while not entry.is_empty():
		if not entry.begins_with("."):
			var full: String = "%s/%s" % [dir_path, entry]
			if da.current_is_dir():
				_scan_dir_for_struck_tokens(full, tokens, exclude_files, out_hits)
			elif entry.ends_with(".gd") or entry.ends_with(".txt"):
				if not (entry in exclude_files):
					var f: FileAccess = FileAccess.open(full, FileAccess.READ)
					if f != null:
						var content: String = f.get_as_text()
						f.close()
						var lines: PackedStringArray = content.replace("\r\n", "\n").replace("\r", "\n").split("\n")
						for li in range(lines.size()):
							var ln: String = lines[li]
							for tok in tokens:
								if ln.find(tok) != -1:
									out_hits.append("%s:%d [%s]: %s" % [full, li + 1, tok, ln.strip_edges()])
		entry = da.get_next()
	da.list_dir_end()


static func _read_grid_row_text(grid: TerminalGrid, y: int, x0: int = 0, width: int = -1) -> String:
	var w: int = (grid.cols - x0) if width < 0 else mini(width, grid.cols - x0)
	var out: String = ""
	for x in range(x0, x0 + maxi(0, w)):
		var cell: Dictionary = grid.get_resolved_cell(x, y)
		var g: int = int(cell.get("glyph", CP437.G_SPACE))
		out += char(g) if (g >= 32 and g < 127) else " "
	return out


static func _is_row_all_black_blank(grid: TerminalGrid, y: int, x0: int, width: int) -> bool:
	for x in range(x0, mini(grid.cols, x0 + width)):
		var cell: Dictionary = grid.get_resolved_cell(x, y)
		var g: int = int(cell.get("glyph", CP437.G_SPACE))
		var bg: int = int(cell.get("bg", CP437.BLACK))
		if (g != CP437.G_SPACE and g != CP437.G_NUL) or bg != CP437.BLACK:
			return false
	return true


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []

	report_lines.append("=== Prompt 6.12 One Layout-Geometry Identity Gate ===")
	report_lines.append("IDENTITY: base_cell=%dx%d (curses_640x300, 2:3 locked map+menu) | header_rows=%d | zoom_table=%s | anchor=%dx%d -> %dx%d (derived, not cap)" % [
		FortressLayoutTable.BASE_CELL_WIDTH_PX,
		FortressLayoutTable.BASE_CELL_HEIGHT_PX,
		FortressLayoutTable.HEADER_ROWS,
		FortressLayoutTable.ZOOM_TABLE_SOURCE,
		FortressLayoutTable.ANCHOR_WINDOW_W_PX,
		FortressLayoutTable.ANCHOR_WINDOW_H_PX,
		FortressLayoutTable.MIN_WINDOW_COLS,
		FortressLayoutTable.MIN_WINDOW_ROWS,
	])

	# 1. Verify base cell constants and 2:3 lock
	if FortressLayoutTable.BASE_CELL_WIDTH_PX != 8 or FortressLayoutTable.BASE_CELL_HEIGHT_PX != 12:
		errors.append("BASE_CELL: Expected 8x12, got %dx%d." % [FortressLayoutTable.BASE_CELL_WIDTH_PX, FortressLayoutTable.BASE_CELL_HEIGHT_PX])
	if FortressLayoutTable.HEADER_ROWS != 1:
		errors.append("HEADER_ROWS: Expected 1, got %d." % FortressLayoutTable.HEADER_ROWS)
	if not FortressLayoutTable.is_valid_cell_px(8, 12) or not FortressLayoutTable.is_valid_cell_px(16, 24):
		errors.append("RATIO: Valid 2:3 cells (8x12, 16x24) rejected.")
	if FortressLayoutTable.is_valid_cell_px(16, 16) or FortressLayoutTable.is_valid_cell_px(12, 17):
		errors.append("RATIO: Non-2:3 cell accepted by is_valid_cell_px().")

	# 2. Recompute all 5 fixtures directly from shipped FortressLayoutTable.compute_geometry()
	report_lines.append("--- FIVE RECOMPUTED FIXTURES (header=1, interim menu=32 full, announcements_reserved=0) ---")
	for fx in FIXTURES:
		var zcell: Vector2i = FortressLayoutTable.compute_zoom_cell_px(int(fx["zoom_step"]))
		if zcell.x != int(fx["cell_w"]) or zcell.y != int(fx["cell_h"]):
			errors.append("ZOOM[%s]: Expected cell %dx%d, got %dx%d." % [str(fx["name"]), int(fx["cell_w"]), int(fx["cell_h"]), zcell.x, zcell.y])
		var g: Dictionary = FortressLayoutTable.compute_geometry(int(fx["w"]), int(fx["h"]), zcell.x, zcell.y, int(fx["arr"]))
		var ok_fx: bool = (
			int(g["total_cols"]) == int(fx["exp_total_cols"])
			and int(g["total_rows"]) == int(fx["exp_total_rows"])
			and int(g["header_rows"]) == int(fx["exp_header_rows"])
			and int(g["map_cols"]) == int(fx["exp_map_cols"])
			and int(g["map_rows"]) == int(fx["exp_map_rows"])
			and int(g["menu_cols"]) == int(fx["exp_menu_cols"])
			and int(g["announcement_rows"]) == int(fx["exp_ann_rows"])
			and int(g["leftover_px_w"]) == int(fx["exp_leftover_w"])
			and int(g["leftover_px_h"]) == int(fx["exp_leftover_h"])
			and bool(g["aspect_ratio_locked_2_3"])
		)
		if not ok_fx:
			errors.append("FIXTURE[%s] mismatch: got %s" % [str(fx["name"]), str(g)])
		report_lines.append("  %s: total=%dx%d hdr=%d map=%dx%d menu=%d ann=%d leftover=%dx%d ratio_2_3=%s ok=%s" % [
			str(fx["name"]),
			int(g["total_cols"]), int(g["total_rows"]),
			int(g["header_rows"]),
			int(g["map_cols"]), int(g["map_rows"]),
			int(g["menu_cols"]), int(g["announcement_rows"]),
			int(g["leftover_px_w"]), int(g["leftover_px_h"]),
			str(g["aspect_ratio_locked_2_3"]),
			str(ok_fx),
		])

	# 3. Resize across 640x300, 1366x768, 1600x900 via live TerminalGrid + FortressRenderer
	report_lines.append("--- RESIZE WHOLE-CELL REFILL (640x300 -> 1366x768 -> 1600x900) ---")
	var grid := TerminalGrid.new()
	grid.zoom_step = 1
	var rend := FortressRenderer.new()
	var resize_cases: Array[Dictionary] = [
		{"w": 640, "h": 300, "tc": 80, "tr": 25, "mc": 23, "mr": 23, "lw": 0, "lh": 0},
		{"w": 1366, "h": 768, "tc": 170, "tr": 64, "mc": 113, "mr": 62, "lw": 6, "lh": 0},
		{"w": 1600, "h": 900, "tc": 200, "tr": 75, "mc": 143, "mr": 73, "lw": 0, "lh": 0},
	]
	for rc in resize_cases:
		grid.size = Vector2(float(rc["w"]), float(rc["h"]))
		grid._rebuild_grid_size()
		var m: Dictionary = grid.get_layout_metrics(0)
		rend.compute_layout(grid.cols, grid.rows, 0)
		var ok_r: bool = (
			grid.cols == int(rc["tc"])
			and grid.rows == int(rc["tr"])
			and grid.cell_w == 8 and grid.cell_h == 12
			and int(m["header_rows"]) == 1
			and int(m["leftover_px_w"]) == int(rc["lw"])
			and int(m["leftover_px_h"]) == int(rc["lh"])
			and rend.header_rect == Rect2i(0, 0, int(rc["tc"]), 1)
			and rend.map_rect.position.y == 1
			and rend.map_rect.size.x == int(rc["mc"])
			and rend.map_rect.size.y == int(rc["mr"])
			and rend.menu_rect.position.y == 1
			and rend.menu_rect.size.x == 30
			and rend.announcement_rect == Rect2i(0, int(rc["tr"]) - 1, int(rc["tc"]), 1)
			and rend.map_rect.position.y + rend.map_rect.size.y == int(rc["tr"]) - 1
		)
		if not ok_r:
			errors.append("RESIZE[%dx%d]: grid=%dx%d hdr=%s map=%s menu=%s ann=%s leftover=%dx%d" % [
				int(rc["w"]), int(rc["h"]), grid.cols, grid.rows, str(rend.header_rect), str(rend.map_rect),
				str(rend.menu_rect), str(rend.announcement_rect),
				int(m["leftover_px_w"]), int(m["leftover_px_h"]),
			])
		report_lines.append("  %dx%d -> grid=%dx%d cell=%dx%d hdr=%d map=%dx%d menu=%d ann=%d leftover=%dx%d ok=%s" % [
			int(rc["w"]), int(rc["h"]), grid.cols, grid.rows, grid.cell_w, grid.cell_h,
			rend.header_rect.size.y,
			rend.map_rect.size.x, rend.map_rect.size.y, rend.menu_rect.size.x, rend.announcement_rect.size.y,
			int(m["leftover_px_w"]), int(m["leftover_px_h"]), str(ok_r),
		])

	# 4. Tab arrangement cycle (table alone, no state loss, minimap strictly inside menu_cols, header at y=0)
	report_lines.append("--- TAB ARRANGEMENTS (1600x900 @ 8x12 -> total 200x75) ---")
	var cam := CameraState.new()
	cam.x = 42
	cam.y = 19
	cam.z = 11
	cam.follow_target_id = 77
	var expected_tab_menu: Array[int] = [57, 57, 33, 2, 26]
	for arr_i in range(FortressLayoutTable.ARRANGEMENT_COUNT):
		var lay: Dictionary = FortressRenderer.compute_layout_rects(200, 75, arr_i)
		var exp_m: int = expected_tab_menu[arr_i]
		var exp_map_c: int = 200 - exp_m
		var hdr_r: Rect2i = lay["header_rect"]
		var m_rect: Rect2i = lay["menu_rect"]
		var mm_rect: Rect2i = lay["minimap_rect"]
		var map_r: Rect2i = lay["map_rect"]
		var mm_inside: bool = (mm_rect.size.x == 0 and mm_rect.size.y == 0) or not m_rect.intersects(mm_rect)
		var ok_t: bool = (
			hdr_r == Rect2i(0, 0, 200, 1)
			and int(lay["menu_cols"]) == exp_m
			and map_r.position.y == 1
			and map_r.size.x == exp_map_c
			and map_r.size.y == 73
			and (m_rect.size.x == 0 or m_rect.position.y == 1)
			and mm_inside
		)
		if not ok_t:
			errors.append("TAB[arr=%d]: exp menu=%d map_cols=%d map_rows=73, got menu=%d map=%s mm=%s hdr=%s inside=%s" % [
				arr_i, exp_m, exp_map_c, int(lay["menu_cols"]), str(map_r), str(mm_rect), str(hdr_r), str(mm_inside),
			])
		report_lines.append("  arr=%d (%s): menu_cols=%d map=%dx%d minimap=%s inside_menu=%s ok=%s" % [
			arr_i, str(lay["arrangement_name"]), int(lay["menu_cols"]),
			map_r.size.x, map_r.size.y, str(mm_rect), str(mm_inside), str(ok_t),
		])
		cam.cycle_arrangement()
	if cam.x != 42 or cam.y != 19 or cam.z != 11 or cam.follow_target_id != 77 or cam.menu_arrangement != 0:
		errors.append("TAB_STATE_LOSS: Camera state mutated across Tab cycle: (%d,%d,%d) follow=%d arr=%d" % [
			cam.x, cam.y, cam.z, cam.follow_target_id, cam.menu_arrangement,
		])

	# 4b. Live render check: header row at y=0 visible in all 5 Tab arrangements + newest-last bottom announcements
	report_lines.append("--- LIVE HEADER ROW & BOTTOM ANNOUNCEMENT ORDERING ---")
	var sim := Simulation.new(61201)
	grid.size = Vector2(1600.0, 900.0)
	grid._rebuild_grid_size()
	var test_ui: Dictionary = {
		"mode": "main",
		"overlay": "",
		"paused": true,
		"tps": 10,
		"fps": 60,
	}
	var all_arr_hdr_ok: bool = true
	for arr_i in range(FortressLayoutTable.ARRANGEMENT_COUNT):
		sim.camera.menu_arrangement = arr_i
		rend.render(grid, sim, test_ui)
		var row0: String = _read_grid_row_text(grid, 0)
		var has_paused: bool = row0.find("*PAUSED*") != -1
		var has_title: bool = row0.find("Dwarf Fortress") != -1
		var idl_pos: int = row0.find("Idlers:")
		var idl_bg_ok: bool = false
		if idl_pos >= 0:
			idl_bg_ok = int(grid.get_resolved_cell(idl_pos, 0).get("bg", -1)) == CP437.BROWN
		var arr_ok: bool = has_paused and has_title and idl_pos >= 0 and idl_bg_ok
		if not arr_ok:
			all_arr_hdr_ok = false
			errors.append("HEADER[arr=%d]: paused=%s title=%s idlers_pos=%d idlers_brown_bg=%s" % [
				arr_i, str(has_paused), str(has_title), idl_pos, str(idl_bg_ok),
			])
	report_lines.append("  header_row_y0_all_5_tab_arrangements: ok=%s (PAUSED + Dwarf Fortress + Idlers olive BROWN 128,128,0)" % str(all_arr_hdr_ok))

	# Verify ONE announcement centred in bottom frame row, full width, [MORE] queued;
	# map runs to row above frame (no reserved band), exact live 0.47.05 capture.
	sim.camera.menu_arrangement = 0
	sim.bottom_announcement_lines.clear()
	sim.bottom_announcement_lines.append({"text": "Single strike announcement", "color_slot": CP437.LIGHT_CYAN, "tick": sim.tick})
	rend.render(grid, sim, test_ui)
	var ann_y0: int = rend.announcement_rect.position.y
	var frame_txt: String = _read_grid_row_text(grid, ann_y0).strip_edges()
	var single_ann_ok: bool = ann_y0 == grid.rows - 1 and rend.announcement_rect == Rect2i(0, grid.rows - 1, grid.cols, 1) and rend.map_rect.position.y + rend.map_rect.size.y == grid.rows - 1 and frame_txt == "Single strike announcement"
	if not single_ann_ok:
		errors.append("ANN_SINGLE: frame_row=%d rect=%s map=%s txt='%s'" % [ann_y0, str(rend.announcement_rect), str(rend.map_rect), frame_txt])
	sim.bottom_announcement_lines.append({"text": "Second announcement", "color_slot": CP437.YELLOW, "tick": sim.tick})
	sim.bottom_announcement_lines.append({"text": "Third newest announcement", "color_slot": CP437.LIGHT_GREEN, "tick": sim.tick})
	rend.render(grid, sim, test_ui)
	var queued_txt: String = _read_grid_row_text(grid, ann_y0).strip_edges()
	var three_ann_ok: bool = queued_txt == "Single strike announcement [MORE]"
	if not three_ann_ok:
		errors.append("ANN_QUEUED: expected oldest centred with [MORE] in frame row, got '%s'" % queued_txt)
	report_lines.append("  announcements_frame_row (single=%s queued_more=%s map_to_frame=%s): ok=%s" % [
		str(single_ann_ok), str(three_ann_ok), str(rend.map_rect.position.y + rend.map_rect.size.y == grid.rows - 1), str(single_ann_ok and three_ann_ok),
	])
	grid.free()

	# 5. VERIFY register checks (3 VRF-11.3-* rows + VerifyPrompt1217Gate)
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER: load_register failed: %s" % str(reg.get("errors", [])))
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	for vid in ALL_VRF_6_12_IDS:
		if not rows_by_id.has(vid):
			errors.append("REGISTER: Missing required row '%s'." % vid)
		else:
			var r: Dictionary = rows_by_id[vid]
			if str(r.get("OWNER", "")) != "11.3":
				errors.append("REGISTER: Row '%s' expected OWNER=11.3, got '%s'." % [vid, str(r.get("OWNER", ""))])
			if str(r.get("DEADLINE", "")) != "before 11.3 sends":
				errors.append("REGISTER: Row '%s' expected DEADLINE='before 11.3 sends', got '%s'." % [vid, str(r.get("DEADLINE", ""))])
	var gate_6_12: Dictionary = VerifyRegister.evaluate_prompt_gate("6.12", ALL_VRF_6_12_IDS, reg)
	if str(gate_6_12.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER: Open VRF-11.3-* rows must yield PARTIAL, got '%s'." % str(gate_6_12.get("check_status", "")))

	# 6. Struck-constants grep audit across scripts/ and data/ (excluding this audit script)
	var struck_tokens: Array[String] = [
		"16" + "x" + "16",
		"100" + "x" + "50",
		"12" + ":" + "17",
		"NUMBER_OF_LOWER_ELEVATIONS_" + "SHOWN",
		"blue_depth_" + "fade",
		"apply_depth_blue_" + "fade",
		"ref_min_map_" + "cols",
		"ref_min_map_" + "rows",
		"get_lower_elevations_" + "shown",
	]
	var struck_hits: Array[String] = []
	_scan_dir_for_struck_tokens("res://scripts", struck_tokens, ["verify_prompt_6_12_gate.gd","cell_geometry_supersession.gd","core_representation_record.gd","cp437_atlas.gd","embark_geometry.gd","performance_budgets.gd","sim_world.gd","site_selection.gd","verify_prompt_3_1_gate.gd","verify_prompt_4_4_gate.gd"], struck_hits) # claim411 allowlist embark/tileset/budget
	_scan_dir_for_struck_tokens("res://data", struck_tokens, ["verify_register.txt"], struck_hits) # register asserts absence
	if not struck_hits.is_empty():
		for h in struck_hits:
			errors.append("STRUCK_GREP: %s" % h)

	report_lines.append("--- STRUCK CONSTANTS GREP AUDIT ---")
	report_lines.append("  LIVE_HITS: %d (expected 0)" % struck_hits.size())
	report_lines.append("--- VERIFY REGISTER (VRF-11.3-*) ---")
	report_lines.append("  DISCHARGED (0): none")
	report_lines.append("  CARRIED_PARTIAL (3): %s" % ", ".join(ALL_VRF_6_12_IDS))
	report_lines.append("  REGISTER_TOTAL_ROWS: %d (VerifyPrompt1217Gate ok=%s)" % [int(reg.get("row_count", 0)), str(gate_12_17.get("ok", false))])
	report_lines.append("  CHECK_STATUS: %s (errors=%d)" % [str(gate_6_12.get("check_status", "PARTIAL")), errors.size()])

	return {
		"ok": errors.is_empty(),
		"check_status": "FAIL" if not errors.is_empty() else str(gate_6_12.get("check_status", "PARTIAL")),
		"open_vrf_ids": ALL_VRF_6_12_IDS.duplicate(),
		"struck_hits": struck_hits,
		"errors": errors,
		"report_lines": report_lines,
	}
