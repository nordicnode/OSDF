class_name NameForms
extends RefCounted

## Prompt 8.9 — Name forms by unit class and surface; text-field charset.
## Single owner of name-form grammar file-wide. Every form below is a
## candidate interim, project-chosen, NON-CLASSIC, behind its VRF-8.9-* row
## until quoted genuine 0.47.05 evidence discharges it (replicate, or waive
## with a Prompt 28.10 row). While any row is open, consumers report PARTIAL.

const PROMPT_OWNER := "8.9"

const VRF_IDS: Array[String] = [
	"VRF-8.9-name-forms",
	"VRF-8.9-nickname-precedence",
	"VRF-8.9-noble-precedence",
	"VRF-8.9-article-use",
	"VRF-8.9-year-form",
	"VRF-8.9-charset",
	"VRF-8.9-diacritic-input",
	"VRF-8.9-filename-legality",
	"VRF-8.9-composite-name-limits",
	"VRF-8.9-rename-commit-timing",
	"VRF-8.9-name-regeneration",
	"VRF-8.9-name-load",
	"VRF-8.9-field-geometry",
	"VRF-8.9-text-entry-failure",
]

## Printed maxima per field class (interim, non-classic). No dangling citation:
## nickname 32 cites Prompt 8.5 interim verbatim; macro/movie 32 cites 26.3;
## custom profession, generated surname and title maxima are printed here
## because 8.9 owns composite limits [VRF-8.9-composite-name-limits].
const FIELD_MAXIMA: Dictionary = {
	"nickname": 32,
	"custom_profession": 32,
	"surname": 32,
	"title": 32,
	"fortress_name": 32,
	"group_name": 32,
	"macro_name": 32,
	"movie_name": 32,
}

## Surface widths in cells (interim). Narrowest surface = 32 (menu column).
const SURFACE_WIDTHS: Dictionary = {
	"announcement": 80,
	"cancellation": 80,
	"units": 48,
	"jobs": 48,
	"look": 32,
	"reports": 80,
	"legends": 80,
}

## Composite clip order per surface class (interim, hard cut, no marker,
## citing Prompt 8.10 for marker ruling): first listed truncates first.
const CLIP_ORDER: Dictionary = {
	"nickname_surname_custom": ["custom_profession", "surname", "nickname"],
	"name_title": ["title", "name"],
}

## Charset per field class (interim): exactly A-Z a-z 0-9 space hyphen
## apostrophe; macro/movie add underscore. Everything else refused visibly.
const CHARSET_CLASSES: Dictionary = {
	"nickname": "name_text",
	"custom_profession": "name_text",
	"fortress_name": "name_text",
	"group_name": "name_text",
	"macro_name": "filename_text",
	"movie_name": "filename_text",
}

## Empty-confirm ruling per field class (interim): nickname/custom clear;
## fortress/group/macro/movie refuse and keep previous. Never a default.
const EMPTY_CONFIRM: Dictionary = {
	"nickname": "clear",
	"custom_profession": "clear",
	"fortress_name": "refuse_keep_previous",
	"group_name": "refuse_keep_previous",
	"macro_name": "refuse_keep_previous",
	"movie_name": "refuse_keep_previous",
}

const SURFACES: Array[String] = [
	"announcement", "cancellation", "units", "jobs", "look", "reports", "legends",
]


static func is_char_allowed_for_class(field_class: String, ch: String) -> bool:
	if ch.length() != 1:
		return false
	var u: int = ch.unicode_at(0)
	if (u >= 65 and u <= 90) or (u >= 97 and u <= 122) or (u >= 48 and u <= 57):
		return true
	if ch == " " or ch == "-" or ch == "'":
		return true
	if str(CHARSET_CLASSES.get(field_class, "")) == "filename_text" and ch == "_":
		return true
	return false


static func _display_name(u: Dictionary, surface: String) -> String:
	# Nickname replaces first name except legends (birth name) and baby.
	var first: String = str(u.get("first_name", ""))
	var surname: String = str(u.get("surname", ""))
	var nickname: String = str(u.get("nickname", ""))
	var cls: String = str(u.get("unit_class", "adult_citizen"))
	if nickname != "" and surface != "legends" and cls != "baby":
		first = nickname
	if surname == "":
		return first
	if first == "":
		return surname
	return first + " " + surname


static func _profession_slot(u: Dictionary, surface: String) -> String:
	if surface == "legends":
		return str(u.get("profession", ""))
	var custom: String = str(u.get("custom_profession", ""))
	if custom != "":
		return custom
	return str(u.get("profession", ""))


## Name-form table: unit class x surface. Untabled surface/class returns ""
## (a defect for the caller, never an invented form).
static func render(u: Dictionary, surface: String) -> String:
	if surface not in SURFACES:
		return ""
	var cls: String = str(u.get("unit_class", "adult_citizen"))
	var name: String = _display_name(u, surface)
	var prof: String = _profession_slot(u, surface)
	var species: String = str(u.get("species", ""))
	match cls:
		"adult_citizen":
			if surface in ["announcement", "cancellation", "look"]:
				return name if prof == "" else name + ", " + prof
			return name
		"child", "baby":
			return name
		"pet":
			if surface in ["announcement", "look"]:
				return name if species == "" else name + ", " + species
			return name
		"wild_animal":
			return "the " + species
		"named_wild_animal":
			return name
		"corpse":
			if surface in ["look", "reports"]:
				if bool(u.get("named_citizen", false)):
					return name + "'s corpse"
				return species + " corpse"
			if surface == "announcement":
				return name
			return name
		"visitor", "resident":
			if surface == "announcement":
				var slot: String = prof
				if bool(u.get("species_prefix", false)) and species != "":
					slot = species + " " + prof
				return name if slot.strip_edges() == "" else name + ", " + slot.strip_edges()
			return name
		"noble":
			if surface in ["announcement", "units"]:
				var title: String = str(u.get("title", ""))
				return name if title == "" else name + ", " + title
			return name
		"dead", "missing":
			return name
		"ghost":
			if surface in ["announcement", "look"] and name == "":
				return "Ghostly " + prof
			return name
	return ""


## Composite clip: components dict + separators, width in cells, clip order
## list (first truncates first). Hard cut, no marker. Separators print only
## when the following component survives non-empty.
static func clip_composite(parts: Array, separators: Array, clip_order: Array, width: int) -> String:
	var texts: Dictionary = {}
	for p in parts:
		texts[str(p[0])] = str(p[1])
	var render_parts := func() -> String:
		var out: String = ""
		for i in range(parts.size()):
			var t2: String = str(texts.get(str(parts[i][0]), ""))
			if i > 0 and t2 != "" and out != "":
				out += str(separators[i - 1])
			out += t2
		return out
	while render_parts.call().length() > width:
		var clipped: bool = false
		for key in clip_order:
			var t3: String = str(texts.get(str(key), ""))
			if t3 != "":
				texts[str(key)] = t3.substr(0, t3.length() - 1)
				clipped = true
				break
		if not clipped:
			break
	return render_parts.call().substr(0, width)


static func render_narrow_composite(nickname: String, surname: String, custom: String, width: int) -> String:
	return clip_composite(
		[["nickname", nickname], ["surname", surname], ["custom_profession", custom]],
		[" ", ", "],
		CLIP_ORDER["nickname_surname_custom"],
		width)


static func render_narrow_title(name: String, title: String, width: int) -> String:
	return clip_composite(
		[["name", name], ["title", title]], [", "], CLIP_ORDER["name_title"], width)


## Year interim: bare integer, no padding/separator, unbounded width;
## consuming column overflow = hard cut at column width [VRF-8.9-year-form].
static func render_year(year: int, column_width: int = 0) -> String:
	var s: String = str(year)
	if column_width > 0:
		return s.substr(0, column_width)
	return s


## Entry-time validation (interim): rejection is visible (feedback string),
## over-maximum paste refused whole, control bytes never stored/rendered,
## empty per EMPTY_CONFIRM, normalisation twin accepted with shown
## disambiguator, never silently merged.
static func validate_entry(field_class: String, raw: String, previous: String, existing: Array = []) -> Dictionary:
	var max_len: int = int(FIELD_MAXIMA.get(field_class, 32))
	for i in range(raw.length()):
		var u: int = raw.unicode_at(i)
		if u < 32 or u == 127:
			return {"ok": false, "value": previous, "feedback": "Refused: control character"}
	if raw.length() > max_len:
		return {"ok": false, "value": previous,
			"feedback": "Refused: longer than %d characters" % max_len}
	for i in range(raw.length()):
		if not is_char_allowed_for_class(field_class, raw[i]):
			return {"ok": false, "value": previous,
				"feedback": "Refused: character not allowed in this field"}
	var value: String = raw.strip_edges()
	if str(CHARSET_CLASSES.get(field_class, "")) == "filename_text":
		if value.begins_with(".") or value.contains("/") or value.contains("\\"):
			return {"ok": false, "value": previous, "feedback": "Refused: illegal filename"}
	if value == "":
		if str(EMPTY_CONFIRM.get(field_class, "")) == "clear":
			return {"ok": true, "value": "", "feedback": "", "display": ""}
		return {"ok": false, "value": previous, "feedback": "Refused: name required"}
	var norm: String = value.to_lower().replace("  ", " ")
	var display: String = value
	var n: int = 2
	for e in existing:
		if str(e).to_lower().replace("  ", " ") == norm:
			display = value + " (%d)" % n
			n += 1
	return {"ok": true, "value": value, "feedback": "", "display": display}


## Field geometry (interim): 1 char = 1 cell, window scrolls minimum needed
## to show cursor cell, never recentres, cursor clamps [0, length].
static func field_window(text: String, cursor: int, width: int, prev_offset: int) -> Dictionary:
	var cur: int = clampi(cursor, 0, text.length())
	var offset: int = prev_offset
	if cur < offset:
		offset = cur
	if cur >= offset + width:
		offset = cur - width + 1
	offset = clampi(offset, 0, maxi(0, text.length() + 1 - width))
	return {
		"visible": text.substr(offset, width).rpad(width),
		"offset": offset,
		"cursor_col": cur - offset,
	}


## Rename commit timing (interim): commit applies at next tick boundary;
## announcements minted before keep old stored string, at/after carry new;
## field holds simulation paused while open. Stored strings never re-derived.
class RenameSession:
	extends RefCounted
	var current_name: String
	var pending_name: String = ""
	var commit_tick: int = -1
	var field_open: bool = false
	var sim_paused_by_field: bool = false

	func _init(initial: String) -> void:
		current_name = initial

	func open_field() -> void:
		field_open = true
		sim_paused_by_field = true

	func cancel_field() -> String:
		field_open = false
		sim_paused_by_field = false
		return current_name

	func confirm_rename(new_name: String, tick: int) -> void:
		pending_name = new_name
		commit_tick = tick + 1
		field_open = false
		sim_paused_by_field = false

	func mint_announcement(tick: int) -> String:
		if pending_name != "" and tick >= commit_tick:
			current_name = pending_name
			pending_name = ""
		return current_name


## Regeneration (interim): display-form only, draws only on non-simulation
## stream; reopen draws nothing; cancel restores prior name AND stream
## position; unbounded-but-inert.
class RegenSession:
	extends RefCounted
	var prior_name: String
	var candidate: String
	var _snapshot: Array = []

	func _init(prior: String) -> void:
		prior_name = prior
		candidate = prior

	func open_field(rng: SeededRng) -> void:
		_snapshot = [rng.s0, rng.s1, rng.s2, rng.s3, rng.calls]

	func regenerate(rng: SeededRng) -> String:
		candidate = NameGenerator.generate_dwarf_name(rng)
		return candidate

	func cancel(rng: SeededRng) -> String:
		if _snapshot.size() == 5:
			rng.s0 = int(_snapshot[0])
			rng.s1 = int(_snapshot[1])
			rng.s2 = int(_snapshot[2])
			rng.s3 = int(_snapshot[3])
			rng.calls = int(_snapshot[4])
		candidate = prior_name
		return prior_name


## Load rules (interim): custom name stored verbatim CP437 bytes + length;
## generated name stored as components; display substitution "?" for
## inadmissible glyphs, stored value never truncated/transliterated;
## display truncation never alters stored; collisions shown disambiguator.
static func store_custom_name(value: String) -> Dictionary:
	var bytes := PackedByteArray()
	for i in range(value.length()):
		bytes.append(CP437.char_to_code(value[i]) & 0xFF)
	return {"kind": "custom", "bytes": bytes, "length": value.length()}


static func load_display(stored: Dictionary, field_class: String, max_display: int = 0) -> Dictionary:
	var bytes: PackedByteArray = stored.get("bytes", PackedByteArray())
	var raw: String = ""
	for b in bytes:
		raw += CP437.code_to_char(int(b))
	var display: String = ""
	for i in range(raw.length()):
		display += raw[i] if is_char_allowed_for_class(field_class, raw[i]) else "?"
	var shown: String = display
	if max_display > 0:
		shown = display.substr(0, max_display)
	return {"stored_bytes": bytes, "stored_length": int(stored.get("length", bytes.size())),
		"display": shown, "edit_value": raw}


static func disambiguate_displays(displays: Array) -> Array:
	var seen: Dictionary = {}
	var out: Array = []
	for d in displays:
		var s: String = str(d)
		if seen.has(s):
			var n: int = int(seen[s]) + 1
			seen[s] = n
			out.append(s + " (%d)" % n)
		else:
			seen[s] = 1
			out.append(s)
	return out
