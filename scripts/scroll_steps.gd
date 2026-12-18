class_name ScrollSteps
extends RefCounted
## Prompt 7.4 sole owner: scroll steps + hotkey rename values.
## Evidence: genuine 0.47.05 interface.txt has CURSOR_*_FAST bindings
## [BIND:CURSOR_UP_FAST:REPEAT_FAST][SYM:1:8] etc (Shift+numpad), but NO
## SCROLL_STEP/SCROLL_PAGE/SCROLL_Z token in any init file (negative finding),
## so step amounts stay interim behind VRF IDs. No WASD, no shift-doubling, no page-scroll.
const NORMAL_STEP := 1
const Z_STEP := 1
const FAST_X := 10 # VRF-7.4-fast-scroll-step-x interim candidate non-classic
const FAST_Y := 10 # VRF-7.4-fast-scroll-step-y interim candidate non-classic
const FAST_Z := 1 # VRF-7.4-fast-scroll-step-z interim candidate non-classic
const RENAME_MAX := 32 # VRF-7.4-hotkey-rename-max interim candidate non-classic
const RENAME_MIN := 1
const CHARSET_LO := 32 # VRF-7.4-hotkey-rename-charset interim printable ASCII 32-126
const CHARSET_HI := 126
static func step_for(dir: Vector2i, fast: bool) -> Vector2i:
	if not fast: return dir * NORMAL_STEP
	return Vector2i(dir.x * FAST_X, dir.y * FAST_Y)
static func z_step(fast: bool) -> int: return FAST_Z if fast else Z_STEP
static func clamp_pos(p: Vector2i, lo: Vector2i, hi: Vector2i) -> Vector2i:
	return Vector2i(clampi(p.x, lo.x, hi.x), clampi(p.y, lo.y, hi.y)) # overshoot discarded, no wrap/bounce
static func rename_accept_char(current: String, ch: String) -> String:
	if ch.length() != 1: return current
	var c := ch.unicode_at(0)
	if c < CHARSET_LO or c > CHARSET_HI: return current
	if current.length() >= RENAME_MAX: return current # 33rd ignored, never truncates/replaces
	return current + ch
static func rename_confirm(previous: String, entered: String) -> String:
	return previous if entered.length() < RENAME_MIN else entered.left(RENAME_MAX)
