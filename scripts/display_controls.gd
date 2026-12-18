class_name DisplayControls
extends RefCounted
## Exact classic DF 0.47.05 scroll/zoom/font behaviour.
## Evidence: genuine interface.txt + init.txt + shipped g_src/renderer_2d.hpp
## + live captures ~/workspace/df-recreation/zoom-capture (1600x900, 8x12 font).
##
## Bindings (interface.txt):
##   [BIND:ZOOM_IN:REPEAT_SLOW][BUTTON:0:5]   wheel DOWN zooms IN
##   [BIND:ZOOM_OUT:REPEAT_SLOW][BUTTON:0:4]  wheel UP zooms OUT
##   [BIND:ZOOM_RESET:REPEAT_NOT][SYM:0:F10]
##   [BIND:ZOOM_TOGGLE:REPEAT_NOT][SYM:2:F10] (no handler in g_src interface.cpp;
##                                             Shift+F10 still resets via F10)
##   [BIND:TOGGLE_TTF:REPEAT_NOT][SYM:0:F12]
##   [BIND:TOGGLE_FULLSCREEN][SYM:0:F11]
##   No [ or ] zoom binding: bracket zoom active by default = 0.
## Init (init.txt): [ZOOM_SPEED:10] grid units per notch,
##   [TRUETYPE:24] TTF on when vertical tile size >= 24px (YES/NO force),
##   [FONT:curses_640x300.png] 8x12 windowed, [FULLFONT:curses_800x600.png]
##   10x12 fullscreen. Zoom is GLOBAL (title/menu/list/fortress alike,
##   interface.cpp handles it before feeding the current screen); only
##   movies with overridden grid sizes ignore it. Wheel never scrolls a
##   list and never changes z in classic.
##
## Renderer maths (g_src/renderer_2d.hpp, verbatim logic):
##   natural_w = max(win_w/font_w,1), natural_h = max(win_h/font_h,1)
##   forced_steps adjusted so compute_zoom() grid is within
##     MIN_GRID 80x25 .. MAX_GRID 256x256.
##   compute_zoom: if font_w < font_h: w = natural_w+zoom_steps+forced,
##     h = int(natural_h * w/natural_w); else symmetric in h.
##     Clamped to 80..256 x 25..256 when clamp=true.
##   zoom_in: zoom_steps -= ZOOM_SPEED; zoom_out: += ZOOM_SPEED;
##     if clamped grid unchanged, zoom_steps reverts (silent bound).
##   reshape(grid): try_x = win_w/grid_w (int div);
##     try_y = min(try_x/font_w*font_h, win_h/grid_h);
##     try_x = min(try_x, try_y/font_h*font_w);
##     cell = (max(1,int(try_x)), max(1,int(try_y)));
##     actual grid = clamp(win/cell, 80..256, 25..256);
##     origin = (win - cell*grid)/2  (centred black space).
##   TTF active iff use_ttf==YES, or auto and TRUETYPE limit <= cell_h.
##   TTF point size: largest sz<=20 whose font height <= cell_h.
##
## Captured sequence at 1600x900, font 8x12 (natural 200x75):
##   in : 8x12,8x12,9x13,10x15,10x15,11x16,12x18,13x19,14x21,
##        16x24(TTF on),17x25,20x30,20x30(cap, grid 80x30)
##   out: 7x10,6x10,6x9,6x9,6x9,6x9,5x8,5x8,5x8,5x8,
##        4x7,4x7,4x7,4x7,4x6(cap-ish, grid clamped 256 wide)

const MIN_GRID_X := 80
const MAX_GRID_X := 256
const MIN_GRID_Y := 25
const MAX_GRID_Y := 256
const DEFAULT_ZOOM_SPEED := 10
const DEFAULT_TRUETYPE_LIMIT := 24
const WHEEL_ACTIVE_DEFAULT := 1
const BRACKET_ACTIVE_DEFAULT := 0
const BASE_CELL := [8, 12]
const OWNER_TABLE: Array = [
	["zoom_steps", "session", "not in save", "reset 0", "unchanged"],
	["fullscreen", "session", "not in save", "windowed per init", "unchanged"],
	["mouse_toggle", "config init.txt MOUSE", "not in save", "from init", "unchanged"],
	["ttf_mode", "config init.txt TRUETYPE + F12", "not in save", "from init", "unchanged"],
]

static func natural_grid(win_w: int, win_h: int, font_w: int, font_h: int) -> Vector2i:
	return Vector2i(maxi(win_w / maxi(font_w, 1), 1), maxi(win_h / maxi(font_h, 1), 1))

static func compute_zoom(natural: Vector2i, font_w: int, font_h: int, zoom_steps: int, forced_steps: int, clamp_grid: bool = false) -> Vector2i:
	var w: int
	var h: int
	if font_w < font_h:
		w = natural.x + zoom_steps + forced_steps
		h = int(float(natural.y) * (float(w) / float(maxi(natural.x, 1))))
	else:
		h = natural.y + zoom_steps + forced_steps
		w = int(float(natural.x) * (float(h) / float(maxi(natural.y, 1))))
	if clamp_grid:
		w = clampi(w, MIN_GRID_X, MAX_GRID_X)
		h = clampi(h, MIN_GRID_Y, MAX_GRID_Y)
	return Vector2i(w, h)

static func compute_forced_steps(natural: Vector2i, font_w: int, font_h: int, zoom_steps: int) -> int:
	var forced := 0
	var zoomed := compute_zoom(natural, font_w, font_h, zoom_steps, forced)
	while zoomed.x < MIN_GRID_X or zoomed.y < MIN_GRID_Y:
		forced += 1
		zoomed = compute_zoom(natural, font_w, font_h, zoom_steps, forced)
	while zoomed.x > MAX_GRID_X or zoomed.y > MAX_GRID_Y:
		forced -= 1
		zoomed = compute_zoom(natural, font_w, font_h, zoom_steps, forced)
	return forced

## Full reshape: returns grid/cell/origin/ttf for a window + font + zoom_steps.
static func reshape(win_w: int, win_h: int, font_w: int, font_h: int, zoom_steps: int) -> Dictionary:
	var natural := natural_grid(win_w, win_h, font_w, font_h)
	var forced := compute_forced_steps(natural, font_w, font_h, 0)
	var grid := compute_zoom(natural, font_w, font_h, zoom_steps, forced, true)
	var try_x: float = float(win_w / maxi(grid.x, 1))
	var try_y: float = minf(try_x / float(font_w) * float(font_h), float(win_h / maxi(grid.y, 1)))
	try_x = minf(try_x, try_y / float(font_h) * float(font_w))
	var cell := Vector2i(maxi(1, int(try_x)), maxi(1, int(try_y)))
	var actual := Vector2i(
		clampi(win_w / cell.x, MIN_GRID_X, MAX_GRID_X),
		clampi(win_h / cell.y, MIN_GRID_Y, MAX_GRID_Y))
	var origin := Vector2i((win_w - cell.x * actual.x) / 2, (win_h - cell.y * actual.y) / 2)
	return {
		"natural": natural, "forced_steps": forced, "zoom_grid": grid,
		"grid": actual, "cell": cell, "origin": origin,
	}

## One zoom command. dir +1 = zoom in (wheel down), -1 = zoom out (wheel up),
## 0 = reset. Returns new zoom_steps (reverts at bounds, exact g_src rule).
static func apply_zoom_steps(win_w: int, win_h: int, font_w: int, font_h: int, zoom_steps: int, dir: int, zoom_speed: int = DEFAULT_ZOOM_SPEED) -> int:
	if dir == 0:
		return 0
	var natural := natural_grid(win_w, win_h, font_w, font_h)
	var forced := compute_forced_steps(natural, font_w, font_h, 0)
	var before := compute_zoom(natural, font_w, font_h, zoom_steps, forced, true)
	var next_steps := zoom_steps - zoom_speed * signi(dir)
	var after := compute_zoom(natural, font_w, font_h, next_steps, forced, true)
	if after == before:
		return zoom_steps
	return next_steps

static func ttf_active(cell_h: int, truetype_value: String) -> bool:
	var v := truetype_value.strip_edges().to_upper()
	if v == "YES":
		return true
	if v == "NO":
		return false
	var limit := int(v) if v.is_valid_int() else DEFAULT_TRUETYPE_LIMIT
	return limit <= cell_h

## F12 TOGGLE_TTF state machine (interface.cpp): auto -> opposite of
## currently active; on -> off; off -> on. Returns new TRUETYPE value.
static func toggle_ttf(current_value: String, currently_active: bool) -> String:
	var v := current_value.strip_edges().to_upper()
	if v == "YES":
		return "NO"
	if v == "NO":
		return "YES"
	return "NO" if currently_active else "YES"

static func wheel_dir(button_index: int) -> int:
	# Godot MOUSE_BUTTON_WHEEL_DOWN=5 (BUTTON:0:5 ZOOM_IN),
	# MOUSE_BUTTON_WHEEL_UP=4 (BUTTON:0:4 ZOOM_OUT).
	if button_index == 5:
		return 1
	if button_index == 4:
		return -1
	return 0

static func signi(v: int) -> int:
	return 1 if v > 0 else (-1 if v < 0 else 0)

static func toggle_fullscreen(state: Dictionary) -> Dictionary:
	var out := state.duplicate()
	out["fullscreen"] = not bool(state.get("fullscreen", false))
	return out
