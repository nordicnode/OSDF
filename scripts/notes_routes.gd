class_name NotesRoutes
extends RefCounted

## Authoritative Classic Dwarf Fortress 0.47.05 specification for Points, Notes,
## Symbol Editing, and Patrol Routes (Shift+N menu).
##
## Ownership:
##   - Prompt 7.1 (this module): Note & route data model, editing rules, and N-menu spec.
##   - Later fortress-mode consumption (Prompt 105.2) and military patrol orders (Prompt 302.5)
##     read the exposed route identity, name, and ordered waypoint list without redefining keys.

const DEFAULT_SYMBOL := CP437.G_QUESTION # '?' (63)
const DEFAULT_FG := CP437.YELLOW         # 14
const DEFAULT_BG := CP437.BLACK          # 0
const DEFAULT_NOTE_NAME := "Note"
const MAX_NAME_LEN := 24
const MAX_TEXT_LEN := 80

## Classic DF 0.47.05: at most one note may occupy a given (x, y, z) tile.
## Placing a note on an already-occupied tile is disallowed (p is greyed out);
## existing notes are edited at the cursor via n, t, c, + - * / or removed via d.
const SINGLE_NOTE_PER_TILE := true

## Symbol editing parts cycled by 'c' in classic DF 0.47.05 order.
const SYMBOL_PARTS: Array[String] = ["symbol", "forecolor", "backcolor"]

## Pinned classic DF 0.47.05 step sizes for +, -, *, / in the N menu.
##   + / - : small step (+1 / -1)
##   * / / : large step (+10 / -10 for CP437 symbol 0..255; +4 / -4 for 16-colour slots 0..15)
const STEP_SIZES: Dictionary = {
	"symbol": {
		"small": 1,
		"large": 10,
		"min": 0,
		"max": 255,
		"count": 256,
		"verify_status": "pinned_0.47.05",
	},
	"forecolor": {
		"small": 1,
		"large": 4,
		"min": 0,
		"max": 15,
		"count": 16,
		"verify_status": "pinned_0.47.05",
	},
	"backcolor": {
		"small": 1,
		"large": 4,
		"min": 0,
		"max": 15,
		"count": 16,
		"verify_status": "pinned_0.47.05",
	},
}

## Pinned classic DF 0.47.05 rules table exported with save data for auditability.
const RULES: Dictionary = {
	"single_note_per_tile": SINGLE_NOTE_PER_TILE,
	"occupied_tile_rule": "disallow_duplicate",
	"route_center_rule": "selected_waypoint",
	"route_center_default_index": 0,
	"display_priority": "Note renders at its own z-level only over terrain/buildings/items/fluids using its exact CP437 glyph and 16-colour fg/bg. If a creature shares the tile, the cell alternates between creature and note so neither is hidden. Notes never delete, modify, or block any tile occupant.",
	"default_note_name": DEFAULT_NOTE_NAME,
	"verify_status": "pinned_0.47.05",
}


static func next_symbol_part(current: String) -> String:
	var idx: int = SYMBOL_PARTS.find(current)
	if idx < 0:
		return SYMBOL_PARTS[0]
	return SYMBOL_PARTS[(idx + 1) % SYMBOL_PARTS.size()]


static func part_label(part: String) -> String:
	match part:
		"symbol": return "Symbol"
		"forecolor": return "Forecolor"
		"backcolor": return "Backcolor"
		_: return "Symbol"


static func step_symbol_value(part: String, current: int, dir: int, is_large: bool) -> int:
	var cfg: Dictionary = STEP_SIZES.get(part, STEP_SIZES["symbol"])
	var step: int = int(cfg["large"]) if is_large else int(cfg["small"])
	var count: int = int(cfg["count"])
	var delta: int = step * (1 if dir >= 0 else -1)
	var next_val: int = (current + delta) % count
	if next_val < 0:
		next_val += count
	return next_val


static func normalize_note_name(raw: String) -> String:
	var trimmed: String = raw.strip_edges().substr(0, MAX_NAME_LEN)
	if trimmed.is_empty():
		return DEFAULT_NOTE_NAME
	return trimmed


static func normalize_note_text(raw: String) -> String:
	return raw.strip_edges().substr(0, MAX_TEXT_LEN)


static func normalize_route_name(raw: String, route_id: int) -> String:
	var trimmed: String = raw.strip_edges().substr(0, MAX_NAME_LEN)
	if trimmed.is_empty():
		return "Route %d" % maxi(1, route_id)
	return trimmed


static func waypoint_marker_glyph(wp_index: int) -> int:
	if wp_index >= 0 and wp_index < 9:
		return 49 + wp_index # '1'..'9'
	if wp_index >= 9 and wp_index < 35:
		return 65 + (wp_index - 9) # 'A'..'Z'
	return CP437.G_ASTERISK


static func export_spec() -> Dictionary:
	return {
		"default_symbol": DEFAULT_SYMBOL,
		"default_fg": DEFAULT_FG,
		"default_bg": DEFAULT_BG,
		"step_sizes": STEP_SIZES.duplicate(true),
		"rules": RULES.duplicate(true),
	}
