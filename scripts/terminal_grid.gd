class_name TerminalGrid
extends Control

## Strict monospace IBM CP437 terminal grid renderer.
## Pure black background, 16-colour EGA/CGA palette only, 1-bit crisp 256-glyph (16 cols x 16 rows)
## rectangular 8x12 CP437 atlas (curses_640x300, 2:3 locked), zero anti-aliasing, zero proportional fonts, zero overlap.
##
## Features:
## - Per-cell glyph_index (0..255), fg_color (0..15), bg_color (0..15)
## - Per-cell flash state (flash_mode, alt_glyph, alt_fg, alt_bg)
## - Tick/phase-driven flashing with O(flashing_cells) phase-toggle updates
## - True dirty-cell redraw path into an Image/ImageTexture backbuffer using
##   16 pre-tinted CP437 atlas sheets, blitting ONLY cells whose resolved visual changed.

signal grid_resized

const BASE_CELL_W := FortressLayoutTable.BASE_CELL_WIDTH_PX
const BASE_CELL_H := FortressLayoutTable.BASE_CELL_HEIGHT_PX
const ATLAS_COLS := 16
const ATLAS_ROWS := 16
const ATLAS_PATH := "res://assets/fonts/cp437_8x12.png"
const CP437Atlas = preload("res://scripts/cp437_atlas.gd")

## DF justification (g_src/basics.h enum justification): addst segments are
## justify_cont until a final left/center/right segment closes the string.
const JUSTIFY_LEFT := 0
const JUSTIFY_CENTER := 1
const JUSTIFY_RIGHT := 2
const JUSTIFY_CONT := 3

const FLASH_NONE := 0
const FLASH_GLYPH := 1
const FLASH_COLOR := 2
const FLASH_BOTH := 3
## Distress duty flash: glyph plus colour bits
## plus the distress bit, so the cell follows
## distress_phase (40 identity / 20 distress
## graphical ticks, owner FlashingStatePrecedence)
## instead of the global 50/50 flash_phase that
## every other overlay keeps.
const FLASH_DISTRESS := 7
## Legendary phase flash: colour bit plus the
## legendary bit, so the cell follows
## legendary_phase (66 grey slot 7 / 34 white
## slot 15 graphical ticks, cycle 100, owner
## FlashingStatePrecedence) instead of the
## global 50/50 phase. Base fg is grey slot 7;
## white is its bold pair slot 15 (fg | 8).
const FLASH_LEGENDARY := 10
## Combined legendary plus distress: glyph,
## colour, distress and legendary bits. The
## 20 tick distress window shows alt ch=25
## slot 12; inside the 40 tick identity window
## the legendary grey/white phase shows.
const FLASH_LEGENDARY_DISTRESS := 15
const FLASH_DISTRESS_BIT := 4
const FLASH_LEGENDARY_BIT := 8
## On-fire flicker flash: colour bit plus the
## fire bit, so the cell follows fire_phase
## (identity slot 12 / slot 14 rapid flicker,
## owner FlashingStatePrecedence) instead of
## the global 50/50 phase. Base fg is slot 12;
## yellow slot 14 is derived in resolution.
const FLASH_FIRE := 18
## Combined on-fire plus distress: glyph,
## colour, distress and fire bits. The 20 tick
## distress window shows alt ch=25 slot 12;
## inside the 40 tick identity window the fire
## flicker shows and legendary is suppressed.
const FLASH_FIRE_DISTRESS := 23
const FLASH_FIRE_BIT := 16

@export var zoom_step: int = 1:
	set(v):
		zoom_step = clampi(v, 1, 3)
		_rebuild_grid_size()

var cols: int = 200
var rows: int = 75
var base_cell_w: int = BASE_CELL_W
var base_cell_h: int = BASE_CELL_H
var cell_w: int = BASE_CELL_W
var cell_h: int = BASE_CELL_H
var active_atlas_path: String = ATLAS_PATH
## Exact DF zoom state (DisplayControls): grid-unit zoom_steps, centred
## black-space origin, TTF text mode when cell_h >= TRUETYPE limit.
var zoom_steps: int = 0
var origin_x: int = 0
var origin_y: int = 0
var ttf_active: bool = false
var _ttf_runs: Array[Dictionary] = []
var _ttf_font: Font = null

# Authoritative per-cell logical state
var _glyphs: PackedInt32Array
var _fgs: PackedInt32Array
var _bgs: PackedInt32Array
var _flash_modes: PackedByteArray
var _alt_glyphs: PackedInt32Array
var _alt_fgs: PackedInt32Array
var _alt_bgs: PackedInt32Array

# Last-drawn resolved cell state (for exact dirty-cell diffing)
var _drawn_glyphs: PackedInt32Array
var _drawn_fgs: PackedInt32Array
var _drawn_bgs: PackedInt32Array

# Dirty-cell tracking
var _dirty_flags: PackedByteArray
var _dirty_list: PackedInt32Array
var _dirty_count: int = 0
var _all_dirty: bool = true
# Cells written since the last clear() (perf: clear() resets only these
# instead of forcing a full-grid commit loop every refresh).
var _touched_flags: PackedByteArray
var _touched_list: PackedInt32Array
var _touched_count: int = 0
# Set when a renderer writes the cell arrays directly (fortress map), so
# the next clear() cannot trust the touched list and does a full reset.
var _direct_unknown: bool = false

# Active flashing cell list (for O(flashing) phase toggles)
var _flashing_cells: PackedInt32Array
var _flashing_count: int = 0
var _flashing_flags: PackedByteArray
var flash_phase: bool = false
var distress_phase: bool = false
var legendary_phase: bool = false
var fire_phase: bool = false

# Live dirty-cell redraw telemetry
var last_dirty_count: int = 0
var flashing_cell_count: int = 0
var total_blits: int = 0
var total_commits: int = 0

# Atlas & backbuffer resources
var _atlas: Texture2D
var _atlas_img: Image
var _patched_atlas_tex: ImageTexture
var _tinted_atlases: Array[Image] = []
var _backbuffer: Image
var _backbuffer_tex: ImageTexture
# Zoom-perf caches: backbuffers by grid size (zoom revisits sizes), TTF string
# widths by (font_size, text), resolved palette colours, blank-glyph table.
var _backbuffer_cache: Dictionary = {}
var _ttf_width_cache: Dictionary = {}
var _palette_cache: Array[Color] = []
var _blank_glyphs := PackedByteArray()

# Isolated alternate-scheme preview strip overlay (used ONLY in staged Table 4 scheme test)
var _preview_cells: Array[Dictionary] = []
var _preview_palette: Array[Color] = []


func _ready() -> void:
	CP437.init_palette()
	# Genuine init default [TEXTURE_PARAM:LINEAR]: glyphs smooth when
	# cells scale non-1:1 (zoom/resize); NEAREST only if init says so.
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST \
		if InitConfig.get_texture_param() == "NEAREST" \
		else CanvasItem.TEXTURE_FILTER_LINEAR
	var init_font_path: String = InitConfig.resolve_font_path(InitConfig.get_windowed_font())
	set_font_atlas(init_font_path, false)
	_rebuild_grid_size()


func set_font_atlas(atlas_path: String, emit_resize: bool = true) -> bool:
	var target_path: String = atlas_path if ResourceLoader.exists(atlas_path) else ATLAS_PATH
	var tex: Texture2D = load(target_path) as Texture2D
	if tex == null:
		target_path = ATLAS_PATH
		tex = load(target_path) as Texture2D
	if tex == null:
		return false
	var img: Image = tex.get_image()
	if img == null or not CP437Atlas.validate_dimensions(img.get_width(), img.get_height(), target_path)["ok"]:
		return false
	var prev_cols: int = cols
	var prev_rows: int = rows
	var prev_bw: int = base_cell_w
	var prev_bh: int = base_cell_h
	_atlas = tex
	active_atlas_path = target_path
	base_cell_w = maxi(1, img.get_width() / ATLAS_COLS)
	base_cell_h = maxi(1, img.get_height() / ATLAS_ROWS)
	_build_tinted_atlases()
	_rebuild_grid_size()
	if emit_resize and (cols != prev_cols or rows != prev_rows or base_cell_w != prev_bw or base_cell_h != prev_bh):
		grid_resized.emit()
	return true


func apply_window_mode_font(is_fullscreen: bool) -> void:
	var font_name: String = InitConfig.get_fullscreen_font() if is_fullscreen else InitConfig.get_windowed_font()
	var target_path: String = InitConfig.resolve_font_path(font_name)
	if target_path != active_atlas_path:
		set_font_atlas(target_path, true)
	else:
		_rebuild_grid_size()
		grid_resized.emit()


func rebuild_palette_atlases() -> void:
	_build_tinted_atlases()
	if _backbuffer != null:
		_backbuffer.fill(CP437.color(CP437.BLACK))
	force_full_redraw()
	queue_redraw()


func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED and is_node_ready():
		var prev_cols: int = cols
		var prev_rows: int = rows
		_rebuild_grid_size()
		if cols != prev_cols or rows != prev_rows:
			grid_resized.emit()


func _build_tinted_atlases() -> void:
	_tinted_atlases.clear()
	if _atlas == null:
		return
	var src: Image = _atlas.get_image()
	if src == null:
		return
	if src.is_compressed():
		src.decompress()
	if src.get_format() != Image.FORMAT_RGBA8:
		src.convert(Image.FORMAT_RGBA8)
	_patch_custom_glyphs(src)
	_atlas_img = src
	_patched_atlas_tex = ImageTexture.create_from_image(_atlas_img)

	var w: int = src.get_width()
	var h: int = src.get_height()
	var full_rect := Rect2i(0, 0, w, h)
	for c in range(CP437.PALETTE_SIZE):
		var solid: Image = Image.create_empty(w, h, false, Image.FORMAT_RGBA8)
		solid.fill(CP437.color(c))
		var tinted: Image = Image.create_empty(w, h, false, Image.FORMAT_RGBA8)
		tinted.blit_rect_mask(solid, _atlas_img, full_rect, Vector2i.ZERO)
		_tinted_atlases.append(tinted)


## Renders custom crisp 1-bit pixel glyphs directly into the CP437 atlas cell
## where standard bitmap fonts draw visually ambiguous shapes (e.g., ╥ vs π).
func _patch_custom_glyphs(atlas: Image) -> void:
	var on_px := Color(1.0, 1.0, 1.0, 1.0)
	var off_px := Color(0.0, 0.0, 0.0, 0.0)
	if base_cell_w == 8 and base_cell_h == 12:
		# Real curses_640x300 glyph patterns (air exactness: stipple is 178, 64/96 px)
		const REAL_GLYPHS := {
			176: ['..#..#..','#..#..#.','.#..#..#','..#..#..','#..#..#.','.#..#..#','..#..#..','#..#..#.','.#..#..#','..#..#..','#..#..#.','.#..#..#'],
			177: ['.#.#.#.#','#.#.#.#.','.#.#.#.#','#.#.#.#.','.#.#.#.#','#.#.#.#.','.#.#.#.#','#.#.#.#.','.#.#.#.#','#.#.#.#.','.#.#.#.#','#.#.#.#.'],
			178: ['.##.##.#','##.##.##','#.##.##.','.##.##.#','##.##.##','#.##.##.','.##.##.#','##.##.##','#.##.##.','.##.##.#','##.##.##','#.##.##.'],
			249: ['........','........','........','........','...###..','...###..','........','........','........','........','........','........'],
			250: ['........','........','........','........','........','...##...','........','........','........','........','........','........'],
			5: ['........','...##...','..####..','..####..','########','###..###','###..###','...##...','...##...','.######.','........','........'],
			6: ['........','...##...','..####..','.######.','########','########','.######.','...##...','...##...','.######.','........','........'],
			59: ['........','........','........','..###...','..###...','........','........','..###...','..###...','...##...','..##....','........'],
			37: ['........','........','........','##...#..','##..##..','...##...','..##....','.##.....','##..##..','#...##..','........','........'],
			30: ['........','........','...#....','...#....','..###...','..###...','.#####..','.#####..','#######.','#######.','........','........'],
		}
		for g in REAL_GLYPHS:
			var rows: Array = REAL_GLYPHS[g]
			var gox: int = (int(g) % ATLAS_COLS) * 8
			var goy: int = (int(g) / ATLAS_COLS) * 12
			for py in range(12):
				var rs: String = rows[py]
				for px in range(8):
					atlas.set_pixel(gox + px, goy + py, on_px if rs[px] == "#" else off_px)
		return


func _window_px() -> Vector2i:
	if size.x > 0.0 and size.y > 0.0:
		return Vector2i(int(size.x), int(size.y))
	if is_inside_tree() and get_viewport_rect().size.x > 0.0:
		return Vector2i(int(get_viewport_rect().size.x), int(get_viewport_rect().size.y))
	return Vector2i(1600, 900)


## dir +1 zoom in (wheel down), -1 zoom out (wheel up), 0 reset (F10).
## Returns true when zoom_steps actually changed (silent bound = no work).
## emit_resize=false lets the caller do its single refresh itself instead of
## paying for the grid_resized refresh AND an explicit refresh (was 2x).
func apply_zoom(dir: int, emit_resize: bool = true) -> bool:
	var win := _window_px()
	var next_steps: int = DisplayControls.apply_zoom_steps(win.x, win.y, base_cell_w, base_cell_h, zoom_steps, dir, InitConfig.get_zoom_speed())
	if next_steps == zoom_steps and dir != 0:
		return false
	zoom_steps = next_steps
	_rebuild_grid_size()
	if emit_resize:
		grid_resized.emit()
	return true


func refresh_ttf_mode() -> void:
	ttf_active = DisplayControls.ttf_active(cell_h, InitConfig.get_truetype())
	_ttf_runs.clear()
	force_full_redraw()
	queue_redraw()


func _rebuild_grid_size() -> void:
	var win := _window_px()
	var shape: Dictionary = DisplayControls.reshape(win.x, win.y, base_cell_w, base_cell_h, zoom_steps)
	var cell: Vector2i = shape["cell"]
	var grid: Vector2i = shape["grid"]
	var origin: Vector2i = shape["origin"]
	cell_w = cell.x
	cell_h = cell.y
	origin_x = origin.x
	origin_y = origin.y
	ttf_active = DisplayControls.ttf_active(cell_h, InitConfig.get_truetype())
	var new_cols: int = grid.x
	var new_rows: int = grid.y
	var expected_bw: int = new_cols * base_cell_w
	var expected_bh: int = new_rows * base_cell_h
	if (
		new_cols == cols
		and new_rows == rows
		and _backbuffer != null
		and _backbuffer.get_width() == expected_bw
		and _backbuffer.get_height() == expected_bh
		and _glyphs.size() == cols * rows
	):
		queue_redraw()
		return
	cols = new_cols
	rows = new_rows
	var total: int = cols * rows

	# Resize in place: packed arrays keep capacity across zoom steps.

	_glyphs.resize(total)
	_fgs.resize(total)
	_bgs.resize(total)
	_flash_modes.resize(total)
	_alt_glyphs.resize(total)
	_alt_fgs.resize(total)
	_alt_bgs.resize(total)

	_drawn_glyphs.resize(total)
	_drawn_fgs.resize(total)
	_drawn_bgs.resize(total)

	_dirty_flags.resize(total)
	_dirty_list.resize(total)
	_touched_flags.resize(total)
	_touched_list.resize(total)
	_flashing_cells.resize(total)
	_flashing_flags.resize(total)

	_drawn_glyphs.fill(-1)
	_drawn_fgs.fill(-1)
	_drawn_bgs.fill(-1)
	_dirty_flags.fill(0)
	_flashing_flags.fill(0)
	_touched_flags.fill(0)
	_touched_count = 0
	_direct_unknown = false
	_dirty_count = 0
	_flashing_count = 0
	flashing_cell_count = 0
	_all_dirty = true

	var bb_key: int = cols * 100000 + rows
	if _backbuffer_cache.has(bb_key):
		var cached: Array = _backbuffer_cache[bb_key]
		_backbuffer = cached[0]
		_backbuffer_tex = cached[1]
	else:
		_backbuffer = Image.create_empty(cols * base_cell_w, rows * base_cell_h, false, Image.FORMAT_RGBA8)
		_backbuffer_tex = ImageTexture.create_from_image(_backbuffer)
		if _backbuffer_cache.size() >= 12:
			_backbuffer_cache.clear()
		_backbuffer_cache[bb_key] = [_backbuffer, _backbuffer_tex]
	_backbuffer.fill(CP437.color(CP437.BLACK))

	clear()


## Returns whole-tile grid metrics and exact black leftover pixel margins for the current viewport size,
## derived strictly from FortressLayoutTable.compute_geometry().
func get_layout_metrics(arrangement: int = FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK) -> Dictionary:
	var vw: int = int(size.x) if size.x > 0.0 else (int(get_viewport_rect().size.x) if is_inside_tree() else 0)
	var vh: int = int(size.y) if size.y > 0.0 else (int(get_viewport_rect().size.y) if is_inside_tree() else 0)
	var geom: Dictionary = FortressLayoutTable.compute_geometry(vw, vh, cell_w, cell_h, arrangement)
	return {
		"viewport_w": vw,
		"viewport_h": vh,
		"base_cell_w": base_cell_w,
		"base_cell_h": base_cell_h,
		"zoom_step": zoom_step,
		"cell_w": int(geom["cell_w_px"]),
		"cell_h": int(geom["cell_h_px"]),
		"atlas_path": active_atlas_path,
		"cols": int(geom["total_cols"]),
		"rows": int(geom["total_rows"]),
		"map_cols": int(geom["map_cols"]),
		"map_rows": int(geom["map_rows"]),
		"menu_cols": int(geom["menu_cols"]),
		"header_rows": int(geom["header_rows"]),
		"announcement_rows": int(geom["announcement_rows"]),
		"used_px_w": int(geom["used_px_w"]),
		"used_px_h": int(geom["used_px_h"]),
		"leftover_px_w": int(geom["leftover_px_w"]),
		"leftover_px_h": int(geom["leftover_px_h"]),
	}


func clear(bg: int = CP437.BLACK) -> void:
	_ttf_runs.clear()
	for k in range(_flashing_count):
		_flashing_flags[_flashing_cells[k]] = 0
	_flashing_count = 0
	flashing_cell_count = 0
	if _all_dirty or _direct_unknown or (bg & 15) != CP437.BLACK:
		# Full reset: resize/palette path, direct-array writes since the
		# last clear, or a non-black clear colour.
		_glyphs.fill(CP437.G_SPACE)
		_fgs.fill(CP437.LIGHT_GREY)
		_bgs.fill(bg & 15)
		_flash_modes.fill(FLASH_NONE)
		_alt_glyphs.fill(CP437.G_SPACE)
		_alt_fgs.fill(CP437.LIGHT_GREY)
		_alt_bgs.fill(bg & 15)
		_all_dirty = true
	else:
		# Fast path: only cells written since the last clear can differ
		# from blank. Reset those and mark them dirty; commit() diffs
		# against last-drawn state, so unchanged screens blit nothing
		# and upload no texture.
		for k in range(_touched_count):
			var i: int = _touched_list[k]
			_glyphs[i] = CP437.G_SPACE
			_fgs[i] = CP437.LIGHT_GREY
			_bgs[i] = CP437.BLACK
			_flash_modes[i] = FLASH_NONE
			_alt_glyphs[i] = CP437.G_SPACE
			_alt_fgs[i] = CP437.LIGHT_GREY
			_alt_bgs[i] = CP437.BLACK
			_mark_dirty(i)
	_direct_unknown = false
	for k in range(_touched_count):
		_touched_flags[_touched_list[k]] = 0
	_touched_count = 0


## Renderer is about to write the cell arrays directly, bypassing
## set_cell(); the next clear() must do a full reset.
func note_direct_writes() -> void:
	_direct_unknown = true
	_all_dirty = true


func _touch(i: int) -> void:
	if _touched_flags[i] == 0:
		_touched_flags[i] = 1
		_touched_list[_touched_count] = i
		_touched_count += 1


func _mark_dirty(i: int) -> void:
	if _all_dirty:
		return
	if _dirty_flags[i] == 0:
		_dirty_flags[i] = 1
		_dirty_list[_dirty_count] = i
		_dirty_count += 1


func set_cell(x: int, y: int, glyph: int, fg: int = CP437.LIGHT_GREY, bg: int = CP437.BLACK) -> void:
	if x < 0 or x >= cols or y < 0 or y >= rows:
		return
	var i: int = y * cols + x
	var g: int = glyph & 255
	var f: int = fg & 15
	var b: int = bg & 15
	if _glyphs[i] == g and _fgs[i] == f and _bgs[i] == b and _flash_modes[i] == FLASH_NONE:
		return
	_glyphs[i] = g
	_fgs[i] = f
	_bgs[i] = b
	_flash_modes[i] = FLASH_NONE
	_touch(i)
	_mark_dirty(i)


func set_flashing_cell(
	x: int,
	y: int,
	glyph: int,
	fg: int,
	bg: int,
	flash_mode: int,
	alt_glyph: int,
	alt_fg: int,
	alt_bg: int
) -> void:
	if x < 0 or x >= cols or y < 0 or y >= rows:
		return
	var i: int = y * cols + x
	var g: int = glyph & 255
	var f: int = fg & 15
	var b: int = bg & 15
	var fm: int = flash_mode & 31
	var ag: int = alt_glyph & 255
	var af: int = alt_fg & 15
	var ab: int = alt_bg & 15
	_glyphs[i] = g
	_fgs[i] = f
	_bgs[i] = b
	_flash_modes[i] = fm
	_alt_glyphs[i] = ag
	_alt_fgs[i] = af
	_alt_bgs[i] = ab
	if fm != FLASH_NONE and _flashing_flags[i] == 0:
		_flashing_flags[i] = 1
		_flashing_cells[_flashing_count] = i
		_flashing_count += 1
		flashing_cell_count = _flashing_count
	_touch(i)
	_mark_dirty(i)


## Sets a cell that alternates its foreground colour between its dark and bright pair
## directly using CP437.pair_partner(), optionally also alternating its glyph.
func set_pair_flashing_cell(
	x: int,
	y: int,
	glyph: int,
	fg: int,
	bg: int = CP437.BLACK,
	alt_glyph: int = -1
) -> void:
	var alt_fg: int = CP437.pair_partner(fg)
	if alt_glyph >= 0 and alt_glyph != glyph:
		set_flashing_cell(x, y, glyph, fg, bg, FLASH_BOTH, alt_glyph, alt_fg, bg)
	else:
		set_flashing_cell(x, y, glyph, fg, bg, FLASH_COLOR, glyph, alt_fg, bg)


func fill_rect(x: int, y: int, w: int, h: int, glyph: int = CP437.G_SPACE, fg: int = CP437.LIGHT_GREY, bg: int = CP437.BLACK) -> void:
	var x1: int = clampi(x, 0, cols)
	var y1: int = clampi(y, 0, rows)
	var x2: int = clampi(x + w, 0, cols)
	var y2: int = clampi(y + h, 0, rows)
	var g: int = glyph & 255
	var f: int = fg & 15
	var b: int = bg & 15
	for ry in range(y1, y2):
		var row_off: int = ry * cols
		for rx in range(x1, x2):
			var i: int = row_off + rx
			if _glyphs[i] == g and _fgs[i] == f and _bgs[i] == b and _flash_modes[i] == FLASH_NONE:
				continue
			_glyphs[i] = g
			_fgs[i] = f
			_bgs[i] = b
			_flash_modes[i] = FLASH_NONE
			_touch(i)
			_mark_dirty(i)


func put_text(x: int, y: int, text: String, fg: int = CP437.WHITE, bg: int = CP437.BLACK, max_len: int = -1, justify: int = JUSTIFY_LEFT) -> void:
	if y < 0 or y >= rows:
		return
	if ttf_active:
		# DF addst: strings render proportional TTF (DejaVu Sans, data/art/font.ttf);
		# map glyphs stay bitmap. Cells under the run keep the bg only.
		var tlimit: int = text.length()
		if max_len >= 0 and max_len < tlimit:
			tlimit = max_len
		var shown: String = text.substr(0, tlimit)
		for i in range(tlimit):
			var cx: int = x + i
			if cx >= 0 and cx < cols:
				set_cell(cx, y, CP437.G_SPACE, fg, bg)
		if not shown.strip_edges().is_empty():
			_ttf_runs.append({"x": x, "y": y, "text": shown, "fg": fg & 15, "bg": bg & 15, "justify": justify})
		queue_redraw()
		return
	var limit: int = text.length()
	if max_len >= 0 and max_len < limit:
		limit = max_len
	for i in range(limit):
		var cx: int = x + i
		if cx < 0:
			continue
		if cx >= cols:
			break
		var code: int = CP437.char_to_code(text.substr(i, 1))
		set_cell(cx, y, code, fg, bg)


func draw_box(x: int, y: int, w: int, h: int, fg: int = CP437.LIGHT_GREY, bg: int = CP437.BLACK, double_line: bool = false, title: String = "", title_fg: int = CP437.WHITE) -> void:
	if w < 2 or h < 2:
		return
	fill_rect(x, y, w, h, CP437.G_SPACE, fg, bg)
	var tl: int = CP437.G_BOX_DTL if double_line else CP437.G_BOX_TL
	var tr: int = CP437.G_BOX_DTR if double_line else CP437.G_BOX_TR
	var bl: int = CP437.G_BOX_DBL if double_line else CP437.G_BOX_BL
	var br: int = CP437.G_BOX_DBR if double_line else CP437.G_BOX_BR
	var hz: int = CP437.G_BOX_DH if double_line else CP437.G_BOX_H
	var vt: int = CP437.G_BOX_DV if double_line else CP437.G_BOX_V

	set_cell(x, y, tl, fg, bg)
	set_cell(x + w - 1, y, tr, fg, bg)
	set_cell(x, y + h - 1, bl, fg, bg)
	set_cell(x + w - 1, y + h - 1, br, fg, bg)

	for rx in range(x + 1, x + w - 1):
		set_cell(rx, y, hz, fg, bg)
		set_cell(rx, y + h - 1, hz, fg, bg)
	for ry in range(y + 1, y + h - 1):
		set_cell(x, ry, vt, fg, bg)
		set_cell(x + w - 1, ry, vt, fg, bg)

	if not title.is_empty() and w > 4:
		var t_str: String = " %s " % title
		put_text(x + 2, y, t_str, title_fg, bg, w - 4)


## Updates the flash phase and redraws ONLY active flashing cells via the dirty-cell path.
func set_flash_phase(phase: bool) -> int:
	if flash_phase == phase:
		return 0
	flash_phase = phase
	if not _all_dirty:
		for k in range(_flashing_count):
			var idx: int = _flashing_cells[k]
			if _flash_modes[idx] != FLASH_NONE \
					and (_flash_modes[idx] & 28) == 0:
				_mark_dirty(idx)
	return commit()


## Updates only the distress duty phase and
## redraws only distress cells; other flashing
## overlays keep the global 50/50 phase.
func set_distress_phase(phase: bool) -> int:
	if distress_phase == phase:
		return 0
	distress_phase = phase
	if not _all_dirty:
		for k in range(_flashing_count):
			var idx: int = _flashing_cells[k]
			if (_flash_modes[idx] \
					& FLASH_DISTRESS_BIT) != 0:
				_mark_dirty(idx)
	return commit()


## Updates only the legendary phase and
## redraws only legendary cells (alone or
## combined with distress); other flashing
## overlays keep their own phases.
func set_legendary_phase(phase: bool) -> int:
	if legendary_phase == phase:
		return 0
	legendary_phase = phase
	if not _all_dirty:
		for k in range(_flashing_count):
			var idx: int = _flashing_cells[k]
			if (_flash_modes[idx] \
					& FLASH_LEGENDARY_BIT) != 0:
				_mark_dirty(idx)
	return commit()


## Updates only the fire flicker phase and
## redraws only fire cells (alone or combined
## with distress); other flashing overlays keep
## their own phases.
func set_fire_phase(phase: bool) -> int:
	if fire_phase == phase:
		return 0
	fire_phase = phase
	if not _all_dirty:
		for k in range(_flashing_count):
			var idx: int = _flashing_cells[k]
			if (_flash_modes[idx] \
					& FLASH_FIRE_BIT) != 0:
				_mark_dirty(idx)
	return commit()


## Forces the next commit to redraw every cell in the grid.
func force_full_redraw() -> void:
	_drawn_glyphs.fill(-1)
	_drawn_fgs.fill(-1)
	_drawn_bgs.fill(-1)
	_all_dirty = true


## Flushes only changed cells (diffed against last-drawn resolved state) into the backbuffer.
func commit() -> int:
	if _backbuffer == null or _backbuffer_tex == null or _tinted_atlases.size() < 16:
		return 0
	var total: int = cols * rows
	if _glyphs.size() < total:
		return 0

	var redrawn: int = 0
	var phase: bool = flash_phase

	if _all_dirty:
		redrawn = _blit_all_cells(phase, total)
		_dirty_flags.fill(0)
		_dirty_count = 0
		_all_dirty = false
	else:
		for k in range(_dirty_count):
			var i: int = _dirty_list[k]
			_dirty_flags[i] = 0
			if _blit_cell_if_changed(i, phase):
				redrawn += 1
		_dirty_count = 0

	# Recount active flashing cells accurately (in case any were overwritten by static set_cell)
	var active_flash: int = 0
	var write_idx: int = 0
	for k in range(_flashing_count):
		var idx: int = _flashing_cells[k]
		if _flash_modes[idx] != FLASH_NONE:
			_flashing_cells[write_idx] = idx
			write_idx += 1
			active_flash += 1
		else:
			_flashing_flags[idx] = 0
	_flashing_count = write_idx
	flashing_cell_count = active_flash

	last_dirty_count = redrawn
	if redrawn > 0:
		total_blits += redrawn
		total_commits += 1
		_backbuffer_tex.update(_backbuffer)
		queue_redraw()
	return redrawn


func _ensure_blit_tables() -> void:
	if _palette_cache.size() < 16:
		_palette_cache.clear()
		for c in range(16):
			_palette_cache.append(CP437.color(c))
	if _blank_glyphs.size() < 256:
		_blank_glyphs.resize(256)
		for g in range(256):
			_blank_glyphs[g] = 1 if CP437Atlas.is_blank_byte(g) else 0


## Full-grid blit (zoom/resize path): inlined, local refs, no per-cell call,
## no % or / per cell, cached palette + blank table. Identical output to
## _blit_cell_if_changed over every cell.
func _blit_all_cells(phase: bool, total: int) -> int:
	_ensure_blit_tables()
	var redrawn: int = 0
	var glyphs := _glyphs
	var fgs := _fgs
	var bgs := _bgs
	var flash_modes := _flash_modes
	var alt_glyphs := _alt_glyphs
	var alt_fgs := _alt_fgs
	var alt_bgs := _alt_bgs
	var drawn_g := _drawn_glyphs
	var drawn_f := _drawn_fgs
	var drawn_b := _drawn_bgs
	var palette := _palette_cache
	var blank := _blank_glyphs
	var tinted := _tinted_atlases
	var atlas_img := _atlas_img
	var bb := _backbuffer
	var bw: int = base_cell_w
	var bh: int = base_cell_h
	var g_space: int = CP437.G_SPACE
	var g_nul: int = CP437.G_NUL
	var c_black: int = CP437.BLACK
	var c_dgray: int = CP437.DGRAY
	var i: int = 0
	for ry in range(rows):
		var dst_y: int = ry * bh
		for rx in range(cols):
			var eg: int = glyphs[i]
			var efg: int = fgs[i]
			var ebg: int = bgs[i]
			var fm: int = flash_modes[i]
			if (fm & FLASH_DISTRESS_BIT) != 0 \
					and distress_phase:
				eg = alt_glyphs[i]
				efg = alt_fgs[i]
				ebg = alt_bgs[i]
			elif (fm & FLASH_FIRE_BIT) != 0:
				efg = FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG if fire_phase else FlashingStatePrecedence.FIRE_RED_DISPLAY_FG
				ebg = FlashingStatePrecedence.FIRE_DISPLAY_BG
			elif (fm & FLASH_LEGENDARY_BIT) != 0:
				if legendary_phase:
					efg = efg | 8
			elif (fm & FLASH_DISTRESS_BIT) != 0:
				pass
			elif phase and fm != FLASH_NONE:
				if (fm & FLASH_GLYPH) != 0:
					eg = alt_glyphs[i]
				if (fm & FLASH_COLOR) != 0:
					efg = alt_fgs[i]
					ebg = alt_bgs[i]
			if eg != g_space and eg != g_nul and efg == c_black and ebg == c_black:
				efg = c_dgray
			if drawn_g[i] != eg or drawn_f[i] != efg or drawn_b[i] != ebg:
				drawn_g[i] = eg
				drawn_f[i] = efg
				drawn_b[i] = ebg
				var dst_x: int = rx * bw
				bb.fill_rect(Rect2i(dst_x, dst_y, bw, bh), palette[ebg & 15])
				if eg != g_space and blank[eg & 255] == 0 and atlas_img != null and tinted.size() > efg:
					var src_x: int = (eg % ATLAS_COLS) * bw
					var src_y: int = (eg / ATLAS_COLS) * bh
					bb.blit_rect_mask(tinted[efg], atlas_img, Rect2i(src_x, src_y, bw, bh), Vector2i(dst_x, dst_y))
				redrawn += 1
			i += 1
			if i >= total:
				return redrawn
	return redrawn


func _blit_cell_if_changed(i: int, phase: bool) -> bool:
	var eg: int = _glyphs[i]
	var efg: int = _fgs[i]
	var ebg: int = _bgs[i]
	var fm: int = _flash_modes[i]
	if (fm & FLASH_DISTRESS_BIT) != 0 \
			and distress_phase:
		eg = _alt_glyphs[i]
		efg = _alt_fgs[i]
		ebg = _alt_bgs[i]
	elif (fm & FLASH_FIRE_BIT) != 0:
		efg = FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG if fire_phase else FlashingStatePrecedence.FIRE_RED_DISPLAY_FG
		ebg = FlashingStatePrecedence.FIRE_DISPLAY_BG
	elif (fm & FLASH_LEGENDARY_BIT) != 0:
		if legendary_phase:
			efg = efg | 8
	elif (fm & FLASH_DISTRESS_BIT) != 0:
		pass
	elif phase and fm != FLASH_NONE:
		if (fm & FLASH_GLYPH) != 0:
			eg = _alt_glyphs[i]
		if (fm & FLASH_COLOR) != 0:
			efg = _alt_fgs[i]
			ebg = _alt_bgs[i]

	# Enforce DF 0.47.05 invariant: BLACK is background only and never a visible foreground on BLACK.
	if eg != CP437.G_SPACE and eg != CP437.G_NUL and efg == CP437.BLACK and ebg == CP437.BLACK:
		efg = CP437.DGRAY

	if _drawn_glyphs[i] == eg and _drawn_fgs[i] == efg and _drawn_bgs[i] == ebg:
		return false

	_drawn_glyphs[i] = eg
	_drawn_fgs[i] = efg
	_drawn_bgs[i] = ebg

	var rx: int = i % cols
	var ry: int = i / cols
	var dst_x: int = rx * base_cell_w
	var dst_y: int = ry * base_cell_h
	_backbuffer.fill_rect(Rect2i(dst_x, dst_y, base_cell_w, base_cell_h), CP437.color(ebg))
	# Fast path: pre-tinted atlas + native mask blit (identical output for the
	# shipped 1-bit atlas; per-pixel GDScript mask maths cost ~1s/full screen).
	if eg != CP437.G_SPACE and not CP437Atlas.is_blank_byte(eg) and _atlas_img != null and _tinted_atlases.size() > efg:
		var src_x: int = (eg % ATLAS_COLS) * base_cell_w
		var src_y: int = (eg / ATLAS_COLS) * base_cell_h
		_backbuffer.blit_rect_mask(_tinted_atlases[efg], _atlas_img, Rect2i(src_x, src_y, base_cell_w, base_cell_h), Vector2i(dst_x, dst_y))
	return true


func screen_to_cell(pos: Vector2) -> Vector2i:
	return Vector2i((int(pos.x) - origin_x) / cell_w, (int(pos.y) - origin_y) / cell_h)


func get_cell_debug(x: int, y: int) -> Dictionary:
	if x < 0 or x >= cols or y < 0 or y >= rows:
		return {}
	var i: int = y * cols + x
	return {
		"glyph": _glyphs[i],
		"fg": _fgs[i],
		"bg": _bgs[i],
		"flash_mode": _flash_modes[i],
		"alt_glyph": _alt_glyphs[i],
		"alt_fg": _alt_fgs[i],
		"alt_bg": _alt_bgs[i],
		"drawn_glyph": _drawn_glyphs[i],
		"drawn_fg": _drawn_fgs[i],
		"drawn_bg": _drawn_bgs[i],
	}


## Returns the resolved (glyph, fg, bg) currently drawn at screen cell (x, y)
## given the current flash_phase, using the exact same resolution rules as _blit_cell_if_changed.
func get_resolved_cell(x: int, y: int) -> Dictionary:
	if x < 0 or x >= cols or y < 0 or y >= rows:
		return {}
	var i: int = y * cols + x
	var eg: int = _glyphs[i]
	var efg: int = _fgs[i]
	var ebg: int = _bgs[i]
	var fm: int = _flash_modes[i]
	if (fm & FLASH_DISTRESS_BIT) != 0 \
			and distress_phase:
		eg = _alt_glyphs[i]
		efg = _alt_fgs[i]
		ebg = _alt_bgs[i]
	elif (fm & FLASH_FIRE_BIT) != 0:
		efg = FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG if fire_phase else FlashingStatePrecedence.FIRE_RED_DISPLAY_FG
		ebg = FlashingStatePrecedence.FIRE_DISPLAY_BG
	elif (fm & FLASH_LEGENDARY_BIT) != 0:
		if legendary_phase:
			efg = efg | 8
	elif (fm & FLASH_DISTRESS_BIT) != 0:
		pass
	elif flash_phase and fm != FLASH_NONE:
		if (fm & FLASH_GLYPH) != 0:
			eg = _alt_glyphs[i]
		if (fm & FLASH_COLOR) != 0:
			efg = _alt_fgs[i]
			ebg = _alt_bgs[i]
	if eg != CP437.G_SPACE and eg != CP437.G_NUL and efg == CP437.BLACK and ebg == CP437.BLACK:
		efg = CP437.DGRAY
	return {"glyph": eg, "fg": efg, "bg": ebg}


## Blits a single CP437 glyph tile into dst_img at tile coordinates (dst_tile_x, dst_tile_y)
## using the exact same patched CP437 atlas and 16-colour colors.txt palette as the live screen.
func blit_cell_to_image(dst_img: Image, dst_tile_x: int, dst_tile_y: int, glyph: int, fg: int, bg: int) -> void:
	if dst_img == null or _atlas_img == null or _tinted_atlases.size() < CP437.PALETTE_SIZE:
		return
	var eg: int = glyph & 255
	var efg: int = fg & 15
	var ebg: int = bg & 15
	if eg != CP437.G_SPACE and eg != CP437.G_NUL and efg == CP437.BLACK and ebg == CP437.BLACK:
		efg = CP437.DGRAY
	var dst_x: int = dst_tile_x * base_cell_w
	var dst_y: int = dst_tile_y * base_cell_h
	dst_img.fill_rect(Rect2i(dst_x, dst_y, base_cell_w, base_cell_h), CP437.color(ebg))
	if eg != CP437.G_SPACE and eg != CP437.G_NUL:
		var src_x: int = (eg % ATLAS_COLS) * base_cell_w
		var src_y: int = (eg / ATLAS_COLS) * base_cell_h
		dst_img.blit_rect_mask(
			_tinted_atlases[efg],
			_atlas_img,
			Rect2i(src_x, src_y, base_cell_w, base_cell_h),
			Vector2i(dst_x, dst_y)
		)


## Audits all logical and drawn cells to verify every cell strictly uses palette slots 0..15
## and never uses BLACK as a foreground glyph colour on a BLACK background.
func get_palette_usage_audit() -> Dictionary:
	var slot_mask: int = 0
	var invalid_cells: int = 0
	var black_fg_on_black_cells: int = 0
	var total: int = mini(_glyphs.size(), cols * rows)
	for i in range(total):
		var fg: int = _fgs[i]
		var bg: int = _bgs[i]
		var vis_g: bool = (_glyphs[i] != CP437.G_SPACE and _glyphs[i] != CP437.G_NUL)
		if fg < 0 or fg >= CP437.PALETTE_SIZE or bg < 0 or bg >= CP437.PALETTE_SIZE:
			invalid_cells += 1
		else:
			slot_mask |= (1 << bg)
			if vis_g:
				slot_mask |= (1 << fg)
				if fg == CP437.BLACK and bg == CP437.BLACK:
					black_fg_on_black_cells += 1
		if _flash_modes[i] != FLASH_NONE:
			var afg: int = _alt_fgs[i]
			var abg: int = _alt_bgs[i]
			var vis_ag: bool = (_alt_glyphs[i] != CP437.G_SPACE and _alt_glyphs[i] != CP437.G_NUL)
			if afg < 0 or afg >= CP437.PALETTE_SIZE or abg < 0 or abg >= CP437.PALETTE_SIZE:
				invalid_cells += 1
			else:
				slot_mask |= (1 << abg)
				if vis_ag:
					slot_mask |= (1 << afg)
					if afg == CP437.BLACK and abg == CP437.BLACK:
						black_fg_on_black_cells += 1
	var used_slots: int = 0
	for s in range(CP437.PALETTE_SIZE):
		if (slot_mask & (1 << s)) != 0:
			used_slots += 1
	return {
		"used_slots": used_slots,
		"palette_size": CP437.PALETTE_SIZE,
		"slot_mask": slot_mask,
		"invalid_cells": invalid_cells,
		"black_fg_on_black_cells": black_fg_on_black_cells,
		"tinted_sheets": _tinted_atlases.size(),
	}


func clear_preview_cells() -> void:
	var had_preview: bool = not _preview_cells.is_empty()
	_preview_cells.clear()
	_preview_palette.clear()
	if had_preview:
		queue_redraw()


func set_preview_palette_rgb8(rgb8_list: Array) -> void:
	_preview_palette.clear()
	for idx in range(mini(CP437.PALETTE_SIZE, rgb8_list.size())):
		var c8: Vector3i = rgb8_list[idx]
		_preview_palette.append(Color(float(c8.x) / 255.0, float(c8.y) / 255.0, float(c8.z) / 255.0, 1.0))
	while _preview_palette.size() < CP437.PALETTE_SIZE:
		_preview_palette.append(CP437.color(_preview_palette.size()))
	queue_redraw()


func add_preview_cell(x: int, y: int, glyph: int, fg: int, bg: int = CP437.BLACK) -> void:
	if x < 0 or x >= cols or y < 0 or y >= rows:
		return
	_preview_cells.append({
		"x": x,
		"y": y,
		"glyph": glyph & 255,
		"fg": fg & 15,
		"bg": bg & 15,
	})
	queue_redraw()


func put_preview_text(x: int, y: int, text: String, fg: int = CP437.LGRAY, bg: int = CP437.BLACK, max_len: int = -1) -> void:
	if y < 0 or y >= rows:
		return
	var limit: int = text.length()
	if max_len >= 0 and max_len < limit:
		limit = max_len
	for i in range(limit):
		var cx: int = x + i
		if cx < 0:
			continue
		if cx >= cols:
			break
		add_preview_cell(cx, y, CP437.char_to_code(text.substr(i, 1)), fg, bg)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), CP437.color(CP437.BLACK), true)
	if _backbuffer_tex == null:
		return
	draw_texture_rect(_backbuffer_tex, Rect2(float(origin_x), float(origin_y), float(cols * cell_w), float(rows * cell_h)), false)
	if ttf_active and not _ttf_runs.is_empty():
		_draw_ttf_runs()
	var atlas_tex: Texture2D = _patched_atlas_tex if _patched_atlas_tex != null else _atlas
	if not _preview_cells.is_empty() and atlas_tex != null and _preview_palette.size() >= CP437.PALETTE_SIZE:
		for pc in _preview_cells:
			var cx: int = int(pc["x"])
			var cy: int = int(pc["y"])
			if cx < 0 or cx >= cols or cy < 0 or cy >= rows:
				continue
			var g: int = int(pc["glyph"]) & 255
			var fg_idx: int = int(pc["fg"]) & 15
			var bg_idx: int = int(pc["bg"]) & 15
			var dst := Rect2(float(cx * cell_w), float(cy * cell_h), float(cell_w), float(cell_h))
			draw_rect(dst, _preview_palette[bg_idx], true)
			if g != CP437.G_SPACE and g != CP437.G_NUL:
				var src := Rect2(
					float((g % ATLAS_COLS) * base_cell_w),
					float((g / ATLAS_COLS) * base_cell_h),
					float(base_cell_w),
					float(base_cell_h)
				)
				draw_texture_rect_region(atlas_tex, dst, src, _preview_palette[fg_idx], false)


## DF TrueType text rendering, replicating g_src/graphics.cpp addst +
## g_src/ttf_manager.cpp get_handle/get_texture:
## - A string is a list of colour segments (justify_cont ... final justify).
##   Our put_text runs carry that justification when the caller knows it;
##   otherwise cell-contiguous runs on a row group into one left-justified
##   string (menu key + ": label", rich footer segments).
## - Segments render pixel-contiguous proportional, NOT on mono cell x.
## - Evil hack (graphics.cpp): a segment starting ": " becomes ":\t";
##   the tab advances to the next tab stop of 2 em (em = 'M' maxx).
## - Centre/right offset (ttf_manager get_handle):
##     grid_width = ttf_width / tile_width
##     offset = right: text_width - grid_width
##              centre: (text_width - grid_width) / 2
##                      (+ 0.5 when text_width is odd)
##     grid_offset = int(offset), pixel_offset = int(frac(offset)*tile_width)
##   where text_width is the mono cell length of the whole string and
##   ttf_width its proportional pixel width (tab expansion included).
func _ttf_segment_parts(text: String) -> Array:
	# Returns [[kind, string], ...] kind 0=text, 1=tab. Applies ": " hack.
	var t: String = text
	if t.length() > 2 and t.substr(0, 2) == ": ":
		t = ":" + "\t" + t.substr(2)
	var parts: Array = []
	var cur: String = ""
	for i in range(t.length()):
		var ch: String = t.substr(i, 1)
		if ch == "\t":
			if not cur.is_empty():
				parts.append([0, cur])
				cur = ""
			parts.append([1, ""])
		else:
			cur += ch
	if not cur.is_empty():
		parts.append([0, cur])
	return parts


func _ttf_text_width_px(text: String, font_size: int) -> float:
	var key: String = str(font_size) + "|" + text
	var hit: Variant = _ttf_width_cache.get(key, -1.0)
	if float(hit) >= 0.0:
		return float(hit)
	var w: float = _ttf_font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x
	if _ttf_width_cache.size() >= 4096:
		_ttf_width_cache.clear()
	_ttf_width_cache[key] = w
	return w


func _draw_ttf_runs() -> void:
	if _ttf_font == null:
		# DF data/art/font.ttf (DejaVu Sans), bundled so metrics match.
		var ff := FontFile.new()
		if ff.load_dynamic_font("res://assets/fonts/font.ttf") == OK:
			_ttf_font = ff
		else:
			var sf := SystemFont.new()
			sf.font_names = PackedStringArray(["DejaVu Sans"])
			_ttf_font = sf
	# Largest point size <=20 fitting cell_h (ttf_manager.init ceiling rule).
	var font_size: int = 20
	while font_size > 1 and _ttf_font.get_height(font_size) > float(cell_h):
		font_size -= 1
	var em_width: float = _ttf_text_width_px("M", font_size)
	var tabstop: float = 2.0 * em_width
	# Group runs into DF strings.
	var groups: Array = []
	var cur_group: Array = []
	var cur_end_x: int = -1000000
	var cur_y: int = -1000000
	for run in _ttf_runs:
		var rx: int = int(run["x"])
		var ry: int = int(run["y"])
		var text: String = str(run["text"])
		var just: int = int(run.get("justify", JUSTIFY_LEFT))
		var contiguous: bool = (ry == cur_y and rx == cur_end_x)
		if not cur_group.is_empty() and not contiguous:
			groups.append(cur_group)
			cur_group = []
		cur_group.append(run)
		cur_y = ry
		cur_end_x = rx + text.length()
		# Centre/right closes a DF string. Left/contiguous runs keep
		# grouping: menu key (left) + ": label" is one string.
		if just == JUSTIFY_CENTER or just == JUSTIFY_RIGHT:
			groups.append(cur_group)
			cur_group = []
			cur_end_x = -1000000
	if not cur_group.is_empty():
		groups.append(cur_group)
	for group in groups:
		_draw_ttf_group(group, font_size, tabstop)


func _draw_ttf_group(group: Array, font_size: int, tabstop: float) -> void:
	if group.is_empty():
		return
	var first: Dictionary = group[0]
	var last: Dictionary = group[group.size() - 1]
	var gx: int = int(first["x"])
	var gy: int = int(first["y"])
	var justify: int = int(last.get("justify", JUSTIFY_LEFT))
	if justify == JUSTIFY_CONT:
		justify = JUSTIFY_LEFT
	# Mono text_width (cells) and proportional ttf_width (px), tab-aware.
	var text_width: int = 0
	var ttf_width: float = 0.0
	for run in group:
		var text: String = str(run["text"])
		text_width += text.length()
		for part in _ttf_segment_parts(text):
			if int(part[0]) == 1:
				# ttf_manager: tab_width = tabstop - ((w-1) % tabstop) + 1
				var w: int = int(ttf_width)
				ttf_width += tabstop - float((w - 1) % int(tabstop)) + 1.0
				text_width += 0  # tab already counted as the space cell
			else:
				ttf_width += _ttf_text_width_px(str(part[1]), font_size)
	# Heuristic justification for callers that centred/right-aligned by
	# mono cell maths without passing justify: exact centre of grid, or
	# ending at the right edge. Explicit justify always wins.
	if justify == JUSTIFY_LEFT and group.size() == 1 and not str(first["text"]).begins_with(": "):
		var centre_x: int = (cols - text_width) / 2
		if gx == centre_x and text_width >= 4 and gx > 2:
			justify = JUSTIFY_CENTER
		elif gx + text_width >= cols - 1 and gx > cols / 2:
			justify = JUSTIFY_RIGHT
	var offset: float = 0.0
	var grid_width: float = ttf_width / float(maxi(1, cell_w))
	if justify == JUSTIFY_RIGHT:
		offset = float(text_width) - grid_width
	elif justify == JUSTIFY_CENTER:
		offset = (float(text_width) - grid_width) / 2.0
		if text_width % 2 == 1:
			offset += 0.5
	var grid_offset: int = int(offset + 0.001) if offset >= 0.0 else int(offset)
	var pixel_offset: float = (offset - float(grid_offset)) * float(cell_w)
	var px: float = float(origin_x + (gx + grid_offset) * cell_w) + pixel_offset
	var start_px: float = px
	var baseline: float = float(origin_y + gy * cell_h) + _ttf_font.get_ascent(font_size)
	for run in group:
		var text: String = str(run["text"])
		var fg: int = int(run["fg"])
		for part in _ttf_segment_parts(text):
			if int(part[0]) == 1:
				# get_texture tab: xpos relative to string image start
				# (pixel_offset included there; use px-start_px+pixel_offset).
				var xpos: int = int(px - start_px + pixel_offset)
				var tw: float = tabstop - float((xpos - 1) % int(tabstop)) + 1.0
				px += tw
			else:
				var seg: String = str(part[1])
				draw_string(_ttf_font, Vector2(px, baseline), seg, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, CP437.color(fg))
				px += _ttf_text_width_px(seg, font_size)
