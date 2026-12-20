class_name LayoutRemainder
extends RefCounted
## Prompt 6.17 sole owner: derived layout
## dimensions and remainder distribution,
## measurement successor over implemented host
## 6.12 (cited, not edited/restated).
## Genuine pinned exact: grid bounds
## 80x25..256x256 (g_src/g_basics.h:4-7);
## window-to-grid integer truncation then clamp
## (g_src/renderer_2d.hpp:208-209); centred
## origin (screen-cell*grid)/2, remainder to
## black space (renderer_2d.hpp:248-249,
## init.txt [BLACK_SPACE:YES]); keybinding
## centre gap column grid_x/2 owned by neither
## list (g_src/KeybindingScreen.cpp:268,273).
## Fortress fixed pane widths and map-absorbs-
## remainder cited from host 6.12 captures
## 80x25 and 200x75. Fractional formulas for
## other regions, remainder owner beyond the
## pinned cases and resize migration in classic
## are unpinned: interim project-chosen
## non-classic behind VERIFY-36.19-measurement.
## Template 70.28 cited, not landed/redefined.
## No live consumer rewired. PARTIAL.
const Host := preload(
	"res://scripts/fortress_layout_table.gd")
const VERIFY_ROW := "VERIFY-36.19-measurement"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const MIN_GRID_X := 80
const MIN_GRID_Y := 25
const MAX_GRID_X := 256
const MAX_GRID_Y := 256
const BLACK_SPACE_DEFAULT := true
const SITUATIONS := ["even", "odd", "minimum",
	"half_cell"]
## [quantity, formula, remainder owner,
##  rounding, genuine pinned]
const QUANTITIES := [
	["window_grid_cols",
		"clamp(trunc(window_w_px/cell_w_px),80,256)",
		"black_space_origin", "truncate then clamp", true],
	["window_grid_rows",
		"clamp(trunc(window_h_px/cell_h_px),25,256)",
		"black_space_origin", "truncate then clamp", true],
	["black_space_origin_x",
		"trunc((screen_w_px-cell_w_px*grid_x)/2)",
		"right black space takes odd pixel",
		"truncate toward zero", true],
	["black_space_origin_y",
		"trunc((screen_h_px-cell_h_px*grid_y)/2)",
		"bottom black space takes odd pixel",
		"truncate toward zero", true],
	["fortress_map_cols",
		"total_cols-frames-menu-minimap (host 6.12)",
		"map absorbs every remainder column",
		"exact integer, no fraction", false],
	["fortress_menu_cols",
		"fixed 30 or 54 by arrangement (host 6.12)",
		"none, fixed width never absorbs remainder",
		"exact integer, no fraction", false],
	["fortress_minimap_cols",
		"fixed 23 or 0 by arrangement (host 6.12)",
		"none, fixed width never absorbs remainder",
		"exact integer, no fraction", false],
	["fortress_pane_rows",
		"total_rows-header1-bottom_frame1 (host 6.12)",
		"pane rows absorb every remainder row",
		"exact integer, no fraction", false],
	["announcement_reserved_rows",
		"0 reserved, one line in bottom frame (host 6.12)",
		"bottom frame row owns the line",
		"exact integer, no fraction", false],
	["keybinding_gap_column",
		"grid_x/2 integer division, owned by neither list",
		"printed gap column owns itself",
		"truncate toward zero", true],
	["keybinding_right_width",
		"left 6..grid_x/2-1, right grid_x/2+1..grid_x-2",
		"right list absorbs odd column",
		"truncate toward zero", true],
]
const HAZARDS := [
	["regions_overlap_or_unowned_cells",
		"repaired-interim"],
	["remainder_owner_changes_with_order",
		"repaired-interim"],
	["region_rounds_to_zero_unprinted",
		"repaired-interim"],
	["resize_cycles_migrate_cells",
		"repaired-interim"],
	["display_rounding_feeds_internal_quantity",
		"repaired-interim"],
	["gap_or_black_space_remainder_unrowed",
		"repaired-interim"],
]

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## Full 70.28 tuple rows: every quantity
## crossed with every screen situation.
static func census() -> Array:
	var rows: Array = []
	for q in QUANTITIES:
		for s in SITUATIONS:
			rows.append({
				"quantity": q[0],
				"situation": s,
				"formula": q[1],
				"internal_unit": "cells, pixels at window boundary",
				"precision": "exact integer",
				"display_unit": "cells",
				"conversion_factor": "1/1 cells; cell px cited host 6.12",
				"rounding_point": "at derivation, once",
				"rounding_direction": q[3],
				"remainder_owner": q[2],
				"accumulation": "none, pure function of size",
				"error_bound": "0 cells; at most 1 px black-space asymmetry",
				"consumer_reading_form": "integer bounds, never re-derived",
				"minimum_behaviour": "clamp to 80x25, never zero a region",
				"partition_guarantee": "regions plus printed gap/black-space owners sum to screen",
				"genuine_pinned": q[4],
				"verify": VERIFY_ROW,
				"label": INTERIM,
			})
	return rows

## Genuine renderer_2d.hpp:208-209 exactly:
## truncating division, then clamp bounds.
static func grid_from_window(window_w_px: int,
		window_h_px: int, cell_w_px: int,
		cell_h_px: int) -> Dictionary:
	if cell_w_px <= 0 or cell_h_px <= 0:
		return {"ok": false,
			"refused": "non-positive cell size"}
	var raw_x: int = window_w_px / cell_w_px
	var raw_y: int = window_h_px / cell_h_px
	return {
		"ok": true,
		"cols": clampi(raw_x, MIN_GRID_X, MAX_GRID_X),
		"rows": clampi(raw_y, MIN_GRID_Y, MAX_GRID_Y),
		"raw_cols": raw_x, "raw_rows": raw_y,
		"clamped_x": raw_x < MIN_GRID_X or raw_x > MAX_GRID_X,
		"clamped_y": raw_y < MIN_GRID_Y or raw_y > MAX_GRID_Y,
	}

## Genuine renderer_2d.hpp:248-249 exactly.
## Odd remainder pixel falls right/bottom;
## negative origin truncates toward zero (C++).
static func black_space_origin(screen_px: int,
		cell_px: int, grid: int) -> Dictionary:
	var used: int = cell_px * grid
	var origin: int = (screen_px - used) / 2
	return {
		"origin_px": origin,
		"leading_black_px": origin,
		"trailing_black_px": screen_px - origin - used,
		"used_px": used,
		"remainder_owner": "black_space",
	}

## Fortress column partition, host 6.12 cited:
## fixed menu/minimap/frame widths, map absorbs
## every remainder column. Supported cols only;
## outside bounds refused, never zeroed.
static func fortress_widths(total_cols: int,
		arrangement: int) -> Dictionary:
	if total_cols < MIN_GRID_X or total_cols > MAX_GRID_X:
		return {"ok": false,
			"refused": "cols outside genuine 80..256, clamp first"}
	if arrangement < 0 or arrangement > 4:
		return {"ok": false,
			"refused": "unknown arrangement"}
	var menu_w: int = 0
	var mm_w: int = 0
	match arrangement:
		0:
			menu_w = Host.MENU_PANE_COLS
			mm_w = Host.MINIMAP_PANE_COLS
		1:
			menu_w = Host.MENU_WIDE_PANE_COLS
		2:
			menu_w = Host.MENU_PANE_COLS
		4:
			mm_w = Host.MINIMAP_PANE_COLS
	var frames: int = 2 + (1 if menu_w > 0 else 0) \
		+ (1 if mm_w > 0 else 0)
	var map_w: int = total_cols - frames - menu_w - mm_w
	return {
		"ok": map_w > 0,
		"total_cols": total_cols,
		"arrangement": arrangement,
		"frames": frames, "map_cols": map_w,
		"menu_cols": menu_w, "minimap_cols": mm_w,
		"sum": frames + map_w + menu_w + mm_w,
		"remainder_owner": "map",
	}

static func fortress_heights(total_rows: int) -> Dictionary:
	if total_rows < MIN_GRID_Y or total_rows > MAX_GRID_Y:
		return {"ok": false,
			"refused": "rows outside genuine 25..256, clamp first"}
	var pane: int = total_rows - Host.HEADER_ROWS \
		- Host.BOTTOM_FRAME_ROWS
	return {
		"ok": pane > 0,
		"total_rows": total_rows,
		"header_rows": Host.HEADER_ROWS,
		"pane_rows": pane,
		"announcement_reserved_rows":
			Host.ANNOUNCEMENT_RESERVED_ROWS,
		"bottom_frame_rows": Host.BOTTOM_FRAME_ROWS,
		"sum": Host.HEADER_ROWS + pane
			+ Host.BOTTOM_FRAME_ROWS,
		"remainder_owner": "pane_rows",
	}

## Genuine KeybindingScreen.cpp:268,273 exactly.
## Segments partition the row: margin 0..5,
## left list, printed gap column, right list,
## border last column. Odd column to right list.
static func keybinding_partition(grid_x: int,
		grid_y: int) -> Dictionary:
	if grid_x < MIN_GRID_X or grid_x > MAX_GRID_X \
			or grid_y < MIN_GRID_Y or grid_y > MAX_GRID_Y:
		return {"ok": false,
			"refused": "grid outside genuine bounds, clamp first"}
	var gap: int = grid_x / 2
	var left_w: int = gap - 6
	var right_w: int = (grid_x - 2) - (gap + 1) + 1
	return {
		"ok": true,
		"margin_cols": 6,
		"left_x0": 6, "left_x1": gap - 1,
		"left_width": left_w,
		"gap_column": gap, "gap_width": 1,
		"right_x0": gap + 1, "right_x1": grid_x - 2,
		"right_width": right_w,
		"border_cols": 1,
		"row_y0": 5, "row_y1": grid_y - 2,
		"sum": 6 + left_w + 1 + right_w + 1,
		"remainder_owner": "right_list",
	}
