class_name TextEntry
extends RefCounted

# Explicit preload: no global class cache in fresh archive.
const CP437 = preload("res://scripts/cp437.gd")

## Single Shared Classic Dwarf Fortress 0.47.05 Text Entry Component.
##
## Guarantees:
##   - Every renameable/editable field in the game uses this exact component.
##   - Pinned DF 0.47.05 per-field maximum lengths, allowed character sets, and empty rules.
##   - Uniform cursor-editing key set: Left, Right, Home, End, Backspace, Delete, Enter, Esc.
##   - Classic CP437 diacritic/extended entry via:
##       1) Direct CP437 Unicode keystroke (e.g. ä, ö, ü, é, ñ),
##       2) Classic Alt+Numpad decimal CP437 code (e.g. Alt+132 -> ä, Alt+148 -> ö),
##       3) Classic Ctrl+D CP437 diacritic compose prefix (documented in field hint).
##   - Visible refusal of non-CP437, disallowed, or over-length input (never silently stores
##     replacement glyphs or overflows the menu column).
##   - Esc always restores previous_value verbatim without clearing or closing underlying menus.

## Exact supported editing & cursor-movement key set applied uniformly to every field.
const SUPPORTED_KEYS: Array[String] = [
	"Left", "Right", "Home", "End",
	"Backspace", "Delete",
	"Enter", "Esc",
	"Alt+Numpad (CP437 code)",
	"Ctrl+D (CP437 diacritic compose)",
	"Ctrl+G (Regenerate name where supported)",
]

## Pinned classic DF 0.47.05 catalogue of editable name/text fields.
## Every entry has an explicitly pinned max_len, allowed_set, empty_rule, and label.
const FIELD_SPECS: Dictionary = {
	"fortress_name": {
		"label": "Fortress Name",
		"max_len": 32,
		"allowed_set": "name_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"group_name": {
		"label": "Group Name",
		"max_len": 32,
		"allowed_set": "name_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"dwarf_nickname": {
		"label": "Dwarf Nickname",
		"max_len": 32,
		"allowed_set": "name_text",
		"empty_rule": "allow_blank",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"custom_profession": {
		"label": "Custom Profession",
		"max_len": 32,
		"allowed_set": "name_text",
		"empty_rule": "allow_blank",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"note_name": {
		"label": "Note Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "fallback_default",
		"fallback": "Note",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"note_text": {
		"label": "Note Text",
		"max_len": 256,
		"allowed_set": "cp437_text",
		"empty_rule": "allow_blank",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"patrol_route_name": {
		"label": "Patrol Route Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"burrow_name": {
		"label": "Burrow Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"stockpile_name": {
		"label": "Stockpile Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"location_name": {
		"label": "Location Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"squad_name": {
		"label": "Squad Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"uniform_name": {
		"label": "Uniform Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"work_order_name": {
		"label": "Work Order Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"macro_name": {
		"label": "Macro Name",
		"max_len": 32,
		"allowed_set": "filename_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"movie_name": {
		"label": "Movie Name",
		"max_len": 32,
		"allowed_set": "filename_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "candidate_interim_nonclassic_VRF-8.9-charset",
	},
	"hotkey_name": {
		"label": "Hotkey Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "fallback_default",
		"fallback": "Location",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"animal_name": {
		"label": "Animal Name",
		"max_len": 16,
		"allowed_set": "cp437_text",
		"empty_rule": "allow_blank",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"building_name": {
		"label": "Building Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "allow_blank",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"zone_name": {
		"label": "Zone Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
	"adventurer_name": {
		"label": "Adventurer Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"world_name": {
		"label": "World Name",
		"max_len": 32,
		"allowed_set": "cp437_text",
		"empty_rule": "keep_previous",
		"fallback": "",
		"supports_generate": true,
		"verify_status": "interim_VRF-8.5-max",
	},
	"world_seed": {
		"label": "World Seed",
		"max_len": 16,
		"allowed_set": "seed_alnum",
		"empty_rule": "keep_previous",
		"fallback": "1337",
		"supports_generate": false,
		"verify_status": "interim_VRF-8.5-max",
	},
}

## Classic CP437 diacritic compose table triggered by Ctrl+D followed by a key.
## Maps single ASCII letters/digits to authentic CP437 extended characters (128..165, 225).
const DIACRITIC_COMPOSE: Dictionary = {
	"a": "ä", "A": "Ä",
	"e": "ë", "E": "É",
	"i": "ï", "I": "î",
	"o": "ö", "O": "Ö",
	"u": "ü", "U": "Ü",
	"n": "ñ", "N": "Ñ",
	"c": "ç", "C": "Ç",
	"1": "á", "2": "é", "3": "í", "4": "ó", "5": "ú",
	"6": "â", "7": "ê", "8": "ô", "9": "û", "0": "å",
	"r": "Å", "s": "ß", "y": "ÿ", "g": "à", "h": "è",
}

var active: bool = false
var field_id: String = ""
var label: String = ""
var buffer: String = ""
var previous_value: String = ""
var fallback_value: String = ""
var cursor: int = 0
var max_len: int = 24
var allowed_set: String = "cp437_text"
var empty_rule: String = "keep_previous"
var supports_generate: bool = false
var context: Dictionary = {}

# Refusal / compose state
var last_error: String = ""
var error_seq: int = 0
var compose_mode: bool = false
var alt_numpad_digits: String = ""


static func get_spec(p_field_id: String) -> Dictionary:
	if FIELD_SPECS.has(p_field_id):
		return FIELD_SPECS[p_field_id]
	return {}


static func has_field(p_field_id: String) -> bool:
	return FIELD_SPECS.has(p_field_id)


static func get_max_len(p_field_id: String) -> int:
	if FIELD_SPECS.has(p_field_id):
		return int(FIELD_SPECS[p_field_id]["max_len"])
	return 24


static func is_char_allowed(ch: String, p_allowed_set: String) -> bool:
	if ch.length() != 1:
		return false
	if not CP437.is_cp437_char(ch):
		return false
	if p_allowed_set == "name_text" or p_allowed_set == "filename_text":
		# Prompt 8.9 interim [VRF-8.9-charset]: A-Z a-z 0-9 space hyphen
		# apostrophe; filename adds underscore. Diacritics refused visibly.
		var u2: int = ch.unicode_at(0)
		if (u2 >= 65 and u2 <= 90) or (u2 >= 97 and u2 <= 122) or (u2 >= 48 and u2 <= 57):
			return true
		if ch == " " or ch == "-" or ch == "'":
			return true
		return p_allowed_set == "filename_text" and ch == "_"
	if p_allowed_set == "seed_alnum":
		var u: int = ch.unicode_at(0)
		var is_digit: bool = (u >= 48 and u <= 57)
		var is_upper: bool = (u >= 65 and u <= 90)
		var is_lower: bool = (u >= 97 and u <= 122)
		return is_digit or is_upper or is_lower
	# Default "cp437_text": printable ASCII 32..126 + CP437 extended glyphs (128..254)
	var code: int = CP437.char_to_code(ch)
	return (code >= 32 and code <= 126) or (code >= 128 and code <= 254)


static func sanitize_for_field(p_field_id: String, raw: String, prev_val: String = "", p_fallback: String = "") -> String:
	var spec: Dictionary = get_spec(p_field_id)
	var mlen: int = int(spec.get("max_len", 24))
	var aset: String = str(spec.get("allowed_set", "cp437_text"))
	var erule: String = str(spec.get("empty_rule", "keep_previous"))
	var fb: String = p_fallback if not p_fallback.is_empty() else str(spec.get("fallback", ""))

	if aset == "name_text" or aset == "filename_text":
		# Prompt 8.9 entry-failure interim [VRF-8.9-text-entry-failure]:
		# paste flood / control / inadmissible refused whole, previous kept.
		if raw.length() > mlen:
			return prev_val.substr(0, mlen)
		for i in range(raw.length()):
			var uu: int = raw.unicode_at(i)
			if uu < 32 or uu == 127 or not is_char_allowed(raw[i], aset):
				return prev_val.substr(0, mlen)
		var trimmed: String = raw.strip_edges()
		if aset == "filename_text" and (trimmed.begins_with(".") or trimmed.contains("/") or trimmed.contains("\\")):
			return prev_val.substr(0, mlen)
	var cleaned: String = ""
	for i in range(raw.length()):
		var ch: String = raw[i]
		if is_char_allowed(ch, aset):
			cleaned += ch
			if cleaned.length() >= mlen:
				break
	cleaned = cleaned.strip_edges()

	if cleaned.is_empty():
		match erule:
			"allow_blank":
				return ""
			"fallback_default":
				if not fb.is_empty():
					return fb.substr(0, mlen)
				return prev_val.substr(0, mlen)
			_:
				# keep_previous
				var pclean: String = prev_val.strip_edges().substr(0, mlen)
				if not pclean.is_empty():
					return pclean
				return fb.substr(0, mlen)
	return cleaned


func open(p_field_id: String, initial_value: String, p_context: Dictionary = {}, custom_label: String = "", custom_fallback: String = "") -> void:
	var spec: Dictionary = get_spec(p_field_id)
	active = true
	field_id = p_field_id
	label = custom_label if not custom_label.is_empty() else str(spec.get("label", p_field_id))
	max_len = int(spec.get("max_len", 24))
	allowed_set = str(spec.get("allowed_set", "cp437_text"))
	empty_rule = str(spec.get("empty_rule", "keep_previous"))
	supports_generate = bool(spec.get("supports_generate", false))
	fallback_value = custom_fallback if not custom_fallback.is_empty() else str(spec.get("fallback", ""))
	previous_value = initial_value
	buffer = initial_value.substr(0, max_len)
	cursor = buffer.length()
	context = p_context.duplicate(true)
	last_error = ""
	compose_mode = false
	alt_numpad_digits = ""


func close() -> void:
	active = false
	field_id = ""
	compose_mode = false
	alt_numpad_digits = ""
	last_error = ""


func set_candidate(new_text: String) -> void:
	buffer = new_text.substr(0, max_len)
	cursor = buffer.length()
	last_error = ""
	compose_mode = false


func _reject(reason: String) -> Dictionary:
	last_error = reason
	error_seq += 1
	return {"action": "rejected", "reason": reason}


func _insert_char(ch: String) -> Dictionary:
	if ch.length() != 1:
		return _reject("Invalid character")
	if not CP437.is_cp437_char(ch):
		return _reject("Refused: non-CP437 char")
	if not is_char_allowed(ch, allowed_set):
		if allowed_set == "seed_alnum":
			return _reject("Refused: A-Z and 0-9 only")
		return _reject("Refused: disallowed char")
	if buffer.length() >= max_len:
		return _reject("Max length (%d) reached" % max_len)
	buffer = buffer.substr(0, cursor) + ch + buffer.substr(cursor)
	cursor += 1
	last_error = ""
	return {"action": "edited"}


## Handles a key press or release event while active.
## Returns a Dictionary with "action":
##   - "none"       : ignored key
##   - "edited"     : buffer or cursor changed
##   - "rejected"   : invalid/non-CP437/overlong character refused visibly
##   - "confirm"    : Enter pressed -> includes "value", "field_id", "context"
##   - "cancel"     : Esc pressed -> includes "previous_value", "field_id", "context"
##   - "regenerate" : Ctrl+G pressed on a generatable field
func handle_key_event(ev: InputEventKey) -> Dictionary:
	if not active:
		return {"action": "none"}

	var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode

	# Alt release finishes Alt+Numpad CP437 decimal code entry (classic DOS/DF 0.47.05)
	if not ev.pressed:
		if kc == KEY_ALT and not alt_numpad_digits.is_empty():
			var code: int = int(alt_numpad_digits)
			alt_numpad_digits = ""
			if (code >= 32 and code <= 126) or (code >= 128 and code <= 254):
				var ch: String = CP437.code_to_char(code)
				if ch != " " or code == 32:
					return _insert_char(ch)
			return _reject("Refused: CP437 code %d invalid" % code)
		return {"action": "none"}

	# Alt+Numpad digit accumulation while Alt is held
	if ev.alt_pressed and not ev.ctrl_pressed:
		var digit: int = -1
		if kc >= KEY_KP_0 and kc <= KEY_KP_9:
			digit = kc - KEY_KP_0
		elif kc >= KEY_0 and kc <= KEY_9:
			digit = kc - KEY_0
		if digit >= 0:
			if alt_numpad_digits.length() < 3:
				alt_numpad_digits += str(digit)
				last_error = "Alt+%s..." % alt_numpad_digits
			return {"action": "edited"}

	# Escape cancels compose mode first, otherwise cancels the field and restores previous_value
	if kc == KEY_ESCAPE:
		if compose_mode:
			compose_mode = false
			last_error = ""
			return {"action": "edited"}
		var prev: String = previous_value
		var fid: String = field_id
		var ctx: Dictionary = context.duplicate(true)
		close()
		return {"action": "cancel", "previous_value": prev, "field_id": fid, "context": ctx}

	# Enter confirms and applies per-field empty-value rules
	if kc == KEY_ENTER or kc == KEY_KP_ENTER:
		compose_mode = false
		var final_val: String = sanitize_for_field(field_id, buffer, previous_value, fallback_value)
		var fid: String = field_id
		var ctx: Dictionary = context.duplicate(true)
		close()
		return {"action": "confirm", "value": final_val, "field_id": fid, "context": ctx}

	# Ctrl+D toggles classic CP437 diacritic compose prefix
	if ev.ctrl_pressed and kc == KEY_D:
		compose_mode = not compose_mode
		last_error = "Compose CP437: a/e/i/o/u/n/c/1-0" if compose_mode else ""
		return {"action": "edited"}

	# Ctrl+G requests a new generated name candidate (only on generatable fields)
	if ev.ctrl_pressed and kc == KEY_G:
		if supports_generate:
			compose_mode = false
			last_error = ""
			return {"action": "regenerate", "field_id": field_id, "context": context.duplicate(true)}
		return _reject("No generator for this field")

	# Uniform cursor movement keys (never leave the field)
	if kc == KEY_LEFT:
		compose_mode = false
		cursor = maxi(0, cursor - 1)
		last_error = ""
		return {"action": "edited"}
	if kc == KEY_RIGHT:
		compose_mode = false
		cursor = mini(buffer.length(), cursor + 1)
		last_error = ""
		return {"action": "edited"}
	if kc == KEY_HOME:
		compose_mode = false
		cursor = 0
		last_error = ""
		return {"action": "edited"}
	if kc == KEY_END:
		compose_mode = false
		cursor = buffer.length()
		last_error = ""
		return {"action": "edited"}

	# Backspace deletes before cursor; Delete deletes at cursor
	if kc == KEY_BACKSPACE:
		compose_mode = false
		if cursor > 0:
			buffer = buffer.substr(0, cursor - 1) + buffer.substr(cursor)
			cursor -= 1
			last_error = ""
			return {"action": "edited"}
		return {"action": "none"}
	if kc == KEY_DELETE:
		compose_mode = false
		if cursor < buffer.length():
			buffer = buffer.substr(0, cursor) + buffer.substr(cursor + 1)
			last_error = ""
			return {"action": "edited"}
		return {"action": "none"}

	# Ignore bare modifier keys
	if kc in [KEY_SHIFT, KEY_CTRL, KEY_ALT, KEY_META, KEY_CAPSLOCK, KEY_TAB]:
		return {"action": "none"}

	if ev.ctrl_pressed or ev.meta_pressed:
		return {"action": "none"}

	# Resolve typed character (honoring Shift/case and direct Unicode)
	var typed_ch: String = _resolve_typed_char(ev)
	if typed_ch.is_empty():
		if ev.unicode > 0:
			return _reject("Refused: non-CP437 char")
		return {"action": "none"}

	if compose_mode:
		compose_mode = false
		if DIACRITIC_COMPOSE.has(typed_ch):
			return _insert_char(str(DIACRITIC_COMPOSE[typed_ch]))
		return _reject("Refused: unknown compose '%s'" % typed_ch)

	return _insert_char(typed_ch)


static func _resolve_typed_char(ev: InputEventKey) -> String:
	if ev.unicode > 0:
		if ev.unicode < 32 or ev.unicode == 127:
			return ""
		return char(ev.unicode)
	var kc: int = ev.keycode if ev.keycode != KEY_NONE else ev.physical_keycode
	var shift: bool = ev.shift_pressed or Input.is_key_pressed(KEY_SHIFT)
	if kc == KEY_SPACE:
		return " "
	if kc >= KEY_A and kc <= KEY_Z:
		return char(kc) if shift else char(kc + 32)
	if kc >= KEY_0 and kc <= KEY_9:
		if not shift:
			return char(kc)
		match kc:
			KEY_1: return "!"
			KEY_2: return "@"
			KEY_3: return "#"
			KEY_4: return "$"
			KEY_5: return "%"
			KEY_6: return "^"
			KEY_7: return "&"
			KEY_8: return "*"
			KEY_9: return "("
			KEY_0: return ")"
		return ""
	match kc:
		KEY_MINUS: return "_" if shift else "-"
		KEY_EQUAL: return "+" if shift else "="
		KEY_COMMA: return "<" if shift else ","
		KEY_PERIOD: return ">" if shift else "."
		KEY_SLASH: return "?" if shift else "/"
		KEY_SEMICOLON: return ":" if shift else ";"
		KEY_APOSTROPHE: return "\"" if shift else "'"
		KEY_BRACKETLEFT: return "{" if shift else "["
		KEY_BRACKETRIGHT: return "}" if shift else "]"
		KEY_BACKSLASH: return "|" if shift else "\\"
		KEY_QUOTELEFT: return "~" if shift else "`"
	return ""


## Computes horizontally-scrolled viewport slice so long values never overflow
## the right-hand menu column or wrap into the map.
func get_visible_slice(view_w: int) -> Dictionary:
	var w: int = maxi(4, view_w)
	var cur: int = clampi(cursor, 0, buffer.length())
	var scroll_x: int = 0
	if cur >= w:
		scroll_x = cur - w + 1
	var max_scroll: int = maxi(0, buffer.length() - w + 1)
	scroll_x = clampi(scroll_x, 0, max_scroll)
	var visible_text: String = buffer.substr(scroll_x, w)
	return {
		"text": visible_text,
		"scroll_x": scroll_x,
		"cursor_col": clampi(cur - scroll_x, 0, w - 1),
		"has_left_more": scroll_x > 0,
		"has_right_more": (scroll_x + w) < buffer.length(),
	}


static func export_spec() -> Dictionary:
	return {
		"supported_keys": SUPPORTED_KEYS.duplicate(),
		"diacritic_method": "Alt+Numpad CP437 decimal code or Ctrl+D compose prefix",
		"fields": FIELD_SPECS.duplicate(true),
	}
