class_name LookActionKeys
extends RefCounted
## Prompt 15.1 sole owner: look-mode (k) action keys. Host 15, panel 15.2,
## geometry 15.3, naming 15.4, disclosure 15.5 cited, none restated.
## Genuine 0.47.05 interface.txt pins: D_LOOK k, D_LOOK_FORBID f,
## D_LOOK_DUMP d, D_LOOK_MELT m, D_LOOK_HIDE h, D_LOOK_FOLLOW F;
## arena-only D_LOOK_ARENA_* keys never fortress look actions.
## Blink/paging/lifetime interim PARTIAL: VRF-15.1-cursor-blink-period,
## VRF-15.1-selection-flash-period, VRF-15.1-owner-after-deadline-1.
const VERIFY := "VRF-15.1-cursor-blink-period"
const BINDS := {"enter":"k","forbid":"f","dump":"d","melt":"m","hide":"h","follow":"F"}
const FLAG_KEYS := {"f":"forbidden","d":"dump","m":"melt","h":"hide"}
const ARENA_ONLY := ["c","a","w","l"]
const BLINK_CYCLE := 100
const BLINK_HALF := 50
const SELECTION_FLASH_PERIOD := 0
const PAGE_RESERVE := 3
static func cursor_shown(graphical_tick: int) -> bool:
	return int(graphical_tick / BLINK_HALF) % 2 == 0
static func selection_steady(_graphical_tick: int) -> bool:
	return SELECTION_FLASH_PERIOD == 0
static func page_size(visible_rows: int) -> int:
	return maxi(1, visible_rows - PAGE_RESERVE)
static func page_move(sel: int, key: String, count: int, visible_rows: int) -> int:
	if count <= 0: return 0
	var d := 0
	match key:
		"+": d = 1
		"-": d = -1
		"*": d = page_size(visible_rows)
		"/": d = -page_size(visible_rows)
	# Genuine look-precision-identity (PASS 26/0): single-step
	# selection wraps past the last row back to the first (and
	# above the first to the last); page moves clamp (PARTIAL,
	# page wrap unproven). Matches LookPanel.browse.
	if absi(d) == 1:
		return posmod(sel + d, count)
	return clampi(sel + d, 0, count - 1)
static func move(pos: Vector3i, dx: int, dy: int, dz: int, fast: bool, w: int, h: int, depth: int) -> Vector3i:
	var step := 10 if fast else 1
	return Vector3i(clampi(pos.x + dx * step, 0, w - 1), clampi(pos.y + dy * step, 0, h - 1), clampi(pos.z + dz, 0, depth - 1))
static func enter_look(paused: bool) -> Dictionary:
	return {"mode":"look","paused":paused,"pause_changed":false,"job_issued":false}
static func exit_look(camera: Vector3i, paused: bool) -> Dictionary:
	return {"mode":"main","camera":camera,"camera_moved":false,"paused":paused,"pause_changed":false,"flags_cleared":false,"job_issued":false}
static func action_allowed(key: String, entry_kind: String, hidden: bool, arena: bool) -> bool:
	if hidden: return false
	if FLAG_KEYS.has(key): return entry_kind == "item"
	if key == "F": return entry_kind == "creature"
	if ARENA_ONLY.has(key): return arena
	return false
static func toggle_flag(item: Dictionary, key: String, hidden: bool) -> bool:
	if hidden or not FLAG_KEYS.has(key): return false
	var flag := str(FLAG_KEYS[key])
	item[flag] = not bool(item.get(flag, false))
	return true
static func rectangle_set(items: Array, key: String, value: bool) -> int:
	# Rectangles set/clear, never toggle: already-set stays set.
	if not FLAG_KEYS.has(key): return 0
	var flag := str(FLAG_KEYS[key])
	var n := 0
	for it in items:
		if bool(it.get(flag, false)) != value:
			it[flag] = value
			n += 1
	return n
static func display_name(base: String, item: Dictionary) -> String:
	# Forbidden braces are the visible toggle proof; other flags panel suffix.
	return "{" + base + "}" if bool(item.get("forbidden", false)) else base
static func lifetime(transition: String, target_alive: bool) -> String:
	if not target_alive:
		return "discharged_to_classic_starting_state_never_phantom"
	match transition:
		"load", "mode_switch":
			return "session_lived_reset_to_classic_starting_tile_interim"
		"detail_return":
			return "same_tile_and_selection_restored"
	return "refused"
static func census() -> Dictionary:
	return {"binds":BINDS.size(),"flag_keys":FLAG_KEYS.size(),"blink_cycle":BLINK_CYCLE,"blink_half":BLINK_HALF,"selection_flash":SELECTION_FLASH_PERIOD,"page_reserve":PAGE_RESERVE,"verify":VERIFY}
