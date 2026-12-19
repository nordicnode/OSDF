class_name FortressLayoutTable
extends RefCounted

## Authoritative Classic Dwarf Fortress 0.47.05 Layout-Geometry Identity,
## Tab Arrangement, Minimap Mapping, and Edge Indicator Table (Prompt 6.12).
##
## Named Source:
##   Classic Dwarf Fortress 0.47.05 (DF2014) fortress main view interface
##   (curses_640x300 8x12 base cell; viewscreen_dwarfmodest / ui_menu_width;
##   data/init/interface.txt [CHANGETAB], [D_PAUSE]; data/init/init.txt [FPS],
##   [SHOW_IDLERS]/[IDLERS]; data/init/announcements.txt alert routing).
##
## Single authoritative owner of all layout geometry consumed by TerminalGrid,
## FortressRenderer, CameraState, and Main. No private dimension copies elsewhere.
##
## Layout-Geometry Identity (Prompt 6.12):
##   - Base cell: rectangular 8x12 (curses_640x300; 640x300 = 80x25), 2:3 locked map + menu.
##   - total_cols = floor(W / cellW), total_rows = floor(H / cellH).
##   - header_rows = 1 (row 0 fortress header bar, derived from window+cell: min(1, total_rows)).
##   - map_cols   = total_cols - menu_cols  (menu_cols from Tab arrangement table alone).
##   - map_rows   = total_rows - header_rows - bottom_frame_rows (1).
##   - announcement_rows (reserved band) = 0: the single bottom announcement
##     sits centred in the bottom frame row, full grid width (pinned live
##     0.47.05 capture 2026-12-18, realdf-ann-6..12); map runs to the row
##     above the frame, exact real DF. No reserved 3-row band.
##   - leftover   = (W - total_cols * cellW, H - total_rows * cellH) pure black right/bottom; glyphs never stretch.
##   - 80x25 is derived at the 640x300 anchor (VRF-11.3-minimum-window), NEVER a cap.
##   - Minimap sits strictly inside menu_cols only.
##   - Zoom steps change integer cell size (8*k x 12*k, citing 9.2 zoom table), never 2:3 ratio.

const SOURCE_NAME := "Classic Dwarf Fortress 0.47.05 (DF2014) curses_640x300 8x12 layout-geometry identity (Prompt 6.12; viewscreen_dwarfmodest / ui_menu_width; interface.txt; init.txt; announcements.txt)"
const DF_VERSION := "0.47.05"
const ZOOM_TABLE_SOURCE := "9.2"

## Arrangement count N = 5 in exact classic DF 0.47.05 Tab cycle order.
const ARRANGEMENT_COUNT := 5

const STARTING_ARRANGEMENT_EMBARK := 0
const STARTING_ARRANGEMENT_LOAD := 0
const PERSISTS_ACROSS_SAVE_LOAD := false
const PERSISTS_ACROSS_MAIN_VIEW_RETURN := true
const TAB_WORKS_WHILE_PAUSED := true
const TAB_WORKS_WHILE_CURSOR_MODE_ACTIVE := true
const TAB_WORKS_WHILE_ANNOUNCEMENT_BOX_OPEN := false

## Base rectangular cell (curses_640x300; 2:3 locked aspect ratio for both map and menu).
const BASE_CELL_WIDTH_PX := 8
const BASE_CELL_HEIGHT_PX := 12
const CELL_WIDTH_PX := BASE_CELL_WIDTH_PX
const CELL_HEIGHT_PX := BASE_CELL_HEIGHT_PX
const CELL_ASPECT_NUM := 2
const CELL_ASPECT_DEN := 3

## Fortress header row at y = 0 (derived within the single layout-geometry identity).
const HEADER_ROWS := 1

## Greppable VRF IDs owned by 11.3 (deadline: before 11.3 sends) and 6.13 (deadline: before 14).
const VRF_11_3_MENU_COLS_ID := "VRF-11.3-menu-cols"
const VRF_11_3_ANNOUNCEMENT_ROWS_ID := "VRF-11.3-announcement-rows"
const VRF_11_3_MINIMUM_WINDOW_ID := "VRF-11.3-minimum-window"
const VRF_6_13_GEOMETRY_SUPERSESSION_ID := "VRF-6.13-geometry-supersession"
const VRF_6_13_TAB_ANCHOR_ID := "VRF-6.13-tab-anchor"

const APPROXIMATE_WORDS_FORBIDDEN: Array[String] = [
	"about",
	"roughly",
	"approximately",
	"around",
]

## Interim values carried behind VRF-11.3-* rows (never claimed as pinned classic constants):
## - VRF-11.3-menu-cols: interim 32 full / 64 double / 0 map-only.
const INTERIM_MENU_COLS_FULL := 57 # exact non-map cols arr0 (menu30+minimap23+4 frame) refs11 + 200x75 capture
const INTERIM_MENU_COLS_DOUBLE := 57 # exact non-map cols arr1 (menu-wide54+3 frame) ref12 + 200x75 capture
const MENU_PANE_COLS := 30
const MENU_WIDE_PANE_COLS := 54
const MINIMAP_PANE_COLS := 23
const INTERIM_MENU_COLS_MAP_ONLY := 0 # INTERIM [VRF-11.3-menu-cols]
const MENU_WIDTH_CELLS := INTERIM_MENU_COLS_FULL # INTERIM [VRF-11.3-menu-cols]
const MENU_INNER_LEFT_MARGIN_CELLS := 1

## - VRF-11.3-announcement-rows: pinned live capture: 0 reserved rows, ONE
##   centred announcement in the bottom frame row (full width, [MORE] queued).
const INTERIM_ANNOUNCEMENT_ROWS := 0 # reserved band rows, pinned exact
const ANNOUNCEMENT_RESERVED_ROWS := 0
const ANNOUNCEMENT_DISPLAY_LINES := 1 # one at a time in the frame row
const BOTTOM_FRAME_ROWS := 1
const ANNOUNCEMENT_LINES := ANNOUNCEMENT_DISPLAY_LINES

## - VRF-11.3-minimum-window: interim 640x300 anchor (80x25 derived at anchor, not a cap).
const ANCHOR_WINDOW_W_PX := 640 # INTERIM [VRF-11.3-minimum-window]
const ANCHOR_WINDOW_H_PX := 300 # INTERIM [VRF-11.3-minimum-window]
const MIN_WINDOW_COLS := ANCHOR_WINDOW_W_PX / BASE_CELL_WIDTH_PX # 80 derived at 640x300 anchor, not a cap
const MIN_WINDOW_ROWS := ANCHOR_WINDOW_H_PX / BASE_CELL_HEIGHT_PX # 25 derived at 640x300 anchor, not a cap

## Pinned Tab-arrangement cycle table (N = 5 rows, exact DF 0.47.05 cycle order 0 -> 1 -> 2 -> 3 -> 4 -> 0).
## Tab changes menu_cols by this table alone with no state loss.
## Minimap sits strictly inside menu_cols only.
## Header row sits at y = 0 (header_rows = 1).
## Bottom announcement: one centred line in the bottom frame row (total_rows - 1), full width; no reserved band.
const TAB_ARRANGEMENTS: Array[Dictionary] = [
	{
		"cycle_position": 0,
		"id": 0,
		"key": "menu_and_minimap",
		"name": "Menu + Minimap",
		"menu_present": true,
		"menu_entries_present": true,
		"menu_wide": false,
		"menu_cols": INTERIM_MENU_COLS_FULL, # INTERIM 32 full [VRF-11.3-menu-cols]
		"menu_width_cells": INTERIM_MENU_COLS_FULL,
		"minimap_present": true,
		"minimap_inside_menu_cols": true,
		"header_rows": HEADER_ROWS,
		"announcement_rows": INTERIM_ANNOUNCEMENT_ROWS,
		"announcement_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"map_width_formula": "total_cols - menu_cols",
		"map_height_formula": "total_rows - header_rows - bottom_frame_rows",
	},
	{
		"cycle_position": 1,
		"id": 1,
		"key": "menu_wide",
		"name": "Double Menu",
		"menu_present": true,
		"menu_entries_present": true,
		"menu_wide": true,
		"menu_cols": 57,
		"menu_width_cells": INTERIM_MENU_COLS_DOUBLE,
		"minimap_present": false,
		"minimap_inside_menu_cols": true,
		"header_rows": HEADER_ROWS,
		"announcement_rows": INTERIM_ANNOUNCEMENT_ROWS,
		"announcement_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"map_width_formula": "total_cols - menu_cols",
		"map_height_formula": "total_rows - header_rows - bottom_frame_rows",
	},
	{
		"cycle_position": 2,
		"id": 2,
		"key": "menu_only",
		"name": "Menu Right",
		"menu_present": true,
		"menu_entries_present": true,
		"menu_wide": false,
		"menu_cols": INTERIM_MENU_COLS_FULL, # INTERIM 32 full [VRF-11.3-menu-cols]
		"menu_width_cells": INTERIM_MENU_COLS_FULL,
		"minimap_present": false,
		"minimap_inside_menu_cols": true,
		"header_rows": HEADER_ROWS,
		"announcement_rows": INTERIM_ANNOUNCEMENT_ROWS,
		"announcement_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"map_width_formula": "total_cols - menu_cols",
		"map_height_formula": "total_rows - header_rows - bottom_frame_rows",
	},
	{
		"cycle_position": 3,
		"id": 3,
		"key": "map_only",
		"name": "Map Only",
		"menu_present": false,
		"menu_entries_present": false,
		"menu_wide": false,
		"menu_cols": 2,
		"menu_width_cells": INTERIM_MENU_COLS_MAP_ONLY,
		"minimap_present": false,
		"minimap_inside_menu_cols": true,
		"header_rows": HEADER_ROWS,
		"announcement_rows": INTERIM_ANNOUNCEMENT_ROWS,
		"announcement_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"map_width_formula": "total_cols - menu_cols",
		"map_height_formula": "total_rows - header_rows - bottom_frame_rows",
	},
	{
		"cycle_position": 4,
		"id": 4,
		"key": "minimap_only",
		"name": "Minimap Only",
		"menu_present": false,
		"menu_entries_present": false,
		"menu_wide": false,
		"menu_cols": INTERIM_MENU_COLS_FULL, # INTERIM 32 full (minimap inside menu_cols only) [VRF-11.3-menu-cols]
		"menu_width_cells": INTERIM_MENU_COLS_FULL,
		"minimap_present": true,
		"minimap_inside_menu_cols": true,
		"header_rows": HEADER_ROWS,
		"announcement_rows": INTERIM_ANNOUNCEMENT_ROWS,
		"announcement_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"map_width_formula": "total_cols - menu_cols",
		"map_height_formula": "total_rows - header_rows - bottom_frame_rows",
	},
]

## Minimum window specification (VRF-11.3-minimum-window: interim 640x300 -> 80x25 at 8x12, derived not a cap).
const MINIMUM_WINDOW_BEHAVIOUR: Dictionary = {
	"vrf_id": VRF_11_3_MINIMUM_WINDOW_ID,
	"minimum_window_w_px": ANCHOR_WINDOW_W_PX,
	"minimum_window_h_px": ANCHOR_WINDOW_H_PX,
	"minimum_cols": MIN_WINDOW_COLS,
	"minimum_rows": MIN_WINDOW_ROWS,
	"is_cap": false,
	"leftover_px_rule": "Right (W % cellW) and bottom (H % cellH) leftover pixels stay pure black; glyphs never stretch.",
	"resize_rule": "Resize at fixed cell size changes tile count (floor(W/cellW), floor(H/cellH)); never changes 2:3 cell ratio or menu_cols.",
	"zoom_rule": "Zoom changes integer cell size (8*k x 12*k) per 9.2 zoom table, preserving 2:3 ratio for both map and menu.",
}

## Pinned Minimap (Area Map) Mapping Specification (same 0.47.05 source).
## Minimap sits strictly inside menu_cols only.
## Coarse terrain display only: no creatures, no items, no designations, no cursor,
## no unrevealed tile leakage, and no mouse clicks/hover/wheel input.
const MINIMAP_SPEC: Dictionary = {
	"source": SOURCE_NAME,
	"inside_menu_cols_only": true,
	"scale_tiles_per_cell_x": 10,
	"scale_tiles_per_cell_y": 16,
	"z_level_rule": "current_z_level",
	"display_only": true,
	"accepts_mouse_input": false,
	"shows_creatures": false,
	"shows_items": false,
	"shows_designations": false,
	"shows_cursor": false,
	"reveals_unexplored_tiles": false,
	"terrain_colour_rules": [
		{"terrain": "unrevealed_hidden", "glyph": CP437.G_SPACE, "fg": CP437.BLACK, "bg": CP437.BLACK, "rule": "All tiles in sampled block unrevealed -> blank black (zero leakage)"},
		{"terrain": "magma", "glyph": CP437.G_WAVES, "fg": CP437.LIGHT_RED, "bg": CP437.BLACK, "rule": "Any revealed magma tile in block"},
		{"terrain": "water", "glyph": CP437.G_WAVES, "fg": CP437.LIGHT_BLUE, "bg": CP437.BLACK, "rule": "Any revealed water tile in block (brook: LIGHT_CYAN)"},
		{"terrain": "constructions", "glyph": CP437.G_HOUSE, "fg": CP437.LIGHT_CYAN, "bg": CP437.BLACK, "rule": "Any revealed constructed tile or building in block"},
		{"terrain": "walls", "glyph": CP437.G_HASH, "fg": CP437.LIGHT_GREY, "bg": CP437.BLACK, "rule": "Wall/fortification majority (BROWN for soil/clay/sandstone, LIGHT_GREY for stone)"},
		{"terrain": "trees", "glyph": CP437.G_CLUB, "fg": CP437.GREEN, "bg": CP437.BLACK, "rule": "Tree flora presence >= half of floor tiles"},
		{"terrain": "floors", "glyph": CP437.G_DOT, "fg": CP437.GREEN, "bg": CP437.BLACK, "rule": "Snow (WAVES WHITE), Sand (TILDE YELLOW), Moss (DOT CYAN), Grass (DOT GREEN), Soil (DOT BROWN), Stone floor (DOT DARK_GREY)"},
		{"terrain": "open_space", "glyph": CP437.G_SHADE_MED, "fg": CP437.CYAN, "bg": CP437.BLACK, "rule": "Open air 2+ levels above ground (air view 6.10); else SPACE BLACK"},
	],
	"viewport_rectangle": {
		"fg": CP437.YELLOW,
		"bg": CP437.BLACK,
		"tracks_panning": true,
		"tracks_z_change": true,
		"tracks_follow_mode": true,
		"tracks_zoom": true,
		"clips_to_world_and_minimap_edges": true,
	},
}

## Closed list of EXACTLY FIVE classic 0.47.05 fortress main-view edge indicators.
## No sixth indicator may be added.
const EDGE_INDICATOR_COUNT := 5
const EDGE_INDICATORS: Array[Dictionary] = [
	{
		"index": 1,
		"id": "pause",
		"text": "*PAUSED*",
		"fg": CP437.LIGHT_GREEN,
		"bg": CP437.BLACK,
		"position": "top-left of map: (1, 0) when FPS off, (1, 1) when [FPS:YES] active; (0, y) if map_w < 10",
		"owner_token": "interface.txt [D_PAUSE] / live ui_state.paused",
		"show_condition": "fortress main view AND ui_state.paused == true",
		"hide_condition": "ui_state.paused == false OR fullscreen overlay active",
	},
	{
		"index": 2,
		"id": "alerts",
		"text": "A (ALERT routing) | C / H / S (Report flags)",
		"fg_a": CP437.YELLOW,
		"fg_c": CP437.LIGHT_RED,
		"fg_h": CP437.LIGHT_GREEN,
		"fg_s": CP437.LIGHT_CYAN,
		"bg": CP437.BLACK,
		"position": "ALERT 'A' at bottom-left above bottom announcement lines; Report flags 'C'/'H'/'S' at upper-left corner of active map (below FPS/*PAUSED*)",
		"owner_token": "Two distinct families: ALERT routing (cleared by 'a') and UCR report creation C/H/S (cleared by 'r')",
		"show_condition": "fortress main view (mode == 'main') AND respective family flag is true",
		"hide_condition": "cleared by named clearing screen ('a' for ALERT, 'r' for C/H/S report flags) OR non-main mode OR fullscreen overlay active",
	},
	{
		"index": 3,
		"id": "idlers",
		"text": "Idlers: <n>",
		"fg_label": CP437.WHITE,
		"fg_nonzero": CP437.LIGHT_RED,
		"fg_zero": CP437.DARK_GREY,
		"bg": CP437.BLACK,
		"position": "top-right of active map ([SHOW_IDLERS:YES]/[IDLERS:TOP]) or bottom-right ([IDLERS:BOTTOM])",
		"owner_token": "data/init/init.txt [SHOW_IDLERS:YES|NO|TOP|BOTTOM|OFF] / [IDLERS:TOP|BOTTOM|OFF] (default YES/TOP)",
		"show_condition": "fortress main view AND InitConfig.get_idlers_mode() != 'OFF'",
		"hide_condition": "InitConfig.get_idlers_mode() == 'OFF' OR fullscreen overlay active",
	},
	{
		"index": 4,
		"id": "fps",
		"text": "FPS: <sim> (<gfx>)",
		"fg": CP437.WHITE,
		"bg": CP437.BLACK,
		"position": "top-left (0, 0) ONLY in EVERY arrangement",
		"owner_token": "data/init/init.txt [FPS:NO|YES] (default NO)",
		"show_condition": "InitConfig.is_fps_enabled() == true",
		"hide_condition": "InitConfig.is_fps_enabled() == false",
	},
	{
		"index": 5,
		"id": "z_level",
		"text": "Z: <level>",
		"fg_label": CP437.LIGHT_GREY,
		"fg_value": CP437.WHITE,
		"bg": CP437.BLACK,
		"position": "bottom-right of active map (active_map_bottom - 1, or active_map_bottom - 2 when [IDLERS:BOTTOM])",
		"owner_token": "live sim.camera.z (< / > / follow / bookmarks)",
		"show_condition": "fortress main view AND sim.world != null",
		"hide_condition": "fullscreen overlay active",
	},
]


## Returns integer-scaled cell dimensions (cell_w, cell_h) for zoom_step >= 1 (citing 9.2 zoom table),
## strictly preserving the locked 2:3 aspect ratio (8*k x 12*k).
static func compute_zoom_cell_px(zoom_step: int) -> Vector2i:
	var k: int = maxi(1, zoom_step)
	return Vector2i(BASE_CELL_WIDTH_PX * k, BASE_CELL_HEIGHT_PX * k)


## Validates that a cell size strictly matches the locked 2:3 ratio (cellW * 3 == cellH * 2).
static func is_valid_cell_px(cell_w_px: int, cell_h_px: int) -> bool:
	return cell_w_px > 0 and cell_h_px > 0 and (cell_w_px * CELL_ASPECT_DEN == cell_h_px * CELL_ASPECT_NUM)


static func get_arrangement_spec(arrangement: int) -> Dictionary:
	var idx: int = clampi(arrangement, 0, TAB_ARRANGEMENTS.size() - 1)
	return TAB_ARRANGEMENTS[idx]


static func get_menu_cols_for_arrangement(arrangement: int) -> int:
	return int(get_arrangement_spec(arrangement)["menu_cols"])


## Single authoritative layout-geometry identity (Prompt 6.12).
## Derives ALL grid and pane dimensions strictly from:
##   - window_w_px, window_h_px (window pixel dimensions)
##   - cell_w_px, cell_h_px (2:3 locked cell pixel dimensions; defaults to 8x12)
##   - arrangement (Tab arrangement index -> menu_cols from TAB_ARRANGEMENTS alone)
##   - announcement_rows_override kept for caller compatibility, ignored:
##     reserved band is pinned 0, announcement lives in the bottom frame row.
##
## Formulas:
##   total_cols = floor(W / cellW)
##   total_rows = floor(H / cellH)
##   header_rows = min(1, total_rows)
##   map_cols   = total_cols - menu_cols
##   map_rows   = total_rows - header_rows - bottom_frame_rows (1)
##   leftover_px = (W - total_cols * cellW, H - total_rows * cellH) pure black right/bottom
static func compute_geometry(
	window_w_px: int,
	window_h_px: int,
	cell_w_px: int = BASE_CELL_WIDTH_PX,
	cell_h_px: int = BASE_CELL_HEIGHT_PX,
	arrangement: int = STARTING_ARRANGEMENT_EMBARK,
	announcement_rows_override: int = -1
) -> Dictionary:
	var safe_w_px: int = maxi(0, window_w_px)
	var safe_h_px: int = maxi(0, window_h_px)
	var eff_cell_w: int = cell_w_px if is_valid_cell_px(cell_w_px, cell_h_px) else BASE_CELL_WIDTH_PX
	var eff_cell_h: int = cell_h_px if is_valid_cell_px(cell_w_px, cell_h_px) else BASE_CELL_HEIGHT_PX
	var arr: int = clampi(arrangement, 0, ARRANGEMENT_COUNT - 1)
	var spec: Dictionary = TAB_ARRANGEMENTS[arr]

	var total_cols: int = safe_w_px / eff_cell_w
	var total_rows: int = safe_h_px / eff_cell_h
	var used_px_w: int = total_cols * eff_cell_w
	var used_px_h: int = total_rows * eff_cell_h
	var leftover_px_w: int = safe_w_px - used_px_w
	var leftover_px_h: int = safe_h_px - used_px_h

	# Exact classic geometry, refs 11-15 at 80x25 AND fresh real-DF 200x75
	# capture (tab-capture): fixed pane widths menu30 / menu-wide54 /
	# minimap23, grey frame cols between/around panes, map takes ALL
	# remaining cols. Dividers 80x25: [0,24,55,79] [0,24,79] [0,48,79]
	# [0,79] [0,55,79]. Panes rows 1..total-2, bottom frame last row.
	var header_rows: int = mini(HEADER_ROWS, total_rows)
	var announcement_rows: int = ANNOUNCEMENT_RESERVED_ROWS # override ignored, pinned 0
	var full_r := Rect2i(0, 0, total_cols, total_rows)
	var header_r := Rect2i(0, 0, total_cols, header_rows)
	var pane_h: int = maxi(0, total_rows - header_rows - 1)
	var map_rows: int = pane_h # map to row above bottom frame, exact real DF
	var menu_w: int = 0
	var mm_w: int = 0
	match arr:
		0: menu_w = MENU_PANE_COLS; mm_w = MINIMAP_PANE_COLS
		1: menu_w = MENU_WIDE_PANE_COLS
		2: menu_w = MENU_PANE_COLS
		4: mm_w = MINIMAP_PANE_COLS
	var frames: int = 2 + (1 if menu_w > 0 else 0) + (1 if mm_w > 0 else 0)
	# Narrow grids: shrink map first, then minimap, then menu (never below 1 frame each side)
	var map_cols: int = maxi(0, total_cols - frames - menu_w - mm_w)
	if map_cols == 0 and total_cols > frames:
		var excess: int = frames + menu_w + mm_w - total_cols
		var cut_mm: int = mini(mm_w, excess); mm_w -= cut_mm; excess -= cut_mm
		menu_w = maxi(0, menu_w - excess)
		map_cols = maxi(0, total_cols - frames - menu_w - mm_w)
	var menu_cols: int = total_cols - map_cols
	var map_r := Rect2i(1, header_rows, map_cols, map_rows)
	var ann_r := Rect2i(0, maxi(0, total_rows - 1), total_cols, BOTTOM_FRAME_ROWS if total_rows > header_rows else 0)
	var menu_r := Rect2i(0, 0, 0, 0)
	var mm_r := Rect2i(0, 0, 0, 0)
	var divs: Array[int] = [0]
	var cx: int = 1 + map_cols
	if menu_w > 0:
		divs.append(cx); cx += 1
		menu_r = Rect2i(cx, header_rows, menu_w, pane_h); cx += menu_w
	if mm_w > 0:
		divs.append(cx); cx += 1
		mm_r = Rect2i(cx, header_rows, mm_w, pane_h); cx += mm_w
	divs.append(total_cols - 1)
	var menu_h: int = pane_h
	return {
		"window_w_px": safe_w_px,
		"window_h_px": safe_h_px,
		"cell_w_px": eff_cell_w,
		"cell_h_px": eff_cell_h,
		"aspect_ratio_locked_2_3": is_valid_cell_px(eff_cell_w, eff_cell_h),
		"zoom_table_source": ZOOM_TABLE_SOURCE,
		"arrangement": arr,
		"arrangement_key": str(spec["key"]),
		"arrangement_name": str(spec["name"]),
		"total_cols": total_cols,
		"total_rows": total_rows,
		"cols": total_cols,
		"rows": total_rows,
		"header_rows": header_rows,
		"menu_cols": menu_cols,
		"announcement_rows": announcement_rows,
		"announcement_reserved_rows": ANNOUNCEMENT_RESERVED_ROWS,
		"announcement_display_lines": ANNOUNCEMENT_DISPLAY_LINES,
		"bottom_frame_rows": BOTTOM_FRAME_ROWS,
		"map_cols": map_cols,
		"map_rows": map_rows,
		"used_px_w": used_px_w,
		"used_px_h": used_px_h,
		"leftover_px_w": leftover_px_w,
		"leftover_px_h": leftover_px_h,
		"fullscreen_rect": full_r,
		"header_rect": header_r,
		"map_rect": map_r,
		"announcement_rect": ann_r,
		"menu_rect": menu_r,
		"minimap_rect": mm_r,
		"divider_xs": divs,
	}


## Convenience wrapper when callers already hold whole-cell (total_cols, total_rows)
## derived from TerminalGrid; delegates to the exact same compute_geometry() identity.
static func compute_layout_from_grid(
	total_cols: int,
	total_rows: int,
	arrangement: int = STARTING_ARRANGEMENT_EMBARK,
	announcement_rows_override: int = -1
) -> Dictionary:
	return compute_geometry(
		maxi(0, total_cols) * BASE_CELL_WIDTH_PX,
		maxi(0, total_rows) * BASE_CELL_HEIGHT_PX,
		BASE_CELL_WIDTH_PX,
		BASE_CELL_HEIGHT_PX,
		arrangement,
		announcement_rows_override
	)


static func get_table_summary() -> Dictionary:
	return {
		"source": SOURCE_NAME,
		"version": DF_VERSION,
		"base_cell_w_px": BASE_CELL_WIDTH_PX,
		"base_cell_h_px": BASE_CELL_HEIGHT_PX,
		"aspect_ratio": "2:3",
		"zoom_table_source": ZOOM_TABLE_SOURCE,
		"anchor_window_w_px": ANCHOR_WINDOW_W_PX,
		"anchor_window_h_px": ANCHOR_WINDOW_H_PX,
		"arrangement_count": ARRANGEMENT_COUNT,
		"starting_arrangement_embark": STARTING_ARRANGEMENT_EMBARK,
		"starting_arrangement_load": STARTING_ARRANGEMENT_LOAD,
		"persists_across_save_load": PERSISTS_ACROSS_SAVE_LOAD,
		"persists_across_main_view_return": PERSISTS_ACROSS_MAIN_VIEW_RETURN,
		"tab_while_paused": TAB_WORKS_WHILE_PAUSED,
		"tab_while_cursor_mode_active": TAB_WORKS_WHILE_CURSOR_MODE_ACTIVE,
		"tab_while_announcement_box_open": TAB_WORKS_WHILE_ANNOUNCEMENT_BOX_OPEN,
		"arrangements": TAB_ARRANGEMENTS,
		"minimum_window_behaviour": MINIMUM_WINDOW_BEHAVIOUR,
		"minimap": MINIMAP_SPEC,
		"edge_indicator_count": EDGE_INDICATOR_COUNT,
		"edge_indicators": EDGE_INDICATORS,
	}


## Validates a screen-geometry configuration against the Prompt 6.12/6.13 identity [VRF-6.13-geometry-supersession].
## Rejects struck configs by design:
## - non-2:3 / square cells,
## - unnamed standing grids without a named window+cell derivation,
## - any reserved announcement band (pinned 0; one line in bottom frame row),
## - approximate widths/heights/counts or non-integer menu_cols.
## Derived >100 cols from a named window+cell size (e.g. 1600x900 @ 8x12 -> 200x75) is legal.
static func validate_geometry_config(cfg: Dictionary) -> Dictionary:
	var errors: Array[String] = []
	var cell_w: int = int(cfg.get("cell_w", BASE_CELL_WIDTH_PX))
	var cell_h: int = int(cfg.get("cell_h", BASE_CELL_HEIGHT_PX))
	if not is_valid_cell_px(cell_w, cell_h):
		errors.append("STRUCK_SQUARE_OR_NON_2_3_CELL: cell %dx%d violates locked 2:3 ratio (8x12 anchor)." % [cell_w, cell_h])

	var menu_spec: Variant = cfg.get("menu_cols", INTERIM_MENU_COLS_FULL)
	if menu_spec is String:
		var lower_m: String = (menu_spec as String).to_lower()
		for w_bad in APPROXIMATE_WORDS_FORBIDDEN:
			if lower_m.find(w_bad) != -1:
				errors.append("STRUCK_APPROXIMATE_MENU: '%s' uses forbidden approximate phrasing '%s'." % [str(menu_spec), w_bad])
				break
		if errors.is_empty():
			errors.append("STRUCK_NON_INTEGER_MENU: '%s' must be an integer cell count (57/2/0 non-map cols)." % str(menu_spec))
	else:
		var m_int: int = int(menu_spec)
		if not (m_int in [2, 26, 33, INTERIM_MENU_COLS_FULL]):
			errors.append("STRUCK_MENU_COLS: %d not in exact Tab table non-map cols [57, 33, 2, 26]." % m_int)

	var ann_rows: int = int(cfg.get("announcement_rows", INTERIM_ANNOUNCEMENT_ROWS))
	if ann_rows != ANNOUNCEMENT_RESERVED_ROWS:
		errors.append("STRUCK_ANNOUNCEMENT_ROWS: %d != pinned %d (reserved announcement band is struck; one centred line in bottom frame row)." % [ann_rows, ANNOUNCEMENT_RESERVED_ROWS])

	var has_named_window: bool = cfg.has("window_w_px") and cfg.has("window_h_px") and int(cfg.get("window_w_px", 0)) > 0 and int(cfg.get("window_h_px", 0)) > 0
	var claimed_cols: int = int(cfg.get("total_cols", 0))
	var claimed_rows: int = int(cfg.get("total_rows", 0))
	if not has_named_window:
		if claimed_cols > 0 or claimed_rows > 0:
			errors.append("STRUCK_UNNAMED_STANDING_GRID: %dx%d declared without a named window+cell derivation." % [claimed_cols, claimed_rows])
	else:
		var win_w: int = int(cfg["window_w_px"])
		var win_h: int = int(cfg["window_h_px"])
		if is_valid_cell_px(cell_w, cell_h):
			var der_cols: int = win_w / cell_w
			var der_rows: int = win_h / cell_h
			if claimed_cols > 0 and claimed_cols != der_cols:
				errors.append("STRUCK_DERIVED_COLS_MISMATCH: claimed %d != floor(%d/%d)=%d." % [claimed_cols, win_w, cell_w, der_cols])
			if claimed_rows > 0 and claimed_rows != der_rows:
				errors.append("STRUCK_DERIVED_ROWS_MISMATCH: claimed %d != floor(%d/%d)=%d." % [claimed_rows, win_h, cell_h, der_rows])

	var desc_str: String = str(cfg.get("description", "")).to_lower()
	for w_bad in APPROXIMATE_WORDS_FORBIDDEN:
		if desc_str.find(w_bad) != -1:
			errors.append("STRUCK_APPROXIMATE_WORD: description contains forbidden approximate word '%s'." % w_bad)

	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_6_13_GEOMETRY_SUPERSESSION_ID,
		"errors": errors,
	}

