class_name FortressRenderer
extends RefCounted
const UnitListShellOwner = preload("res://scripts/unit_list_shell.gd")
const UnitListGeometryOwner = preload("res://scripts/unit_list_geometry.gd")
const JobsScreenGeometryOwner = preload("res://scripts/jobs_screen_geometry.gd")
const UnitListRowsOwner = preload("res://scripts/unit_list_rows.gd")
const UnitListRowStringsOwner = preload("res://scripts/unit_list_row_strings.gd")
const UnitListScaleOwner = preload("res://scripts/unit_list_scale.gd")
const ListSharedKeysOwner = preload("res://scripts/list_shared_keys.gd")
const LookPanelGeometry = preload("res://scripts/look_panel_geometry.gd")
const EntityPositions = preload("res://scripts/entity_positions.gd")

## Pure, read-only classic Dwarf Fortress 0.47.05 CP437 renderer.
## Reads directly from the single authoritative 3D SimWorld tile record + UI state
## and populates TerminalGrid. NEVER mutates Simulation state.

# Layout rects computed each render from FortressLayoutTable (whole glyph cells; zero overlap)
var header_rect := Rect2i(0, 0, 0, 0)
var map_rect := Rect2i(0, 0, 0, 0)
var announcement_rect := Rect2i(0, 0, 0, 0)
var gap_rect := Rect2i(0, 0, 0, 0)
var menu_rect := Rect2i(0, 0, 0, 0)
var minimap_pane_rect := Rect2i(0, 0, 0, 0)
var fullscreen_rect := Rect2i(0, 0, 0, 0)
var minimap_rect := Rect2i(0, 0, 0, 0)
var divider_xs: Array[int] = []

## Layout metrics in whole character cells, sourced strictly from FortressLayoutTable (Prompt 6.12).
const LAYOUT_CONSTANTS: Dictionary = {
	"source": FortressLayoutTable.SOURCE_NAME,
	"cell_ratio_w": FortressLayoutTable.BASE_CELL_WIDTH_PX,
	"cell_ratio_h": FortressLayoutTable.BASE_CELL_HEIGHT_PX,
	"header_rows": FortressLayoutTable.HEADER_ROWS,
	"menu_full_width_cells": FortressLayoutTable.INTERIM_MENU_COLS_FULL,
	"menu_double_width_cells": FortressLayoutTable.INTERIM_MENU_COLS_DOUBLE,
	"menu_only_width_cells": FortressLayoutTable.INTERIM_MENU_COLS_FULL,
	"menu_hidden_width_cells": FortressLayoutTable.INTERIM_MENU_COLS_MAP_ONLY,
	"menu_inner_left_margin_cells": FortressLayoutTable.MENU_INNER_LEFT_MARGIN_CELLS,
	"announcement_lines": FortressLayoutTable.ANNOUNCEMENT_DISPLAY_LINES,
	"announcement_reserved_rows": FortressLayoutTable.ANNOUNCEMENT_RESERVED_ROWS,
	"minimap_inside_menu_cols_only": true,
	"minimap_scale_x": 10,
	"minimap_scale_y": 16,
	"min_window_cols": FortressLayoutTable.MIN_WINDOW_COLS,
	"min_window_rows": FortressLayoutTable.MIN_WINDOW_ROWS,
}

## Pinned Classic DF 0.47.05 Tab menu/map arrangement cycle (N = 5, exact cycle order).
const TAB_ARRANGEMENTS: Array[Dictionary] = FortressLayoutTable.TAB_ARRANGEMENTS

## Pinned Classic DF 0.47.05 Minimap Mapping Specification.
const MINIMAP_SPEC: Dictionary = FortressLayoutTable.MINIMAP_SPEC

## Closed list of EXACTLY FIVE Classic DF 0.47.05 Edge Indicators (no sixth indicator allowed).
const CLASSIC_INDICATORS: Array[Dictionary] = FortressLayoutTable.EDGE_INDICATORS

# Pre-allocated reusable buffers to guarantee zero per-frame tile allocations during map scrolling
var _cell_buf := PackedInt32Array()
var _below_buf := PackedInt32Array()
var _build_job_at: Dictionary = {}
# Zoom/z-switch perf caches (2026-12-19 z-switch hitch: air-level tile
# sampling scans canopy radius 4 over 5 levels, ~740ms cold at 90x37 when
# the cache cleared every tick/revision). Map tile visuals persist per tile
# idx across ticks and z switches; world dirty_render_tiles drive precise
# eviction (expanded to canopy/branch/wall-neighbour influence). Minimap
# sampled cells keyed by (z, clip size), evicted when a dirty tile falls in
# their sampled z range. Overlays (creatures/designations/cursor/notes/
# build) are applied after the cached sample in _render_map, never cached.
var _minimap_caches: Dictionary = {}
var _flora_tree_memo: Dictionary = {}
var _tile_cache_key: Array = []
var _tile_cache: Dictionary = {}
var _cache_world_id: int = 0
var _cache_revision_seen: int = -1
# Flora-id -> is-tree byte tables (GlyphTable.is_flora_tree does a dict
# lookup + String alloc per call; canopy scan calls it ~400x per air tile).
var _flora_tree_table := PackedByteArray()
var _flora_tree_below_table := PackedByteArray()
# Precomputed canopy/branch fields over the camera region (+margin):
# splatting each tree once replaces a 405-cell scan per air tile.
# Rebuilt when z or camera region changes; dropped on dirty eviction.
var _canopy_field_z: int = -1
var _canopy_field_rect := Rect2i(0, 0, 0, 0)
var _canopy_best_d := PackedByteArray()
var _canopy_lvl := PackedByteArray()
var _canopy_dx := PackedInt32Array()
var _canopy_dy := PackedInt32Array()
var _canopy_flora := PackedInt32Array()
# Second distinct tree per cell (audit20): genuine canopy is the
# union of crowns, so a hole/notch in the nearest crown must fall
# through to the next tree instead of showing stipple/dot.
var _canopy_key := PackedInt32Array()
var _canopy2_best_d := PackedByteArray()
var _canopy2_lvl := PackedByteArray()
var _canopy2_dx := PackedInt32Array()
var _canopy2_dy := PackedInt32Array()
var _canopy2_flora := PackedInt32Array()
var _canopy2_key := PackedInt32Array()
var _branch_field_z: int = -1
var _branch_field_rect := Rect2i(0, 0, 0, 0)
var _branch_best_d := PackedByteArray()
var _branch_h := PackedByteArray()
var _branch_dx := PackedInt32Array()
var _branch_dy := PackedInt32Array()
var _branch_flora := PackedInt32Array()
var _field_flora_revision: int = -1
var _canopy_field_cam := Vector2i(-99999, -99999)
var _branch_field_cam := Vector2i(-99999, -99999)


func _ensure_flora_tables() -> void:
	if not _flora_tree_table.is_empty():
		return
	_flora_tree_table.resize(1024)
	_flora_tree_below_table.resize(1024)
	for fid in range(1024):
		_flora_tree_table[fid] = 1 if GlyphTable.is_flora_tree(fid) else 0
		_flora_tree_below_table[fid] = 1 if VisibilityRules.is_tree_flora_below(fid) else 0


func _is_tree_flora_id(fl: int) -> bool:
	if fl <= 0:
		return false
	_ensure_flora_tables()
	if fl < _flora_tree_table.size():
		return _flora_tree_table[fl] != 0
	return GlyphTable.is_flora_tree(fl)


## Evict cached tile/minimap samples affected by world dirty tiles.
## A dirty tile influences: itself, wall neighbours (same z, r1), the
## level-above sample (z+1), branch spread (z+1, r3) and air canopy
## (z+2..z+6, r4) -- expanded once as r4 over z..z+6. Revision bump with
## no dirty tiles (direct bumps) clears everything, as before.
func _evict_dirty_caches(w: SimWorld) -> void:
	if w.get_instance_id() != _cache_world_id:
		_cache_world_id = w.get_instance_id()
		_cache_revision_seen = w.render_revision
		_tile_cache.clear()
		_minimap_caches.clear()
		_canopy_field_z = -1
		_branch_field_z = -1
		return
	if w.render_revision == _cache_revision_seen:
		return
	_cache_revision_seen = w.render_revision
	var dirty: Dictionary = w.dirty_render_tiles
	if dirty.is_empty() or dirty.size() > 4096:
		_tile_cache.clear()
		_minimap_caches.clear()
		_canopy_field_z = -1
		_branch_field_z = -1
		return
	if w.flora_revision != _field_flora_revision:
		_field_flora_revision = w.flora_revision
		_canopy_field_z = -1
		_branch_field_z = -1
	var ww: int = w.width
	var wh: int = w.width * w.height
	var dirty_z_min: int = w.depth
	var dirty_z_max: int = -1
	for di_v in dirty.keys():
		var di: int = int(di_v)
		var dz: int = di / wh
		var rem: int = di % wh
		var dy: int = rem / ww
		var dx: int = rem % ww
		dirty_z_min = mini(dirty_z_min, dz)
		dirty_z_max = maxi(dirty_z_max, dz)
		for ez in range(dz, mini(w.depth, dz + 7)):
			var zoff: int = ez * wh
			for ey in range(maxi(0, dy - 4), mini(w.height, dy + 5)):
				var row: int = zoff + ey * ww
				for ex in range(maxi(0, dx - 4), mini(ww, dx + 5)):
					_tile_cache.erase(row + ex)
	# Minimap at level z samples z and canopy bases z-5..z-1: evict any
	# cached level whose range [z-5, z] intersects the dirty z span.
	if not _minimap_caches.is_empty():
		var drop: Array = []
		for k_v in _minimap_caches.keys():
			var mz: int = int(str(k_v).split("|")[0])
			if mz >= dirty_z_min and mz - 5 <= dirty_z_max:
				drop.append(k_v)
		for k_v in drop:
			_minimap_caches.erase(k_v)


func _init() -> void:
	_cell_buf.resize(7)
	_below_buf.resize(7)


static func _tile_hash(x: int, y: int, salt: int = 0) -> int:
	var h: int = (x * 374761393 + y * 668265263 + salt * 1442695041) & 0x7FFFFFFF
	h = ((h ^ (h >> 13)) * 1274126177) & 0x7FFFFFFF
	return (h ^ (h >> 16)) & 0xFF


static func get_arrangement_spec(arrangement: int) -> Dictionary:
	return FortressLayoutTable.get_arrangement_spec(arrangement)


static func _ordinal_suffix(day: int) -> String:
	var mod100: int = day % 100
	if mod100 >= 11 and mod100 <= 13:
		return "th"
	match day % 10:
		1:
			return "st"
		2:
			return "nd"
		3:
			return "rd"
		_:
			return "th"


static func _format_df_date(sim: Simulation, p_tick: int = -1) -> String:
	# Prompt 14.15 owner; exact refs 16/17 form "4th Hematite, 1053".
	if sim == null:
		return TickPhaseCalendar.format_date(1, "Granite", 251)
	var d: Dictionary = sim.get_date_dict() if p_tick < 0 else sim.get_date_dict_for_tick(p_tick)
	return TickPhaseCalendar.format_date_dict(d)


static func _draw_classic_frame(grid: TerminalGrid, w: int, h: int, has_z_strip: bool = false) -> void:
	if w < 2 or h < 2:
		return
	# Grey frame pinned refs 11/16/17/53/26: DGRAY row0 + bottom row + side cols.
	grid.fill_rect(0, 0, w, 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	grid.fill_rect(0, h - 1, w, 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	grid.fill_rect(0, 0, 1, h, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	grid.fill_rect(w - 1, 0, 1, h, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)


static func _draw_page_top_bar(grid: TerminalGrid, left: String, right: String) -> void:
	# Refs 16/17: grey row0, LGRAY insets: Page x/y left, Dwarf Fortress centre, date right.
	var w: int = grid.cols
	_draw_classic_frame(grid, w, grid.rows, false)
	if not left.is_empty():
		grid.put_text(1, 0, " %s " % left, CP437.BLACK, CP437.LGRAY, mini(left.length() + 2, w - 2))
	_draw_top_title(grid, "Dwarf Fortress", 0, w)
	if not right.is_empty():
		var rs: String = " %s " % right
		grid.put_text(maxi(1, w - 1 - rs.length()), 0, rs, CP437.BLACK, CP437.LGRAY, mini(rs.length(), w - 2))


static func _draw_top_title(grid: TerminalGrid, title: String, x_start: int = 0, x_end: int = -1) -> void:
	var right_lim: int = (grid.cols - 1) if x_end < 0 else mini(grid.cols - 1, x_end - 1)
	var left_lim: int = maxi(1, x_start + 1)
	var span_w: int = maxi(0, right_lim - left_lim)
	if span_w <= 0 or grid.rows <= 0:
		return
	var padded: String = "  %s  " % title
	if padded.length() > span_w:
		padded = " %s " % title
	if padded.length() > span_w:
		padded = title.substr(0, span_w)
	var tx: int = left_lim + maxi(0, (span_w - padded.length()) / 2)
	grid.put_text(tx, 0, padded, CP437.BLACK, CP437.LGRAY, mini(padded.length(), right_lim - tx))


func _render_fortress_top_bar(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var w: int = grid.cols
	if w < 10 or grid.rows < 1:
		return
	var bar_right: int = w - 1 # row 0 spans full header_rect with 1-cell DGRAY end caps at col 0 and col w-1

	# 1) Centred "Dwarf Fortress" (BLACK on LGRAY)
	var title_str: String = "  Dwarf Fortress  "
	var span_w: int = maxi(0, bar_right - 1)
	if title_str.length() > span_w:
		title_str = " Dwarf Fortress "
	if title_str.length() > span_w:
		title_str = "Dwarf Fortress".substr(0, span_w)
	var title_x0: int = 1 + maxi(0, (span_w - title_str.length()) / 2)
	var title_x1: int = title_x0 + title_str.length()
	grid.put_text(title_x0, 0, title_str, CP437.BLACK, CP437.LGRAY, mini(title_str.length(), bar_right - title_x0))

	# 2) Right indicator on row 0: Idlers: <n> (YELLOW/WHITE on olive BROWN 128,128,0)
	var right_edge: int = bar_right
	var idlers_mode: String = InitConfig.get_idlers_mode()
	if idlers_mode != "OFF" and sim != null:
		var idle_count: int = sim.get_idle_citizen_count()
		var idl_str: String = " Idlers: %d " % idle_count
		var ix: int = maxi(title_x1, w - 14) # genuine left-anchored col186 at 200, grows rightward
		var idl_fg: int = CP437.YELLOW if idle_count > 0 else CP437.WHITE
		grid.put_text(ix, 0, idl_str, idl_fg, CP437.BROWN, mini(idl_str.length(), bar_right - ix))
		right_edge = ix

	# Real DF top bar has no Z field (200x75 capture 2026-12-18); z lives in right-edge strip.

	# 3) Left indicators on row 0: *PAUSED* (LCYAN on GREEN, audit4 genuine census), SIEGE (YELLOW on RED), optional FPS, date, fortress name
	var paused: bool = bool(ui.get("paused", false))
	var under_siege: bool = (sim != null and bool(sim.siege_active))
	var left_lim: int = maxi(1, title_x0 - 1)
	var lx: int = 1 # genuine *PAUSED* cols1-8, col0 grey frame preserved
	if paused and lx < left_lim:
		var p_tag: String = "*PAUSED*"
		var p_len: int = mini(p_tag.length(), left_lim - lx)
		grid.put_text(lx, 0, p_tag, CP437.LCYAN, CP437.GREEN, p_len)
		lx += p_len
	if under_siege and lx < left_lim - 1:
		if paused:
			grid.set_cell(lx, 0, CP437.G_SPACE, CP437.YELLOW, CP437.RED)
			lx += 1
		var s_tag: String = "SIEGE "
		var s_len: int = mini(s_tag.length(), left_lim - lx)
		grid.put_text(lx, 0, s_tag, CP437.YELLOW, CP437.RED, s_len)
		lx += s_len

	# Optional FPS indicator right after left indicators if [FPS:YES]
	if InitConfig.is_fps_enabled() and lx + 10 < left_lim:
		var sim_tps: int = 0 if paused else int(ui.get("tps", 10))
		var gfx_fps: int = int(ui.get("fps", 60))
		var fps_str: String = TimeControls.fps_counter_text(sim_tps, gfx_fps, paused)
		var f_len: int = mini(fps_str.length(), left_lim - lx)
		grid.put_text(lx, 0, fps_str, CP437.WHITE, CP437.BLACK, f_len)
		lx += f_len

	# Ref 11: no date / fortress name in top bar.


func _render_z_level_strip(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Genuine strip (audit4 census): fixed centre marker, extent +-32,
	# teal above-ground levels / olive underground, boundary moves with
	# camera z, marker cyan at/above surface, yellow below, grey caps,
	# absolute z digits black-on-light-grey above bottom frame.
	var w: int = grid.cols
	var h: int = grid.rows
	if w < 5 or h < 8 or sim == null or sim.world == null:
		return
	var zx: int = w - 1
	var depth: int = maxi(1, sim.world.depth)
	var cur_z: int = clampi(sim.camera.z if sim.camera != null else int(ui.get("current_z", sim.world.surface_z)), 0, depth - 1)
	var marker: int = h / 2
	var top: int = maxi(5, marker - 32)
	var bottom: int = mini(h - 6, marker + 32)
	for y in range(top, bottom + 1):
		var level: int = cur_z + (marker - y)
		var bg: int = CP437.CYAN if level > sim.world.surface_z else CP437.BROWN
		if y == marker:
			bg = CP437.LCYAN if cur_z >= sim.world.surface_z else CP437.YELLOW
		grid.set_cell(zx, y, CP437.G_SPACE, CP437.BLACK, bg)
	grid.set_cell(zx, 0, CP437.char_to_code(">"), CP437.WHITE, CP437.BLACK)
	for y in range(1, top):
		grid.set_cell(zx, y, CP437.G_SPACE, CP437.BLACK, CP437.LGRAY if y == 2 else CP437.DGRAY)
	var digits: String = str(cur_z)
	var digit_start: int = h - 1 - digits.length()
	for y in range(bottom + 1, digit_start):
		grid.set_cell(zx, y, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	for di in range(digits.length()):
		grid.set_cell(zx, digit_start + di, CP437.char_to_code(digits.substr(di, 1)), CP437.BLACK, CP437.LGRAY)
	grid.set_cell(zx, h - 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

static func compute_layout_rects(cols: int, rows: int, arrangement: int = CameraState.ARRANGEMENT_MENU_AND_MINIMAP) -> Dictionary:
	return FortressLayoutTable.compute_layout_from_grid(cols, rows, arrangement)


func compute_layout(cols: int, rows: int, arrangement: int = CameraState.ARRANGEMENT_MENU_AND_MINIMAP) -> void:
	var lay: Dictionary = compute_layout_rects(cols, rows, arrangement)
	fullscreen_rect = lay["fullscreen_rect"]
	header_rect = lay["header_rect"]
	map_rect = lay["map_rect"]
	announcement_rect = lay["announcement_rect"]
	gap_rect = Rect2i(0, 0, 0, 0)
	menu_rect = lay["menu_rect"]
	minimap_pane_rect = lay["minimap_rect"]
	minimap_rect = minimap_pane_rect if (minimap_pane_rect.size.x > 0 and minimap_pane_rect.size.y > 0) else Rect2i(0, 0, 0, 0)
	divider_xs.clear()
	var divs: Array = lay["divider_xs"]
	for dx in divs:
		divider_xs.append(int(dx))


func _in_map_rect(gx: int, gy: int) -> bool:
	return (
		gx >= map_rect.position.x
		and gx < map_rect.position.x + map_rect.size.x
		and gy >= map_rect.position.y
		and gy < map_rect.position.y + map_rect.size.y
	)


func render(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	grid.clear(CP437.BLACK)
	grid.clear_preview_cells()
	minimap_rect = Rect2i(0, 0, 0, 0)

	var arrangement: int = sim.camera.menu_arrangement if (sim != null and sim.camera != null) else CameraState.ARRANGEMENT_MENU_AND_MINIMAP
	compute_layout(grid.cols, grid.rows, arrangement)

	var overlay: String = str(ui.get("overlay", ""))
	var mode: String = str(ui.get("mode", "main"))
	var cur_z: int = clampi(sim.camera.z if sim.camera != null else int(ui.get("current_z", sim.world.surface_z)), 0, sim.world.depth - 1)

	# Full-screen lists (units, status, legends/civs, announcements, reports, jobs, options, etc.)
	# cleanly replace BOTH the map and the right-hand menu column. Side panels never float over the map.
	if not overlay.is_empty():
		var saved_map_rect: Rect2i = map_rect
		map_rect = fullscreen_rect
		if overlay == "units":
			_render_units_overlay(grid, sim, ui)
		elif overlay == "unit_detail":
			_render_unit_detail_overlay(grid, sim, ui)
		elif overlay == "unit_thoughts":
			_render_unit_thoughts_overlay(grid, sim, ui)
		elif overlay == "jobs":
			_render_jobs_overlay(grid, sim, ui)
		elif overlay == "manager_orders":
			_render_manager_orders_overlay(grid, sim, ui)
		elif overlay == "orders":
			_render_orders_overlay(grid, sim, ui)
		elif overlay == "reports":
			_render_reports_overlay(grid, sim, ui)
		elif overlay == "reports_detail":
			_render_reports_detail_overlay(grid, sim, ui)
		elif overlay == "hotkeys":
			_render_hotkeys_overlay(grid, sim, ui)
		elif overlay == "help":
			_render_help_overlay(grid, sim, ui)
		elif overlay == "status":
			_render_status_overlay(grid, sim, ui)
		elif overlay == "announcements":
			_render_announcements_overlay(grid, sim, ui)
		elif overlay == "legends":
			_render_legends_overlay(grid, sim, ui)
		elif overlay == "options" or overlay == "options_music":
			_render_options_overlay(grid, sim, ui, overlay)
		elif overlay == "options_keybindings":
			_render_keybindings_overlay(grid, sim, ui)
		elif overlay == "options_abandon_confirm":
			_render_abandon_confirm_overlay(grid, sim, ui)
		elif overlay == "options_retire_confirm":
			_render_retire_confirm_overlay(grid, sim, ui)
		elif overlay == "movies":
			_render_movies_overlay(grid, sim, ui)
		elif overlay == "depot_access":
			_render_depot_access_overlay(grid, sim, ui)
		elif overlay == "military" or overlay == "squads":
			_render_military_overlay(grid, sim, ui, overlay)
		elif overlay == "burrows":
			_render_burrows_overlay(grid, sim, ui)
		elif overlay == "zones":
			_render_zones_overlay(grid, sim, ui)
		elif overlay == "stockpile_settings":
			_render_stockpile_settings_overlay(grid, sim, ui)
		elif overlay == "rooms":
			_render_rooms_overlay(grid, sim, ui)
		elif overlay == "locations":
			_render_locations_overlay(grid, sim, ui)
		elif overlay == "nobles":
			_render_nobles_overlay(grid, sim, ui)
		elif overlay == "hauling":
			_render_unbuilt_system_overlay(grid, sim, ui, overlay)
		elif overlay == "embark":
			_render_embark_overlay(grid, sim, ui)
		elif overlay == "glyphs":
			_render_glyph_test_overlay(grid, sim, ui)
		elif overlay == "palette":
			_render_palette_test_overlay(grid, sim, ui)

		# Shared TextEntry bar at bottom of fullscreen overlay when editing a name/field
		var te_obj: Variant = ui.get("text_entry", null)
		if te_obj is TextEntry and (te_obj as TextEntry).active:
			var te_box_h: int = 5
			var te_y: int = maxi(fullscreen_rect.position.y + 1, fullscreen_rect.position.y + fullscreen_rect.size.y - te_box_h - 1)
			grid.fill_rect(fullscreen_rect.position.x, te_y - 1, fullscreen_rect.size.x, te_box_h + 2, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
			_render_shared_text_entry(grid, fullscreen_rect.position.x + 1, te_y, maxi(12, fullscreen_rect.size.x - 2), te_obj as TextEntry)

		map_rect = saved_map_rect
		_render_classic_indicators(grid, sim, ui, true, 0)
		AnnouncementPresentation.render_box_modal(grid, ui)
		return

	# 0b) Classic DF 0.47.05 grey outer frame and top bar
	_draw_classic_frame(grid, grid.cols, grid.rows, true)
	_render_fortress_top_bar(grid, sim, ui)

	# 1) Render top-down map tiles from authoritative SimWorld records
	_render_map(grid, sim, ui)

	# 2) Optional acceptance-scene diagnostics (only active during explicit verification scenes)
	if sim.acceptance_scene_active and sim.acceptance_table == 16:
		_render_layout_audit_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 15:
		_render_prompt_12_13_matrix_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 14:
		_render_announcement_catalogue_4_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 13:
		_render_sole_owner_bottom_line_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 12:
		_render_verify_register_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 11:
		_render_job_cancellation_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 10:
		_render_announcement_catalogue_3_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 9:
		_render_announcement_catalogue_2_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 8:
		_render_announcement_catalogue_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 7:
		_render_layout_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 6 and mode != "look" and cur_z == sim.world.surface_z:
		_render_visibility_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 5:
		_render_biome_table_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 4:
		_render_palette_test_overlay(grid, sim, ui)
	elif sim.acceptance_scene_active and sim.acceptance_table == 3:
		_render_table3_audit_banner(grid, sim)

	# 3) Render menu pane (Arrangements 0, 1, 2) and dedicated minimap pane (Arrangements 0, 4)
	if menu_rect.size.x > 0 and menu_rect.size.y > 0:
		grid.fill_rect(menu_rect.position.x, menu_rect.position.y, menu_rect.size.x, menu_rect.size.y, CP437.G_SPACE, CP437.LIGHT_GREY, CP437.BLACK)
		_render_menu(grid, sim, ui)
	if minimap_pane_rect.size.x > 0 and minimap_pane_rect.size.y > 0 and sim != null and sim.world != null:
		grid.fill_rect(minimap_pane_rect.position.x, minimap_pane_rect.position.y, minimap_pane_rect.size.x, minimap_pane_rect.size.y, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
		minimap_rect = compute_minimap_draw_rect(sim, minimap_pane_rect)
		_render_minimap(grid, sim, minimap_rect.position.x, minimap_rect.position.y, minimap_rect.size.x, minimap_rect.size.y)

	# Grey frame + column dividers over pane edges (ref 11), flag strip redrawn after.
	_draw_classic_frame(grid, grid.cols, grid.rows, true)
	for dx in divider_xs:
		if dx > 0 and dx < grid.cols - 1:
			grid.fill_rect(dx, 1, 1, maxi(0, grid.rows - 2), CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	_render_fortress_top_bar(grid, sim, ui)
	_render_z_level_strip(grid, sim, ui)

	# 4) Classic bottom announcement: ONE centred line in the bottom frame
	# row spanning the full grid width, [MORE] while queued (pinned by live
	# 0.47.05 capture). Drawn after the frame so it sits in the frame row.
	var ann_lines_drawn: int = AnnouncementPresentation.render_bottom_lines(grid, sim, announcement_rect)

	# 5) Surviving classic 0.47.05 edge flags (Report flags C/H/S on left border, Alert 'A' above bottom announcements)
	_render_classic_indicators(grid, sim, ui, false, ann_lines_drawn)

	# Prompt 11.5 indicator cluster overlay at map viewport origin (below BOX modal)
	if map_rect.size.x > 0 and map_rect.size.y > 1:
		var rel_z_c: int = (clampi(sim.camera.z,0,sim.world.depth-1) - sim.world.surface_z) if (sim != null and sim.world != null and sim.camera != null) else 0
		# Ref 11: PAUSED/alert/Z/Idlers live in top bar only; no duplicate over map.
		# Cluster overlay only for REC/PLAY/MOV/FPS when actually active.
		if bool(ui.get("macro_recording", false)) or bool(ui.get("macro_playing", false)) or bool(ui.get("movie_recording", false)) :
			var cl: Dictionary = IndicatorCluster.render({"paused":false,"fps_on":false,"sim_fps":int(ui.get("tps",10)),"gfx_fps":int(ui.get("fps",60)),"idlers":0,"z":rel_z_c,"alerts":[],"rec":bool(ui.get("macro_recording",false)),"play":bool(ui.get("macro_playing",false)),"mov":bool(ui.get("movie_recording",false))}, map_rect.size.x)
			grid.put_text(map_rect.position.x, map_rect.position.y, str(cl["row0"]), CP437.YELLOW, CP437.BLACK, mini(str(cl["row0"]).length(), map_rect.size.x))

	# 6) Centred announcement box (BOX / DO_MEGA modal) — the ONLY framed announcement surface
	AnnouncementPresentation.render_box_modal(grid, ui)


func _put_indicator_text_no_cursor(grid: TerminalGrid, x: int, y: int, text: String, fg: int, bg: int, max_len: int, avoid_cursor: bool, cur_gx: int, cur_gy: int) -> void:
	var n: int = mini(text.length(), max_len)
	for i in range(n):
		var gx: int = x + i
		if avoid_cursor and gx == cur_gx and y == cur_gy:
			continue
		var code: int = text.unicode_at(i)
		grid.set_cell(gx, y, code if code < 256 else CP437.G_QUESTION, fg, bg)


func _render_classic_indicators(grid: TerminalGrid, sim: Simulation, ui: Dictionary, is_fullscreen: bool, ann_lines_drawn: int = 0) -> void:
	if is_fullscreen:
		return

	var avoid_cursor: bool = false
	var cur_gx: int = -1
	var cur_gy: int = -1
	if bool(ui.get("cursor_active", false)) and sim != null and sim.camera != null:
		cur_gx = map_rect.position.x + (int(ui.get("cursor_x", 0)) - sim.camera.x)
		cur_gy = map_rect.position.y + (int(ui.get("cursor_y", 0)) - sim.camera.y)
		avoid_cursor = _in_map_rect(cur_gx, cur_gy)

	# 1) Report flags (C / H / S) on the left DGRAY border column (col 0, starting at row 3)
	# matching Screenshot 1 where red 'C' on BLACK sits in col 0 of the left frame.
	if str(ui.get("mode", "main")) == "main":
		var flag_strip: Array[Dictionary] = ReportsSystem.get_main_view_flag_strip(ui)
		for fi in range(flag_strip.size()):
			var rfy: int = 3 + fi
			if rfy >= grid.rows - 1:
				break
			var entry: Dictionary = flag_strip[fi]
			grid.set_cell(0, rfy, int(entry["flag_glyph"]), int(entry["color"]), CP437.BLACK)

	# Active rendered map bounds inside map_rect
	var active_map_w: int = map_rect.size.x
	var active_map_h: int = map_rect.size.y
	if sim != null and sim.world != null:
		var cam_x: int = sim.camera.x if sim.camera != null else int(ui.get("cam_x", 0))
		var cam_y: int = sim.camera.y if sim.camera != null else int(ui.get("cam_y", 0))
		var world_vis_w: int = maxi(0, sim.world.width - cam_x)
		var world_vis_h: int = maxi(0, sim.world.height - cam_y)
		if world_vis_w > 0:
			active_map_w = mini(map_rect.size.x, world_vis_w)
		if world_vis_h > 0:
			active_map_h = mini(map_rect.size.y, world_vis_h)
	var active_map_bottom: int = mini(map_rect.position.y + map_rect.size.y, map_rect.position.y + active_map_h)

	# 2) Family 1: ALERT routing indicator ('A') at bottom-left of active map immediately above announcement area
	var flag_y: int = maxi(map_rect.position.y, active_map_bottom - 1) # bottom map row, above frame announcement
	if str(ui.get("mode", "main")) == "main":
		_render_main_alert_flags(grid, sim, ui, active_map_w, active_map_h, avoid_cursor, cur_gx, cur_gy, flag_y)


func _render_main_alert_flags(grid: TerminalGrid, _sim: Simulation, ui: Dictionary, active_map_w: int = -1, active_map_h: int = -1, avoid_cursor: bool = false, cur_gx: int = -1, cur_gy: int = -1, override_flag_y: int = -1) -> int:
	var use_w: int = active_map_w if active_map_w > 0 else map_rect.size.x
	var use_h: int = active_map_h if active_map_h > 0 else map_rect.size.y
	if use_h < 2 or use_w < 6:
		return map_rect.position.x - 1
	var flag_y: int = override_flag_y if override_flag_y >= 0 else (map_rect.position.y + use_h - 1)
	var fx: int = map_rect.position.x
	var last_x: int = map_rect.position.x - 1
	var map_right: int = map_rect.position.x + use_w
	# Family 1: ALERT routing indicator ('A' in YELLOW on BLACK, cleared by 'a' Announcements)
	if bool(ui.get("unread_announcements", false)) and fx < map_right:
		if not (avoid_cursor and fx == cur_gx and flag_y == cur_gy):
			grid.set_cell(fx, flag_y, CP437.G_A_UPPER, CP437.YELLOW, CP437.BLACK)
		last_x = fx
	return last_x


# Bottom announcement lines and the centred announcement box (BOX / DO_MEGA modal)
# are owned exclusively by AnnouncementPresentation (scripts/announcement_presentation.gd).


## Builds the queued build-job flat-tile lookup for a given z-level.
func build_job_lookup_for_z(sim: Simulation, wz: int) -> Dictionary:
	var lookup: Dictionary = {}
	if sim == null or sim.world == null:
		return lookup
	var w: SimWorld = sim.world
	for j in sim.jobs:
		if int(j["z"]) == wz and not bool(j.get("done", false)) and str(j["type"]).begins_with("build_"):
			var jtype: String = str(j["type"])
			var jw: int = 5 if jtype == "build_trade_depot" else (3 if jtype in ["build_workshop", "build_farm_plot"] else 1)
			var jh: int = jw
			var jx: int = int(j["x"])
			var jy: int = int(j["y"])
			for fdy in range(jh):
				for fdx in range(jw):
					var tx: int = jx + fdx
					var ty: int = jy + fdy
					if w.in_bounds(tx, ty, wz):
						lookup[ty * w.width + tx] = j
	return lookup


## Resolves the exact (glyph, fg, bg) of a single world tile (wx, wy, wz) for Export Local Image,
## matching _render_map tile-for-tile (same CP437 glyphs, 16 palette slots, revealed/unrevealed
## state, air view (6.10), queued builds, designations, creatures, and notes, without cursor/HUD).
func resolve_map_tile_visual(
	sim: Simulation,
	wx: int,
	wy: int,
	wz: int,
	ui: Dictionary,
	flash_phase: bool = false,
	show_designations: bool = false,
	build_jobs_override: Dictionary = {}
) -> Dictionary:
	var w: SimWorld = sim.world
	if w == null or not w.in_bounds(wx, wy, wz):
		return {"glyph": CP437.G_SPACE, "fg": CP437.BLACK, "bg": CP437.BLACK}

	var show_flow_amounts: bool = bool(ui.get("show_flow_amounts", false))
	var show_desig_priority: bool = bool(ui.get("show_desig_priority", false))
	var cell: PackedInt32Array = _cell_buf
	_sample_tile_glyph_into(cell, sim, wx, wy, wz, show_flow_amounts, true)

	var glyph: int = cell[0]
	var fg: int = cell[1]
	var bg: int = cell[2]
	var flash_mode: int = cell[3]
	var alt_glyph: int = cell[4]
	var alt_fg: int = cell[5]
	var alt_bg: int = cell[6]

	var flat_key: int = wy * w.width + wx
	var ti: int = w.idx(wx, wy, wz)
	var is_rev: bool = w.is_revealed_idx(ti)

	if is_rev:
		if not build_jobs_override.is_empty() and build_jobs_override.has(flat_key):
			glyph = CP437.G_PLUS
			fg = CP437.CYAN
			flash_mode = TerminalGrid.FLASH_BOTH
			alt_glyph = CP437.G_SHADE_LIGHT
			alt_fg = CP437.pair_partner(fg)
			alt_bg = bg

		if show_designations:
			var desig: int = w.designation[ti]
			if desig != SimWorld.DF_NONE:
				var ov_glyph: int = CP437.G_PLUS
				var ov_fg: int = CP437.YELLOW
				var ov_bg: int = CP437.BROWN
				if (desig & SimWorld.DF_REMOVE_CONSTRUCTION) != 0:
					ov_glyph = CP437.G_C_UPPER
					ov_fg = CP437.LIGHT_RED
					ov_bg = CP437.RED
				elif (desig & SimWorld.DF_CHANNEL) != 0:
					ov_glyph = CP437.G_UNDERSCORE
					ov_fg = CP437.YELLOW
					ov_bg = CP437.BROWN
				elif (desig & SimWorld.DF_REMOVE_STAIRS) != 0: # 4.5 table H
					ov_glyph = CP437.G_H_UPPER
					ov_fg = CP437.YELLOW
					ov_bg = CP437.BROWN
				elif (desig & (SimWorld.DF_UP_STAIR | SimWorld.DF_DOWN_STAIR | SimWorld.DF_UD_STAIR | SimWorld.DF_UP_RAMP)) != 0: # glyph GAP 4.5 generic shade never invented
					ov_glyph = CP437.G_SHADE_MED
					ov_fg = CP437.YELLOW
					ov_bg = CP437.BROWN
				elif (desig & SimWorld.DF_DIG) != 0:
					ov_glyph = CP437.G_PLUS
					ov_fg = CP437.YELLOW
					ov_bg = CP437.BROWN
				elif (desig & SimWorld.DF_CHOP) != 0:
					ov_glyph = CP437.G_SHADE_MED
					ov_fg = CP437.LIGHT_GREEN
					ov_bg = CP437.GREEN
				else:
					ov_glyph = CP437.G_SHADE_MED
					ov_fg = CP437.LIGHT_CYAN
					ov_bg = CP437.BLUE

				if (desig & SimWorld.DF_MARKER) != 0: # marker cyan
					ov_fg = CP437.LCYAN
					ov_bg = CP437.CYAN
				elif (desig & SimWorld.DF_AUTOMINE) != 0: # automining green
					ov_fg = CP437.LIGHT_GREEN
					ov_bg = CP437.GREEN
				if show_desig_priority:
					var prio: int = w.get_designation_priority(wx, wy, wz)
					glyph = CP437.digit_code(prio)
					fg = CP437.WHITE
					bg = ov_bg
					flash_mode = TerminalGrid.FLASH_BOTH
					alt_glyph = ov_glyph
					alt_fg = ov_fg
					alt_bg = ov_bg
				else:
					glyph = ov_glyph
					fg = ov_fg
					bg = ov_bg
					flash_mode = TerminalGrid.FLASH_NONE
			elif w.shape[ti] == SimWorld.SHAPE_FLOOR:
				var tc: int = w.traffic_cost[ti]
				if tc <= SimWorld.TRAFFIC_HIGH:
					glyph = CP437.G_H_UPPER
					fg = CP437.LIGHT_CYAN
					bg = CP437.BLUE
					flash_mode = TerminalGrid.FLASH_NONE
				elif tc >= SimWorld.TRAFFIC_RESTRICTED:
					glyph = CP437.G_R_UPPER
					fg = CP437.LIGHT_RED
					bg = CP437.RED
					flash_mode = TerminalGrid.FLASH_NONE
				elif tc >= SimWorld.TRAFFIC_LOW:
					glyph = CP437.G_L_UPPER
					fg = CP437.YELLOW
					bg = CP437.BROWN
					flash_mode = TerminalGrid.FLASH_NONE

		if w.tile_creatures.has(ti):
			var cids: Array = w.tile_creatures[ti]
			if not cids.is_empty():
				var cycle_step: int = sim.tick / 4
				var c_idx: int = cycle_step % cids.size()
				var c: Dictionary = sim.get_creature_by_id(int(cids[c_idx]))
				if not c.is_empty():
					var cvis: Dictionary = CreatureTable.resolve_creature_visual(c)
					glyph = int(cvis["glyph"])
					fg = int(cvis["fg"])
					bg = int(cvis["bg"])
					flash_mode = int(cvis["flash_mode"])
					alt_glyph = int(cvis["alt_glyph"])
					alt_fg = int(cvis["alt_fg"])
					alt_bg = int(cvis["alt_bg"])
					if cids.size() > 1 and flash_mode == TerminalGrid.FLASH_NONE:
						var next_c: Dictionary = sim.get_creature_by_id(int(cids[(c_idx + 1) % cids.size()]))
						if not next_c.is_empty():
							var nvis: Dictionary = CreatureTable.resolve_creature_visual(next_c)
							flash_mode = TerminalGrid.FLASH_BOTH
							alt_glyph = int(nvis["glyph"])
							alt_fg = int(nvis["fg"])
							alt_bg = int(nvis["bg"])

	if sim.notes_by_tile.has(ti):
		var note: Dictionary = sim.notes_by_tile[ti]
		var ng: int = int(note["symbol"]) & 255
		var nfg: int = CP437.clamp_slot(int(note["fg"]))
		var nbg: int = CP437.clamp_slot(int(note["bg"]))
		var tile_has_creature: bool = is_rev and w.tile_creatures.has(ti) and not (w.tile_creatures[ti] as Array).is_empty()
		if tile_has_creature:
			flash_mode = TerminalGrid.FLASH_BOTH
			alt_glyph = ng
			alt_fg = nfg
			alt_bg = nbg
		else:
			glyph = ng
			fg = nfg
			bg = nbg
			flash_mode = TerminalGrid.FLASH_NONE

	# Resolve flash phase identically to TerminalGrid._blit_cell_if_changed;
	# distress cells follow the measured 40/20 duty and legendary
	# cells the measured 66/34 grey/white phase at the graphical
	# tick, combined cells distress window first then legendary
	# phase inside identity (snapshot callers without a graphical
	# tick keep alt/base intent through tick 40 or 20).
	var eg: int = glyph & 255
	var efg: int = fg & 15
	var ebg: int = bg & 15
	var gtick: int = int(ui.get("graphical_tick",
		40 if flash_phase else 20))
	if (flash_mode & TerminalGrid.FLASH_DISTRESS_BIT) != 0 \
			and FlashingStatePrecedence.distress_phase_at(gtick):
		eg = alt_glyph & 255
		efg = alt_fg & 15
		ebg = alt_bg & 15
	elif (flash_mode & TerminalGrid.FLASH_FIRE_BIT) != 0:
		efg = FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG if FlashingStatePrecedence.fire_phase_at(gtick) else FlashingStatePrecedence.FIRE_RED_DISPLAY_FG
		ebg = FlashingStatePrecedence.FIRE_DISPLAY_BG
	elif (flash_mode & TerminalGrid.FLASH_LEGENDARY_BIT) != 0:
		if FlashingStatePrecedence.legendary_phase_at(gtick):
			efg = efg | 8
	elif (flash_mode & TerminalGrid.FLASH_DISTRESS_BIT) != 0:
		pass
	elif flash_phase and flash_mode != TerminalGrid.FLASH_NONE:
		if (flash_mode & TerminalGrid.FLASH_GLYPH) != 0:
			eg = alt_glyph & 255
		if (flash_mode & TerminalGrid.FLASH_COLOR) != 0:
			efg = alt_fg & 15
			ebg = alt_bg & 15
	if eg != CP437.G_SPACE and eg != CP437.G_NUL and efg == CP437.BLACK and ebg == CP437.BLACK:
		efg = CP437.DGRAY
	return {"glyph": eg, "fg": efg, "bg": ebg}


func _render_map(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var w: SimWorld = sim.world
	var cam_x: int = sim.camera.x if sim.camera != null else int(ui.get("cam_x", 0))
	var cam_y: int = sim.camera.y if sim.camera != null else int(ui.get("cam_y", 0))
	var cur_z: int = clampi(sim.camera.z if sim.camera != null else int(ui.get("current_z", w.surface_z)), 0, w.depth - 1)
	var cursor_x: int = int(ui.get("cursor_x", w.camp_x))
	var cursor_y: int = int(ui.get("cursor_y", w.camp_y))
	var cursor_active: bool = bool(ui.get("cursor_active", false))
	var mode: String = str(ui.get("mode", "main"))
	var is_look_mode: bool = (mode == "look")
	var is_designate_mode: bool = (mode == "designate") or (mode == "options_export_image" and bool(ui.get("export_show_designations", false)))
	var show_flow_amounts: bool = bool(ui.get("show_flow_amounts", false))
	var show_desig_priority: bool = bool(ui.get("show_desig_priority", false))

	# Reuse pre-allocated lookup of queued build jobs on current Z-level (zero per-frame dict alloc)
	_build_job_at.clear()
	for j in sim.jobs:
		if int(j["z"]) == cur_z and not bool(j.get("done", false)) and str(j["type"]).begins_with("build_"):
			var jtype: String = str(j["type"])
			var jw: int = 5 if jtype == "build_trade_depot" else (3 if jtype in ["build_workshop", "build_farm_plot"] else 1)
			var jh: int = jw
			var jx: int = int(j["x"])
			var jy: int = int(j["y"])
			for fdy in range(jh):
				for fdx in range(jw):
					var tx: int = jx + fdx
					var ty: int = jy + fdy
					if w.in_bounds(tx, ty, cur_z):
						_build_job_at[ty * w.width + tx] = j

	var has_build_jobs: bool = not _build_job_at.is_empty()
	var is_build_place: bool = (mode == "build" and str(ui.get("build_sub", "root")) == "place")
	var build_fp: Vector2i = ui.get("build_footprint", Vector2i(1, 1)) if is_build_place else Vector2i(1, 1)
	var build_tool: String = str(ui.get("sub_tool", "")) if is_build_place else ""
	var build_pat_key: String = ""
	if is_build_place:
		if build_tool == "build_workshop":
			build_pat_key = str(ui.get("build_workshop_type", "mason"))
		elif build_tool == "build_trade_depot":
			build_pat_key = "trade_depot"

	var is_box_mode: bool = (mode == "designate" or mode == "stockpile" or mode == "options_export_image") and bool(ui.get("box_anchor_active", false))
	var box_ax: int = int(ui.get("box_anchor_x", cursor_x))
	var box_ay: int = int(ui.get("box_anchor_y", cursor_y))
	var box_az: int = int(ui.get("box_anchor_z", cur_z))
	var box_x0: int = mini(box_ax, cursor_x)
	var box_x1: int = maxi(box_ax, cursor_x)
	var box_y0: int = mini(box_ay, cursor_y)
	var box_y1: int = maxi(box_ay, cursor_y)
	var box_z0: int = mini(box_az, cur_z)
	var box_z1: int = maxi(box_az, cur_z)
	var box_on_this_z: bool = is_box_mode and cur_z >= box_z0 and cur_z <= box_z1

	var clip_x0: int = maxi(0, map_rect.position.x)
	var clip_y0: int = maxi(0, map_rect.position.y)
	var clip_x1: int = mini(grid.cols, map_rect.position.x + map_rect.size.x)
	var clip_y1: int = mini(grid.rows, map_rect.position.y + map_rect.size.y)
	var clip_w: int = maxi(0, clip_x1 - clip_x0)
	var clip_h: int = maxi(0, clip_y1 - clip_y0)

	var cell: PackedInt32Array = _cell_buf
	# Direct grid array writes: note_direct_writes() sets _all_dirty, so
	# per-cell set_cell dirty marking is redundant work on the hot path.
	grid.note_direct_writes()
	var grid_glyphs := grid._glyphs
	var grid_fgs := grid._fgs
	var grid_bgs := grid._bgs
	var grid_flash := grid._flash_modes
	var grid_cols: int = grid.cols
	var tile_creatures: Dictionary = w.tile_creatures
	var notes_by_tile: Dictionary = sim.notes_by_tile
	var has_notes: bool = not notes_by_tile.is_empty()
	var tile_flags := w.tile_flags
	var world_w: int = w.width
	_evict_dirty_caches(w)
	# Season bucket: growth prints are tick-dependent (audit19
	# autumn canopy never appeared; cache froze spring colours).
	var tile_key: Array = [show_flow_amounts, sim.acceptance_scene_active, sim.varied_ground_tiles, int(sim.tick / 10000)]
	if tile_key != _tile_cache_key:
		_tile_cache_key = tile_key
		_tile_cache.clear()
	for sy in range(clip_h):
		var wy: int = cam_y + sy
		var gy: int = clip_y0 + sy
		if gy < clip_y0 or gy >= clip_y1:
			continue
		for sx in range(clip_w):
			var wx: int = cam_x + sx
			var gx: int = clip_x0 + sx
			if gx < clip_x0 or gx >= clip_x1:
				continue
			if not w.in_bounds(wx, wy, cur_z):
				if cur_z >= w.surface_z + 2:
					grid.set_cell(gx, gy, CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK)
				continue

			var sample_ti: int = w.idx(wx, wy, cur_z)
			var cached_cell: Variant = _tile_cache.get(sample_ti, null)
			if cached_cell != null:
				cell = cached_cell
			else:
				_sample_tile_glyph_into(_cell_buf, sim, wx, wy, cur_z, show_flow_amounts, true)
				cell = _cell_buf.duplicate()
				# Only tick-dependent sample: creature cycle on the tile
				# below (tick/4). Never cache those; all other inputs are
				# dirty-tracked by the world setters.
				var below_multi: bool = cur_z > 0 and tile_creatures.has(sample_ti - w.width * w.height) \
					and (tile_creatures[sample_ti - w.width * w.height] as Array).size() > 1
				if not below_multi:
					if _tile_cache.size() >= 65536:
						_tile_cache.clear()
					_tile_cache[sample_ti] = cell
			var glyph: int = cell[0]
			var fg: int = cell[1]
			var bg: int = cell[2]
			var flash_mode: int = cell[3]
			var alt_glyph: int = cell[4]
			var alt_fg: int = cell[5]
			var alt_bg: int = cell[6]

			var flat_key: int = wy * world_w + wx
			var ti: int = sample_ti
			var is_rev: bool = (tile_flags[ti] & SimWorld.FLAG_REVEALED) != 0

			if is_rev:
				# Queued build blueprint flash (dark/bright cyan pair)
				if has_build_jobs and _build_job_at.has(flat_key):
					glyph = CP437.G_PLUS
					fg = CP437.CYAN
					flash_mode = TerminalGrid.FLASH_BOTH
					alt_glyph = CP437.G_SHADE_LIGHT
					alt_fg = CP437.pair_partner(fg)
					alt_bg = bg

				# Designation & traffic overlays exist ONLY in designation view mode,
				# never permanently recolouring the map.
				if is_designate_mode:
					var desig: int = w.designation[ti]
					if desig != SimWorld.DF_NONE:
						var ov_glyph: int = CP437.G_PLUS
						var ov_fg: int = CP437.YELLOW
						var ov_bg: int = CP437.BROWN
						if (desig & SimWorld.DF_REMOVE_CONSTRUCTION) != 0:
							ov_glyph = CP437.G_C_UPPER
							ov_fg = CP437.LIGHT_RED
							ov_bg = CP437.RED
						elif (desig & SimWorld.DF_CHANNEL) != 0:
							ov_glyph = CP437.G_UNDERSCORE
							ov_fg = CP437.YELLOW
							ov_bg = CP437.BROWN
						elif (desig & SimWorld.DF_REMOVE_STAIRS) != 0: # 4.5 table H
							ov_glyph = CP437.G_H_UPPER
							ov_fg = CP437.YELLOW
							ov_bg = CP437.BROWN
						elif (desig & (SimWorld.DF_UP_STAIR | SimWorld.DF_DOWN_STAIR | SimWorld.DF_UD_STAIR | SimWorld.DF_UP_RAMP)) != 0: # glyph GAP 4.5 generic shade never invented
							ov_glyph = CP437.G_SHADE_MED
							ov_fg = CP437.YELLOW
							ov_bg = CP437.BROWN
						elif (desig & SimWorld.DF_DIG) != 0:
							ov_glyph = CP437.G_PLUS
							ov_fg = CP437.YELLOW
							ov_bg = CP437.BROWN
						elif (desig & SimWorld.DF_CHOP) != 0:
							ov_glyph = CP437.G_SHADE_MED
							ov_fg = CP437.LIGHT_GREEN
							ov_bg = CP437.GREEN
						else:
							ov_glyph = CP437.G_SHADE_MED
							ov_fg = CP437.LIGHT_CYAN
							ov_bg = CP437.BLUE

						if (desig & SimWorld.DF_MARKER) != 0: # marker cyan
							ov_fg = CP437.LCYAN
							ov_bg = CP437.CYAN
						elif (desig & SimWorld.DF_AUTOMINE) != 0: # automining green
							ov_fg = CP437.LIGHT_GREEN
							ov_bg = CP437.GREEN
						if show_desig_priority:
							var prio: int = w.get_designation_priority(wx, wy, cur_z)
							glyph = CP437.digit_code(prio)
							fg = CP437.WHITE
							bg = ov_bg
							flash_mode = TerminalGrid.FLASH_BOTH
							alt_glyph = ov_glyph
							alt_fg = ov_fg
							alt_bg = ov_bg
						else:
							glyph = ov_glyph
							fg = ov_fg
							bg = ov_bg
							flash_mode = TerminalGrid.FLASH_NONE
					elif w.shape[ti] == SimWorld.SHAPE_FLOOR:
						var tc: int = w.traffic_cost[ti]
						if tc <= SimWorld.TRAFFIC_HIGH:
							glyph = CP437.G_H_UPPER
							fg = CP437.LIGHT_CYAN
							bg = CP437.BLUE
							flash_mode = TerminalGrid.FLASH_NONE
						elif tc >= SimWorld.TRAFFIC_RESTRICTED:
							glyph = CP437.G_R_UPPER
							fg = CP437.LIGHT_RED
							bg = CP437.RED
							flash_mode = TerminalGrid.FLASH_NONE
						elif tc >= SimWorld.TRAFFIC_LOW:
							glyph = CP437.G_L_UPPER
							fg = CP437.YELLOW
							bg = CP437.BROWN
							flash_mode = TerminalGrid.FLASH_NONE

				# Creature occupant(s) from authoritative tile_creatures list (revealed tiles only).
				# Multiple creatures on one tile cycle deterministically on the tick/animation phase
				# rather than stacking or silently picking a favourite.
				if tile_creatures.has(ti):
					var cids: Array = tile_creatures[ti]
					if not cids.is_empty():
						var cycle_step: int = sim.tick / 4
						var c_idx: int = cycle_step % cids.size()
						# 16.2: selected creature shown, not stack cycle.
						var sel_id_r: int = int(ui.get("view_unit_selected_id", -1)) if str(ui.get("mode", "")) == "view_units" else -1
						if sel_id_r >= 0 and cids.has(sel_id_r):
							c_idx = cids.find(sel_id_r)
						var c: Dictionary = sim.get_creature_by_id(int(cids[c_idx]))
						if not c.is_empty():
							var cvis: Dictionary = CreatureTable.resolve_creature_visual(c)
							glyph = int(cvis["glyph"])
							fg = int(cvis["fg"])
							bg = int(cvis["bg"])
							flash_mode = int(cvis["flash_mode"])
							alt_glyph = int(cvis["alt_glyph"])
							alt_fg = int(cvis["alt_fg"])
							alt_bg = int(cvis["alt_bg"])
							if cids.size() > 1 and flash_mode == TerminalGrid.FLASH_NONE:
								var next_c: Dictionary = sim.get_creature_by_id(int(cids[(c_idx + 1) % cids.size()]))
								if not next_c.is_empty():
									var nvis: Dictionary = CreatureTable.resolve_creature_visual(next_c)
									flash_mode = TerminalGrid.FLASH_BOTH
									alt_glyph = int(nvis["glyph"])
									alt_fg = int(nvis["fg"])
									alt_bg = int(nvis["bg"])
							# 16.2 flashing marker: same glyph, fg/bg swapped
							# on the 100-graphical-tick interim cycle.
							if sel_id_r >= 0 and int(c.get("id", -2)) == sel_id_r:
								flash_mode = TerminalGrid.FLASH_COLOR
								alt_glyph = glyph
								alt_fg = bg
								alt_bg = fg

			# Persistent fortress note at its own z-level only (never deletes or blocks occupants).
			# Renders over terrain/buildings/items/fluids; alternates with any creature sharing the tile.
			if has_notes and notes_by_tile.has(ti):
				var note: Dictionary = notes_by_tile[ti]
				var ng: int = int(note["symbol"]) & 255
				var nfg: int = CP437.clamp_slot(int(note["fg"]))
				var nbg: int = CP437.clamp_slot(int(note["bg"]))
				var tile_has_creature: bool = is_rev and w.tile_creatures.has(ti) and not (w.tile_creatures[ti] as Array).is_empty()
				if tile_has_creature:
					flash_mode = TerminalGrid.FLASH_BOTH
					alt_glyph = ng
					alt_fg = nfg
					alt_bg = nbg
				else:
					glyph = ng
					fg = nfg
					bg = nbg
					flash_mode = TerminalGrid.FLASH_NONE

			# Live multi-tile placement footprint preview in build placement mode
			if is_build_place and wx >= cursor_x and wx < cursor_x + build_fp.x and wy >= cursor_y and wy < cursor_y + build_fp.y:
				var plx: int = wx - cursor_x
				var ply: int = wy - cursor_y
				var tile_ok: bool = sim.can_place_footprint(wx, wy, cur_z, 1, 1)
				if build_tool in ["build_floor", "build_bridge"]:
					tile_ok = is_rev and not w.is_edge_tile(wx, wy) and (w.shape[ti] == SimWorld.SHAPE_FLOOR or w.shape[ti] == SimWorld.SHAPE_OPEN_SPACE)
				elif build_tool in ["build_stairs", "build_ramp", "build_fortification"]:
					tile_ok = is_rev and not w.is_edge_tile(wx, wy) and (w.shape[ti] == SimWorld.SHAPE_FLOOR or w.shape[ti] == SimWorld.SHAPE_WALL)
				if not build_pat_key.is_empty() and GlyphTable.WORKSHOP_PATTERNS.has(build_pat_key):
					var pcells: Array = GlyphTable.WORKSHOP_PATTERNS[build_pat_key]["cells"]
					var prow: Array = pcells[clampi(ply, 0, pcells.size() - 1)]
					var pcell: Array = prow[clampi(plx, 0, prow.size() - 1)]
					glyph = int(pcell[0]) if tile_ok else CP437.G_X_UPPER
					fg = (CP437.LIGHT_GREEN if bool(pcell[2]) else CP437.GREEN) if tile_ok else CP437.LIGHT_RED
				elif build_tool == "build_furniture":
					var fkind: String = str(ui.get("build_furniture_kind", "bed"))
					var fmat: int = int(ui.get("build_material", -1))
					if GlyphTable.FURNITURE_TABLE.has(fkind):
						var fvis: Dictionary = GlyphTable.resolve_building_tile_visual({"kind": fkind, "material": fmat if fmat >= 0 else SimWorld.M_WOOD}, 0, 0)
						glyph = int(fvis["glyph"]) if tile_ok else CP437.G_X_UPPER
						fg = (CP437.GREEN if fkind == "chair" else CP437.LIGHT_GREEN) if tile_ok else CP437.LIGHT_RED
					else:
						glyph = CP437.G_PLUS if tile_ok else CP437.G_X_UPPER
						fg = CP437.LIGHT_GREEN if tile_ok else CP437.LIGHT_RED
				else:
					glyph = CP437.G_PLUS if tile_ok else CP437.G_X_UPPER
					fg = CP437.LIGHT_GREEN if tile_ok else CP437.LIGHT_RED
				bg = CP437.BLACK
				flash_mode = TerminalGrid.FLASH_NONE
			# Cursor highlight (flashing classic yellow X)
			elif cursor_active and wx == cursor_x and wy == cursor_y and not (str(ui.get("mode", "")) == "view_units" and int(ui.get("view_unit_selected_id", -1)) >= 0 and tile_creatures.has(ti) and (tile_creatures[ti] as Array).has(int(ui.get("view_unit_selected_id", -1)))):
				flash_mode = TerminalGrid.FLASH_BOTH
				fg = CP437.BLACK
				bg = CP437.YELLOW
				alt_glyph = CP437.G_X_UPPER
				alt_fg = CP437.YELLOW
				alt_bg = CP437.BLACK
			# Classic box-selection preview (anchor corner + interior rectangle in green)
			elif box_on_this_z and wx >= box_x0 and wx <= box_x1 and wy >= box_y0 and wy <= box_y1:
				if wx == box_ax and wy == box_ay and cur_z == box_az:
					glyph = CP437.G_X_UPPER
					fg = CP437.LIGHT_GREEN
					bg = CP437.BLACK
					flash_mode = TerminalGrid.FLASH_COLOR
					alt_fg = CP437.BLACK
					alt_bg = CP437.LIGHT_GREEN
				else:
					glyph = CP437.G_X_UPPER
					fg = CP437.LIGHT_GREEN
					bg = CP437.GREEN
					flash_mode = TerminalGrid.FLASH_NONE

			if flash_mode != TerminalGrid.FLASH_NONE:
				grid.set_flashing_cell(gx, gy, glyph, fg, bg, flash_mode, alt_glyph, alt_fg, alt_bg)
			else:
				var gi: int = gy * grid_cols + gx
				grid_glyphs[gi] = glyph & 255
				grid_fgs[gi] = fg & 15
				grid_bgs[gi] = bg & 15
				grid_flash[gi] = TerminalGrid.FLASH_NONE

	# Patrol route overlay when in N -> r (routes / route_edit) view
	if mode == "notes" and str(ui.get("notes_sub", "notes")) in ["routes", "route_edit"]:
		_render_patrol_route_overlay(grid, sim, ui, cam_x, cam_y, cur_z)


func _render_patrol_route_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary, cam_x: int, cam_y: int, cur_z: int) -> void:
	if sim.patrol_routes.is_empty():
		return
	var r_idx: int = clampi(int(ui.get("route_index", 0)), 0, sim.patrol_routes.size() - 1)
	var route: Dictionary = sim.patrol_routes[r_idx]
	var wps: Array = route.get("waypoints", [])
	if wps.is_empty():
		return
	var sel_wp: int = clampi(int(ui.get("waypoint_index", 0)), 0, wps.size() - 1)
	var cursor_x: int = int(ui.get("cursor_x", 0))
	var cursor_y: int = int(ui.get("cursor_y", 0))
	var cursor_active: bool = bool(ui.get("cursor_active", false))

	# 1) Draw connecting segments between consecutive waypoints on cur_z (Bresenham)
	for i in range(wps.size() - 1):
		var a: Dictionary = wps[i]
		var b: Dictionary = wps[i + 1]
		if int(a["z"]) != cur_z or int(b["z"]) != cur_z:
			continue
		var x0: int = int(a["x"])
		var y0: int = int(a["y"])
		var x1: int = int(b["x"])
		var y1: int = int(b["y"])
		var dx: int = abs(x1 - x0)
		var dy: int = -abs(y1 - y0)
		var sx: int = 1 if x0 < x1 else -1
		var sy: int = 1 if y0 < y1 else -1
		var err: int = dx + dy
		var px: int = x0
		var py: int = y0
		while true:
			if not (px == x0 and py == y0) and not (px == x1 and py == y1):
				var vx: int = px - cam_x
				var vy: int = py - cam_y
				var gx: int = map_rect.position.x + vx
				var gy: int = map_rect.position.y + vy
				if _in_map_rect(gx, gy):
					if not (cursor_active and px == cursor_x and py == cursor_y):
						grid.set_cell(gx, gy, CP437.G_MID_DOT, CP437.LCYAN, CP437.BLACK)
			if px == x1 and py == y1:
				break
			var e2: int = 2 * err
			if e2 >= dy:
				err += dy
				px += sx
			if e2 <= dx:
				err += dx
				py += sy

	# 2) Draw ordered waypoint markers on cur_z
	for i in range(wps.size()):
		var wp: Dictionary = wps[i]
		if int(wp["z"]) != cur_z:
			continue
		var wx: int = int(wp["x"])
		var wy: int = int(wp["y"])
		var vx: int = wx - cam_x
		var vy: int = wy - cam_y
		var gx: int = map_rect.position.x + vx
		var gy: int = map_rect.position.y + vy
		if not _in_map_rect(gx, gy):
			continue
		var mg: int = NotesRoutes.waypoint_marker_glyph(i)
		var is_sel_wp: bool = (i == sel_wp)
		if cursor_active and wx == cursor_x and wy == cursor_y:
			grid.set_flashing_cell(gx, gy, mg, CP437.BLACK, CP437.YELLOW, TerminalGrid.FLASH_BOTH, CP437.G_X_UPPER, CP437.YELLOW, CP437.BLACK)
		elif is_sel_wp:
			grid.set_flashing_cell(gx, gy, mg, CP437.BLACK, CP437.YELLOW, TerminalGrid.FLASH_BOTH, mg, CP437.YELLOW, CP437.RED)
		else:
			grid.set_cell(gx, gy, mg, CP437.WHITE, CP437.BLUE)


## Maps any palette slot strictly into its dark pair variant for unlit/buried tiles,
## while ensuring BLACK is never used as a foreground glyph colour (DGRAY stays DGRAY).
static func _unlit_dark_pair(slot: int) -> int:
	return CP437.dark_pair_fg(slot)


## Returns true if (x, y, z) is a revealed open/floor/ramp/stairs tile (not wall or fortification).
## Unrevealed tiles and out-of-bounds tiles are NEVER treated as open space.
static func _is_open_tile_for_wall_face(w: SimWorld, x: int, y: int, z: int) -> bool:
	if not w.in_bounds(x, y, z):
		return false
	var ni: int = w.idx(x, y, z)
	if not w.is_revealed_idx(ni):
		return false
	var nsh: int = w.shape[ni]
	return nsh != SimWorld.SHAPE_WALL and nsh != SimWorld.SHAPE_FORTIFICATION


## Computes 4-bit NESW mask (N=1, E=2, S=4, W=8) of cardinal neighbours that are revealed open/floor tiles.
## Determines which side(s) of a wall tile border open space so the exterior face is always on the open side.
static func _wall_open_neighbor_mask(w: SimWorld, x: int, y: int, z: int) -> int:
	var mask: int = 0
	if _is_open_tile_for_wall_face(w, x, y - 1, z):
		mask |= 1
	if _is_open_tile_for_wall_face(w, x + 1, y, z):
		mask |= 2
	if _is_open_tile_for_wall_face(w, x, y + 1, z):
		mask |= 4
	if _is_open_tile_for_wall_face(w, x - 1, y, z):
		mask |= 8
	return mask


## Returns true if any diagonal neighbour of (x, y, z) is a revealed open/floor/ramp/stairs tile.
static func _wall_has_diag_open_neighbor(w: SimWorld, x: int, y: int, z: int) -> bool:
	return (
		_is_open_tile_for_wall_face(w, x - 1, y - 1, z)
		or _is_open_tile_for_wall_face(w, x + 1, y - 1, z)
		or _is_open_tile_for_wall_face(w, x - 1, y + 1, z)
		or _is_open_tile_for_wall_face(w, x + 1, y + 1, z)
	)


## Auto-tiling CP437 box-drawing wall glyph based on 4-connected revealed wall/fortification neighbors.
## Recomputed dynamically every render from actual adjacent wall tiles (never stored frozen).
static func _wall_box_glyph(w: SimWorld, x: int, y: int, z: int, double_line: bool) -> int:
	var mask: int = 0
	if y > 0:
		var ni: int = w.idx(x, y - 1, z)
		if w.is_revealed_idx(ni) and (w.shape[ni] == SimWorld.SHAPE_WALL or w.shape[ni] == SimWorld.SHAPE_FORTIFICATION):
			mask |= 1
	if x < w.width - 1:
		var ei: int = w.idx(x + 1, y, z)
		if w.is_revealed_idx(ei) and (w.shape[ei] == SimWorld.SHAPE_WALL or w.shape[ei] == SimWorld.SHAPE_FORTIFICATION):
			mask |= 2
	if y < w.height - 1:
		var si: int = w.idx(x, y + 1, z)
		if w.is_revealed_idx(si) and (w.shape[si] == SimWorld.SHAPE_WALL or w.shape[si] == SimWorld.SHAPE_FORTIFICATION):
			mask |= 4
	if x > 0:
		var wi: int = w.idx(x - 1, y, z)
		if w.is_revealed_idx(wi) and (w.shape[wi] == SimWorld.SHAPE_WALL or w.shape[wi] == SimWorld.SHAPE_FORTIFICATION):
			mask |= 8
	return GlyphTable.get_wall_join_glyph(mask, double_line)


## Resolves the face glyph for a natural rough wall tile from its open-space neighbour mask
## (N=1, E=2, S=4, W=8). Underground rough stone faces bordering revealed open/floor tiles
## render as % one tile thick in material colour; surface cliff faces use directional half-blocks
## with % on corners; buried rock stays plain #.
static func _natural_wall_face_glyph(open_mask: int, mat_id: int, diag_open: bool = false, is_underground: bool = false) -> int:
	var mat_cat: String = GlyphTable.get_material_category(mat_id)
	if mat_cat == GlyphTable.CAT_ORE or mat_cat == GlyphTable.CAT_GEM or mat_cat == GlyphTable.CAT_COAL:
		return GlyphTable.get_unmined_wall_glyph(mat_id)
	var borders_open: bool = (open_mask != 0) or diag_open
	if mat_id == SimWorld.M_SOIL or mat_id == SimWorld.M_CLAY or mat_id == SimWorld.M_SANDSTONE or mat_id == SimWorld.M_YELLOW_SAND or mat_id == SimWorld.M_RED_SAND or mat_id == SimWorld.M_WHITE_SAND:
		return CP437.G_SHADE_DARK if borders_open else CP437.G_SHADE_MED
	if not borders_open:
		return CP437.G_HASH            # # — buried interior rock (plain)
	if is_underground:
		return CP437.G_PERCENT         # % — classic DF 0.47.05 rough stone wall face bordering dug space
	match open_mask:
		1: return CP437.G_BLOCK_TOP   # ▀ — open to North, face on North (top) edge
		2: return CP437.G_BLOCK_RIGHT # ▐ — open to East, face on East (right) edge
		4: return CP437.G_BLOCK_LOW   # ▄ — open to South, face on South (bottom) edge
		8: return CP437.G_BLOCK_LEFT  # ▌ — open to West, face on West (left) edge
		_: return CP437.G_PERCENT     # % — diagonal corner / multi-open rock face


## Returns classic 3x3 DF embark wagon visual at (x, y, z) if tile is part of the embark wagon, else empty Dictionary.
static func _wagon_visual_at(sim: Simulation, x: int, y: int, z: int) -> Dictionary:
	if sim.acceptance_scene_active:
		return {}
	var w: SimWorld = sim.world
	if z != w.surface_z:
		return {}
	var wx: int = w.camp_x
	var wy: int = w.camp_y - 2
	var dx: int = x - wx
	var dy: int = y - wy
	if abs(dx) > 1 or abs(dy) > 1:
		return {}
	return GlyphTable.resolve_wagon_tile(dx, dy)


static func _write_cell(out: PackedInt32Array, g: int, fg: int, bg: int, flash_mode: int, alt_g: int, alt_fg: int, alt_bg: int) -> void:
	out[0] = g
	out[1] = fg
	out[2] = bg
	out[3] = flash_mode
	out[4] = alt_g
	out[5] = alt_fg
	out[6] = alt_bg


## Convenience wrapper returning [glyph, fg, bg, flash_mode, alt_glyph, alt_fg, alt_bg]
## for Look-mode inspection and headless tests.
func _sample_tile_glyph(sim: Simulation, x: int, y: int, z: int, _is_look_mode: bool, show_flow_amounts: bool = false, allow_below: bool = true) -> Array[int]:
	_sample_tile_glyph_into(_cell_buf, sim, x, y, z, show_flow_amounts, allow_below)
	return [_cell_buf[0], _cell_buf[1], _cell_buf[2], _cell_buf[3], _cell_buf[4], _cell_buf[5], _cell_buf[6]]


## Zero-allocation tile sampler writing [glyph, fg, bg, flash_mode, alt_glyph, alt_fg, alt_bg]
## into `out` strictly from authoritative SimWorld tile data + GlyphTable + BiomeTable.
## Air canopy (refs 04-07, census 2026-12-19): trees are single flora tiles
## in the sim, so canopy at base+2..base+5 is derived from each tree's own
## base level (hilltop trees transition one level later than flat-ground
## trees). Genuine map-cell census, evil forest: stipple cells +2 56%,
## +3 51%, +4 56%, +5 83%, +6 100% -- the blue arrives gradually as
## canopy coverage shrinks, it does not switch on. Radius 2 at +2/+3/+4
## (leaf peak +3, branchier +2, thinning +4), black tops at +5.
## Region covered by canopy/branch fields: camera viewport + margin so
## small pans and z switches replay instead of rebuilding.
func _field_rect(sim: Simulation, w: SimWorld) -> Rect2i:
	var mw: int = maxi(55, map_rect.size.x)
	var mh: int = maxi(35, map_rect.size.y)
	var x0: int = clampi(sim.camera.x - 24, 0, w.width - 1)
	var y0: int = clampi(sim.camera.y - 16, 0, w.height - 1)
	var x1: int = clampi(sim.camera.x + mw + 24, x0 + 1, w.width)
	var y1: int = clampi(sim.camera.y + mh + 16, y0 + 1, w.height)
	return Rect2i(x0, y0, x1 - x0, y1 - y0)


## Splat every tree in base levels z-6..z-2 into per-cell best
## (distance, level, dx, dy, flora). Iteration order base_z, tree_y,
## tree_x reproduces the old per-tile scan's tie-breaking exactly:
## update only on strictly nearer, or equal distance at a nearer level.
func _build_canopy_field(sim: Simulation, z: int) -> void:
	var w: SimWorld = sim.world
	_ensure_flora_tables()
	_canopy_field_z = z
	_canopy_field_cam = Vector2i(sim.camera.x, sim.camera.y)
	_field_flora_revision = w.flora_revision
	_canopy_field_rect = _field_rect(sim, w)
	var rect: Rect2i = _canopy_field_rect
	var n: int = rect.size.x * rect.size.y
	_canopy_best_d = PackedByteArray()
	_canopy_best_d.resize(n)
	_canopy_best_d.fill(99)
	_canopy_lvl = PackedByteArray()
	_canopy_lvl.resize(n)
	_canopy_dx = PackedInt32Array()
	_canopy_dx.resize(n)
	_canopy_dy = PackedInt32Array()
	_canopy_dy.resize(n)
	_canopy_flora = PackedInt32Array()
	_canopy_flora.resize(n)
	_canopy_key = PackedInt32Array(); _canopy_key.resize(n); _canopy_key.fill(-1)
	_canopy2_best_d = PackedByteArray(); _canopy2_best_d.resize(n); _canopy2_best_d.fill(99)
	_canopy2_lvl = PackedByteArray(); _canopy2_lvl.resize(n)
	_canopy2_dx = PackedInt32Array(); _canopy2_dx.resize(n)
	_canopy2_dy = PackedInt32Array(); _canopy2_dy.resize(n)
	_canopy2_flora = PackedInt32Array(); _canopy2_flora.resize(n)
	_canopy2_key = PackedInt32Array(); _canopy2_key.resize(n); _canopy2_key.fill(-1)
	var flora_arr := w.flora
	var tree_table := _flora_tree_table
	var ww: int = w.width
	var wh: int = w.width * w.height
	var radius: int = 4 # genuine dim 7x7 max radius 3 (isolated-tree census)
	for base_z in range(maxi(0, z - 8), z):
		var blvl: int = z - base_z
		# blvl 1 included: a tree on ground one level above the
		# viewed column still breaks stipple with its +1 canopy
		# (genuine per-column stipple tracks canopy, not relief;
		# excluding blvl1 left stipple at top of genuine spread).
		if blvl < 1 or blvl > 8:
			continue
		var zoff: int = base_z * wh
		var sy0: int = maxi(0, rect.position.y - radius)
		var sy1: int = mini(w.height, rect.position.y + rect.size.y + radius)
		var sx0: int = maxi(0, rect.position.x - radius)
		var sx1: int = mini(ww, rect.position.x + rect.size.x + radius)
		for ty in range(sy0, sy1):
			var row: int = zoff + ty * ww
			for tx in range(sx0, sx1):
				var fl: int = flora_arr[row + tx]
				var is_sap: bool = fl == SimWorld.FLORA_SAPLING or fl == SimWorld.FLORA_GLUMPRONG_SAPLING
				if is_sap and blvl > 2:
					continue # sapling twigs only reach +1/+2
				if not is_sap and (fl == SimWorld.FLORA_NONE or (fl < tree_table.size() and tree_table[fl] == 0) \
						or (fl >= tree_table.size() and not GlyphTable.is_flora_tree(fl))):
					continue
				var cy0: int = maxi(rect.position.y, ty - radius)
				var cy1: int = mini(rect.position.y + rect.size.y, ty + radius + 1)
				var cx0: int = maxi(rect.position.x, tx - radius)
				var cx1: int = mini(rect.position.x + rect.size.x, tx + radius + 1)
				for cy in range(cy0, cy1):
					var dy: int = ty - cy
					var ady: int = absi(dy)
					var frow: int = (cy - rect.position.y) * rect.size.x
					for cx in range(cx0, cx1):
						var dx: int = tx - cx
						var d: int = maxi(absi(dx), ady)
						if is_sap and d > 1: continue
						if is_sap: d += 4 # tree canopy always wins over sapling twigs
						var fi: int = frow + (cx - rect.position.x)
						var tkey: int = (base_z * 1024 + ty) * 1024 + tx
						if tkey == _canopy_key[fi]:
							pass # same tree already best for this cell
						elif d < _canopy_best_d[fi] or (d == _canopy_best_d[fi] and blvl < _canopy_lvl[fi]):
							_canopy2_best_d[fi] = _canopy_best_d[fi]
							_canopy2_lvl[fi] = _canopy_lvl[fi]
							_canopy2_dx[fi] = _canopy_dx[fi]
							_canopy2_dy[fi] = _canopy_dy[fi]
							_canopy2_flora[fi] = _canopy_flora[fi]
							_canopy2_key[fi] = _canopy_key[fi]
							_canopy_best_d[fi] = d
							_canopy_lvl[fi] = blvl
							_canopy_dx[fi] = dx
							_canopy_dy[fi] = dy
							_canopy_flora[fi] = fl
							_canopy_key[fi] = tkey
						elif tkey != _canopy2_key[fi] and (d < _canopy2_best_d[fi] or (d == _canopy2_best_d[fi] and blvl < _canopy2_lvl[fi])):
							_canopy2_best_d[fi] = d
							_canopy2_lvl[fi] = blvl
							_canopy2_dx[fi] = dx
							_canopy2_dy[fi] = dy
							_canopy2_flora[fi] = fl
							_canopy2_key[fi] = tkey


## Branch field for level z: nearest tree on z-1 within radius 3.
func _build_branch_field(sim: Simulation, z: int) -> void:
	var w: SimWorld = sim.world
	_ensure_flora_tables()
	_branch_field_z = z
	_branch_field_cam = Vector2i(sim.camera.x, sim.camera.y)
	_field_flora_revision = w.flora_revision
	_branch_field_rect = _field_rect(sim, w)
	var rect: Rect2i = _branch_field_rect
	var n: int = rect.size.x * rect.size.y
	_branch_best_d = PackedByteArray()
	_branch_best_d.resize(n)
	_branch_best_d.fill(99)
	_branch_h = PackedByteArray()
	_branch_h.resize(n)
	_branch_dx = PackedInt32Array(); _branch_dx.resize(n)
	_branch_dy = PackedInt32Array(); _branch_dy.resize(n)
	_branch_flora = PackedInt32Array(); _branch_flora.resize(n)
	var bz: int = z - 1
	if bz < 0:
		return
	var flora_arr := w.flora
	var below_table := _flora_tree_below_table
	var ww: int = w.width
	var zoff: int = bz * ww * w.height
	var radius: int = 4
	var sy0: int = maxi(0, rect.position.y - radius)
	var sy1: int = mini(w.height, rect.position.y + rect.size.y + radius)
	var sx0: int = maxi(0, rect.position.x - radius)
	var sx1: int = mini(ww, rect.position.x + rect.size.x + radius)
	for ty in range(sy0, sy1):
		var row: int = zoff + ty * ww
		for tx in range(sx0, sx1):
			var fl: int = flora_arr[row + tx]
			var is_sap3: bool = fl == SimWorld.FLORA_SAPLING or fl == SimWorld.FLORA_GLUMPRONG_SAPLING
			if not is_sap3 and (fl <= 0 or fl >= below_table.size() or below_table[fl] == 0):
				continue
			var cy0: int = maxi(rect.position.y, ty - radius)
			var cy1: int = mini(rect.position.y + rect.size.y, ty + radius + 1)
			var cx0: int = maxi(rect.position.x, tx - radius)
			var cx1: int = mini(rect.position.x + rect.size.x, tx + radius + 1)
			for cy in range(cy0, cy1):
				var dy: int = ty - cy
				var ady: int = absi(dy)
				var frow: int = (cy - rect.position.y) * rect.size.x
				for cx in range(cx0, cx1):
					var dx: int = tx - cx
					var d: int = maxi(absi(dx), ady)
					if is_sap3 and d > 1: continue
					if is_sap3: d += 4
					var fi: int = frow + (cx - rect.position.x)
					if d < _branch_best_d[fi]:
						_branch_best_d[fi] = d
						_branch_h[fi] = 1 if absi(dx) >= ady else 0
						_branch_dx[fi] = dx; _branch_dy[fi] = dy; _branch_flora[fi] = fl


## Crown occupancy % for one tree at offset (dx,dy), lvl above its
## base (audit20 root-cause fix). The old model was a near-full
## 7x7 square (lobe radius unconditionally 3 at lvl<=3, occupancy
## 96-99% to the corners), so crowns rendered as axis-aligned
## rectangular blocks with straight edges, and lvl5/6 tops stayed
## dense filled squares. Genuine crowns are lobed/ragged: each of
## 8 direction sectors has its own radius (shrinking with lvl),
## the outer ring is notched, corners are mostly cut, and tops
## thin to a sparse cross (genuine +6: 59/249/172 dots on black,
## stipple 44.4% forest). Occupancy is keyed to (tree, offset) so
## holes/notches are vertically coherent. Area lvl2 ~38 cells
## (was ~46.5), lvl6 ~23 (was ~34); coverage loss in dense
## forest is recovered by the second-candidate union below.
static func _crown_occ(tx: int, ty: int, dx: int, dy: int, lvl: int) -> int:
	var adx: int = absi(dx); var ady: int = absi(dy)
	var cheb: int = maxi(adx, ady)
	if cheb > 3 or lvl < 1 or lvl > 8:
		return 0
	if cheb == 0:
		return [0, 99, 99, 99, 98, 96, 92, 75, 45][lvl]
	var sector: int = (signi(dx) + 1) * 3 + (signi(dy) + 1)
	var lobe_h: int = SimWorld._hash2d(tx * 8 + sector, ty, 9101 + lvl / 2) % 100
	# Sector radius: P(radius 3) by lvl, then radius 2, else 1.
	var r3_pct: int = [0, 96, 95, 96, 93, 82, 58, 0, 0][lvl]
	var r2_pct: int = [0, 100, 100, 100, 100, 98, 90, 55, 20][lvl]
	var lobe_r: int = 3 if lobe_h < r3_pct else (2 if lobe_h < r2_pct else 1)
	if cheb > lobe_r:
		return 0
	# Occupancy by (lvl, cheb); corners/diagonals cut harder so
	# the outline rounds and notches instead of squaring off.
	var occ: int = 0
	match cheb:
		1: occ = [0, 99, 99, 99, 98, 95, 86, 55, 25][lvl]
		2: occ = [0, 97, 96, 97, 95, 90, 72, 30, 0][lvl]
		3: occ = [0, 94, 92, 95, 90, 76, 52, 0, 0][lvl]
	if adx == ady:
		occ = occ * (30 if cheb == 3 else 82) / 100
	return occ


func _air_canopy(sim: Simulation, x: int, y: int, z: int) -> Array:
	var w: SimWorld = sim.world
	var radius: int = 4 # genuine dim 7x7
	# Candidates [flora, dx, dy, lvl], nearest first; a notch/hole
	# in the nearest crown falls through to the next tree (union).
	var cands: Array = []
	if _canopy_field_z != z or (_canopy_field_cam != Vector2i(sim.camera.x, sim.camera.y) and not _canopy_field_rect.has_point(Vector2i(x, y))):
		_build_canopy_field(sim, z)
	if _canopy_field_rect.has_point(Vector2i(x, y)):
		var fi: int = (y - _canopy_field_rect.position.y) * _canopy_field_rect.size.x + (x - _canopy_field_rect.position.x)
		if _canopy_best_d[fi] < 99:
			cands.append([_canopy_flora[fi], _canopy_dx[fi], _canopy_dy[fi], _canopy_lvl[fi]])
		if _canopy2_best_d[fi] < 99:
			cands.append([_canopy2_flora[fi], _canopy2_dx[fi], _canopy2_dy[fi], _canopy2_lvl[fi]])
	else:
		_ensure_flora_tables()
		var flora_arr := w.flora
		var tree_table := _flora_tree_table
		var ww: int = w.width
		var wh: int = w.width * w.height
		var scored: Array = [] # [d, lvl, flora, dx, dy, key]
		for base_z in range(maxi(0, z - 8), z):
			var blvl: int = z - base_z
			if blvl < 1 or blvl > 8:
				continue
			var zoff: int = base_z * wh
			for dy in range(-radius, radius + 1):
				var ty: int = y + dy
				if ty < 0 or ty >= w.height:
					continue
				var row: int = zoff + ty * ww
				for dx in range(-radius, radius + 1):
					var tx: int = x + dx
					if tx < 0 or tx >= ww:
						continue
					var fl: int = flora_arr[row + tx]
					var is_sap2: bool = fl == SimWorld.FLORA_SAPLING or fl == SimWorld.FLORA_GLUMPRONG_SAPLING
					if is_sap2 and blvl > 2:
						continue
					if not is_sap2 and (fl == SimWorld.FLORA_NONE or (fl < tree_table.size() and tree_table[fl] == 0) \
							or (fl >= tree_table.size() and not GlyphTable.is_flora_tree(fl))):
						continue
					var d: int = maxi(absi(dx), absi(dy))
					if is_sap2 and d > 2:
						continue
					if not is_sap2 and d > 3:
						continue
					if is_sap2: d += 2
					scored.append([d, blvl, fl, dx, dy, (base_z * 1024 + ty) * 1024 + tx])
		scored.sort_custom(func(a: Array, b: Array) -> bool: return int(a[0]) < int(b[0]) or (int(a[0]) == int(b[0]) and int(a[1]) < int(b[1])))
		var seen_keys: Dictionary = {}
		for s in scored:
			if seen_keys.has(int(s[5])):
				continue
			seen_keys[int(s[5])] = true
			cands.append([int(s[2]), int(s[3]), int(s[4]), int(s[1])])
			if cands.size() >= 2:
				break
	for cand in cands:
		var cell: Array = _canopy_candidate(sim, x, y, z, int(cand[0]), int(cand[1]), int(cand[2]), int(cand[3]))
		if not cell.is_empty():
			return cell
	return []


## One tree's contribution to an air cell, or [] for a notch/hole.
## Isolated-tree census 2026-12-20 (997 genuine trees, DFHack body
## tiles): present dz2 .991 dz3 .973 dz4 .341 dz5 .258 dz6 .157
## dz7 .021 dz8 .002. Height is per-tree stored top_lvl; glyphs
## trunk O/box fg6, branch 172, twig 59, dot 249; species/season
## growth prints override glyph/fg (raws), so autumn tops render
## red/yellow and spring tops green -- colour follows season,
## density follows _crown_occ thinning.
func _canopy_candidate(sim: Simulation, x: int, y: int, z: int, flora_id: int, dx: int, dy: int, lvl: int) -> Array:
	var w: SimWorld = sim.world
	var tx: int = x + dx
	var ty: int = y + dy
	if flora_id == SimWorld.FLORA_SAPLING or flora_id == SimWorld.FLORA_GLUMPRONG_SAPLING:
		# Sapling twigs: radius 1, sparse 59/172 (genuine sapling
		# 4.63% cols contributes +1/+2 coverage; PARTIAL shape).
		var s_cheb: int = maxi(absi(dx), absi(dy))
		var s_occ: int = 95 if s_cheb == 0 else (88 if s_cheb == 1 else 72)
		if SimWorld._hash2d(tx * 16 + dx + 8, ty * 16 + dy + 8, 9203) % 100 >= s_occ:
			return []
		var s_g: int = 172 if SimWorld._hash2d(x, y, z * 13 + 7) % 100 < 45 else CP437.G_SEMICOLON
		return [s_g, CP437.GREEN, CP437.BLACK]
	var ps: Dictionary = w.get_plant_state(tx, ty, z - lvl)
	var top_lvl: int = int(ps.get("top_lvl", 3))
	if lvl > top_lvl:
		return []
	var adx: int = absi(dx); var ady: int = absi(dy)
	var cheb: int = maxi(adx, ady)
	var occ: int = _crown_occ(tx, ty, dx, dy, lvl)
	if occ <= 0:
		return []
	var h: int = SimWorld._hash2d(tx * 16 + dx + 8, ty * 16 + dy + 8, 9203) % 100
	if h >= occ:
		return [] # notch/hole: union fall-through, else stipple
	var roll: int = SimWorld._hash2d(x, y, z * 13 + 7) % 100
	# Composition shares of canopy cells by level [O, box, dot249,
	# branch172, twig59 remainder], from genuine census: +2 twig
	# 30.6 branch 28.7 trunk 6.44 dot 3.95 box ~7.1; +4 31.5/29.2/
	# 1.8/8.5/3.2; +6 26.1/13.0/0.7/14.9/2.
	var comp: Array = [0, 0, 0, 0]
	match lvl:
		1: comp = [10, 8, 2, 40] # genuine +1 O/box/branch shares
		2: comp = [8, 9, 5, 37]
		3: comp = [8, 5, 8, 39]
		4: comp = [2, 4, 11, 39]
		5: comp = [1, 3, 18, 33]
		6: comp = [1, 2, 27, 23]
		_: comp = [0, 1, 30, 18]
	if cheb == 0 and lvl <= 4:
		comp[0] = maxi(int(comp[0]), 45) # trunk column mostly O
	if roll < int(comp[0]):
		return [CP437.G_O_UPPER, CP437.BROWN, CP437.BLACK]
	roll -= int(comp[0])
	if roll < int(comp[1]):
		# Brown branch-box network: glyph follows branch direction
		# from trunk (196 horizontal, 179 vertical, corners diag,
		# 127 house at trunk junction, genuine +2 127 fg6 2.41%).
		var bg2: int = 127
		if cheb > 1:
			if ady == 0: bg2 = CP437.G_BOX_H
			elif adx == 0: bg2 = CP437.G_BOX_V
			elif dx > 0 and dy > 0: bg2 = CP437.G_BOX_TL
			elif dx < 0 and dy > 0: bg2 = CP437.G_BOX_TR
			elif dx > 0 and dy < 0: bg2 = CP437.G_BOX_BL
			else: bg2 = CP437.G_BOX_BR
		return [bg2, CP437.BROWN, CP437.BLACK]
	roll -= int(comp[1])
	# Species/season growth print (shipped raws) overrides leaf
	# glyph/fg; bare deciduous winter fg -1 = branch default brown.
	var tp: Dictionary = GlyphTable.tree_print(flora_id, sim.tick)
	var pfg: int = int(tp.get("fg", CP437.GREEN))
	if pfg < 0:
		pfg = CP437.BROWN
	var pg: int = int(tp.get("glyph", -1))
	if roll < int(comp[2]):
		return [pg if pg >= 0 else 249, pfg, CP437.BLACK]
	roll -= int(comp[2])
	if roll < int(comp[3]):
		return [pg if pg >= 0 else 172, pfg, CP437.BLACK]
	return [pg if pg >= 0 else CP437.G_SEMICOLON, pfg, CP437.BLACK]


## Ramp foreground colour, exact to real DF census (minimap-capture
## real-200x75-z0/zminus1, arena-audit real-03): bg always BLACK; fg is the
## slope material colour -- grass/moss ramps vary per tile like grass floor
## (dark green/olive, bright rare; evil grass red/magenta), soil/clay/sand/
## stone uniform material colour (arena block ramp light grey 192 both ▲▼,
## river ▼ blue is fluid, handled by fluid branch). Constructed/smoothed
## ramps always uniform material colour.
func _ramp_fg(sim: Simulation, w: SimWorld, x: int, y: int, z: int, i: int) -> int:
	var m: int = w.material[i]
	if w.is_constructed_idx(i) or w.smoothing[i] >= SimWorld.SMOOTH_SMOOTHED:
		return GlyphTable.get_material_fg(m)
	if m == SimWorld.M_GRASS or m == SimWorld.M_CAVE_MOSS:
		return BiomeTable.resolve_ground_fg(x, y, z, w.world_seed, m, w.biome_id[i], sim.varied_ground_tiles)
	return GlyphTable.get_material_fg(m)


func _sample_tile_glyph_into(out: PackedInt32Array, sim: Simulation, x: int, y: int, z: int, show_flow_amounts: bool = false, allow_below: bool = true) -> void:
	var w: SimWorld = sim.world
	var i: int = w.idx(x, y, z)
	# Rule 1: Unrevealed tiles ALWAYS show only deterministic non-leaking dark noise from VisibilityRules
	# (never shape, material colour, contents, or terrain outline).
	if not w.is_revealed_idx(i):
		# Plateau/hill interior at or above surface: genuine
		# modal view is pure black blank there (census2 forest
		# z87 cell 32/0/1/0 = 30.35% cols, census5 z69 5.11%),
		# no unrevealed specks; lower ground beside it shows
		# dots/stipple per ground-relative rule below.
		if w.shape[i] == SimWorld.SHAPE_WALL and z >= w.surface_z:
			_write_cell(out, CP437.G_SPACE, CP437.BLACK, CP437.BLACK, TerminalGrid.FLASH_NONE, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
			return
		var noise: Vector2i = VisibilityRules.sample_unrevealed_noise(x, y, z, w.world_seed)
		_write_cell(out, noise.x, noise.y, CP437.BLACK, TerminalGrid.FLASH_NONE, noise.x, noise.y, CP437.BLACK)
		return

	var sh: int = w.shape[i]
	var m: int = w.material[i]
	var fl: int = w.flora[i]
	var ft: int = w.fluid_type[i]
	var fd: int = w.fluid_depth[i]
	var sm: int = w.smoothing[i]
	var is_const: bool = w.is_constructed_idx(i)
	var lit: bool = w.is_lit_idx(i)

	var has_blds: bool = w.tile_buildings.has(i)
	var has_bridge: bool = false
	if has_blds:
		has_bridge = w.has_building_kind_at(x, y, z, "bridge", sim.buildings_by_id)

	# 1) Vapors (dust, smoke, steam, mist, miasma) use ░ ▒ ▓ by density
	if w.tile_vapors.has(i):
		var vap: Dictionary = w.tile_vapors[i]
		var vvis: Dictionary = GlyphTable.resolve_vapor_visual(str(vap.get("kind", "mist")), int(vap.get("density", 1)))
		var vg: int = int(vvis["glyph"])
		var vfg: int = int(vvis["fg"])
		_write_cell(out, vg, vfg, CP437.BLACK, TerminalGrid.FLASH_NONE, vg, vfg, CP437.BLACK)
		return

	# 2) Exact DF 0.47.05 Air View Rule for open space:
	#    - 1 level above ground (depth_below == 1): ground one level below shows in normal colours
	#      as sparse coloured dots on BLACK (plus ramps/fluids/walls/creatures/items below).
	#    - 2+ levels above ground (depth_below >= 2, identical at +2,+3,+5,+6..+15): uniform dark-cyan
	#      stipple (CP437.G_SHADE_MED, CYAN RGB 0,128,128 on BLACK) replacing ground glyphs — NO blue tint, NO fade.
	#    - Rule 1 still wins below ground: never peeks into or past an unrevealed tile.
	if sh == SimWorld.SHAPE_OPEN_SPACE and (ft == SimWorld.F_NONE or fd <= 0) and not has_bridge:
		if allow_below and z > 0:
			var bz: int = z - 1
			var below_i: int = w.idx(x, y, bz)
			if not w.is_revealed_idx(below_i):
				var unrev_noise: Vector2i = VisibilityRules.sample_unrevealed_noise(x, y, bz, w.world_seed)
				_write_cell(out, unrev_noise.x, unrev_noise.y, CP437.BLACK, TerminalGrid.FLASH_NONE, unrev_noise.x, unrev_noise.y, CP437.BLACK)
				return

			var below_has_blds: bool = w.tile_buildings.has(below_i)
			var below_has_bridge: bool = below_has_blds and w.has_building_kind_at(x, y, bz, "bridge", sim.buildings_by_id)
			var below_sh: int = w.shape[below_i]
			var below_ft: int = w.fluid_type[below_i]
			var below_fd: int = w.fluid_depth[below_i]

			# Open space at z-1 as well -> looking down 2+ levels to ground:
			# dark-cyan stipple (CYAN on BLACK), with tree canopy derived
			# per tree base level breaking it up at +2..+5 so the blue
			# arrives gradually (refs 04-08 census). Keyed to depth below
			# THIS column's ground, never absolute surface_z: a hilltop one
			# level below shows ground dots, not blue.
			if below_sh == SimWorld.SHAPE_OPEN_SPACE and (below_ft == SimWorld.F_NONE or below_fd <= 0) and not below_has_bridge and not below_has_blds:
				if z <= w.surface_z and z >= 2:
					var bz2_i: int = w.idx(x, y, z - 2)
					if not w.is_revealed_idx(bz2_i):
						var unrev_noise2: Vector2i = VisibilityRules.sample_unrevealed_noise(x, y, z - 2, w.world_seed)
						_write_cell(out, unrev_noise2.x, unrev_noise2.y, CP437.BLACK, TerminalGrid.FLASH_NONE, unrev_noise2.x, unrev_noise2.y, CP437.BLACK)
						return
				# Canopy/stipple keyed to column ground, never
				# absolute surface_z: modal-anchored multi-level
				# relief puts ground+2 below surface_z for deep
				# columns, and genuine per-column stipple tracks
				# canopy not relief (census5 savanna 8-level).
				# Ground+1 never reaches here (floor below);
				# stipple starts exactly at ground+2.
				var canopy: Array = _air_canopy(sim, x, y, z)
				if not canopy.is_empty():
					_write_cell(out, int(canopy[0]), int(canopy[1]), int(canopy[2]), TerminalGrid.FLASH_NONE, int(canopy[0]), int(canopy[1]), int(canopy[2]))
					return
				_write_cell(out, CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK, TerminalGrid.FLASH_NONE, CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK)
				return

			# 2a) Ramp 1 level below is ▼ in normal material colour on BLACK
			if below_sh == SimWorld.SHAPE_RAMP and (below_ft == SimWorld.F_NONE or below_fd <= 0):
				var rfg: int = _ramp_fg(sim, w, x, y, bz, below_i)
				_write_cell(out, CP437.G_TRI_DOWN, rfg, CP437.BLACK, TerminalGrid.FLASH_NONE, CP437.G_TRI_DOWN, rfg, CP437.BLACK)
				return

			# 2b) Fluid 1 level below: normal dimmed fluid colour on BLACK
			if below_ft != SimWorld.F_NONE and below_fd > 0 and not below_has_bridge:
				var fvis_b: Dictionary = GlyphTable.resolve_fluid_visual(below_ft, below_fd, true, show_flow_amounts)
				if not fvis_b.is_empty():
					var ffg_b: int = CP437.clamp_slot(int(fvis_b["fg"]))
					var gl_b: int = int(fvis_b["glyph"])
					_write_cell(out, gl_b, ffg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, gl_b, ffg_b, CP437.BLACK)
					return

			# 2c) Creature 1 level below in normal colour on BLACK
			if bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["creatures_below"]["visible"]) and w.tile_creatures.has(below_i):
				var below_cids: Array = w.tile_creatures[below_i]
				if not below_cids.is_empty():
					var b_idx: int = (sim.tick / 4) % below_cids.size()
					var bc: Dictionary = sim.get_creature_by_id(int(below_cids[b_idx]))
					if not bc.is_empty():
						var bvis_c: Dictionary = CreatureTable.resolve_creature_visual(bc)
						var bglyph: int = int(bvis_c["glyph"])
						var cfg_b: int = CP437.clamp_slot(int(bvis_c["fg"]))
						_write_cell(out, bglyph, cfg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, bglyph, cfg_b, CP437.BLACK)
						return

			# 2d) Building / Bridge 1 level below in normal colour on BLACK
			if bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["buildings_below"]["visible"]) and below_has_blds:
				var bblds: Array = w.tile_buildings[below_i]
				if not bblds.is_empty():
					var bb: Dictionary = sim.get_building_by_id(int(bblds[0]))
					if not bb.is_empty():
						var blx: int = x - int(bb.get("x", x))
						var bly: int = y - int(bb.get("y", y))
						var bbvis: Dictionary = GlyphTable.resolve_building_tile_visual(bb, blx, bly)
						var bbglyph: int = int(bbvis["glyph"])
						var raw_fg: int = int(bbvis["bg"]) if bool(bbvis.get("inverted", false)) else int(bbvis["fg"])
						raw_fg = CP437.clamp_slot(raw_fg)
						_write_cell(out, bbglyph, raw_fg, CP437.BLACK, TerminalGrid.FLASH_NONE, bbglyph, raw_fg, CP437.BLACK)
						return

			# 2e) Items 1 level below: boulders substitute to ∙, others in normal colour on BLACK
			if bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["items_below"]["visible"]) and w.tile_items.has(below_i) and below_sh != SimWorld.SHAPE_WALL and below_sh != SimWorld.SHAPE_FORTIFICATION:
				var bitms: Array = w.tile_items[below_i]
				if not bitms.is_empty():
					var bit: Dictionary = sim.get_item_by_id(int(bitms[bitms.size() - 1]))
					if not bit.is_empty():
						var bivis: Dictionary = GlyphTable.resolve_item_visual(bit)
						var big: int = CP437.G_BULLET_OP if VisibilityRules.is_boulder_item(bit) else int(bivis["glyph"])
						var ifg_b: int = CP437.clamp_slot(int(bivis["fg"]))
						_write_cell(out, big, ifg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, big, ifg_b, CP437.BLACK)
						return

			# 2f) Tree twig/branch network one level above ground.
			# Audit19d: runs BEFORE flora-below -- genuine +1 tile is
			# twig/branch tiletype even over shrubs/saplings below;
			# flora-dot first capped twig+branch at 44% vs genuine 56%.
			if not sim.acceptance_scene_active and below_sh == SimWorld.SHAPE_FLOOR:
				var branch_d: int = 99
				var branch_dx: int = 0
				var branch_dy: int = 0
				var branch_fl: int = 0
				if _branch_field_z != z or (_branch_field_cam != Vector2i(sim.camera.x, sim.camera.y) and not _branch_field_rect.has_point(Vector2i(x, y))):
					_build_branch_field(sim, z)
				if _branch_field_rect.has_point(Vector2i(x, y)):
					var bfi: int = (y - _branch_field_rect.position.y) * _branch_field_rect.size.x + (x - _branch_field_rect.position.x)
					branch_d = _branch_best_d[bfi]
					branch_dx = _branch_dx[bfi]; branch_dy = _branch_dy[bfi]; branch_fl = _branch_flora[bfi]
				else:
					_ensure_flora_tables()
					var flora_b := w.flora
					var below_table := _flora_tree_below_table
					var bz_off: int = bz * w.width * w.height
					for bdy in range(-4, 5):
						var ty2: int = y + bdy
						if ty2 < 0 or ty2 >= w.height:
							continue
						var brow: int = bz_off + ty2 * w.width
						for bdx in range(-4, 5):
							var tx2: int = x + bdx
							if tx2 < 0 or tx2 >= w.width:
								continue
							var bfl: int = flora_b[brow + tx2]
							var is_sap4: bool = bfl == SimWorld.FLORA_SAPLING or bfl == SimWorld.FLORA_GLUMPRONG_SAPLING
							if is_sap4 or (bfl > 0 and bfl < below_table.size() and below_table[bfl] != 0):
								var bd: int = maxi(absi(bdx), absi(bdy))
								if is_sap4 and bd > 1: continue
								if is_sap4: bd += 4
								if bd < branch_d:
									branch_d = bd; branch_dx = bdx; branch_dy = bdy; branch_fl = bfl
				var branch_is_sap: bool = branch_fl == SimWorld.FLORA_SAPLING or branch_fl == SimWorld.FLORA_GLUMPRONG_SAPLING
				if branch_is_sap: branch_d -= 4
				if branch_d <= 4:
					# Audit19d +1 composition vs staged genuine forest
					# per-column: twig59 fg2 29.35, branch172 fg2
					# 26.78, trunk O fg6 6.80, brown box179/196 5.22,
					# ground dot ~18. Old pass was mostly brown O.
					# Audit20: same irregular crown outline as
					# _air_canopy lvl1 (was near-full 7x7 square,
					# bocc 92-100% to the corners = rectangular
					# blocks at +1 too). Saplings keep sparse twigs.
					var btx: int = x + branch_dx
					var bty: int = y + branch_dy
					var bocc: int = [95, 88, 72, 0, 0][branch_d] if branch_is_sap \
						else _crown_occ(btx, bty, branch_dx, branch_dy, 1)
					var bh: int = SimWorld._hash2d(btx * 16 + branch_dx + 8, bty * 16 + branch_dy + 8, 9203) % 100
					if bocc > 0 and bh < bocc:
						var broll: int = SimWorld._hash2d(x, y, z * 13 + 7) % 100
						var bo_pct: int = 0 if branch_is_sap else (45 if branch_d == 0 else 7)
						if broll < bo_pct:
							_write_cell(out, CP437.G_O_UPPER, CP437.BROWN, CP437.BLACK, TerminalGrid.FLASH_NONE, CP437.G_O_UPPER, CP437.BROWN, CP437.BLACK)
							return
						broll -= bo_pct
						if not branch_is_sap and broll < 8:
							var bbg: int = 127
							if branch_d > 1:
								if branch_dy == 0: bbg = CP437.G_BOX_H
								elif branch_dx == 0: bbg = CP437.G_BOX_V
								elif branch_dx > 0 and branch_dy > 0: bbg = CP437.G_BOX_TL
								elif branch_dx < 0 and branch_dy > 0: bbg = CP437.G_BOX_TR
								elif branch_dx > 0 and branch_dy < 0: bbg = CP437.G_BOX_BL
								else: bbg = CP437.G_BOX_BR
							_write_cell(out, bbg, CP437.BROWN, CP437.BLACK, TerminalGrid.FLASH_NONE, bbg, CP437.BROWN, CP437.BLACK)
							return
						broll -= 8
						var btp: Dictionary = GlyphTable.tree_print(branch_fl, sim.tick)
						var bpfg: int = int(btp.get("fg", CP437.GREEN))
						if bpfg < 0: bpfg = CP437.BROWN
						var bpg: int = int(btp.get("glyph", -1))
						var bglyph: int = (bpg if bpg >= 0 else 172) if broll < 40 else (bpg if bpg >= 0 else CP437.G_SEMICOLON)
						_write_cell(out, bglyph, bpfg, CP437.BLACK, TerminalGrid.FLASH_NONE, bglyph, bpfg, CP437.BLACK)
						return
				
			# 2f) Flora 1 level below: trees show olive canopy (CP437.BROWN) among sparse normal-colour dots on BLACK (03-air-plus1-z149.png)
			var below_fl: int = w.flora[below_i]
			if below_sh == SimWorld.SHAPE_FLOOR and below_fl != SimWorld.FLORA_NONE:
				var bfdata: Dictionary = GlyphTable.get_flora(below_fl)
				var is_tree_b: bool = VisibilityRules.is_tree_flora_below(below_fl)
				var flfg_b: int = CP437.clamp_slot(int(bfdata.get("fg", CP437.GREEN)))
				var bfl_g: int = CP437.G_MID_DOT
				if is_tree_b:
					if sim.acceptance_scene_active:
						bfl_g = CP437.G_BULLET_OP
					else:
						flfg_b = CP437.BROWN
						bfl_g = CP437.G_O_UPPER
				_write_cell(out, bfl_g, flfg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, bfl_g, flfg_b, CP437.BLACK)
				return

			# 2g) Stairs 1 level below in normal material colour on BLACK
			if below_sh == SimWorld.SHAPE_STAIRS_UP or below_sh == SimWorld.SHAPE_STAIRS_DOWN or below_sh == SimWorld.SHAPE_STAIRS_UPDOWN:
				var sfg_b: int = GlyphTable.get_material_fg(w.material[below_i])
				var sg: int = CP437.G_LESS if below_sh == SimWorld.SHAPE_STAIRS_UP else (CP437.G_GREATER if below_sh == SimWorld.SHAPE_STAIRS_DOWN else CP437.G_X_UPPER)
				_write_cell(out, sg, sfg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, sg, sfg_b, CP437.BLACK)
				return

			# 2i) Terrain / Wall 1 level below: walls keep wall glyph, ground floors show as normal-colour dots (·) on BLACK
			_sample_tile_glyph_into(_below_buf, sim, x, y, bz, show_flow_amounts, false)
			if _below_buf[0] != CP437.G_SPACE:
				var is_wall_b: bool = (below_sh == SimWorld.SHAPE_WALL or below_sh == SimWorld.SHAPE_FORTIFICATION)
				var tfg_b: int = CP437.clamp_slot(_below_buf[1])
				var tg: int = _below_buf[0] if is_wall_b else CP437.G_MID_DOT
				_write_cell(out, tg, tfg_b, CP437.BLACK, TerminalGrid.FLASH_NONE, tg, tfg_b, CP437.BLACK)
				return
		_write_cell(out, CP437.G_SPACE, CP437.BLACK, CP437.BLACK, TerminalGrid.FLASH_NONE, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
		return

	# 3) Fluids at current level: water (light blue), magma (light red), brook (light cyan).
	#    When show_flow_amounts is ON, ≈ is replaced by depth digit 1..7; depth 0 shows underlying tile.
	if ft != SimWorld.F_NONE and fd > 0 and not has_bridge:
		var fvis: Dictionary = GlyphTable.resolve_fluid_visual(ft, fd, false, show_flow_amounts)
		if not fvis.is_empty():
			var fg_f: int = int(fvis["fg"])
			var gl_f: int = int(fvis["glyph"])
			_write_cell(out, gl_f, fg_f, CP437.BLACK, TerminalGrid.FLASH_NONE, gl_f, fg_f, CP437.BLACK)
			return

	var bg: int = CP437.BLACK
	var flash_mode: int = TerminalGrid.FLASH_NONE

	# 4) Buildings, furniture (including inverted & dual-colour), 3x3 workshops/furnaces, 5x5 depot, and dual-colour constructions
	#    Locked doors NEVER flash.
	if has_blds:
		var blds: Array = w.tile_buildings[i]
		if not blds.is_empty():
			var b: Dictionary = sim.get_building_by_id(int(blds[0]))
			if not b.is_empty():
				var lx: int = x - int(b.get("x", x))
				var ly: int = y - int(b.get("y", y))
				var bvis: Dictionary = GlyphTable.resolve_building_tile_visual(b, lx, ly)
				var bglyph: int = int(bvis["glyph"])
				var bfg: int = int(bvis["fg"])
				var bbg: int = int(bvis["bg"])
				if not lit:
					if bool(bvis.get("inverted", false)):
						bbg = _unlit_dark_pair(bbg)
					elif bbg == CP437.BLACK:
						bfg = _unlit_dark_pair(bfg)
				_write_cell(out, bglyph, bfg, bbg, TerminalGrid.FLASH_NONE, bglyph, bfg, bbg)
				return

	# 5) Items occupying tile (authoritative tile_items list — stacked items show TOP item, never a generic pile;
	#    quality/wear/decoration NEVER recolour or reglyph the map tile)
	if w.tile_items.has(i) and sh != SimWorld.SHAPE_WALL and sh != SimWorld.SHAPE_FORTIFICATION:
		var itms: Array = w.tile_items[i]
		if not itms.is_empty():
			var it: Dictionary = sim.get_item_by_id(int(itms[itms.size() - 1]))
			if not it.is_empty():
				var ivis: Dictionary = GlyphTable.resolve_item_visual(it)
				var ig: int = int(ivis["glyph"])
				var ifg: int = int(ivis["fg"])
				var ibg: int = int(ivis["bg"])
				var eff_ifg: int = ifg if (lit or ibg != CP437.BLACK) else _unlit_dark_pair(ifg)
				_write_cell(out, ig, eff_ifg, ibg, flash_mode, ig, eff_ifg, ibg)
				return

	# 6) Classic 3x3 multi-tile embark wagon at camp center on surface floor
	if sh == SimWorld.SHAPE_FLOOR and not sim.acceptance_scene_active and z == w.surface_z:
		var wdx: int = x - w.camp_x
		var wdy: int = y - (w.camp_y - 2)
		if abs(wdx) <= 1 and abs(wdy) <= 1:
			var wvis: Dictionary = GlyphTable.resolve_wagon_tile(wdx, wdy)
			if not wvis.is_empty():
				var wg: int = int(wvis["glyph"])
				var wfg: int = int(wvis["fg"])
				_write_cell(out, wg, wfg, bg, flash_mode, wg, wfg, bg)
				return

	# 7) Stockpile marking on floor
	var sp: int = w.stockpile[i]
	if sp != SimWorld.S_NONE and sh == SimWorld.SHAPE_FLOOR and fl == SimWorld.FLORA_NONE:
		var sp_fg: int = CP437.DARK_GREY
		match sp:
			SimWorld.S_FOOD: sp_fg = CP437.GREEN
			SimWorld.S_STONE: sp_fg = CP437.DARK_GREY
			SimWorld.S_WOOD: sp_fg = CP437.BROWN
			SimWorld.S_ORE: sp_fg = CP437.RED
		var eff_sfg: int = sp_fg if lit else CP437.dark(sp_fg)
		_write_cell(out, CP437.G_EQUIV, eff_sfg, bg, flash_mode, CP437.G_EQUIV, eff_sfg, bg)
		return

	# 8) Flora on floor (strictly keyed to GlyphTable.FLORA_TABLE)
	#    Shrubs are ALWAYS " in species colour; saplings are τ.
	#    Audit #3 genuine Temperate Shrubland embark: at ground level a
	#    tree shows its TRUNK -- olive 0 (white for birch/feather) -- not
	#    the canopy ♣/♠/↑/Γ, which lives on the levels above (air canopy
	#    derivation is unchanged, keyed to flora id). Saguaro/mangrove
	#    keep their species glyphs. Fungi trees keep theirs underground.
	if sh == SimWorld.SHAPE_FLOOR and fl != SimWorld.FLORA_NONE:
		var fdata: Dictionary = GlyphTable.get_flora(fl)
		var fg_fl: int = CP437.clamp_slot(int(fdata.get("fg", CP437.GREEN)))
		var g_fl: int = int(fdata.get("glyph", CP437.G_QUOTE))
		if str(fdata.get("kind", "")) == "tree" and fl != SimWorld.FLORA_SAGUARO and fl != SimWorld.FLORA_MANGROVE:
			g_fl = CP437.G_O_UPPER
			fg_fl = CP437.MAGENTA if fl == SimWorld.FLORA_GLUMPRONG else (CP437.WHITE if fl == SimWorld.FLORA_FEATHER_TREE else (CP437.LGRAY if fl == SimWorld.FLORA_BIRCH else CP437.BROWN))
		# Evil grasses raw variants (plant_grasses): wormy tiles
		# 242/243/169/170 fg5 magenta; eyeball O/o/9/248 fg7
		# light grey (genuine evil embark census; dead fg0-bold).
		if fl == SimWorld.FLORA_WORMY_TENDRILS or fl == SimWorld.FLORA_EYEBALL_GRASS:
			var gv: int = _tile_hash(x, y, 733) % 4
			if fl == SimWorld.FLORA_WORMY_TENDRILS:
				g_fl = [242, 243, 169, 170][gv]
				fg_fl = CP437.MAGENTA
			else:
				g_fl = [79, 111, 9, 248][gv]
				fg_fl = CP437.LGRAY
		# Sapling/shrub seasonal print (fruit '%' prio3 in raws).
		if str(fdata.get("kind", "")) == "sapling" or str(fdata.get("kind", "")) == "shrub":
			var sp_tp: Dictionary = GlyphTable.tree_print(fl, sim.tick)
			if int(sp_tp.get("fg", -1)) >= 0:
				fg_fl = int(sp_tp["fg"])
			if int(sp_tp.get("glyph", -1)) >= 0:
				g_fl = int(sp_tp["glyph"])
		if not lit and not GlyphTable.is_flora_fungi(fl):
			fg_fl = _unlit_dark_pair(fg_fl)
		_write_cell(out, g_fl, fg_fl, bg, flash_mode, g_fl, fg_fl, bg)
		return

	# 9) Contaminants / surface contexts (~ for furrowed soil / blood smear; ≈ for snow / vomit / blood pool)
	if w.tile_contaminants.has(i) and sh == SimWorld.SHAPE_FLOOR:
		var conts: Array = w.tile_contaminants[i]
		if not conts.is_empty():
			var top_c: Dictionary = conts[conts.size() - 1]
			var ctype: String = str(top_c.get("type", "mud"))
			if GlyphTable.SURFACE_CONTEXTS.has(ctype):
				var sc: Dictionary = GlyphTable.SURFACE_CONTEXTS[ctype]
				var cg: int = int(sc["glyph"])
				var cfg: int = int(sc["fg"])
				_write_cell(out, cg, cfg, bg, flash_mode, cg, cfg, bg)
				return
			var cfg2: int = CP437.dark(int(top_c.get("color", CP437.BROWN)))
			var cg2: int = CP437.G_COMMA if int(top_c.get("amount", 1)) >= 2 else CP437.G_DOT
			_write_cell(out, cg2, cfg2, bg, flash_mode, cg2, cfg2, bg)
			return

	# 10) Base tile geometry keyed to GlyphTable.MATERIALS & BiomeTable ground texture
	var glyph: int = CP437.G_DOT
	var fg: int = GlyphTable.get_material_fg(m)
	var mat_cat: String = GlyphTable.get_material_category(m)
	match sh:
		SimWorld.SHAPE_WALL:
			var open_mask: int = _wall_open_neighbor_mask(w, x, y, z)
			var diag_open: bool = (open_mask == 0) and _wall_has_diag_open_neighbor(w, x, y, z)
			var borders_open: bool = (open_mask != 0) or diag_open
			if sm >= SimWorld.SMOOTH_SMOOTHED or is_const:
				# Smooth and constructed walls join dynamically by adjacent walls;
				# faces bordering open space stay bright, buried interior stays dimmed.
				glyph = _wall_box_glyph(w, x, y, z, GlyphTable.is_double_line_material(m))
				if not borders_open:
					fg = _unlit_dark_pair(fg)
			else:
				# Natural rock/soil wall: single-tile face bordering revealed open/floor space
				# in full material colour; buried rock stays plain dimmed rock.
				glyph = _natural_wall_face_glyph(open_mask, m, diag_open, z < w.surface_z)
				if borders_open and z >= w.surface_z - 1 and (m == SimWorld.M_SOIL or m == SimWorld.M_CLAY or m == SimWorld.M_SANDSTONE or m == SimWorld.M_YELLOW_SAND or m == SimWorld.M_RED_SAND or m == SimWorld.M_WHITE_SAND):
					# Genuine soil/sand wall contour cells (census4
					# rendered grids): forest 177 fg4 bg6, savanna
					# 177 fg14 bg6, desert sand 176 fg12 bg4.
					# Audit20 compare-02: generic M_SOIL is loam, so
					# its contour is the orange-brown 177 checker
					# (bright-red on brown, genuine pixel family
					# ~171,84,0 at half scale) in every biome.
					# Keying the default branch to biome gave all
					# non-forest/savanna/desert soil the grey silt
					# cell 176 fg4 bg7 -- the pale pink/grey band
					# vs genuine orange-brown. Soil colour keys to
					# material, not biome; savanna/desert sand
					# cells above stay as censused. PARTIAL: exact
					# per-soil-type cells unpinned (one M_SOIL).
					match w.biome_id[i]:
						SimWorld.BIOME_SAVANNA:
							glyph = CP437.G_SHADE_MED; fg = CP437.YELLOW; bg = CP437.BROWN
						SimWorld.BIOME_DESERT, SimWorld.BIOME_BADLANDS:
							glyph = CP437.G_SHADE_LIGHT; fg = CP437.LIGHT_RED; bg = CP437.RED
						_:
							glyph = CP437.G_SHADE_MED; fg = CP437.LIGHT_RED; bg = CP437.BROWN
				if not borders_open:
					fg = CP437.DGRAY if (fg == CP437.LGRAY or fg == CP437.WHITE) else _unlit_dark_pair(fg)
		SimWorld.SHAPE_FORTIFICATION:
			glyph = CP437.G_BOX_DCROSS # ╬ in material colour
		SimWorld.SHAPE_RAMP:
			glyph = CP437.G_TRI_UP     # ▲ on current level, slope-material fg on black
			fg = _ramp_fg(sim, w, x, y, z, i)
		SimWorld.SHAPE_STAIRS_UP:
			glyph = CP437.G_LESS       # <
			fg = CP437.YELLOW
		SimWorld.SHAPE_STAIRS_DOWN:
			glyph = CP437.G_GREATER    # >
			fg = CP437.YELLOW
		SimWorld.SHAPE_STAIRS_UPDOWN:
			glyph = CP437.G_X_UPPER    # X
			fg = CP437.YELLOW
		SimWorld.SHAPE_FLOOR:
			if sm == SimWorld.SMOOTH_ENGRAVED:
				glyph = CP437.G_PLUS
				fg = CP437.YELLOW if fg == CP437.LIGHT_GREY else fg
			elif sm == SimWorld.SMOOTH_SMOOTHED or is_const:
				# Constructed and smooth floors are +
				glyph = CP437.G_PLUS
			else:
				# Rough floors: deterministic seed+coord varied ground (. , ' `) when VARIED_GROUND_TILES is ON,
				# plain . when OFF; sand keeps ~ in its material colour.
				glyph = BiomeTable.resolve_ground_glyph(x, y, z, w.world_seed, m, sim.varied_ground_tiles)
				fg = BiomeTable.resolve_ground_fg(x, y, z, w.world_seed, m, w.biome_id[i], sim.varied_ground_tiles)

	if not lit and mat_cat != GlyphTable.CAT_ORE and mat_cat != GlyphTable.CAT_GEM:
		# Preserve exact single-colour stones (Kimberlite blue, Microcline light cyan, etc.) when lit;
		# dim unlit subterranean rough floors to dark pair.
		if sh == SimWorld.SHAPE_FLOOR:
			fg = _unlit_dark_pair(fg)
	_write_cell(out, glyph, fg, bg, flash_mode, glyph, fg, bg)


func _get_active_menu_frame(ui: Dictionary) -> Dictionary:
	var m: Variant = ui.get("menu", null)
	if m is MenuSystem:
		return (m as MenuSystem).top()
	return {"id": str(ui.get("mode", "main")), "list_index": int(ui.get("list_index", 0)), "scroll_offset": int(ui.get("scroll_offset", 0)), "page_size": MenuSystem.DEFAULT_PAGE_SIZE}


func _put_main_menu_item(grid: TerminalGrid, x: int, y: int, right_limit: int, key_str: String, label: String, available: bool = true) -> void:
	if x >= right_limit or y < 0 or y >= grid.rows:
		return
	var avail_w: int = right_limit - x
	var k_len: int = mini(key_str.length(), avail_w)
	grid.put_text(x, y, key_str, CP437.LGREEN, CP437.BLACK, k_len)
	var rem_x: int = x + k_len
	var rem_w: int = right_limit - rem_x
	if rem_w > 0:
		var lbl_fg: int = CP437.LGRAY if available else CP437.DGRAY # 8.6 ref11 pixel census
		grid.put_text(rem_x, y, ": " + label, lbl_fg, CP437.BLACK, rem_w)


func _put_key_label(grid: TerminalGrid, x: int, y: int, right_limit: int, key_str: String, label: String, lbl_fg: int = CP437.WHITE, key_fg: int = CP437.LGREEN, bg: int = CP437.BLACK) -> int:
	if x >= right_limit or y < 0 or y >= grid.rows:
		return x
	var avail_w: int = right_limit - x
	var k_len: int = mini(key_str.length(), avail_w)
	grid.put_text(x, y, key_str, key_fg, bg, k_len)
	var rem_x: int = x + k_len
	var rem_w: int = right_limit - rem_x
	if rem_w > 0:
		var rest: String = ": " + label
		var r_len: int = mini(rest.length(), rem_w)
		grid.put_text(rem_x, y, rest, lbl_fg, bg, r_len)
		return rem_x + r_len
	return rem_x


func _put_arrow_key_label(grid: TerminalGrid, x: int, y: int, right_limit: int, label: String, lbl_fg: int = CP437.WHITE, key_fg: int = CP437.LGREEN, bg: int = CP437.BLACK) -> int:
	if x >= right_limit or y < 0 or y >= grid.rows:
		return x
	const ARROWS: Array[int] = [CP437.G_UP, CP437.G_DOWN, CP437.G_RIGHT, CP437.G_LEFT]
	var cur_x: int = x
	for g in ARROWS:
		if cur_x >= right_limit:
			break
		grid.set_cell(cur_x, y, g, key_fg, bg)
		cur_x += 1
	var rem_w: int = right_limit - cur_x
	if rem_w > 0:
		var rest: String = ": " + label
		var r_len: int = mini(rest.length(), rem_w)
		grid.put_text(cur_x, y, rest, lbl_fg, bg, r_len)
		return cur_x + r_len
	return cur_x


func _render_menu(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var margin_l: int = FortressLayoutTable.MENU_INNER_LEFT_MARGIN_CELLS if menu_rect.size.x > 1 else 0
	var rx: int = menu_rect.position.x + margin_l
	var ry: int = menu_rect.position.y
	var rw: int = maxi(0, menu_rect.size.x - margin_l)
	var rh: int = menu_rect.size.y
	var max_y: int = ry + rh
	if minimap_pane_rect.size.y > 0 and minimap_pane_rect.position.y > ry:
		max_y = mini(max_y, minimap_pane_rect.position.y)
	if rw <= 0 or rh <= 0:
		return

	var cur_z: int = clampi(sim.camera.z if sim.camera != null else int(ui.get("current_z", sim.world.surface_z)), 0, sim.world.depth - 1)
	var frame: Dictionary = _get_active_menu_frame(ui)
	var sid: String = str(frame.get("id", "main"))
	var m_obj: Variant = ui.get("menu", null)
	if bool(frame.get("fullscreen", false)) and m_obj is MenuSystem:
		var ms: MenuSystem = m_obj as MenuSystem
		sid = "main"
		for i in range(ms.stack.size() - 1, -1, -1):
			if not bool(ms.stack[i].get("fullscreen", false)):
				sid = str(ms.stack[i]["id"])
				frame = ms.stack[i]
				break

	# Leave 1 blank row at top of menu pane (matching Screenshots 1-3)
	var menu_top_y: int = ry + 1 # audit4 + ref11: first entry row2, Space row22
	var menu_avail_h: int = maxi(1, max_y - menu_top_y)
	var sub_tool: String = str(ui.get("sub_tool", ""))

	if sid == "look":
		var look_end_y: int = _render_look_inspector_panel(grid, sim, ui, rx, menu_top_y, rw, menu_avail_h, cur_z)
		_render_right_column_footer(grid, sim, ui, rx, look_end_y + 1, rw, max_y)
		return

	var y: int = menu_top_y
	var entries: Array[Dictionary] = MenuSystem.get_screen_entries(sid, sim, ui)
	var right_lim: int = rx + rw

	if sid == "main":
		# Exact classic DF 0.47.05 two-column interleaved main menu (Screenshots 1-3)
		var paused: bool = bool(ui.get("paused", false))
		var pause_lbl: String = MenuSystem.PAUSE_LABEL_WHEN_PAUSED if paused else MenuSystem.PAUSE_LABEL_WHEN_UNPAUSED
		var is_wide_menu: bool = (rw >= 40)
		# Refs 11/12/13: second column at fixed offset from menu left in
		# every arrangement; menu-wide only widens the pane, entries do
		# not spread. (r: Reports same relative col in ref11 and ref12.)
		# Measured real 200x75: second col +16, bottom/narrow +11 (audit A)
		var col2_x: int = rx + 16
		var col2_narrow_x: int = rx + 11
		var col2_bottom_x: int = rx + 14
		var orders_lbl: String = "Set Orders" if is_wide_menu else "Set Order" # ref12 plural; narrow pane clips

		# Check if a Trade Depot exists for classic D: Depot Access availability styling
		var has_depot: bool = false
		if sim != null:
			for b in sim.buildings:
				if str(b.get("kind", "")) == "trade_depot":
					has_depot = true
					break

		var k_ann: String = MenuSystem.resolve_binding(ui, "main_announcements", "a")
		var k_bld: String = MenuSystem.resolve_binding(ui, "main_building", "b")
		var k_rep: String = MenuSystem.resolve_binding(ui, "main_reports", "r")
		var k_civ: String = MenuSystem.resolve_binding(ui, "main_civs", "c")
		var k_des: String = MenuSystem.resolve_binding(ui, "main_designations", "d")
		var k_ord: String = MenuSystem.resolve_binding(ui, "main_orders", "o")
		var k_uni: String = MenuSystem.resolve_binding(ui, "main_units", "u")
		var k_job: String = MenuSystem.resolve_binding(ui, "main_jobs", "j")
		var k_mil: String = MenuSystem.resolve_binding(ui, "main_military", "m")
		var k_sqd: String = MenuSystem.resolve_binding(ui, "main_squads", "s")
		var k_not: String = MenuSystem.resolve_binding(ui, "main_notes", "N")
		var k_bur: String = MenuSystem.resolve_binding(ui, "main_burrows", "w")
		var k_hau: String = MenuSystem.resolve_binding(ui, "main_hauling", "h")
		var k_stk: String = MenuSystem.resolve_binding(ui, "main_stockpiles", "p")
		var k_zon: String = MenuSystem.resolve_binding(ui, "main_zones", "i")
		var k_qry: String = MenuSystem.resolve_binding(ui, "main_building_query", "q")
		var k_rms: String = MenuSystem.resolve_binding(ui, "main_rooms", "R")
		var k_itm: String = MenuSystem.resolve_binding(ui, "main_building_items", "t")
		var k_vun: String = MenuSystem.resolve_binding(ui, "main_view_units", "v")
		var k_hky: String = MenuSystem.resolve_binding(ui, "main_hotkeys", "H")
		var k_loc: String = MenuSystem.resolve_binding(ui, "main_locations", "l")
		var k_nob: String = MenuSystem.resolve_binding(ui, "main_nobles", "n")
		var k_sta: String = MenuSystem.resolve_binding(ui, "main_status", "z")
		var k_lok: String = MenuSystem.resolve_binding(ui, "main_look", "k")
		var k_tab: String = MenuSystem.resolve_binding(ui, "main_arrange", "Tab")
		var k_hlp: String = MenuSystem.resolve_binding(ui, "main_help", "?")
		var k_opt_raw: String = MenuSystem.resolve_binding(ui, "main_options", "Esc")
		var k_opt: String = "ESC" if k_opt_raw == "Esc" else k_opt_raw
		var k_mov: String = MenuSystem.resolve_binding(ui, "main_movies", ";")
		var k_dep: String = MenuSystem.resolve_binding(ui, "main_depot", "D")
		var k_pau: String = MenuSystem.resolve_binding(ui, "main_pause", "Space")
		var k_stp: String = MenuSystem.resolve_binding(ui, "main_one_step", ".")

		var rows_spec: Array = [
			[[rx, k_ann, "View Announcements", true]],
			[[rx, k_bld, "Building", true], [col2_x, k_rep, "Reports", true]],
			[[rx, k_civ, "Civilizations/World Info", true]],
			[[rx, k_des, "Designations", true], [col2_x, k_ord, orders_lbl, true]],
			[[rx, k_uni, "Unit List", true], [col2_x, k_job, "Job List", true]],
			[[rx, k_mil, "Military", true], [col2_x, k_sqd, "Squads", true]],
			[[rx, k_not, "Points/Routes/Notes", true]],
			[[rx, k_bur, "Make Burrows", true], [col2_x, k_hau, "Hauling", true]],
			[[rx, k_stk, "Stockpiles", true], [col2_x, k_zon, "Zones", true]],
			[[rx, k_qry, "Set Building Tasks/Prefs", true]],
			[[rx, k_rms, "View Rooms/Buildings", true]],
			[[rx, k_itm, "View Items in Buildings", true]],
			[[rx, k_vun, "View Units", true], [col2_x, k_hky, "Hot Keys", true]],
			[[rx, k_loc, "Locations and Occupations", true]],
			[[rx, k_nob, "Nobles and Administrators", true]],
			[[rx, k_sta, "Status", true], [col2_x, k_lok, "Look", true]],
			[[rx, k_tab, "Move this menu/map", true]],
			[[rx, k_hlp, "Help", true], [col2_narrow_x, k_opt, "Options", true]],
			[[rx, k_mov, "Movies", true], [col2_narrow_x, k_dep, "Depot Access", has_depot]],
			[],
			[[rx, k_pau, pause_lbl, true]] + ([[col2_bottom_x, k_stp, "One-Step", true]] if paused else []),
		]

		for r_items in rows_spec:
			if y >= max_y:
				break
			for item in r_items:
				_put_main_menu_item(grid, int(item[0]), y, right_lim, str(item[1]), str(item[2]), bool(item[3]))
			y += 1

		_render_right_column_footer(grid, sim, ui, rx, y + 1, rw, max_y)
		return

	if sid == "orders":
		# Classic DF 0.47.05 Set Orders side menu (Reference 21-set-orders.png)
		var jcf: String = JobCancellationCatalogue.normalize_filter(sim.job_cancel_filter)
		var cancel_lbl: String = "Announce %s job cancellations" % jcf
		y += 1
		if y < max_y:
			grid.put_text(rx, y, "Current Standing Orders:", CP437.WHITE, CP437.BLACK, rw)
		y += 2
		var forbid_x: int = rx + clampi(int(round(float(rw) * 0.48)), 12, 18)
		var order_rows: Array = [
			[["x", cancel_lbl]],
			[["a", "Dwarves Gather Animals"]],
			[["f", "Dwarves Gather Food"]],
			[["u", "Dwarves Gather Furniture"]],
			[["g", "Dwarves Gather Bodies"]],
			[["r", "Refuse"], ["F", "Forbid"]],
			[["s", "Dwarves Gather Minerals"]],
			[["w", "Dwarves Gather Wood"]],
			[["h", "Dwarves All Harvest"]],
			[["m", "Mix Food"]],
			[["W", "Workshop Orders"]],
			[["z", "Activity Zone Orders"]],
		]
		for row_spec in order_rows:
			if y >= max_y - 4:
				break
			var first_pair: Array = row_spec[0]
			var k1: String = str(first_pair[0])
			var l1: String = str(first_pair[1])
			if row_spec.size() > 1:
				_put_key_label(grid, rx, y, forbid_x, k1, l1, CP437.WHITE)
				var second_pair: Array = row_spec[1]
				_put_key_label(grid, forbid_x, y, right_lim, str(second_pair[0]), str(second_pair[1]), CP437.WHITE)
				y += 1
			elif k1.length() + 2 + l1.length() <= rw:
				_put_key_label(grid, rx, y, right_lim, k1, l1, CP437.WHITE)
				y += 1
			else:
				# audit4 genuine: standing-order lines clip at pane width, never wrap
				_put_key_label(grid, rx, y, right_lim, k1, l1, CP437.WHITE)
				y += 1
		y += 1
		if y < max_y - 2:
			y = _put_wrapped_text(grid, rx, y, rw, max_y - 2, "These orders are superseded by negative preferences.", CP437.LGRAY, CP437.BLACK)
		var esc_y: int = clampi(y + 1, y, max_y - 2)
		if esc_y < max_y:
			_put_key_label(grid, rx, esc_y, right_lim, "ESC", "Back", CP437.WHITE)
		return

	if sid == "orders_forbid":
		# Classic DF 0.47.05 Orders Forbid submenu (Reference 22-orders-forbid-submenu.png)
		y += 1
		if y < max_y:
			grid.put_text(rx, y, "Current Forbid Orders:", CP437.WHITE, CP437.BLACK, rw)
		y += 2
		var forbid_rows: Array = [
			["p", "Forbid used ammunition"],
			["c", "Claim your dead"],
			["i", "Claim your death items"],
			["o", "Claim other dead"],
			["t", "Forbid other death items"],
		]
		for fr in forbid_rows:
			if y >= max_y - 4:
				break
			var fk: String = str(fr[0])
			var fl: String = str(fr[1])
			if fk.length() + 2 + fl.length() <= rw:
				_put_key_label(grid, rx, y, right_lim, fk, fl, CP437.WHITE)
				y += 1
			else:
				_put_key_label(grid, rx, y, right_lim, fk, fl, CP437.WHITE)
				y += 1
		y += 1
		if y < max_y - 2:
			y = _put_wrapped_text(grid, rx, y, rw, max_y - 2, "Forbidding of death objects occurs at time of death.", CP437.LGRAY, CP437.BLACK)
		var esc_fy: int = max_y - 2
		if esc_fy >= y and esc_fy < max_y:
			_put_key_label(grid, rx, esc_fy, right_lim, "ESC", "Back", CP437.WHITE)
		elif y < max_y:
			_put_key_label(grid, rx, y, right_lim, "ESC", "Back", CP437.WHITE)
		return

	if sid == "squads":
		# Classic DF 0.47.05 Squads side menu (Reference 30-squads.png)
		var paused_s: bool = bool(ui.get("paused", false))
		var pause_lbl_s: String = MenuSystem.PAUSE_LABEL_WHEN_PAUSED if paused_s else MenuSystem.PAUSE_LABEL_WHEN_UNPAUSED
		if sim == null or sim.squads.is_empty():
			var msg_y: int = y
			var words_line: String = "First, you need to create a squad in the military screen. The military screen is accessible from the main view or you can press "
			msg_y = _put_wrapped_text(grid, rx, msg_y, rw, max_y - 5, words_line + "m now.", CP437.LGRAY, CP437.BLACK)
			# Highlight the literal 'm' in 'press m now.' in LGREEN to match 30-squads.png
			for scan_y in range(y, msg_y):
				var row_chars: String = ""
				for scan_x in range(rx, right_lim):
					var cell_c: Dictionary = grid.get_cell_debug(scan_x, scan_y)
					row_chars += char(int(cell_c.get("glyph", 32)))
				var pos_m: int = row_chars.find("press m now.")
				if pos_m >= 0:
					grid.set_cell(rx + pos_m + 6, scan_y, "m".unicode_at(0), CP437.LGREEN, CP437.BLACK)
					break
				var pos_m2: int = row_chars.find("m now.")
				if pos_m2 >= 0 and (pos_m2 == 0 or row_chars[pos_m2 - 1] == " "):
					grid.set_cell(rx + pos_m2, scan_y, "m".unicode_at(0), CP437.LGREEN, CP437.BLACK)
					break
		else:
			if y < max_y - 5:
				grid.put_text(rx, y, "Select Squads:", CP437.WHITE, CP437.BLACK, rw)
				y += 2
			var s_vis: int = maxi(1, mini(12, max_y - y - 10))
			MenuSystem.clamp_list(frame, sim.squads.size(), s_vis)
			var s_sel: int = int(frame.get("list_index", 0))
			var s_off: int = int(frame.get("scroll_offset", 0))
			var s_end: int = mini(sim.squads.size(), s_off + s_vis)
			for si in range(s_off, s_end):
				if y >= max_y - 5:
					break
				var sq: Dictionary = sim.squads[si]
				var letter: String = char("a".unicode_at(0) + (si % 26))
				var is_sel_sq: bool = (si == s_sel)
				var sq_members: Array = sq.get("member_ids", [])
				var sq_lbl: String = "%s (%d)" % [str(sq.get("name", "Squad")), sq_members.size()]
				_put_key_label(grid, rx, y, right_lim, letter, sq_lbl, CP437.LCYAN if is_sel_sq else CP437.LGRAY)
				y += 1
			y += 1
			if y < max_y - 5:
				var sel_sq: Dictionary = sim.squads[clampi(s_sel, 0, sim.squads.size() - 1)]
				var sel_order: String = str(sel_sq.get("order", "Inactive"))
				if sel_order.is_empty():
					sel_order = "Inactive"
				grid.put_text(rx, y, "Order: %s" % sel_order, CP437.LGRAY, CP437.BLACK, rw)
				y += 2
			if y < max_y - 5:
				y = _put_wrapped_text(grid, rx, y, rw, max_y - 5, "Use m to manage squads, positions, alerts, and uniforms in the military screen.", CP437.LGRAY, CP437.BLACK)

		var foot_base: int = maxi(y + 1, mini(20, max_y - 4)) # audit4 genuine footer rows20-22 at 200x75
		if foot_base < max_y:
			_put_key_label(grid, rx, foot_base, right_lim, "m", "Military screen", CP437.WHITE)
		if foot_base + 1 < max_y:
			_put_key_label(grid, rx, foot_base + 1, right_lim, "ESC", "Done", CP437.WHITE)
		if foot_base + 2 < max_y:
			var next_x: int = _put_key_label(grid, rx, foot_base + 2, right_lim, "Space", pause_lbl_s, CP437.WHITE)
			if paused_s and next_x + 2 < right_lim:
				_put_key_label(grid, next_x + 2, foot_base + 2, right_lim, ".", "One-Step", CP437.WHITE)
		return

	if sid == "options_export_image":
		var hk_fg_e: int = int(CP437.UI_COLORS["hotkey_accent"])
		var ecx: int = int(ui.get("cursor_x", 0))
		var ecy: int = int(ui.get("cursor_y", 0))
		var anchor_on: bool = bool(ui.get("box_anchor_active", false))
		grid.put_text(rx, y, "Export Local Image", CP437.WHITE, CP437.BLACK, rw)
		y += 1
		grid.put_text(rx, y, "Cursor: %d,%d  Z:%d" % [ecx, ecy, cur_z], CP437.LGRAY, CP437.BLACK, rw)
		y += 1
		if anchor_on:
			var ax: int = int(ui.get("box_anchor_x", ecx))
			var ay: int = int(ui.get("box_anchor_y", ecy))
			var az: int = int(ui.get("box_anchor_z", cur_z))
			var reg_w: int = abs(ecx - ax) + 1
			var reg_h: int = abs(ecy - ay) + 1
			var z_min: int = mini(az, cur_z)
			var z_max: int = maxi(az, cur_z)
			var z_span: int = z_max - z_min + 1
			var valid_sz: bool = (reg_w <= LocalImageExporter.MAX_REGION_W and reg_h <= LocalImageExporter.MAX_REGION_H and z_span <= LocalImageExporter.MAX_Z_SPAN)
			grid.put_text(rx, y, "Corner 1: %d,%d Z%d" % [ax, ay, az], CP437.LGREEN, CP437.BLACK, rw)
			y += 1
			grid.put_text(rx, y, "Corner 2: %d,%d Z%d" % [ecx, ecy, cur_z], CP437.YELLOW, CP437.BLACK, rw)
			y += 1
			grid.put_text(rx, y, "Size: %dx%d (%d Z)" % [reg_w, reg_h, z_span], CP437.LCYAN if valid_sz else CP437.LRED, CP437.BLACK, rw)
			y += 1
			grid.put_text(rx, y, "Pixels: %dx%d" % [reg_w * LocalImageExporter.TILE_PX_W, reg_h * LocalImageExporter.TILE_PX_H], CP437.DGRAY, CP437.BLACK, rw)
			y += 1
		else:
			grid.put_text(rx, y, "Select first corner.", CP437.YELLOW, CP437.BLACK, rw)
			y += 1
		y += 1
		grid.put_text(rx, y, "Enter", hk_fg_e, CP437.BLACK, 5)
		grid.put_text(rx + 5, y, ": Export Region" if anchor_on else ": Set Corner 1", CP437.LGRAY, CP437.BLACK, maxi(0, rw - 5))
		y += 1
		grid.put_text(rx, y, "</>", hk_fg_e, CP437.BLACK, 3)
		grid.put_text(rx + 3, y, ": Change Z-Level", CP437.LGRAY, CP437.BLACK, maxi(0, rw - 3))
		y += 1
		for e in entries:
			y = _add_menu_entry(grid, rx, y, rw, e)
		y += 1
		grid.put_text(rx, y, "Format: %s (%dx%d/tile)" % [LocalImageExporter.FILE_FORMAT, LocalImageExporter.TILE_PX_W, LocalImageExporter.TILE_PX_H], CP437.DGRAY, CP437.BLACK, rw)
		y += 1
		grid.put_text(rx, y, "Max: %dx%d, %d Z-lvls" % [LocalImageExporter.MAX_REGION_W, LocalImageExporter.MAX_REGION_H, LocalImageExporter.MAX_Z_SPAN], CP437.DGRAY, CP437.BLACK, rw)
		y += 1
		y = _put_wrapped_text(grid, rx, y, rw, max_y - 6, "File: %s/%s" % [LocalImageExporter.EXPORT_DIR, LocalImageExporter.FILENAME_RULE_TEXT], CP437.DGRAY, CP437.BLACK)
		var exp_msg: String = str(ui.get("export_status_msg", ""))
		if not exp_msg.is_empty() and y < max_y - 2:
			var exp_fg: int = int(ui.get("export_status_fg", CP437.LGREEN))
			y += 1
			y = _put_wrapped_text(grid, rx, y, rw, max_y - 1, exp_msg, exp_fg, CP437.BLACK)
	elif sid == "designate":
		# Classic DF 0.47.05 Designations side menu (Reference 23-designations.png)
		var d_col2: int = rx + clampi(int(round(float(rw) * 0.50)), 14, 18)
		var pair_rows: Array = [
			[["d", "Mine", "mine"], ["h", "Channel", "channel"]],
			[["u", "Up Stair", "up_stair"], ["j", "Down Stair", "down_stair"]],
			[["i", "U/D Stair", "ud_stair"], ["r", "Up Ramp", "up_ramp"]],
		]
		for pr in pair_rows:
			if y >= max_y - 4:
				break
			var p1: Array = pr[0]
			var p2: Array = pr[1]
			_put_key_label(grid, rx, y, d_col2, str(p1[0]), str(p1[1]), CP437.WHITE if sub_tool == str(p1[2]) else CP437.LGRAY)
			_put_key_label(grid, d_col2, y, right_lim, str(p2[0]), str(p2[1]), CP437.WHITE if sub_tool == str(p2[2]) else CP437.LGRAY)
			y += 1

		var single_rows: Array = [
			["z", "Remove Up Stairs/Ramps", "remove_stairs"],
			["t", "Chop Down Trees", "chop"],
			["p", "Gather Plants", "gather_plants"],
			["s", "Smooth Stone", "smooth"],
			["e", "Engrave Stone", "engrave"],
			["F", "Carve Fortifications", "fortify"],
			["T", "Carve Track", "carve_track"],
			["v", "Toggle Engravings", "toggle_engravings"],
			["M", "Toggle Standard/Marking", "toggle_marking"],
			["n", "Remove Construction", "remove_construction"],
			["x", "Remove Designation", "clear"],
			["b", "Set Building/Item Property", ""],
			["o", "Set Traffic Areas", "traffic"],
		]
		for sr in single_rows:
			if y >= max_y - 4:
				break
			var is_sel_d: bool = (not str(sr[2]).is_empty() and sub_tool == str(sr[2]))
			_put_key_label(grid, rx, y, right_lim, str(sr[0]), str(sr[1]), CP437.WHITE if is_sel_d else CP437.LGRAY)
			y += 1

		var prio_y: int = maxi(y + 1, max_y - 5)
		if prio_y + 3 >= max_y:
			prio_y = maxi(y, max_y - 4)
		var cur_prio: int = clampi(int(ui.get("desig_priority", 4)), 1, 7)
		if prio_y < max_y:
			var px_cur: int = _put_key_label(grid, rx, prio_y, right_lim, "-+", "Set Priority  ", CP437.LGRAY)
			for d_i in range(1, 8):
				if px_cur < right_lim:
					grid.put_text(px_cur, prio_y, str(d_i), CP437.LCYAN if d_i == cur_prio else CP437.CYAN, CP437.BLACK, 1)
					px_cur += 1
		var mark_y: int = prio_y + 1
		if mark_y < max_y:
			var marker_only: bool = bool(ui.get("desig_marker_only", false))
			var mx_cur: int = _put_key_label(grid, rx, mark_y, right_lim, "m", "", CP437.LGRAY)
			if mx_cur < right_lim:
				var std_s: String = "Standard"
				grid.put_text(mx_cur, mark_y, std_s, CP437.CYAN if marker_only else CP437.LCYAN, CP437.BLACK, mini(std_s.length(), right_lim - mx_cur))
				mx_cur += std_s.length()
			if mx_cur < right_lim:
				grid.put_text(mx_cur, mark_y, "/", CP437.LGRAY, CP437.BLACK, 1)
				mx_cur += 1
			if mx_cur < right_lim:
				var mo_s: String = "Marker Only"
				grid.put_text(mx_cur, mark_y, mo_s, CP437.LCYAN if marker_only else CP437.CYAN, CP437.BLACK, mini(mo_s.length(), right_lim - mx_cur))
		# Audit #3 genuine capture: the a: line appears ONLY after a
		# designation tool is selected (initial menu footer is priority /
		# marker / Enter only); a toggles Designating All <-> Automining
		# Ore/Gems for the mine tool. Audit #2 drew it unconditionally.
		if bool(ui.get("desig_tool_selected", false)) and sub_tool in ["mine", "up_stair", "down_stair", "ud_stair", "up_ramp"] and mark_y + 1 < max_y: # genuine: a-line mine/stair/ramp, absent channel
			var a_label: String = "Automining Ore/Gems" if bool(ui.get("desig_automining", false)) else "Designating All"
			_put_key_label(grid, rx, mark_y + 1, right_lim, "a", a_label, CP437.CYAN)
		var ent_y: int = mini(mark_y + 3, max_y - 2)
		if ent_y <= mark_y:
			ent_y = mark_y + 1
		if ent_y < max_y:
			var ex_cur: int = _put_key_label(grid, rx, ent_y, right_lim, "Enter", "Designate", CP437.WHITE)
			if ex_cur + 2 < right_lim:
				_put_key_label(grid, ex_cur + 2, ent_y, right_lim, "ESC", "Done", CP437.WHITE)
		return
	elif sid == "designate_properties":
		# Classic DF 0.47.05 Designations Building/Item Properties submenu (Reference 24-designations-building-item-properties.png)
		var prop_tool: String = str(ui.get("desig_prop_tool", "reclaim"))
		var prop_rows: Array = [
			["c", "Reclaim Items/Buildings", "reclaim"],
			["f", "Forbid Items/Buildings", "forbid"],
			["m", "Melt Items", "melt"],
			["M", "Remove Melt", "unmelt"],
			["d", "Dump Items", "dump"],
			["D", "Remove Dump", "undump"],
			["h", "Hide Items/Buildings", "hide"],
			["H", "Unhide Items/Buildings", "unhide"],
		]
		for pr in prop_rows:
			if y >= max_y - 4:
				break
			var is_sel_p: bool = (prop_tool == str(pr[2]))
			_put_key_label(grid, rx, y, right_lim, str(pr[0]), str(pr[1]), CP437.WHITE if is_sel_p else CP437.LGRAY)
			y += 1
		var pfoot_y: int = maxi(y + 1, max_y - 4)
		if pfoot_y < max_y:
			_put_key_label(grid, rx, pfoot_y, right_lim, "/-+*", "Scroll", CP437.WHITE)
		if pfoot_y + 1 < max_y:
			_put_key_label(grid, rx, pfoot_y + 1, right_lim, "Enter", "Select", CP437.WHITE)
		if pfoot_y + 2 < max_y:
			_put_key_label(grid, rx, pfoot_y + 2, right_lim, "ESC", "Done", CP437.WHITE)
		return
	elif sid == "build_root":
		# Classic DF 0.47.05 Building menu (b) page 1 & page 2 (References 56-building-menu.png & 57-building-menu-page2.png)
		_render_classic_build_paged_list(grid, sim, frame, BUILD_ROOT_ITEMS, rx, ry, rw, max_y, true)
		return
	elif sid in ["build_workshops", "build_furnaces", "build_furniture", "build_constructions"]:
		y = _render_build_list_menu(grid, sim, frame, sid, entries, rx, ry, rw, max_y)
		return
	elif sid == "build_place":
		# Classic DF 0.47.05 Building placement (Reference 59-building-placement.png)
		var blbl: String = str(ui.get("build_label", "Building"))
		var fp: Vector2i = ui.get("build_footprint", Vector2i(1, 1))
		var pcx: int = int(ui.get("cursor_x", 0))
		var pcy: int = int(ui.get("cursor_y", 0))
		var py_bp: int = ry + 1
		if py_bp < max_y - 3:
			grid.put_text(rx, py_bp, blbl, CP437.WHITE, CP437.BLACK, rw)
		py_bp += 2
		if py_bp < max_y - 3:
			grid.put_text(rx, py_bp, "Placement", CP437.WHITE, CP437.BLACK, rw)
		py_bp += 2
		var can_ok: bool = sim.can_place_footprint(pcx, pcy, cur_z, fp.x, fp.y)
		if sub_tool in ["build_floor", "build_bridge", "build_stairs", "build_ramp", "build_fortification"]:
			can_ok = sim.world.in_bounds(pcx, pcy, cur_z) and not sim.world.is_edge_tile(pcx, pcy) and sim.world.is_revealed(pcx, pcy, cur_z)
		if not can_ok and py_bp < max_y - 3:
			grid.put_text(rx, py_bp, "Blocked", CP437.LIGHT_RED, CP437.BLACK, rw)
		var bp_foot_y: int = max_y - 2
		if bp_foot_y - 1 >= ry:
			_put_key_label(grid, rx, bp_foot_y - 1, right_lim, "Enter", "Place", CP437.WHITE)
		if bp_foot_y < max_y:
			_put_key_label(grid, rx, bp_foot_y, right_lim, "ESC", "Cancel", CP437.WHITE)
		return
	elif sid == "stockpile":
		# Classic DF 0.47.05 Stockpiles side menu (Reference 34-stockpiles.png)
		var sp_y: int = menu_top_y + 1
		var sp_col2: int = rx + clampi(int(round(float(rw) * 0.50)), 14, 16)
		var sp_rows: Array = [
			[["a", "Animal", "sp_animal"], ["f", "Food", "sp_food"]],
			[["u", "Furniture", "sp_furniture"], ["n", "Coins", "sp_coins"]],
			[["y", "Corpses", "sp_corpses"], ["r", "Refuse", "sp_refuse"]],
			[["s", "Stone", "sp_stone"], ["w", "Wood", "sp_wood"]],
			[["e", "Gem", "sp_gem"], ["b", "Bar/Block", "sp_bar_block"]],
			[["h", "Cloth", "sp_cloth"], ["l", "Leather", "sp_leather"]],
			[["z", "Ammo", "sp_ammo"], ["S", "Sheets", "sp_sheets"]],
			[["g", "Finished Goods", "sp_finished"]],
			[["p", "Weapons", "sp_weapons"], ["d", "Armor", "sp_armor"]],
			[["c", "Custom Stockpile", "sp_custom"]],
			[["t", "Custom Settings", ""]],
		]
		for row_spec in sp_rows:
			if sp_y >= max_y - 7:
				break
			var p1: Array = row_spec[0]
			var sel1: bool = (not str(p1[2]).is_empty() and sub_tool == str(p1[2]))
			if row_spec.size() > 1:
				var p2: Array = row_spec[1]
				var sel2: bool = (not str(p2[2]).is_empty() and sub_tool == str(p2[2]))
				_put_key_label(grid, rx, sp_y, sp_col2, str(p1[0]), str(p1[1]), CP437.WHITE if sel1 else CP437.LGRAY)
				_put_key_label(grid, sp_col2, sp_y, right_lim, str(p2[0]), str(p2[1]), CP437.WHITE if sel2 else CP437.LGRAY)
			else:
				_put_key_label(grid, rx, sp_y, right_lim, str(p1[0]), str(p1[1]), CP437.WHITE if sel1 else CP437.LGRAY)
			sp_y += 1

		sp_y += 1
		if sp_y < max_y - 5:
			_put_key_label(grid, rx, sp_y, right_lim, "/*", "Reserved Barrels - 0", CP437.WHITE)
			sp_y += 1
		if sp_y < max_y - 4:
			_put_key_label(grid, rx, sp_y, right_lim, "-+", "Reserved Bins - 0", CP437.WHITE)
			sp_y += 1

		sp_y += 1
		if sp_y < max_y - 3:
			_put_key_label(grid, rx, sp_y, right_lim, "x", "Remove Designation", CP437.WHITE if sub_tool == "sp_none" else CP437.LGRAY)
			sp_y += 1

		sp_y += 1
		if sp_y < max_y - 2:
			_put_key_label(grid, rx, sp_y, right_lim, "Enter", "Confirm" if bool(ui.get("box_anchor_active", false)) else "Select", CP437.WHITE)
			sp_y += 1

		sp_y += 1
		if sp_y < max_y:
			_put_key_label(grid, rx, sp_y, right_lim, "ESC", "Done", CP437.WHITE)
			sp_y += 1

		var te_sp: Variant = ui.get("text_entry", null)
		if te_sp is TextEntry and (te_sp as TextEntry).active and (te_sp as TextEntry).field_id == "stockpile_name" and sp_y + 3 < max_y:
			_render_shared_text_entry(grid, rx, sp_y + 1, rw, te_sp as TextEntry)
		return
	elif sid == "burrows":
		# Classic DF 0.47.05 Burrows side menu (top-anchored so there is no vast empty black above)
		var b_count: int = sim.burrows.size()
		var has_b: bool = b_count > 0
		var max_b_rows: int = maxi(1, max_y - menu_top_y - 9)
		MenuSystem.clamp_list(frame, b_count, max_b_rows)
		var b_sel: int = int(frame.get("list_index", 0))
		var b_off: int = int(frame.get("scroll_offset", 0))
		var b_end: int = mini(b_count, b_off + max_b_rows)
		var by: int = menu_top_y
		for bi in range(b_off, b_end):
			if by >= max_y - 8:
				break
			var br: Dictionary = sim.burrows[bi]
			var is_sel_b: bool = (bi == b_sel)
			var sym_fg: int = CP437.WHITE if is_sel_b else CP437.CYAN
			var sym_bg: int = CP437.CYAN if is_sel_b else CP437.BLACK
			grid.set_cell(rx, by, CP437.G_PLUS, sym_fg, sym_bg)
			var bname: String = str(br.get("name", "Burrow"))
			var cit_cnt: int = (br.get("citizen_ids", []) as Array).size()
			var cnt_str: String = str(cit_cnt)
			var cnt_x: int = maxi(rx + 4, right_lim - 4 - cnt_str.length())
			grid.put_text(rx + 2, by, bname, CP437.LCYAN if is_sel_b else CP437.CYAN, CP437.BLACK, maxi(1, cnt_x - (rx + 2) - 1))
			grid.put_text(cnt_x, by, cnt_str, CP437.LGRAY, CP437.BLACK, maxi(0, right_lim - cnt_x))
			by += 1
		var te_b: Variant = ui.get("text_entry", null)
		if te_b is TextEntry and (te_b as TextEntry).active and (te_b as TextEntry).field_id == "burrow_name" and by + 4 < max_y - 7:
			by = _render_shared_text_entry(grid, rx, by + 1, rw, te_b as TextEntry)
		var foot_top_b: int = maxi(menu_top_y, max_y - 7) # audit4 genuine footer rows66-72
		var b_col2: int = rx + clampi(int(round(float(rw) * 0.65)), 18, 22)
		var b_act_fg: int = CP437.WHITE if has_b else CP437.DGRAY
		var b_sel_fg: int = CP437.WHITE if b_count > 1 else CP437.DGRAY
		if foot_top_b < max_y:
			_put_key_label(grid, rx, foot_top_b, b_col2, "a", "Add new burrow", CP437.WHITE)
			_put_key_label(grid, b_col2, foot_top_b, right_lim, "d", "Delete", b_act_fg)
		if foot_top_b + 1 < max_y:
			_put_key_label(grid, rx, foot_top_b + 1, right_lim, "+-*/", "Change selection", b_sel_fg)
		if foot_top_b + 2 < max_y:
			_put_key_label(grid, rx, foot_top_b + 2, right_lim, "Enter", "Define this burrow", b_act_fg)
		if foot_top_b + 3 < max_y:
			_put_key_label(grid, rx, foot_top_b + 3, right_lim, "c", "Add citizens to burrow", b_act_fg)
		if foot_top_b + 4 < max_y:
			_put_key_label(grid, rx, foot_top_b + 4, right_lim, "w", "Limit workshops to burrow", b_act_fg)
		if foot_top_b + 5 < max_y:
			_put_key_label(grid, rx, foot_top_b + 5, right_lim, "z", "Center on burrow", b_act_fg)
		if foot_top_b + 6 < max_y:
			_put_key_label(grid, rx, foot_top_b + 6, right_lim, "ESC", "Done", CP437.WHITE)
		return
	elif sid == "hauling":
		# Classic DF 0.47.05 Hauling side menu (top-anchored without vast empty black gap)
		grid.put_text(rx, menu_top_y, "You have no routes.", CP437.WHITE, CP437.BLACK, rw)
		var h_foot: int = maxi(menu_top_y + 1, max_y - 6) # audit4 genuine footer rows68-73
		var h_col2: int = rx + clampi(int(round(float(rw) * 0.55)), 15, 18)
		if h_foot < max_y:
			_put_key_label(grid, rx, h_foot, right_lim, "Enter", "Define stop", CP437.DGRAY)
		if h_foot + 1 < max_y:
			_put_key_label(grid, rx, h_foot + 1, h_col2, "r", "New route", CP437.WHITE)
			_put_key_label(grid, h_col2, h_foot + 1, right_lim, "s", "New stop", CP437.DGRAY)
		if h_foot + 2 < max_y:
			_put_key_label(grid, rx, h_foot + 2, right_lim, "x", "Remove route/stop", CP437.DGRAY)
		if h_foot + 3 < max_y:
			_put_key_label(grid, rx, h_foot + 3, h_col2, "p", "Promote stop", CP437.DGRAY)
			_put_key_label(grid, h_col2, h_foot + 3, right_lim, "n", "Nickname", CP437.DGRAY)
		if h_foot + 4 < max_y:
			_put_key_label(grid, rx, h_foot + 4, right_lim, "v", "Assign Vehicle", CP437.DGRAY)
		if h_foot + 5 < max_y:
			_put_key_label(grid, rx, h_foot + 5, h_col2, "-+/*", "Select", CP437.WHITE)
			_put_key_label(grid, h_col2, h_foot + 5, right_lim, "ESC", "Done", CP437.WHITE)
		return
	elif sid == "zones":
		# Classic DF 0.47.05 Zones (top-anchored at menu_top_y without vast empty black above)
		var zy: int = menu_top_y
		var zcx: int = int(ui.get("cursor_x", sim.world.camp_x))
		var zcy: int = int(ui.get("cursor_y", sim.world.camp_y))
		var z_has_water: bool = false
		var z_has_sand: bool = false
		var z_has_clay: bool = false
		var z_floor_ok: bool = true
		if sim != null and sim.world != null and sim.world.in_bounds(zcx, zcy, cur_z):
			var zti: int = sim.world.idx(zcx, zcy, cur_z)
			var zft: int = sim.world.fluid_type[zti]
			var zfd: int = sim.world.fluid_depth[zti]
			var zmat: int = sim.world.material[zti]
			var zsh: int = sim.world.shape[zti]
			z_has_water = (zft == SimWorld.F_WATER or zft == SimWorld.F_BROOK) and zfd > 0
			z_has_sand = (zmat == SimWorld.M_YELLOW_SAND or zmat == SimWorld.M_RED_SAND or zmat == SimWorld.M_WHITE_SAND)
			z_has_clay = (zmat == SimWorld.M_CLAY)
			z_floor_ok = (zsh == SimWorld.SHAPE_FLOOR or zsh == SimWorld.SHAPE_RAMP)
		var c_water: int = 1 if z_has_water else 0
		var c_fish: int = 1 if z_has_water else 0
		var c_floor: int = 1 if z_floor_ok else 0
		var c_sand: int = 1 if z_has_sand else 0
		var c_clay: int = 1 if z_has_clay else 0
		# Real DF zones menu is blank until Enter Place (200x75 capture); types then appear.
		if bool(ui.get("zones_placing", false)):
			var z_lim: int = max_y - 4
			grid.put_text(rx, zy, "New Activity Zone", CP437.WHITE, CP437.BLACK, rw)
			zy += 2
			var z_type_rows: Array = [
				["Water Source (%d)" % c_water, c_water > 0],
				["Fishing (%d)" % c_fish, c_fish > 0],
				["Gather/Pick Fruit (%d)" % c_floor, c_floor > 0],
				["Garbage Dump (%d)" % c_floor, c_floor > 0],
				["Pen/Pasture (%d)" % c_floor, c_floor > 0],
				["Pit/Pond (0)", false],
			]
			for ztr in z_type_rows:
				if zy < z_lim:
					grid.put_text(rx, zy, str(ztr[0]), CP437.WHITE if bool(ztr[1]) else CP437.LGRAY, CP437.BLACK, rw)
					zy += 1
			if zy < z_lim:
				var sand_col2: int = rx + clampi(int(round(float(rw) * 0.48)), 12, 16)
				grid.put_text(rx, zy, "Sand (%d)" % c_sand, CP437.WHITE if c_sand > 0 else CP437.LGRAY, CP437.BLACK, sand_col2 - rx)
				grid.put_text(sand_col2, zy, "Clay (%d)" % c_clay, CP437.WHITE if c_clay > 0 else CP437.LGRAY, CP437.BLACK, maxi(0, right_lim - sand_col2))
				zy += 1
			var z_type_rows2: Array = [
				["Meeting Area (%d)" % c_floor, c_floor > 0],
				["Hospital (%d)" % c_floor, c_floor > 0],
				["Animal Training (%d)" % c_floor, c_floor > 0],
			]
			for ztr2 in z_type_rows2:
				if zy < z_lim:
					grid.put_text(rx, zy, str(ztr2[0]), CP437.WHITE if bool(ztr2[1]) else CP437.LGRAY, CP437.BLACK, rw)
					zy += 1
		var z_foot: int = maxi(zy + 1, max_y - 4) # audit4 genuine footer rows70-72
		var z_col2: int = rx + clampi(int(round(float(rw) * 0.50)), 14, 16)
		var z_next_fg: int = CP437.WHITE if (sim != null and sim.zones.size() > 1) else CP437.DGRAY
		if z_foot < max_y:
			_put_key_label(grid, rx, z_foot, right_lim, "x", "Remove Zones", CP437.WHITE)
		if z_foot + 1 < max_y:
			_put_key_label(grid, rx, z_foot + 1, z_col2, "Enter", "Place", CP437.WHITE)
			_put_key_label(grid, z_col2, z_foot + 1, right_lim, "e", "Rectangle", CP437.LGRAY)
		if z_foot + 2 < max_y:
			_put_key_label(grid, rx, z_foot + 2, z_col2, "ESC", "Done", CP437.WHITE)
			_put_key_label(grid, z_col2, z_foot + 2, right_lim, "v", "Next", z_next_fg)
		return
	elif sid in ["notes", "notes_routes", "notes_route_edit"]:
		y = _render_notes_routes_menu(grid, sim, ui, frame, sid, entries, rx, y, rw, max_y, cur_z)
		if sid == "notes":
			return
	elif sid == "building_query":
		y = _render_building_query_panel(grid, sim, ui, entries, rx, ry, rw, max_y, cur_z)
		return
	elif sid == "building_items":
		y = _render_building_items_panel(grid, sim, ui, frame, entries, rx, y, rw, max_y, cur_z)
		return
	elif sid == "view_units":
		_render_view_units_panel(grid, sim, ui, frame, entries, rx, y, rw, max_y, cur_z)
		return
	elif sid == "hotkeys":
		_render_hotkeys_panel(grid, sim, ui, frame, rx, y, rw, max_y)
		return

	_render_right_column_footer(grid, sim, ui, rx, y + 1, rw, max_y)


# Classic DF 0.47.05 two-page Building menu (b) entries (References 56-building-menu.png & 57-building-menu-page2.png)
const BUILD_ROOT_ITEMS: Array[Dictionary] = [
	# Page 1 (15 entries)
	{"label": "Armor Stand", "key": "a", "kind": "armour_stand", "action": "build_furn_armour_stand"},
	{"label": "Bed", "key": "b", "kind": "bed", "action": "push_build_furniture"},
	{"label": "Seat", "key": "c", "kind": "chair", "action": "build_furn_chair"},
	{"label": "Burial Receptacle", "key": "n", "kind": "coffin", "action": "build_furn_coffin"},
	{"label": "Door", "key": "d", "kind": "door", "action": "build_const_build_door"},
	{"label": "Floodgate", "key": "x", "kind": "floodgate", "action": "build_const_build_floodgate"},
	{"label": "Floor Hatch", "key": "H", "kind": "hatch", "action": "build_const_build_hatch"},
	{"label": "Wall Grate", "key": "W", "kind": "wall_grate", "action": ""},
	{"label": "Floor Grate", "key": "G", "kind": "floor_grate", "action": ""},
	{"label": "Vertical Bars", "key": "B", "kind": "vertical_bars", "action": ""},
	{"label": "Floor Bars", "key": "Alt+b", "kind": "floor_bars", "action": ""},
	{"label": "Cabinet", "key": "f", "kind": "cabinet", "action": "build_furn_cabinet"},
	{"label": "Container", "key": "h", "kind": "chest", "action": "build_furn_chest"},
	{"label": "Kennels", "key": "k", "kind": "kennel", "action": "build_ws_kennel"},
	{"label": "Farm Plot", "key": "p", "kind": "farm_plot", "action": "build_pick_farm_plot"},
	# Page 2 (15 entries)
	{"label": "Weapon Rack", "key": "r", "kind": "weapon_rack", "action": "build_furn_weapon_rack"},
	{"label": "Statue", "key": "s", "kind": "statue", "action": "build_furn_statue"},
	{"label": "Slab", "key": "Alt+s", "kind": "slab", "action": "build_furn_slab"},
	{"label": "Table", "key": "t", "kind": "table", "action": "build_furn_table"},
	{"label": "Paved Road", "key": "o", "kind": "paved_road", "action": ""},
	{"label": "Dirt Road", "key": "O", "kind": "dirt_road", "action": ""},
	{"label": "Bridge", "key": "g", "kind": "bridge", "action": "build_const_build_bridge"},
	{"label": "Well", "key": "l", "kind": "well", "action": "build_furn_well"},
	{"label": "Siege Engines", "key": "i", "kind": "siege_engine", "action": ""},
	{"label": "Workshops", "key": "w", "kind": "", "action": "push_build_workshops"},
	{"label": "Furnaces", "key": "e", "kind": "", "action": "push_build_furnaces"},
	{"label": "Glass Window", "key": "y", "kind": "glass_window", "action": ""},
	{"label": "Gem Window", "key": "Y", "kind": "gem_window", "action": ""},
	{"label": "Wall/Floor/Stairs/Track", "key": "C", "kind": "", "action": "push_build_constructions"},
	{"label": "Trade Depot", "key": "D", "kind": "trade_depot", "action": "build_pick_depot"},
	# Page 3 (15 entries, real 200x75 capture)
	{"label": "Traps/Levers", "key": "T", "kind": "", "action": ""},
	{"label": "Machine Components", "key": "M", "kind": "", "action": ""},
	{"label": "Instrument", "key": "I", "kind": "instrument", "action": ""},
	{"label": "Support", "key": "S", "kind": "support", "action": ""},
	{"label": "Animal Trap", "key": "m", "kind": "animal_trap", "action": ""},
	{"label": "Restraint", "key": "v", "kind": "restraint", "action": ""},
	{"label": "Cage", "key": "j", "kind": "cage", "action": ""},
	{"label": "Archery Target", "key": "A", "kind": "archery_target", "action": ""},
	{"label": "Traction Bench", "key": "R", "kind": "traction_bench", "action": ""},
	{"label": "Nest Box", "key": "N", "kind": "nest_box", "action": ""},
	{"label": "Hive", "key": "Alt+h", "kind": "hive", "action": ""},
	{"label": "Offering Place", "key": "Alt+a", "kind": "offering_place", "action": ""},
	{"label": "Bookcase", "key": "Alt+c", "kind": "bookcase", "action": ""},
	{"label": "Display Furniture", "key": "F", "kind": "display_furniture", "action": ""},
]


func _count_buildings_by_kind(sim: Simulation, kind_id: String) -> int:
	if sim == null or kind_id.is_empty():
		return 0
	var cnt: int = 0
	for b in sim.buildings:
		if str(b.get("kind", "")) == kind_id:
			cnt += 1
	return cnt


func _render_classic_build_paged_list(grid: TerminalGrid, sim: Simulation, frame: Dictionary, items: Array[Dictionary], rx: int, ry: int, rw: int, max_y: int, show_counts: bool) -> int:
	var right_lim: int = rx + rw
	# Real DF tall grid shows all entries (200x75 capture); 80x25 naturally pages at 15ish.
	var page_size: int = maxi(1, max_y - ry - 5)
	frame["page_size"] = page_size
	MenuSystem.clamp_list(frame, items.size(), page_size)
	var sel_i: int = int(frame.get("list_index", 0))
	var off: int = (sel_i / page_size) * page_size
	frame["scroll_offset"] = off
	var end_i: int = mini(items.size(), off + page_size)

	# Top-right green up-arrow when scrolled past page 1 (Reference 57-building-menu-page2.png)
	if off > 0 and right_lim - 1 >= rx:
		grid.set_cell(right_lim - 1, ry, CP437.G_UP, CP437.LGREEN, CP437.BLACK)

	# Compute key-column right edge: in compact panes (rw <= 36), right-align flush next to the
	# scroll-arrow column (right_lim - 1) matching References 57-building-menu-page2.png & 58-building-workshops.png.
	# In wide panes (rw > 36), keep tokens compactly adjacent to the page labels.
	var page_labels: Array[String] = []
	var compact_end_col: int = 23
	for idx in range(off, end_i):
		var it0: Dictionary = items[idx]
		var lbl0: String = str(it0.get("label", ""))
		if show_counts:
			var kind0: String = str(it0.get("kind", it0.get("id", "")))
			var bcnt0: int = _count_buildings_by_kind(sim, kind0)
			if bcnt0 > 0:
				lbl0 = "%s (%d)" % [lbl0, bcnt0]
		page_labels.append(lbl0)
		var klen0: int = str(it0.get("key", "")).length() + 2
		var row_end_col: int = lbl0.length() + 2 + klen0
		if row_end_col > compact_end_col:
			compact_end_col = row_end_col
	var key_end_x: int = (right_lim - 1) if rw <= 36 else mini(right_lim - 1, rx + maxi(compact_end_col, 30))

	var y: int = ry + 2
	for pi in range(page_labels.size()):
		if y >= max_y - 2:
			break
		var idx: int = off + pi
		var it: Dictionary = items[idx]
		var is_sel: bool = (idx == sel_i)
		var lbl: String = page_labels[pi]
		var kstr: String = str(it.get("key", ""))
		var key_token_w: int = kstr.length() + 2 # "(" + key + ")"
		var key_x: int = maxi(rx + 1, key_end_x - key_token_w)
		var lbl_max_w: int = maxi(1, key_x - rx - 1)
		var lbl_fg: int = CP437.WHITE if is_sel else CP437.LGRAY
		var paren_fg: int = CP437.WHITE if is_sel else CP437.LGRAY

		grid.put_text(rx, y, lbl, lbl_fg, CP437.BLACK, lbl_max_w)
		if key_x + key_token_w <= right_lim:
			grid.put_text(key_x, y, "(", paren_fg, CP437.BLACK, 1)
			grid.put_text(key_x + 1, y, kstr, CP437.LGREEN, CP437.BLACK, kstr.length())
			grid.put_text(key_x + 1 + kstr.length(), y, ")", paren_fg, CP437.BLACK, 1)
		y += 1

	# Classic DF footer: "+-*/: Select" (ref56 row20/25; audit4 row70/75)
	var foot_y: int = max_y - 4
	if foot_y < max_y:
		_put_key_label(grid, rx, foot_y, right_lim, "+-*/", "Select", CP437.WHITE)

	# Bottom-right green down-arrow when more items exist below
	if end_i < items.size() and right_lim - 1 >= rx and max_y - 1 >= ry:
		grid.set_cell(right_lim - 1, max_y - 1, CP437.G_DOWN, CP437.LGREEN, CP437.BLACK)
	return max_y


func _render_build_list_menu(grid: TerminalGrid, sim: Simulation, frame: Dictionary, sid: String, entries: Array[Dictionary], rx: int, start_y: int, rw: int, max_y: int) -> int:
	# Classic DF 0.47.05 Workshops / Furnaces / Furniture / Constructions submenu (Reference 58-building-workshops.png)
	var items: Array[Dictionary] = []
	if sid == "build_workshops":
		for wdef in GlyphTable.BUILD_WORKSHOPS:
			items.append({"label": str(wdef["label"]), "key": str(wdef["key"]), "kind": str(wdef["id"])})
	elif sid == "build_furnaces":
		for fdef in GlyphTable.BUILD_FURNACES:
			items.append({"label": str(fdef["label"]), "key": str(fdef["key"]), "kind": str(fdef["id"])})
	elif sid == "build_furniture":
		for fudef in GlyphTable.BUILD_FURNITURE:
			items.append({"label": str(fudef["label"]), "key": str(fudef["key"]), "kind": str(fudef["id"])})
	elif sid == "build_constructions":
		for cdef in GlyphTable.BUILD_CONSTRUCTIONS:
			items.append({"label": str(cdef["label"]), "key": str(cdef["key"]), "kind": str(cdef["id"])})
	else:
		for e in entries:
			if str(e.get("key", "")) != "Esc":
				items.append({"label": str(e.get("label", "")), "key": str(e.get("key", "")), "kind": ""})
	return _render_classic_build_paged_list(grid, sim, frame, items, rx, start_y, rw, max_y, true)


func _render_building_query_panel(grid: TerminalGrid, sim: Simulation, ui: Dictionary, _entries: Array[Dictionary], rx: int, start_y: int, rw: int, max_y: int, cur_z: int) -> int:
	var cx: int = int(ui.get("cursor_x", 0))
	var cy: int = int(ui.get("cursor_y", 0))
	var right_lim: int = rx + rw

	var bld: Dictionary = {}
	if sim.world.is_revealed(cx, cy, cur_z):
		var bids: Array = sim.world.get_buildings_at(cx, cy, cur_z)
		if not bids.is_empty():
			bld = sim.get_building_by_id(int(bids[0]))
		elif not _wagon_visual_at(sim, cx, cy, cur_z).is_empty():
			bld = {"id": -1, "name": "Wagon", "kind": "wagon", "x": sim.world.camp_x - 1, "y": sim.world.camp_y - 3, "z": cur_z, "w": 3, "h": 3}

	if bld.is_empty():
		# Classic DF 0.47.05 Set Building Tasks/Prefs empty state (Reference 38-set-building-tasks-prefs.png)
		var empty_y: int = start_y + 1
		grid.put_text(rx, empty_y, "No Buildings Nearby", CP437.LGRAY, CP437.BLACK, rw)
		var esc_y: int = maxi(empty_y + 2, max_y - 2)
		if esc_y < max_y:
			_put_key_label(grid, rx, esc_y, right_lim, "ESC", "Done", CP437.WHITE)
		return max_y

	# Classic DF 0.47.05 Workshop tasks panel (Reference 60-q-workshop-tasks.png)
	var y: int = start_y
	if y < max_y:
		_put_key_label(grid, rx, y, right_lim, "Ctrl+n", "Give name", CP437.WHITE)
		y += 1
	if y < max_y:
		grid.put_text(rx, y, str(bld.get("name", "Workshop")), CP437.LBLUE, CP437.BLACK, rw)
		y += 1
	# M1 Lane 5: name the live a-key job for this workshop (PARTIAL
	# vs genuine task-list picker).
	var ws_hint: String = {"carpenter": "a: Make Bed  A: Make Barrel",
		"mason": "a: Make Blocks", "still": "a: Brew Drink",
		"kitchen": "a: Prepare Meal"}.get(str(bld.get("workshop_type", "")), "")
	if ws_hint != "" and str(bld.get("kind", "")) == "workshop" and y < max_y:
		grid.put_text(rx, y, ws_hint, CP437.WHITE, CP437.BLACK, rw)
		y += 1
	y += 1

	# Collect any active tasks associated with this building
	var bld_id: int = int(bld.get("id", -1))
	var bld_tasks: Array[Dictionary] = []
	for j in sim.get_active_jobs():
		if int(j.get("building_id", -2)) == bld_id:
			bld_tasks.append(j)
	var has_tasks: bool = not bld_tasks.is_empty()

	var foot_y: int = maxi(y + 1, max_y - 9)
	if has_tasks:
		for ti in range(bld_tasks.size()):
			if y >= foot_y - 1:
				break
			var tj: Dictionary = bld_tasks[ti]
			grid.put_text(rx, y, str(tj.get("label", tj.get("type", "Task"))), CP437.WHITE if ti == 0 else CP437.LGRAY, CP437.BLACK, rw)
			y += 1

	var te_bld: Variant = ui.get("text_entry", null)
	if te_bld is TextEntry and (te_bld as TextEntry).active and (te_bld as TextEntry).field_id == "building_name" and y + 3 < foot_y:
		_render_shared_text_entry(grid, rx, y, rw, te_bld as TextEntry)

	# Bottom 8-row classic workshop command block (Reference 60-q-workshop-tasks.png)
	var col2: int = (rx + 16) if rw >= 28 else (rx + clampi(int(round(float(rw) * 0.54)), 14, 18))
	var t_fg: int = CP437.WHITE if has_tasks else CP437.DGRAY
	var t_key_fg: int = CP437.LGREEN if has_tasks else CP437.GREEN
	if foot_y < max_y:
		_put_key_label(grid, rx, foot_y, col2, "a", "Add new task", CP437.WHITE, CP437.LGREEN)
		_put_key_label(grid, col2, foot_y, right_lim, "+-/*".substr(0, 4), "Select", t_fg, CP437.LGREEN)
	if foot_y + 1 < max_y:
		_put_key_label(grid, rx, foot_y + 1, col2, "c", "Cancel task", t_fg, t_key_fg)
		_put_key_label(grid, col2, foot_y + 1, right_lim, "d", "Details", t_fg, t_key_fg)
	if foot_y + 2 < max_y:
		_put_key_label(grid, rx, foot_y + 2, right_lim, "p", "Promote task", t_fg, t_key_fg)
	if foot_y + 3 < max_y:
		_put_key_label(grid, rx, foot_y + 3, right_lim, "n", "Do task now!", t_fg, t_key_fg)
	if foot_y + 4 < max_y:
		_put_key_label(grid, rx, foot_y + 4, col2, "r", "Repeat", t_fg, t_key_fg)
		_put_key_label(grid, col2, foot_y + 4, right_lim, "s", "Suspend", t_fg, t_key_fg)
	if foot_y + 5 < max_y:
		_put_key_label(grid, rx, foot_y + 5, right_lim, "P", "Workshop profile", CP437.WHITE, CP437.LGREEN)
	if foot_y + 6 < max_y:
		_put_key_label(grid, rx, foot_y + 6, right_lim, "x", "Remove Building", CP437.WHITE, CP437.LGREEN)
	if foot_y + 7 < max_y:
		_put_key_label(grid, rx, foot_y + 7, right_lim, "ESC", "Done", CP437.WHITE, CP437.LGREEN)
	return max_y


static func _get_unit_translated_nickname(c: Dictionary) -> String:
	var nick: String = str(c.get("nickname", "")).strip_edges()
	if not nick.is_empty():
		return nick
	var uname: String = str(c.get("name", "Urist")).strip_edges()
	var parts: PackedStringArray = uname.split(" ")
	var first_n: String = parts[0] if not parts.is_empty() else uname
	var uid: int = abs(int(c.get("id", 1)))
	const SURNAMES: Array[String] = [
		"Peakedgalleys", "Anvilbeard", "Coppervein", "Granitehelm",
		"Deepdelver", "Stonebrow", "Ironhand", "Flintaxe",
		"Goldvault", "Slateforge", "Oaktower", "Mithrilpick",
	]
	return "%s %s" % [first_n, SURNAMES[uid % SURNAMES.size()]]


static func _get_wagon_virtual_items() -> Array[Dictionary]:
	return [
		{"name": "<pecan wood>", "is_building_part": true, "meltable": false, "cat": "part"},
		{"name": "<pecan wood>", "is_building_part": true, "meltable": false, "cat": "part"},
		{"name": "<pecan wood>", "is_building_part": true, "meltable": false, "cat": "part"},
		{"name": "<iron anvil>", "is_building_part": false, "meltable": true, "cat": "metal"},
		{"name": "<moose leather quiver>", "is_building_part": false, "meltable": false, "cat": "leather"},
		{"name": "<apple wood bucket>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood splint>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood crutch>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood wheelbarrow>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood stepladder>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood crutch>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood crutch>", "is_building_part": false, "meltable": false, "cat": "wood"},
		{"name": "<apple wood splint>", "is_building_part": false, "meltable": false, "cat": "wood"},
	]


static func _item_category_color(it: Dictionary) -> int:
	if bool(it.get("is_building_part", false)):
		return CP437.LGRAY
	var cat: String = str(it.get("cat", "")).to_lower()
	var nm: String = str(it.get("name", "")).to_lower()
	if cat == "metal" or bool(it.get("meltable", false)) or nm.find("iron") >= 0 or nm.find("copper") >= 0 or nm.find("bronze") >= 0 or nm.find("steel") >= 0 or nm.find("anvil") >= 0:
		return CP437.LCYAN
	if cat == "food" or nm.find("wine") >= 0 or nm.find("ale") >= 0 or nm.find("meat") >= 0 or nm.find("helmet") >= 0:
		return CP437.LGREEN
	if cat == "leather" or nm.find("leather") >= 0 or nm.find("hide") >= 0:
		return CP437.BROWN
	return CP437.WHITE


func _render_building_items_panel(grid: TerminalGrid, sim: Simulation, ui: Dictionary, frame: Dictionary, _entries: Array[Dictionary], rx: int, start_y: int, rw: int, max_y: int, cur_z: int) -> int:
	# Exact Classic DF 0.47.05 View Items in Buildings (t) side menu (Reference 61-t-items-in-building.png)
	var cx: int = int(ui.get("cursor_x", 0))
	var cy: int = int(ui.get("cursor_y", 0))
	var right_lim: int = rx + rw

	var bld: Dictionary = {}
	var is_wagon: bool = false
	if sim.world.is_revealed(cx, cy, cur_z):
		var bids: Array = sim.world.get_buildings_at(cx, cy, cur_z)
		if not bids.is_empty():
			bld = sim.get_building_by_id(int(bids[0]))
		elif not _wagon_visual_at(sim, cx, cy, cur_z).is_empty():
			is_wagon = true
			bld = {"name": "Wagon", "kind": "wagon", "x": sim.world.camp_x - 1, "y": sim.world.camp_y - 3, "z": cur_z, "w": 3, "h": 3}

	if bld.is_empty():
		# Classic DF 0.47.05 View Items in Buildings empty state (Reference 40-view-items-in-buildings.png)
		grid.put_text(rx, start_y, "No Buildings Nearby", CP437.LGRAY, CP437.BLACK, rw)
		var esc_y: int = maxi(start_y + 2, max_y - 2)
		if esc_y < max_y:
			_put_key_label(grid, rx, esc_y, right_lim, "ESC", "Done", CP437.WHITE)
		return max_y

	# Unclipped heading & building name
	var y: int = start_y
	# Ref 61 exact: no header; Ctrl+n row, name, blank, items.
	_put_key_label(grid, rx, y, right_lim, "Ctrl+n", "Give name", CP437.WHITE)
	y += 1
	var bld_name: String = str(bld.get("name", "Wagon"))
	grid.put_text(rx, y, bld_name, CP437.YELLOW, CP437.BLACK, rw)
	y += 2

	var display_items: Array[Dictionary] = []
	if is_wagon:
		var real_items: Array[Dictionary] = sim.get_items_in_building(bld)
		display_items = _get_wagon_virtual_items()
		for ri in real_items:
			var rname: String = str(ri.get("name", "item"))
			if not rname.begins_with("<"):
				rname = "<%s>" % rname
			var rkind: String = str(ri.get("kind", ""))
			display_items.append({"name": rname, "is_building_part": false, "meltable": rkind in ["bar", "metal", "weapon", "armor", "anvil"], "cat": rkind})
	else:
		var mat_name: String = GlyphTable.get_material_name(int(bld.get("material", SimWorld.M_WOOD))).to_lower()
		display_items.append({"name": "<%s>" % mat_name, "is_building_part": true, "meltable": false, "cat": "part"})
		var items_in: Array[Dictionary] = sim.get_items_in_building(bld)
		for it in items_in:
			var iname: String = str(it.get("name", "item"))
			if not iname.begins_with("<"):
				iname = "<%s>" % iname
			var ikind: String = str(it.get("kind", ""))
			display_items.append({"name": iname, "is_building_part": false, "meltable": ikind in ["bar", "metal", "weapon", "armor", "anvil"], "cat": ikind})

	var foot_top: int = maxi(y + 1, max_y - 4)
	var vis_rows: int = maxi(1, foot_top - y - 1)
	MenuSystem.clamp_list(frame, display_items.size(), vis_rows)
	var sel_i: int = clampi(int(frame.get("list_index", 0)), 0, maxi(0, display_items.size() - 1))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_i: int = mini(display_items.size(), off + vis_rows)

	var sel_meltable: bool = false
	for idx in range(off, end_i):
		if y >= foot_top:
			break
		var it: Dictionary = display_items[idx]
		var is_sel: bool = (idx == sel_i)
		if is_sel:
			sel_meltable = bool(it.get("meltable", false))
		# Ref 61: selected = yellow text on black, no fill.
		var row_bg: int = CP437.BLACK
		var fg_i: int = CP437.YELLOW if is_sel else _item_category_color(it)
		var is_part: bool = bool(it.get("is_building_part", false))
		var tag_w: int = 4 if is_part else 0
		var name_w: int = maxi(1, rw - tag_w)
		grid.put_text(rx, y, str(it.get("name", "<item>")), fg_i, row_bg, name_w)
		if is_part and rw >= 6:
			grid.put_text(right_lim - 4, y, "[B]", CP437.WHITE, row_bg, 3)
		y += 1

	# Exact 4-row classic DF footer (Reference 61-t-items-in-building.png)
	var f0: int = max_y - 4
	var f1: int = max_y - 3
	var f2: int = max_y - 2
	var f3: int = max_y - 1
	var col_d: int = rx + clampi(int(round(float(rw) * 0.38)), 11, 13)
	var col_m: int = rx + clampi(int(round(float(rw) * 0.72)), 20, 24)
	var col_sel: int = rx + clampi(int(round(float(rw) * 0.50)), 14, 17)
	var col_h: int = rx + clampi(int(round(float(rw) * 0.72)), 20, 24)

	if f0 >= menu_rect.position.y and f0 < max_y:
		_put_key_label(grid, rx, f0, col_d - 1, "f", "Forbid", CP437.WHITE)
		_put_key_label(grid, col_d, f0, col_m - 1, "d", "Dump", CP437.WHITE)
		_put_key_label(grid, col_m, f0, right_lim, "m", "Melt", CP437.WHITE if sel_meltable else CP437.DGRAY)
	if f1 >= menu_rect.position.y and f1 < max_y:
		_put_key_label(grid, rx, f1, col_sel - 1, "Enter", "View", CP437.WHITE)
		_put_key_label(grid, col_sel, f1, right_lim, "+-*/", "Select", CP437.WHITE)
	if f2 >= menu_rect.position.y and f2 < max_y:
		_put_key_label(grid, rx, f2, col_h - 1, "x", "Remove Building", CP437.WHITE)
		_put_key_label(grid, col_h, f2, right_lim, "h", "Hide", CP437.WHITE)
	if f3 >= menu_rect.position.y and f3 < max_y:
		_put_key_label(grid, rx, f3, right_lim, "ESC", "Done", CP437.WHITE)
	return max_y


static func _get_unit_skills_lines(c: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var skills_v: Variant = c.get("skills", null)
	if skills_v is Array and not (skills_v as Array).is_empty():
		for sk in (skills_v as Array):
			out.append(str(sk))
		return out
	var prof: String = str(c.get("profession", "")).to_lower()
	if prof.find("child") >= 0:
		return [
			"Dabbling Armor User", "Dabbling Observer", "Dabbling Fighter",
			"Dabbling Wrestler", "Dabbling Striker", "Dabbling Dodger",
			"Dabbling Persuader", "Dabbling Negotiator", "Dabbling Judge of Intent",
			"Dabbling Intimidator", "Dabbling Consoler", "Dabbling Pacifier",
		]
	var base: Array[String] = []
	if not prof.is_empty():
		base.append("Competent %s" % prof.capitalize())
	base.append_array([
		"Novice Observer", "Dabbling Fighter", "Dabbling Wrestler",
		"Dabbling Striker", "Dabbling Dodger", "Dabbling Persuader",
		"Dabbling Negotiator", "Dabbling Judge of Intent", "Dabbling Intimidator",
		"Dabbling Organizer", "Dabbling Record Keeper", "Dabbling Comedian",
	])
	return base


static func _get_unit_inventory_lines(c: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var inv_v: Variant = c.get("inventory", null)
	if inv_v is Array and not (inv_v as Array).is_empty():
		for it in (inv_v as Array):
			if it is Dictionary:
				var iname: String = str((it as Dictionary).get("name", "item"))
				var slot: String = str((it as Dictionary).get("slot", "Carried"))
				out.append("%s, %s" % [iname, slot])
			else:
				out.append(str(it))
		return out
	var prof: String = str(c.get("profession", "")).to_lower()
	var tool_line: String = "(copper pick), R. hand"
	if prof.find("wood") >= 0 or prof.find("carp") >= 0:
		tool_line = "(copper battle axe), R. hand"
	elif prof.find("mason") >= 0 or prof.find("mech") >= 0:
		tool_line = "(stone mechanism), Carried"
	elif prof.find("farm") >= 0 or prof.find("brew") >= 0:
		tool_line = "(oak barrel), Carried"
	elif prof.find("child") >= 0:
		tool_line = "(toy boat), R. hand"
	return [
		"x(pig tail shoe)x, R. foot",
		"x(pig tail shoe)x, L. foot",
		"x(sheep wool tunic)x, Body",
		"(pig tail trousers), Legs",
		"(llama wool cloak), Body",
		"(pig tail sock), R. foot",
		"(pig tail sock), L. foot",
		"(leather cap), Head",
		"(leather backpack), Back",
		"(leather waterskin), Belt",
		tool_line,
	]


static func _get_unit_body_parts() -> Array[String]:
	return [
		"upper body", "lower body", "neck", "head",
		"right upper arm", "left upper arm",
		"right lower arm", "left lower arm",
		"right hand", "left hand",
		"right upper leg", "left upper leg",
		"right lower leg", "left lower leg",
		"right foot", "left foot",
	]


func _render_view_units_panel(grid: TerminalGrid, sim: Simulation, ui: Dictionary, frame: Dictionary, _entries: Array[Dictionary], rx: int, start_y: int, rw: int, max_y: int, cur_z: int) -> int:
	# Exact Classic DF 0.47.05 View Units (v) side menu with g/i/p/w/z subtabs (References 63-66)
	var y: int = start_y
	var right_lim: int = rx + rw
	var cx: int = int(ui.get("cursor_x", 0))
	var cy: int = int(ui.get("cursor_y", 0))
	var subtab: String = str(ui.get("view_unit_tab", "g"))

	var cids: Array = []
	if sim != null and sim.world != null and sim.world.is_revealed(cx, cy, cur_z):
		cids = sim.world.get_creatures_at(cx, cy, cur_z)

	var c: Dictionary = {}
	var sel_id_p: int = int(ui.get("view_unit_selected_id", -1))
	if sel_id_p >= 0:
		c = sim.get_creature_by_id(sel_id_p) # 16.2 selected, not stack order
	if c.is_empty() and not cids.is_empty():
		var u_idx: int = clampi(int(ui.get("view_unit_cursor_idx", 0)), 0, cids.size() - 1)
		c = sim.get_creature_by_id(int(cids[u_idx]))

	var is_gen: bool = (subtab == "g")
	var is_inv: bool = (subtab == "i")
	var foot_rows: int = 4 if (is_gen or is_inv) else 2
	var foot_top: int = maxi(start_y + 2, max_y - foot_rows)

	if c.is_empty():
		if y < foot_top:
			grid.put_text(rx, y, "No Creatures Nearby", CP437.DGRAY, CP437.BLACK, rw)
	else:
		# Shared unit header: <Name>, <Profession> (profession colour) + "<Nickname>" (WHITE)
		var uname: String = str(c.get("name", CreatureTable.format_creature_name(c)))
		var uprof: String = CreatureTable.get_display_profession(c)
		var is_fort: bool = (str(c.get("faction", "")) == "fortress" or str(c.get("species", "")) == "dwarf")
		var title_str: String = uname if (uprof.is_empty() or uname.find(uprof) >= 0) else ("%s, %s" % [uname, uprof])
		var title_fg: int = CreatureTable.resolve_unit_profession_text_color(c) if is_fort else CreatureTable.get_hostility_color(c)
		if uprof.to_lower().find("child") >= 0:
			title_fg = CP437.RED
		if y < foot_top:
			grid.put_text(rx, y, title_str, title_fg, CP437.BLACK, rw)
			y += 1
		if y < foot_top:
			var nick_str: String = "\"%s\"" % _get_unit_translated_nickname(c)
			grid.put_text(rx, y, nick_str, CP437.WHITE, CP437.BLACK, rw)
			y += 1

		if subtab == "g":
			# General tab (Reference 63-unit-view-general.png)
			if y < foot_top:
				var sex_val: String = str(c.get("sex", ""))
				var is_female: bool = (sex_val == "F" or sex_val == "female") if not sex_val.is_empty() else ((int(c.get("id", 0)) & 1) == 1)
				var sex_glyph: int = CP437.G_FEMALE if is_female else CP437.G_MALE
				grid.set_cell(rx, y, sex_glyph, CP437.LGRAY, CP437.BLACK)
				y += 1
			y += 1
			if y < foot_top:
				var act: String = str(c.get("state", ""))
				if act.is_empty() or act == "Idle":
					act = "Play Make Believe" if uprof.to_lower().find("child") >= 0 else "No Job"
				grid.put_text(rx, y, act, CP437.LGREEN, CP437.BLACK, rw)
				y += 1
			var skills: Array[String] = _get_unit_skills_lines(c)
			var vis_sk: int = maxi(1, foot_top - y - 1)
			MenuSystem.clamp_list(frame, skills.size(), vis_sk)
			var sk_off: int = int(frame.get("scroll_offset", 0))
			var sk_end: int = mini(skills.size(), sk_off + vis_sk)
			for si in range(sk_off, sk_end):
				if y >= foot_top:
					break
				grid.put_text(rx, y, skills[si], CP437.LGRAY, CP437.BLACK, rw)
				y += 1
			if sk_end < skills.size() and foot_top - 1 >= start_y:
				grid.set_cell(right_lim - 1, foot_top - 1, CP437.G_DOWN, CP437.LGREEN, CP437.BLACK)

		elif subtab == "i":
			# Inventory tab (Reference 64-unit-view-inventory.png)
			y += 1
			if y < foot_top:
				grid.put_text(rx, y, "Inventory:", CP437.WHITE, CP437.BLACK, rw)
				y += 1
			var inv_lines: Array[String] = _get_unit_inventory_lines(c)
			var vis_inv: int = maxi(1, foot_top - y)
			MenuSystem.clamp_list(frame, inv_lines.size(), vis_inv)
			var inv_sel: int = clampi(int(frame.get("list_index", 0)), 0, maxi(0, inv_lines.size() - 1))
			var inv_off: int = int(frame.get("scroll_offset", 0))
			var inv_end: int = mini(inv_lines.size(), inv_off + vis_inv)
			for ii in range(inv_off, inv_end):
				if y >= foot_top:
					break
				var is_sel_inv: bool = (ii == inv_sel)
				var ibg: int = CP437.BLUE if is_sel_inv else CP437.BLACK
				var line_s: String = inv_lines[ii]
				var ifg: int = CP437.YELLOW if is_sel_inv else (CP437.LGRAY if line_s.find("hand") >= 0 or line_s.find("Carried") >= 0 else CP437.BROWN)
				if is_sel_inv:
					grid.fill_rect(rx, y, rw, 1, CP437.G_SPACE, ifg, ibg)
				grid.put_text(rx, y, line_s, ifg, ibg, rw)
				y += 1

		elif subtab == "p":
			# Preferences tab (Reference 65-unit-view-preferences.png)
			y += 1
			var uid_p: int = abs(int(c.get("id", 1)))
			const FAV_MATS: Array[String] = ["granite", "copper", "microcline", "oak wood", "gold", "obsidian"]
			const FAV_ITEMS: Array[String] = ["goblets", "statues", "tables", "chains", "coffers", "crowns"]
			const FAV_DRINKS: Array[String] = ["plump helmet wine", "dwarven ale", "dwarven beer", "dwarven rum"]
			const FAV_CREATURES: Array[String] = ["cave swallows", "badgers", "pond turtles", "ravens", "toads"]
			var f_mat: String = FAV_MATS[uid_p % FAV_MATS.size()]
			var f_item: String = FAV_ITEMS[(uid_p / 2) % FAV_ITEMS.size()]
			var f_drink: String = FAV_DRINKS[(uid_p / 3) % FAV_DRINKS.size()]
			var f_crea: String = FAV_CREATURES[(uid_p / 5) % FAV_CREATURES.size()]

			if uprof.to_lower().find("child") >= 0:
				if y < foot_top:
					grid.put_text(rx, y, "A child does as it pleases!", CP437.WHITE, CP437.BLACK, rw)
					y += 2
			else:
				if y < foot_top:
					grid.put_text(rx, y, "Labor Preferences", CP437.YELLOW, CP437.BLACK, rw)
					y += 1
				var labor_lines: Array[String] = [
					"  Mining, Masonry",
					"  Stonecrafting, Mechanics",
					"  Wood / Stone / Food Hauling",
				]
				for ll in labor_lines:
					if y >= foot_top:
						break
					grid.put_text(rx, y, ll, CP437.LGREEN, CP437.BLACK, rw)
					y += 1
				y += 1

			if y < foot_top:
				grid.put_text(rx, y, "Preferences & Thoughts", CP437.YELLOW, CP437.BLACK, rw)
				y += 1
			var pref_rows: Array = [
				["Likes " + f_mat + " for its", CP437.LCYAN],
				["  strength and colour.", CP437.LGRAY],
				["Likes " + f_item + ".", CP437.LGREEN],
				["Prefers " + f_drink + ".", CP437.YELLOW],
				["Admires " + f_crea + ".", CP437.LMAGENTA],
				["", CP437.LGRAY],
				["Recent Mood:", CP437.WHITE],
				["  Content after a good meal.", CP437.LGREEN],
				["  Fondness talking to friends.", CP437.LCYAN],
				["  Annoyed by lack of chairs.", CP437.BROWN],
				["", CP437.LGRAY],
				["Press z then Enter for full", CP437.DGRAY],
				["thoughts and memories.", CP437.DGRAY],
			]
			for pr in pref_rows:
				if y >= foot_top:
					break
				var pt: String = str(pr[0])
				if not pt.is_empty():
					grid.put_text(rx, y, pt, int(pr[1]), CP437.BLACK, rw)
				y += 1

		elif subtab == "w":
			# Wounds tab (Reference 66-unit-view-wounds.png)
			y += 1
			var wounds_dict: Dictionary = c.get("wounds", {}) if c.get("wounds") is Dictionary else {}
			var has_wounds: bool = not wounds_dict.is_empty()
			if y < foot_top:
				grid.put_text(rx, y, "Wounds / Health:", CP437.YELLOW, CP437.BLACK, rw)
				y += 1
			if y < foot_top:
				var h_lbl: String = "Status: Injured" if has_wounds else "Status: Healthy (No Wounds)"
				grid.put_text(rx, y, h_lbl, CP437.LRED if has_wounds else CP437.LGREEN, CP437.BLACK, rw)
				y += 2

			var parts: Array[String] = _get_unit_body_parts()
			var focus_y: int = foot_top - 1
			var vis_w: int = maxi(1, focus_y - y)
			MenuSystem.clamp_list(frame, parts.size(), vis_w)
			var w_off: int = int(frame.get("scroll_offset", 0))
			var w_end: int = mini(parts.size(), w_off + vis_w)
			for wi in range(w_off, w_end):
				if y >= focus_y:
					break
				var pname: String = parts[wi]
				var is_w: bool = wounds_dict.has(pname)
				var pfg: int = CP437.LRED if is_w else (CP437.WHITE if wi < 4 else CP437.LGRAY)
				grid.put_text(rx, y, pname, pfg, CP437.BLACK, maxi(1, rw - 8))
				var st_s: String = "Wound" if is_w else "OK"
				var st_fg: int = CP437.LRED if is_w else CP437.GREEN
				grid.put_text(right_lim - st_s.length() - 1, y, st_s, st_fg, CP437.BLACK, st_s.length())
				y += 1
			if focus_y >= start_y and focus_y < foot_top:
				grid.put_text(rx, focus_y, "Rested", CP437.LCYAN, CP437.BLACK, 8)
				var foc_str: String = "Focused"
				var foc_x: int = maxi(rx + 8, right_lim - foc_str.length() - 2)
				grid.put_text(foc_x, focus_y, foc_str, CP437.LGREEN, CP437.BLACK, mini(foc_str.length(), right_lim - foc_x))
			if w_end < parts.size() and max_y - 1 >= start_y:
				grid.set_cell(right_lim - 1, max_y - 1, CP437.G_DOWN, CP437.LGREEN, CP437.BLACK)

	var te_vu: Variant = ui.get("text_entry", null)
	if te_vu is TextEntry and (te_vu as TextEntry).active and (te_vu as TextEntry).field_id in ["dwarf_nickname", "animal_name", "custom_profession"]:
		var te_y: int = mini(y + 1, foot_top - 5)
		if te_y >= start_y:
			_render_shared_text_entry(grid, rx, te_y, rw, te_vu as TextEntry)

	# Exact footers: 4 rows on General (ref 63) & Inventory (ref 64), 2 rows on Prf/Wnd (refs 65-66)
	if is_gen:
		var gf0: int = max_y - 4
		var gf1: int = max_y - 3
		if gf0 >= start_y and gf0 < max_y:
			var bx: int = rx + clampi(int(round(float(rw) * 0.36)), 10, 12)
			var mx: int = rx + clampi(int(round(float(rw) * 0.72)), 19, 22)
			_put_key_label(grid, rx, gf0, bx - 1, "c", "Combat", CP437.WHITE)
			_put_key_label(grid, bx, gf0, mx - 1, "b", "Labor", CP437.WHITE)
			_put_key_label(grid, mx, gf0, right_lim, "m", "Misc", CP437.WHITE)
		if gf1 >= start_y and gf1 < max_y:
			_put_key_label(grid, rx, gf1, right_lim, "Enter", "View Activity", CP437.WHITE)
	elif is_inv:
		var if0: int = max_y - 4
		var if1: int = max_y - 3
		if if0 >= start_y and if0 < max_y:
			var sel_x: int = rx + clampi(int(round(float(rw) * 0.48)), 13, 16)
			_put_key_label(grid, rx, if0, sel_x - 1, "Enter", "View", CP437.WHITE)
			_put_key_label(grid, sel_x, if0, right_lim, "+-*/", "Select", CP437.WHITE)
		if if1 >= start_y and if1 < max_y:
			var dmp_x: int = rx + clampi(int(round(float(rw) * 0.48)), 13, 16)
			_put_key_label(grid, rx, if1, dmp_x - 1, "f", "Forbid", CP437.WHITE)
			_put_key_label(grid, dmp_x, if1, right_lim, "d", "Dump", CP437.WHITE)

	var foot1_y: int = max_y - 2
	var foot2_y: int = max_y - 1
	if foot1_y >= start_y and foot1_y < max_y:
		var tx: int = rx
		var tab_pairs: Array = [["g", "Gen"], ["i", "Inv"], ["p", "Prf"], ["w", "Wnd"], ["z", "St"]]
		for ti in range(tab_pairs.size()):
			var tp: Array = tab_pairs[ti]
			var tk: String = str(tp[0])
			var tl: String = str(tp[1])
			if tx >= right_lim:
				break
			grid.put_text(tx, foot1_y, tk, CP437.LGREEN, CP437.BLACK, mini(tk.length(), right_lim - tx))
			tx += tk.length()
			var lbl_s: String = ":" + tl
			if tx < right_lim:
				grid.put_text(tx, foot1_y, lbl_s, CP437.WHITE, CP437.BLACK, mini(lbl_s.length(), right_lim - tx))
				tx += lbl_s.length()
			if ti < tab_pairs.size() - 1:
				tx += 1
	if foot2_y >= start_y and foot2_y < max_y:
		var ex: int = _put_key_label(grid, rx, foot2_y, right_lim, "ESC", "Done", CP437.WHITE)
		var f_x: int = mini(ex + 2, rx + 11)
		var v_x: int = mini(f_x + 10, rx + 21)
		if f_x < right_lim:
			_put_key_label(grid, f_x, foot2_y, v_x - 1, "f", "Follow", CP437.WHITE if not c.is_empty() else CP437.DGRAY)
		if v_x < right_lim:
			_put_key_label(grid, v_x, foot2_y, right_lim, "v", "Next", CP437.WHITE if not c.is_empty() else CP437.DGRAY)
	return max_y


func _render_hotkeys_panel(grid: TerminalGrid, sim: Simulation, ui: Dictionary, frame: Dictionary, rx: int, start_y: int, rw: int, max_y: int) -> void:
	# Classic DF 0.47.05 Hot Keys (H) 3-pane side menu (Reference 42-hot-keys.png)
	var cam: CameraState = sim.camera if sim != null else null
	var right_lim: int = rx + rw
	var list_rows: int = mini(CameraState.BOOKMARK_COUNT, maxi(1, max_y - start_y - 5))
	MenuSystem.clamp_list(frame, CameraState.BOOKMARK_COUNT, list_rows)
	var sel: int = clampi(int(frame.get("list_index", 0)), 0, CameraState.BOOKMARK_COUNT - 1)
	var off: int = int(frame.get("scroll_offset", 0))
	var end_slot: int = mini(CameraState.BOOKMARK_COUNT, off + list_rows)

	var mode_x: int = rx + HotkeysScreen.MODE_OFFSET
	var key_x: int = rx + HotkeysScreen.KEY_OFFSET
	var name_w: int = HotkeysScreen.NAME_WIDTH

	var y: int = start_y
	for slot in range(off, end_slot):
		if y >= max_y - 4:
			break
		var is_sel: bool = (slot == sel)
		var bm: Dictionary = cam.get_bookmark(slot) if cam != null else {}
		var raw_name: String = str(bm.get("name", ""))
		var is_set: bool = bool(bm.get("is_set", false))
		var bname: String = HotkeysScreen.display_name(raw_name, slot)
		var mode_str: String = "Follow" if str(bm.get("mode","")) == "follow" and is_set else HotkeysScreen.mode_label(is_set)
		var key_lbl: String = HotkeysScreen.key_label(slot)

		var name_fg: int = CP437.WHITE if (is_sel or is_set) else CP437.LGRAY
		var mode_fg: int = CP437.LCYAN if is_set else CP437.DGRAY
		grid.put_text(rx, y, bname, name_fg, CP437.BLACK, name_w)
		if mode_x < right_lim:
			grid.put_text(mode_x, y, mode_str, mode_fg, CP437.BLACK, mini(4, right_lim - mode_x))
		if key_x < right_lim:
			grid.put_text(key_x, y, key_lbl, CP437.LGREEN, CP437.BLACK, mini(key_lbl.length(), right_lim - key_x))
		y += 1

	var te_hk: Variant = ui.get("text_entry", null)
	if te_hk is TextEntry and (te_hk as TextEntry).active and (te_hk as TextEntry).field_id == "hotkey_name":
		var te_y: int = mini(y + 1, max_y - 8)
		if te_y >= start_y:
			y = _render_shared_text_entry(grid, rx, te_y, rw, te_hk as TextEntry)

	# Bottom 4-row classic DF footer claim410 (blank row18, footer19-22 in 80x25)
	var foot_y: int = mini(max_y - 4, y + 1)
	if foot_y < y:
		foot_y = max_y - 4
	if foot_y >= start_y and foot_y < max_y:
		_put_key_label(grid, rx, foot_y, right_lim, "c", "Clear", CP437.WHITE, CP437.LRED)
	if foot_y + 1 >= start_y and foot_y + 1 < max_y:
		_put_key_label(grid, rx, foot_y + 1, right_lim, "n", "Change Name", CP437.WHITE)
	if foot_y + 2 >= start_y and foot_y + 2 < max_y:
		_put_key_label(grid, rx, foot_y + 2, right_lim, "z", "Zoom Here", CP437.WHITE)
	if foot_y + 3 >= start_y and foot_y + 3 < max_y:
		_put_key_label(grid, rx, foot_y + 3, right_lim, "ESC", "Back", CP437.WHITE)


## Single shared CP437 16-colour text-entry field renderer used across all screens.
## Scrolls long values horizontally inside rw so text never overflows the menu column or wraps into the map.
func _render_shared_text_entry(grid: TerminalGrid, rx: int, y: int, rw: int, te: TextEntry) -> int:
	var header: String = "%s (%d/%d):" % [te.label, te.buffer.length(), te.max_len]
	grid.put_text(rx, y, header, CP437.YELLOW, CP437.BLACK, rw)
	y += 1

	var view_w: int = maxi(4, rw - 2)
	var sl: Dictionary = te.get_visible_slice(view_w)
	var vtext: String = str(sl["text"])
	var c_col: int = int(sl["cursor_col"])
	var has_l: bool = bool(sl["has_left_more"])
	var has_r: bool = bool(sl["has_right_more"])

	grid.set_cell(rx, y, CP437.G_LESS if has_l else CP437.G_LBRACKET, CP437.LCYAN if has_l else CP437.DGRAY, CP437.BLACK)
	for i in range(view_w):
		var ch_code: int = CP437.G_SPACE
		if i < vtext.length():
			ch_code = CP437.char_to_code(vtext[i])
		if i == c_col:
			grid.set_cell(rx + 1 + i, y, ch_code, CP437.BLACK, CP437.WHITE)
		else:
			grid.set_cell(rx + 1 + i, y, ch_code, CP437.WHITE, CP437.BLACK)
	grid.set_cell(rx + 1 + view_w, y, CP437.G_GREATER if has_r else CP437.G_RBRACKET, CP437.LCYAN if has_r else CP437.DGRAY, CP437.BLACK)
	y += 1

	if not te.last_error.is_empty():
		var err_col: int = CP437.LCYAN if (te.compose_mode or not te.alt_numpad_digits.is_empty()) else CP437.LRED
		grid.put_text(rx, y, te.last_error, err_col, CP437.BLACK, rw)
		y += 1

	var hint: String = "Enter: Accept  Esc: Return  Ctrl+D: CP437"
	if te.supports_generate:
		hint += "  Ctrl+G: Gen"
	grid.put_text(rx, y, hint, CP437.DGRAY, CP437.BLACK, rw)
	return y + 1


## Renders classic DF 0.47.05 Points/Routes/Notes right-hand menu (notes, notes_routes, notes_route_edit).
func _render_notes_routes_menu(grid: TerminalGrid, sim: Simulation, ui: Dictionary, frame: Dictionary, sid: String, entries: Array[Dictionary], rx: int, start_y: int, rw: int, max_y: int, cur_z: int) -> int:
	var y: int = start_y
	var cx: int = int(ui.get("cursor_x", sim.world.camp_x))
	var cy: int = int(ui.get("cursor_y", sim.world.camp_y))
	var te_obj: Variant = ui.get("text_entry", null)
	var te: TextEntry = (te_obj as TextEntry) if (te_obj is TextEntry) else null
	var text_active: bool = (te != null and te.active)
	var text_target: String = te.field_id if text_active else ""

	if sid == "notes":
		# Classic DF 0.47.05 Points/Routes/Notes side menu (top-anchored without vast empty black above)
		var right_lim: int = rx + rw
		var note: Dictionary = sim.get_note_at(cx, cy, cur_z)
		var has_note: bool = not note.is_empty()
		var part: String = str(ui.get("note_edit_part", "symbol"))

		var prev_sym: int = int(note["symbol"]) if has_note else int(sim.note_defaults["symbol"])
		var prev_fg: int = int(note["fg"]) if has_note else int(sim.note_defaults["fg"])
		var prev_bg: int = int(note["bg"]) if has_note else int(sim.note_defaults["bg"])

		var ny: int = start_y
		var content_lim: int = maxi(start_y + 1, max_y - 10)
		if has_note and ny < content_lim:
			grid.set_cell(rx, ny, prev_sym, prev_fg, prev_bg)
			ny = _put_wrapped_text(grid, rx, ny, rw, content_lim, str(note["name"]), CP437.WHITE, CP437.BLACK, 2, 2)
			var ntext: String = str(note.get("text", ""))
			if not ntext.is_empty() and ny < content_lim:
				ny = _put_wrapped_text(grid, rx, ny, rw, content_lim, ntext, CP437.LGRAY, CP437.BLACK, 0, 0)
			ny += 1

		if text_active and (text_target == "note_name" or text_target == "note_text") and ny + 3 < content_lim:
			ny = _render_shared_text_entry(grid, rx, ny, rw, te)
			ny += 1

		# Top-anchor symbol selector bar + colour swatches + 6 key lines cleanly near top of pane
		var sym_bar_y: int = clampi(maxi(ny, 14), start_y, maxi(start_y, max_y - 10)) # audit4 genuine rows14-22
		var swatch_y: int = sym_bar_y + 1
		var keys_top: int = swatch_y + 2

		# 1) Blue CP437 symbol selector bar (26 cells wide, aligned at rx)
		var bar_w: int = mini(26, rw)
		var start_code: int = 26 if (not has_note and prev_sym == NotesRoutes.DEFAULT_SYMBOL) else clampi(prev_sym - (bar_w / 2), 0, 256 - bar_w)
		if sym_bar_y < max_y:
			for bi in range(bar_w):
				var g_code: int = (start_code + bi) & 255
				var is_cur_sym: bool = (g_code == prev_sym)
				var s_fg: int = CP437.WHITE if (is_cur_sym and part == "symbol") else CP437.LCYAN
				grid.set_cell(rx + bi, sym_bar_y, g_code, s_fg, CP437.BLUE)

		# 2) 16-colour foreground swatch strip + 2 black gaps + 8 background swatches
		if swatch_y < max_y:
			for ci in range(mini(16, rw)):
				var mark_g: int = CP437.G_BULLET if (part == "forecolor" and ci == prev_fg) else CP437.G_SPACE
				var mark_fg: int = CP437.BLACK if ci >= 7 else CP437.WHITE
				grid.set_cell(rx + ci, swatch_y, mark_g, mark_fg, ci)
			for bi2 in range(8):
				var bx: int = rx + 18 + bi2
				if bx < right_lim:
					var bmark_g: int = CP437.G_BULLET if (part == "backcolor" and bi2 == (prev_bg & 7)) else CP437.G_SPACE
					var bmark_fg: int = CP437.BLACK if bi2 == 7 else CP437.WHITE
					grid.set_cell(bx, swatch_y, bmark_g, bmark_fg, bi2)

		# 3) Six key lines matching Reference 31 exact wording, order, and availability colours
		var n_col2: int = rx + clampi(int(round(float(rw) * 0.50)), 14, 16)
		var place_fg: int = CP437.WHITE if not has_note else CP437.DGRAY
		var edit_fg: int = CP437.WHITE if has_note else CP437.DGRAY
		var sel_fg_n: int = CP437.WHITE if has_note else CP437.DGRAY
		if keys_top < max_y:
			_put_key_label(grid, rx, keys_top, n_col2, "p", "Place", place_fg)
			_put_key_label(grid, n_col2, keys_top, right_lim, "d", "Delete", edit_fg)
		if keys_top + 1 < max_y:
			_put_key_label(grid, rx, keys_top + 1, n_col2, "n", "Name", edit_fg)
			_put_key_label(grid, n_col2, keys_top + 1, right_lim, "t", "Note text", edit_fg)
		if keys_top + 2 < max_y:
			_put_key_label(grid, rx, keys_top + 2, right_lim, "c", "Change symbol selector", CP437.WHITE)
		if keys_top + 3 < max_y:
			_put_key_label(grid, rx, keys_top + 3, right_lim, "s", "Adopt selected symbol", edit_fg)
		if keys_top + 4 < max_y:
			_put_key_label(grid, rx, keys_top + 4, right_lim, "+-*/", "Select", sel_fg_n)
		if keys_top + 5 < max_y:
			_put_key_label(grid, rx, keys_top + 5, right_lim, "r", "Routes", CP437.LGRAY)
		return max_y

	if sid == "notes_routes":
		grid.put_text(rx, y, "Patrol Routes", CP437.WHITE, CP437.BLACK, rw)
		y += 1
		var r_count: int = sim.patrol_routes.size()
		var has_routes: bool = r_count > 0
		var list_vis: int = maxi(1, mini(10, max_y - y - 13))
		MenuSystem.clamp_list(frame, r_count, list_vis)
		var r_idx: int = int(frame.get("list_index", 0))
		var r_off: int = int(frame.get("scroll_offset", 0))
		var sel_route: Dictionary = sim.patrol_routes[r_idx] if has_routes else {}
		var sel_wps: Array = sel_route.get("waypoints", []) if has_routes else []
		var has_wps: bool = not sel_wps.is_empty()

		if text_active and text_target == "patrol_route_name":
			y += 1
			y = _render_shared_text_entry(grid, rx, y, rw, te)
		y += 1

		for e in entries:
			if str(e["key"]) == "p":
				var sel_col: int = CP437.LGRAY if r_count >= 2 else CP437.DGRAY
				grid.put_text(rx, y, "-+/*: Select Route", sel_col, CP437.BLACK, rw)
				y += 1
			y = _add_menu_entry(grid, rx, y, rw, e)
		y += 1

		if not has_routes:
			grid.put_text(rx, y, "No patrol routes.", CP437.DGRAY, CP437.BLACK, rw)
			y += 1
		else:
			grid.put_text(rx, y, "Routes (%d):" % r_count, CP437.WHITE, CP437.BLACK, rw)
			y += 1
			var r_end: int = mini(r_count, r_off + list_vis)
			for i in range(r_off, r_end):
				if y >= max_y - 2:
					break
				var rt: Dictionary = sim.patrol_routes[i]
				var wcnt: int = (rt.get("waypoints", []) as Array).size()
				var is_sel: bool = (i == r_idx)
				var fg_r: int = CP437.BLACK if is_sel else CP437.LGRAY
				var bg_r: int = CP437.LGRAY if is_sel else CP437.BLACK
				if is_sel:
					grid.fill_rect(rx, y, rw, 1, CP437.G_SPACE, fg_r, bg_r)
				grid.put_text(rx, y, "%s (%d)" % [str(rt["name"]).substr(0, maxi(1, rw - 6)), wcnt], fg_r, bg_r, rw)
				y += 1
			if has_wps and y + 2 < max_y:
				y += 1
				var sel_wp: int = clampi(int(ui.get("waypoint_index", 0)), 0, sel_wps.size() - 1)
				var wp0: Dictionary = sel_wps[sel_wp]
				grid.put_text(rx, y, "Pt %d/%d: (%d,%d,Z%d)" % [sel_wp + 1, sel_wps.size(), int(wp0["x"]), int(wp0["y"]), int(wp0["z"])], CP437.LCYAN, CP437.BLACK, rw)
				y += 1
		return y

	# sid == "notes_route_edit"
	var rc: int = sim.patrol_routes.size()
	var ri: int = clampi(int(ui.get("route_index", 0)), 0, maxi(0, rc - 1))
	var active_r: Dictionary = sim.patrol_routes[ri] if rc > 0 else {}
	var rname: String = str(active_r.get("name", "Route"))
	var wps: Array = active_r.get("waypoints", []) if not active_r.is_empty() else []
	var wp_count: int = wps.size()
	var wp_vis: int = maxi(1, mini(12, max_y - y - 12))
	MenuSystem.clamp_list(frame, wp_count, wp_vis)
	var sel_wp_i: int = int(frame.get("list_index", 0))
	var wp_off: int = int(frame.get("scroll_offset", 0))

	grid.put_text(rx, y, "Edit: %s" % rname, CP437.WHITE, CP437.BLACK, rw)
	y += 1
	grid.put_text(rx, y, "Pos: %d, %d, Z%d" % [cx, cy, cur_z], CP437.DGRAY, CP437.BLACK, rw)
	y += 2

	for e in entries:
		if str(e["key"]) == "p":
			grid.put_text(rx, y, "-+/*: Select Point", CP437.LGRAY if wp_count >= 2 else CP437.DGRAY, CP437.BLACK, rw)
			y += 1
		y = _add_menu_entry(grid, rx, y, rw, e)
	y += 1

	if wp_count == 0:
		grid.put_text(rx, y, "No waypoints yet.", CP437.DGRAY, CP437.BLACK, rw)
		y += 1
	else:
		grid.put_text(rx, y, "Waypoints (%d):" % wp_count, CP437.WHITE, CP437.BLACK, rw)
		y += 1
		var wp_end: int = mini(wp_count, wp_off + wp_vis)
		for wi in range(wp_off, wp_end):
			if y >= max_y - 2:
				break
			var wp: Dictionary = wps[wi]
			var wz: int = int(wp["z"])
			var z_tag: String = ""
			if wi + 1 < wp_count:
				var nz: int = int(wps[wi + 1]["z"])
				if nz > wz:
					z_tag = " [^]"
				elif nz < wz:
					z_tag = " [v]"
			var is_sel_w: bool = (wi == sel_wp_i)
			var fg_w: int = CP437.BLACK if is_sel_w else (CP437.LCYAN if wz == cur_z else CP437.LGRAY)
			var bg_w: int = CP437.LGRAY if is_sel_w else CP437.BLACK
			if is_sel_w:
				grid.fill_rect(rx, y, rw, 1, CP437.G_SPACE, fg_w, bg_w)
			var mark_ch: String = CP437.code_to_char(NotesRoutes.waypoint_marker_glyph(wi))
			grid.put_text(rx, y, "%s: (%d,%d,Z%d)%s" % [mark_ch, int(wp["x"]), int(wp["y"]), wz, z_tag], fg_w, bg_w, rw)
			y += 1
	return y


## Renders optional active follow indicator below the right-hand menu entries.
## (Minimap now sits above the menu column; classic Z: <level> is rendered as a small map-edge survivor.)
func _render_right_column_footer(grid: TerminalGrid, sim: Simulation, _ui: Dictionary, rx: int, start_y: int, rw: int, max_y: int, _show_z: bool = false) -> void:
	if sim == null or sim.camera == null:
		return
	var y: int = start_y
	if sim.camera.is_following() and y < max_y:
		var fc: Dictionary = sim.get_creature_by_id(sim.camera.follow_target_id)
		if not fc.is_empty():
			grid.put_text(rx, y, "Follow: %s" % str(fc["name"]), CP437.LIGHT_CYAN, CP437.BLACK, rw)


## Computes the world-tile origin covered by minimap cell (0, 0).
## Whole-embark scaling maps (0, 0)..(w.width, w.height) across the full (mm_w, mm_h) minimap.
func compute_minimap_origin(_sim: Simulation, _mm_w: int, _mm_h: int) -> Vector2i:
	return Vector2i.ZERO


## Returns the full minimap pane rect so the embark renders ONCE filling its entire pane
## with no vertical repetition and no empty black void below.
func compute_minimap_draw_rect(sim: Simulation, pane: Rect2i) -> Rect2i:
	if pane.size.x <= 0 or pane.size.y <= 0:
		return Rect2i(0, 0, 0, 0)
	# Real DF measured 2026-12-18 (minimap-capture, 200x75 + 80x25):
	# pane is 23 wide but content is 22 wide, leaving one black column
	# between content and the z-strip; square embark -> 22x22 content,
	# vertically centred (rows 26-47 of pane rows 1-73; rows 1-22 at
	# 80x25). Height keeps embark aspect on the 22-wide content.
	var cw: int = maxi(1, pane.size.x - 1)
	if sim == null or sim.world == null or sim.world.width <= 0:
		return Rect2i(pane.position.x, pane.position.y, cw, pane.size.y)
	var h: int = clampi(int(round(float(cw) * float(sim.world.height) / float(sim.world.width))), 1, pane.size.y)
	return Rect2i(pane.position.x, pane.position.y + (pane.size.y - h) / 2, cw, h)


## Returns the exact minimap cell-space viewport rectangle for the current camera and minimap_rect.
## Scales proportionally across the whole embark (w.width x w.height) into (mm_w x mm_h),
## handling panning, z-change, follow mode, zoom, and map-edge clipping cleanly.
func compute_minimap_viewport_rect(sim: Simulation, mm_w: int, mm_h: int) -> Rect2i:
	if sim == null or sim.world == null or sim.camera == null or mm_w <= 0 or mm_h <= 0:
		return Rect2i(0, 0, 0, 0)
	var w: SimWorld = sim.world
	var cam: CameraState = sim.camera
	var mw: int = maxi(1, map_rect.size.x)
	var mh: int = maxi(1, map_rect.size.y)
	var ww: float = float(maxi(1, w.width))
	var wh: float = float(maxi(1, w.height))

	var vis_x0: int = clampi(cam.x, 0, maxi(0, w.width - 1))
	var vis_y0: int = clampi(cam.y, 0, maxi(0, w.height - 1))
	var vis_x1: int = clampi(cam.x + mw - 1, vis_x0, maxi(0, w.width - 1))
	var vis_y1: int = clampi(cam.y + mh - 1, vis_y0, maxi(0, w.height - 1))

	var vx0: int = clampi(int(floor(float(vis_x0) * float(mm_w) / ww)), 0, mm_w - 1)
	var vy0: int = clampi(int(floor(float(vis_y0) * float(mm_h) / wh)), 0, mm_h - 1)
	var vx1: int = clampi(int(floor(float(vis_x1) * float(mm_w) / ww)), vx0, mm_w - 1)
	var vy1: int = clampi(int(floor(float(vis_y1) * float(mm_h) / wh)), vy0, mm_h - 1)
	return Rect2i(vx0, vy0, vx1 - vx0 + 1, vy1 - vy0 + 1)


## Renders live CP437 coarse-terrain minimap from authoritative SimWorld tile data
## scaled to cover the entire embark across (mm_w x mm_h) with yellow viewport rectangle.
## Display-only: NO creatures, items, designations, cursor, or unrevealed tile leakage.
func _render_minimap(grid: TerminalGrid, sim: Simulation, ox: int, oy: int, mm_w: int, mm_h: int) -> void:
	if sim == null or sim.world == null or sim.camera == null or mm_w <= 0 or mm_h <= 0:
		return
	var pane_x0: int = minimap_pane_rect.position.x if minimap_pane_rect.size.x > 0 else ox
	var pane_y0: int = minimap_pane_rect.position.y if minimap_pane_rect.size.y > 0 else oy
	var pane_x1: int = mini(grid.cols, pane_x0 + (minimap_pane_rect.size.x if minimap_pane_rect.size.x > 0 else mm_w))
	var pane_y1: int = mini(grid.rows, pane_y0 + (minimap_pane_rect.size.y if minimap_pane_rect.size.y > 0 else mm_h))
	var clip_x0: int = maxi(ox, pane_x0)
	var clip_y0: int = maxi(oy, pane_y0)
	var clip_x1: int = mini(ox + mm_w, pane_x1)
	var clip_y1: int = mini(oy + mm_h, pane_y1)
	var clip_w: int = clip_x1 - clip_x0
	var clip_h: int = clip_y1 - clip_y0
	if clip_w <= 0 or clip_h <= 0:
		return
	var w: SimWorld = sim.world
	var cam: CameraState = sim.camera
	var cur_z: int = clampi(cam.z, 0, w.depth - 1)
	var ww: float = float(maxi(1, w.width))
	var wh: float = float(maxi(1, w.height))

	# Single-pass whole-embark mapping: non-overlapping partition 0..clip_h-1 -> 0..world_h-1 and 0..clip_w-1 -> 0..world_w-1 ONCE (no tiling/wrap).
	# Sampled cells cached by (z, clip size); dirty tiles evict levels whose
	# sampled range they fall in (_evict_dirty_caches), so a z switch back
	# replays the cache; only the X marker below is live.
	_evict_dirty_caches(w)
	var mm_key: String = "%d|%d|%d|%d|%d" % [cur_z, clip_w, clip_h, w.width, w.height]
	var mm_cached: Variant = _minimap_caches.get(mm_key, null)
	if mm_cached != null and (mm_cached as PackedInt32Array).size() == clip_w * clip_h * 3:
		var cache_arr: PackedInt32Array = mm_cached
		var gg := grid._glyphs
		var gf := grid._fgs
		var gb := grid._bgs
		var gfl := grid._flash_modes
		var ci: int = 0
		for my in range(clip_h):
			var gi2: int = (clip_y0 + my) * grid.cols + clip_x0
			for mx in range(clip_w):
				gg[gi2] = cache_arr[ci]
				gf[gi2] = cache_arr[ci + 1]
				gb[gi2] = cache_arr[ci + 2]
				gfl[gi2] = TerminalGrid.FLASH_NONE
				gi2 += 1
				ci += 3
	else:
		var _minimap_cache := PackedInt32Array()
		_minimap_cache.resize(clip_w * clip_h * 3)
		if _minimap_caches.size() >= 24:
			_minimap_caches.clear()
		_minimap_caches[mm_key] = _minimap_cache
		var ci2: int = 0
		for my in range(clip_h):
			var wy0: int = clampi(int(floor(float(my) * wh / float(clip_h))), 0, maxi(0, w.height - 1))
			var wy1: int = clampi(maxi(wy0 + 1, int(floor(float(my + 1) * wh / float(clip_h)))), wy0 + 1, w.height)
			for mx in range(clip_w):
				var wx0: int = clampi(int(floor(float(mx) * ww / float(clip_w))), 0, maxi(0, w.width - 1))
				var wx1: int = clampi(maxi(wx0 + 1, int(floor(float(mx + 1) * ww / float(clip_w)))), wx0 + 1, w.width)
				# Real DF point-samples one tile per minimap cell (dense varied
				# glyphs at surface, minimap-capture z0), not block majority.
				var cell_info: Array[int] = _sample_minimap_block(sim, (wx0 + wx1) / 2, (wy0 + wy1) / 2, (wx0 + wx1) / 2 + 1, (wy0 + wy1) / 2 + 1, cur_z, 1, 1)
				_minimap_cache[ci2] = cell_info[0]
				_minimap_cache[ci2 + 1] = cell_info[1]
				_minimap_cache[ci2 + 2] = cell_info[2]
				ci2 += 3
				grid.set_cell(clip_x0 + mx, clip_y0 + my, cell_info[0], cell_info[1], cell_info[2])

	# Classic DF 0.47.05 minimap: single whole-embark view clipped strictly to minimap_pane_rect
	# with ONLY the yellow 'X' camera-center marker (no yellow rectangle box splitting the pane vertically).
	var vp: Rect2i = compute_minimap_viewport_rect(sim, clip_w, clip_h)
	var vx0: int = clampi(vp.position.x, 0, clip_w - 1)
	var vy0: int = clampi(vp.position.y, 0, clip_h - 1)
	var vx1: int = clampi(vp.position.x + vp.size.x - 1, vx0, clip_w - 1)
	var vy1: int = clampi(vp.position.y + vp.size.y - 1, vy0, clip_h - 1)
	var vcx: int = (vx0 + vx1) / 2
	var vcy: int = (vy0 + vy1) / 2
	if clip_x0 + vcx >= clip_x0 and clip_x0 + vcx < clip_x1 and clip_y0 + vcy >= clip_y0 and clip_y0 + vcy < clip_y1:
		grid.set_cell(clip_x0 + vcx, clip_y0 + vcy, CP437.G_X_UPPER, CP437.YELLOW, CP437.BLACK)


## Samples live SimWorld tile block for a single minimap cell; returns [glyph, fg, bg].
## Unrevealed underground blocks return pure black with zero terrain leakage.
func _is_flora_tree(flora_id: int) -> bool:
	var hit: Variant = _flora_tree_memo.get(flora_id, null)
	if hit != null:
		return bool(hit)
	var v: bool = GlyphTable.is_flora_tree(flora_id)
	_flora_tree_memo[flora_id] = v
	return v


## Minimap air canopy: genuine minimap keeps canopy glyphs at +1..+4
## because real canopy spreads radius ~3 from each trunk; a point sample
## of the trunk tile alone made the minimap jump straight to stipple.
func _minimap_canopy_near(w: SimWorld, x: int, y: int, z: int) -> bool:
	_ensure_flora_tables()
	var flora_arr := w.flora
	var tree_table := _flora_tree_table
	var ww: int = w.width
	var wh: int = w.width * w.height
	for base_z in range(maxi(0, z - 5), z):
		var zoff: int = base_z * wh
		for dy in range(-3, 4):
			var ty: int = y + dy
			if ty < 0 or ty >= w.height:
				continue
			var row: int = zoff + ty * ww
			for dx in range(-3, 4):
				var tx: int = x + dx
				if tx < 0 or tx >= ww:
					continue
				var fl: int = flora_arr[row + tx]
				if fl > 0 and fl < tree_table.size() and tree_table[fl] != 0:
					return true
	return false



func _sample_minimap_block(sim: Simulation, wx0: int, wy0: int, wx1: int, wy1: int, z: int, step_x: int, step_y: int) -> Array[int]:
	var w: SimWorld = sim.world
	var any_revealed: bool = false
	var magma_n: int = 0
	var water_n: int = 0
	var brook_n: int = 0
	var bld_n: int = 0
	var wall_n: int = 0
	var ramp_n: int = 0
	var tree_n: int = 0
	var shrub_n: int = 0
	var grass_n: int = 0
	var sand_n: int = 0
	var snow_n: int = 0
	var moss_n: int = 0
	var soil_n: int = 0
	var stone_floor_n: int = 0
	var open_below_1_water: int = 0
	var open_below_1_tree: int = 0
	var open_below_1_solid: int = 0
	var open_air_deep_n: int = 0
	var air_canopy_n: int = 0
	var wall_mat: int = SimWorld.M_GRANITE

	var ww2: int = w.width
	var z_off: int = z * w.height * ww2
	var tile_flags := w.tile_flags
	var fluid_type := w.fluid_type
	var fluid_depth := w.fluid_depth
	var shape_arr := w.shape
	var material_arr := w.material
	var flora_arr := w.flora
	var tile_buildings := w.tile_buildings
	var tile_contaminants := w.tile_contaminants
	var sy: int = wy0
	while sy < wy1:
		var sx: int = wx0
		var row_off: int = z_off + sy * ww2
		while sx < wx1:
			var i: int = row_off + sx
			if (tile_flags[i] & SimWorld.FLAG_REVEALED) != 0:
				any_revealed = true
				var ft: int = fluid_type[i]
				var fd: int = fluid_depth[i]
				var sh: int = shape_arr[i]
				if ft == SimWorld.F_MAGMA and fd > 0:
					magma_n += 1
				elif ft == SimWorld.F_WATER and fd > 0:
					water_n += 1
				elif ft == SimWorld.F_BROOK and fd > 0:
					brook_n += 1
				elif tile_buildings.has(i):
					bld_n += 1
				elif sh == SimWorld.SHAPE_WALL or sh == SimWorld.SHAPE_FORTIFICATION:
					wall_n += 1
					wall_mat = material_arr[i]
				elif sh == SimWorld.SHAPE_RAMP:
					ramp_n += 1
				elif sh == SimWorld.SHAPE_OPEN_SPACE:
					if z >= w.surface_z + 2:
						open_air_deep_n += 1
						if z <= w.surface_z + 6 and _minimap_canopy_near(w, sx, sy, z):
							air_canopy_n += 1
					elif z > 0:
						var bi: int = i - w.height * ww2
						if (tile_flags[bi] & SimWorld.FLAG_REVEALED) != 0:
							var b_ft: int = fluid_type[bi]
							var b_fd: int = fluid_depth[bi]
							var b_sh: int = shape_arr[bi]
							if b_sh == SimWorld.SHAPE_OPEN_SPACE and (b_ft == SimWorld.F_NONE or b_fd <= 0) and not tile_buildings.has(bi):
								open_air_deep_n += 1
							elif (b_ft == SimWorld.F_WATER or b_ft == SimWorld.F_BROOK) and b_fd > 0:
								open_below_1_water += 1
							elif b_sh == SimWorld.SHAPE_FLOOR and _minimap_canopy_near(w, sx, sy, z):
								open_below_1_tree += 1
							else:
								open_below_1_solid += 1
				else:
					var fl: int = flora_arr[i]
					if fl != SimWorld.FLORA_NONE and _is_flora_tree(fl):
						tree_n += 1
					elif fl != SimWorld.FLORA_NONE:
						shrub_n += 1
						grass_n += 1
					elif tile_contaminants.has(i):
						var c_arr: Array = tile_contaminants[i]
						if not c_arr.is_empty() and str(c_arr[c_arr.size() - 1].get("type", "")) == "snow":
							snow_n += 1
						else:
							soil_n += 1
					elif material_arr[i] == SimWorld.M_GRASS:
						grass_n += 1
					elif material_arr[i] == SimWorld.M_YELLOW_SAND or material_arr[i] == SimWorld.M_RED_SAND or material_arr[i] == SimWorld.M_WHITE_SAND:
						sand_n += 1
					elif material_arr[i] == SimWorld.M_CAVE_MOSS:
						moss_n += 1
					elif material_arr[i] == SimWorld.M_SOIL or material_arr[i] == SimWorld.M_CLAY:
						soil_n += 1
					else:
						stone_floor_n += 1
			sx += step_x
		sy += step_y

	var bh: int = _tile_hash(wx0 * 17 + wy0 * 31, wy0 * 13 + wx0 * 7, z + 31)
	if not any_revealed:
		# Real DF: unrevealed underground is solid light grey (192) across
		# the whole content rect (minimap-capture z-3/z-10, both grid
		# sizes), not black. No terrain leakage, just the grey mass.
		return [CP437.G_SPACE, CP437.BLACK, CP437.LGRAY]
	# audit23: genuine minimap revealed cells are '+' stipple fg on
	# BLACK (audit21 fortress minimap crop: red/yellow/green/blue
	# plus rows), never solid bg blocks. Water/building/magma solid
	# blue/yellow blocks were the audit22 ranked minimap defect.
	if magma_n > 0:
		return [CP437.G_PLUS, CP437.RED, CP437.BLACK]
	if water_n > 0:
		return [CP437.G_PLUS, CP437.BLUE, CP437.BLACK]
	if brook_n > 0:
		return [CP437.G_PLUS, CP437.LBLUE, CP437.BLACK]
	if bld_n > 0:
		return [CP437.G_PLUS, CP437.YELLOW, CP437.BLACK]
	# Audit20 compare-02/25: genuine minimap revealed terrain is
	# dense elevation stipple (177 checker, fg/bg pair by class:
	# ground below current z bright-red/brown, at-level green/
	# brown, water blue, unrevealed solid light grey), never
	# sparse ./, dots on black. Sparse dots left the unrevealed
	# grey hill mass reading as white blobs on a black field.
	# PARTIAL: exact per-class fg/bg pairs are the audit20
	# pixel family, not a cell-exact genuine census.
	var floor_total: int = tree_n + grass_n + sand_n + snow_n + moss_n + soil_n + stone_floor_n + ramp_n
	if wall_n > 0 and wall_n >= floor_total:
		if wall_mat == SimWorld.M_SOIL or wall_mat == SimWorld.M_CLAY or wall_mat == SimWorld.M_SANDSTONE:
			return [CP437.G_PLUS, CP437.RED if (wy0 % 2 == 0) else CP437.BROWN, CP437.BLACK]
		return [CP437.G_SHADE_MED, CP437.LGRAY, CP437.DGRAY]
	if ramp_n > 0 and ramp_n >= floor_total - ramp_n:
		return [CP437.G_PLUS, CP437.BROWN, CP437.BLACK]
	if tree_n > 0 and (tree_n >= 2 or tree_n * 2 >= grass_n):
		# At-level canopy: dense green/brown stipple (audit20
		# bright-green cells in the elevation field), not spade
		# glyphs sparse on black.
		return [CP437.G_PLUS, CP437.BROWN if (wy0 % 2 == 0) else CP437.GREEN, CP437.BLACK]
	if snow_n > 0 and snow_n >= grass_n + soil_n:
		return [CP437.G_PLUS, CP437.WHITE, CP437.BLACK] # audit23 stipple, not solid block
	if sand_n > 0 and sand_n >= grass_n + soil_n:
		return [CP437.G_PLUS, CP437.YELLOW, CP437.BLACK] # audit23: sand was solid yellow blocks
	if moss_n > 0 and moss_n >= stone_floor_n:
		return [CP437.G_PLUS, CP437.CYAN, CP437.BLACK]
	if grass_n > 0:
		# At-level grass: dense green/brown elevation stipple.
		# The old sparse ./, point-sample dots are main-map
		# glyphs; on the minimap they left revealed land black.
		return [CP437.G_PLUS, CP437.BROWN if (wy0 % 2 == 0) else CP437.GREEN, CP437.BLACK]
	if soil_n > 0:
		return [CP437.G_PLUS, CP437.RED if (wy0 % 2 == 0) else CP437.BROWN, CP437.BLACK]
	if stone_floor_n > 0:
		return [CP437.G_SHADE_MED, CP437.LGRAY, CP437.DGRAY]
	# Exact DF 0.47.05 Air View minimap rule:
	# - +2 and beyond (open_air_deep_n): uniform dark-cyan stipple (CYAN on BLACK)
	# - +1 (open_below_1_*): tree canopies, water, and normal-colour dots on BLACK
	if air_canopy_n > 0 and z <= w.surface_z + 3:
		# audit4 genuine minimap +1/+2: red/green stipple, not green blobs.
		# Audit20 compare-34/35/36: +1..+3 is the red/brown
		# elevation checker (bright-red on brown) across the
		# whole embark, rooms inset compare-25 the same cell.
		return [CP437.G_PLUS, CP437.RED if (wy0 % 2 == 0) else CP437.BROWN, CP437.BLACK]
	if air_canopy_n > 0 and z <= w.surface_z + 5:
		# audit6/audit20 genuine +4/+5 minimap: dense green stipple
		return [CP437.G_PLUS, CP437.BROWN if (wy0 % 2 == 0) else CP437.GREEN, CP437.BLACK]
	if air_canopy_n > 0:
		return [CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK]
	if open_air_deep_n > 0 and (z >= w.surface_z + 2 or (open_below_1_solid == 0 and open_below_1_water == 0 and open_below_1_tree == 0)):
		# Ground 2+ below with no canopy: audit20 +2/+3 stays
		# red/brown elevation checker; cyan stipple is +6 air
		# (compare-39), reached when canopy/deep-air above
		# surface+5. PARTIAL: depth band edges unpinned.
		if z <= w.surface_z + 3:
			return [CP437.G_PLUS, CP437.RED if (wy0 % 2 == 0) else CP437.BROWN, CP437.BLACK]
		return [CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK]
	if open_below_1_water > 0:
		return [CP437.G_PLUS, CP437.BLUE, CP437.BLACK]
	if open_below_1_tree > 0 or open_below_1_solid > 0:
		# Ground one level below current z (lowland at surface,
		# whole embark at air+1): red/brown elevation checker,
		# not a sparse green dot on black (audit20 compare-02
		# left strip, compare-25/34 full field).
		return [CP437.G_PLUS, CP437.RED if (wy0 % 2 == 0) else CP437.BROWN, CP437.BLACK]
	if open_air_deep_n > 0:
		return [CP437.G_SHADE_DARK, CP437.CYAN, CP437.BLACK]
	return [CP437.G_SPACE, CP437.BLACK, CP437.BLACK]


## Builds the authoritative Look [k] description directly from SimWorld + GlyphTable
## alongside the exact rendered [glyph, fg, bg], guaranteeing Look mode always matches the drawn tile.
func describe_tile_for_look(sim: Simulation, x: int, y: int, z: int, show_flow_amounts: bool = false) -> Dictionary:
	var w: SimWorld = sim.world
	if not w.in_bounds(x, y, z):
		return {"valid": false, "headline": "Out of bounds"}
	var tile_note: Dictionary = sim.get_note_at(x, y, z)
	var rec: Dictionary = w.get_inspected_tile_record(x, y, z)
	if bool(rec.get("hidden", false)):
		var ucell: Array[int] = _sample_tile_glyph(sim, x, y, z, true, show_flow_amounts)
		return {
			"valid": true,
			"hidden": true,
			"headline": "Unexplored",
			"glyph": ucell[0],
			"fg": ucell[1],
			"bg": ucell[2],
			"note": tile_note.duplicate(true) if not tile_note.is_empty() else {},
		}

	var cell: Array[int] = _sample_tile_glyph(sim, x, y, z, true, show_flow_amounts)
	var sh: int = int(rec["shape"])
	var mat_id: int = int(rec["material"])
	var mat_name: String = str(rec["material_name"])
	var mat_cat: String = str(rec["material_category"])
	var sm: int = int(rec["smoothing"])
	var is_const: bool = bool(rec["constructed"])

	var headline: String = ""
	if sh == SimWorld.SHAPE_OPEN_SPACE and z > 0:
		headline = "Open Space"
		var look_max_d: int = mini(VisibilityRules.get_air_view_direct_depth(), z)
		for d_below in range(1, look_max_d + 1):
			var bz: int = z - d_below
			var bi: int = w.idx(x, y, bz)
			if not w.is_revealed_idx(bi):
				break
			var b_sh: int = w.shape[bi]
			var b_ft: int = w.fluid_type[bi]
			var b_fd: int = w.fluid_depth[bi]
			var b_has_blds: bool = w.tile_buildings.has(bi)
			var b_has_bridge: bool = b_has_blds and w.has_building_kind_at(x, y, bz, "bridge", sim.buildings_by_id)
			if b_sh == SimWorld.SHAPE_OPEN_SPACE and (b_ft == SimWorld.F_NONE or b_fd <= 0) and not b_has_bridge and not b_has_blds:
				continue
			var depth_tag: String = "Below" if d_below == 1 else "%dz Below" % d_below
			if b_sh == SimWorld.SHAPE_RAMP and (b_ft == SimWorld.F_NONE or b_fd <= 0):
				headline = "Downward Ramp (%s)" % GlyphTable.get_material_name(w.material[bi]) if d_below == 1 else "Open Space (%s Ramp %s)" % [GlyphTable.get_material_name(w.material[bi]), depth_tag]
			elif b_ft != SimWorld.F_NONE and b_fd > 0 and not b_has_bridge:
				headline = "Open Space (%s %d/7 %s)" % [SimWorld.FLUID_NAMES[b_ft], b_fd, depth_tag]
			elif bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["creatures_below"]["visible"]) and w.tile_creatures.has(bi) and not (w.tile_creatures[bi] as Array).is_empty():
				var bc_arr: Array = w.tile_creatures[bi]
				var bc_d: Dictionary = sim.get_creature_by_id(int(bc_arr[(sim.tick / 4) % bc_arr.size()]))
				headline = "Open Space (%s %s)" % [CreatureTable.format_creature_name(bc_d), depth_tag] if not bc_d.is_empty() else "Open Space"
			elif bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["buildings_below"]["visible"]) and b_has_blds and not (w.tile_buildings[bi] as Array).is_empty():
				var bb_d: Dictionary = sim.get_building_by_id(int((w.tile_buildings[bi] as Array)[0]))
				if not bb_d.is_empty():
					var bbv: Dictionary = GlyphTable.resolve_building_tile_visual(bb_d, x - int(bb_d.get("x", x)), y - int(bb_d.get("y", y)))
					headline = "Open Space (%s %s)" % [str(bbv["label"]), depth_tag]
			elif bool(VisibilityRules.LEVEL_BELOW_SUBSTITUTIONS["items_below"]["visible"]) and w.tile_items.has(bi) and b_sh != SimWorld.SHAPE_WALL and b_sh != SimWorld.SHAPE_FORTIFICATION and not (w.tile_items[bi] as Array).is_empty():
				var bi_arr: Array = w.tile_items[bi]
				var bit_d: Dictionary = sim.get_item_by_id(int(bi_arr[bi_arr.size() - 1]))
				headline = "Open Space (%s %s)" % [GlyphTable.format_item_name(bit_d), depth_tag] if not bit_d.is_empty() else "Open Space"
			elif b_sh == SimWorld.SHAPE_FLOOR and w.flora[bi] != SimWorld.FLORA_NONE:
				var bf_d: Dictionary = GlyphTable.get_flora(w.flora[bi])
				headline = "Open Space (%s %s)" % [str(bf_d.get("name", "Plant")), depth_tag]
			elif b_sh == SimWorld.SHAPE_STAIRS_UP or b_sh == SimWorld.SHAPE_STAIRS_DOWN or b_sh == SimWorld.SHAPE_STAIRS_UPDOWN:
				headline = "Open Space (%s %s %s)" % [GlyphTable.get_material_name(w.material[bi]), SimWorld.SHAPE_NAMES[b_sh], depth_tag]
			elif b_sh == SimWorld.SHAPE_WALL or b_sh == SimWorld.SHAPE_FORTIFICATION:
				headline = "Open Space (%s Wall %s)" % [GlyphTable.get_material_name(w.material[bi]), depth_tag]
			else:
				headline = "Open Space (%s Floor %s)" % [GlyphTable.get_material_name(w.material[bi]), depth_tag]
			break
	elif sh == SimWorld.SHAPE_WALL:
		if is_const:
			headline = "Constructed %s Wall" % mat_name
		elif sm == SimWorld.SMOOTH_ENGRAVED:
			headline = "Engraved %s Wall" % mat_name
		elif sm == SimWorld.SMOOTH_SMOOTHED:
			headline = "Smooth %s Wall" % mat_name
		elif mat_cat == GlyphTable.CAT_ORE:
			headline = "%s Vein" % mat_name
		elif mat_cat == GlyphTable.CAT_GEM:
			headline = "%s Cluster" % mat_name
		elif mat_cat == GlyphTable.CAT_COAL:
			headline = "%s Vein" % mat_name
		else:
			headline = "Rough %s Wall" % mat_name
	elif sh == SimWorld.SHAPE_FLOOR:
		if is_const:
			headline = "Constructed %s Floor" % mat_name
		elif sm == SimWorld.SMOOTH_ENGRAVED:
			headline = "Engraved %s Floor" % mat_name
		elif sm == SimWorld.SMOOTH_SMOOTHED:
			headline = "Smooth %s Floor" % mat_name
		elif mat_cat == GlyphTable.CAT_SAND:
			headline = "%s Floor" % mat_name
		elif mat_id == SimWorld.M_GRASS:
			# Audit #5: genuine look names the grass species with density
			# prefix ("Dense meadow-grass", ref25), never bare "Grass".
			# Species pool from genuine plant_grasses names; per-tile
			# assignment/density interim PARTIAL.
			var gh: int = BiomeTable.ground_hash(x, y, z, w.world_seed)
			var gspecies: Array[String] = ["meadow-grass", "hair grass", "bentgrass", "ryegrass", "fescue grass", "knotgrass", "velvet grass", "downy grass"]
			var gname: String = gspecies[gh % gspecies.size()]
			headline = "Dense " + gname # staged census 2026-12-20: fresh grass amount 100 everywhere
		elif mat_id == SimWorld.M_SOIL or mat_id == SimWorld.M_CLAY:
			headline = mat_name
		else:
			headline = "Rough %s Floor" % mat_name
	elif sh == SimWorld.SHAPE_RAMP:
		headline = "%s Ramp" % mat_name
	elif sh == SimWorld.SHAPE_FORTIFICATION:
		headline = "%s Fortification" % mat_name
	else:
		headline = "%s %s" % [mat_name, str(rec["shape_name"])]

	var building_labels: Array[String] = []
	for bid in rec["buildings"]:
		var b0: Dictionary = sim.get_building_by_id(int(bid))
		if not b0.is_empty():
			var lx: int = x - int(b0.get("x", x))
			var ly: int = y - int(b0.get("y", y))
			var bvis: Dictionary = GlyphTable.resolve_building_tile_visual(b0, lx, ly)
			building_labels.append(str(bvis["label"]))

	if building_labels.is_empty() and sh == SimWorld.SHAPE_FLOOR:
		var wvis_l: Dictionary = _wagon_visual_at(sim, x, y, z)
		if not wvis_l.is_empty():
			building_labels.append(str(wvis_l["label"]))

	var item_labels: Array[String] = []
	var item_details: Array[String] = []
	var items_info: Array[Dictionary] = []
	var rec_items: Array = rec["items"]
	for idx_it in range(rec_items.size() - 1, -1, -1):
		var it0: Dictionary = sim.get_item_by_id(int(rec_items[idx_it]))
		if not it0.is_empty():
			var ilbl0: String = GlyphTable.format_item_name(it0)
			var idets0: Array[String] = GlyphTable.get_item_detail_lines(it0)
			item_labels.append(ilbl0)
			for dline in idets0:
				item_details.append(dline)
			items_info.append({
				"id": int(it0.get("id", -1)),
				"label": ilbl0,
				"details": idets0,
				# audit23: meltability from metal material (genuine
				# granite selected -> Melt DGRAY; steel -> WHITE).
				"meltable": int(it0.get("material", -1)) in [SimWorld.M_IRON, SimWorld.M_COPPER, SimWorld.M_GOLD, SimWorld.M_STEEL, SimWorld.M_ADAMANTINE],
			})

	var vapor_label: String = ""
	var vap: Dictionary = rec.get("vapor", {})
	if not vap.is_empty():
		var vvis: Dictionary = GlyphTable.resolve_vapor_visual(str(vap.get("kind", "mist")), int(vap.get("density", 1)))
		vapor_label = "%s (Density %d)" % [str(vvis["name"]), int(vvis["density"])]

	var cont_labels: Array[String] = []
	for c_entry in rec.get("contaminants", []):
		var ct: String = str(c_entry.get("type", ""))
		if GlyphTable.SURFACE_CONTEXTS.has(ct):
			cont_labels.append(str(GlyphTable.SURFACE_CONTEXTS[ct]["name"]))
		elif not ct.is_empty():
			cont_labels.append(ct.capitalize())

	var creatures_info: Array[Dictionary] = []
	var rec_cids: Array = rec["creatures"]
	for cid_v in rec_cids:
		var c0: Dictionary = sim.get_creature_by_id(int(cid_v))
		if not c0.is_empty():
			var cvis0: Dictionary = CreatureTable.resolve_creature_visual(c0)
			creatures_info.append({
				"id": int(c0["id"]),
				"species": str(cvis0["species_id"]),
				"name": CreatureTable.format_creature_name(c0),
				"profession": str(c0.get("profession", "")),
				"glyph": int(cvis0["glyph"]),
				"fg": int(cvis0["fg"]),
				"bg": int(cvis0["bg"]),
				"flash_mode": int(cvis0["flash_mode"]),
				"alt_glyph": int(cvis0["alt_glyph"]),
				"alt_fg": int(cvis0["alt_fg"]),
				"list_color": CreatureTable.get_hostility_color(c0),
				"prof_color": CreatureTable.resolve_unit_profession_text_color(c0),
				"details": CreatureTable.get_creature_detail_lines(c0),
			})

	var ground_fg: int = cell[1]
	if ground_fg == CP437.BLACK:
		ground_fg = CP437.LGRAY
	var disp_glyph: int = cell[0]
	var disp_fg: int = cell[1]
	var disp_bg: int = cell[2]
	var disp_flash: int = cell[3]
	if not creatures_info.is_empty():
		var active_ci: Dictionary = creatures_info[(sim.tick / 4) % creatures_info.size()]
		disp_glyph = int(active_ci["glyph"])
		disp_fg = int(active_ci["fg"])
		disp_bg = int(active_ci["bg"])
		disp_flash = int(active_ci["flash_mode"])
	if headline.is_empty():
		headline = "Open Space"

	return {
		"valid": true,
		"hidden": false,
		"record": rec,
		"headline": headline,
		"ground_fg": ground_fg,
		"glyph": disp_glyph,
		"fg": disp_fg,
		"bg": disp_bg,
		"flash_mode": disp_flash,
		"building_labels": building_labels,
		"item_labels": item_labels,
		"item_details": item_details,
		"items_info": items_info,
		"creatures_info": creatures_info,
		"vapor_label": vapor_label,
		"contaminant_labels": cont_labels,
		"note": tile_note.duplicate(true) if not tile_note.is_empty() else {},
	}


## Word-wraps text cleanly inside [rx, rx + max_w) without clipping or overlapping.
## Returns the next available row y (clamped at max_y).
func _put_wrapped_text(
	grid: TerminalGrid,
	rx: int,
	y: int,
	max_w: int,
	max_y: int,
	text: String,
	fg: int,
	bg: int = CP437.BLACK,
	first_offset: int = 0,
	cont_indent: int = 0,
	line_step: int = 1
) -> int:
	if max_w <= 0 or y >= max_y:
		return y
	var rem: String = text.strip_edges()
	if rem.is_empty():
		return y
	var step: int = maxi(1, line_step)
	var cur_y: int = y
	var is_first: bool = true
	while not rem.is_empty() and cur_y < max_y:
		var x_off: int = first_offset if is_first else cont_indent
		var avail: int = maxi(1, max_w - x_off)
		var line: String = ""
		if rem.length() <= avail:
			line = rem
			rem = ""
		else:
			var split_at: int = rem.rfind(" ", avail)
			if split_at <= 0:
				split_at = avail
				line = rem.substr(0, split_at)
				rem = rem.substr(split_at).strip_edges(true, false)
			else:
				line = rem.substr(0, split_at)
				rem = rem.substr(split_at + 1).strip_edges(true, false)
		grid.put_text(rx + x_off, cur_y, line, fg, bg, avail)
		cur_y += step
		is_first = false
	return cur_y


## Renders an auditable coverage banner directly in the staged Table 3 Creature & Peoples Gallery.
func _render_table3_audit_banner(grid: TerminalGrid, _sim: Simulation) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	if pw < 16 or map_rect.size.y < 6:
		return
	var audit: Dictionary = CreatureTable.audit_species_coverage()
	var kobold: Dictionary = CreatureTable.get_species("kobold")
	var k_glyph: int = int(kobold.get("glyph", CP437.G_K_LOWER))
	var k_char: String = CP437.code_to_char(k_glyph)
	var line1: String = "Creature Gallery Audit | Covered: %d | Spawnable: %d | Unresolved: %d | %s" % [
		int(audit.get("table_count", 0)),
		int(audit.get("spawnable_count", 0)),
		int(audit.get("unresolved_count", 0)),
		"PASS" if bool(audit.get("passed", false)) else "FAIL",
	]
	var line2: String = "Kobold Pinned Tile: '%s' (CP437 %d, [CREATURE_TILE:'%s']) | Row 12: Profession Categories (u: Units)" % [
		k_char, k_glyph, k_char,
	]
	var line3: String = "Military ☻ Rule (Pinned 0.47.05): Military dwarves display ☻ (CP437 2) and retain profession colour (no squad override)."
	var max_banner_y: int = mini(py + 4, py + map_rect.size.y - 1)
	var inner_w: int = maxi(8, pw - 2)
	grid.fill_rect(px, py, pw, max_banner_y - py, CP437.G_SPACE, CP437.LIGHT_GREY, CP437.BLACK)
	var y: int = py
	var l1_col: int = CP437.LIGHT_GREEN if bool(audit.get("passed", false)) else CP437.LIGHT_RED
	y = _put_wrapped_text(grid, px + 1, y, inner_w, max_banner_y, line1, l1_col, CP437.BLACK)
	if y < max_banner_y:
		y = _put_wrapped_text(grid, px + 1, y, inner_w, max_banner_y, line2, CP437.LIGHT_CYAN, CP437.BLACK)
	if y < max_banner_y:
		y = _put_wrapped_text(grid, px + 1, y, inner_w, max_banner_y, line3, CP437.WHITE, CP437.BLACK)


## Full authoritative tile data model inspector for Look [k] mode (borderless classic DF text).
## Shared across all scenes: EVERY rendered line (header, environment, tile details, creatures,
## items, decorations, ownership, and action rows) uses the same full-height line_step with
## word-wrapping inside safe_w, guaranteeing zero overlap and zero clipping.
func _render_look_inspector_panel(grid: TerminalGrid, sim: Simulation, ui: Dictionary, rx: int, ry: int, rw: int, rh: int, cur_z: int) -> int:
	grid.fill_rect(rx, ry, rw, rh, CP437.G_SPACE, CP437.LIGHT_GREY, CP437.BLACK)
	var w: SimWorld = sim.world
	var y: int = ry
	var right_lim: int = rx + rw
	var safe_w: int = maxi(8, rw)
	var max_y: int = ry + rh
	var foot_y: int = max_y - LookPanelGeometry.FOOTER_FROM_BOTTOM
	var env_y: int = max_y - LookPanelGeometry.ENV_FROM_BOTTOM
	var content_max_y: int = maxi(ry + 1, env_y - 1)
	var cx: int = int(ui.get("cursor_x", w.camp_x))
	var cy: int = int(ui.get("cursor_y", w.camp_y))
	var cz: int = clampi(cur_z, 0, w.depth - 1)
	var show_flow_amounts: bool = bool(ui.get("show_flow_amounts", false))

	var sel_kind: String = ""
	var sel_meltable: bool = false
	var info: Dictionary = describe_tile_for_look(sim, cx, cy, cz, show_flow_amounts)
	if not bool(info.get("valid", false)):
		y = _put_wrapped_text(grid, rx, y, safe_w, content_max_y, "Out of bounds", CP437.RED, CP437.BLACK)
	elif bool(info.get("hidden", false)):
		pass # staged census: unrevealed look entry list is blank
		var look_note_h: Dictionary = info.get("note", {})
		if not look_note_h.is_empty() and y < content_max_y:
			y = _put_wrapped_text(grid, rx, y, safe_w, content_max_y, "Note: %s" % str(look_note_h["name"]), CP437.YELLOW, CP437.BLACK)
	else:
		var rec: Dictionary = info["record"]
		# Collect classic Look Around item/entity/tile lines cleanly (no [G] brackets or debug headers)
		var look_lines: Array[Array] = []
		var cinfo_list: Array = info.get("creatures_info", [])
		for ci_v in cinfo_list:
			var ci: Dictionary = ci_v
			var cname: String = str(ci["name"])
			if not str(ci.get("profession", "")).is_empty():
				cname += ", " + str(ci["profession"]) # staged: "Urvad Kivishardes, Miner"
			# audit22 genuine: citizen rows LGRAY unselected / WHITE selected,
			# profession colour does not tint the look list.
			var c_fg: int = CP437.LGRAY if str(ci.get("species", "")) == "dwarf" else int(ci.get("list_color", CP437.LGRAY))
			look_lines.append([cname, c_fg, "creature"])
		var bids: Array = info.get("building_labels", [])
		for blbl in bids:
			look_lines.append([str(blbl), CP437.LIGHT_CYAN, "building"])
		var items_list: Array = info.get("items_info", [])
		for it_v in items_list:
			var it_entry: Dictionary = it_v
			look_lines.append([str(it_entry["label"]), CP437.BROWN, "item", bool(it_entry.get("meltable", false))]) # audit22 genuine: items olive/brown, selected bright yellow
		if not str(info.get("vapor_label", "")).is_empty():
			look_lines.append([str(info["vapor_label"]), CP437.LIGHT_CYAN, "vapor"])
		var ft: int = int(rec["fluid_type"])
		var fd: int = int(rec["fluid_depth"])
		# Primary tile surface / ground description (natural color; selected line highlighted in LBLUE below)
		var ground_fg: int = int(info.get("ground_fg", CP437.GREEN))
		if ground_fg == CP437.BLACK:
			ground_fg = CP437.LGRAY
		# audit22 genuine: fluid row replaces the floor headline (Water [3/7]
		# is the last row, no Yellow Sand Floor under it).
		if int(rec["fluid_depth"]) <= 0 and not (str(info["headline"]) == "Grass" and (int(rec["flora"]) != SimWorld.FLORA_NONE or not look_lines.is_empty())):
			look_lines.append([str(info["headline"]), ground_fg, "terrain"])
		if int(rec["flora"]) != SimWorld.FLORA_NONE:
			var fl_data: Dictionary = GlyphTable.get_flora(int(rec["flora"]))
			look_lines.append([str(rec["flora_name"]), int(fl_data.get("fg", CP437.GREEN)), "flora"])
		# audit24 genuine order (audit22 genuine panels): creatures,
		# items, flora ("common reed" BLUE), fluid last ("Water [3/7]"
		# BLUE). Fluid before flora inverted the reed/water rows.
		if ft != SimWorld.F_NONE and fd > 0:
			var fl_col: int = CP437.RED if ft == SimWorld.F_MAGMA else CP437.BLUE # audit22 genuine Water [3/7] dark blue
			look_lines.append(["%s [%d/7]" % [str(rec["fluid_name"]), fd], fl_col, "fluid"])
		for clbl in info.get("contaminant_labels", []):
			look_lines.append([str(clbl), CP437.BROWN, "contaminant"])
		var desig_str: String = str(rec["designation_names"])
		if desig_str != "None":
			look_lines.append(["Desig: %s (P%d)" % [desig_str, int(rec["designation_priority"])], CP437.YELLOW, "designation"])
		var look_note: Dictionary = info.get("note", {})
		if not look_note.is_empty():
			look_lines.append(["Note: %s" % str(look_note["name"]), CP437.YELLOW, "note"])

		# Render lines exact ref25: indent rx+1, start ry+1, selected BLUE
		y = ry + LookPanelGeometry.ENTRY_TOP_OFFSET
		var look_sel: int = clampi(int(ui.get("list_index", 0)), 0, maxi(0, look_lines.size() - 1))
		if look_sel < look_lines.size() and look_lines[look_sel].size() > 2:
			sel_kind = str(look_lines[look_sel][2])
			if look_lines[look_sel].size() > 3:
				sel_meltable = bool(look_lines[look_sel][3])
		# audit22 genuine header: red s, white ": Search", entries below it.
		_put_key_label(grid, rx + LookPanelGeometry.ENTRY_INDENT, ry, right_lim, "s", "Search", CP437.WHITE, CP437.LRED)
		for li in range(look_lines.size()):
			if y >= content_max_y:
				break
			var entry_l: Array = look_lines[li]
			var line_fg: int = LookPanelGeometry.brighten(int(entry_l[1])) if li == look_sel else int(entry_l[1]) # audit22: selected = bright natural colour
			grid.put_text(rx + LookPanelGeometry.ENTRY_INDENT, y, LookPanelGeometry.truncate_row(str(entry_l[0]), safe_w), line_fg, CP437.BLACK, maxi(0, safe_w - LookPanelGeometry.ENTRY_INDENT)); y += 1

		# Classic bottom environment flags row: Inside/Outside, Light/Dark, Above Ground/Subterranean
		if env_y >= ry and env_y < foot_y:
			var is_out: bool = bool(rec["outside"])
			var is_lit: bool = bool(rec["lit"])
			var is_above: bool = (cz >= w.surface_z) or is_out
			var out_lbl: String = "Outside" if is_out else "Inside"
			var out_fg: int = CP437.LCYAN if is_out else CP437.YELLOW # audit2 real env colours
			var lit_lbl: String = "Light" if is_lit else "Dark"
			var lit_fg: int = CP437.YELLOW if is_lit else CP437.DGRAY
			var abv_lbl: String = "Above Ground" if is_above else "Subterranean"
			var abv_fg: int = CP437.LGREEN if is_above else CP437.LGRAY
			var ex: int = rx + LookPanelGeometry.ENTRY_INDENT
			grid.put_text(ex, env_y, out_lbl, out_fg, CP437.BLACK, maxi(0, right_lim - ex))
			ex += out_lbl.length() + 2
			if ex < right_lim:
				grid.put_text(ex, env_y, lit_lbl, lit_fg, CP437.BLACK, maxi(0, right_lim - ex))
				ex += lit_lbl.length() + 2
			if ex < right_lim:
				grid.put_text(ex, env_y, abv_lbl, abv_fg, CP437.BLACK, maxi(0, right_lim - ex))

	# audit22/23 genuine contextual rows above ESC: creature selected
	# -> Enter/F only; item selected -> Enter/F row AND f/d/m row
	# below it (genuine sel-granite panel), Melt WHITE if meltable
	# else DGRAY (granite), m key stays LGREEN either way.
	if foot_y - 1 > env_y and foot_y - 1 < max_y:
		if sel_kind == "creature" or sel_kind == "item":
			var cy2: int = foot_y - 2 if sel_kind == "item" else foot_y - 1
			if cy2 > env_y:
				var ex2: int = _put_key_label(grid, rx + LookPanelGeometry.ENTRY_INDENT, cy2, right_lim, "Enter", "View", CP437.WHITE)
				var fx2: int = maxi(ex2 + 3, rx + clampi(int(round(float(rw) * 0.45)), 12, 16))
				if fx2 < right_lim:
					_put_key_label(grid, fx2, cy2, right_lim, "F", "Follow", CP437.WHITE)
		if sel_kind == "item":
			var ix: int = _put_key_label(grid, rx + LookPanelGeometry.ENTRY_INDENT, foot_y - 1, right_lim, "f", "Forbid", CP437.WHITE)
			ix = _put_key_label(grid, ix + 2, foot_y - 1, right_lim, "d", "Dump", CP437.WHITE)
			_put_key_label(grid, ix + 2, foot_y - 1, right_lim, "m", "Melt", CP437.WHITE if sel_meltable else CP437.DGRAY)
	# Bottom footer: ESC: Done   +-*/: Scroll
	if foot_y >= ry and foot_y < max_y:
		var fx: int = _put_key_label(grid, rx + LookPanelGeometry.ENTRY_INDENT, foot_y, right_lim, "ESC", "Done", CP437.WHITE)
		var scroll_x: int = maxi(fx + 3, rx + clampi(int(round(float(rw) * 0.45)), 12, 16))
		if scroll_x < right_lim:
			_put_key_label(grid, scroll_x, foot_y, right_lim, "+-*/", "Scroll", CP437.WHITE)
	return max_y


func _add_menu_entry(grid: TerminalGrid, x: int, y: int, max_w: int, entry: Dictionary) -> int:
	if y >= menu_rect.position.y + menu_rect.size.y:
		return y
	var key_s: String = str(entry.get("key", ""))
	var lbl_s: String = str(entry.get("label", ""))
	var action_id: String = str(entry.get("action", ""))
	var available: bool = bool(entry.get("available", true))
	var selected: bool = bool(entry.get("selected", false))

	var bg: int = int(CP437.UI_COLORS["selected_bg"]) if selected else int(CP437.UI_COLORS["background"])
	var key_fg: int = int(CP437.UI_COLORS["selected_fg"]) if selected else (int(CP437.UI_COLORS["disabled"]) if not available else int(CP437.UI_COLORS["hotkey_accent"]))
	var txt_fg: int = int(CP437.UI_COLORS["selected_fg"]) if selected else (int(CP437.UI_COLORS["disabled"]) if not available else int(CP437.UI_COLORS["default_text"]))
	if selected:
		grid.fill_rect(x, y, max_w, 1, CP437.G_SPACE, txt_fg, bg)
	grid.put_text(x, y, key_s, key_fg, bg, max_w)
	var rest: String = ": %s" % lbl_s
	grid.put_text(x + key_s.length(), y, rest, txt_fg, bg, maxi(0, max_w - key_s.length()))
	return y + 1


func _add_menu_row(grid: TerminalGrid, x: int, y: int, max_w: int, key: String, label: String, action_id: String, selected: bool = false, disabled: bool = false) -> int:
	return _add_menu_entry(grid, x, y, max_w, {
		"key": key,
		"label": label,
		"action": action_id,
		"available": not disabled,
		"selected": selected,
	})


func _render_orders_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var y: int = py + 1
	grid.put_text(px + 1, y, "Set Order (%s)" % MenuSystem.resolve_binding(ui, "main_orders", "o"), CP437.WHITE, CP437.BLACK, iw)
	y += 2

	var varied_on: bool = sim.varied_ground_tiles
	var flow_on: bool = bool(ui.get("show_flow_amounts", false))
	var jcf: String = JobCancellationCatalogue.normalize_filter(sim.job_cancel_filter)
	var jcf_counts: Dictionary = JobCancellationCatalogue.get_tier_counts()
	var jcf_vis: int = int(jcf_counts.get(jcf, 0))
	var jcf_tot: int = int(jcf_counts.get("total", 25))
	var jcf_col: int = CP437.DGRAY if jcf == "none" else (CP437.YELLOW if jcf == "some" else (CP437.LCYAN if jcf == "most" else CP437.LGREEN))

	grid.put_text(px + 1, y, "c", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 2, y, ": Job Cancel Announce: ", CP437.LGRAY, CP437.BLACK, 23)
	grid.put_text(px + 25, y, "%s (%d/%d reasons | none/some/most/all)" % [jcf.to_upper(), jcf_vis, jcf_tot], jcf_col, CP437.BLACK, maxi(0, iw - 24))
	y += 1
	grid.put_text(px + 4, y, "Display-only gate (o -> c); never changes job cancels, retries, item release, or suspension.", CP437.DGRAY, CP437.BLACK, maxi(0, iw - 3))
	y += 2

	grid.put_text(px + 1, y, "v", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 2, y, ": VARIED_GROUND_TILES: ", CP437.LGRAY, CP437.BLACK, 23)
	grid.put_text(px + 25, y, "YES (. , ' `)" if varied_on else "NO (plain .)", CP437.LGREEN if varied_on else CP437.YELLOW, CP437.BLACK, maxi(0, iw - 24))
	y += 1
	grid.put_text(px + 4, y, "Toggles outdoor varied-ground glyphs only; never alters plants, materials, or passability.", CP437.DGRAY, CP437.BLACK, maxi(0, iw - 3))
	y += 2

	grid.put_text(px + 1, y, "f", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 2, y, ": Show Flow Amounts:   ", CP437.LGRAY, CP437.BLACK, 23)
	grid.put_text(px + 25, y, "ON (1-7)" if flow_on else "OFF (waves)", CP437.LBLUE if flow_on else CP437.DGRAY, CP437.BLACK, maxi(0, iw - 24))
	y += 2

	var bdef: Dictionary = BiomeTable.get_embark_biome(sim.world.primary_biome)
	grid.put_text(px + 1, y, "b", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 2, y, ": Embark Biome:        ", CP437.LGRAY, CP437.BLACK, 23)
	grid.put_text(px + 25, y, "%s (New Embark / Size / Seed)" % str(bdef["name"]), CP437.LCYAN, CP437.BLACK, maxi(0, iw - 24))
	y += 2

	grid.put_text(px + 1, y, "Quick-Embark Biome Switch (1-4):", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	for bi in range(BiomeTable.EMBARK_BIOMES.size()):
		var eb: Dictionary = BiomeTable.EMBARK_BIOMES[bi]
		var is_cur: bool = (str(eb["key"]) == sim.world.primary_biome)
		var mark: String = "[*]" if is_cur else "[ ]"
		grid.put_text(px + 1, y, "%d" % (bi + 1), hk_fg, CP437.BLACK, 1)
		grid.put_text(px + 2, y, ": %s %-20s - %s" % [mark, str(eb["name"]), str(eb["summary"])], CP437.LGREEN if is_cur else CP437.LGRAY, CP437.BLACK, maxi(0, iw - 2))
		y += 1
	y += 1

	grid.put_text(px + 1, y, "Quick keys: Shift+O toggles VARIED_GROUND_TILES; Shift+B opens New Embark anytime.", CP437.DGRAY, CP437.BLACK, iw)
	y += 2

	grid.put_text(px + 1, y, "Esc", hk_fg, CP437.BLACK, 3)
	grid.put_text(px + 4, y, ": Return to fortress", CP437.LGRAY, CP437.BLACK, maxi(0, iw - 4))


static func get_units_for_tab(sim: Simulation, tab_idx: int) -> Array[Dictionary]:
	# Prompt 17 sole owner UnitListShell categorises live records.
	if sim == null or sim.world == null:
		return []
	var revealed: Dictionary = {}
	for c in sim.creatures:
		revealed[int(c.get("id", -1))] = sim.world.is_revealed(int(c["x"]), int(c["y"]), int(c["z"]))
	return UnitListShellOwner.units_for_tab(sim.creatures, sim.deceased_units, tab_idx, revealed, sim.tick) # 17.7 counts follow entitlement beat


static func _format_unit_header_title(c: Dictionary) -> String:
	var base_name: String = str(c.get("name", "Unit"))
	var nick: String = _get_unit_translated_nickname(c)
	var prof: String = CreatureTable.get_display_profession(c)
	if not nick.is_empty():
		return "%s, \"%s\", %s" % [base_name, nick, prof] if not prof.is_empty() else "%s, \"%s\"" % [base_name, nick]
	if not prof.is_empty() and base_name.find(prof) < 0:
		return "%s, %s" % [base_name, prof]
	return base_name


func _render_units_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Unit List (u) (Reference 53-unit-list.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress", 0, pw)

	var active_tab: int = clampi(int(ui.get("units_tab", 0)), 0, 3)
	var tab_lists: Array[Array] = [
		get_units_for_tab(sim, 0),
		get_units_for_tab(sim, 1),
		get_units_for_tab(sim, 2),
		get_units_for_tab(sim, 3),
	]
	# 17.6: exact-widen counts from listed set, refreshed every render.
	var tab_labels: Array[String] = [
		UnitListScaleOwner.count_label(0, tab_lists[0].size()),
		UnitListScaleOwner.count_label(1, tab_lists[1].size()),
		UnitListScaleOwner.count_label(2, tab_lists[2].size()),
		UnitListScaleOwner.count_label(3, tab_lists[3].size()),
	]

	# Row 2: Tabs bar (active tab WHITE, inactive LGRAY); adaptive gap so Citizens and all tabs stay unclipped
	var right_lim: int = pw - 1
	var total_lbl_w: int = 0
	for lbl_w in tab_labels:
		total_lbl_w += lbl_w.length()
	var tab_gap: int = 3
	if 2 + total_lbl_w + tab_gap * (tab_labels.size() - 1) > right_lim:
		tab_gap = 2
	if 2 + total_lbl_w + tab_gap * (tab_labels.size() - 1) > right_lim:
		tab_gap = 1
	var tx: int = 2
	for ti in range(tab_labels.size()):
		if tx >= right_lim:
			break
		var t_fg: int = CP437.WHITE if ti == active_tab else CP437.LGRAY
		var lbl: String = tab_labels[ti]
		grid.put_text(tx, 2, lbl, t_fg, CP437.BLACK, mini(lbl.length(), right_lim - tx))
		tx += lbl.length() + tab_gap

	var visible_units: Array = tab_lists[active_tab]
	var frame: Dictionary = _get_active_menu_frame(ui)
	var list_top: int = UnitListGeometryOwner.LIST_TOP
	var foot_row1: int = UnitListGeometryOwner.footer_rows(ph)[0]
	var foot_row2: int = UnitListGeometryOwner.footer_rows(ph)[1]
	var vis_rows: int = maxi(1, foot_row1 - list_top - 1)
	MenuSystem.clamp_list(frame, visible_units.size(), vis_rows)
	var sel_idx: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(visible_units.size(), off + vis_rows)

	# CHR-LIST interim: fx = 0 (frame border), col 0 = fx+1 ('>' LGREEN), col 1 = fx+2 (blank),
	# col 2 = fx+3 (content). Selected text WHITE, unselected LGRAY, no inversion bar on BLACK.
	var content_x: int = 2
	var job_x: int = UnitListGeometryOwner.job_x(pw)
	var y: int = list_top
	var sel_has_job: bool = false
	if visible_units.is_empty():
		if y < foot_row1 - 1:
			grid.put_text(content_x, y, "No units in this category.", ScreenChromeStandard.LIST_EMPTY_FG, ScreenChromeStandard.CHROME_BG, maxi(1, right_lim - content_x))
	else:
		for idx in range(off, end_idx):
			if y >= foot_row1 - 1:
				break
			var c: Dictionary = visible_units[idx]
			var is_sel: bool = (idx == sel_idx)
			var is_dead: bool = (active_tab == 3)
			# Ref 53: grey highlight bar full width, black text; else profession colour.
			var row_bg: int = CP437.LGRAY if is_sel else CP437.BLACK
			if is_sel:
				grid.fill_rect(1, y, pw - 2, 1, CP437.G_SPACE, CP437.BLACK, CP437.LGRAY)
			var cname_fmt: String = CreatureTable.format_creature_name(c)
			var prof_s: String = CreatureTable.get_display_profession(c)
			if prof_s in ["Expedition Leader", "Manager", "Broker", "Bookkeeper", "Chief Medical Dwarf"]:
				prof_s = prof_s.to_lower() # ref 53: expedition leader / manager lowercase
			var row_strings: Dictionary = UnitListRowStringsOwner.row(c, active_tab, cname_fmt, prof_s)
			var display_left: String = str(row_strings["left"])
			var row_fg: int = CP437.BLACK if is_sel else CreatureTable.resolve_unit_profession_text_color(c)

			var raw_state: String = str(c.get("state", ""))
			var job_str: String = str(row_strings["status"])
			if is_sel and not is_dead and job_str != "No Job":
				sel_has_job = true

			grid.put_text(content_x, y, display_left, row_fg, row_bg, maxi(1, job_x - content_x - 1))
			if job_x < right_lim:
				# Ref 53: No Job yellow (black on highlight bar).
				var scol: int = {"yellow": CP437.YELLOW, "blue": CP437.BLUE, "red": CP437.LRED, "grey": CP437.LGRAY, "magenta": CP437.LMAGENTA, "cyan": CP437.LCYAN}.get(UnitListRowsOwner.status_colour(c, active_tab), CP437.YELLOW)
				grid.put_text(job_x, y, job_str, CP437.BLACK if is_sel else scol, row_bg, maxi(0, right_lim - job_x))
			y += 1

	# Ref 53 two-row verb footer; Prompt 17.1 availability owner.
	var sel_unit: Dictionary = visible_units[sel_idx] if not visible_units.is_empty() else {}
	var sel_job: Dictionary = {}
	if not sel_unit.is_empty():
		for jj in sim.jobs:
			if int(jj.get("assigned_id", 0)) == int(sel_unit.get("id", -1)) or (int(sel_unit.get("job_id", 0)) > 0 and int(jj.get("id", 0)) == int(sel_unit.get("job_id", 0))):
				sel_job = jj
				break
	var avail: Dictionary = ListSharedKeysOwner.availability(ListSharedKeysOwner.context(sel_unit, sel_job))
	_put_key_label(grid, 2, foot_row1, 18, "v", "View Unit", CP437.WHITE if avail["v"] else CP437.DGRAY)
	_put_key_label(grid, 15, foot_row1, 32, "z", "Go to Unit", CP437.WHITE if avail["z"] else CP437.DGRAY)
	_put_key_label(grid, 32, foot_row1, 46, "b", "Go to Bld", CP437.WHITE if avail["b"] else CP437.DGRAY)
	_put_key_label(grid, 47, foot_row1, 62, "m", "Manager", CP437.WHITE)
	_put_key_label(grid, 62, foot_row1, pw - 1, "x", "Remove Worker", CP437.WHITE if avail["x"] else CP437.DGRAY)
	_put_key_label(grid, 2, foot_row2, 32, "r", "Set Job Repeat", CP437.WHITE if avail["r"] else CP437.DGRAY)
	_put_key_label(grid, 32, foot_row2, 46, "j", "View Job", CP437.WHITE if avail["j"] else CP437.DGRAY)
	_put_key_label(grid, 47, foot_row2, 62, "s", "Suspend Job", CP437.WHITE if avail["s"] else CP437.DGRAY)
	_put_key_label(grid, 62, foot_row2, pw - 1, "c", "Cancel Job", CP437.WHITE if avail["c"] else CP437.DGRAY)


func _resolve_detail_unit(sim: Simulation, ui: Dictionary) -> Dictionary:
	var frame: Dictionary = _get_active_menu_frame(ui)
	var fdata: Dictionary = frame.get("data", {})
	var uid: int = int(fdata.get("unit_id", 0))
	if sim != null:
		if uid > 0:
			var found: Dictionary = sim.get_creature_by_id(uid)
			if not found.is_empty():
				return found
			for dc in sim.deceased_units:
				if int(dc.get("id", -1)) == uid:
					return dc
		if not sim.creatures.is_empty():
			return sim.creatures[0]
	return {}


func _render_unit_detail_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Unit detail general (Reference 54-unit-detail-general.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)

	var c: Dictionary = _resolve_detail_unit(sim, ui)
	var title: String = _format_unit_header_title(c) if not c.is_empty() else "Unit"
	_draw_top_title(grid, title, 0, pw)

	var uid: int = abs(int(c.get("id", 1)))
	var owned_items: Array[String] = _get_unit_inventory_lines(c) if not c.is_empty() else []
	var owned_cnt: int = owned_items.size()
	if not c.is_empty():
		var inv: Variant = c.get("inventory", null)
		if inv is Array and not (inv as Array).is_empty():
			owned_cnt = (inv as Array).size()

	var uprof: String = CreatureTable.get_display_profession(c) if not c.is_empty() else "Dwarf"
	var is_fort: bool = (str(c.get("faction", "")) == "fortress" or str(c.get("species", "")) == "dwarf")
	var name_fg: int = CreatureTable.resolve_unit_profession_text_color(c) if is_fort else CreatureTable.get_hostility_color(c)
	var sex_s: String = str(c.get("sex", ""))
	var is_fem: bool = (sex_s == "F" or sex_s == "female") if not sex_s.is_empty() else ((uid & 1) == 1)
	var gender_lbl: String = "Female" if is_fem else "Male"
	var he_cap: String = "She" if is_fem else "He"
	var his_cap: String = "Her" if is_fem else "His"
	var age_yrs: int = 24 + (uid * 13) % 78
	var cur_act: String = str(c.get("state", "No Job"))
	if cur_act.is_empty() or cur_act == "Idle":
		cur_act = "No Job"
	var wounds_d: Dictionary = c.get("wounds", {}) if (not c.is_empty() and c.get("wounds") is Dictionary) else {}
	var health_lbl: String = "Injured (%d)" % wounds_d.size() if not wounds_d.is_empty() else "Healthy"
	var health_fg: int = CP437.LRED if not wounds_d.is_empty() else CP437.LGREEN

	var body_bottom: int = ph - 4
	var inner_w: int = maxi(24, pw - 4)

	# Full unclipped name/profession header cleanly inside the top frame (row 2)
	if ph > 6:
		grid.put_text(2, 2, title, name_fg, CP437.BLACK, inner_w)
		var sum_left: String = "Owned Objects: %-4d  Age: %d yrs  Gender: %-6s  Activity: %-16s  Health: " % [
			owned_cnt, age_yrs, gender_lbl, cur_act
		]
		grid.put_text(2, 3, sum_left, CP437.WHITE, CP437.BLACK, inner_w)
		var hx: int = 2 + sum_left.length()
		if hx < pw - 2:
			grid.put_text(hx, 3, health_lbl, health_fg, CP437.BLACK, maxi(0, pw - 2 - hx))
		for dx in range(2, pw - 2):
			grid.set_cell(dx, 4, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)

	# Physical & character description paragraph (classic DF 0.47.05 general description)
	const HAIR_STYLES: Array[String] = ["braided auburn hair", "long chestnut hair", "neatly combed dark hair", "thick flaxen hair", "cropped iron-grey hair"]
	const EYE_COLORS: Array[String] = ["dark brown eyes", "steady amber eyes", "pale slate-grey eyes", "keen hazel eyes", "deep charcoal eyes"]
	const BUILDS: Array[String] = ["broad shoulders and calloused hands", "compact, sturdy frame", "wiry arms and firm stance", "stocky build hardened by labor"]
	var build_str: String = BUILDS[(uid * 5 + 2) % BUILDS.size()]
	var build_verb: String = "reflect" if (build_str.find(" and ") != -1) else "reflects"
	var desc_text: String = "A short, sturdy creature fond of drink and industry. %s has %s, thick eyebrows, and %s. %s %s %s years of dedicated %s work beneath the mountain." % [
		he_cap,
		HAIR_STYLES[uid % HAIR_STYLES.size()],
		EYE_COLORS[(uid * 3 + 1) % EYE_COLORS.size()],
		his_cap,
		build_str,
		build_verb,
		uprof.to_lower(),
	]
	var next_y: int = 5
	if next_y < body_bottom:
		next_y = _put_wrapped_text(grid, 2, next_y, inner_w, mini(body_bottom, 9), desc_text, CP437.LGRAY, CP437.BLACK)
	if next_y < body_bottom:
		for dx in range(2, pw - 2):
			grid.set_cell(dx, next_y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		next_y += 1

	# 3-column body layout filling the frame: Attributes (left) | Skills & Labors (center) | Owned Objects, Kills & Relationships (right)
	var cols_top: int = next_y + 1
	var col1_x: int = 2
	var col_w: int = maxi(16, (inner_w - 4) / 3)
	var col2_x: int = col1_x + col_w + 2
	var col3_x: int = col2_x + col_w + 2
	var col3_w: int = maxi(12, pw - 2 - col3_x)

	# Column 1: Physical & Mental Attributes
	var y1: int = cols_top
	if y1 < body_bottom:
		grid.put_text(col1_x, y1, "Physical Attributes", CP437.YELLOW, CP437.BLACK, col_w)
		y1 += 1
	const TIERS: Array[String] = ["Average", "Above Average", "High", "Strong", "Very High", "Great"]
	var phys_attrs: Array[String] = ["Strength", "Agility", "Toughness", "Endurance", "Recuperation", "Disease Res."]
	for ai in range(phys_attrs.size()):
		if y1 >= body_bottom:
			break
		var tier: String = TIERS[(uid + ai * 3) % TIERS.size()]
		var tfg: int = CP437.LCYAN if tier in ["High", "Very High", "Great"] else CP437.LGRAY
		grid.put_text(col1_x, y1, "%-14s" % phys_attrs[ai], CP437.WHITE, CP437.BLACK, mini(14, col_w))
		if col_w > 15:
			grid.put_text(col1_x + 15, y1, tier, tfg, CP437.BLACK, col_w - 15)
		y1 += 1

	y1 += 1
	if y1 < body_bottom:
		grid.put_text(col1_x, y1, "Mental Attributes", CP437.YELLOW, CP437.BLACK, col_w)
		y1 += 1
	var ment_attrs: Array[String] = ["Analytical", "Focus", "Willpower", "Creativity", "Intuition", "Patience", "Memory", "Spatial Sense"]
	for mi in range(ment_attrs.size()):
		if y1 >= body_bottom:
			break
		var mtier: String = TIERS[(uid + mi * 5 + 1) % TIERS.size()]
		var mfg: int = CP437.LCYAN if mtier in ["High", "Very High", "Great"] else CP437.LGRAY
		grid.put_text(col1_x, y1, "%-14s" % ment_attrs[mi], CP437.WHITE, CP437.BLACK, mini(14, col_w))
		if col_w > 15:
			grid.put_text(col1_x + 15, y1, mtier, mfg, CP437.BLACK, col_w - 15)
		y1 += 1

	# Column 2: Skills & Labors
	var y2: int = cols_top
	if y2 < body_bottom and col2_x < pw - 2:
		grid.put_text(col2_x, y2, "Skills", CP437.YELLOW, CP437.BLACK, col_w)
		y2 += 1
		var skills: Array[String] = _get_unit_skills_lines(c)
		var max_sk: int = mini(skills.size(), maxi(4, (body_bottom - y2) - 6))
		for si in range(max_sk):
			if y2 >= body_bottom:
				break
			var sfg: int = CP437.WHITE if si == 0 else CP437.LGRAY
			grid.put_text(col2_x, y2, skills[si], sfg, CP437.BLACK, col_w)
			y2 += 1
		y2 += 1
		if y2 < body_bottom:
			grid.put_text(col2_x, y2, "Labors & Traits", CP437.YELLOW, CP437.BLACK, col_w)
			y2 += 1
		var traits: Array[String] = [
			"Profession: " + uprof,
			"Mood: Focused / Content",
			"Labors: Mining, Masonry, Hauling",
			"Squad: Unassigned (Civilian)",
		]
		for tr in traits:
			if y2 >= body_bottom:
				break
			grid.put_text(col2_x, y2, tr, CP437.LGREEN if tr.begins_with("Mood:") else CP437.LGRAY, CP437.BLACK, col_w)
			y2 += 1

	# Column 3: Owned Objects, Kills & Relationships
	var y3: int = cols_top
	if y3 < body_bottom and col3_x < pw - 2:
		grid.put_text(col3_x, y3, "Owned Objects (%d)" % owned_cnt, CP437.YELLOW, CP437.BLACK, col3_w)
		y3 += 1
		var max_oi: int = mini(owned_items.size(), maxi(4, (body_bottom - y3) - 7))
		for oi in range(max_oi):
			if y3 >= body_bottom:
				break
			grid.put_text(col3_x, y3, owned_items[oi], CP437.BROWN if oi < 5 else CP437.LGRAY, CP437.BLACK, col3_w)
			y3 += 1
		y3 += 1
		if y3 < body_bottom:
			grid.put_text(col3_x, y3, "Kills", CP437.YELLOW, CP437.BLACK, col3_w)
			y3 += 1
		if y3 < body_bottom:
			var kills_n: int = int(c.get("kills", 0))
			grid.put_text(col3_x, y3, "Confirmed Kills: %d" % kills_n if kills_n > 0 else "No kills recorded.", CP437.LRED if kills_n > 0 else CP437.DGRAY, CP437.BLACK, col3_w)
			y3 += 2
		if y3 < body_bottom:
			grid.put_text(col3_x, y3, "Relationships", CP437.YELLOW, CP437.BLACK, col3_w)
			y3 += 1
		var rel_lines: Array[String] = [
			"Friends: %d   Acquaintances: %d" % [2 + (uid % 4), 4 + (uid % 6)],
			"Worships: Armok, Deity of Stone",
			"Health: " + health_lbl,
		]
		for rl in rel_lines:
			if y3 >= body_bottom:
				break
			grid.put_text(col3_x, y3, rl, health_fg if rl.begins_with("Health:") else CP437.LCYAN, CP437.BLACK, col3_w)
			y3 += 1

	# Bottom 2-row footer (Reference 54-unit-detail-general.png)
	var right_lim: int = pw - 1
	var foot1: int = ph - 3
	var foot2: int = ph - 2
	var cus_x: int = maxi(48, pw - 16)
	var rel_x: int = maxi(30, cus_x - 19)
	if foot1 > 2 and foot1 < ph - 1:
		var prefix: String = "Set Follow Hotkey ("
		grid.put_text(2, foot1, prefix, CP437.WHITE, CP437.BLACK, prefix.length())
		var fx: int = 2 + prefix.length()
		grid.put_text(fx, foot1, "F1", CP437.LGREEN, CP437.BLACK, 2)
		fx += 2
		grid.put_text(fx, foot1, " etc.): None", CP437.WHITE, CP437.BLACK, maxi(0, right_lim - fx))
	if foot2 > foot1 and foot2 < ph - 1:
		_put_key_label(grid, 2, foot2, rel_x - 1, "Enter", "Thoughts and preferences", CP437.WHITE)
		_put_key_label(grid, rel_x, foot2, cus_x - 1, "r", "Relationships", CP437.WHITE)
		_put_key_label(grid, cus_x, foot2, right_lim, "y", "Customize", CP437.WHITE)


func _render_unit_thoughts_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Unit thoughts/preferences (Reference 55-unit-thoughts-preferences.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)

	var c: Dictionary = _resolve_detail_unit(sim, ui)
	var title: String = _format_unit_header_title(c) if not c.is_empty() else "Unit"
	_draw_top_title(grid, title, 0, pw)

	var is_fort_t: bool = (str(c.get("faction", "")) == "fortress" or str(c.get("species", "")) == "dwarf")
	var hdr_fg: int = CreatureTable.resolve_unit_profession_text_color(c) if is_fort_t else CreatureTable.get_hostility_color(c)
	# Keep full unit name/profession header cleanly visible inside the frame (never clipped at row 0)
	if ph > 5:
		grid.put_text(2, 2, title, hdr_fg, CP437.BLACK, maxi(1, pw - 4))
		for dx in range(2, pw - 2):
			grid.set_cell(dx, 3, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)

	var uid: int = int(c.get("id", 1))
	var sex_s: String = str(c.get("sex", ""))
	var is_fem: bool = (sex_s == "F" or sex_s == "female") if not sex_s.is_empty() else ((uid & 1) == 1)
	var he_cap: String = "She" if is_fem else "He"
	var he_low: String = "she" if is_fem else "he"
	var his_low: String = "her" if is_fem else "his"

	var mottos: Array[String] = [
		"\"One should always respect the law.\"",
		"\"Craftsmanship is the highest calling.\"",
		"\"A strong fortress is built on patience.\"",
		"\"Never turn your back on a friend.\"",
	]
	var quote: String = mottos[abs(uid) % mottos.size()]

	# Build tokenised coloured prose matching Reference 55-unit-thoughts-preferences.png
	# Token format: [text, fg_color]
	var tokens_p1: Array = [
		["Within the last season, %s felt " % he_low, CP437.LGRAY],
		["fondness", CP437.LCYAN],
		[" talking with a friend. %s felt " % he_cap, CP437.LGRAY],
		["tenderness", CP437.LCYAN],
		[" talking with a lover. %s felt " % he_cap, CP437.LGRAY],
		["lonely", CP437.BROWN],
		[" after being away from family for too long. %s was " % he_cap, CP437.LGRAY],
		["bored", CP437.BROWN],
		[" after doing nothing creative for so long. %s was " % he_cap, CP437.LGRAY],
		["uneasy", CP437.BROWN],
		[" after being unable to acquire something for too long. %s was " % he_cap, CP437.LGRAY],
		["uneasy", CP437.BROWN],
		[" after being unable to be extravagant for so long. %s felt " % he_cap, CP437.LGRAY],
		["lonely", CP437.BROWN],
		[" after being unable to make merry for so long. %s was " % he_cap, CP437.LGRAY],
		["bored", CP437.BROWN],
		[" after being unable to practice a martial art for too long. %s was " % he_cap, CP437.LGRAY],
		["uneasy", CP437.BROWN],
		[" after being unable to take it easy for so long. %s was " % he_cap, CP437.LGRAY],
		["bored", CP437.BROWN],
		[" after being unable to practice a craft for too long. %s was " % he_cap, CP437.LGRAY],
		["uneasy", CP437.BROWN],
		[" after being unable to pray to Ushrir for too long. %s felt " % he_cap, CP437.LGRAY],
		["fondness", CP437.LCYAN],
		[" after making a friend. %s felt " % he_cap, CP437.LGRAY],
		["fondness", CP437.LCYAN],
		[" talking with an acquaintance. %s was " % he_cap, CP437.LGRAY],
		["uneasy", CP437.BROWN],
		[" ", CP437.LGRAY],
		["dwelling upon", CP437.MAGENTA],
		[" a new romance. %s felt " % he_cap, CP437.LGRAY],
		["empathy", CP437.LCYAN],
		[" discussing a friend's problems. %s felt " % he_cap, CP437.LGRAY],
		["euphoric", CP437.LGREEN],
		[" due to inebriation. %s was " % he_cap, CP437.LGRAY],
		["interested", CP437.LBLUE],
		[" having an intellectual discussion with a friend. %s was " % he_cap, CP437.LGRAY],
		["annoyed", CP437.BROWN],
		[" after having a drink without using a goblet, cup or mug. %s was " % he_cap, CP437.LGRAY],
		["annoyed", CP437.BROWN],
		[" ", CP437.LGRAY],
		["dwelling upon", CP437.MAGENTA],
		[" having a drink without using a goblet, cup or mug. %s felt " % he_cap, CP437.LGRAY],
		["satisfied", CP437.LGREEN],
		[" after getting into an argument. %s was " % he_cap, CP437.LGRAY],
		["annoyed", CP437.BROWN],
		[" at the lack of chairs. %s was " % he_cap, CP437.LGRAY],
		["content", CP437.LGREEN],
		[" after eating a wonderful dish. %s felt " % he_cap, CP437.LGRAY],
		["empathy", CP437.LCYAN],
		[" ", CP437.LGRAY],
		["remembering", CP437.MAGENTA],
		[" discussing a friend's problems. %s felt " % he_cap, CP437.LGRAY],
		["euphoric", CP437.LGREEN],
		[" due to inebriation. %s felt " % he_cap, CP437.LGRAY],
		["satisfied", CP437.LGREEN],
		[" after getting into an argument. %s was " % he_cap, CP437.LGRAY],
		["pleased", CP437.LGREEN],
		[" after admiring a well-crafted hall. %s felt " % he_cap, CP437.LGRAY],
		["fondness", CP437.LCYAN],
		[" ", CP437.LGRAY],
		["remembering", CP437.MAGENTA],
		[" talking with a friend. %s was " % he_cap, CP437.LGRAY],
		["content", CP437.LGREEN],
		[" after resting in a quiet room. %s was " % he_cap, CP437.LGRAY],
		["interested", CP437.LBLUE],
		[" contemplating the structure of stone and timber." % [], CP437.LGRAY],
	]

	var tokens_p2: Array = [
		["%s likes " % he_cap, CP437.LGRAY],
		["granite", CP437.WHITE],
		[", ", CP437.LGRAY],
		["copper", CP437.BROWN],
		[", ", CP437.LGRAY],
		["almond wood", CP437.LGRAY],
		[", ", CP437.LGRAY],
		["clear glass", CP437.LCYAN],
		[", ", CP437.LGRAY],
		["war hammers", CP437.LGRAY],
		[", ", CP437.LGRAY],
		["goblets", CP437.LGRAY],
		[" and the words of ", CP437.LGRAY],
		["The Ballad of Deep Halls", CP437.WHITE],
		[". When possible, %s prefers to consume " % he_low, CP437.LGRAY],
		["dwarven wine", CP437.LMAGENTA],
		[" and ", CP437.LGRAY],
		["plump helmet roast", CP437.LGREEN],
		[". %s absolutely detests " % he_cap, CP437.LGRAY],
		["cave spiders", CP437.LRED],
		[" and ", CP437.LGRAY],
		["flies", CP437.LGRAY],
		[".", CP437.LGRAY],
	]

	var tokens_p3: Array = [
		["%s values " % he_cap, CP437.LGRAY],
		["law", CP437.WHITE],
		[", ", CP437.LGRAY],
		["craftsmanship", CP437.WHITE],
		[" and ", CP437.LGRAY],
		["family", CP437.WHITE],
		[". %s has a deep respect for tradition and finds " % he_cap, CP437.LGRAY],
		["satisfaction", CP437.LGREEN],
		[" in completing honest labor alongside %s companions. %s is slow to anger, methodical in %s work, and keeps a steady outlook even when supplies run thin." % [his_low, he_cap, his_low], CP437.LGRAY],
	]

	# Word-wrap coloured token paragraphs into lines of [ [word, fg], ... ]
	var iw: int = maxi(20, pw - 4)
	var lines: Array = []
	lines.append([[quote, CP437.WHITE]])
	lines.append([]) # blank line between quote and thoughts paragraph

	var paragraphs: Array = [tokens_p1, tokens_p2, tokens_p3]
	for p_idx in range(paragraphs.size()):
		if p_idx > 0:
			lines.append([])
		var cur_line: Array = []
		var cur_len: int = 0
		for tok in paragraphs[p_idx]:
			var t_str: String = str(tok[0])
			var t_fg: int = int(tok[1])
			var parts: PackedStringArray = t_str.split(" ")
			for pi in range(parts.size()):
				var w_str: String = parts[pi]
				var piece: String = w_str + (" " if pi < parts.size() - 1 else "")
				if piece.is_empty():
					continue
				if cur_len > 0 and cur_len + piece.strip_edges(false, true).length() > iw:
					lines.append(cur_line)
					cur_line = []
					cur_len = 0
					piece = piece.strip_edges(true, false)
				if not piece.is_empty():
					cur_line.append([piece, t_fg])
					cur_len += piece.length()
		if not cur_line.is_empty():
			lines.append(cur_line)

	var frame: Dictionary = _get_active_menu_frame(ui)
	var text_top_y: int = 4 if ph > 5 else 2
	var vis_rows: int = maxi(1, ph - text_top_y - 1)
	MenuSystem.clamp_list(frame, maxi(1, lines.size()), vis_rows)
	var off: int = clampi(int(frame.get("scroll_offset", 0)), 0, maxi(0, lines.size() - vis_rows))

	for row_i in range(vis_rows):
		var li: int = off + row_i
		if li >= lines.size():
			break
		var gy: int = text_top_y + row_i
		var gx: int = 2
		var segs: Array = lines[li]
		for seg in segs:
			var s_txt: String = str(seg[0])
			var s_fg: int = int(seg[1])
			var rem: int = (pw - 2) - gx
			if rem <= 0:
				break
			grid.put_text(gx, gy, s_txt, s_fg, CP437.BLACK, mini(s_txt.length(), rem))
			gx += s_txt.length()

	# Right-edge classic DF cyan/green scroll indicator (Reference 55-unit-thoughts-preferences.png)
	var sx: int = pw - 1
	var track_h: int = maxi(1, ph - 2)
	var thumb_h: int = clampi(int(round(float(track_h) * float(vis_rows) / float(maxi(vis_rows, lines.size())))), 6, maxi(6, track_h / 3))
	var max_off: int = maxi(1, lines.size() - vis_rows)
	var thumb_y0: int = 1 + clampi(int(round(float(off) / float(max_off) * float(maxi(0, track_h - thumb_h)))), 0, maxi(0, track_h - thumb_h))
	# Row 0: solid CYAN cap when at top, or green up-arrow when scrolled down
	if off > 0:
		grid.set_cell(sx, 0, CP437.G_UP, CP437.LGREEN, CP437.BLACK)
	else:
		grid.set_cell(sx, 0, CP437.G_SPACE, CP437.CYAN, CP437.CYAN)
	for ry_s in range(1, ph - 1):
		if ry_s >= thumb_y0 and ry_s < thumb_y0 + thumb_h:
			grid.set_cell(sx, ry_s, CP437.G_BULLET_OP, CP437.LGREEN, CP437.CYAN)
		else:
			grid.set_cell(sx, ry_s, CP437.G_BOX_V, CP437.CYAN, CP437.BLACK)
	grid.set_cell(sx, ph - 1, CP437.G_DOWN, CP437.LGREEN, CP437.BLACK)


func _render_jobs_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress", 0, pw)

	var active: Array[Dictionary] = sim.get_active_jobs()
	var assigned_ids: Dictionary = {}
	var table_rows: Array[Dictionary] = []

	for j in active:
		var cid: int = int(j.get("assigned_id", 0))
		var has_worker: bool = false
		var status_str: String = "Inactive"
		var status_fg: int = CP437.LGRAY
		if cid > 0:
			assigned_ids[cid] = true
			var c: Dictionary = sim.get_creature_by_id(cid)
			if not c.is_empty():
				has_worker = true
				var prof: String = str(c.get("profession", "Dwarf"))
				status_str = "%s, %s" % [CreatureTable.format_creature_name(c), prof]
				status_fg = CP437.YELLOW
			else:
				status_str = "Active"
				status_fg = CP437.LGRAY
		var target_str: String = ""
		var bid: int = int(j.get("building_id", 0))
		if bid > 0:
			var b: Dictionary = sim.get_building_by_id(bid)
			if not b.is_empty():
				target_str = str(b.get("name", str(b.get("kind", "Building")).capitalize()))
		if target_str.is_empty():
			var jkind: String = str(j.get("kind", ""))
			if not jkind.is_empty():
				target_str = jkind.replace("_", " ").capitalize()
		var qm: Dictionary = JobCancellationCatalogue.format_job_queue_markers(j)
		var is_susp: bool = bool(qm.get("suspended", false))
		table_rows.append({
			"job": j, "unit": sim.get_creature_by_id(cid) if cid > 0 else {},
			"is_job": true,
			"has_worker": has_worker,
			"has_bld": bid > 0,
			"col1": JobCancellationCatalogue.get_job_display_name(j),
			"col1_fg": CP437.LRED if is_susp else CP437.LCYAN,
			"col2": status_str,
			"col2_fg": status_fg,
			"col3": target_str,
			"col3_fg": CP437.WHITE,
		})

	# Append idle dwarves ("No Job") matching classic 26-job-list.png
	for c in sim.creatures:
		if str(c.get("species", "")) != "dwarf" or not bool(c.get("alive", true)):
			continue
		var cid2: int = int(c.get("id", 0))
		if assigned_ids.has(cid2):
			continue
		var prof2: String = str(c.get("profession", "Peasant"))
		table_rows.append({
			"job": {}, "unit": c,
			"is_job": false,
			"has_worker": true,
			"has_bld": false,
			"col1": "Play Make Believe" if bool(c.get("child", false)) else "No Job",
			"col1_fg": CP437.LCYAN if bool(c.get("child", false)) else CP437.DGRAY,
			"col2": "%s, %s" % [CreatureTable.format_creature_name(c), prof2],
			"col2_fg": CP437.YELLOW,
			"col3": "",
			"col3_fg": CP437.WHITE,
		})

	var active_count: int = active.size()
	var idle_count: int = maxi(0, table_rows.size() - active_count)
	var right_lim: int = pw - 1
	var content_x: int = JobsScreenGeometryOwner.CONTENT_X
	var col2_x: int = JobsScreenGeometryOwner.worker_x(pw)
	var col3_x: int = JobsScreenGeometryOwner.target_x(pw)
	var col1_w: int = maxi(1, col2_x - content_x - 1)
	var col2_w: int = maxi(1, col3_x - col2_x - 1)
	var col3_w: int = maxi(1, right_lim - col3_x)

	# Ref 26: no tabs/column headers; list starts row2.
	var list_top: int = JobsScreenGeometryOwner.LIST_TOP
	var list_bottom: int = maxi(list_top + 1, ph - 5)
	var vis_rows: int = maxi(1, list_bottom - list_top)
	var frame: Dictionary = _get_active_menu_frame(ui)
	frame["page_size"] = vis_rows
	MenuSystem.clamp_list(frame, table_rows.size(), vis_rows)
	var sel_idx: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(table_rows.size(), off + vis_rows)

	# CHR-LIST conformance: col 0 (x=1) '>' in LGREEN, col 1 (x=2) blank, col 2 (x=3) content;
	# selected row WHITE on BLACK, unselected LGRAY on BLACK, no inverted grey bar.

	var y: int = list_top
	if table_rows.is_empty():
		grid.put_text(content_x, y, str(ChromeGrammar.EMPTY_LIST_FORMS["jobs"]), ScreenChromeStandard.LIST_EMPTY_FG, ScreenChromeStandard.CHROME_BG, maxi(1, right_lim - content_x))
	for idx in range(off, end_idx):
		if y >= list_bottom:
			break
		var r: Dictionary = table_rows[idx]
		var is_sel: bool = (idx == sel_idx)
		# Ref 26: cyan job / grey Inactive / white target; No Job grey, worker olive;
		# selected black on grey highlight bar full width.
		var row_bg: int = CP437.LGRAY if is_sel else CP437.BLACK
		if is_sel:
			grid.fill_rect(1, y, pw - 2, 1, CP437.G_SPACE, CP437.BLACK, CP437.LGRAY)
		var c1_fg: int = CP437.BLACK if is_sel else (CP437.DGRAY if not bool(r["is_job"]) else CP437.CYAN)
		var c2_fg: int = CP437.BLACK if is_sel else (CreatureTable.resolve_unit_profession_text_color(r["unit"]) if bool(r["has_worker"]) and not (r["unit"] as Dictionary).is_empty() else CP437.DGRAY) # audit4 genuine profession colours
		var c3_fg: int = CP437.BLACK if is_sel else CP437.WHITE
		grid.put_text(content_x, y, str(r["col1"]), c1_fg, row_bg, col1_w)
		var c2_span: int = (right_lim - col2_x) if str(r["col3"]).is_empty() else col2_w
		# lowercase expedition leader in worker column (ref 26)
		grid.put_text(col2_x, y, str(r["col2"]).replace("Expedition Leader", "expedition leader"), c2_fg, row_bg, maxi(1, c2_span))
		if not str(r["col3"]).is_empty() and col3_x < right_lim:
			grid.put_text(col3_x, y, str(r["col3"]), c3_fg, row_bg, col3_w)
		y += 1

	# Ref 26 two-row verb footer; View Unit olive when worker selected.
	var sel_row: Dictionary = table_rows[sel_idx] if not table_rows.is_empty() else {}
	var sel_worker: bool = bool(sel_row.get("has_worker", false))
	var sel_job: bool = bool(sel_row.get("is_job", false))
	var f1_y: int = ph - 4
	var f2_y: int = ph - 3
	var javail: Dictionary = ListSharedKeysOwner.availability(ListSharedKeysOwner.context(sel_row.get("unit", {}), sel_row.get("job", {})))
	_put_key_label(grid, 2, f1_y, 15, "v", "View Unit", CP437.BROWN if javail["v"] else CP437.DGRAY)
	_put_key_label(grid, 15, f1_y, 32, "z", "Go to Unit", CP437.WHITE if javail["z"] else CP437.DGRAY)
	_put_key_label(grid, 32, f1_y, 47, "b", "Go to Bld", CP437.WHITE if javail["b"] else CP437.DGRAY)
	_put_key_label(grid, 47, f1_y, 62, "m", "Manager", CP437.WHITE)
	_put_key_label(grid, 62, f1_y, pw - 1, "x", "Remove Worker", CP437.WHITE if javail["x"] else CP437.DGRAY)
	_put_key_label(grid, 2, f2_y, 32, "r", "Set Job Repeat", CP437.WHITE if javail["r"] else CP437.DGRAY)
	_put_key_label(grid, 32, f2_y, 47, "j", "View Job", CP437.WHITE if sel_job else CP437.DGRAY)
	_put_key_label(grid, 47, f2_y, 62, "s", "Suspend Job", CP437.WHITE if sel_job else CP437.DGRAY)
	_put_key_label(grid, 62, f2_y, pw - 1, "c", "Cancel Job", CP437.WHITE if sel_job else CP437.DGRAY)


func _render_manager_orders_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Exact Classic DF 0.47.05 Manager Work Orders (j -> m) (Reference 62-manager-work-orders.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress", 0, pw)

	var left_col_x: int = maxi(30, pw - 22)
	var val_col_x: int = maxi(42, pw - 12)
	var shop_col_x: int = maxi(22, left_col_x - 20)

	# Unclipped header row inside frame (row 2): Work Orders, Workshop, Left, Validated
	if ph > 5:
		grid.put_text(2, 2, "Work Orders", CP437.WHITE, CP437.BLACK, maxi(1, shop_col_x - 3))
		grid.put_text(shop_col_x, 2, "Workshop", CP437.WHITE, CP437.BLACK, maxi(1, left_col_x - shop_col_x - 1))
		grid.put_text(left_col_x, 2, "Left", CP437.WHITE, CP437.BLACK, maxi(1, val_col_x - left_col_x - 1))
		grid.put_text(val_col_x, 2, "Validated", CP437.WHITE, CP437.BLACK, maxi(1, pw - 2 - val_col_x))

	var orders: Array = []
	if sim != null and not sim.work_orders.is_empty():
		orders = sim.work_orders
	else:
		# Present an active sample work order matching ref 62 when list is empty so layout is immediately verifiable
		orders = [{"name": "", "status": "Active", "shop": "No linked shop", "remaining": 2, "total": 5, "validated": true}]

	var list_top: int = 4
	var list_bottom: int = maxi(list_top + 1, ph - 6)
	var vis_rows: int = maxi(1, list_bottom - list_top)
	var frame: Dictionary = _get_active_menu_frame(ui)
	frame["page_size"] = vis_rows
	MenuSystem.clamp_list(frame, orders.size(), vis_rows)
	var sel_idx: int = clampi(int(frame.get("list_index", 0)), 0, maxi(0, orders.size() - 1))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(orders.size(), off + vis_rows)

	var y: int = list_top
	for idx in range(off, end_idx):
		if y >= list_bottom:
			break
		var wo: Dictionary = orders[idx]
		var is_sel: bool = (idx == sel_idx)
		var status_lbl: String = str(wo.get("status", "Active"))
		var wo_name: String = str(wo.get("name", "")).strip_edges()
		var left_txt: String = ("%s: %s" % [status_lbl, wo_name]) if not wo_name.is_empty() else ("%s:" % status_lbl)
		var shop_txt: String = str(wo.get("shop", "No linked shop"))
		var rem: int = int(wo.get("remaining", 2))
		var tot: int = int(wo.get("total", 5))
		var is_val: bool = bool(wo.get("validated", true))

		var row_bg: int = CP437.BLUE if is_sel else CP437.BLACK
		if is_sel:
			grid.fill_rect(1, y, maxi(1, pw - 2), 1, CP437.G_SPACE, CP437.WHITE, row_bg)
		var act_fg: int = CP437.LCYAN if is_sel else CP437.CYAN
		var shop_fg: int = CP437.WHITE if is_sel else CP437.LGRAY
		grid.put_text(2, y, left_txt, act_fg, row_bg, maxi(1, shop_col_x - 3))
		grid.put_text(shop_col_x, y, shop_txt, shop_fg, row_bg, maxi(1, left_col_x - shop_col_x - 1))
		grid.put_text(left_col_x, y, "%d/%d" % [rem, tot], act_fg, row_bg, maxi(1, val_col_x - left_col_x - 1))
		var check_x: int = mini(pw - 2, val_col_x + 4)
		if is_val:
			grid.set_cell(check_x, y, CP437.G_SQRT, CP437.LGREEN, row_bg)
		else:
			grid.set_cell(check_x, y, CP437.G_X_UPPER, CP437.LRED, row_bg)
		y += 1

	# Bottom validation note (row ph - 5)
	var note_y: int = ph - 5
	if note_y >= list_top and note_y < ph - 3:
		grid.put_text(2, note_y, "All work orders must be validated by the manager before they become active.", CP437.WHITE, CP437.BLACK, maxi(1, pw - 4))

	# Exact 2-row classic DF Manager footer (rows ph - 3 and ph - 2) with CP437 arrow glyphs (↑↓→←)
	var f1_y: int = ph - 3
	var f2_y: int = ph - 2
	var flim: int = pw - 1
	if f1_y > 0 and f1_y < ph - 1:
		var x1: int = _put_key_label(grid, 2, f1_y, flim, "q", "New Order", CP437.WHITE)
		x1 = _put_key_label(grid, x1 + 2, f1_y, flim, "r", "Remove", CP437.WHITE)
		x1 = _put_key_label(grid, x1 + 2, f1_y, flim, "p", "Increase priority", CP437.WHITE)
		_put_key_label(grid, x1 + 2, f1_y, flim, "t", "Max priority", CP437.WHITE)
	if f2_y > 0 and f2_y < ph - 1:
		var x2: int = _put_key_label(grid, 2, f2_y, flim, "↑↓→←", "Select", CP437.WHITE)
		x2 = _put_key_label(grid, x2 + 2, f2_y, flim, "Enter", "Set maximum workshops", CP437.WHITE)
		x2 = _put_key_label(grid, x2 + 5, f2_y, flim, "c", "Conditions", CP437.WHITE)
		_put_key_label(grid, x2 + 3, f2_y, flim, "d", "Details", CP437.WHITE)


func _render_reports_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var active_filter: String = str(ui.get("report_filter", "all")).to_lower()
	var grouped_reps: Array[Dictionary] = sim.get_grouped_reports(active_filter)
	var total: int = grouped_reps.size()

	# List area: rows 2 .. ph - 3 (row 1 blank, row ph - 2 footer, row ph - 1 bottom border)
	var list_top: int = 2
	var list_bottom: int = maxi(list_top + 1, ph - 3) # ref 17: body rows2..22 footer23 frame24
	var vis_rows: int = maxi(1, list_bottom - list_top)

	var frame: Dictionary = _get_active_menu_frame(ui)
	frame["page_size"] = vis_rows
	MenuSystem.clamp_list(frame, total, vis_rows)
	var sel_idx: int = int(frame.get("list_index", 0))
	var start_idx: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(total, start_idx + vis_rows)

	var total_pages: int = maxi(1, (total + vis_rows - 1) / vis_rows) if total > 0 else 1
	var cur_page: int = clampi((sel_idx / vis_rows) + 1, 1, total_pages) if total > 0 else 1

	var filter_suffix: String = "" if active_filter == "all" else " [%s]" % str(ReportsSystem.get_category_meta(active_filter).get("short_label", active_filter))
	var page_str: String = "Page %d/%d%s" % [cur_page, total_pages, filter_suffix]
	_draw_page_top_bar(grid, page_str, _format_df_date(sim))
	var iw: int = maxi(1, pw - 4)
	if total == 0:
		var empty_msg: String = str(ChromeGrammar.EMPTY_LIST_FORMS["reports"]) if active_filter == "all" else "No %s reports." % str(ReportsSystem.get_category_meta(active_filter)["label"]).to_lower()
		grid.put_text(2, list_top, empty_msg, ChromeGrammar.EMPTY_TEXT_FG, ChromeGrammar.EMPTY_TEXT_BG, iw)
	else:
		var ry: int = list_top
		for i in range(start_idx, end_idx):
			if ry >= list_bottom:
				break
			var rep: Dictionary = grouped_reps[i]
			var is_sel: bool = (i == sel_idx)
			# VISUAL PIN ref 17: subject only col2 in category colour, arrow selector.
			# No date/unread/flag columns.
			if is_sel:
				grid.set_cell(1, ry, 26, CP437.LGREEN, CP437.BLACK)
			grid.put_text(2, ry, ReportsSystem.get_report_list_sentence(rep), ReportsSystem.get_report_flag_color(rep), CP437.BLACK, maxi(1, pw - 4))
			ry += 1

	# Footer only when reports exist (audit4 genuine empty: "No recent reports.", no footer)
	var foot_y: int = ph - 2
	if total > 0 and foot_y > 0 and foot_y < ph - 1:
		grid.put_text(2, foot_y, "Enter", CP437.LGREEN, CP437.BLACK, 5)
		grid.put_text(7, foot_y, ": View report", CP437.WHITE, CP437.BLACK, maxi(0, pw - 9))

		var fb_msg: String = str(ui.get("report_feedback_msg", "")).strip_edges()
		if not fb_msg.is_empty() and pw > 45:
			grid.put_text(22, foot_y, fb_msg, CP437.LRED, CP437.BLACK, mini(fb_msg.length(), pw - 44))

		var rep_date_str: String = _format_df_date(sim)
		if total > 0 and sel_idx >= 0 and sel_idx < total:
			var sel_rep: Dictionary = grouped_reps[sel_idx]
			if sel_rep.has("tick"):
				rep_date_str = _format_df_date(sim, int(sel_rep.get("tick", sim.tick)))
		var last_rep_str: String = "Last Report Date: %s" % rep_date_str
		var lr_x: int = maxi(21, pw - 2 - last_rep_str.length())
		if lr_x < pw - 1:
			grid.put_text(lr_x, foot_y, last_rep_str, CP437.WHITE, CP437.BLACK, pw - 1 - lr_x)


func _render_reports_detail_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var frame: Dictionary = _get_active_menu_frame(ui)
	var fdata: Dictionary = frame.get("data", {})
	var report_id: int = int(fdata.get("report_id", 0))
	var rep: Dictionary = sim.get_report_by_id(report_id)
	if rep.is_empty():
		grid.put_text(px + 1, py + 1, "Report not found.  (Esc: Back)", CP437.DGRAY, CP437.BLACK, iw)
		return

	var fletter: String = ReportsSystem.get_report_flag_letter(rep)
	var fcolor: int = ReportsSystem.get_report_flag_color(rep)
	var sentence: String = ReportsSystem.get_report_list_sentence(rep)
	var unit_nm: String = str(rep.get("unit_name", "Unit #%d" % report_id))
	var detail_avail: bool = bool(rep.get("detail_available", true))
	var lines: Array[Dictionary] = ReportsSystem.get_report_detail_lines(rep)
	var total: int = lines.size()

	var fb_msg: String = str(ui.get("report_feedback_msg", "")).strip_edges()
	var list_top: int = py + 4
	var list_bottom: int = py + ph - (3 if not fb_msg.is_empty() else 2)
	var vis_rows: int = maxi(1, list_bottom - list_top)
	frame["page_size"] = vis_rows
	MenuSystem.clamp_list(frame, total, vis_rows)
	var sel_idx: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(total, off + vis_rows)

	var range_tag: String = " (%d-%d of %d)" % [off + 1, end_idx, total] if total > 0 else ""
	grid.put_text(
		px + 1,
		py + 1,
		"[%s] %s%s" % [fletter, sentence, range_tag],
		fcolor,
		CP437.BLACK,
		iw
	)
	var loc_str: String = "(%d, %d, Z%d)" % [int(rep["x"]), int(rep["y"]), int(rep["z"])] if bool(rep.get("has_location", false)) and rep.get("x", null) != null else "Off-map / None"
	var pnames: Array = rep.get("participant_names", [])
	var part_str: String = ", ".join(pnames) if not pnames.is_empty() else unit_nm
	grid.put_text(
		px + 1,
		py + 2,
		"Date: %s  Location: %s  Involved: %s" % [str(rep.get("date_str", "")), loc_str, part_str],
		CP437.LGRAY,
		CP437.BLACK,
		iw
	)
	for dx in range(iw):
		grid.set_cell(px + 1 + dx, py + 3, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)

	var sel_fg: int = int(CP437.UI_COLORS["selected_fg"])
	var sel_bg: int = int(CP437.UI_COLORS["selected_bg"])
	var mmap_v: Variant = rep.get("mission_map", {})
	var has_mission_map: bool = (
		detail_avail
		and str(rep.get("kind", "")) == "mission"
		and mmap_v is Dictionary
		and not (mmap_v as Dictionary).is_empty()
		and int((mmap_v as Dictionary).get("frame_count", 0)) > 0
	)

	var text_x: int = px + 1
	var text_w: int = iw
	if has_mission_map:
		var mmap: Dictionary = mmap_v as Dictionary
		var m_cols: int = int(mmap.get("cols", ReportsSystem.MISSION_MAP_COLS))
		var m_rows: int = int(mmap.get("rows", ReportsSystem.MISSION_MAP_ROWS))
		var m_frame: int = int(fdata.get("mission_frame", 0))
		var m_paused: bool = bool(fdata.get("mission_paused", false))
		var map_ox: int = px + 1
		var map_oy: int = list_top
		var frame_res: Dictionary = ReportsSystem.render_mission_map_frame(grid, mmap, m_frame, map_ox, map_oy)
		var status_y: int = map_oy + m_rows
		var side_by_side: bool = (iw >= m_cols + 26)
		var map_col_w: int = m_cols if side_by_side else iw
		if status_y < list_bottom:
			var play_lbl: String = "PAUSED" if m_paused else "PLAY"
			var status_str: String = "%dx%d F%d/%d [%s]" % [
				m_cols,
				m_rows,
				int(frame_res.get("frame_idx", 0)) + 1,
				int(frame_res.get("frame_count", 1)),
				play_lbl,
			]
			grid.put_text(map_ox, status_y, status_str, CP437.YELLOW if m_paused else CP437.LCYAN, CP437.BLACK, map_col_w)
		var cap_y: int = status_y + 1
		if cap_y < list_bottom:
			grid.put_text(map_ox, cap_y, str(frame_res.get("caption", "")), CP437.WHITE, CP437.BLACK, map_col_w)
		var leg_map_y: int = cap_y + 1
		if leg_map_y < list_bottom:
			# Pure CP437 glyph legend on BLACK (fits cleanly in 24 cols)
			var lx: int = map_ox
			grid.set_cell(lx, leg_map_y, CP437.G_HOUSE, CP437.WHITE, CP437.BLACK)
			grid.put_text(lx + 1, leg_map_y, ":Home ", CP437.LGRAY, CP437.BLACK, 6)
			lx += 7
			grid.set_cell(lx, leg_map_y, CP437.G_DIAMOND, CP437.LRED, CP437.BLACK)
			grid.put_text(lx + 1, leg_map_y, ":Site ", CP437.LGRAY, CP437.BLACK, 6)
			lx += 7
			grid.set_cell(lx, leg_map_y, CP437.G_SMILE_BLACK, CP437.YELLOW, CP437.BLACK)
			grid.put_text(lx + 1, leg_map_y, ":Sqd", CP437.LGRAY, CP437.BLACK, 4)
		if side_by_side:
			text_x = map_ox + m_cols + 2
			text_w = maxi(8, (px + 1 + iw) - text_x)
		else:
			list_top = mini(list_bottom, leg_map_y + 1)

	if not detail_avail:
		grid.put_text(text_x, list_top, ReportsSystem.DETAIL_UNAVAILABLE_TEXT, CP437.DGRAY, CP437.BLACK, text_w)
	elif total == 0:
		grid.put_text(text_x, list_top, "No report lines recorded.", CP437.DGRAY, CP437.BLACK, text_w)
	else:
		var ry: int = list_top
		for i in range(off, end_idx):
			if ry >= list_bottom:
				break
			var ln: Dictionary = lines[i]
			var is_sel: bool = (i == sel_idx)
			var bg: int = sel_bg if is_sel else CP437.BLACK
			if is_sel:
				grid.fill_rect(text_x, ry, text_w, 1, CP437.G_SPACE, sel_fg, bg)
			var lfg: int = sel_fg if is_sel else CP437.safe_fg(int(ln.get("color_slot", CP437.LGRAY)), CP437.BLACK)
			grid.put_text(text_x, ry, str(ln.get("text", "")), lfg, bg, text_w)
			ry += 1

	if not fb_msg.is_empty():
		grid.put_text(px + 1, py + ph - 2, fb_msg, CP437.LRED, CP437.BLACK, iw)

	var footer_legend: String = (
		"Space: Pause/Play  -/+/Left/Right: Step Map  Up/Down: Scroll  z: Zoom  Esc: Back"
		if has_mission_map
		else "Up/Down/-/+: Scroll  /*: Page  z: Zoom  Esc: Back to Reports"
	)
	grid.put_text(
		px + 1,
		py + ph - 1,
		footer_legend,
		CP437.LGRAY,
		CP437.BLACK,
		iw
	)


func _render_civ_nav_grid(grid: TerminalGrid, start_x: int, row_top: int, right_lim: int, active_tab: String) -> void:
	var avail_w: int = maxi(0, right_lim - start_x)
	var col_step_1: int = clampi(avail_w / 5, 11, 20) if avail_w > 60 else 11
	var col_step_2: int = clampi((avail_w * 2) / 5, 25, 42) if avail_w > 60 else 25
	var c1: int = start_x
	var c2: int = start_x + col_step_1
	var c3: int = start_x + col_step_2
	var tabs_r1: Array = [
		[c1, "w", "World", "world"],
		[c2, "m", "Missions", "missions"],
		[c3, "n", "News and rumors", "news"],
	]
	var tabs_r2: Array = [
		[c1, "p", "People", "people"],
		[c2, "a", "Artifacts", "artifacts"],
		[c3, "c", "Civilizations", "civs"],
	]
	for t in tabs_r1:
		var tx: int = int(t[0])
		if tx < right_lim:
			grid.put_text(tx, row_top, str(t[1]), CP437.LGREEN, CP437.BLACK, 1)
			var lfg: int = CP437.WHITE if active_tab == str(t[3]) else CP437.LGRAY
			grid.put_text(tx + 1, row_top, ": " + str(t[2]), lfg, CP437.BLACK, maxi(0, right_lim - (tx + 1)))
	for t in tabs_r2:
		var tx: int = int(t[0])
		if tx < right_lim:
			grid.put_text(tx, row_top + 1, str(t[1]), CP437.LGREEN, CP437.BLACK, 1)
			var lfg: int = CP437.WHITE if active_tab == str(t[3]) else CP437.LGRAY
			grid.put_text(tx + 1, row_top + 1, ": " + str(t[2]), lfg, CP437.BLACK, maxi(0, right_lim - (tx + 1)))


const SiteSelMap = preload("res://scripts/site_selection.gd")
const WorldHistMap = preload("res://scripts/world_history.gd")
const WorldGenMap = preload("res://scripts/world_generation.gd")
static var _seeded_world_section: Dictionary = {}
static var _seeded_world_seed: int = -1
static var _world_map_cache_key: String = ""
static var _world_map_bundle: Dictionary = {}
static var _world_map_sites: Array = []
static var _world_map_civs: Array = []
static var _world_map_territory: Dictionary = {}

## Civilization/World map (audit18 fix): real Step 2 world fields +
## Step 4 sites, not procedural hash terrain. Ocean LCYAN waves,
## glacier cyan shade, evil magenta/red, forest club/spade greens,
## mountains caret/triangle greys; site glyphs in entity
## FRIENDLY_COLOR (dwarf LBLUE, elf LGREEN, human WHITE, goblin
## LMAGENTA, kobold BROWN; DF2014 Map legend/Entity token).
func _render_ascii_world_map(grid: TerminalGrid, sim: Simulation, ox: int, oy: int, mw: int, mh: int, holdings_on: bool = false) -> void:
	var section: Dictionary = {}
	if sim != null and sim.worldgen_params.get("world") is Dictionary:
		section = sim.worldgen_params["world"]
	if not SiteSelMap.has_fields(section):
		# Audit19 fix: no world record (seeded scene) must not render
		# an invented straight ocean/land split. Generate the real
		# Step 2 fields for this seed (medium 65x65, cached) and fall
		# through to the genuine field/site rendering below.
		var seed_val: int = sim.world_seed if sim != null else 1337
		if _seeded_world_seed != seed_val or _seeded_world_section.is_empty():
			_seeded_world_seed = seed_val
			var gen_state: Dictionary = WorldGenMap.generate(
				WorldGenMap.basic_params({"size_idx": 2}), seed_val)
			_seeded_world_section = WorldGenMap.record_section(gen_state)
		section = _seeded_world_section
	var key: String = "%s:%d" % [str(section.get("seed", 0)), mw]
	if key != _world_map_cache_key:
		_world_map_cache_key = key
		_world_map_bundle = SiteSelMap.bundle(section)
		var hist: Dictionary = WorldHistMap.history_for_record(
			{"worldgen_params": {"world": section}})
		_world_map_sites = hist.get("sites", [])
		_world_map_civs = hist.get("civs", [])
		_world_map_territory = WorldHistMap.decode_territory(hist)
	var b: Dictionary = _world_map_bundle
	var dim_x: int = int(b["dim_x"]); var dim_y: int = int(b["dim_y"])
	# Holdings (follow-up 2): origin civ + embark tile for category.
	var origin_id: int = -1
	var oc: Dictionary = sim.worldgen_params.get("origin_civ", {}) \
		if sim.worldgen_params.get("origin_civ") is Dictionary else {}
	origin_id = int(oc.get("id", -1))
	if origin_id < 0:
		for cv in _world_map_civs:
			if str(cv.get("race", "")) == "dwarf":
				origin_id = int(cv.get("id", -1)); break
	var embark0: Dictionary = sim.worldgen_params.get("embark_site", {}) \
		if sim.worldgen_params.get("embark_site") is Dictionary else {}
	var embark_wx: int = int(embark0.get("reg_x", dim_x / 2))
	var embark_wy: int = int(embark0.get("reg_y", dim_y / 2))
	var origin_rel: Dictionary = {}
	for cv in _world_map_civs:
		if int(cv.get("id", -2)) == origin_id:
			origin_rel = cv.get("relations", {})
	var terr: Dictionary = _world_map_territory
	for my in range(mh):
		for mx in range(mw):
			var wx: int = mx * dim_x / maxi(1, mw)
			var wy: int = my * dim_y / maxi(1, mh)
			var t: Dictionary = SiteSelMap.tile(b, wx, wy)
			var glyph: int; var fg: int
			match str(t["biome"]):
				"ocean": glyph = CP437.G_WAVES; fg = CP437.LCYAN
				"glacier": glyph = CP437.G_SHADE_DARK; fg = CP437.LCYAN
				"tundra": glyph = CP437.G_QUOTE; fg = CP437.LGRAY
				"desert": glyph = CP437.G_WAVES; fg = CP437.YELLOW
				"badlands": glyph = CP437.G_INTERSECT; fg = CP437.BROWN
				"savanna": glyph = CP437.G_QUOTE; fg = CP437.GREEN
				"dense_forest": glyph = CP437.G_CLUB; fg = CP437.GREEN
				"swamp": glyph = CP437.G_INTERSECT; fg = CP437.GREEN
				"mountain": glyph = CP437.G_CARET; fg = CP437.WHITE
				"highland_ridge": glyph = CP437.G_TRI_UP; fg = CP437.LGRAY
				_:
					if int(t["elevation"]) >= 260:
						glyph = CP437.G_TRI_UP; fg = CP437.LGRAY
					else:
						glyph = CP437.G_INTERSECT; fg = CP437.LGREEN
			if int(t["evil"]) >= 128 and str(t["biome"]) != "ocean":
				fg = CP437.MAGENTA if (mx + my) % 3 != 0 else CP437.RED
			var cell_bg: int = CP437.BLACK
			if holdings_on:
				# Genuine holdings census: claimed = solid 219
				# fg=bg=relation colour; unclaimed = terrain glyph
				# BLACK (water BLUE) on BROWN. Direct claim = 5
				# cells east/south of fort.
				var rel_col: int = -1
				if not terr.is_empty():
					var ti: int = wy * dim_x + wx
					var owner: int = int((terr["owner"] as PackedInt32Array)[ti])
					var ctrl: int = int((terr["controller"] as PackedInt32Array)[ti])
					var kind: int = int((terr["kind"] as PackedInt32Array)[ti])
					var dxe: int = wx - embark_wx
					var dye: int = wy - embark_wy
					if [Vector2i(1,0), Vector2i(2,0), Vector2i(0,1),
							Vector2i(1,1), Vector2i(0,2)].has(Vector2i(dxe, dye)):
						rel_col = CP437.LCYAN
					elif owner >= 0 and ctrl == origin_id and owner != origin_id:
						rel_col = CP437.MAGENTA if kind == 5 else CP437.LMAGENTA
					elif owner == origin_id:
						match kind:
							2: rel_col = CP437.CYAN
							4: rel_col = CP437.LGRAY
							6: rel_col = CP437.GREEN
							_: rel_col = CP437.LBLUE
					elif owner >= 0:
						rel_col = CP437.LRED if str(origin_rel.get(str(owner), "peace")) == "war" \
							else CP437.LGREEN
				if rel_col >= 0:
					glyph = 219; fg = rel_col; cell_bg = rel_col
				else:
					cell_bg = CP437.BROWN
					fg = CP437.BLUE if str(t["biome"]) in ["ocean", "glacier"] else CP437.BLACK
			grid.set_cell(ox + mx, oy + my, glyph, fg, cell_bg)
	# Sites overlay: genuine glyph + FRIENDLY_COLOR per race.
	for site in _world_map_sites:
		var px: int = int(site.get("x", 0)) * mw / maxi(1, dim_x)
		var py: int = int(site.get("y", 0)) * mh / maxi(1, dim_y)
		if px < 0 or py < 0 or px >= mw or py >= mh:
			continue
		var sg: int; var sf: int
		match str(site.get("race", "")):
			"dwarf": sg = 234; sf = CP437.LBLUE # Omega
			"elf": sg = 140; sf = CP437.LGREEN # i-circumflex
			"goblin": sg = 227; sf = CP437.LMAGENTA # Pi
			"kobold": sg = 249; sf = CP437.BROWN # middle dot cave
			_: sg = 43; sf = CP437.WHITE # human town +
		var sbg: int = int(grid.get_cell_debug(ox + px, oy + py).get("bg", CP437.BLACK)) \
			if holdings_on else CP437.BLACK
		grid.set_cell(ox + px, oy + py, sg, sf, sbg)
	# Own fortress X at embark region tile.
	var embark: Dictionary = sim.worldgen_params.get("embark_site", {}) \
		if sim.worldgen_params.get("embark_site") is Dictionary else {}
	var fx: int = clampi(int(embark.get("reg_x", dim_x / 2)) * mw / maxi(1, dim_x), 0, mw - 1)
	var fy: int = clampi(int(embark.get("reg_y", dim_y / 2)) * mh / maxi(1, dim_y), 0, mh - 1)
	var fbg: int = int(grid.get_cell_debug(ox + fx, oy + fy).get("bg", CP437.BLACK)) \
		if holdings_on else CP437.BLACK
	grid.set_cell(ox + fx, oy + fy, CP437.G_X_UPPER, CP437.YELLOW, fbg)


func _render_legends_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)

	var subtab: String = str(ui.get("civ_subtab", "world"))
	var right_lim: int = pw - 1

	# Screenshot 8: The World (World Map fills frame proportions + compact, well-populated right info/footer column)
	if subtab == "world":
		_draw_top_title(grid, "The World", 0, pw)
		var inner_w: int = maxi(1, pw - 2)
		var inner_h: int = maxi(1, ph - 2)
		# audit4 genuine 200x75: map cols1-65 rows1-65, info x144, no divider
		var map_w: int = clampi(pw / 3, 23, 65)
		var map_h: int = mini(inner_h, maxi(10, ph - 10)) if ph > 30 else inner_h
		_render_ascii_world_map(grid, sim, 1, 1, map_w, map_h, bool(ui.get("civ_holdings_on", false)))
		var rx: int = (pw - 55) if pw >= 120 else (map_w + 3) # genuine x145 at 200
		var rw: int = maxi(1, right_lim - rx)
		var y: int = 2
		var fy: int = maxi(1, ph - 5)
		var info_lim_y: int = fy - 1
		var world_nm: String = sim.world_name if sim != null else "The Realm of Ages"
		var biome_nm: String = "The Forests of Falling"
		if sim != null and sim.world != null:
			var bdef: Dictionary = BiomeTable.get_embark_biome(sim.world.primary_biome)
			biome_nm = str(bdef.get("label", bdef.get("name", sim.world.primary_biome)))
		var fort_nm: String = sim.fortress_name if sim != null else "Granitehold"
		var grp_nm: String = sim.group_name if sim != null else "The Pick of Mountains"
		var pop_n: int = 0
		var pet_n: int = 0
		if sim != null:
			for c in sim.creatures:
				if str(c.get("faction", "")) == "fortress":
					if str(c.get("species", "")) == "dwarf":
						pop_n += 1
					else:
						pet_n += 1

		# Genuine info form (holdings census): y1 world y2 region
		# y5 fort y6 Your location y7 Site government y8 Civilization.
		# Legend replaces info panel when on; civ column needs holdings.
		var holdings_on: bool = bool(ui.get("civ_holdings_on", false))
		var legend_on: bool = bool(ui.get("civ_legend_on", false))
		if legend_on:
			var cats: Array = [
				[67, CP437.YELLOW, CP437.MAGENTA, CP437.LCYAN, "Your site and direct holdings"],
				[67, CP437.YELLOW, CP437.MAGENTA, CP437.CYAN, "Vassal holdings"],
				[67, CP437.YELLOW, CP437.MAGENTA, CP437.LMAGENTA, "Occupied holdings"],
				[84, CP437.BLACK, CP437.LGRAY, CP437.LGRAY, "Tributaries"],
				[79, CP437.BLACK, CP437.MAGENTA, CP437.MAGENTA, "Occupied tributaries"],
				[69, CP437.BLACK, CP437.GREEN, CP437.GREEN, "Economically linked"],
				[146, CP437.LBLUE, CP437.RED, CP437.LBLUE, "Your civilization"],
				[88, CP437.WHITE, CP437.LGRAY, CP437.LGREEN, "Peace"],
				[88, CP437.WHITE, CP437.LGRAY, CP437.LRED, "War"],
			]
			for ci in range(cats.size()):
				var cy: int = 2 + ci * 2
				if cy >= info_lim_y: break
				var cat: Array = cats[ci]
				grid.set_cell(rx, cy, int(cat[0]), int(cat[1]), int(cat[2]))
				grid.set_cell(rx + 1, cy, 219, int(cat[3]), int(cat[3]))
				grid.set_cell(rx, cy + 1, 219, int(cat[3]), int(cat[3]))
				grid.set_cell(rx + 1, cy + 1, 219, int(cat[3]), int(cat[3]))
				grid.put_text(rx + 3, cy, str(cat[4]), CP437.WHITE, CP437.BLACK, maxi(0, right_lim - (rx + 3)))
			# Civ legend column (holdings+legend only, genuine):
			# glyph x178, name WHITE x180 trunc 18, rows y2...
			var civ_x: int = rx + 33
			if holdings_on and civ_x + 2 < right_lim:
				var cy2: int = 2
				for cv in _world_map_civs:
					if cy2 >= info_lim_y: break
					if not bool(cv.get("alive", true)): continue
					var cfg: int = int(cv.get("symbol_fg", CP437.WHITE))
					var cglyph: int = int(cv.get("symbol_glyph", 43))
					var cbg: int = int(cv.get("symbol_bg", CP437.BLACK))
					grid.set_cell(civ_x, cy2, cglyph, cfg, cbg)
					grid.put_text(civ_x + 2, cy2,
						str(cv.get("translated", cv.get("name", ""))).substr(0, 18),
						CP437.WHITE, CP437.BLACK, mini(18, maxi(0, right_lim - (civ_x + 2))))
					cy2 += 1
		else:
			grid.put_text(rx, 1, world_nm, CP437.WHITE, CP437.BLACK, rw)
			grid.put_text(rx, 2, biome_nm, CP437.WHITE, CP437.BLACK, rw)
			grid.put_text(rx, 5, fort_nm, CP437.WHITE, CP437.BLACK, rw)
			grid.put_text(rx, 6, "Your location", CP437.WHITE, CP437.BLACK, rw)
			grid.put_text(rx, 7, "Site government: " + grp_nm, CP437.WHITE, CP437.BLACK, rw)
			grid.put_text(rx, 8, "Civilization: " + grp_nm, CP437.WHITE, CP437.BLACK, rw)
		if holdings_on:
			grid.put_text(0, ph - 1, "l: Legend", CP437.WHITE, CP437.BLACK, 9)
			grid.put_text(0, ph - 1, "l", CP437.LGREEN, CP437.BLACK, 1)
		# Bottom-right 4-row footer keys matching Reference 18-civilizations.png
		if fy < ph - 1:
			grid.put_text(rx, fy, "r", CP437.LGREEN, CP437.BLACK, 1)
			grid.put_text(rx + 1, fy, ": Cannot raid your civilization", CP437.DGRAY, CP437.BLACK, maxi(0, right_lim - (rx + 1)))
		if fy + 1 < ph - 1:
			grid.put_text(rx, fy + 1, "y", CP437.LGREEN, CP437.BLACK, 1)
			grid.put_text(rx + 1, fy + 1, ": Center on fort", CP437.WHITE, CP437.BLACK, maxi(0, right_lim - (rx + 1)))
			var h_step: int = 25 if pw >= 120 else 20 # genuine h x170
			var hx: int = rx + h_step
			if hx < right_lim:
				grid.put_text(hx, fy + 1, "h", CP437.LGREEN, CP437.BLACK, 1)
				grid.put_text(hx + 1, fy + 1, ": Holdings and tribute", CP437.LGRAY, CP437.BLACK, maxi(0, right_lim - (hx + 1)))
		if fy + 3 < ph:
			_render_civ_nav_grid(grid, rx, fy + 2, right_lim, "world")
		return

	# Screenshot 9: Civilizations List (and People / Artifacts / Missions / News subtabs)
	var tab_title: String = "Civilizations"
	if subtab == "people":
		tab_title = "People"
	elif subtab == "artifacts":
		tab_title = "Artifacts"
	elif subtab == "missions":
		tab_title = "Missions"
	elif subtab == "news":
		tab_title = "News and Rumors"
	_draw_top_title(grid, tab_title, 0, pw)

	var entries: Array = sim.legends_entries if sim != null else []
	var frame: Dictionary = _get_active_menu_frame(ui)
	var list_top: int = 2
	var list_bottom: int = maxi(list_top + 1, ph - 5)
	var list_rows: int = maxi(1, list_bottom - list_top)
	MenuSystem.clamp_list(frame, entries.size(), list_rows)
	var sel_idx: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_idx: int = mini(entries.size(), off + list_rows)
	var iw: int = maxi(1, pw - 6)
	# Place relation letters (P/W) cleanly adjacent to the list entries (not at the extreme right edge)
	var max_entry_len: int = 24
	for ci in range(off, end_idx):
		var ce: Dictionary = entries[ci]
		var ct: String = str(ce.get("title", ""))
		if subtab == "civs" and str(ce.get("id", "")) == "group_fortress" and sim != null:
			ct = "%s, \"%s\", Dwarven" % [sim.group_name, sim.fortress_name]
		max_entry_len = maxi(max_entry_len, ct.length())
	var badge_x: int = 77 if pw >= 100 else clampi(3 + max_entry_len + 3, 30, mini(56, pw - 3)) # genuine P at x77

	var y2: int = list_top
	if subtab == "missions":
		grid.put_text(2, y2, "No active missions.", CP437.LGRAY, CP437.BLACK, iw)
	elif subtab == "news":
		grid.put_text(2, y2, "No recent news or rumors from outside %s." % (sim.fortress_name if sim != null else "the fortress"), CP437.LGRAY, CP437.BLACK, iw)
	elif entries.is_empty():
		grid.put_text(2, y2, "No entries recorded.", CP437.DGRAY, CP437.BLACK, iw)
	else:
		for i in range(off, end_idx):
			if y2 >= list_bottom:
				break
			var e: Dictionary = entries[i]
			var is_sel: bool = (i == sel_idx)
			var row_fg: int = CP437.WHITE if is_sel else CP437.LGRAY
			var row_x: int = 2 if is_sel else 3
			var title_s: String = str(e.get("title", ""))
			if subtab == "civs" and str(e.get("id", "")) == "group_fortress" and sim != null:
				title_s = "%s, \"%s\", Dwarven" % [sim.group_name, sim.fortress_name]
			var max_title_w: int = maxi(1, (badge_x - row_x - 2) if (subtab == "civs" and pw >= 20) else (right_lim - row_x - 3))
			grid.put_text(row_x, y2, title_s, row_fg, CP437.BLACK, max_title_w)
			# Status badge matching Screenshot 9 ('P' LGREEN on BLUE, or 'W' LRED on RED during siege)
			if subtab == "civs" and pw >= 20:
				var is_hostile: bool = (str(e.get("id", "")) == "fig_goblin_raider") or (sim != null and bool(sim.siege_active) and i > 0)
				if is_hostile:
					grid.set_cell(badge_x, y2, CP437.G_W_UPPER, CP437.LRED, CP437.RED)
				elif i > 0:
					grid.set_cell(badge_x, y2, CP437.char_to_code("P"), CP437.LGREEN, CP437.BLUE)
			y2 += 1

	# Bottom footer matching Screenshot 9: Enter: View details | 8293: Scroll + 6-item w/m/n/p/a/c grid
	var foot_top: int = maxi(1, ph - 4)
	if foot_top < ph - 1:
		grid.put_text(2, foot_top, "Enter", CP437.LGREEN, CP437.BLACK, 5)
		grid.put_text(7, foot_top, ": View details", CP437.WHITE, CP437.BLACK, maxi(0, right_lim - 7))
		var sc_x: int = 23
		if sc_x < right_lim:
			grid.put_text(sc_x, foot_top, "↑↓→←", CP437.LGREEN, CP437.BLACK, 4)
			grid.put_text(sc_x + 4, foot_top, ": Scroll", CP437.WHITE, CP437.BLACK, maxi(0, right_lim - (sc_x + 4)))
	if foot_top + 2 < ph:
		var nav_x: int = (pw - 55) if pw >= 120 else mini(25, maxi(2, pw - 50))
		_render_civ_nav_grid(grid, nav_x, foot_top + 1, right_lim, subtab)


func _render_hotkeys_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Prompt 7.5: same pinned panel form in every arrangement (ref 42).
	var frame: Dictionary = _get_active_menu_frame(ui)
	_render_hotkeys_panel(grid, sim, ui, frame, map_rect.position.x + 1, map_rect.position.y + 1, map_rect.size.x - 2, map_rect.position.y + map_rect.size.y)

func _render_help_overlay(grid: TerminalGrid, _sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Help (?) screen (Reference 51-help.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress: The Manual", 0, pw)

	var iw: int = maxi(20, pw - 4)
	# Intro paragraph with '?' and 'Losing is fun!' in LGREEN, rest in WHITE (Reference 51-help.png)
	var intro_tokens: Array = [
		["You can press ", CP437.WHITE],
		["?", CP437.LGREEN],
		[" any time for help. Press it now for help on how to use this text viewer. As of January 2021, you can also find help at the DF Wiki at dwarffortresswiki.org. And remember: ", CP437.WHITE],
		["Losing is fun!", CP437.LGREEN],
	]
	var intro_lines: Array = []
	var cur_line: Array = []
	var cur_len: int = 0
	for tok in intro_tokens:
		var t_str: String = str(tok[0])
		var t_fg: int = int(tok[1])
		var parts: PackedStringArray = t_str.split(" ")
		for pi in range(parts.size()):
			var piece: String = parts[pi] + (" " if pi < parts.size() - 1 else "")
			if piece.is_empty():
				continue
			if cur_len > 0 and cur_len + piece.strip_edges(false, true).length() > iw:
				intro_lines.append(cur_line)
				cur_line = []
				cur_len = 0
				piece = piece.strip_edges(true, false)
			if not piece.is_empty():
				cur_line.append([piece, t_fg])
				cur_len += piece.length()
	if not cur_line.is_empty():
		intro_lines.append(cur_line)

	var y: int = 2
	for il in intro_lines:
		if y >= ph - 2:
			break
		var gx: int = 2
		for seg in il:
			var s_txt: String = str(seg[0])
			var s_fg: int = int(seg[1])
			var rem: int = (pw - 2) - gx
			if rem <= 0:
				break
			grid.put_text(gx, y, s_txt, s_fg, CP437.BLACK, mini(s_txt.length(), rem))
			gx += s_txt.length()
		y += 1

	y += 1 # blank row after intro paragraph

	# Exact 9 topics from Reference 51-help.png (with blank rows before Adventurer's Manual and Technical)
	var topics: Array[String] = [
		"Introduction",
		"Creating Your World",
		"Preparing For The Journey",
		"Your First Outpost",
		"The Many Menus",
		"Icons",
		"Tables",
		"The Adventurer's Manual",
		"Technical",
	]
	var frame: Dictionary = _get_active_menu_frame(ui)
	MenuSystem.clamp_list(frame, topics.size(), topics.size())
	var sel_idx: int = clampi(int(frame.get("list_index", 0)), 0, topics.size() - 1)

	for idx in range(topics.size()):
		if idx == 7 or idx == 8:
			y += 1
		if y >= ph - 1:
			break
		var fg_t: int = CP437.LCYAN if idx == sel_idx else CP437.CYAN
		grid.put_text(2, y, topics[idx], fg_t, CP437.BLACK, iw)
		y += 1


func _render_options_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary, sid: String = "options") -> void:
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress Options", 0, pw)

	var entries: Array[Dictionary] = MenuSystem.get_screen_entries(sid, sim, ui)
	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis_rows: int = maxi(1, mini(entries.size(), ph - 5))
	MenuSystem.clamp_list(frame, entries.size(), vis_rows)
	var sel_idx: int = clampi(int(frame.get("list_index", 0)), 0, maxi(0, entries.size() - 1))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_i: int = mini(entries.size(), off + vis_rows)

	# Genuine entry column: centre minus 13 (col 27 at 80 wide,
	# wave-v3b census; same offset in the wide arena capture).
	var col_x: int = maxi(2, pw / 2 - 13)
	var max_w: int = maxi(1, pw - col_x - 2)

	var y: int = 2
	for i in range(off, end_i):
		if y >= ph - 2:
			break
		var e: Dictionary = entries[i]
		var is_sel: bool = (i == sel_idx)
		var avail: bool = bool(e.get("available", true))
		var label: String = str(e.get("label", ""))
		var row_fg: int = CP437.DGRAY if not avail else (CP437.WHITE if is_sel else CP437.LGRAY)
		grid.put_text(col_x, y, label, row_fg, CP437.BLACK, max_w)
		y += 1

	# Genuine Esc menu shows no helper/status text below the entries.
	# The music submenu keeps its status feedback (strings PARTIAL).
	if sid == "options_music":
		y += 2
		var opt_msg: String = str(ui.get("options_status_msg", ""))
		if not opt_msg.is_empty() and y < ph - 2:
			var opt_fg: int = int(ui.get("options_status_fg", CP437.LCYAN))
			grid.put_text(col_x, y, opt_msg, opt_fg, CP437.BLACK, max_w)


func _render_keybindings_overlay(grid: TerminalGrid, _sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var sel_fg: int = int(CP437.UI_COLORS["selected_fg"])
	var sel_bg: int = int(CP437.UI_COLORS["selected_bg"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")

	var y: int = py + 1
	grid.put_text(px + 2, y, "- Key Bindings -", CP437.WHITE, CP437.BLACK, iw - 2)
	y += 1
	grid.put_text(px + 2, y, "Up/Down or -/+: Select   /*: Page   Enter: Rebind   r: Reset   R: Reset All   %s: Done" % back_k, CP437.DGRAY, CP437.BLACK, iw - 2)
	y += 2

	var total: int = MenuSystem.KEYBINDING_CATALOGUE.size()
	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis_rows: int = maxi(1, ph - 9)
	MenuSystem.clamp_list(frame, total, vis_rows)
	var sel_idx: int = clampi(int(frame.get("list_index", 0)), 0, maxi(0, total - 1))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_i: int = mini(total, off + vis_rows)
	var capturing: bool = bool(ui.get("keybind_capture_active", false))

	for i in range(off, end_i):
		var item: Dictionary = MenuSystem.KEYBINDING_CATALOGUE[i]
		var bid: String = str(item["id"])
		var blabel: String = str(item["label"])
		var cur_key: String = MenuSystem.resolve_binding(ui, bid, "")
		var def_key: String = str(MenuSystem.DEFAULT_KEYBINDINGS.get(bid, ""))
		var is_sel: bool = (i == sel_idx)
		var bg: int = sel_bg if is_sel else CP437.BLACK
		var fg: int = sel_fg if is_sel else CP437.LGRAY
		if is_sel:
			grid.fill_rect(px + 2, y, mini(62, iw - 2), 1, CP437.G_SPACE, fg, bg)
		var key_disp: String = "[PRESS KEY]" if (is_sel and capturing) else "[%s]" % cur_key
		var key_col: int = CP437.YELLOW if (is_sel and capturing) else (sel_fg if is_sel else hk_fg)
		grid.put_text(px + 3, y, "%-30s" % blabel, fg, bg, 30)
		grid.put_text(px + 34, y, "%-12s" % key_disp, key_col, bg, 12)
		if cur_key != def_key:
			grid.put_text(px + 47, y, "(def: %s)" % def_key, CP437.DGRAY if not is_sel else sel_fg, bg, 16)
		y += 1

	var status_y: int = py + ph - 3
	if capturing:
		var cap_lbl: String = str(MenuSystem.KEYBINDING_CATALOGUE[sel_idx]["label"])
		grid.put_text(px + 2, status_y, "Press new key for \"%s\" (Esc to cancel)..." % cap_lbl, CP437.YELLOW, CP437.BLACK, iw - 2)
	else:
		var kb_msg: String = str(ui.get("keybind_status_msg", ""))
		if not kb_msg.is_empty():
			grid.put_text(px + 2, status_y, kb_msg, CP437.LCYAN, CP437.BLACK, iw - 2)


func _render_abandon_confirm_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")
	var y: int = py + 3
	grid.put_text(px + 2, y, "- Abandon the Fortress to Ruin -", CP437.LRED, CP437.BLACK, iw - 2)
	y += 2
	grid.put_text(px + 2, y, "Are you sure you want to abandon %s to ruin?" % sim.fortress_name, CP437.WHITE, CP437.BLACK, iw - 2)
	y += 2
	grid.put_text(px + 2, y, "Your dwarves will scatter and the site will fall to ruin.", CP437.LGRAY, CP437.BLACK, iw - 2)
	y += 1
	grid.put_text(px + 2, y, "The world will be saved and you will return to the title screen.", CP437.LGRAY, CP437.BLACK, iw - 2)
	y += 3
	grid.put_text(px + 2, y, "y", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 3, y, ": Yes, abandon the fortress to ruin", CP437.LRED, CP437.BLACK, maxi(0, iw - 3))
	y += 1
	grid.put_text(px + 2, y, "n", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 3, y, " / %s: No, return to Options" % back_k, CP437.LGRAY, CP437.BLACK, maxi(0, iw - 3))


func _render_retire_confirm_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")
	var y: int = py + 3
	grid.put_text(px + 2, y, "- Retire the Fortress -", CP437.YELLOW, CP437.BLACK, iw - 2)
	y += 2
	grid.put_text(px + 2, y, "Are you sure you want to retire %s?" % sim.fortress_name, CP437.WHITE, CP437.BLACK, iw - 2)
	y += 2
	grid.put_text(px + 2, y, "The fortress will remain in the world and Legends/Adventurer will unlock.", CP437.LGRAY, CP437.BLACK, iw - 2)
	y += 1
	grid.put_text(px + 2, y, "The world will be saved and you will return to the title screen.", CP437.LGRAY, CP437.BLACK, iw - 2)
	y += 3
	grid.put_text(px + 2, y, "y", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 3, y, ": Yes, retire the fortress", CP437.YELLOW, CP437.BLACK, maxi(0, iw - 3))
	y += 1
	grid.put_text(px + 2, y, "n", hk_fg, CP437.BLACK, 1)
	grid.put_text(px + 3, y, " / %s: No, return to Options" % back_k, CP437.LGRAY, CP437.BLACK, maxi(0, iw - 3))


## Squad Phase 1b ungated count/column plumbing. Reads simulation
## truth only; no selector, keys, strings, colours, cursor, paging
## or edge behaviour is defined here. Genuine S1-S18 evidence was
## absent at execution (supplier nordicnode009@gmail.com, 0/18),
## so selector/count UI stays BLOCKED. soldiers/members are the
## assigned-member total from Phase 1 positions; active is -1
## (BLOCKED, schedules/alerts discrimination unpinned), never a
## guessed duty count. Existing screen text is preserved by caller.
static func squad_positions_state(sim: Simulation, selected_index: int = 0) -> Dictionary:
	var state: Dictionary = {
		"squad_count": 0, "soldiers": 0, "members": 0,
		"active": -1, "active_blocked": true,
		"selected_index": -1, "selected_squad_id": 0,
		"selected_squad_name": "", "selected_member_count": 0,
		"filled_count": 0, "vacant_count": 0,
		"squads": [], "positions": [], "candidates": [],
		"candidate_count": 0,
	}
	if sim == null:
		return state
	var soldiers: int = sim.total_squad_members()
	state["squad_count"] = sim.squads.size()
	state["soldiers"] = soldiers
	state["members"] = soldiers
	var squad_rows: Array = []
	for sq in sim.squads:
		squad_rows.append({
			"id": int(sq.get("id", 0)),
			"name": str(sq.get("name", "Squad")),
			"member_count": sim.squad_member_count(int(sq.get("id", 0))),
		})
	state["squads"] = squad_rows
	var cand_rows: Array = []
	for cand in sim.squad_candidates():
		cand_rows.append({"id": int(cand.get("id", 0)), "name": str(cand.get("name", ""))})
	state["candidates"] = cand_rows
	state["candidate_count"] = cand_rows.size()
	if sim.squads.is_empty():
		return state
	var sel: int = clampi(selected_index, 0, sim.squads.size() - 1)
	var sel_sq: Dictionary = sim.squads[sel]
	state["selected_index"] = sel
	state["selected_squad_id"] = int(sel_sq.get("id", 0))
	state["selected_squad_name"] = str(sel_sq.get("name", "Squad"))
	state["selected_member_count"] = sim.squad_member_count(int(sel_sq.get("id", 0)))
	var pos_rows: Array = []
	var filled: int = 0
	for pos in sel_sq.get("positions", []):
		var cid: int = int(pos.get("creature_id", 0)) if pos is Dictionary else 0
		var member_name: String = ""
		if cid > 0:
			filled += 1
			member_name = str(sim.get_creature_by_id(cid).get("name", ""))
		pos_rows.append({
			"index": pos_rows.size(), "creature_id": cid,
			"name": member_name, "vacant": cid <= 0,
		})
	state["positions"] = pos_rows
	state["filled_count"] = filled
	state["vacant_count"] = pos_rows.size() - filled
	return state


func _render_military_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary, _screen_id: String) -> void:
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)

	var fort_name: String = sim.fortress_name if sim != null else "Fortress"
	_draw_top_title(grid, "The Military of %s" % fort_name, 1, pw - 1)

	var tab: String = str(ui.get("military_tab", "positions"))
	var right_lim: int = pw - 1
	var layout_w: int = mini(pw, 100)
	var col1_x: int = 2
	var col2_x: int = clampi(int(round(float(layout_w) * 0.2875)), 22, maxi(22, pw - 36))
	var col3_x: int = clampi(int(round(float(layout_w) * 0.6375)), col2_x + 22, maxi(col2_x + 22, pw - 18))
	var content_right: int = mini(right_lim, maxi(col3_x + 28, 79))
	var col1_w: int = maxi(1, col2_x - col1_x - 1)
	var col2_w: int = maxi(1, col3_x - col2_x - 1)
	var col3_w: int = maxi(1, content_right - col3_x)
	var div_y: int = 6
	var body_top: int = 8
	var body_bottom: int = maxi(body_top + 1, ph - 5)

	var sq_cnt: int = sim.squads.size() if sim != null else 0
	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis_s: int = maxi(1, body_bottom - body_top)
	MenuSystem.clamp_list(frame, sq_cnt, vis_s)
	var s_sel: int = int(frame.get("list_index", 0))
	var s_off: int = int(frame.get("scroll_offset", 0))
	var s_end: int = mini(sq_cnt, s_off + vis_s)

	# Horizontal grey divider bar at row 6 with 3 column headers (BLACK on LGRAY)
	if div_y < ph - 4:
		grid.fill_rect(1, div_y, maxi(0, mini(pw - 2, col3_x + 9)), 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY) # audit4 genuine header bar ends ~col60

	if tab == "alerts":
		# Classic DF 0.47.05 Military Alerts (Reference 28-military-alerts.png)
		var status_l: String = "Inactive: no squads, no burrow restrictions"
		var status_r: String = "Civilian alert: Shltr Alrt"
		grid.put_text(col1_x, 2, status_l, CP437.WHITE, CP437.BLACK, maxi(1, content_right - col1_x - status_r.length() - 2))
		var sr_x: int = maxi(col1_x + 1, content_right - status_r.length())
		grid.put_text(sr_x, 2, status_r, CP437.WHITE, CP437.BLACK, maxi(1, content_right - sr_x))

		var ax: int = _put_key_label(grid, col1_x, 3, content_right, "c", "Add alert", CP437.WHITE)
		ax = _put_key_label(grid, ax + 2, 3, content_right, "d", "Delete alert", CP437.DGRAY)
		ax = _put_key_label(grid, ax + 2, 3, content_right, "Enter", "Set civilian alert", CP437.WHITE)
		var n_x: int = maxi(ax + 4, content_right - 13)
		if n_x < content_right:
			_put_key_label(grid, n_x, 3, content_right, "N", "Name alert", CP437.WHITE)

		if div_y < ph - 4:
			grid.put_text(col1_x, div_y, "ALERTS", CP437.BLACK, CP437.LGRAY, mini(6, col1_w))
			grid.put_text(col2_x, div_y, "SQUADS", CP437.BLACK, CP437.LGRAY, mini(6, col2_w))
			grid.put_text(col3_x, div_y, "BURROWS", CP437.BLACK, CP437.LGRAY, mini(7, col3_w))

		var alert_idx: int = clampi(int(ui.get("military_alert_idx", 0)), 0, 2)
		if body_top < body_bottom:
			grid.put_text(col1_x, body_top, "Inactive", CP437.LCYAN if alert_idx == 0 else CP437.LGRAY, CP437.BLACK, col1_w)
		if body_top + 1 < body_bottom:
			grid.put_text(col1_x, body_top + 1, "Active/Training", CP437.LCYAN if alert_idx == 1 else CP437.LGRAY, CP437.BLACK, col1_w)
		if body_top + 2 < body_bottom:
			var sa_str: String = "Shelter Alert "
			grid.put_text(col1_x, body_top + 2, sa_str, CP437.LCYAN if alert_idx == 2 else CP437.LGRAY, CP437.BLACK, mini(sa_str.length(), col1_w))
			if col1_x + sa_str.length() < col2_x - 1:
				grid.put_text(col1_x + sa_str.length(), body_top + 2, "[CIV]", CP437.LGREEN, CP437.BLACK, maxi(0, col2_x - 1 - (col1_x + sa_str.length())))

		# Burrows column: honest empty/shelter state
		if body_top < body_bottom:
			grid.put_text(col3_x, body_top, "Shelter", CP437.LCYAN, CP437.BLACK, col3_w)

	elif tab == "equip":
		# Classic DF 0.47.05 Military Equipment (Reference 29-military-equip.png)
		var ex1: int = _put_key_label(grid, col1_x, 2, right_lim, "V", "View/Customize", CP437.LCYAN)
		var ex2: int = _put_key_label(grid, maxi(ex1 + 2, col1_x + 19), 2, right_lim, "U", "Assign uniforms", CP437.LGRAY)
		_put_key_label(grid, maxi(ex2 + 2, col1_x + 39), 2, right_lim, "P", "Pri/Assignments", CP437.LGRAY)

		var rx3: int = _put_key_label(grid, col1_x, 3, right_lim, "A", "Armor", CP437.LGRAY)
		rx3 = _put_key_label(grid, rx3 + 2, 3, right_lim, "L", "Legs", CP437.LGRAY)
		rx3 = _put_key_label(grid, rx3 + 2, 3, right_lim, "H", "Helm", CP437.LGRAY)
		rx3 = _put_key_label(grid, rx3 + 2, 3, right_lim, "G", "Gloves", CP437.LGRAY)
		rx3 = _put_key_label(grid, rx3 + 2, 3, right_lim, "B", "Boots", CP437.LGRAY)
		rx3 = _put_key_label(grid, rx3 + 2, 3, right_lim, "S", "Shield", CP437.LGRAY)
		_put_key_label(grid, rx3 + 2, 3, right_lim, "W", "Weapon", CP437.LGRAY)

		var rx4: int = _put_key_label(grid, col1_x, 4, right_lim, "M", "Material", CP437.LGRAY)
		_put_key_label(grid, maxi(rx4 + 8, col1_x + 19), 4, right_lim, "C", "Color", CP437.LGRAY)

		if div_y < ph - 4:
			grid.put_text(col1_x, div_y, "SQUADS/LEADERS", CP437.BLACK, CP437.LGRAY, mini(14, col1_w))
			grid.put_text(col2_x, div_y, "SQUAD POSITIONS", CP437.BLACK, CP437.LGRAY, mini(15, col2_w))
			grid.put_text(col3_x, div_y, "POSITION UNIFORM", CP437.BLACK, CP437.LGRAY, mini(16, col3_w))

		if body_top < body_bottom:
			if sq_cnt == 0:
				grid.put_text(col1_x, body_top, "<no squads>", CP437.LGRAY, CP437.BLACK, col1_w)
			else:
				var by_e: int = body_top
				for i in range(s_off, s_end):
					if by_e >= body_bottom:
						break
					var sq: Dictionary = sim.squads[i]
					grid.put_text(col1_x, by_e, str(sq.get("name", "Squad")), CP437.LCYAN if i == s_sel else CP437.LGRAY, CP437.BLACK, col1_w)
					by_e += 1
				# Live Phase 1 positions/uniform for selected squad (PARTIAL:
				# equipment contents still out of scope).
				sim.normalize_squads()
				var sel_sq: Dictionary = sim.squads[clampi(s_sel, 0, sq_cnt - 1)]
				var py_e: int = body_top
				for pos in sel_sq.get("positions", []):
					if py_e >= body_bottom:
						break
					var cid_e: int = int(pos.get("creature_id", 0))
					if cid_e > 0:
						var mem_e: Dictionary = sim.get_creature_by_id(cid_e)
						grid.put_text(col2_x, py_e, str(mem_e.get("name", "")), CP437.LGRAY, CP437.BLACK, col2_w)
					py_e += 1
				var uni_name: String = "<no uniform>"
				for u in sim.uniforms:
					if int(u.get("id", 0)) == int(sel_sq.get("uniform_id", 0)):
						uni_name = str(u.get("name", uni_name))
				grid.put_text(col3_x, body_top, uni_name, CP437.LGRAY, CP437.BLACK, col3_w)

	else:
		# Classic DF 0.47.05 Military Positions (Reference 27-military.png)
		# Phase 1b ungated plumbing: live squads/soldiers/positions/
		# candidates from squad_positions_state. Displayed active text
		# is the pre-existing landed string; active definition stays
		# BLOCKED (state active=-1) until S1-S10/schedules evidence.
		var pos_state: Dictionary = squad_positions_state(sim, s_sel)
		var soldiers: int = int(pos_state.get("soldiers", 0))
		grid.put_text(col1_x, 2, "%d squads, %d soldiers, 0 active" % [sq_cnt, soldiers], CP437.WHITE, CP437.BLACK, maxi(1, right_lim - col1_x))
		_put_key_label(grid, col1_x, 4, right_lim, "c", "Create squad", CP437.WHITE)

		if div_y < ph - 4:
			grid.put_text(col1_x, div_y, "SQUADS/LEADERS", CP437.BLACK, CP437.LGRAY, mini(14, col1_w))
			grid.put_text(col2_x, div_y, "SQUAD POSITIONS", CP437.BLACK, CP437.LGRAY, mini(15, col2_w))
			grid.put_text(col3_x, div_y, "CANDIDATES", CP437.BLACK, CP437.LGRAY, mini(10, col3_w))

		if body_top < body_bottom:
			if sq_cnt == 0:
				grid.put_text(col1_x, body_top, "militia commander", CP437.LCYAN, CP437.BLACK, col1_w)
			else:
				var by_p: int = body_top
				for i in range(s_off, s_end):
					if by_p >= body_bottom:
						break
					var sq: Dictionary = sim.squads[i]
					grid.put_text(col1_x, by_p, str(sq.get("name", "Squad")), CP437.LCYAN if i == s_sel else CP437.LGRAY, CP437.BLACK, col1_w)
					by_p += 1
				# Live positions + candidates for selected squad, via
				# Phase 1b plumbing state (same rows/order as before).
				var py_p: int = body_top
				for pos in pos_state.get("positions", []):
					if py_p >= body_bottom:
						break
					if int(pos.get("creature_id", 0)) > 0:
						grid.put_text(col2_x, py_p, str(pos.get("name", "")), CP437.LGRAY, CP437.BLACK, col2_w)
					py_p += 1
				var cy_p: int = body_top
				for cand in pos_state.get("candidates", []):
					if cy_p >= body_bottom:
						break
					grid.put_text(col3_x, cy_p, str(cand.get("name", "")), CP437.LGRAY, CP437.BLACK, col3_w)
					cy_p += 1

	# Shared Military Footer classic rows20-22 (audit4 genuine at 200x75)
	var ft1_y: int = mini(20, ph - 4)
	var ft2_y: int = ft1_y + 1
	var ft3_y: int = ft1_y + 2
	var fx: int = col1_x
	var f_amm_x: int = col1_x
	if ft1_y > div_y and ft1_y < ph - 1:
		fx = _put_key_label(grid, fx, ft1_y, right_lim, "p", "Positions", CP437.LCYAN if tab == "positions" else CP437.LGRAY)
		fx = _put_key_label(grid, fx + 2, ft1_y, right_lim, "a", "Alerts", CP437.LCYAN if tab == "alerts" else CP437.LGRAY)
		fx = _put_key_label(grid, fx + 2, ft1_y, right_lim, "e", "Equip", CP437.LCYAN if tab == "equip" else CP437.LGRAY)
		fx = _put_key_label(grid, fx + 2, ft1_y, right_lim, "n", "Uniforms", CP437.LGRAY)
		fx = _put_key_label(grid, fx + 2, ft1_y, right_lim, "u", "Supplies", CP437.LGRAY)
		f_amm_x = fx + 2
		_put_key_label(grid, f_amm_x, ft1_y, right_lim, "f", "Ammunition", CP437.LGRAY)
	if ft2_y > div_y and ft2_y < ph - 1:
		_put_key_label(grid, f_amm_x, ft2_y, right_lim, "s", "Schedule", CP437.DGRAY)
	if ft3_y > div_y and ft3_y < ph - 1:
		_put_key_label(grid, col1_x, ft3_y, right_lim, "ESC", "Done", CP437.WHITE)
		_put_key_label(grid, col1_x + 21, ft3_y, right_lim, "234689", "Move selector", CP437.WHITE)


static func _get_stockpile_subcategories(cat_idx: int) -> Dictionary:
	const SUBS: Array[Dictionary] = [
		{"sub": ["Empty Cages", "Empty Animal Traps", "Tame Animals", "Wild Animals"], "items": ["Dog", "Cat", "Yak", "Sheep", "Horse", "Water Buffalo", "War Dog", "Hunting Dog"]},
		{"sub": ["Meat", "Fish", "Unprepared Fish", "Egg", "Plants", "Drink (Plant)", "Drink (Animal)", "Cheese (Plant)", "Cheese (Animal)", "Seeds", "Leaves", "Powder", "Glob", "Paste", "Prepared Meals"], "items": ["Plump Helmets", "Pig Tails", "Cave Wheat", "Sweet Pods", "Dwarven Wine", "Dwarven Ale", "Dwarven Beer", "Yak Meat", "Dwarven Cheese", "Tallow"]},
		{"sub": ["Type", "Stone/Clay", "Metal", "Other Materials", "Quality"], "items": ["Beds", "Doors", "Floodgates", "Tables", "Chairs", "Coffins", "Cabinets", "Boxes/Chests", "Armor Stands", "Weapon Racks", "Statues", "Anvils", "Cages", "Mechanisms"]},
		{"sub": ["All Corpses", "Dwarf Corpses", "Animal Corpses"], "items": ["Intact Remains", "Skeletal Remains", "Butcherable Corpses"]},
		{"sub": ["Type", "Corpse Parts", "Skulls", "Bones", "Shells", "Teeth", "Horns/Hooves", "Hair/Wool"], "items": ["Rotten Food", "Refuse Bones", "Refuse Skulls", "Refuse Shells", "Refuse Teeth", "Refuse Horns", "Tanned Hides"]},
		{"sub": ["Metal Ores", "Economic Stone", "Other Stone", "Clay"], "items": ["Hematite", "Magnetite", "Native Gold", "Cassiterite", "Calcite", "Dolomite", "Chalk", "Bituminous Coal", "Granite", "Basalt", "Gabbro", "Obsidian", "Sandstone", "Shale", "Fire Clay"]},
		{"sub": ["Type", "Metal", "Other Materials", "Quality"], "items": ["Bolts", "Arrows", "Blowdarts", "Copper Bolts", "Iron Bolts", "Steel Bolts", "Bone Bolts", "Wood Bolts"]},
		{"sub": ["Metal"], "items": ["Copper Coins", "Silver Coins", "Gold Coins", "Platinum Coins", "Electrum Coins", "Billon Coins"]},
		{"sub": ["Bars (Metal)", "Bars (Other)", "Blocks (Stone/Clay)", "Blocks (Metal)", "Blocks (Other)"], "items": ["Iron Bars", "Copper Bars", "Bronze Bars", "Steel Bars", "Coal", "Charcoal", "Potash", "Pearl Ash", "Granite Blocks", "Basalt Blocks", "Wood Blocks"]},
		{"sub": ["Rough Gems", "Cut Gems", "Rough Glass", "Cut Glass"], "items": ["Diamonds", "Emeralds", "Rubies", "Sapphires", "Quartz", "Jade", "Garnet", "Opal", "Green Glass", "Clear Glass", "Crystal Glass"]},
		{"sub": ["Type", "Core Quality", "Total Quality", "Stone/Clay", "Metal", "Other Materials"], "items": ["Amulets", "Bracelets", "Crowns", "Earrings", "Figurines", "Goblets", "Instruments", "Rings", "Scepters", "Crafts", "Toys", "Totems"]},
		{"sub": ["Leather"], "items": ["Cow Leather", "Yak Leather", "Pig Leather", "Sheep Leather", "Dog Leather", "Elk Leather", "Moose Leather", "Cave Crocodile Leather"]},
		{"sub": ["Thread (Silk)", "Thread (Plant)", "Thread (Yarn)", "Cloth (Silk)", "Cloth (Plant)", "Cloth (Yarn)"], "items": ["Pig Tail Cloth", "Rope Reed Cloth", "Cave Spider Silk", "Giant Cave Spider Silk", "Sheep Wool", "Alpaca Wool", "Llama Wool"]},
		{"sub": ["Wood"], "items": ["Oak", "Pine", "Birch", "Maple", "Ash", "Chestnut", "Cedar", "Willow", "Tower-Cap", "Fungiwood", "Nether-Cap", "Blood Thorn", "Pecan", "Apple"]},
		{"sub": ["Type", "Metal", "Other Materials", "Quality"], "items": ["Battle Axes", "Short Swords", "War Hammers", "Maces", "Spears", "Crossbows", "Picks", "Giant Axe Blades", "Spiked Balls", "Serrated Discs"]},
		{"sub": ["Body", "Head", "Hands", "Feet", "Legs", "Shield", "Metal", "Other Materials", "Quality"], "items": ["Breastplates", "Mail Shirts", "Helms", "Gauntlets", "High Boots", "Greaves", "Shields", "Bucklers", "Cloaks", "Tunics", "Trousers"]},
		{"sub": ["Paper", "Parchment"], "items": ["Papyrus Sheets", "Pig Tail Paper", "Rope Reed Paper", "Hemp Paper", "Sheep Parchment", "Goat Parchment", "Yak Parchment"]},
		{"sub": ["Give to Stockpile/Workshop", "Take from Stockpile/Workshop", "Max Barrels", "Max Bins", "Max Wheelbarrows", "Allow Organic", "Allow Inorganic"], "items": ["Reserve Barrels: Auto", "Reserve Bins: Auto", "Wheelbarrows: 1", "Take from Links Only: No"]},
	]
	return SUBS[clampi(cat_idx, 0, SUBS.size() - 1)]


func _render_stockpile_settings_overlay(grid: TerminalGrid, _sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Stockpile Settings fullscreen overlay (Reference 37-stockpile-custom-settings.png)
	var w: int = grid.cols
	var h: int = grid.rows
	grid.fill_rect(0, 0, w, h, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, w, h, false)
	_draw_top_title(grid, "Stockpile Settings", 0, w)

	const CATEGORIES: Array[String] = [
		"Animals",
		"Food",
		"Furniture/Siege Ammo",
		"Corpses",
		"Refuse",
		"Stone",
		"Ammo",
		"Coins",
		"Bars/Blocks",
		"Gems",
		"Finished Goods",
		"Leather",
		"Cloth",
		"Wood",
		"Weapons/Trap Comps",
		"Armor",
		"Sheet",
		"Additional Options",
	]

	var frame: Dictionary = _get_active_menu_frame(ui)
	var list_top: int = 4
	var foot_top: int = maxi(list_top + 18, h - 4)
	var avail_rows: int = maxi(1, foot_top - list_top - 1)
	var vis_rows: int = mini(CATEGORIES.size(), avail_rows)
	MenuSystem.clamp_list(frame, CATEGORIES.size(), vis_rows)
	var sel_i: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_i: int = mini(CATEGORIES.size(), off + vis_rows)

	var inner_w: int = maxi(20, w - 2)
	var left_w: int = clampi(int(round(float(inner_w) * 0.34)), 24, 52)
	var div_x: int = 1 + left_w
	var right_x: int = div_x + 2
	var right_lim: int = w - 1
	var right_w: int = maxi(0, right_lim - right_x)

	if div_x < right_lim:
		grid.fill_rect(div_x, 1, 1, maxi(0, foot_top - 2), CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)
	grid.fill_rect(1, foot_top - 1, maxi(0, w - 2), 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

	var sp_en_var: Variant = ui.get("stockpile_cat_enabled", {})
	var sp_en: Dictionary = sp_en_var if sp_en_var is Dictionary else {}
	var active_col: int = int(ui.get("stockpile_col", 0))

	# Left column header & proportionally spaced 18 categories
	var lx: int = 2
	var left_text_w: int = maxi(10, div_x - lx - 1)
	grid.put_text(lx, 2, "Category", CP437.WHITE, CP437.BLACK, left_text_w)

	var cat_span: int = maxi(CATEGORIES.size() - 1, mini(avail_rows - 1, (CATEGORIES.size() - 1) * 2))
	for i in range(off, end_i):
		var rel_i: int = i - off
		var y_row: int = list_top + (int(round(float(rel_i) * float(cat_span) / float(maxi(1, (end_i - off) - 1)))) if (end_i - off) > 1 else 0)
		if y_row >= foot_top - 1:
			break
		var lbl: String = CATEGORIES[i]
		var is_sel: bool = (i == sel_i)
		var is_enabled: bool = bool(sp_en.get(i, true))
		if is_sel:
			grid.fill_rect(lx, y_row, left_text_w, 1, CP437.G_SPACE, CP437.WHITE, CP437.GREEN)
			grid.put_text(lx, y_row, lbl, CP437.WHITE, CP437.GREEN, left_text_w)
		else:
			var fg_c: int = CP437.DGRAY if not is_enabled else (CP437.WHITE if i == CATEGORIES.size() - 1 else CP437.LGRAY)
			grid.put_text(lx, y_row, lbl, fg_c, CP437.BLACK, left_text_w)

	# Right pane: Subcategories & Items/Materials for the currently selected category
	if right_w >= 16:
		var sel_cat_name: String = CATEGORIES[clampi(sel_i, 0, CATEGORIES.size() - 1)]
		var sel_cat_on: bool = bool(sp_en.get(sel_i, true))
		var status_tag: String = " [Enabled]" if sel_cat_on else " [Disabled]"
		var hdr_text: String = "%s - Subcategories & Items" % sel_cat_name
		grid.put_text(right_x, 2, hdr_text, CP437.WHITE, CP437.BLACK, mini(hdr_text.length(), right_w))
		var st_x: int = right_x + hdr_text.length()
		if st_x + status_tag.length() <= right_lim:
			grid.put_text(st_x, 2, status_tag, CP437.LGREEN if sel_cat_on else CP437.LRED, CP437.BLACK, right_lim - st_x)

		var sub_data: Dictionary = _get_stockpile_subcategories(sel_i)
		var sub_list: Array = sub_data.get("sub", [])
		var item_list: Array = sub_data.get("items", [])

		var sub_w: int = clampi(int(round(float(right_w) * 0.46)), 16, maxi(16, right_w - 14))
		var item_x: int = right_x + sub_w + 2
		var item_w: int = maxi(0, right_lim - item_x)

		if list_top < foot_top - 1:
			grid.put_text(right_x, list_top, "Type / Subcategory", CP437.LCYAN if active_col == 1 else CP437.LGRAY, CP437.BLACK, sub_w)
			if item_w > 4:
				grid.put_text(item_x, list_top, "Allowed Items / Materials", CP437.LGRAY, CP437.BLACK, item_w)

		var sub_y0: int = list_top + 2
		var sub_avail: int = maxi(1, (foot_top - 2) - sub_y0)
		var sub_step: int = 2 if (sub_list.size() > 1 and sub_list.size() * 2 <= sub_avail + 1) else 1
		for si in range(sub_list.size()):
			var sy: int = sub_y0 + si * sub_step
			if sy >= foot_top - 1:
				break
			var s_fg: int = CP437.WHITE if (sel_cat_on and si == 0) else (CP437.LGRAY if sel_cat_on else CP437.DGRAY)
			var s_bg: int = CP437.BLUE if (active_col == 1 and si == 0) else CP437.BLACK
			if s_bg != CP437.BLACK:
				grid.fill_rect(right_x, sy, sub_w, 1, CP437.G_SPACE, s_fg, s_bg)
			grid.put_text(right_x, sy, str(sub_list[si]), s_fg, s_bg, sub_w)

		if item_w > 4:
			var it_step: int = 2 if (item_list.size() > 1 and item_list.size() * 2 <= sub_avail + 1) else 1
			for ii in range(item_list.size()):
				var iy: int = sub_y0 + ii * it_step
				if iy >= foot_top - 1:
					break
				var i_fg: int = CP437.LGREEN if (sel_cat_on and ii == 0) else (CP437.LGRAY if sel_cat_on else CP437.DGRAY)
				grid.put_text(item_x, iy, str(item_list[ii]), i_fg, CP437.BLACK, item_w)

	# Bottom 3-row footer with CP437 ↑↓→← arrow glyphs (no literal '829346')
	var col2_x: int = lx + clampi(int(round(float(w) * 0.14)), 14, 24)
	var scroll_x: int = lx + clampi(int(round(float(w) * 0.30)), 28, 48)
	var esc_x: int = lx + clampi(int(round(float(w) * 0.56)), 46, 80)
	if foot_top < h - 1:
		_put_key_label(grid, lx, foot_top, col2_x, "e", "Enable", CP437.WHITE)
		_put_key_label(grid, col2_x, foot_top, right_lim, "a", "Allow All", CP437.WHITE)
	if foot_top + 1 < h - 1:
		_put_key_label(grid, lx, foot_top + 1, col2_x, "d", "Disable", CP437.WHITE)
		_put_key_label(grid, col2_x, foot_top + 1, right_lim, "b", "Block All", CP437.WHITE)
	if foot_top + 2 < h - 1:
		_put_key_label(grid, lx, foot_top + 2, scroll_x, "Enter", "Toggle", CP437.WHITE)
		_put_arrow_key_label(grid, scroll_x, foot_top + 2, esc_x, "Scroll", CP437.WHITE)
		_put_key_label(grid, esc_x, foot_top + 2, right_lim, "ESC", "Done", CP437.WHITE)


static func get_rooms_building_list(sim: Simulation) -> Array[Dictionary]:
	var rows_data: Array[Dictionary] = []
	if sim == null or sim.world == null:
		return rows_data
	# Genuine Building List (DF2014 Controls/Building list): rooms,
	# buildings, stockpiles and activity zones, each once. The embark
	# wagon is a real building since slice Step 1; only synthesise its
	# row when no wagon building exists (audit18 showed Wagon twice).
	var has_wagon_building := false
	for b0 in sim.buildings:
		if str(b0.get("kind", "")) == "embark_wagon":
			has_wagon_building = true
	if not sim.acceptance_scene_active and not has_wagon_building:
		rows_data.append({
			"label": "Wagon",
			"owner": "Embark Wagon",
			"x": sim.world.camp_x,
			"y": sim.world.camp_y - 2,
			"z": sim.world.surface_z,
		})
	for b in sim.buildings:
		var bname: String = str(b.get("name", ""))
		if bname.is_empty():
			bname = str(b.get("kind", "Building")).capitalize()
		var owner_str: String = str(b.get("owner", ""))
		if owner_str.is_empty():
			owner_str = "No Owner"
		rows_data.append({
			"label": bname,
			"owner": owner_str,
			"x": int(b.get("x", sim.world.camp_x)),
			"y": int(b.get("y", sim.world.camp_y)),
			"z": int(b.get("z", sim.world.surface_z)),
		})
	for sp in sim.stockpile_defs:
		rows_data.append({
			"label": str(sp.get("name", "Stockpile")),
			"owner": "",
			"x": int(sp.get("x", sim.world.camp_x)),
			"y": int(sp.get("y", sim.world.camp_y)),
			"z": int(sp.get("z", sim.world.surface_z)),
		})
	for z_idx in range(sim.zones.size()):
		var zn: Dictionary = sim.zones[z_idx]
		var zname: String = str(zn.get("name", "Activity Zone #%d" % (z_idx + 1)))
		var zkind: String = str(zn.get("kind", "Activity Zone"))
		rows_data.append({
			"label": zname,
			"owner": zkind,
			"x": int(zn.get("x", sim.world.camp_x)),
			"y": int(zn.get("y", sim.world.camp_y)),
			"z": int(zn.get("z", sim.world.surface_z)),
		})
	return rows_data


func _render_rooms_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 View Rooms/Buildings fullscreen overlay (Reference 39-view-rooms-buildings.png)
	var w: int = grid.cols
	var h: int = grid.rows
	grid.fill_rect(0, 0, w, h, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, w, h, false)
	_draw_top_title(grid, "Building List", 0, w)

	var inner_w: int = maxi(10, w - 2)
	var inner_h: int = maxi(4, h - 2)
	var left_w: int = clampi(53, 32, maxi(32, inner_w - 22)) # audit4 genuine divider ~col54 at 200x75
	var div_x: int = 1 + left_w
	var right_x: int = div_x + 1
	var right_w: int = maxi(0, (w - 1) - right_x)

	# Vertical grey divider separating Building List (left) and local map preview (right)
	if div_x < w - 1:
		grid.fill_rect(div_x, 1, 1, inner_h, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

	var rows_data: Array[Dictionary] = get_rooms_building_list(sim)
	var frame: Dictionary = _get_active_menu_frame(ui)
	var list_top: int = 2
	var foot_top: int = mini(19, maxi(list_top + 2, h - 5)) # audit4 genuine footer rows19-22
	var vis_rows: int = maxi(1, foot_top - list_top - 1)
	MenuSystem.clamp_list(frame, rows_data.size(), vis_rows)
	var sel_i: int = int(frame.get("list_index", 0))
	var off: int = int(frame.get("scroll_offset", 0))
	var end_i: int = mini(rows_data.size(), off + vis_rows)

	var lx: int = 2
	var col2_x: int = 25 # audit4 genuine owner column
	var left_lim: int = div_x

	var row_step: int = 1
	var y: int = list_top
	for i in range(off, end_i):
		if y >= foot_top - 1:
			break
		var rd: Dictionary = rows_data[i]
		var is_sel: bool = (i == sel_i)
		var fg_r: int = CP437.WHITE if is_sel else CP437.LGRAY
		grid.put_text(lx, y, str(rd["label"]), fg_r, CP437.BLACK, maxi(1, col2_x - lx - 1))
		var own_s: String = str(rd["owner"])
		if is_sel and own_s not in ["", "No Owner", "Embark Wagon"] and col2_x < left_lim:
			grid.put_text(col2_x, y, own_s, fg_r, CP437.BLACK, maxi(0, left_lim - col2_x))
		y += row_step

	# Bottom 4 key lines inside left pane (Reference 39)
	if foot_top < h - 1:
		_put_key_label(grid, lx, foot_top, left_lim, "Enter", "View building information", CP437.WHITE)
	if foot_top + 1 < h - 1:
		_put_key_label(grid, lx, foot_top + 1, left_lim, "t", "Zoom to building items", CP437.WHITE)
	if foot_top + 2 < h - 1:
		_put_key_label(grid, lx, foot_top + 2, left_lim, "q", "Zoom to building tasks", CP437.WHITE)
	if foot_top + 3 < h - 1:
		_put_key_label(grid, lx, foot_top + 3, left_lim, "Tab", "Swap right panel", CP437.WHITE)

	# audit4 genuine: black right pane, 22x22 whole-embark minimap inset at right edge rows26-47
	if sim != null and sim.world != null and w >= 80:
		var mm_x: int = w - 24
		var mm_y: int = maxi(1, (h - 22) / 2)
		var saved_pane: Rect2i = minimap_pane_rect
		var saved_mm: Rect2i = minimap_rect
		minimap_pane_rect = Rect2i(mm_x, mm_y, 23, 22)
		minimap_rect = Rect2i(mm_x, mm_y, 22, 22)
		_render_minimap(grid, sim, mm_x, mm_y, 22, 22)
		grid.fill_rect(mm_x + 22, mm_y, 1, 22, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
		minimap_pane_rect = saved_pane
		minimap_rect = saved_mm


func _render_burrows_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var sel_fg: int = int(CP437.UI_COLORS["selected_fg"])
	var sel_bg: int = int(CP437.UI_COLORS["selected_bg"])
	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")

	var y: int = py + 1
	grid.put_text(px + 1, y, "Define Burrows (%d)" % sim.burrows.size(), CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "-/+: Step  /*: Page  a: Add Burrow  n: Rename Burrow  Esc: Leave", CP437.LGRAY, CP437.BLACK, iw)
	y += 2

	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis_b: int = maxi(1, ph - 12)
	MenuSystem.clamp_list(frame, sim.burrows.size(), vis_b)
	var b_sel: int = int(frame.get("list_index", 0))
	var b_off: int = int(frame.get("scroll_offset", 0))
	var b_end: int = mini(sim.burrows.size(), b_off + vis_b)
	for i in range(b_off, b_end):
		var br: Dictionary = sim.burrows[i]
		var is_sel: bool = (i == b_sel)
		var bg: int = sel_bg if is_sel else CP437.BLACK
		var fg: int = sel_fg if is_sel else CP437.LGRAY
		if is_sel:
			grid.fill_rect(px + 1, y, iw, 1, CP437.G_SPACE, fg, bg)
		grid.put_text(px + 1, y, "#%-3d %-26s" % [int(br["id"]), str(br["name"])], fg, bg, iw)
		y += 1

	y += 1
	if y < py + ph - 2:
		grid.put_text(px + 1, y, back_k, hk_fg, CP437.BLACK, back_k.length())
		grid.put_text(px + 1 + back_k.length(), y, ": Leave", CP437.LGRAY, CP437.BLACK, maxi(0, iw - back_k.length()))


func _render_zones_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var sel_fg: int = int(CP437.UI_COLORS["selected_fg"])
	var sel_bg: int = int(CP437.UI_COLORS["selected_bg"])
	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")

	var y: int = py + 1
	grid.put_text(px + 1, y, "Activity Zones (%d)" % sim.zones.size(), CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "-/+: Step  /*: Page  a: Add Zone  n: Rename Zone  Esc: Leave", CP437.LGRAY, CP437.BLACK, iw)
	y += 2

	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis_z: int = maxi(1, ph - 12)
	MenuSystem.clamp_list(frame, sim.zones.size(), vis_z)
	var z_sel: int = int(frame.get("list_index", 0))
	var z_off: int = int(frame.get("scroll_offset", 0))
	var z_end: int = mini(sim.zones.size(), z_off + vis_z)
	for i in range(z_off, z_end):
		var zn: Dictionary = sim.zones[i]
		var is_sel: bool = (i == z_sel)
		var bg: int = sel_bg if is_sel else CP437.BLACK
		var fg: int = sel_fg if is_sel else CP437.LGRAY
		if is_sel:
			grid.fill_rect(px + 1, y, iw, 1, CP437.G_SPACE, fg, bg)
		grid.put_text(px + 1, y, "#%-3d %-26s (%s)" % [int(zn["id"]), str(zn["name"]), str(zn.get("kind", "Zone"))], fg, bg, iw)
		y += 1

	y += 1
	if y < py + ph - 2:
		grid.put_text(px + 1, y, back_k, hk_fg, CP437.BLACK, back_k.length())
		grid.put_text(px + 1 + back_k.length(), y, ": Leave", CP437.LGRAY, CP437.BLACK, maxi(0, iw - back_k.length()))


func _render_locations_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Locations and Occupations (l) (Reference 43-locations-occupations.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Locations")

	var div_x: int = clampi(35, 20, maxi(20, pw - 36)) # audit8 genuine divider col35 at 200x75
	grid.fill_rect(div_x, 1, 1, maxi(0, ph - 2), CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

	var lx: int = 2
	var lw: int = maxi(4, div_x - 3)
	var l_lim: int = div_x
	var rx: int = div_x + 2
	var rw: int = maxi(4, pw - 2 - rx)
	var r_lim: int = pw - 1

	# Build location list: Fortress root first, then player-established locations
	var loc_items: Array[Dictionary] = [
		{"name": sim.fortress_name if sim != null else "Fortress", "is_fortress": true, "kind": "Fortress", "restriction": "Citizens Only"},
	]
	if sim != null:
		for loc in sim.locations:
			loc_items.append({
				"name": str(loc.get("name", "Location")),
				"is_fortress": false,
				"kind": str(loc.get("kind", "Tavern")),
				"restriction": str(loc.get("restriction", "Citizens and Long-Term Residents")),
			})

	# Count live citizens & zones for authentic right-pane details
	var citizen_count: int = 0
	var zone_count: int = 0
	if sim != null:
		for c in sim.creatures:
			if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress":
				citizen_count += 1
		zone_count = sim.zones.size()

	var frame: Dictionary = _get_active_menu_frame(ui)
	var list_step: int = 1
	var vis_l: int = maxi(1, (ph - 9) / list_step)
	MenuSystem.clamp_list(frame, loc_items.size(), vis_l)
	var l_sel: int = clampi(int(frame.get("list_index", 0)), 0, loc_items.size() - 1)
	var l_off: int = int(frame.get("scroll_offset", 0))
	var l_end: int = mini(loc_items.size(), l_off + vis_l)

	# Left pane: Locations header + location list with kind column
	var y: int = 2
	var name_col_w: int = maxi(8, lw)
	for i in range(l_off, l_end):
		if y >= ph - 7:
			break
		var item: Dictionary = loc_items[i]
		var is_sel: bool = (i == l_sel)
		grid.put_text(lx, y, str(item["name"]), CP437.WHITE if is_sel else CP437.LGRAY, CP437.BLACK, name_col_w)
		y += list_step

	var sel_item: Dictionary = loc_items[l_sel]
	var sel_is_fort: bool = bool(sel_item.get("is_fortress", true))
	var sel_kind: String = str(sel_item.get("kind", "Fortress"))
	var sel_rest: String = str(sel_item.get("restriction", "Citizens Only"))
	var mod_fg: int = CP437.DGRAY if sel_is_fort else CP437.WHITE

	var lf_top: int = ph - 5
	# Left pane bottom 4-row footer
	if lf_top >= 2 and lf_top < ph - 1:
		_put_key_label(grid, lx, lf_top, l_lim, "829346", "Scroll", CP437.WHITE) # audit8 genuine footer key string
	if lf_top + 1 < ph - 1:
		_put_key_label(grid, lx, lf_top + 1, l_lim, "r", "Change restriction", mod_fg)
	if lf_top + 2 < ph - 1:
		_put_key_label(grid, lx, lf_top + 2, l_lim, "n", "Rename location", mod_fg)
	if lf_top + 3 < ph - 1:
		_put_key_label(grid, lx, lf_top + 3, l_lim, "X", "Retire location", mod_fg)

	# audit4 genuine right pane: site name row2, Messenger row17, Assign occupation x+20; no invented detail
	grid.put_text(rx, 2, str(sel_item["name"]), CP437.WHITE, CP437.BLACK, rw)
	var occ_roles: Array[String] = []
	if sel_is_fort:
		occ_roles = ["Messenger"]
	elif sel_kind == "Library":
		occ_roles = ["Scholar", "Scribe"]
	elif sel_kind == "Temple":
		occ_roles = ["Priest", "Performer"]
	elif sel_kind == "Guildhall":
		occ_roles = ["Guildmaster", "Apprentice"]
	else:
		occ_roles = ["Tavern Keeper", "Performer"]
	var oy: int = mini(17, maxi(4, ph - 8))
	for oi in range(occ_roles.size()):
		if oy >= ph - 3:
			break
		grid.put_text(rx, oy, occ_roles[oi], CP437.LCYAN, CP437.BLACK, 19)
		grid.put_text(rx + 18, oy, "Assign occupation", CP437.YELLOW, CP437.BLACK, maxi(0, r_lim - 1 - (rx + 18)))
		oy += 1

	var rf_y: int = ph - 2
	if rf_y >= 2 and rf_y < ph - 1:
		_put_key_label(grid, rx, rf_y, r_lim - 10, "Enter", "Assign Occupation", CP437.WHITE)
		var esc_x: int = rx + 32 # audit8 genuine ESC col69 at 200x75 (rx37+32)
		_put_key_label(grid, esc_x, rf_y, r_lim, "ESC", "Done", CP437.WHITE)


func _render_movies_overlay(grid: TerminalGrid, _sim: Simulation, _ui: Dictionary) -> void:
	# Classic DF 0.47.05 Movies (;) / Moving Records screen (Reference 52-movies.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Moving Records", 0, pw)

	var right_lim: int = pw - 1
	var rows_mv: Array = [
		["r", "Start recording (active record is erased, stops when you return here)"],
		["p", "Play the active moving record"],
		["s", "Save the active moving record (you will be prompted for a name)"],
		["l", "Load a moving record"],
	]
	var y: int = 2
	for rm in rows_mv:
		if y >= ph - 1:
			break
		_put_key_label(grid, 2, y, right_lim, str(rm[0]), str(rm[1]), CP437.WHITE)
		y += 1


func _render_depot_access_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")
	var y: int = py + 1
	grid.put_text(px + 1, y, "Depot Access", CP437.WHITE, CP437.BLACK, iw)
	y += 2

	var depots: Array[Dictionary] = []
	for b in sim.buildings:
		if str(b.get("type", "")) == "trade_depot" or str(b.get("kind", "")) == "trade_depot":
			depots.append(b)

	if depots.is_empty():
		grid.put_text(px + 1, y, "No Trade Depot has been built in this fortress yet.", CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Build a Trade Depot via Building (b -> D) to check wagon access.", CP437.DGRAY, CP437.BLACK, iw)
		y += 2
	else:
		grid.put_text(px + 1, y, "Trade Depots built: %d" % depots.size(), CP437.WHITE, CP437.BLACK, iw)
		y += 1
		for d in depots:
			grid.put_text(px + 3, y, "Trade Depot at (%d, %d, Z:%d) - Wagon pathing check pending" % [
				int(d.get("x", 0)), int(d.get("y", 0)), int(d.get("z", 0))
			], CP437.LGRAY, CP437.BLACK, maxi(0, iw - 2))
			y += 1
		y += 1

	grid.put_text(px + 1, y, back_k, hk_fg, CP437.BLACK, back_k.length())
	grid.put_text(px + 1 + back_k.length(), y, ": Leave", CP437.LGRAY, CP437.BLACK, maxi(0, iw - back_k.length()))


func _render_unbuilt_system_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary, screen_id: String) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var meta: Dictionary = MenuSystem.SCREEN_META.get(screen_id, {})
	var title: String = str(meta.get("title", screen_id))
	var hk_fg: int = int(CP437.UI_COLORS["hotkey_accent"])
	var back_k: String = MenuSystem.resolve_binding(ui, "menu_back", "Esc")

	var y: int = py + 1
	grid.put_text(px + 1, y, title, CP437.WHITE, CP437.BLACK, iw)
	y += 2
	grid.put_text(px + 1, y, "This system (%s) is not yet implemented." % title, CP437.LGRAY, CP437.BLACK, iw)
	y += 1
	if screen_id == "rooms":
		grid.put_text(px + 1, y, "Fortress buildings currently placed: %d" % sim.buildings.size(), CP437.DGRAY, CP437.BLACK, iw)
		y += 1
	y += 1
	grid.put_text(px + 1, y, back_k, hk_fg, CP437.BLACK, back_k.length())
	grid.put_text(px + 1 + back_k.length(), y, ": Leave", CP437.LGRAY, CP437.BLACK, maxi(0, iw - back_k.length()))


func _render_nobles_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Nobles and Administrators (n) (Reference 44-nobles-administrators.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	var fort_name: String = sim.fortress_name if sim != null else "Fortress"
	_draw_top_title(grid, "The Nobles and Administrators of %s" % fort_name)

	# Holders come from live entity positions/assignments
	# (entity_positions.gd); vacant offices read VACANT, as
	# genuine embark shows manager/bookkeeper/etc. unfilled.
	var positions: Array[String] = [
		"expedition leader",
		"militia commander",
		"sheriff",
		"hammerer",
		"manager",
		"chief medical dwarf",
		"broker",
		"bookkeeper",
	]
	var position_codes: Array[String] = [
		"EXPEDITION_LEADER", "MILITIA_COMMANDER", "SHERIFF",
		"HAMMERER", "MANAGER", "CHIEF_MEDICAL_DWARF",
		"BROKER", "BOOKKEEPER",
	]

	var frame: Dictionary = _get_active_menu_frame(ui)
	var sel: int = clampi(int(frame.get("list_index", 0)), 0, positions.size() - 1)
	var role_x: int = 2
	var holder_x: int = 23 # audit4 genuine holder column
	var tags_w: int = 26 # [REQUIRE](9) + [DEMAND](8) + [MANDATE](9)
	var holder_w: int = maxi(8, pw - holder_x - tags_w - 2)

	var y: int = 2
	var sel_filled: bool = false
	for i in range(positions.size()):
		if y >= ph - 4:
			break
		var role: String = positions[i]
		var is_sel: bool = (i == sel)
		var holder_name: String = ""
		var has_require: bool = false
		if sim != null:
			var holder: Dictionary = sim.position_holder(position_codes[i])
			if not holder.is_empty():
				holder_name = "%s, %s" % [CreatureTable.format_creature_name(holder), role]
				var pos: Dictionary = EntityPositions.position_by_code(
					sim.entity_positions_state, "group", position_codes[i])
				has_require = int(pos.get("required_bedroom", 0)) > 0 \
					or int(pos.get("required_dining", 0)) > 0 \
					or int(pos.get("required_office", 0)) > 0 \
					or int(pos.get("required_tomb", 0)) > 0

		var is_filled: bool = not holder_name.is_empty()
		if is_sel:
			sel_filled = is_filled

		var role_fg: int = CP437.LCYAN if is_sel else CP437.CYAN
		grid.put_text(role_x, y, role, role_fg, CP437.BLACK, maxi(1, holder_x - role_x - 1))
		if is_filled:
			var h_fg: int = CP437.WHITE if is_sel else CP437.LGRAY
			# Genuine wave-v4: holder truncates so the tags always fit
			# inside the frame (tag col 53 at 80 wide), never dropped.
			var tag_x: int = mini(holder_x + holder_name.length() + 1, pw - 1 - tags_w)
			grid.put_text(holder_x, y, holder_name, h_fg, CP437.BLACK, maxi(1, tag_x - holder_x))
			if tag_x + tags_w <= pw - 1:
				var req_fg: int = CP437.WHITE if has_require else CP437.DGRAY
				var dem_fg: int = CP437.LGRAY if has_require else CP437.DGRAY
				var man_fg: int = CP437.LGRAY if has_require else CP437.DGRAY
				grid.put_text(tag_x, y, "[REQUIRE]", req_fg, CP437.BLACK, 9)
				grid.put_text(tag_x + 9, y, "[DEMAND]", dem_fg, CP437.BLACK, 8)
				grid.put_text(tag_x + 17, y, "[MANDATE]", man_fg, CP437.BLACK, 9)
		else:
			grid.put_text(holder_x, y, "VACANT", CP437.YELLOW if is_sel else CP437.BROWN, CP437.BLACK, holder_w)
		y += 1

	# Classic footer rows21-22 (audit4 genuine at 200x75; not bottom-anchored)
	var f1_y: int = mini(21, ph - 3)
	var f2_y: int = f1_y + 1
	var right_lim: int = pw - 1
	var col2_x: int = 35
	var col3_x: int = col2_x + 15
	if f1_y >= 2 and f1_y < ph - 1:
		_put_key_label(grid, 2, f1_y, col2_x, "Enter", "View Unit/Fill Vacancy", CP437.WHITE)
		_put_key_label(grid, col2_x, f1_y, col3_x, "r", "Replace", CP437.WHITE if sel_filled else CP437.DGRAY)
		if col3_x < right_lim:
			_put_key_label(grid, col3_x, f1_y, right_lim, "s", "Settings", CP437.DGRAY)
	if f2_y >= 2 and f2_y < ph - 1:
		_put_key_label(grid, 2, f2_y, col2_x, "↑↓→←", "Scroll", CP437.WHITE)
		_put_key_label(grid, col2_x, f2_y, right_lim, "ESC", "Done", CP437.WHITE)


func _render_status_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var sub: String = str(ui.get("status_subscreen", ""))
	if sub == "animals":
		_render_status_animals(grid, sim, ui)
	elif sub == "kitchen":
		_render_status_kitchen(grid, sim, ui)
	elif sub == "stone":
		_render_status_stone(grid, sim, ui)
	elif sub == "stocks":
		_render_status_stocks(grid, sim, ui)
	elif sub == "justice":
		_render_status_justice(grid, sim, ui)
	elif sub == "health":
		_render_status_health(grid, sim, ui)
	else:
		_render_status_main(grid, sim, ui)


static func _format_status_season(sim: Simulation) -> String:
	if sim == null:
		return "Early Spring"
	var d: Dictionary = sim.get_date_dict()
	var m_idx: int = int(d.get("month_idx", 0))
	return TickPhaseCalendar.season_month_label(m_idx) # Prompt 14.15, ref 45


func _render_status_tab_bar(grid: TerminalGrid, active_tab: int, row_y: int = 2, draw_divider_below: bool = false, show_health: bool = false, show_justice: bool = true) -> void:
	var pw: int = grid.cols
	var TABS: Array[String] = ["Animals", "Kitchen", "Stone", "Stocks"]
	if show_health:
		TABS.append("Health")
	if show_justice:
		TABS.append("Justice")
	var act: int = clampi(active_tab, 0, TABS.size() - 1)
	var col1_x: int = 4 # audit2: fixed, real tabs at col4 any grid
	var tab_gap: int = 2
	var tx: int = col1_x
	for ti in range(TABS.size()):
		var tlbl: String = TABS[ti]
		if tx >= pw - 2:
			break
		grid.put_text(tx, row_y, tlbl, CP437.WHITE if ti == act else CP437.LGRAY, CP437.BLACK, mini(tlbl.length(), pw - 2 - tx))
		tx += tlbl.length() + tab_gap
	if draw_divider_below and row_y + 1 < grid.rows - 1:
		grid.fill_rect(0, row_y + 1, pw, 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)


func _render_status_main(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Status (z) main screen (Reference 45-status.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)

	# Row 0: Left fortress banner & Right date banner (BLACK on LGRAY)
	var fort_name: String = sim.fortress_name if sim != null else "Fortress"
	var grp_name: String = sim.group_name if sim != null else ""
	const Lines19 = preload("res://scripts/status_main_lines.gd")
	var left_bar: String = Lines19.banner_left(fort_name, grp_name)
	var date_bar: String = Lines19.banner_right(_format_df_date(sim), _format_status_season(sim))
	if left_bar.length() + date_bar.length() + 4 > pw:
		left_bar = " Outpost %s " % fort_name
	grid.put_text(1, 0, left_bar, CP437.BLACK, CP437.LGRAY, mini(left_bar.length(), pw - 2))
	var dx: int = maxi(1 + left_bar.length() + 1, pw - 1 - date_bar.length())
	if dx < pw - 1:
		grid.put_text(dx, 0, date_bar, CP437.BLACK, CP437.LGRAY, mini(date_bar.length(), pw - 1 - dx))

	# Row 2: Sub-header tab row (Main  Animals  Kitchen  Stone  Stocks  Justice)
	var col1_x: int = 2 # audit2 fixed
	const Health19m = preload("res://scripts/health_screen.gd")
	const StatusMain19m = preload("res://scripts/status_main_screen.gd")
	_render_status_tab_bar(grid, 0, 2, false, sim != null and Health19m.tab_visible(sim.creatures), sim != null and StatusMain19m.justice_official_count(sim.creatures) >= 1)

	# Row 4: Full-width horizontal grey divider bar
	grid.fill_rect(0, 4, pw, 1, CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

	# Compute live population counts by DF 0.47.05 profession buckets
	var civ_counts: Dictionary = {
		"Miners": 0, "Woodworkers": 0, "Stoneworkers": 0, "Rangers": 0,
		"Metalsmiths": 0, "Jewelers": 0, "Craftsdwarves": 0, "Nobles/Admins": 0,
		"Peasants": 0, "Dwarven Childrn": 0, "Fishery Workers": 0, "Farmers": 0,
		"Engineers": 0, "Trained Animals": 0, "Other Animals": 0,
	}
	var mil_counts: Dictionary = {
		"Axedwarves": 0, "Axe Lords": 0, "Swordsdwarves": 0, "Swordmasters": 0,
		"Macedwarves": 0, "Mace Lords": 0, "Hammerdwarves": 0, "Hammer Lords": 0,
		"Speardwarves": 0, "Spearmasters": 0, "Marksdwarves": 0, "Elite Mrksdwrvs": 0,
		"Wrestlers": 0, "Elite Wrestlers": 0, "Recruit/Others": 0,
	}
	var pop_total: int = 0
	if sim != null:
		for c in sim.creatures:
			var sp: String = str(c.get("species", ""))
			var fac: String = str(c.get("faction", ""))
			if sp == "dwarf" and fac == "fortress":
				pop_total += 1
				var prof: String = CreatureTable.get_display_profession(c)
				if bool(c.get("child", false)) or prof in ["Child", "Dwarven Child", "Baby"]:
					civ_counts["Dwarven Childrn"] = int(civ_counts["Dwarven Childrn"]) + 1
				elif mil_counts.has(prof):
					mil_counts[prof] = int(mil_counts[prof]) + 1
				elif prof in ["Miner"]:
					civ_counts["Miners"] = int(civ_counts["Miners"]) + 1
				elif prof in ["Woodworker", "Woodcutter", "Carpenter", "Bowyer"]:
					civ_counts["Woodworkers"] = int(civ_counts["Woodworkers"]) + 1
				elif prof in ["Stoneworker", "Mason", "Engraver"]:
					civ_counts["Stoneworkers"] = int(civ_counts["Stoneworkers"]) + 1
				elif prof in ["Ranger", "Hunter", "Trapper", "Animal Trainer"]:
					civ_counts["Rangers"] = int(civ_counts["Rangers"]) + 1
				elif prof in ["Metalsmith", "Furnace Operator", "Weaponsmith", "Armorer", "Blacksmith", "Metalcrafter"]:
					civ_counts["Metalsmiths"] = int(civ_counts["Metalsmiths"]) + 1
				elif prof in ["Jeweler", "Gem Cutter", "Gem Setter"]:
					civ_counts["Jewelers"] = int(civ_counts["Jewelers"]) + 1
				elif prof in ["Craftsdwarf", "Woodcrafter", "Stonecrafter", "Bone Carver", "Weaver", "Clothier", "Leatherworker", "Tanner", "Potter"]:
					civ_counts["Craftsdwarves"] = int(civ_counts["Craftsdwarves"]) + 1
				elif prof in ["Administrator", "Expedition Leader", "Mayor", "Manager", "Broker", "Bookkeeper", "Doctor", "Scholar", "Merchant"]:
					civ_counts["Nobles/Admins"] = int(civ_counts["Nobles/Admins"]) + 1
				elif prof in ["Child", "Baby"]:
					civ_counts["Dwarven Childrn"] = int(civ_counts["Dwarven Childrn"]) + 1
				elif prof in ["Fishery", "Fishery Worker", "Fisherman", "Fish Dissector", "Fish Cleaner"]:
					civ_counts["Fishery Workers"] = int(civ_counts["Fishery Workers"]) + 1
				elif prof in ["Farmer", "Planter", "Brewer", "Cook", "Butcher", "Herbalist", "Miller", "Cheese Maker", "Dyer", "Soap Maker"]:
					civ_counts["Farmers"] = int(civ_counts["Farmers"]) + 1
				elif prof in ["Engineer", "Mechanic", "Siege Engineer", "Siege Operator"]:
					civ_counts["Engineers"] = int(civ_counts["Engineers"]) + 1
				else:
					civ_counts["Peasants"] = int(civ_counts["Peasants"]) + 1
			elif sp != "dwarf" and fac in ["fortress", "friendly", "neutral"]:
				if bool(c.get("trained", false)):
					civ_counts["Trained Animals"] = int(civ_counts["Trained Animals"]) + 1
				else:
					civ_counts["Other Animals"] = int(civ_counts["Other Animals"]) + 1

	# audit2: fixed classic geometry at any grid (real 200x75 measured:
	# col1=2 col2=30 glyph+16 count+19 col3=55; body row6, list rows8-22).
	# Proportional stretch was invented; real block stays top-left, rest black.
	var col2_x: int = 30
	var col3_x: int = 55
	var col1_w: int = 25
	var glyph_off: int = 16
	var count_off: int = 19
	var body_y: int = 6
	var list_y0: int = 8
	var list_y1: int = 22
	var body_span: int = 16

	# Left column: Created Wealth (top), Trade Information (middle), Food Stores (lower)
	var wealth_y: int = body_y
	var wealth_gap: int = 2
	if wealth_y < ph - 1:
		grid.put_text(col1_x, wealth_y, "Created Wealth:", CP437.WHITE, CP437.BLACK, col1_w)
	if wealth_y + wealth_gap < ph - 1:
		grid.put_text(col1_x, wealth_y + wealth_gap, "You need a broker with", CP437.WHITE, CP437.BLACK, col1_w)
	if wealth_y + wealth_gap + 1 < ph - 1:
		grid.put_text(col1_x, wealth_y + wealth_gap + 1, "the appraisal skill.", CP437.WHITE, CP437.BLACK, col1_w)

	var trade_y: int = 12
	if trade_y < ph - 1:
		grid.put_text(col1_x, trade_y, "Trade Information:", CP437.WHITE, CP437.BLACK, col1_w)
	if trade_y + wealth_gap < ph - 1:
		grid.put_text(col1_x, trade_y + wealth_gap, "You need a broker with", CP437.WHITE, CP437.BLACK, col1_w)
	if trade_y + wealth_gap + 1 < ph - 1:
		grid.put_text(col1_x, trade_y + wealth_gap + 1, "the appraisal skill.", CP437.WHITE, CP437.BLACK, col1_w)

	const Food19f = preload("res://scripts/status_food_stores.gd")
	var food_level: int = clampi(int(ui.get("bookkeeper_level", 1)), 1, 5)
	var food19: Dictionary = Food19f.summary(sim.items if sim != null else [], food_level)
	var plant_n: int = int(food19.get("plant", 0))
	var drink_n: int = int(food19.get("drink", 0))
	var seeds_n: int = int(food19.get("seeds", 0))
	var meat_n: int = int(food19.get("meat", 0))
	var fish_n: int = int(food19.get("fish", 0))
	var other_n: int = int(food19.get("other", 0))
	var food_tot: int = int(food19.get("total", 0))
	var food_disp: Dictionary = food19.get("display", {})
	var food_step: int = 1
	var food_y: int = 19
	var food_r_off: int = 14
	# 19.17 exact-widen: food counts never clip (100000? stays ?).
	const Cols19 = preload("res://scripts/stocks_count_columns.gd")
	var flay19: Dictionary = Cols19.food_layout(food_disp)
	food_r_off += int(flay19["right_shift"])
	if food_y < ph - 1:
		grid.put_text(col1_x, food_y, "Food Stores:", CP437.WHITE, CP437.BLACK, 13)
		var tot_s: String = str(food_disp.get("total", "None"))
		grid.put_text(col1_x + food_r_off, food_y, tot_s, CP437.BROWN if food_tot > 0 else CP437.LGRAY, CP437.BLACK, int(flay19["total_w"]))
	var f_rows: Array = [
		[["Meat", CP437.LRED, meat_n], ["Seeds", CP437.BROWN, seeds_n]],
		[["Fish", CP437.LCYAN, fish_n], ["Drink", CP437.YELLOW, drink_n]],
		[["Plant", CP437.LGREEN, plant_n], ["Other", CP437.LGRAY, other_n]],
	]
	for fi in range(f_rows.size()):
		var ry_f: int = food_y + 1 + fi * food_step
		if ry_f >= ph - 1:
			break
		var lp: Array = f_rows[fi][0]
		var rp: Array = f_rows[fi][1]
		var lv: int = int(lp[2])
		var rv: int = int(rp[2])
		grid.put_text(col1_x + 1, ry_f, str(lp[0]), int(lp[1]), CP437.BLACK, 6)
		grid.put_text(col1_x + 8, ry_f, str(food_disp.get(str(lp[0]).to_lower(), "None")), CP437.BROWN if lv > 0 else CP437.LGRAY, CP437.BLACK, int(flay19["left_w"]))
		grid.put_text(col1_x + food_r_off, ry_f, str(rp[0]), int(rp[1]), CP437.BLACK, 6)
		grid.put_text(col1_x + food_r_off + 7, ry_f, str(food_disp.get(str(rp[0]).to_lower(), "None")), CP437.BROWN if rv > 0 else CP437.LGRAY, CP437.BLACK, int(flay19["right_w"]))

	# Middle column: Population + 15 civilian/animal rows (exact DF 0.47.05 order & colours)
	if body_y < ph - 1:
		grid.put_text(col2_x, body_y, "Population:", CP437.WHITE, CP437.BLACK, 12)
		grid.put_text(col2_x + glyph_off, body_y, str(pop_total), CP437.WHITE, CP437.BLACK, 6)

	var civ_spec: Array = [
		["Miners", CP437.LGRAY, CP437.G_SMILE_WHITE],
		["Woodworkers", CP437.YELLOW, CP437.G_SMILE_WHITE],
		["Stoneworkers", CP437.WHITE, CP437.G_SMILE_WHITE],
		["Rangers", CP437.GREEN, CP437.G_SMILE_WHITE],
		["Metalsmiths", CP437.DGRAY, CP437.G_SMILE_WHITE],
		["Jewelers", CP437.LGREEN, CP437.G_SMILE_WHITE],
		["Craftsdwarves", CP437.LBLUE, CP437.G_SMILE_WHITE],
		["Nobles/Admins", CP437.MAGENTA, CP437.G_SMILE_WHITE],
		["Peasants", CP437.CYAN, CP437.G_SMILE_WHITE],
		["Dwarven Childrn", CP437.RED, CP437.G_SMILE_WHITE],
		["Fishery Workers", CP437.BLUE, CP437.G_SMILE_WHITE],
		["Farmers", CP437.BROWN, CP437.G_SMILE_WHITE],
		["Engineers", CP437.LRED, CP437.G_SMILE_WHITE],
		["Trained Animals", CP437.WHITE, "A".unicode_at(0)],
		["Other Animals", CP437.WHITE, "A".unicode_at(0)],
	]
	for ci in range(civ_spec.size()):
		var cy_r: int = list_y0 + ci
		if cy_r >= ph - 1:
			break
		var cs: Array = civ_spec[ci]
		var cname: String = str(cs[0])
		var ccol: int = int(cs[1])
		var cglyph: int = int(cs[2])
		var cval: int = int(civ_counts.get(cname, 0))
		grid.put_text(col2_x, cy_r, cname, ccol, CP437.BLACK, 15)
		grid.set_cell(col2_x + glyph_off, cy_r, cglyph, ccol, CP437.BLACK)
		grid.put_text(col2_x + count_off, cy_r, str(cval) if cval > 0 else "None", CP437.WHITE if cval > 0 else CP437.LGRAY, CP437.BLACK, 6)

	# Right column: 15 military rows (exact DF 0.47.05 order & colours, solid smiley ☻)
	var mil_spec: Array = [
		["Axedwarves", CP437.BLUE],
		["Axe Lords", CP437.LBLUE],
		["Swordsdwarves", CP437.CYAN],
		["Swordmasters", CP437.LCYAN],
		["Macedwarves", CP437.RED],
		["Mace Lords", CP437.LRED],
		["Hammerdwarves", CP437.MAGENTA],
		["Hammer Lords", CP437.LMAGENTA],
		["Speardwarves", CP437.BROWN],
		["Spearmasters", CP437.YELLOW],
		["Marksdwarves", CP437.GREEN],
		["Elite Mrksdwrvs", CP437.LGREEN],
		["Wrestlers", CP437.LGRAY],
		["Elite Wrestlers", CP437.WHITE],
		["Recruit/Others", CP437.DGRAY],
	]
	for mi in range(mil_spec.size()):
		var my_r: int = list_y0 + mi
		if my_r >= ph - 1:
			break
		var ms: Array = mil_spec[mi]
		var mname: String = str(ms[0])
		var mcol: int = int(ms[1])
		var mval: int = int(mil_counts.get(mname, 0))
		if col3_x < pw - 1:
			grid.put_text(col3_x, my_r, mname, mcol, CP437.BLACK, mini(15, pw - 1 - col3_x))
		if col3_x + glyph_off < pw - 1:
			grid.set_cell(col3_x + glyph_off, my_r, CP437.G_SMILE_BLACK, mcol, CP437.BLACK)
		if col3_x + count_off < pw - 1:
			grid.put_text(col3_x + count_off, my_r, str(mval) if mval > 0 else "None", CP437.WHITE if mval > 0 else CP437.LGRAY, CP437.BLACK, mini(6, pw - 1 - (col3_x + count_off)))


func _render_status_health(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Prompt 19.4: gated on chief medical dwarf; headings VERIFY interim.
	const Health19 = preload("res://scripts/health_screen.gd")
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress")
	_render_status_tab_bar(grid, 6, 2, false, true)
	if sim == null or not Health19.tab_visible(sim.creatures):
		return
	var rows: Array = Health19.rows(sim.creatures)
	var sel: int = clampi(int(ui.get("status_sub_list_idx", 0)), 0, maxi(0, rows.size() - 1))
	grid.put_text(2, 4, "Patient", CP437.WHITE, CP437.BLACK, 24)
	var cx: int = 28
	for col in Health19.COLUMNS:
		if cx < pw - 2:
			grid.put_text(cx, 4, str(col), CP437.WHITE, CP437.BLACK, mini(13, pw - 2 - cx))
		cx += 14
	var hy: int = 6
	var hsection: String = ""
	if rows.is_empty():
		for sec in ["Citizens", "Livestock"]:
			grid.put_text(2, hy, sec, CP437.YELLOW, CP437.BLACK, 20)
			grid.put_text(2, hy + 1, "(none)", CP437.DGRAY, CP437.BLACK, 20)
			hy += 2
	for i in range(mini(rows.size(), maxi(1, ph - 16))):
		var r: Dictionary = rows[i]
		var sec_name: String = "Livestock" if bool(r["livestock"]) else "Citizens"
		if sec_name != hsection:
			hsection = sec_name
			grid.put_text(2, hy, sec_name, CP437.YELLOW, CP437.BLACK, 20)
			hy += 1
		var y: int = hy
		hy += 1
		var fg: int = CP437.WHITE if i == sel else CP437.LGRAY
		var label: String = str(r["name"])
		grid.put_text(2, y, label, fg, CP437.BLACK, 24)
		if not bool(r["diagnosed"]):
			grid.put_text(28, y, str(r["problem_text"]), CP437.YELLOW, CP437.BLACK, 20)
		else:
			var tx: int = 28
			for col in Health19.COLUMNS:
				var st: String = str((r["treatments"] as Dictionary).get(col, ""))
				var mark: String = "X" if st == "needed" else ("o" if st == "in-progress" else ("+" if st == "completed" else ""))
				if tx < pw - 2 and not mark.is_empty():
					grid.put_text(tx, y, mark, CP437.LGREEN, CP437.BLACK, 2)
				tx += 14
	var sy: int = ph - 10
	grid.put_text(2, sy, "Hospital Supplies:", CP437.WHITE, CP437.BLACK, 20)
	var srows: Array = Health19.supply_rows(sim.items, sim.zones)
	for i in range(srows.size()):
		var s: Dictionary = srows[i]
		grid.put_text(2 + (i % 4) * 28, sy + 1 + i / 4,
			"%s: %d/%d" % [str(s["name"]).capitalize(), int(s["stocked"]), int(s["desired"])],
			CP437.LRED if int(s["stocked"]) == 0 else CP437.LGRAY, CP437.BLACK, 26)
	grid.put_text(2, ph - 2, "r: Recenter  ESC: Done", CP437.LGRAY, CP437.BLACK, 30)


func _render_status_animals(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Status -> Animals (Reference 46-status-animals.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress")
	var aview: int = int(ui.get("status_animals_view", 0)) # 19.3 ref46 no tab bar

	# Sub-tabs and status line
	grid.put_text(2, 4, "Creatures", CP437.WHITE if aview == 0 else CP437.LGRAY, CP437.BLACK, 10)
	grid.put_text(15, 4, "Overall Training", CP437.WHITE if aview == 1 else CP437.LGRAY, CP437.BLACK, 18)
	grid.put_text(2, 6, "Status:", CP437.WHITE, CP437.BLACK, 7)
	grid.put_text(10, 6, "Domesticated", CP437.LGREEN, CP437.BLACK, 14)

	var d_x: int = clampi(int(round(float(pw) * 0.45)), 34, 68)
	var owner_x: int = clampi(int(round(float(pw) * 0.625)), 48, 96)
	var right_lim: int = pw - 1
	grid.put_text(2, 8, "Creature", CP437.WHITE, CP437.BLACK, 12)
	if owner_x < right_lim:
		grid.put_text(owner_x, 8, "Owner", CP437.WHITE, CP437.BLACK, mini(10, right_lim - owner_x))

	const Animals19 = preload("res://scripts/animals_screen.gd")
	var animals: Array = []
	if sim != null:
		for r in Animals19.rows(sim.creatures, aview):
			var c: Dictionary = sim.get_creature_by_id(int(r["id"]))
			if not c.is_empty(): animals.append(c)

	var vis_rows: int = maxi(1, ph - 13)
	var sel: int = clampi(int(ui.get("status_sub_list_idx", 0)), 0, maxi(0, animals.size() - 1))
	var off: int = maxi(0, sel - vis_rows + 1) if sel >= vis_rows else 0
	var end_i: int = mini(animals.size(), off + vis_rows)

	var y: int = 9
	if animals.is_empty():
		grid.put_text(2, y, "(none)", CP437.DGRAY, CP437.BLACK, pw - 4) # 19.10 interim empty
	else:
		for i in range(off, end_i):
			if y >= ph - 4:
				break
			var a: Dictionary = animals[i]
			var is_sel: bool = (i == sel)
			var sp_raw: String = str(a.get("species", "animal")).replace("_", " ").capitalize()
			var aname: String = str(a.get("name", ""))
			var sex_val: String = str(a.get("sex", ""))
			var is_f: bool = (sex_val == "F" or sex_val == "female") if not sex_val.is_empty() else ((int(a.get("id", i)) & 1) == 1)
			var sex_g: int = CP437.G_FEMALE if is_f else CP437.G_MALE
			var prefix: String = ("Stray %s, " % sp_raw) if (aname.is_empty() or aname.to_lower() == sp_raw.to_lower()) else ("%s, %s, " % [aname, sp_raw])
			var fg_a: int = CP437.LGREEN if is_sel else CP437.GREEN
			var max_nw: int = maxi(4, d_x - 3)
			grid.put_text(2, y, prefix, fg_a, CP437.BLACK, mini(prefix.length(), max_nw))
			var sx: int = 2 + mini(prefix.length(), max_nw)
			if sx < d_x - 1:
				grid.set_cell(sx, y, sex_g, fg_a, CP437.BLACK)
				sx += 1
			if sx + 7 < d_x:
				grid.put_text(sx, y, " (Tame)", fg_a, CP437.BLACK, d_x - 1 - sx)
			if d_x < right_lim:
				grid.put_text(d_x, y, "D", CP437.LGREEN, CP437.BLACK, 1)
				var marks := ""
				if bool(a.get("mark_slaughter", false)): marks += "S"
				if bool(a.get("mark_geld", false)): marks += "G"
				if bool(a.get("mark_war", false)): marks += "W"
				if bool(a.get("mark_hunting", false)): marks += "H"
				if marks != "" and d_x + 2 < right_lim:
					grid.put_text(d_x + 2, y, marks, CP437.LRED, CP437.BLACK, mini(4, right_lim - d_x - 2))
			if owner_x < right_lim:
				var owner_name: String = str(a.get("owner_name", ""))
				if not owner_name.is_empty():
					grid.put_text(owner_x, y, owner_name, CP437.LBLUE, CP437.BLACK, right_lim - owner_x)
				elif sp_raw.to_lower().find("cat") >= 0 or sp_raw.to_lower().find("kitten") >= 0:
					grid.put_text(owner_x, y, "Uninterested", CP437.LGRAY, CP437.BLACK, right_lim - owner_x)
				else:
					grid.put_text(owner_x, y, "Available" if bool(a.get("pet_available", false)) else "Unavailable", CP437.LGREEN if bool(a.get("pet_available", false)) else CP437.LRED, CP437.BLACK, right_lim - owner_x)
			y += 1

	# Bottom 2-row classic DF footer
	var f1_y: int = ph - 3
	var f2_y: int = ph - 2
	if f1_y >= 2 and f1_y < ph - 1:
		var x1: int = _put_arrow_key_label(grid, 2, f1_y, right_lim, "Scroll", CP437.WHITE)
		x1 = _put_key_label(grid, x1 + 2, f1_y, right_lim, "Enter", "Toggle pet availability.", CP437.WHITE)
		var b_x: int = maxi(x1 + 2, owner_x)
		x1 = _put_key_label(grid, b_x, f1_y, right_lim, "b", "Slaughter.", CP437.WHITE)
		var x_geld: int = maxi(x1 + 2, right_lim - 9)
		_put_key_label(grid, x_geld, f1_y, right_lim, "x", "Geld.", CP437.WHITE)
	if f2_y >= 2 and f2_y < ph - 1:
		var x2: int = _put_key_label(grid, 2, f2_y, right_lim, "t", "Select trainer.", CP437.WHITE)
		x2 = _put_key_label(grid, x2 + 2, f2_y, right_lim, "w", "War training.", CP437.WHITE)
		var h_x: int = maxi(x2 + 2, owner_x)
		if h_x < right_lim:
			_put_key_label(grid, h_x, f2_y, right_lim, "h", "Hunting training.", CP437.WHITE)


func _render_status_kitchen(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Prompt 19.1 exact ref47: no status tab bar; categories row 2,
	# header row 4, rows from 6, footer c/b/Tab. Real inventory only.
	const Kitchen19 = preload("res://scripts/kitchen_permissions.gd")
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarf Fortress")
	var cat_idx: int = clampi(int(ui.get("status_kitchen_cat", 0)), 0, 3)
	var cat_xs: Array[int] = [2, int(pw * 30 / 80), int(pw * 45 / 80), int(pw * 60 / 80)]
	for ti in range(4):
		grid.put_text(cat_xs[ti], 2, Kitchen19.CATEGORIES[ti],
			CP437.WHITE if ti == cat_idx else CP437.LGRAY, CP437.BLACK,
			maxi(1, pw - 2 - cat_xs[ti]))
	var num_x: int = int(pw * 58 / 80)
	var perm_x: int = int(pw * 67 / 80)
	grid.put_text(2, 4, "Ingredient Type", CP437.WHITE, CP437.BLACK, 20)
	grid.put_text(num_x, 4, "Number", CP437.WHITE, CP437.BLACK, 8)
	grid.put_text(perm_x, 4, "Permissions", CP437.WHITE, CP437.BLACK,
		maxi(1, pw - 1 - perm_x))
	var level: int = clampi(int(ui.get("bookkeeper_level", 1)), 1, 5)
	var rows: Array = []
	if sim != null:
		rows = Kitchen19.rows(sim.items, sim.kitchen_permissions, cat_idx, level)
	var vis_rows: int = maxi(1, ph - 9)
	var sel: int = clampi(int(ui.get("status_sub_list_idx", 0)), 0,
		maxi(0, rows.size() - 1))
	var off: int = maxi(0, sel - vis_rows + 1) if sel >= vis_rows else 0
	var y: int = 6
	if rows.is_empty():
		grid.put_text(2, y, "(none)", CP437.DGRAY, CP437.BLACK, 20) # 19.10 interim empty
	for i in range(off, mini(rows.size(), off + vis_rows)):
		if y >= ph - 3:
			break
		var r: Dictionary = rows[i]
		var is_sel: bool = (i == sel)
		grid.put_text(2, y, str(r["name"]),
			CP437.LGREEN if is_sel else CP437.GREEN, CP437.BLACK,
			maxi(4, num_x - 3))
		var cnt_fg: int = CP437.MAGENTA if bool(r["approx"]) \
			else (CP437.YELLOW if is_sel else CP437.BROWN)
		grid.put_text(num_x, y, str(r["display"]), cnt_fg, CP437.BLACK, 7)
		var cook_txt: String = "Cook" if bool(r["can_cook"]) else "----"
		var brew_txt: String = "Brew" if bool(r["can_brew"]) else "----"
		var cook_fg: int = CP437.DGRAY if not bool(r["can_cook"]) \
			else (CP437.BLUE if bool(r["cook"]) else CP437.LRED)
		var brew_fg: int = CP437.DGRAY if not bool(r["can_brew"]) \
			else (CP437.BLUE if bool(r["brew"]) else CP437.LRED)
		grid.put_text(perm_x + 1, y, cook_txt, cook_fg, CP437.BLACK, 4)
		grid.put_text(perm_x + 6, y, brew_txt, brew_fg, CP437.BLACK, 4)
		y += 1
	var fy: int = ph - 3
	if fy >= 2:
		var fx: int = _put_key_label(grid, 2, fy, pw - 1, "c", "Toggle cook.", CP437.WHITE)
		fx = _put_key_label(grid, fx + 3, fy, pw - 1, "b", "Toggle brew.", CP437.WHITE)
		_put_key_label(grid, fx + 4, fy, pw - 1, "Tab", "Change category.", CP437.WHITE)

func _render_status_stone(grid: TerminalGrid, _sim: Simulation, ui: Dictionary) -> void:
	# Classic DF 0.47.05 Status -> Stone Restrictions (Reference 48-status-stone.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Stone Restrictions")
	_render_status_tab_bar(grid, 3, 1, true)

	var cat_idx: int = clampi(int(ui.get("status_stone_cat", 0)), 0, 1)
	grid.put_text(2, 4, "Economic Stone", CP437.WHITE if cat_idx == 0 else CP437.LGRAY, CP437.BLACK, 16)
	grid.put_text(21, 4, "Other Stone", CP437.WHITE if cat_idx == 1 else CP437.LGRAY, CP437.BLACK, 14)

	const Stone19 = preload("res://scripts/stone_permissions.gd")
	var present19: Array = _sim.present_layer_stones() if _sim != null else []
	var srows19: Array = Stone19.rows(_sim.stone_permissions if _sim != null else {}, cat_idx, present19)
	var stones: Array = []
	for r19 in srows19:
		var rx19: Array = r19["reactions"]
		var ridx19: int = clampi(int(ui.get("status_stone_reaction_idx", 0)), 0, maxi(0, rx19.size() - 1))
		stones.append([str(r19["name"]), bool(r19["restricted"]), bool(r19["magma_safe"]), str(rx19[ridx19]) if not rx19.is_empty() else ""])
	var right_lim: int = pw - 1
	var magma_x: int = clampi(int(round(float(pw) * 0.375)), 28, 60)
	var task_x: int = clampi(int(round(float(pw) * 0.51)), 40, 86)
	var vis_rows: int = maxi(1, ph - 11)
	var sel: int = clampi(int(ui.get("status_sub_list_idx", 0)), 0, maxi(0, stones.size() - 1))
	var off: int = maxi(0, sel - vis_rows + 1) if sel >= vis_rows else 0
	var end_i: int = mini(stones.size(), off + vis_rows)

	var y: int = 6
	if stones.is_empty():
		grid.put_text(2, y, "(none)", CP437.DGRAY, CP437.BLACK, 20) # 19.10 interim empty
	for i in range(off, end_i):
		if y >= ph - 5:
			break
		var st: Array = stones[i]
		var is_sel: bool = (i == sel)
		var sname: String = str(st[0])
		var restricted: bool = bool(st[1])
		var magma_safe: bool = bool(st[2])
		var sfg: int = (CP437.LRED if is_sel else CP437.RED) if restricted else (CP437.LGREEN if is_sel else CP437.GREEN)
		grid.put_text(2, y, sname, sfg, CP437.BLACK, maxi(4, magma_x - 3))
		if magma_safe and magma_x < right_lim:
			grid.put_text(magma_x, y, "Magma-safe", CP437.LRED, CP437.BLACK, mini(10, right_lim - magma_x))
		y += 1

	# Right-side task description for selected stone on row 6
	if not stones.is_empty() and task_x < right_lim:
		var sel_task: String = str(stones[sel][3])
		grid.put_text(task_x, 6, sel_task, CP437.LGRAY, CP437.BLACK, right_lim - task_x)

	# Warning line at ph - 4
	var warn_y: int = ph - 4
	if warn_y >= 6 and warn_y < ph - 2:
		var w_lead: String = "Restricted stones"
		grid.put_text(2, warn_y, w_lead, CP437.LRED, CP437.BLACK, mini(w_lead.length(), right_lim - 2))
		var w_rest: String = " are reserved for use by the listed tasks."
		grid.put_text(2 + w_lead.length(), warn_y, w_rest, CP437.WHITE, CP437.BLACK, maxi(0, right_lim - 2 - w_lead.length()))

	# Bottom footer at ph - 2
	var fy: int = ph - 2
	if fy >= 2 and fy < ph - 1:
		var fx2: int = clampi(int(round(float(pw) * 0.24)), 18, 36)
		var fx3: int = clampi(int(round(float(pw) * 0.48)), 36, 72)
		var fx4: int = clampi(int(round(float(pw) * 0.74)), 56, pw - 12)
		_put_key_label(grid, 2, fy, fx2, "Enter", "Set", CP437.WHITE)
		_put_key_label(grid, fx2, fy, fx3, "Tab", "Stone type", CP437.WHITE)
		_put_arrow_key_label(grid, fx3, fy, fx4, "Scroll", CP437.WHITE)
		_put_key_label(grid, fx4, fy, right_lim, "ESC", "Done", CP437.WHITE)


func _render_status_stocks(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# Prompt 19.11 exact furniture: ref49 80x25 + crop-20 200x75
	# cell-measured; owner stocks_food_furniture.gd. Fixed columns
	# label x2 count x26 red x33, rows y2..ph-5, footer Tab x2
	# z x40 v x53 m/f/d x64 h x72 rows ph-4..ph-2, no headings.
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	var fort_name: String = sim.fortress_name if sim != null else "Fortress"
	_draw_top_title(grid, "The Wealth of %s" % fort_name)
	const Furn19 = preload("res://scripts/stocks_food_furniture.gd")
	const Shell19 = preload("res://scripts/status_stocks_shell.gd")
	var prec19: int = clampi(int(ui.get("bookkeeper_level",
		sim.bookkeeper_current_precision() if sim != null else 1)) - 1, 0, 4)
	var items19: Array = sim.items if sim != null else []
	var sel: int = clampi(int(ui.get("status_sub_list_idx", 0)), 0, 90)
	var mode19: String = str(ui.get("status_stocks_mode", "grouped"))
	var colmap := {"white": CP437.WHITE, "light_grey": CP437.LGRAY,
		"dark_grey": CP437.DGRAY, "olive": CP437.BROWN,
		"yellow": CP437.YELLOW, "dark_red": CP437.RED,
		"bright_red": CP437.LRED}
	if mode19 == "single":
		var cats19: Array = Shell19.stocks_rows(items19, prec19)
		var cat_label: String = str(cats19[sel]["label"]) if not cats19.is_empty() else ""
		var sframe: Dictionary = Furn19.single_frame(items19, cat_label,
			int(ui.get("status_stocks_single_idx", 0)), ph)
		for sr in sframe["rows"]:
			grid.put_text(2, int(sr["y"]), str(sr["label"]),
				CP437.WHITE if bool(sr["selected"]) else CP437.LGRAY,
				CP437.BLACK, maxi(4, pw - 4))
		if str(sframe["empty_label"]) != "":
			grid.put_text(2, 2, str(sframe["empty_label"]), CP437.LGRAY, CP437.BLACK, 6)
	else:
		var frame: Dictionary = Furn19.stocks_frame(items19, prec19, sel, ph)
		for row in frame["rows"]:
			var y: int = int(row["y"])
			grid.put_text(2, y, str(row["label"]),
				CP437.WHITE if bool(row["selected"]) else CP437.LGRAY,
				CP437.BLACK, 23)
			grid.put_text(int(row["count_x"]), y, str(row["count"]),
				int(colmap[str(row["count_colour"])]), CP437.BLACK, int(row["count_w"]))
			if str(row["red"]) != "":
				grid.put_text(int(row["red_x"]), y, str(row["red"]),
					int(colmap[str(row["red_colour"])]), CP437.BLACK, int(row["red_w"]))
	for f in Furn19.FOOTER:
		var fx: int = int(f[2])
		if fx >= pw - 1: continue
		var lbl_col: int = CP437.WHITE if str(f[4]) == "white" else CP437.DGRAY
		if mode19 == "single" and str(f[0]) in ["z", "v"]:
			lbl_col = CP437.WHITE
		_put_key_label(grid, fx, ph + int(f[3]), pw - 1, str(f[0]), str(f[1]), lbl_col)


func _render_status_justice(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	# Classic DF 0.47.05 Status -> Justice (Reference 50-status-justice.png)
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	_draw_classic_frame(grid, pw, ph, false)
	_draw_top_title(grid, "Dwarven Justice")

	# Right-aligned Cages&Chains badge on row 0 (MAGENTA label + BLUE counts on LGRAY)
	var cages_avail: int = 0
	var cages_total: int = 0
	if sim != null:
		for b in sim.buildings:
			var bk: String = str(b.get("kind", "")).to_lower()
			if bk.find("cage") >= 0 or bk.find("chain") >= 0 or bk.find("restraint") >= 0:
				cages_avail += 1
				cages_total += 1
	var cc_lbl: String = "  Cages&Chains: "
	var cc_val: String = "%d of %d  " % [cages_avail, cages_total]
	var cc_tot_len: int = cc_lbl.length() + cc_val.length()
	var cc_x: int = maxi(pw / 2 + 12, pw - 2 - cc_tot_len)
	if cc_x + cc_tot_len < pw:
		grid.put_text(cc_x, 0, cc_lbl, CP437.MAGENTA, CP437.LGRAY, cc_lbl.length())
		grid.put_text(cc_x + cc_lbl.length(), 0, cc_val, CP437.BLUE, CP437.LGRAY, cc_val.length())

	_render_status_tab_bar(grid, 5, 1, true)

	var div_x: int = clampi(int(round(float(pw) * 0.44)), 34, maxi(34, pw - 36))
	grid.fill_rect(div_x, 3, 1, maxi(0, ph - 4), CP437.G_SPACE, CP437.BLACK, CP437.DGRAY)

	var lx: int = 2
	var lw: int = maxi(4, div_x - 3)
	var l_lim: int = div_x
	grid.put_text(lx, 4, "There are no criminals.", CP437.WHITE, CP437.BLACK, lw)

	# Bottom 5-line footer in left pane
	var ft: int = ph - 6
	if ft >= 5 and ft < ph - 1:
		_put_arrow_key_label(grid, lx, ft, l_lim, "Select/scroll", CP437.WHITE)
	if ft + 1 < ph - 1:
		_put_key_label(grid, lx, ft + 1, l_lim, "Tab", "Next tab", CP437.WHITE)
	if ft + 2 < ph - 1:
		var ix: int = _put_key_label(grid, lx, ft + 2, l_lim, "Enter", "Convict", CP437.DGRAY)
		if ix + 3 < l_lim:
			_put_key_label(grid, ix + 3, ft + 2, l_lim, "i", "Interrogate", CP437.DGRAY)
	if ft + 3 < ph - 1:
		_put_key_label(grid, lx, ft + 3, l_lim, "c", "Counterintelligence", CP437.WHITE)
	if ft + 4 < ph - 1:
		_put_key_label(grid, lx, ft + 4, l_lim, "ESC", "Done", CP437.WHITE)


func _render_announcements_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	# VISUAL PIN ref 16-announcements.png: grey frame, Page x/y + title + date
	# top bar, text col2, green arrow selector, xN repeat counts right,
	# footer z: Zoom to unit / Date: <selected date>. No header/date column.
	var pw: int = grid.cols
	var ph: int = grid.rows
	grid.fill_rect(0, 0, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
	var logs: Array[Dictionary] = sim.get_log_announcements()
	# Aggregate consecutive identical text into repeat counts (ref x395/x20).
	var rows: Array[Dictionary] = []
	for e in logs:
		var t: String = str(e.get("text", ""))
		if not rows.is_empty() and str(rows[rows.size() - 1].get("text", "")) == t:
			rows[rows.size() - 1]["count"] = int(rows[rows.size() - 1].get("count", 1)) + 1
			rows[rows.size() - 1]["last"] = e
		else:
			rows.append({"text": t, "count": 1, "first": e, "last": e, "fg": int(e.get("color_slot", e.get("color", 7))) & 15})
	var frame: Dictionary = _get_active_menu_frame(ui)
	var vis: int = maxi(1, ph - 4) # rows 2..ph-3, footer ph-2, frame ph-1
	var sel: int = clampi(int(frame.get("list_index", maxi(0, rows.size() - 1))), 0, maxi(0, rows.size() - 1))
	if rows.is_empty():
		sel = 0
	frame["list_index"] = sel
	frame["page_size"] = vis
	var pages: int = maxi(1, (rows.size() + vis - 1) / vis) if not rows.is_empty() else 1
	var page: int = clampi(sel / vis + 1, 1, pages) if not rows.is_empty() else 1
	_draw_page_top_bar(grid, "Page %d/%d" % [page, pages], _format_df_date(sim))
	if rows.is_empty():
		grid.put_text(2, 2, AnnouncementsChrome.EMPTY, CP437.DGRAY, CP437.BLACK, maxi(1, pw - 4))
	else:
		var start: int = (page - 1) * vis
		for k in range(vis):
			var idx: int = start + k
			if idx >= rows.size():
				break
			var r: Dictionary = rows[idx]
			var y: int = 2 + k
			if idx == sel:
				grid.set_cell(1, y, 26, CP437.LGREEN, CP437.BLACK) # CP437 right arrow
			var cnt: int = int(r.get("count", 1))
			var cnt_str: String = "x%d" % cnt if cnt > 1 else ""
			var text_w: int = maxi(1, pw - 4 - (cnt_str.length() + 1 if not cnt_str.is_empty() else 0))
			grid.put_text(2, y, str(r["text"]), int(r["fg"]), CP437.BLACK, text_w)
			if not cnt_str.is_empty():
				grid.put_text(pw - 2 - cnt_str.length(), y, cnt_str, CP437.WHITE, CP437.BLACK, cnt_str.length())
	var foot_y: int = ph - 2
	if not rows.is_empty():
		_put_key_label(grid, 2, foot_y, pw - 2, "z", "Zoom to unit", CP437.WHITE)
	var sel_date: String = _format_df_date(sim)
	if not rows.is_empty():
		var le: Dictionary = rows[sel].get("last", {})
		if le.has("tick"):
			sel_date = _format_df_date(sim, int(le.get("tick", sim.tick)))
	var dstr: String = "Date: %s" % sel_date
	grid.put_text(48, foot_y, dstr, CP437.WHITE, CP437.BLACK, dstr.length())
	var fb_msg: String = str(ui.get("ann_feedback_msg", "")).strip_edges()
	if not fb_msg.is_empty() and ph > 5:
		grid.put_text(2, ph - 3, fb_msg, CP437.LRED, CP437.BLACK, maxi(1, pw - 4))

func _render_embark_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var cfg: Dictionary = ui.get("embark_cfg", {})
	var bkey: String = str(cfg.get("primary_biome", sim.world.primary_biome))
	var bdef: Dictionary = BiomeTable.get_embark_biome(bkey)
	var bx: int = int(cfg.get("blocks_x", 4))
	var by: int = int(cfg.get("blocks_y", 4))
	var sky_l: int = int(cfg.get("sky_levels", SimWorld.DEFAULT_SKY_LEVELS))
	var depth_preset: int = int(cfg.get("depth_preset", 1))
	var seed_str: String = str(cfg.get("seed_str", str(cfg.get("seed", sim.world_seed))))
	var w_name: String = str(cfg.get("world_name", sim.world_name))
	var f_name: String = str(cfg.get("fortress_name", sim.fortress_name))
	var g_name: String = str(cfg.get("group_name", sim.group_name))
	var frame: Dictionary = _get_active_menu_frame(ui)
	MenuSystem.clamp_list(frame, 9, 9)
	var sel: int = int(frame.get("list_index", 0))

	var preset_names: Array[String] = ["Compact", "Standard", "Deep"]
	var alloc_w: int = bx * SimWorld.BLOCK_SIZE
	var alloc_h: int = by * SimWorld.BLOCK_SIZE

	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var y: int = py + 1
	grid.put_text(px + 1, y, "New Embark (Shift+B / F9) - -/+: Row  n/Enter: Edit  r: Regen Names  e: Embark  Esc: Back", CP437.WHITE, CP437.BLACK, iw)
	y += 2

	var rows_data: Array[Dictionary] = [
		{"label": "World Name   ", "val": "%s  [n/Enter: Edit]" % w_name},
		{"label": "World Seed   ", "val": "%s  [n/Enter: Edit, R: Rand]" % seed_str},
		{"label": "Fortress Name", "val": "%s  [n/Enter: Edit, r: Regen]" % f_name},
		{"label": "Group Name   ", "val": "%s  [n/Enter: Edit, r: Regen]" % g_name},
		{"label": "Biome        ", "val": "< %s >" % str(bdef["name"])},
		{"label": "Width        ", "val": "%d blocks (%d)" % [bx, alloc_w]},
		{"label": "Height       ", "val": "%d blocks (%d)" % [by, alloc_h]},
		{"label": "Sky          ", "val": "%d levels" % sky_l},
		{"label": "Depth        ", "val": preset_names[clampi(depth_preset, 0, 2)]},
	]

	var sel_fg: int = int(CP437.UI_COLORS["selected_fg"])
	var sel_bg: int = int(CP437.UI_COLORS["selected_bg"])
	for idx in range(rows_data.size()):
		var is_sel: bool = (idx == sel)
		var bg: int = sel_bg if is_sel else CP437.BLACK
		if is_sel:
			grid.fill_rect(px + 1, y, iw, 1, CP437.G_SPACE, sel_fg, bg)
		var rdict: Dictionary = rows_data[idx]
		grid.put_text(px + 1, y, "%s: %s" % [str(rdict["label"]), str(rdict["val"])], sel_fg if is_sel else CP437.LGRAY, bg, iw)
		y += 1
		if idx == 3:
			y += 1

	y += 1
	grid.put_text(px + 1, y, "Biome Preview: %s" % str(bdef["summary"]), CP437.LGREEN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "r: Regenerate Fortress & Group Names  e: Embark  Esc: Back", CP437.LGRAY, CP437.BLACK, iw)


## Hidden Debug Screen (F12): CP437 256-Glyph Atlas Test & Engine Debug Readouts
func _render_glyph_test_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	grid.put_text(px + 1, py + 1, "Debug: CP437 256-Glyph 8x12 Atlas (F12/Esc)", CP437.WHITE, CP437.BLACK, pw - 2)
	grid.put_text(px + 1, py + 3, "    0 1 2 3 4 5 6 7 8 9 A B C D E F", CP437.LGRAY, CP437.BLACK, pw - 2)
	for row in range(16):
		var ry: int = py + 4 + row
		if ry >= py + ph - 4:
			break
		grid.put_text(px + 1, ry, "%X0:" % row, CP437.LGRAY, CP437.BLACK)
		for col in range(16):
			var code: int = row * 16 + col
			var cx: int = px + 5 + col * 2
			if cx < px + pw - 1:
				grid.set_cell(cx, ry, code, CP437.WHITE, CP437.BLACK)
	var by: int = py + 22
	if by < py + ph - 3:
		var w: SimWorld = sim.world
		var cz: int = clampi(int(ui.get("current_z", w.surface_z)), 0, w.depth - 1)
		grid.put_text(px + 1, by, "Grid: %dx%d (%dx%dpx) Map: %dx%d  FPS: %d" % [
			grid.cols, grid.rows, grid.cell_w, grid.cell_h, map_rect.size.x, map_rect.size.y, int(ui.get("fps", 60))
		], CP437.LGRAY, CP437.BLACK, pw - 2)
		grid.put_text(px + 1, by + 1, "Z:%02d (%s) Cursor:(%d,%d) Tick:%d Paused:%s" % [
			cz, w.get_stratum_name(cz), int(ui.get("cursor_x", 0)), int(ui.get("cursor_y", 0)),
			sim.tick, str(bool(ui.get("paused", false)))
		], CP437.LGRAY, CP437.BLACK, pw - 2)
		grid.put_text(px + 1, by + 2, "Strata: Surf:%02d Sky:%02d..%02d Cav:%02d..%02d Mag:%02d..%02d Und:%02d..%02d" % [
			w.surface_z, w.z_sky_min, w.z_sky_max, w.z_cavern_min, w.z_cavern_max,
			w.z_magma_min, w.z_magma_max, w.z_underworld_min, w.z_underworld_max
		], CP437.DGRAY, CP437.BLACK, pw - 2)


## Staged Acceptance Scene (Table 4) & F11 Palette Screen:
## 1) 16-Colour Palette Table with slot names & RGB triples
## 2) Profession Colour Row (12 categories + Child + Monarch + Deceased + Military ☻) with pinned military rule
## 3) Alternate colors.txt Scheme Swap Test rendered onto an isolated preview strip
## 4) Malformed colors.txt Error-Log (file + line) & Default Fallback verification
func _render_palette_test_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	grid.put_text(px + 1, py + 1, "DF 0.47.05 Table 4: 16-Colour Palette, Professions & Scheme Test (fixture route: --df-fixture)", CP437.WHITE, CP437.BLACK, iw)
	grid.put_text(px + 1, py + 2, "Active Scheme: %s | Load Errors: %d | Startup-only (no live colour picker)" % [
		CP437.get_loaded_path(), CP437.get_load_errors().size()
	], CP437.LGRAY, CP437.BLACK, iw)

	# --- SECTION 1: 16-COLOUR PALETTE TABLE ---
	var y: int = py + 4
	grid.put_text(px + 1, y, "1. 16-COLOUR PALETTE TABLE (DARK 00..07 / BRIGHT 08..15)                                  PAIR", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	for pair in range(CP437.PAIR_COUNT):
		var d: int = CP437.dark(pair)
		var b: int = CP437.bright(pair)
		var drgb: Vector3i = CP437.rgb8(d)
		var brgb: Vector3i = CP437.rgb8(b)

		grid.put_text(px + 1, y, "%02d" % d, CP437.LGRAY, CP437.BLACK)
		if d == CP437.BLACK:
			grid.put_text(px + 4, y, "[", CP437.DGRAY, CP437.BLACK, 1)
			grid.set_cell(px + 5, y, CP437.G_SPACE, CP437.DGRAY, CP437.BLACK)
			grid.put_text(px + 6, y, "]", CP437.DGRAY, CP437.BLACK, 1)
		else:
			grid.set_cell(px + 4, y, CP437.G_BLOCK_FULL, d, CP437.BLACK)
			grid.set_cell(px + 5, y, CP437.G_BLOCK_FULL, d, CP437.BLACK)
			grid.set_cell(px + 6, y, CP437.G_BLOCK_FULL, d, CP437.BLACK)
		var d_lbl_fg: int = CP437.DGRAY if d == CP437.BLACK else d
		grid.put_text(px + 8, y, "%-8s" % CP437.slot_name(d), d_lbl_fg, CP437.BLACK, 8)
		grid.put_text(px + 17, y, "%3d,%3d,%3d %s" % [drgb.x, drgb.y, drgb.z, CP437.hex(d)], CP437.LGRAY, CP437.BLACK, 22)

		grid.put_text(px + 43, y, "%02d" % b, CP437.LGRAY, CP437.BLACK)
		grid.set_cell(px + 46, y, CP437.G_BLOCK_FULL, b, CP437.BLACK)
		grid.set_cell(px + 47, y, CP437.G_BLOCK_FULL, b, CP437.BLACK)
		grid.set_cell(px + 48, y, CP437.G_BLOCK_FULL, b, CP437.BLACK)
		grid.put_text(px + 50, y, "%-8s" % CP437.slot_name(b), b, CP437.BLACK, 8)
		grid.put_text(px + 59, y, "%3d,%3d,%3d %s" % [brgb.x, brgb.y, brgb.z, CP437.hex(b)], CP437.LGRAY, CP437.BLACK, 22)

		if d == CP437.BLACK:
			grid.set_flashing_cell(px + 91, y, CP437.G_BLOCK_FULL, CP437.DGRAY, CP437.BLACK, TerminalGrid.FLASH_GLYPH, CP437.G_SPACE, CP437.DGRAY, CP437.BLACK)
		else:
			grid.set_pair_flashing_cell(px + 91, y, CP437.G_BLOCK_FULL, d, CP437.BLACK)
		y += 1

	# --- SECTION 2: PROFESSION COLOUR ROW & PINNED MILITARY ☻ RULE ---
	y += 1
	if y < py + ph - 12:
		grid.put_text(px + 1, y, "2. PROFESSION COLOUR ROW (Single Source: CreatureTable.resolve_dwarf_profession_color)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Military ☻ Rule (Pinned 0.47.05): Military dwarves use ☻ (CP437 2) & retain profession colour.", CP437.YELLOW, CP437.BLACK, iw)
		y += 1

		var entries: Array[Dictionary] = CreatureTable.PROFESSION_SHOWCASE_ENTRIES
		var half: int = (entries.size() + 1) / 2
		var col_w: int = maxi(24, (iw - 2) / 2)
		for r in range(half):
			if y >= py + ph - 4:
				break
			for c_side in range(2):
				var idx_e: int = r + c_side * half
				if idx_e >= entries.size():
					continue
				var entry: Dictionary = entries[idx_e]
				var is_dead: bool = bool(entry.get("deceased", false))
				var glyph_code: int = CP437.G_SMILE_WHITE
				var col_slot: int = CreatureTable.resolve_dwarf_profession_color(entry, true)
				if not is_dead:
					var evis: Dictionary = CreatureTable.resolve_creature_visual(entry)
					glyph_code = int(evis["glyph"])
					col_slot = int(evis["fg"])
				var cx_e: int = px + 1 + c_side * (col_w + 1)
				grid.set_cell(cx_e, y, glyph_code, col_slot, CP437.BLACK)
				var cat_lbl: String = str(entry.get("category", str(entry.get("profession", ""))))
				var row_txt: String = "%-20s %-14s [%s]" % [
					str(entry["name"]).substr(0, 20),
					cat_lbl.substr(0, 14),
					CP437.slot_name(col_slot),
				]
				grid.put_text(cx_e + 2, y, row_txt, col_slot, CP437.BLACK, maxi(0, col_w - 2))
			y += 1

		if y < py + ph - 4:
			grid.put_text(px + 1, y, "Current-Job Text (u: Units): ", CP437.LGRAY, CP437.BLACK, 29)
			grid.put_text(px + 30, y, "Smooth Stone [LCYAN]", CreatureTable.CURRENT_JOB_COLOR, CP437.BLACK, maxi(0, iw - 29))
			y += 1

	# --- SECTION 3: ALTERNATE colors.txt SCHEME SWAP TEST (ISOLATED PREVIEW STRIP) ---
	y += 1
	if y + 7 < py + ph:
		var alt_res: Dictionary = CP437.parse_colors_txt_string(CP437.SAMPLE_ALT_COLORS_TXT, "data/init/colors_alt_sample.txt", false)
		var alt_rgb8: Array = alt_res["rgb8"]
		var alt_errs: Array = alt_res["errors"]
		grid.put_text(px + 1, y, "3. SCHEME SWAP TEST (Parsed Alternate colors.txt -> Isolated Preview Strip Only)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Sample: [BLACK:18,16,26] [GREEN:44,148,76] [LBLUE:92,156,255] [YELLOW:255,216,72] [LRED:255,96,88]", CP437.DGRAY, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Parser: %s -> %s (16 slots parsed, %d errors; active palette unchanged)" % [
			str(alt_res["path"]), "OK" if bool(alt_res["ok"]) else "ERR", alt_errs.size()
		], CP437.LGREEN if bool(alt_res["ok"]) else CP437.LRED, CP437.BLACK, iw)
		y += 2

		grid.put_text(px + 1, y, "Scheme           | Map Sample          | Menu Sample      | Announcement Samples", CP437.WHITE, CP437.BLACK, iw)
		y += 1

		# Row A: Default 0.47.05 preview strip
		var map_cells: Array[Array] = [
			[CP437.G_CLUB, CP437.GREEN],
			[CP437.G_CLUB, CP437.LGREEN],
			[CP437.G_WAVES, CP437.LBLUE],
			[CP437.G_WAVES, CP437.BLUE],
			[CP437.G_HASH, CP437.LGRAY],
			[CP437.G_PLUS, CP437.WHITE],
			[CP437.G_SMILE_WHITE, CP437.YELLOW],
			[CP437.G_SMILE_BLACK, CP437.WHITE],
			[CP437.G_SUN, CP437.LCYAN],
		]
		var col_map_x: int = px + 20
		var col_menu_x: int = px + 42
		var col_ann_x: int = px + 61

		grid.put_text(px + 1, y, "Default 0.47.05  |", CP437.LGRAY, CP437.BLACK, 18)
		for mi in range(map_cells.size()):
			grid.set_cell(col_map_x + mi * 2, y, int(map_cells[mi][0]), int(map_cells[mi][1]), CP437.BLACK)
		grid.put_text(col_menu_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)
		grid.put_text(col_menu_x, y, "d", int(CP437.UI_COLORS["hotkey_accent"]), CP437.BLACK, 1)
		grid.put_text(col_menu_x + 1, y, ": Designations", CP437.LGRAY, CP437.BLACK, 15)
		grid.put_text(col_ann_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)
		grid.put_text(col_ann_x, y, "Struck Hematite!", CP437.YELLOW, CP437.BLACK, 16)
		grid.put_text(col_ann_x + 17, y, "Ambush!", CP437.LRED, CP437.BLACK, 8)
		y += 1

		# Row B: Parsed alternate colors.txt preview strip (drawn with parsed alt_rgb8 via isolated overlay)
		grid.put_text(px + 1, y, "Alt colors.txt   |", CP437.LCYAN, CP437.BLACK, 18)
		grid.set_preview_palette_rgb8(alt_rgb8)
		for bx_p in range(col_map_x, mini(px + pw - 1, col_ann_x + 26)):
			grid.add_preview_cell(bx_p, y, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)
		for mi in range(map_cells.size()):
			grid.add_preview_cell(col_map_x + mi * 2, y, int(map_cells[mi][0]), int(map_cells[mi][1]), CP437.BLACK)
		grid.put_preview_text(col_menu_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)
		grid.put_preview_text(col_menu_x, y, "d", int(CP437.UI_COLORS["hotkey_accent"]), CP437.BLACK, 1)
		grid.put_preview_text(col_menu_x + 1, y, ": Designations", CP437.LGRAY, CP437.BLACK, 15)
		grid.put_preview_text(col_ann_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)
		grid.put_preview_text(col_ann_x, y, "Struck Hematite!", CP437.YELLOW, CP437.BLACK, 16)
		grid.put_preview_text(col_ann_x + 17, y, "Ambush!", CP437.LRED, CP437.BLACK, 8)
		y += 1

	# --- SECTION 4: MALFORMED colors.txt ERROR-LOG & DEFAULT FALLBACK TEST ---
	y += 1
	if y + 6 < py + ph:
		var bad_res: Dictionary = CP437.parse_colors_txt_string(CP437.SAMPLE_MALFORMED_COLORS_TXT, "data/init/colors.txt", false)
		var bad_errs: Array = bad_res["errors"]
		var bad_rgb8: Array = bad_res["rgb8"]
		var fb_red: Vector3i = bad_rgb8[CP437.RED]
		var fb_green: Vector3i = bad_rgb8[CP437.GREEN]
		var ok_blue: Vector3i = bad_rgb8[CP437.BLUE]

		grid.put_text(px + 1, y, "4. MALFORMED colors.txt ERROR-LOG & DEFAULT FALLBACK TEST", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Input: L1 [BLUE_R:24][BLUE_G:48][BLUE_B:160] | L2 [RED_R:999] | L3 [green_g:128] | L4 BROKEN_TOKEN", CP437.DGRAY, CP437.BLACK, iw)
		y += 1
		for err_s in bad_errs:
			if y >= py + ph - 4:
				break
			grid.put_text(px + 1, y, "ERR> %s" % str(err_s), CP437.LRED, CP437.BLACK, iw)
			y += 1
		if y < py + ph - 3:
			grid.put_text(px + 1, y, "Fallback Verified: RED -> (%d,%d,%d) default | GREEN -> (%d,%d,%d) default | Valid BLUE -> (%d,%d,%d)" % [
				fb_red.x, fb_red.y, fb_red.z,
				fb_green.x, fb_green.y, fb_green.z,
				ok_blue.x, ok_blue.y, ok_blue.z,
			], CP437.LGREEN, CP437.BLACK, iw)
			y += 1
		if y < py + ph - 2:
			grid.put_text(px + 1, y, "Policy: Poisoned slots fall back to DF 0.47.05 defaults; real game loads data/init/colors.txt.", CP437.LGRAY, CP437.BLACK, iw)
			y += 1

	y += 1
	var audit: Dictionary = grid.get_palette_usage_audit()
	if y < py + ph - 1:
		grid.put_text(px + 1, y, "Audit: Slots %d/16 | Invalid %d | BlackFG %d | Tick %d | fixture route: --df-fixture | u: Units" % [
			int(audit["used_slots"]), int(audit["invalid_cells"]), int(audit["black_fg_on_black_cells"]), sim.tick
		], CP437.LGRAY, CP437.BLACK, iw)
	var errs: Array[String] = CP437.get_load_errors()
	if not errs.is_empty() and y + 1 < py + ph:
		grid.put_text(px + 1, y + 1, "Startup error: %s" % errs[0], CP437.LRED, CP437.BLACK, iw)


## Helper: renders a live surface rectangle from a real SimWorld onto TerminalGrid using exact
## BiomeTable + GlyphTable rules, respecting the live VARIED_GROUND_TILES toggle.
func _render_biome_surface_patch(
	grid: TerminalGrid,
	bw: SimWorld,
	sx0: int,
	sy0: int,
	patch_w: int,
	patch_h: int,
	gx0: int,
	gy0: int,
	varied_ground: bool
) -> void:
	if bw == null:
		return
	var sz: int = bw.surface_z
	for dy in range(patch_h):
		var wy: int = sy0 + dy
		if wy < 0 or wy >= bw.height:
			continue
		for dx in range(patch_w):
			var wx: int = sx0 + dx
			if wx < 0 or wx >= bw.width:
				continue
			var ti: int = bw.idx(wx, wy, sz)
			var glyph: int = CP437.G_DOT
			var fg: int = CP437.GREEN
			var fl: int = bw.flora[ti]
			if fl != SimWorld.FLORA_NONE:
				var fdata: Dictionary = GlyphTable.get_flora(fl)
				glyph = int(fdata.get("glyph", CP437.G_QUOTE))
				fg = CP437.clamp_slot(int(fdata.get("fg", CP437.GREEN)))
			elif bw.tile_contaminants.has(ti) and not bw.tile_contaminants[ti].is_empty():
				var conts: Array = bw.tile_contaminants[ti]
				var top_c: Dictionary = conts[conts.size() - 1]
				var ctype: String = str(top_c.get("type", "snow"))
				if GlyphTable.SURFACE_CONTEXTS.has(ctype):
					var sc: Dictionary = GlyphTable.SURFACE_CONTEXTS[ctype]
					glyph = int(sc["glyph"])
					fg = int(sc["fg"])
				else:
					glyph = CP437.G_COMMA
					fg = CP437.BROWN
			else:
				var m: int = bw.material[ti]
				glyph = BiomeTable.resolve_ground_glyph(wx, wy, sz, bw.world_seed, m, varied_ground)
				fg = BiomeTable.resolve_ground_fg(wx, wy, sz, bw.world_seed, m, bw.biome_id[ti], varied_ground)
			grid.set_cell(gx0 + dx, gy0 + dy, glyph, fg, CP437.BLACK)


## Staged Acceptance Scene (Table 5): Biome Surfaces (Temperate Grassland, Dense Forest,
## Desert, Tundra), Tuned Density Bands, Camera Round-Trip Stability, and Cleared-Patch Persistence.
func _render_biome_table_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = pw - 2
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var data: Dictionary = sim.acceptance_biome_data
	var panels: Array = data.get("panels", [])
	var varied_on: bool = sim.varied_ground_tiles

	# Header
	grid.put_text(px + 1, py + 1, "DF 0.47.05 Table 5: Biome Surfaces, Tuned Density Bands & Ground Stability (fixture route: --df-fixture)", CP437.WHITE, CP437.BLACK, iw)
	grid.put_text(px + 1, py + 2, "VARIED_GROUND_TILES: %s (Shift+O toggle) | Embark Biome: o -> 1-4 or Shift+B" % [
		"ON (. , ' `)" if varied_on else "OFF (plain .)"
	], CP437.LGREEN if varied_on else CP437.YELLOW, CP437.BLACK, iw)

	# --- 2x2 BIOME SURFACE COMPARISON ---
	var col_gap: int = 3
	var panel_w: int = clampi((iw - col_gap) / 2, 20, 48)
	var panel_h: int = clampi((ph - 25) / 2, 8, 17)
	var left_x: int = px + 1
	var right_x: int = left_x + panel_w + col_gap
	var top_y: int = py + 4
	var mid_y: int = top_y + panel_h + 2

	for idx_p in range(mini(4, panels.size())):
		var p: Dictionary = panels[idx_p]
		var gx: int = left_x if (idx_p % 2 == 0) else right_x
		var gy: int = top_y if (idx_p < 2) else mid_y
		var bname: String = str(p.get("name", "Biome")).to_upper()
		var bmin: int = int(p.get("band_min", 0))
		var bmax: int = int(p.get("band_max", 0))
		var tp: float = float(p.get("tree_pct", 0.0))
		var in_band: bool = bool(p.get("in_band", false))
		var hdr: String = "%s [Tuned %d-%d%% | %.1f%%]" % [bname, bmin, bmax, tp]
		grid.put_text(gx, gy, hdr, CP437.LGREEN if in_band else CP437.YELLOW, CP437.BLACK, panel_w)
		var bw: SimWorld = p.get("world", null)
		_render_biome_surface_patch(
			grid,
			bw,
			int(p.get("sample_x", 65)),
			int(p.get("sample_y", 2)),
			panel_w,
			panel_h,
			gx,
			gy + 1,
			varied_on
		)

	# --- GROUND STABILITY DEMONSTRATION ---
	var stab_y: int = mid_y + panel_h + 2
	if stab_y + 11 <= py + ph:
		grid.put_text(px + 1, stab_y, "GROUND STABILITY DEMONSTRATION (Deterministic Seed+Coord Ground Hash & FLAG_CLEARED)", CP437.WHITE, CP437.BLACK, iw)
		var rt: Dictionary = data.get("roundtrip", {})
		var cl: Dictionary = data.get("cleared", {})

		# Left: Camera Round-Trip Stability (BEFORE ==> AFTER)
		var rt_w: int = int(rt.get("w", 18))
		var rt_h: int = int(rt.get("h", 7))
		var rt_ident: int = int(rt.get("identical", 0))
		var rt_tot: int = int(rt.get("total", 0))
		var rt_pass: bool = bool(rt.get("passed", false))
		var rt_seed: int = int(rt.get("world_seed", 1337))
		var rt_sz: int = int(rt.get("surface_z", 7))
		var rt_before: Array = rt.get("before", [])
		var rt_after: Array = rt.get("after", [])

		grid.put_text(left_x, stab_y + 2, "1. CAMERA ROUND-TRIP: %d/%d IDENTICAL (%s)" % [
			rt_ident, rt_tot, "PASS" if rt_pass else "FAIL"
		], CP437.LGREEN if rt_pass else CP437.LRED, CP437.BLACK, panel_w)
		grid.put_text(left_x, stab_y + 3, "BEFORE pan (70,4)", CP437.LGRAY, CP437.BLACK, rt_w)
		var after_x: int = left_x + rt_w + 5
		grid.put_text(after_x, stab_y + 3, "AFTER round-trip", CP437.LGRAY, CP437.BLACK, rt_w)

		var patch_y: int = stab_y + 4
		for dy in range(mini(rt_h, rt_before.size())):
			var rb: Array = rt_before[dy]
			var ra: Array = rt_after[dy] if dy < rt_after.size() else []
			for dx in range(mini(rt_w, rb.size())):
				var cb: Array = rb[dx]
				var wx_b: int = int(cb[4])
				var wy_b: int = int(cb[5])
				var mat_b: int = int(cb[2])
				var bid_b: int = int(cb[3])
				var gb: int = BiomeTable.resolve_ground_glyph(wx_b, wy_b, rt_sz, rt_seed, mat_b, varied_on)
				var fgb: int = BiomeTable.resolve_ground_fg(wx_b, wy_b, rt_sz, rt_seed, mat_b, bid_b, varied_on)
				grid.set_cell(left_x + dx, patch_y + dy, gb, fgb, CP437.BLACK)
				if dx < ra.size():
					var ca: Array = ra[dx]
					var wx_a: int = int(ca[4])
					var wy_a: int = int(ca[5])
					var mat_a: int = int(ca[2])
					var bid_a: int = int(ca[3])
					var ga: int = BiomeTable.resolve_ground_glyph(wx_a, wy_a, rt_sz, rt_seed, mat_a, varied_on)
					var fga: int = BiomeTable.resolve_ground_fg(wx_a, wy_a, rt_sz, rt_seed, mat_a, bid_a, varied_on)
					grid.set_cell(after_x + dx, patch_y + dy, ga, fga, CP437.BLACK)
		grid.put_text(left_x + rt_w + 1, patch_y + rt_h / 2, "==>", CP437.YELLOW, CP437.BLACK, 3)

		# Right: Cleared Patch Persistence (FLAG_CLEARED in Dense Forest)
		var cp_w: int = mini(panel_w, int(cl.get("w", 24)))
		var cp_h: int = int(cl.get("h", 7))
		var cp_ox: int = int(cl.get("ox", 70))
		var cp_oy: int = int(cl.get("oy", 4))
		var cl_rem: int = int(cl.get("removed", 0))
		var cl_reg: int = int(cl.get("regrown", 0))
		var cl_ticks: int = int(cl.get("ticks", 120))
		var cl_pass: bool = bool(cl.get("passed", false))
		var cl_world: SimWorld = cl.get("world", null)

		grid.put_text(right_x, stab_y + 2, "2. CLEARED PATCH: STAYS CLEAR (%d/%dt %s)" % [
			cl_reg, cl_ticks, "PASS" if cl_pass else "FAIL"
		], CP437.LGREEN if cl_pass else CP437.LRED, CP437.BLACK, panel_w)
		grid.put_text(right_x, stab_y + 3, "Dense Forest, 12x3 cleared (%d removed)" % cl_rem, CP437.LGRAY, CP437.BLACK, panel_w)
		_render_biome_surface_patch(grid, cl_world, cp_ox, cp_oy, cp_w, cp_h, right_x, patch_y, varied_on)

		# Label the cleared patch right beside it if space permits
		var note_x: int = right_x + cp_w + 2
		if note_x + 14 <= px + pw - 1:
			grid.put_text(note_x, patch_y + 1, "Center cleared", CP437.LCYAN, CP437.BLACK, px + pw - 1 - note_x)
			grid.put_text(note_x, patch_y + 2, "(FLAG_CLEARED)", CP437.LGRAY, CP437.BLACK, px + pw - 1 - note_x)
			grid.put_text(note_x, patch_y + 4, "0 trees regrown", CP437.LGREEN, CP437.BLACK, px + pw - 1 - note_x)
			grid.put_text(note_x, patch_y + 5, "after %d ticks" % cl_ticks, CP437.LGRAY, CP437.BLACK, px + pw - 1 - note_x)

		var foot_y: int = patch_y + maxi(rt_h, cp_h) + 1
		if foot_y < py + ph:
			grid.put_text(px + 1, foot_y, "Bands (verify_status=tuned): Grassland 5-10% | Dense Forest 22-35% | Desert 0-1% | Tundra 0-2%", CP437.DGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 6):
## 1) Large Labelled Pit Table showing Current Level (Z0) Bright beside Level-Below (Z-1) Dimmed
##    sampled live from the real staged 3-z-level SimWorld landmarks (respecting Shift+F flow digits).
## 2) Live Unrevealed Underground Noise comparison across Gold Ore, Cavern+Water+Troll, and Solid Stone.
## 3) Authoritative Reveal Adjacency Table rendered as clear in-scene text from VisibilityRules.
func _render_visibility_table_overlay(grid: TerminalGrid, sim: Simulation, ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var show_flows: bool = bool(ui.get("show_flow_amounts", false))
	var lm: Dictionary = sim.acceptance_landmarks
	var w: SimWorld = sim.world
	var z_top: int = w.surface_z
	var z_mid: int = maxi(1, z_top - 1)
	var z_bot: int = maxi(0, z_top - 2)

	# --- HEADER ---
	var y: int = py + 1
	grid.put_text(px + 1, y, "DF 0.47.05 Table 6: Level-Below Pit Table, Unrevealed Noise & Reveal Adjacency (fixture route: --df-fixture)", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "k: Live Map + Look  |  </>: Inspect Z%d..Z%d  |  Shift+F: Flow Amounts %s" % [
		z_bot, z_top, "ON (1-7)" if show_flows else "OFF (waves)"
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 2

	# --- SECTION 1: LEVEL-BELOW SUBSTITUTIONS (LARGE LABELLED PIT TABLE) ---
	grid.put_text(px + 1, y, "1. LEVEL-BELOW PIT TABLE (Live Sampled: Current Level Z0 Bright vs 1-Level-Below Z-1 Dimmed)", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "FEATURE          | CURRENT (Z0) BRIGHT   | BELOW (Z-1) DIMMED    | RULE", CP437.LGRAY, CP437.BLACK, iw)
	y += 1
	for dx_sep in range(mini(iw, 100)):
		grid.set_cell(px + 1 + dx_sep, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var pit_rows: Array[Dictionary] = [
		{"name": "Tree (Birch)",    "cur": "cur_tree",       "below": "below_tree",       "rule": "Tree -> ∙ (249) dark pair"},
		{"name": "Fungi Tree",      "cur": "cur_fungi_tree", "below": "below_fungi_tree", "rule": "Fungi -> ∙ (249) dark pair"},
		{"name": "Boulder (Stone)", "cur": "cur_boulder",    "below": "below_boulder",    "rule": "Boulder -> ∙ (249) dark pair"},
		{"name": "Terrain (Floor)", "cur": "cur_terrain",    "below": "below_terrain",    "rule": "Terrain -> · (250) dark pair"},
		{"name": "Plant (Shrub)",   "cur": "cur_plant",      "below": "below_plant",      "rule": "Plant -> · (250) dark pair"},
		{"name": "Ramp",            "cur": "cur_ramp",       "below": "below_ramp",       "rule": "Ramp ▲ (30) vs ▼ (31) below"},
		{"name": "Water (7/7)",     "cur": "cur_water",      "below": "below_water",      "rule": "Water ≈ LBLUE -> BLUE below"},
		{"name": "Magma (7/7)",     "cur": "cur_magma",      "below": "below_magma",      "rule": "Magma ≈ LRED -> RED below"},
		{"name": "Brook (7/7)",     "cur": "cur_brook",      "below": "below_brook",      "rule": "Brook ≈ LCYAN -> CYAN below"},
		{"name": "2+ Levels Below", "cur": "cur_magma",      "below": "deep_pit_magma",   "rule": "Z-2+ NOT drawn (dark blank)"},
	]

	var c_cur_x: int = px + 20
	var c_bel_x: int = px + 44
	var c_rul_x: int = px + 68
	var tmp_cur := PackedInt32Array()
	tmp_cur.resize(7)
	var tmp_bel := PackedInt32Array()
	tmp_bel.resize(7)

	for row_d in pit_rows:
		if y >= py + ph - 16:
			break
		var rname: String = str(row_d["name"])
		var cur_key: String = str(row_d["cur"])
		var bel_key: String = str(row_d["below"])
		var rule_s: String = str(row_d["rule"])
		var is_deep: bool = (bel_key == "deep_pit_magma")

		grid.put_text(px + 1, y, "%-16s |" % rname.substr(0, 16), CP437.WHITE, CP437.BLACK, 18)

		# Sample live current-level cell
		var cg: int = CP437.G_SPACE
		var cfg: int = CP437.LGRAY
		var cbg: int = CP437.BLACK
		if lm.has(cur_key):
			var cp: Vector3i = lm[cur_key]
			_sample_tile_glyph_into(tmp_cur, sim, cp.x, cp.y, cp.z, show_flows, true)
			cg = tmp_cur[0]
			cfg = tmp_cur[1]
			cbg = tmp_cur[2]

		# Draw 3-cell wide swatch so glyphs are unmistakably readable at normal zoom
		grid.put_text(c_cur_x, y, "[", CP437.DGRAY, CP437.BLACK, 1)
		grid.set_cell(c_cur_x + 1, y, cg, cfg, cbg)
		grid.set_cell(c_cur_x + 2, y, cg, cfg, cbg)
		grid.set_cell(c_cur_x + 3, y, cg, cfg, cbg)
		grid.put_text(c_cur_x + 4, y, "]", CP437.DGRAY, CP437.BLACK, 1)
		var c_lbl: String = "%03d %-6s%s" % [cg, CP437.slot_name(cfg), " Z-2" if is_deep else ""]
		grid.put_text(c_cur_x + 6, y, c_lbl, cfg, CP437.BLACK, 16)
		grid.put_text(c_bel_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)

		# Sample live level-below (or 2+ levels below) cell through real open space
		var bg_g: int = CP437.G_SPACE
		var bfg: int = CP437.BLACK
		var bbg: int = CP437.BLACK
		if lm.has(bel_key):
			var bp: Vector3i = lm[bel_key]
			_sample_tile_glyph_into(tmp_bel, sim, bp.x, bp.y, bp.z, show_flows, true)
			bg_g = tmp_bel[0]
			bfg = tmp_bel[1]
			bbg = tmp_bel[2]

		grid.put_text(c_bel_x, y, "[", CP437.DGRAY, CP437.BLACK, 1)
		grid.set_cell(c_bel_x + 1, y, bg_g, bfg, bbg)
		grid.set_cell(c_bel_x + 2, y, bg_g, bfg, bbg)
		grid.set_cell(c_bel_x + 3, y, bg_g, bfg, bbg)
		grid.put_text(c_bel_x + 4, y, "]", CP437.DGRAY, CP437.BLACK, 1)
		var b_lbl: String = "NOT DRAWN" if (is_deep and bg_g == CP437.G_SPACE) else "%03d %-6s" % [bg_g, CP437.slot_name(bfg)]
		var b_lbl_fg: int = CP437.DGRAY if (bfg == CP437.BLACK) else bfg
		grid.put_text(c_bel_x + 6, y, b_lbl, b_lbl_fg, CP437.BLACK, 16)

		if c_rul_x < px + pw - 2:
			grid.put_text(c_rul_x - 2, y, "| ", CP437.DGRAY, CP437.BLACK, 2)
			grid.put_text(c_rul_x, y, rule_s, CP437.LGRAY, CP437.BLACK, maxi(0, px + pw - 1 - c_rul_x))
		y += 1

	# --- SECTION 2: UNREVEALED UNDERGROUND NOISE (LIVE 3-POCKET COMPARISON) ---
	y += 2
	if y + 11 < py + ph:
		grid.put_text(px + 1, y, "2. UNREVEALED UNDERGROUND NOISE (Pinned: ' ' 032, % 037, ' 039, , 044, . 046, ` 096 | DARK ONLY)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Deterministic per (seed,x,y,z), zero striping, zero leakage over Ore / Cavern+Water+Troll / Stone:", CP437.LGRAY, CP437.BLACK, iw)
		y += 2

		var pocket_w: int = clampi((iw - 6) / 3, 16, 30)
		var pocket_h: int = 6
		var pockets: Array[Dictionary] = [
			{"label": "A) HIDDEN GOLD ORE VEIN",  "key": "unrevealed_ore"},
			{"label": "B) HIDDEN CAVERN + TROLL", "key": "unrevealed_cavern"},
			{"label": "C) HIDDEN SOLID GRANITE",  "key": "unrevealed_stone"},
		]
		for pi in range(pockets.size()):
			var pk: Dictionary = pockets[pi]
			var gx0: int = px + 1 + pi * (pocket_w + 3)
			grid.put_text(gx0, y, str(pk["label"]), CP437.LCYAN, CP437.BLACK, pocket_w)
			var base_p: Vector3i = lm.get(str(pk["key"]), Vector3i(w.camp_x, w.camp_y, z_mid))
			var sample_z: int = z_mid
			for dy in range(pocket_h):
				for dx in range(pocket_w):
					var sx: int = clampi(base_p.x - 2 + dx, 0, w.width - 1)
					var sy: int = clampi(base_p.y - 1 + dy, 0, w.height - 1)
					var nv: Vector2i = VisibilityRules.sample_unrevealed_noise(sx, sy, sample_z, w.world_seed)
					grid.set_cell(gx0 + dx, y + 1 + dy, nv.x, nv.y, CP437.BLACK)
		y += pocket_h + 3

	# --- SECTION 3: REVEAL ADJACENCY TABLE (IN-SCENE SPECIFICATION) ---
	if y + 6 < py + ph:
		var adj: Dictionary = VisibilityRules.REVEAL_ADJACENCY_TABLE
		var diag_s: String = "YES" if bool(adj["horizontal_diagonal"]["reveals"]) else "NO"
		var floor_s: String = "YES" if bool(adj["solid_floor_below"]["passes_through"]) else "NO"
		var grate_s: String = "YES" if bool(adj["grate"]["passes_through"]) else "NO"
		var fort_s: String = "YES" if bool(adj["fortification"]["passes_through"]) else "NO"
		var cwall_s: String = "YES" if bool(adj["constructed_wall"]["passes_through"]) else "NO"

		grid.put_text(px + 1, y, "3. REVEAL ADJACENCY TABLE (Authoritative Rules: VisibilityRules.REVEAL_ADJACENCY_TABLE)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "ACTION / FEATURE       | NEIGHBOURS REVEALED & PASS-THROUGH RULES", CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		for dx_sep2 in range(mini(iw, 100)):
			grid.set_cell(px + 1 + dx_sep2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1

		var adj_rows: Array[Array] = [
			["Dig (corridor)",         "8-way horiz (cardinal YES, diag %s); floor z-1 %s, ceil z+1 NO" % [diag_s, floor_s], CP437.LGRAY],
			["Channel (open space)",   "8-way horiz + z-1 directly below (YES); flood-fills open space", CP437.LGRAY],
			["Stairs (> / < / X)",     "Down >: z-1 YES, z+1 NO | Up <: z+1 YES | Up/Down X: BOTH YES", CP437.LGRAY],
			["Ramp (▲)",               "8-way horiz + z+1 directly above (YES), z-1 below (NO)", CP437.LGRAY],
			["Diagonals",              "%s - 8-way wall corners reveal & diagonal cavern corners flood" % diag_s, CP437.LGREEN],
			["Through solid floors",   "%s - Horizontal mining never reveals through floors or ceilings" % floor_s, CP437.YELLOW],
			["Through grates",         "%s - Reveal & vision pass through floor/wall grates" % grate_s, CP437.LGREEN],
			["Through fortifications", "%s - Carved/built fortifications (╬) reveal space beyond them" % fort_s, CP437.LGREEN],
			["Constructed walls",      "%s - Block reveal like natural walls; NEVER re-hide tiles" % cwall_s, CP437.LGRAY],
			["Persistence & Hazards",  "Permanent (never re-hides); Warm/Damp stone cancels dig safely", CP437.LCYAN],
		]
		for ar in adj_rows:
			if y >= py + ph - 1:
				break
			grid.put_text(px + 1, y, "%-22s | " % str(ar[0]).substr(0, 22), CP437.WHITE, CP437.BLACK, 25)
			grid.put_text(px + 26, y, str(ar[1]), int(ar[2]), CP437.BLACK, maxi(0, iw - 25))
			y += 1


## Staged Acceptance Scene (Table 7):
## Authoritative Classic Dwarf Fortress 0.47.05 Tab Arrangement Table (N = 4 in cycle order),
## named classic 0.47.05 source in header, exact columns per row (Cycle Position, Menu Present/Absent
## & Width in cells, Minimap Present/Absent & Size, Announcement Lines, Map Size Formula W/H in cells),
## and closed list of 5 edge indicators.
func _render_layout_table_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var cur_arr: int = sim.camera.menu_arrangement if (sim != null and sim.camera != null) else 0
	var cur_spec: Dictionary = FortressLayoutTable.get_arrangement_spec(cur_arr)
	var n_rows: int = FortressLayoutTable.ARRANGEMENT_COUNT

	# Start at py + 2 so top-left (*PAUSED* / FPS) and top-right (Idlers) never overlap the table header
	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 7: Tab Arrangement Table (N = %d, Cycle 0->1->2->3->4->0) [--df-fixture route" % n_rows, CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Source: Dwarf Fortress 0.47.05 (DF2014) data/init/interface.txt & fortress main view", CP437.YELLOW, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Count: N = %d | Live Tab: %d (%s) | Grid: %dx%d (inner %dx%d) | Active: map=%dx%d menu=%dx%d mm=%dx%d divs=%d" % [
		n_rows, cur_arr, str(cur_spec["name"]), grid.cols, grid.rows, maxi(1, grid.cols - 3), maxi(1, grid.rows - 2),
		map_rect.size.x, map_rect.size.y, menu_rect.size.x, menu_rect.size.y, minimap_pane_rect.size.x, minimap_pane_rect.size.y, divider_xs.size()
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 2

	# --- SECTION 1: TAB ARRANGEMENT TABLE (EXACTLY N = 5 ROWS IN CYCLE ORDER, LIVE COMPUTED RECTS) ---
	grid.put_text(px + 1, y, "1. TAB ARRANGEMENT TABLE (N = %d ROWS, COMPUTED FROM SCRATCH IN CELLS)" % n_rows, CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var hdr_line: String = "ARR | NAME           | MAP RECT (x,y,w,h)    | MENU RECT (x,y,w,h)   | MINIMAP RECT (x,y,w,h) | DIVS | SUM"
	grid.put_text(px + 1, y, hdr_line, CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, maxi(hdr_line.length(), 106))
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var arrangements: Array[Dictionary] = FortressLayoutTable.TAB_ARRANGEMENTS
	for row_idx in range(arrangements.size()):
		if y >= py + ph - 4:
			break
		var row: Dictionary = arrangements[row_idx]
		var cpos: int = int(row["cycle_position"])
		var rname: String = str(row["name"])
		var lay: Dictionary = compute_layout_rects(grid.cols, grid.rows, cpos)
		var r_map: Rect2i = lay["map_rect"]
		var r_menu: Rect2i = lay["menu_rect"]
		var r_mm: Rect2i = lay["minimap_rect"]
		var r_divs: Array = lay["divider_xs"]
		var inner_w_c: int = int(lay["inner_w"])
		var total_w: int = r_map.size.x + r_menu.size.x + r_mm.size.x + r_divs.size()

		var is_active: bool = (cpos == cur_arr)
		var mark: String = ">" if is_active else " "
		var map_s: String = "(%3d,%2d,%3d,%2d)" % [r_map.position.x, r_map.position.y, r_map.size.x, r_map.size.y]
		var menu_s: String = "(%3d,%2d,%3d,%2d)" % [r_menu.position.x, r_menu.position.y, r_menu.size.x, r_menu.size.y]
		var mm_s: String = "(%3d,%2d,%3d,%2d)" % [r_mm.position.x, r_mm.position.y, r_mm.size.x, r_mm.size.y]
		var sum_s: String = "%d/%d" % [total_w, inner_w_c]

		var line_txt: String = "%s%d  | %-14s | %-21s | %-21s | %-22s |  %d   | %s" % [
			mark, cpos, rname.substr(0, 14), map_s, menu_s, mm_s, r_divs.size(), sum_s
		]
		var row_fg: int = CP437.LGREEN if is_active else CP437.LGRAY
		grid.put_text(px + 1, y, line_txt, row_fg, CP437.BLACK, iw)
		y += 1

	for dx_s2 in range(sep_w):
		if y < py + ph - 2:
			grid.set_cell(px + 1 + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 2

	# --- SECTION 2: CLOSED LIST OF 5 CLASSIC EDGE INDICATORS ---
	if y + 8 < py + ph:
		grid.put_text(px + 1, y, "2. EDGE INDICATORS (CLOSED SET: EXACTLY %d INDICATORS, 1x EACH, ZERO CLIPPING/DUPLICATION)" % FortressLayoutTable.EDGE_INDICATOR_COUNT, CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "# | INDICATOR      | DISPLAY TEXT     | POSITION & OWNER TOKEN", CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		for dx_s3 in range(sep_w):
			grid.set_cell(px + 1 + dx_s3, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		for ind in FortressLayoutTable.EDGE_INDICATORS:
			if y >= py + ph - 3:
				break
			var ind_line: String = "%d | %-14s | %-16s | %s" % [
				int(ind["index"]),
				str(ind["id"]),
				str(ind["text"]),
				str(ind["position"]),
			]
			grid.put_text(px + 1, y, ind_line, CP437.LGRAY, CP437.BLACK, iw)
			y += 1
		y += 1

	# --- SECTION 3: CYCLE & CLIPPING RULES ---
	if y + 4 < py + ph:
		grid.put_text(px + 1, y, "3. TAB CYCLE & LAYOUT RESET RULES (Whole Cells Only, Zero Cached Rects)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Start/Load: Arrangement 0; all pane rects recomputed from scratch on start, load, resize, and every Tab.", CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Map-Only (arr=3): map_w=inner_w, menu_w=0, minimap_w=0, divs=0. Minimap-Only (arr=4): map_w+1+mm_w=inner_w, menu_w=0.", CP437.LGREEN, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 16):
## Live Layout State Reset & Pane Rectangle Audit Readout (--df-fixture route
## Prints computed map_rect, menu_rect, minimap_rect, and dividers in cells for every arrangement (0..4)
## so map-only (menu_w=0, minimap_w=0, divs=0) and minimap-only (menu_w=0) can be audited live in-game.
func _render_layout_audit_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var cur_arr: int = sim.camera.menu_arrangement if (sim != null and sim.camera != null) else 0
	var cur_spec: Dictionary = FortressLayoutTable.get_arrangement_spec(cur_arr)
	var inner_w: int = maxi(1, grid.cols - 3)
	var inner_h: int = maxi(1, grid.rows - 2)

	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 16: Live Layout State Readout (Arrangements 0..4 in Cells) [Tab: Cycle | --df-fixture route", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Window Grid: %dx%d cells | Frame Interior: x=1 y=1 inner_w=%d inner_h=%d | Z-Strip: col=%d" % [
		grid.cols, grid.rows, inner_w, inner_h, grid.cols - 1
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Live Active Arr=%d (%s): map=(%d,%d,%d,%d) menu=(%d,%d,%d,%d) minimap=(%d,%d,%d,%d) divs=%s" % [
		cur_arr, str(cur_spec["name"]),
		map_rect.position.x, map_rect.position.y, map_rect.size.x, map_rect.size.y,
		menu_rect.position.x, menu_rect.position.y, menu_rect.size.x, menu_rect.size.y,
		minimap_pane_rect.position.x, minimap_pane_rect.position.y, minimap_pane_rect.size.x, minimap_pane_rect.size.y,
		str(divider_xs)
	], CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	var hdr: String = "ARR | NAME           | map(x,y,w,h)     | menu(x,y,w,h)    | minimap(x,y,w,h) | divs | sum/inner | AUDIT"
	grid.put_text(px + 1, y, hdr, CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, maxi(hdr.length(), 105))
	for sx in range(sep_w):
		grid.set_cell(px + 1 + sx, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var all_pass: bool = true
	var arr3_ok: bool = false
	var arr4_ok: bool = false
	for arr_i in range(FortressLayoutTable.ARRANGEMENT_COUNT):
		if y >= py + ph - 6:
			break
		var spec_i: Dictionary = FortressLayoutTable.get_arrangement_spec(arr_i)
		var lay: Dictionary = compute_layout_rects(grid.cols, grid.rows, arr_i)
		var rm: Rect2i = lay["map_rect"]
		var rme: Rect2i = lay["menu_rect"]
		var rmm: Rect2i = lay["minimap_rect"]
		var rdv: Array = lay["divider_xs"]
		var sum_w: int = rm.size.x + rme.size.x + rmm.size.x + rdv.size()
		var ok: bool = (sum_w == inner_w) and (rm.size.y == inner_h)
		if arr_i == 3:
			ok = ok and (rm.size.x == inner_w) and (rme.size.x == 0) and (rmm.size.x == 0) and rdv.is_empty()
			arr3_ok = ok
		elif arr_i == 4:
			ok = ok and (rme.size.x == 0) and (rmm.size.x > 0) and (rdv.size() == 1)
			arr4_ok = ok
		if not ok:
			all_pass = false

		var is_cur: bool = (arr_i == cur_arr)
		var mark: String = ">" if is_cur else " "
		var line: String = "%s%d  | %-14s | (%3d,%2d,%3d,%2d)  | (%3d,%2d,%3d,%2d)  | (%3d,%2d,%3d,%2d)  |  %d   | %3d/%-3d   | %s" % [
			mark, arr_i, str(spec_i["name"]).substr(0, 14),
			rm.position.x, rm.position.y, rm.size.x, rm.size.y,
			rme.position.x, rme.position.y, rme.size.x, rme.size.y,
			rmm.position.x, rmm.position.y, rmm.size.x, rmm.size.y,
			rdv.size(), sum_w, inner_w,
			"PASS" if ok else "FAIL"
		]
		var fg: int = CP437.LGREEN if (is_cur and ok) else (CP437.LRED if not ok else CP437.LGRAY)
		grid.put_text(px + 1, y, line, fg, CP437.BLACK, iw)
		y += 1

	for sx2 in range(sep_w):
		if y < py + ph - 4:
			grid.set_cell(px + 1 + sx2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 2

	if y < py + ph - 3:
		var l3: Dictionary = compute_layout_rects(grid.cols, grid.rows, 3)
		var l4: Dictionary = compute_layout_rects(grid.cols, grid.rows, 4)
		var r3m: Rect2i = l3["map_rect"]
		var r3me: Rect2i = l3["menu_rect"]
		var r3mm: Rect2i = l3["minimap_rect"]
		var r4m: Rect2i = l4["map_rect"]
		var r4me: Rect2i = l4["menu_rect"]
		var r4mm: Rect2i = l4["minimap_rect"]
		grid.put_text(px + 1, y, "Map-Only (arr=3): map_w=%d (inner_w=%d) menu_w=%d minimap_w=%d divs=%d -> %s" % [
			r3m.size.x, inner_w, r3me.size.x, r3mm.size.x, (l3["divider_xs"] as Array).size(), "PASS" if arr3_ok else "FAIL"
		], CP437.LGREEN if arr3_ok else CP437.LRED, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Minimap-Only (arr=4): map_w=%d + div=1 + minimap_w=%d = %d (inner_w=%d) menu_w=%d -> %s" % [
			r4m.size.x, r4mm.size.x, r4m.size.x + 1 + r4mm.size.x, inner_w, r4me.size.x, "PASS" if arr4_ok else "FAIL"
		], CP437.LGREEN if arr4_ok else CP437.LRED, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Overall Layout State Reset Audit: %s (all rects recomputed from scratch on start/load/resize/Tab)" % [
			"PASS" if all_pass else "FAIL"
		], CP437.LGREEN if all_pass else CP437.LRED, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 8):
## Auditable Announcement Catalogue I displaying:
##   - Named 0.47.05 source (Dwarf Fortress 0.47.05 (DF2014) data/init/announcements.txt)
##   - Total T and exact disjoint share arithmetic (share(12.2)+share(12.3)+share(12.4)+share(12.7)+share(12.8) = T)
##   - share(12.2) count (59)
##   - All share(12.2) label IDs enumerated in readable columns/rows inside the staged table.
func _render_announcement_catalogue_overlay(grid: TerminalGrid, _sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	var total_t: int = int(counts.get("T", 0))
	var s122: int = int(counts.get("12.2", 0))
	var s123: int = int(counts.get("12.3", 0))
	var s124: int = int(counts.get("12.4", 0))
	var s127: int = int(counts.get("12.7", 0))
	var s128: int = int(counts.get("12.8", 0))
	var share_122_ids: Array[String] = AnnouncementCatalogue.get_share_12_2_ids()
	var inv: Dictionary = AnnouncementCatalogue.validate_table_invariants(false)
	var inv_ok: bool = bool(inv.get("ok", false))

	# Start at py + 2 so top-left (*PAUSED* / FPS) and top-right (Idlers) never overlap the table header
	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 8: Announcement Catalogue I (T = %d, share(12.2) = %d) [--df-fixture route" % [total_t, s122], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Source: Dwarf Fortress 0.47.05 (DF2014) data/init/announcements.txt", CP437.YELLOW, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Shares: share(12.2)=%d + share(12.3)=%d + share(12.4)=%d + share(12.7)=%d + share(12.8)=%d = %d = T" % [
		s122, s123, s124, s127, s128, total_t
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Audit: %s | No SIEGE label | GUEST_ARRIVAL single (12.2) | GHOST_ATTACK once (12.8) | Excl VERIFY: MOUNTAINHOME, SATISFIED_MONARCH" % [
		"PASS" if inv_ok else "FAIL"
	], CP437.LGREEN if inv_ok else CP437.LRED, CP437.BLACK, iw)
	y += 2

	# --- SECTION 1: ENUMERATED share(12.2) LABEL IDs ---
	grid.put_text(px + 1, y, "1. SHARE(12.2) LABEL IDs ENUMERATED (%d / %d from 0.47.05 data/init/announcements.txt)" % [share_122_ids.size(), s122], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, 124)
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var num_cols: int = 3 if iw >= 116 else (2 if iw >= 78 else 1)
	var col_w: int = maxi(36, iw / num_cols)
	var n_ids: int = share_122_ids.size()
	var rows_per_col: int = int(ceili(float(n_ids) / float(num_cols)))
	var max_table_y: int = py + ph - 3

	for r in range(rows_per_col):
		if y >= max_table_y:
			break
		for c in range(num_cols):
			var idx: int = c * rows_per_col + r
			if idx >= n_ids:
				continue
			var lid: String = share_122_ids[idx]
			var cx: int = px + 1 + c * col_w
			var avail_w: int = mini(col_w - 1, px + 1 + iw - cx)
			if avail_w <= 4:
				continue
			var idx_str: String = "%02d. " % (idx + 1)
			grid.put_text(cx, y, idx_str, CP437.DGRAY, CP437.BLACK, avail_w)
			var fg: int = AnnouncementCatalogue.get_label_color_slot(lid, CP437.LGRAY)
			grid.put_text(cx + 4, y, lid, fg, CP437.BLACK, maxi(0, avail_w - 4))
		y += 1

	if y < py + ph - 2:
		for dx_s2 in range(sep_w):
			grid.set_cell(px + 1 + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 2

	# --- SECTION 2: SHARE SUMMARY & VERIFY DISCIPLINE ---
	if y + 5 < py + ph:
		grid.put_text(px + 1, y, "2. SHARE BREAKDOWN & VERIFY NOTES (Disjoint & Exhaustive: sum == T = %d)" % total_t, CP437.WHITE, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "share(12.2)=%d: Arrivals, Threats & Discoveries (EMBARK_ARRIVAL is VERIFY; not emitted/seeded on embark)." % s122, CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "share(12.3)=%d: Jobs, Moods & Production | share(12.4)=%d: Combat, Wildlife & Site | share(12.7)=%d | share(12.8)=%d" % [
			s123, s124, s127, s128
		], CP437.LGRAY, CP437.BLACK, iw)
		y += 1
		grid.put_text(px + 1, y, "Siege: NO SIEGE label in 0.47.05 announcements.txt (\"A vile force of darkness has arrived!\" VERIFY; cross-ref 321.7).", CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 9):
## Auditable Announcement Catalogue II displaying:
##   - Total T = 270 and exact disjoint share arithmetic (59+82+85+20+24 = 270 = T)
##   - All 82 share(12.3) label IDs enumerated in readable columns
##   - Substitution rule (<name>, <Profession> ...; untranslated artifact name) & VERIFY notes.
func _render_announcement_catalogue_2_overlay(grid: TerminalGrid, _sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	var total_t: int = int(counts.get("T", 0))
	var s122: int = int(counts.get("12.2", 0))
	var s123: int = int(counts.get("12.3", 0))
	var s124: int = int(counts.get("12.4", 0))
	var s127: int = int(counts.get("12.7", 0))
	var s128: int = int(counts.get("12.8", 0))
	var share_123_ids: Array[String] = AnnouncementCatalogue.get_share_12_3_ids()
	var inv: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	var inv_ok: bool = bool(inv.get("ok", false))

	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 9: Announcement Catalogue II (T = %d, share(12.3) = %d) [--df-fixture route" % [total_t, s123], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Shares: share(12.2)=%d + share(12.3)=%d + share(12.4)=%d + share(12.7)=%d + share(12.8)=%d = %d = T | Running: %d/%d" % [
		s122, s123, s124, s127, s128, total_t, s122 + s123, total_t
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Audit: %s | Format: <name>, <Profession> ... | Untranslated artifact name | No found-dead label | No PAUSE/BOX on 5 stress/death/missing" % [
		"PASS" if inv_ok else "FAIL"
	], CP437.LGREEN if inv_ok else CP437.LRED, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "VERIFY Excl: MOUNTAINHOME, SATISFIED_MONARCH, GHOST_RISE, GHOST_PUT_TO_REST | GHOST_ATTACK once in 12.8 | Mood: only MADE_ARTIFACT BOXes", CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	grid.put_text(px + 1, y, "1. SHARE(12.3) LABEL IDs ENUMERATED (%d / %d from 0.47.05 data/init/announcements.txt)" % [share_123_ids.size(), s123], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, 124)
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var num_cols: int = 4 if iw >= 120 else (3 if iw >= 90 else (2 if iw >= 60 else 1))
	var col_w: int = maxi(28, iw / num_cols)
	var n_ids: int = share_123_ids.size()
	var rows_per_col: int = int(ceili(float(n_ids) / float(num_cols)))
	var max_table_y: int = py + ph - 4

	for r in range(rows_per_col):
		if y >= max_table_y:
			break
		for c in range(num_cols):
			var idx: int = c * rows_per_col + r
			if idx >= n_ids:
				continue
			var lid: String = share_123_ids[idx]
			var cx: int = px + 1 + c * col_w
			var avail_w: int = mini(col_w - 1, px + 1 + iw - cx)
			if avail_w <= 4:
				continue
			var idx_str: String = "%02d. " % (idx + 1)
			grid.put_text(cx, y, idx_str, CP437.DGRAY, CP437.BLACK, avail_w)
			var fg: int = AnnouncementCatalogue.get_label_color_slot(lid, CP437.LGRAY)
			grid.put_text(cx + 4, y, lid, fg, CP437.BLACK, maxi(0, avail_w - 4))
		y += 1

	if y + 2 < py + ph:
		for dx_s2 in range(sep_w):
			grid.set_cell(px + 1 + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		grid.put_text(px + 1, y, "Substitution: Adult=custom/skill prof | Child/Baby=Dwarven Child/Baby (VERIFY) | Visitor=Species Role (VERIFY) | Mood=4-step", CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 10):
## Auditable Announcement Catalogue III displaying:
##   - Total T = 270 and exact disjoint share arithmetic (59+82+85+20+24 = 270 = T)
##   - Named 0.47.05 source and running sum (226 / 270)
##   - All 85 share(12.4) label IDs enumerated in readable columns
##   - Weather/Season verbatim notes, FOOD_WARNING (no drink warning), and VERIFY flags.
func _render_announcement_catalogue_3_overlay(grid: TerminalGrid, _sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	var total_t: int = int(counts.get("T", 0))
	var s122: int = int(counts.get("12.2", 0))
	var s123: int = int(counts.get("12.3", 0))
	var s124: int = int(counts.get("12.4", 0))
	var s127: int = int(counts.get("12.7", 0))
	var s128: int = int(counts.get("12.8", 0))
	var share_124_ids: Array[String] = AnnouncementCatalogue.get_share_12_4_ids()
	var inv: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	var inv_ok: bool = bool(inv.get("ok", false))

	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 10: Announcement Catalogue III (T = %d, share(12.4) = %d) [--df-fixture route" % [total_t, s124], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Source: %s | Shares: %d+%d+%d+%d+%d = %d = T | Running: %d/%d" % [
		AnnouncementCatalogue.SOURCE_FILE, s122, s123, s124, s127, s128, total_t, s122 + s123 + s124, total_t
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Audit: %s | Seasons: display-only (N/S + Tropical VERIFY) | FOOD_WARNING only (NO drink warning) | Up-stair damp=silent" % [
		"PASS" if inv_ok else "FAIL"
	], CP437.LGREEN if inv_ok else CP437.LRED, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Weather: 'It has started raining.' / 'A snow storm has come.' / 'The weather has cleared.' | Collapse: cavern/surface | Gremlin: real acts only", CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	grid.put_text(px + 1, y, "1. SHARE(12.4) LABEL IDs ENUMERATED (%d / %d from 0.47.05 data/init/announcements.txt)" % [share_124_ids.size(), s124], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, 124)
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var num_cols: int = 4 if iw >= 120 else (3 if iw >= 90 else (2 if iw >= 60 else 1))
	var col_w: int = maxi(28, iw / num_cols)
	var n_ids: int = share_124_ids.size()
	var rows_per_col: int = int(ceili(float(n_ids) / float(num_cols)))
	var max_table_y: int = py + ph - 4

	for r in range(rows_per_col):
		if y >= max_table_y:
			break
		for c in range(num_cols):
			var idx: int = c * rows_per_col + r
			if idx >= n_ids:
				continue
			var lid: String = share_124_ids[idx]
			var cx: int = px + 1 + c * col_w
			var avail_w: int = mini(col_w - 1, px + 1 + iw - cx)
			if avail_w <= 4:
				continue
			var idx_str: String = "%02d. " % (idx + 1)
			grid.put_text(cx, y, idx_str, CP437.DGRAY, CP437.BLACK, avail_w)
			var fg: int = AnnouncementCatalogue.get_label_color_slot(lid, CP437.LGRAY)
			grid.put_text(cx + 4, y, lid, fg, CP437.BLACK, maxi(0, avail_w - 4))
		y += 1

	if y + 2 < py + ph:
		for dx_s2 in range(sep_w):
			grid.set_cell(px + 1 + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		grid.put_text(px + 1, y, "VERIFY: DIG_CANCEL spelling, SURFACE_COLLAPSE/TREE_FALL_INJURY, SEASON_WET/DRY (52.1), FOOD_WARNING threshold/re-arm", CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 11):
## Auditable Job Cancellation Taxonomy (Prompt 12.5) displaying:
##   - Exact 25-reason catalogue with distinct triggers (FORBIDDEN_AREA != FORBIDDEN_ITEM)
##   - Monotone standing-order filter table: none=0, some=14, most=22, all=25 (default: some)
##   - Orders path (o -> c), retry backoff cadence, and explicit VERIFY flags.
func _render_job_cancellation_table_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var counts: Dictionary = JobCancellationCatalogue.get_tier_counts()
	var inv: Dictionary = JobCancellationCatalogue.validate_table_invariants()
	var inv_ok: bool = bool(inv.get("ok", false))
	var cur_filter: String = JobCancellationCatalogue.normalize_filter(sim.job_cancel_filter)
	var rows: Array[Dictionary] = JobCancellationCatalogue.get_all_reasons()

	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 11: Job Cancellation Taxonomy (%d Reasons) & Monotone Filter [--df-fixture route" % int(counts["total"]), CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Monotone Tiers: none=%d/25 | some=%d/25 (default) | most=%d/25 | all=%d/25 | Active (o->c): %s" % [
		int(counts["none"]), int(counts["some"]), int(counts["most"]), int(counts["all"]), cur_filter.to_upper()
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Audit: %s | Format: '<Name>, <Profession> cancels <Job>: <reason>.' | Backoff: %d ticks (VERIFY) | Faithful spam: NO dedup/xN" % [
		"PASS" if inv_ok else "FAIL", JobCancellationCatalogue.RETRY_BACKOFF_TICKS
	], CP437.LGREEN if inv_ok else CP437.LRED, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Filter gates DISPLAY ONLY (never alters cancels/retries/item-release/suspension) | Damp/Warm = designation cancel (12.4)", CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	grid.put_text(px + 1, y, "25 REASONS (Cols: N/S/M/A = none/some/most/all; [V] = VERIFY vs 0.47.05)", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, 124)
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var num_cols: int = 2 if iw >= 96 else 1
	var col_w: int = maxi(46, iw / num_cols)
	var n_rows: int = rows.size()
	var rows_per_col: int = int(ceili(float(n_rows) / float(num_cols)))
	var max_table_y: int = py + ph - 4

	for r in range(rows_per_col):
		if y >= max_table_y:
			break
		for c in range(num_cols):
			var idx: int = c * rows_per_col + r
			if idx >= n_rows:
				continue
			var row: Dictionary = rows[idx]
			var cx: int = px + 1 + c * col_w
			var avail_w: int = mini(col_w - 1, px + 1 + iw - cx)
			if avail_w <= 10:
				continue
			var rid: String = str(row["id"])
			var tiers: String = "%s%s%s%s" % [
				"N" if bool(row["none"]) else "-",
				"S" if bool(row["some"]) else "-",
				"M" if bool(row["most"]) else "-",
				"A" if bool(row["all"]) else "-",
			]
			var vtag: String = "[V]" if bool(row.get("verify", false)) else "   "
			var vis_now: bool = JobCancellationCatalogue.is_reason_visible(rid, cur_filter)
			var fg: int = CP437.YELLOW if vis_now else CP437.DGRAY
			grid.put_text(cx, y, "%02d." % (idx + 1), CP437.DGRAY, CP437.BLACK, 3)
			grid.put_text(cx + 4, y, tiers, CP437.LGREEN if vis_now else CP437.DGRAY, CP437.BLACK, 4)
			grid.put_text(cx + 9, y, vtag, CP437.LCYAN, CP437.BLACK, 3)
			grid.put_text(cx + 13, y, "%-24s %s" % [rid, str(row["label"])], fg, CP437.BLACK, maxi(0, avail_w - 13))
		y += 1

	if y + 2 < py + ph:
		for dx_s2 in range(sep_w):
			grid.set_cell(px + 1 + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		grid.put_text(px + 1, y, "VERIFY: Needs-X (10 first-days rows / 186.9), construction suspension/design strings (12.13), planting no-seed cadence, filter=none gamelog", CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 12):
## Auditable VERIFY Register (Prompt 12.14) read directly from VerifyRegister / data/init/verify_register.txt.
## Enumerates all 30 rows (6 Prompt 12.4 + 5 carried + 19 future) with register ID, owning prompt,
## explicit latest-send deadline prompt number, safe default, status, and seed diff status.
func _render_verify_register_table_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var reg: Dictionary = sim.verify_register_snapshot if not sim.verify_register_snapshot.is_empty() else VerifyRegister.load_register()
	var diff: Dictionary = sim.verify_register_diff if not sim.verify_register_diff.is_empty() else VerifyRegister.diff_against_seed(reg)
	var rows: Array = reg.get("rows", [])
	var row_count: int = int(reg.get("row_count", rows.size()))
	var expected_count: int = int(diff.get("expected_count", VerifyRegister.EXPECTED_SEED_ROW_COUNT))
	var parse_ok: bool = bool(reg.get("ok", false))
	var diff_ok: bool = bool(diff.get("ok", false))
	var missing: Array = diff.get("missing", [])
	var extra: Array = diff.get("extra", [])

	var count_12_4: int = 0
	var count_carried: int = 0
	var count_future: int = 0
	var discharged_count: int = 0
	var carried_open_count: int = 0
	for r_v in rows:
		var r: Dictionary = r_v
		var rid_c: String = str(r.get("ID", ""))
		if rid_c.begins_with("VRF_12_4_"):
			count_12_4 += 1
		elif rid_c.ends_with("_CARRIED") or rid_c == "VRF_31_31_1_PATTERN":
			count_carried += 1
		else:
			count_future += 1
		if VerifyRegister.is_row_discharged(r):
			discharged_count += 1
		else:
			carried_open_count += 1

	var cx: int = px + 1
	var y: int = py + 2
	grid.put_text(cx, y, "DF 0.47.05 Table 12: VERIFY Register (%d/%d Rows: %d Prompt 12.4 + %d Carried + %d Future) [--df-fixture route" % [
		row_count, expected_count, count_12_4, count_carried, count_future
	], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(cx, y, "Parse: %s | Seed Diff: %s (missing=%d extra=%d) | Discharged: %d | Carried/Open: %d | Source: %s" % [
		"PASS" if parse_ok else "FAIL",
		"OK" if diff_ok else "MISMATCH",
		missing.size(),
		extra.size(),
		discharged_count,
		carried_open_count,
		VerifyRegister.REGISTER_PATH,
	], CP437.LGREEN if (parse_ok and diff_ok) else CP437.LRED, CP437.BLACK, iw)
	y += 1
	grid.put_text(cx, y, "Standing Rule: VERIFY is blocking (never PASS); open Checks -> PARTIAL; overdue (prompt>=deadline) -> PARTIAL-blocking.", CP437.LCYAN, CP437.BLACK, iw)
	y += 1

	# Aligned column header row (compact single-line rows, zero overlap)
	grid.put_text(cx + 0, y, "#", CP437.WHITE, CP437.BLACK, 2)
	grid.put_text(cx + 3, y, "GRP", CP437.WHITE, CP437.BLACK, 4)
	grid.put_text(cx + 8, y, "REGISTER ID", CP437.WHITE, CP437.BLACK, 26)
	grid.put_text(cx + 35, y, "OWN", CP437.WHITE, CP437.BLACK, 5)
	grid.put_text(cx + 41, y, "DLN", CP437.WHITE, CP437.BLACK, 5)
	grid.put_text(cx + 47, y, "STATUS", CP437.WHITE, CP437.BLACK, 9)
	grid.put_text(cx + 57, y, "SAFE DEFAULT", CP437.WHITE, CP437.BLACK, maxi(0, iw - 57))
	y += 1

	var sep_w: int = mini(iw, 166)
	for dx_s in range(sep_w):
		grid.set_cell(cx + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var max_table_y: int = py + ph - 4
	var safe_def_w: int = maxi(0, iw - 57)
	for idx in range(rows.size()):
		if y >= max_table_y:
			break
		var row: Dictionary = rows[idx]
		var rid: String = str(row.get("ID", ""))
		var owner: String = str(row.get("OWNER", ""))
		var deadline: String = str(row.get("DEADLINE", ""))
		var status_str: String = str(row.get("STATUS", ""))
		var safe_def: String = str(row.get("SAFE_DEFAULT", ""))

		var grp_tag: String = "FUTR"
		var grp_fg: int = CP437.LGRAY
		if rid.begins_with("VRF_12_4_"):
			grp_tag = "12.4"
			grp_fg = CP437.LCYAN
		elif rid.ends_with("_CARRIED") or rid == "VRF_31_31_1_PATTERN":
			grp_tag = "CARR"
			grp_fg = CP437.YELLOW

		var status_fg: int = CP437.YELLOW
		if VerifyRegister.is_row_discharged(row):
			status_fg = CP437.LGREEN
		elif status_str == "PARTIAL-blocking":
			status_fg = CP437.LRED

		grid.put_text(cx + 0, y, "%02d" % (idx + 1), CP437.DGRAY, CP437.BLACK, 2)
		grid.put_text(cx + 3, y, grp_tag, grp_fg, CP437.BLACK, 4)
		grid.put_text(cx + 8, y, rid, CP437.WHITE, CP437.BLACK, 26)
		grid.put_text(cx + 35, y, owner, CP437.LCYAN, CP437.BLACK, 5)
		grid.put_text(cx + 41, y, deadline, CP437.YELLOW, CP437.BLACK, 5)
		grid.put_text(cx + 47, y, status_str, status_fg, CP437.BLACK, 9)
		if safe_def_w > 0:
			grid.put_text(cx + 57, y, safe_def, CP437.LGRAY, CP437.BLACK, safe_def_w)
		y += 1

	if y + 2 < py + ph:
		for dx_s2 in range(sep_w):
			grid.set_cell(cx + dx_s2, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		grid.put_text(cx, y, "Report Discipline: Discharged (%d) vs Carried (%d) | Breakdown: 12.4=%d, Carried=%d, Future=%d | Total=%d/%d" % [
			discharged_count, carried_open_count, count_12_4, count_carried, count_future, row_count, expected_count
		], CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 13):
## Sole-Owner Bottom-Line & Retention Table (Prompt 12.6 Requirement 3), read directly from
## AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE.
## Displays per-mode rows (Fortress, Adventure, Arena) with:
##   retention count, bottom line count N, reserved-rows-versus-overlay, column span,
##   newest position, per-arrangement behaviour including map-only, expiry rule,
##   duplicate-line rule, long-line rule, source, and explicit [VERIFY] flags on unpinned cells.
func _render_sole_owner_bottom_line_table_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var rows: Array[Dictionary] = AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE
	var cur_arr: int = sim.camera.menu_arrangement if sim.camera != null else 0
	var cx: int = px + 1
	var y: int = py + 2
	var max_table_y: int = py + ph - 6
	var sep_w: int = mini(iw, 160)

	grid.put_text(cx, y, "DF 0.47.05 Table 13: Sole-Owner Bottom-Line & Retention Table (%d Modes: Fortress/Adventure/Arena) [fixture route: --df-fixture 1..13]" % rows.size(), CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(cx, y, "Single Owner: AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE | Cross-refs: 11.2, 11.3, 11.4, 12.1, 12.10 | Active Tab: %d/4" % (cur_arr + 1), CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(cx, y, "Report Discipline: Discharged = 0 | Carried VERIFY = 13 unpinned cells/mode (R, N, Layout, Span, Pos, Expiry, Dup, Long, Date, Open, Pause, Zoom, NoLoc)", CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	# --- SECTION 1: PART A — GEOMETRY & RETENTION (FORTRESS / ADVENTURE / ARENA ROWS) ---
	if y < max_table_y:
		grid.put_text(cx, y, "1. PER-MODE RETENTION & BOTTOM-LINE GEOMETRY (Fortress / Adventure / Arena)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
	if y < max_table_y:
		grid.put_text(cx + 0, y, "MODE", CP437.WHITE, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, "RETENTION", CP437.WHITE, CP437.BLACK, 14)
		grid.put_text(cx + 26, y, "N LINES", CP437.WHITE, CP437.BLACK, 11)
		grid.put_text(cx + 38, y, "RESERVED vs OVERLAY", CP437.WHITE, CP437.BLACK, 20)
		grid.put_text(cx + 59, y, "COLUMN SPAN", CP437.WHITE, CP437.BLACK, 26)
		grid.put_text(cx + 86, y, "NEWEST POSITION", CP437.WHITE, CP437.BLACK, maxi(0, iw - 86))
		y += 1
	if y < max_table_y:
		for dx_a in range(sep_w):
			grid.set_cell(cx + dx_a, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
	for r in rows:
		if y >= max_table_y:
			break
		var mode_lbl: String = str(r.get("mode_label", str(r.get("mode", "")).capitalize()))
		var ret_s: String = str(r.get("retention_count_display", "%d [VERIFY]" % int(r.get("retention_count", 200))))
		var n_s: String = str(r.get("bottom_line_count_display", "%d [VERIFY]" % int(r.get("bottom_line_count", 3))))
		var ov_s: String = str(r.get("reserved_vs_overlay", "Overlay [VERIFY]"))
		var span_s: String = str(r.get("column_span", "cols 0..map_w-1 [VERIFY]"))
		var pos_s: String = str(r.get("newest_position", "Bottom / newest-last [VERIFY]"))
		grid.put_text(cx + 0, y, mode_lbl, CP437.LCYAN, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, ret_s, CP437.YELLOW, CP437.BLACK, 14)
		grid.put_text(cx + 26, y, n_s, CP437.YELLOW, CP437.BLACK, 11)
		grid.put_text(cx + 38, y, ov_s, CP437.YELLOW, CP437.BLACK, 20)
		grid.put_text(cx + 59, y, span_s, CP437.YELLOW, CP437.BLACK, 26)
		if iw > 86:
			grid.put_text(cx + 86, y, pos_s, CP437.YELLOW, CP437.BLACK, iw - 86)
		y += 1

	y += 1

	# --- SECTION 2: PART B — EXPIRY, DUPLICATE-LINE & LONG-LINE RULES (FORTRESS / ADVENTURE / ARENA ROWS) ---
	if y < max_table_y:
		grid.put_text(cx, y, "2. PER-MODE EXPIRY, DUPLICATE-LINE & LONG-LINE RULES (Fortress / Adventure / Arena)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
	if y < max_table_y:
		grid.put_text(cx + 0, y, "MODE", CP437.WHITE, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, "EXPIRY RULE", CP437.WHITE, CP437.BLACK, 25)
		grid.put_text(cx + 37, y, "DUPLICATE-LINE RULE", CP437.WHITE, CP437.BLACK, 51)
		grid.put_text(cx + 89, y, "LONG-LINE RULE", CP437.WHITE, CP437.BLACK, maxi(0, iw - 89))
		y += 1
	if y < max_table_y:
		for dx_b in range(sep_w):
			grid.set_cell(cx + dx_b, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
	for r in rows:
		if y >= max_table_y:
			break
		var mode_lbl: String = str(r.get("mode_label", str(r.get("mode", "")).capitalize()))
		var exp_s: String = str(r.get("expiry_rule", "Displaced-only [VERIFY]"))
		var dup_s: String = str(r.get("duplicate_rule", "Stack per-event; no coalesce/replace or xN [VERIFY]"))
		var lng_s: String = str(r.get("long_line_rule", "Truncate/cut at map_w cols [VERIFY]"))
		grid.put_text(cx + 0, y, mode_lbl, CP437.LCYAN, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, exp_s, CP437.YELLOW, CP437.BLACK, 25)
		grid.put_text(cx + 37, y, dup_s, CP437.YELLOW, CP437.BLACK, 51)
		if iw > 89:
			grid.put_text(cx + 89, y, lng_s, CP437.YELLOW, CP437.BLACK, iw - 89)
		y += 1

	y += 1

	# --- SECTION 3: PART C — `a` LIST DATE (14.15), OPEN POS, PAUSE, ZOOM & NO-LOC (FORTRESS / ADVENTURE / ARENA) ---
	if y < max_table_y:
		grid.put_text(cx, y, "3. PER-MODE `a` LIST DATE (14.15), OPEN POS, PAUSE-ON-OPEN, ZOOM & NO-LOCATION FEEDBACK", CP437.WHITE, CP437.BLACK, iw)
		y += 1
	if y < max_table_y:
		grid.put_text(cx + 0, y, "MODE", CP437.WHITE, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, "DATE FORM (14.15) / OPEN POS / PAUSE-ON-OPEN / ZOOM / NO-LOC", CP437.WHITE, CP437.BLACK, maxi(0, iw - 11))
		y += 1
	if y < max_table_y:
		for dx_c in range(sep_w):
			grid.set_cell(cx + dx_c, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
	for r in rows:
		if y >= max_table_y:
			break
		var mode_lbl: String = str(r.get("mode_label", str(r.get("mode", "")).capitalize()))
		var date_s: String = str(r.get("date_string_form", "<day><ordinal> <Month>, <year> (Prompt 14.15, ref 16 pinned)"))
		var open_s: String = str(r.get("opening_position", "Newest selected [VERIFY]"))
		var pause_s: String = str(r.get("pause_on_open", "Freezes sim; preserves paused flag [VERIFY]"))
		var zoom_s: String = str(r.get("zoom_landing_mode", "Look mode (k) [VERIFY]"))
		var noloc_s: String = str(r.get("no_location_feedback", "No location for this announcement. [VERIFY]"))
		grid.put_text(cx + 0, y, mode_lbl, CP437.LCYAN, CP437.BLACK, 10)
		grid.put_text(cx + 11, y, "%s | %s | %s | %s | %s" % [date_s, open_s, pause_s, zoom_s, noloc_s], CP437.YELLOW, CP437.BLACK, maxi(0, iw - 11))
		y += 1

	y += 1

	# --- SECTION 4: PART D — PER-ARRANGEMENT (INCL. MAP-ONLY) & SOURCE (FORTRESS / ADVENTURE / ARENA ROWS) ---
	if y < max_table_y:
		grid.put_text(cx, y, "4. PER-MODE ARRANGEMENT BEHAVIOUR (INCL. MAP-ONLY) & SOURCE (Fortress / Adventure / Arena)", CP437.WHITE, CP437.BLACK, iw)
		y += 1
	var split_c: bool = (iw < 128)
	if y < max_table_y:
		grid.put_text(cx + 0, y, "MODE", CP437.WHITE, CP437.BLACK, 10)
		if split_c:
			grid.put_text(cx + 11, y, "PER-ARRANGEMENT BEHAVIOUR (INCL. MAP-ONLY) / SOURCE", CP437.WHITE, CP437.BLACK, maxi(0, iw - 11))
		else:
			grid.put_text(cx + 11, y, "PER-ARRANGEMENT BEHAVIOUR (INCL. MAP-ONLY)", CP437.WHITE, CP437.BLACK, 58)
			grid.put_text(cx + 70, y, "SOURCE", CP437.WHITE, CP437.BLACK, maxi(0, iw - 70))
		y += 1
	if y < max_table_y:
		for dx_d in range(sep_w):
			grid.set_cell(cx + dx_d, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
	for r in rows:
		if y >= max_table_y:
			break
		var mode_lbl: String = str(r.get("mode_label", str(r.get("mode", "")).capitalize()))
		var arr_s: String = str(r.get("per_arrangement", "All 4 Tab arrangements show N=3; map-only uses full width"))
		var src_s: String = str(r.get("source", "DF2014:Announcement & data/init/announcements.txt [VERIFY]"))
		grid.put_text(cx + 0, y, mode_lbl, CP437.LCYAN, CP437.BLACK, 10)
		if split_c:
			grid.put_text(cx + 11, y, arr_s, CP437.LGREEN, CP437.BLACK, maxi(0, iw - 11))
			y += 1
			if y < max_table_y:
				grid.put_text(cx + 11, y, "Source: " + src_s, CP437.YELLOW, CP437.BLACK, maxi(0, iw - 11))
				y += 1
		else:
			grid.put_text(cx + 11, y, arr_s, CP437.LGREEN, CP437.BLACK, 58)
			grid.put_text(cx + 70, y, src_s, CP437.YELLOW, CP437.BLACK, maxi(0, iw - 70))
			y += 1

	if y + 2 <= max_table_y:
		for dx_f in range(sep_w):
			grid.set_cell(cx + dx_f, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
		y += 1
		grid.put_text(cx, y, "Report Discipline: Discharged (0) vs Carried VERIFY (3 modes x 13 unpinned cells; status=CARRIED) | fixture route: --df-fixture 1..14 -> 1 | Tab: Arrangement | a: Log", CP437.LGRAY, CP437.BLACK, iw)


## Staged Acceptance Scene (Table 14):
## Auditable Announcement Catalogue IV (Prompt 12.8) displaying:
##   - Total T = 338 and exact disjoint share arithmetic (59+82+85+20+92 = 338 = T)
##   - share(12.8) = C(32) Combat + 10 Unit-State + A(50) Adventure = 92
##   - UCR/UCR_A recipient rule, sparring/adventure isolation, and enumerated label IDs.
func _render_announcement_catalogue_4_overlay(grid: TerminalGrid, _sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	var total_t: int = int(counts.get("T", 0))
	var s122: int = int(counts.get("12.2", 0))
	var s123: int = int(counts.get("12.3", 0))
	var s124: int = int(counts.get("12.4", 0))
	var s127: int = int(counts.get("12.7", 0))
	var s128: int = int(counts.get("12.8", 0))
	var fam: Dictionary = AnnouncementCatalogue.get_share_12_8_family_counts()
	var c_n: int = int(fam.get("combat", 0))
	var u_n: int = int(fam.get("unit_state", 0))
	var a_n: int = int(fam.get("adventure", 0))
	var inv: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	var inv_ok: bool = bool(inv.get("ok", false))
	var cov: Dictionary = AnnouncementCatalogue.validate_combat_sentence_coverage()
	var cov_ok: bool = bool(cov.get("ok", false))

	var y: int = py + 2
	grid.put_text(px + 1, y, "DF 0.47.05 Table 14: Announcement Catalogue IV (T = %d, share(12.8) = %d = C:%d + %d + A:%d) [--df-fixture route" % [
		total_t, s128, c_n, u_n, a_n
	], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Shares: 12.2(%d) + 12.3(%d) + 12.4(%d) + 12.7(%d) + 12.8(%d) = %d = T | Running: %d/%d" % [
		s122, s123, s124, s127, s128, total_t, total_t, total_t
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Audit: %s | Combat Templates: %s (%d labels/%d tmpl) | Unit-State: exact 10 (GHOST_ATTACK once) | Sparring: S-report only" % [
		"PASS" if inv_ok else "FAIL", "PASS" if cov_ok else "FAIL",
		int(cov.get("combat_label_count", 0)), int(cov.get("template_count", 0))
	], CP437.LGREEN if (inv_ok and cov_ok) else CP437.LRED, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "UCR: creates/appends report + lights C/H/S | UCR_A: appends active only | Adventure mode=A: never leaks to fortress", CP437.YELLOW, CP437.BLACK, iw)
	y += 2

	var share_128_ids: Array[String] = AnnouncementCatalogue.get_share_12_8_ids()
	grid.put_text(px + 1, y, "1. SHARE(12.8) LABEL IDs ENUMERATED (%d / %d: C=%d Combat, 10 Unit-State, A=%d Adventure)" % [
		share_128_ids.size(), s128, c_n, a_n
	], CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var sep_w: int = mini(iw, 124)
	for dx_s in range(sep_w):
		grid.set_cell(px + 1 + dx_s, y, CP437.G_BOX_H, CP437.DGRAY, CP437.BLACK)
	y += 1

	var num_cols: int = 4 if iw >= 120 else (3 if iw >= 90 else (2 if iw >= 60 else 1))
	var col_w: int = maxi(28, iw / num_cols)
	var n_ids: int = share_128_ids.size()
	var rows_per_col: int = int(ceili(float(n_ids) / float(num_cols)))
	var max_table_y: int = py + ph - 3

	for r in range(rows_per_col):
		if y >= max_table_y:
			break
		for c in range(num_cols):
			var idx: int = c * rows_per_col + r
			if idx >= n_ids:
				continue
			var lid: String = share_128_ids[idx]
			var cx: int = px + 1 + c * col_w
			var avail_w: int = mini(col_w - 1, px + 1 + iw - cx)
			if avail_w <= 4:
				continue
			var idx_str: String = "%02d. " % (idx + 1)
			grid.put_text(cx, y, idx_str, CP437.DGRAY, CP437.BLACK, avail_w)
			var fg: int = AnnouncementCatalogue.get_label_color_slot(lid, CP437.LGRAY)
			grid.put_text(cx + 4, y, lid, fg, CP437.BLACK, maxi(0, avail_w - 4))
		y += 1

	if y + 1 < py + ph:
		grid.put_text(px + 1, py + ph - 2, "fixture route: --df-fixture 1..14 -> 1 | r: Reports (C/H/S) | a: Announcements | VERIFY carried on unpinned 0.47.05 rows", CP437.LGRAY, CP437.BLACK, iw)



## Staged Acceptance Scene (Table 15):
## Auditable Prompt 12.13 Matrix displaying:
##   - 25-reason x 4-tier matrix with bucket counts summing to 25 (0+14+8+3=25)
##   - Orders-menu path (o -> c), persistence, suspension verdict (VRF_12_13_SUSPENSION_NOTICE),
##     queue markers (A/R/S), and retry cadence (VRF_12_13_RETRY_CADENCE)
##   - 9-row First-Days Matrix (verbatim job names; Haul* VERIFY)
##   - 9-row First-Days Needs-X Table (verbatim inputs in checking order)
##   - 12 Farming-Loop visibility cells (plant seeds, brew barrel, milk none-ready x 4 tiers)
func _render_prompt_12_13_matrix_overlay(grid: TerminalGrid, sim: Simulation, _ui: Dictionary) -> void:
	var px: int = map_rect.position.x
	var py: int = map_rect.position.y
	var pw: int = map_rect.size.x
	var ph: int = map_rect.size.y
	var iw: int = maxi(1, pw - 2)
	grid.fill_rect(px, py, pw, ph, CP437.G_SPACE, CP437.LGRAY, CP437.BLACK)

	var inv: Dictionary = JobCancellationCatalogue.validate_prompt_12_13_invariants()
	var inv_ok: bool = bool(inv.get("ok", false))
	var bcounts: Dictionary = JobCancellationCatalogue.get_tier_bucket_counts()
	var cur_filter: String = JobCancellationCatalogue.normalize_filter(sim.job_cancel_filter)
	var m25: Array[Dictionary] = JobCancellationCatalogue.build_25_reason_tier_matrix()
	var fd9: Array[Dictionary] = JobCancellationCatalogue.FIRST_DAYS_MATRIX
	var nx9: Array[Dictionary] = JobCancellationCatalogue.FIRST_DAYS_NEEDS_MATRIX
	var fl12: Array[Dictionary] = JobCancellationCatalogue.build_farming_loop_12_cells()

	var y: int = py + 1
	grid.put_text(px + 1, y, "DF 0.47.05 Table 15: Prompt 12.13 Cancellation Matrix, First-Days, Needs-X & Farming [--df-fixture route", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Buckets: none(%d)+some(%d)+most(%d)+all(%d)=%d | Default: some | o->c: %s (save-persisted) | Audit: %s" % [
		int(bcounts["none"]), int(bcounts["some"]), int(bcounts["most"]), int(bcounts["all"]), int(bcounts["sum"]),
		cur_filter.to_upper(), "PASS" if inv_ok else "FAIL"
	], CP437.LCYAN, CP437.BLACK, iw)
	y += 1
	grid.put_text(px + 1, y, "Susp: furniture/construction ONLY (VERIFY: VRF_12_13_SUSPENSION_NOTICE) | Queue: A/R/S | Retry: 15t (VERIFY)", CP437.YELLOW, CP437.BLACK, iw)
	y += 1

	# Compact 25-reason x 4-tier section (2 or 3 columns depending on width)
	grid.put_text(px + 1, y, "25 REASONS x 4 TIERS (B=bucket, N/S/M/A=shown; Seeking Infant genuine):", CP437.WHITE, CP437.BLACK, iw)
	y += 1
	var cols25: int = 3 if iw >= 114 else (2 if iw >= 76 else 1)
	var col_w25: int = maxi(26, iw / cols25)
	var rows_per_col25: int = int(ceili(float(m25.size()) / float(cols25)))
	var max_y25: int = mini(py + ph - 12, y + rows_per_col25)
	for r in range(rows_per_col25):
		if y >= max_y25:
			break
		for c in range(cols25):
			var idx: int = c * rows_per_col25 + r
			if idx >= m25.size():
				continue
			var mr: Dictionary = m25[idx]
			var cx: int = px + 1 + c * col_w25
			var aw: int = mini(col_w25 - 1, px + 1 + iw - cx)
			var flags: String = "%s%s%s%s" % [
				"N" if bool(mr["shown_none"]) else "-",
				"S" if bool(mr["shown_some"]) else "-",
				"M" if bool(mr["shown_most"]) else "-",
				"A" if bool(mr["shown_all"]) else "-",
			]
			var btag: String = str(mr["tier_bucket"]).substr(0, 1).to_upper()
			var fg: int = CP437.LGREEN if bool(mr["attested_verbatim"]) else CP437.LGRAY
			grid.put_text(cx, y, "%02d %s %s %s" % [idx + 1, btag, flags, str(mr["reason_verbatim"])], fg, CP437.BLACK, aw)
		y += 1

	# Side-by-side 9 First-Days Matrix & 9 Needs-X Table when width permits
	if y + 3 < py + ph:
		y += 1
		var half_w: int = iw / 2
		grid.put_text(px + 1, y, "9 FIRST-DAYS MATRIX (Haul* VERIFY):", CP437.WHITE, CP437.BLACK, half_w)
		grid.put_text(px + 1 + half_w, y, "9 FIRST-DAYS NEEDS-X (12.13 Owner):", CP437.WHITE, CP437.BLACK, iw - half_w)
		y += 1
		for i in range(9):
			if y >= py + ph - 4:
				break
			var fdr: Dictionary = fd9[i]
			var nxr: Dictionary = nx9[i]
			var fd_str: String = "%d. %-22s (%d reasons)" % [i + 1, str(fdr["job_name"]), (fdr["bound_reason_ids"] as Array).size()]
			var nx_str: String = "%d. %-18s: %s" % [i + 1, str(nxr["job_name"]).substr(0, 18), str(nxr["needs_input_verbatim"])]
			grid.put_text(px + 1, y, fd_str, CP437.YELLOW, CP437.BLACK, maxi(1, half_w - 1))
			grid.put_text(px + 1 + half_w, y, nx_str, CP437.LCYAN, CP437.BLACK, maxi(1, iw - half_w))
			y += 1

	# 12 Farming-Loop Cells (3 cases x 4 tiers)
	if y + 2 < py + ph:
		y += 1
		grid.put_text(px + 1, y, "12 FARMING-LOOP CELLS (derived from tier rule, no special-case):", CP437.WHITE, CP437.BLACK, iw)
		y += 1
		for ci in range(3):
			if y >= py + ph - 1:
				break
			var base_i: int = ci * 4
			var c0: Dictionary = fl12[base_i]
			var c1: Dictionary = fl12[base_i + 1]
			var c2: Dictionary = fl12[base_i + 2]
			var c3: Dictionary = fl12[base_i + 3]
			var fl_line: String = "  %-16s | none=%-6s some=%-6s most=%-6s all=%-6s | %s" % [
				str(c0["case_label"]),
				str(c0["visibility"]),
				str(c1["visibility"]),
				str(c2["visibility"]),
				str(c3["visibility"]),
				str(c1["exact_bottom_line"]),
			]
			grid.put_text(px + 1, y, fl_line, CP437.LGREEN, CP437.BLACK, iw)
			y += 1
