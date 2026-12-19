class_name ChromeGrammar
extends RefCounted

## Prompt 8.8 — Chrome Text Grammar: Hints, Empty Forms, Spelling, Palette Names & v50 Watchlist.
## Extends Prompt 8.7 (ScreenChromeStandard).
##
## Visual style lock: Classic Dwarf Fortress 0.47.05 ASCII/CP437 8x12, 80x25 anchor (640x300),
## pure black background, strict 16-colour palette (CP437 slots 0..15), top-down map,
## right-hand menu, plain bottom announcements, keyboard-first, no v50 chrome.
##
## All strings and tables below are interim ("candidate project-chosen non-classic") until
## discharged by quoted Classic DF 0.47.05 evidence against their VRF-8.8-* register rows.

const PROMPT_OWNER := "8.8"
const EXTENDS_PROMPT := "8.7"
const INTERIM_LABEL := "candidate project-chosen non-classic"

## 11 greppable VRF-8.8-* IDs (3 correction rows + 8 main rows).
const VRF_8_8_HINT_TIMING_ID := "VRF-8.8-hint-timing"
const VRF_8_8_HINT_SELECTION_ID := "VRF-8.8-hint-selection"
const VRF_8_8_HINT_BUDGET_ID := "VRF-8.8-hint-budget"
const VRF_8_8_HINT_GRAMMAR_ID := "VRF-8.8-hint-grammar"
const VRF_8_8_ESC_VERBS_ID := "VRF-8.8-esc-verbs"
const VRF_8_8_SCROLL_SELECT_VERBS_ID := "VRF-8.8-scroll-select-verbs"
const VRF_8_8_EMPTY_FORMS_ID := "VRF-8.8-empty-forms"
const VRF_8_8_SPELLING_ID := "VRF-8.8-spelling"
const VRF_8_8_CANCELLED_SPELLING_ID := "VRF-8.8-cancelled-spelling"
const VRF_8_8_PALETTE_NAMES_ID := "VRF-8.8-palette-names"
const VRF_8_8_V50_WATCHLIST_ID := "VRF-8.8-v50-watchlist"

const ALL_PROMPT_8_8_VRF_IDS: Array[String] = [
	VRF_8_8_HINT_TIMING_ID,
	VRF_8_8_HINT_SELECTION_ID,
	VRF_8_8_HINT_BUDGET_ID,
	VRF_8_8_HINT_GRAMMAR_ID,
	VRF_8_8_ESC_VERBS_ID,
	VRF_8_8_SCROLL_SELECT_VERBS_ID,
	VRF_8_8_EMPTY_FORMS_ID,
	VRF_8_8_SPELLING_ID,
	VRF_8_8_CANCELLED_SPELLING_ID,
	VRF_8_8_PALETTE_NAMES_ID,
	VRF_8_8_V50_WATCHLIST_ID,
]

## ============================================================================
## 1. HINT TIMING & SELECTION (VRF-8.8-hint-timing, VRF-8.8-hint-selection)
## ============================================================================

const HINT_EVAL_ALLOWED_PHASES: Array[String] = ["tick_end", "render_end_of_tick"]
const HINT_DWELL_MODE := "none"
const HINT_ROTATION_DEFAULT := "none"
const HINT_PAIR_SEPARATOR := "  "
const HINT_CLIP_MARKER := ">"

## Esc verb candidate table (VRF-8.8-esc-verbs).
## Empty string means no Esc hint on that screen (main).
## Any context not in this table is underivable and requires a new VRF row.
const ESC_VERBS_TABLE: Dictionary = {
	"list": "Done",
	"reports": "Done",
	"menu": "Back",
	"submenu": "Back",
	"entry": "Return",
	"designation": "Return",
	"main": "",
	"confirmation": "Cancel",
	"look": "Done",
}

## +/- verb candidate table (VRF-8.8-scroll-select-verbs).
const PLUS_MINUS_VERBS_TABLE: Dictionary = {
	"list": "Scroll",
	"single_choice": "Select",
	"map": "Zoom",
}

## Enter verb candidate table (VRF-8.8-scroll-select-verbs).
const ENTER_VERBS_TABLE: Dictionary = {
	"list": "View",
	"menu": "Select",
	"entry": "Accept",
}

## Priority table selecting exactly one deterministic hint per (screen_id, state).
## Evaluated once at tick_end / render_end_of_tick with dwell = none and no sim/wall-clock rotation.
const HINT_PRIORITY_TABLE: Dictionary = {
	"main": [
		{"priority": 10, "when": "paused", "hint": "Space: Unpause  Tab: Layout  ?: Help"},
		{"priority": 20, "when": "default", "hint": "Space: Pause  Tab: Layout  ?: Help"},
	],
	"list": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "search_active", "hint": "Enter: View  Esc: Done"},
		{"priority": 30, "when": "default", "hint": "+/-: Scroll  Enter: View  Esc: Done"},
	],
	"reports": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "default", "hint": "+/-: Scroll  Enter: View  Esc: Done"},
	],
	"announcements": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "default", "hint": "+/-: Scroll  z: Zoom  Esc: Done"},
	],
	"units": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "default", "hint": "+/-: Scroll  Enter: View  Esc: Done"},
	],
	"jobs": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "default", "hint": "+/-: Scroll  Enter: View  Esc: Done"},
	],
	"items": [
		{"priority": 10, "when": "empty", "hint": "Esc: Done"},
		{"priority": 20, "when": "default", "hint": "+/-: Scroll  Enter: View  Esc: Done"},
	],
	"menu": [
		{"priority": 10, "when": "default", "hint": "Enter: Select  Esc: Back"},
	],
	"submenu": [
		{"priority": 10, "when": "default", "hint": "Enter: Select  Esc: Back"},
	],
	"entry": [
		{"priority": 10, "when": "default", "hint": "Enter: Accept  Esc: Return"},
	],
	"designation": [
		{"priority": 10, "when": "default", "hint": "Enter: Select  Esc: Return"},
	],
	"confirmation": [
		{"priority": 10, "when": "default", "hint": "Enter: Accept  Esc: Cancel"},
	],
	"look": [
		{"priority": 10, "when": "default", "hint": "+/-: Scroll  Esc: Done"},
	],
	"single_choice": [
		{"priority": 10, "when": "default", "hint": "+/-: Select  Enter: Select  Esc: Back"},
	],
	"map": [
		{"priority": 10, "when": "default", "hint": "+/-: Zoom  Esc: Done"},
	],
}

## ============================================================================
## 2. EMPTY FORMS (VRF-8.8-empty-forms)
## ============================================================================

## Full-list empty forms: "No <plural>." (first row, ordinary LGRAY colour, footer/title/indicator unchanged).
const EMPTY_LIST_FORMS: Dictionary = {
	"announcements": "No recent announcements.",
	"reports": "No recent reports.",
	"units": "No units in this category.",
	"jobs": "No jobs.",
	"items": "No items.",
}

const EMPTY_RIGHT_SECTION := "(none)"
const EMPTY_MENU := ""
const EMPTY_TEXT_FG := CP437.LGRAY
const EMPTY_TEXT_BG := CP437.BLACK

## ============================================================================
## 3. SPELLING & CANCELLED SPELLING (VRF-8.8-spelling, VRF-8.8-cancelled-spelling)
## ============================================================================

## Quoted Classic DF US spellings for player-facing strings verbatim.
const US_PLAYER_SPELLING_TERMS: Array[String] = [
	"Labor",
	"Armor",
	"Civilization",
	"Recenter",
]

## UK variants that must not replace quoted DF US spelling in player-facing strings.
const UK_DISALLOWED_PLAYER_VARIANTS: Dictionary = {
	"labour": "Labor",
	"armour": "Armor",
	"civilisation": "Civilization",
	"recentre": "Recenter",
}

## Interim candidate double-l digging cancellation string (VRF-8.8-cancelled-spelling).
const CANCELLED_DIGGING_STRING := "Digging designation cancelled"

## ============================================================================
## 4. PALETTE NAMES & v50 WATCHLIST (VRF-8.8-palette-names, VRF-8.8-v50-watchlist)
## ============================================================================

const PALETTE_PROSE_NAMES: Array[String] = ["grey", "dark grey", "light grey"]
const PALETTE_ALLOWED_GRAY_TOKENS: Array[String] = ["DGRAY", "LGRAY"]

## Labelled v50 watchlist (VRF-8.8-v50-watchlist): neither deleted nor promoted on suspicion.
const V50_WATCHLIST: Array[Dictionary] = [
	{
		"id": "watchlist_locations_occupations",
		"item": "Locations and Occupations",
		"vrf_id": VRF_8_8_V50_WATCHLIST_ID,
		"interim_status": INTERIM_LABEL,
		"watchlist_label": "v50-watchlist-candidate",
		"action": "neither_delete_nor_promote",
		"cites": "58.14",
	},
	{
		"id": "watchlist_tavern_library_temple_names",
		"item": "tavern/library/temple name fields",
		"vrf_id": VRF_8_8_V50_WATCHLIST_ID,
		"interim_status": INTERIM_LABEL,
		"watchlist_label": "v50-watchlist-candidate",
		"action": "neither_delete_nor_promote",
		"cites": "58.14",
	},
	{
		"id": "watchlist_guildhall_names",
		"item": "guildhall names",
		"vrf_id": VRF_8_8_V50_WATCHLIST_ID,
		"interim_status": INTERIM_LABEL,
		"watchlist_label": "v50-watchlist-candidate",
		"action": "neither_delete_nor_promote",
		"cites": "58.14",
	},
]


## ============================================================================
## HINT TIMING, SELECTION & BUDGET FUNCTIONS
## ============================================================================

static func validate_hint_timing(config: Dictionary) -> Dictionary:
	var errors: Array[String] = []
	var phase: String = str(config.get("eval_phase", "")).strip_edges().to_lower()
	var dwell: String = str(config.get("dwell", "")).strip_edges().to_lower()
	if phase == "per_change" or not (phase in HINT_EVAL_ALLOWED_PHASES):
		errors.append("REJECT_HINT_TIMING: eval_phase='%s' not in %s (per_change rejected)." % [phase, str(HINT_EVAL_ALLOWED_PHASES)])
	if dwell != HINT_DWELL_MODE:
		errors.append("REJECT_HINT_DWELL: dwell='%s' must explicitly be 'none'." % dwell)
	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_8_8_HINT_TIMING_ID,
		"errors": errors,
	}


static func validate_hint_rotation_policy(policy: Dictionary) -> Dictionary:
	var errors: Array[String] = []
	var mode: String = str(policy.get("mode", "none")).strip_edges().to_lower()
	if mode == "none":
		return {"ok": true, "vrf_id": VRF_8_8_HINT_SELECTION_ID, "errors": errors}
	if mode == "non_sim_stream":
		var period: int = int(policy.get("printed_period", 0))
		var reset_rule: String = str(policy.get("printed_reset", "")).strip_edges()
		if period <= 0 or reset_rule.is_empty():
			errors.append("REJECT_UNPRINTED_ROTATION: non_sim_stream rotation requires printed_period > 0 and printed_reset.")
	else:
		errors.append("REJECT_ROTATION_MODE: mode='%s' rejected (sim_rng, wall_clock, and unprinted rotation forbidden)." % mode)
	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_8_8_HINT_SELECTION_ID,
		"errors": errors,
	}


## Evaluates exactly one deterministic hint for (screen_id, state_flags) once at tick_end / render_end_of_tick.
static func evaluate_hint_at_end_of_tick(
	screen_id: String,
	state_flags: Dictionary = {},
	eval_phase: String = "tick_end",
	dwell_mode: String = "none"
) -> Dictionary:
	var timing_check: Dictionary = validate_hint_timing({"eval_phase": eval_phase, "dwell": dwell_mode})
	if not bool(timing_check["ok"]):
		return {
			"ok": false,
			"vrf_id": VRF_8_8_HINT_TIMING_ID,
			"hint": "",
			"errors": timing_check["errors"],
		}
	var sid: String = screen_id.strip_edges().to_lower()
	if not HINT_PRIORITY_TABLE.has(sid):
		return {
			"ok": false,
			"vrf_id": VRF_8_8_HINT_SELECTION_ID,
			"hint": "",
			"errors": ["UNDERIVABLE_SCREEN_HINT: screen_id='%s' has no priority table entry." % sid],
		}
	var rules: Array = HINT_PRIORITY_TABLE[sid]
	var selected_hint: String = ""
	var matched_when: String = ""
	var matched_priority: int = 999999
	for r_v in rules:
		var r: Dictionary = r_v
		var cond: String = str(r.get("when", "default"))
		var prio: int = int(r.get("priority", 999))
		var matches: bool = (cond == "default") or bool(state_flags.get(cond, false))
		if matches and prio < matched_priority:
			matched_priority = prio
			selected_hint = str(r.get("hint", ""))
			matched_when = cond
	var gram: Dictionary = validate_footer_hint(selected_hint)
	return {
		"ok": bool(gram["ok"]),
		"vrf_id": VRF_8_8_HINT_SELECTION_ID,
		"screen_id": sid,
		"hint": selected_hint,
		"matched_when": matched_when,
		"priority": matched_priority,
		"eval_phase": eval_phase,
		"dwell": dwell_mode,
		"errors": gram["errors"],
	}


## Verifies identical hint across save, load, and N=1000 idle ticks.
static func verify_hint_determinism_save_load_idle(
	screen_id: String,
	state_flags: Dictionary = {},
	idle_ticks: int = 1000
) -> Dictionary:
	var before_save: Dictionary = evaluate_hint_at_end_of_tick(screen_id, state_flags, "tick_end", "none")
	var saved_payload: Dictionary = {
		"screen_id": screen_id,
		"state_flags": state_flags.duplicate(true),
		"sim_tick": 0,
	}
	var json_blob: String = JSON.stringify(saved_payload)
	var parsed: Variant = JSON.parse_string(json_blob)
	var loaded: Dictionary = parsed if parsed is Dictionary else {}
	var loaded_screen: String = str(loaded.get("screen_id", ""))
	var loaded_flags: Dictionary = loaded.get("state_flags", {})
	var after_load: Dictionary = evaluate_hint_at_end_of_tick(loaded_screen, loaded_flags, "render_end_of_tick", "none")
	var drift_found: bool = false
	var after_idle_hint: String = str(after_load.get("hint", ""))
	for _t in range(idle_ticks):
		var step_res: Dictionary = evaluate_hint_at_end_of_tick(loaded_screen, loaded_flags, "tick_end", "none")
		after_idle_hint = str(step_res.get("hint", ""))
		if after_idle_hint != str(before_save.get("hint", "")):
			drift_found = true
			break
	var identical: bool = (
		bool(before_save.get("ok", false))
		and bool(after_load.get("ok", false))
		and not drift_found
		and str(before_save.get("hint", "")) == str(after_load.get("hint", ""))
		and str(before_save.get("hint", "")) == after_idle_hint
	)
	return {
		"ok": identical,
		"vrf_id": VRF_8_8_HINT_SELECTION_ID,
		"before_save": str(before_save.get("hint", "")),
		"after_load": str(after_load.get("hint", "")),
		"after_idle": after_idle_hint,
		"idle_ticks": idle_ticks,
	}


## Computes hint width & row budget derived strictly from Prompt 6.12 (FortressLayoutTable).
## Reserved rows are fixed per arrangement so map height NEVER changes with hint content.
static func compute_hint_budget(
	total_cols: int,
	total_rows: int,
	arrangement_name: String,
	announcement_rows: int = FortressLayoutTable.INTERIM_ANNOUNCEMENT_ROWS
) -> Dictionary:
	var arr: String = arrangement_name.strip_edges().to_lower()
	var menu_cols: int = FortressLayoutTable.MENU_PANE_COLS + 2
	if arr == "double":
		menu_cols = FortressLayoutTable.MENU_WIDE_PANE_COLS + 2
	elif arr == "hidden" or arr == "map_only":
		arr = "hidden"
		menu_cols = FortressLayoutTable.INTERIM_MENU_COLS_MAP_ONLY
	else:
		arr = "single"
		menu_cols = FortressLayoutTable.MENU_PANE_COLS + 2

	var cell_tbl: Dictionary = ScreenChromeStandard.compute_chrome_cell_table(
		total_cols, total_rows, menu_cols, announcement_rows, arr
	)
	var map_rows_fixed: int = int(cell_tbl["map_rows"])

	var width: int = 0
	var max_rows: int = 1
	var wrap_allowed: bool = false
	var wrap_indent: int = 0
	var clip_marker: bool = true
	var announcement_adjacent: bool = false

	if arr == "single":
		width = maxi(1, menu_cols - 2)          # exact menu pane 30
		max_rows = 2
		wrap_allowed = true
		wrap_indent = 2
		clip_marker = false
		announcement_adjacent = false
	elif arr == "double":
		width = maxi(1, menu_cols - 2)          # exact menu-wide pane 54
		max_rows = 1
		wrap_allowed = false
		wrap_indent = 0
		clip_marker = true
		announcement_adjacent = false
	else:
		width = maxi(1, total_cols - 2)         # total_cols - 2
		max_rows = 1
		wrap_allowed = false
		wrap_indent = 0
		clip_marker = true
		announcement_adjacent = true

	return {
		"vrf_id": VRF_8_8_HINT_BUDGET_ID,
		"geometry_source": "6.12",
		"arrangement": arr,
		"total_cols": total_cols,
		"total_rows": total_rows,
		"menu_cols": menu_cols,
		"width": width,
		"max_rows": max_rows,
		"reserved_rows": max_rows,
		"reserved_rows_fixed": true,
		"wrap": wrap_allowed,
		"indent": wrap_indent,
		"clip_marker": clip_marker,
		"announcement_adjacent": announcement_adjacent,
		"map_rows_fixed": map_rows_fixed,
	}


## Lays out a hint string into lines obeying compute_hint_budget() rules.
## Map height (map_rows_fixed) is invariant regardless of empty, short, or long hint text.
static func layout_hint_lines(hint_text: String, budget: Dictionary) -> Dictionary:
	var width: int = maxi(1, int(budget.get("width", 30)))
	var max_rows: int = maxi(1, int(budget.get("max_rows", 1)))
	var wrap_allowed: bool = bool(budget.get("wrap", false))
	var indent: int = maxi(0, int(budget.get("indent", 0)))
	var use_clip_marker: bool = bool(budget.get("clip_marker", true))
	var clean: String = hint_text.strip_edges()

	var lines: Array[String] = []
	var clipped: bool = false

	if clean.is_empty():
		return {
			"lines": lines,
			"row_count": 0,
			"reserved_rows": max_rows,
			"clipped": false,
			"map_rows_after": int(budget.get("map_rows_fixed", 0)),
			"vrf_id": VRF_8_8_HINT_BUDGET_ID,
		}

	if not wrap_allowed or max_rows == 1:
		if clean.length() <= width:
			lines.append(clean)
		else:
			clipped = true
			if use_clip_marker and width >= 2:
				lines.append(clean.substr(0, width - 1) + HINT_CLIP_MARKER)
			else:
				lines.append(clean.substr(0, width))
	else:
		# Single arrangement: wrap up to max_rows=2 with continuation indent=2.
		if clean.length() <= width:
			lines.append(clean)
		else:
			var split_at: int = clean.rfind(" ", width)
			if split_at <= 0:
				split_at = width
			var row1: String = clean.substr(0, split_at).strip_edges()
			var rem: String = clean.substr(split_at).strip_edges()
			lines.append(row1.substr(0, width))
			var pad: String = " ".repeat(indent)
			var row2_cap: int = maxi(1, width - indent)
			if rem.length() > row2_cap:
				clipped = true
				lines.append(pad + rem.substr(0, row2_cap))
			elif not rem.is_empty():
				lines.append(pad + rem)

	return {
		"lines": lines,
		"row_count": lines.size(),
		"reserved_rows": max_rows,
		"clipped": clipped,
		"map_rows_after": int(budget.get("map_rows_fixed", 0)),
		"vrf_id": VRF_8_8_HINT_BUDGET_ID,
	}


## ============================================================================
## FOOTER HINT GRAMMAR, ESC & SCROLL/SELECT VERBS
## ============================================================================

static func format_hint_pair(key: String, verb: String) -> String:
	var k: String = key.strip_edges()
	var v: String = verb.strip_edges()
	if k.is_empty() or v.is_empty():
		return ""
	return "%s: %s" % [k, v]


static func format_footer_hint(pairs: Array) -> String:
	var parts: Array[String] = []
	for p_v in pairs:
		if p_v is Array and (p_v as Array).size() >= 2:
			var p: Array = p_v
			var s: String = format_hint_pair(str(p[0]), str(p[1]))
			if not s.is_empty():
				parts.append(s)
		elif p_v is Dictionary:
			var d: Dictionary = p_v
			var s2: String = format_hint_pair(str(d.get("key", "")), str(d.get("verb", "")))
			if not s2.is_empty():
				parts.append(s2)
	return HINT_PAIR_SEPARATOR.join(parts)


static func _is_upper_ascii(ch: String) -> bool:
	if ch.is_empty():
		return false
	var code: int = ch.unicode_at(0)
	return code >= 65 and code <= 90


## Validates exact footer hint grammar (VRF-8.8-hint-grammar):
##   - Exact pair format "key: Verb" (colon + single space + capitalised verb)
##   - Pairs separated by exactly two spaces ("  ")
##   - No trailing punctuation / full stop ('.')
##   - Never "v:View" (or any key:Verb missing space after colon)
static func validate_footer_hint(hint: String) -> Dictionary:
	var errors: Array[String] = []
	if hint.is_empty():
		return {"ok": true, "vrf_id": VRF_8_8_HINT_GRAMMAR_ID, "pairs": [], "errors": errors}
	if hint != hint.strip_edges():
		errors.append("TRAILING_OR_LEADING_WHITESPACE: '%s'" % hint)
	if hint.ends_with("."):
		errors.append("TRAILING_FULL_STOP: footer hint must not end with '.': '%s'" % hint)
	if hint.find("v:View") != -1:
		errors.append("FORBIDDEN_V_VIEW: 'v:View' is never allowed.")
	if hint.find("   ") != -1:
		errors.append("SEPARATOR_OVER_TWO_SPACES: pairs must use exactly two spaces separator: '%s'" % hint)

	var segments: PackedStringArray = hint.split(HINT_PAIR_SEPARATOR)
	var parsed_pairs: Array[Dictionary] = []
	for seg in segments:
		if seg.is_empty():
			errors.append("EMPTY_PAIR_SEGMENT: '%s'" % hint)
			continue
		var cidx: int = seg.find(":")
		if cidx <= 0:
			errors.append("MISSING_COLON_IN_PAIR: '%s'" % seg)
			continue
		if cidx + 1 >= seg.length() or seg[cidx + 1] != " ":
			errors.append("MISSING_COLON_SPACE: expected 'key: Verb' in '%s'" % seg)
			continue
		if cidx + 2 < seg.length() and seg[cidx + 2] == " ":
			errors.append("DOUBLE_SPACE_AFTER_COLON: '%s'" % seg)
			continue
		var k: String = seg.substr(0, cidx)
		var v: String = seg.substr(cidx + 2)
		if k.find(" ") != -1:
			errors.append("KEY_CONTAINS_SPACE_OR_SINGLE_SPACE_SEP: '%s'" % seg)
		if v.is_empty() or not _is_upper_ascii(v.substr(0, 1)):
			errors.append("UNCAPITALISED_VERB: verb must start with capital letter in '%s'" % seg)
		if v.find(":") != -1:
			errors.append("SINGLE_SPACE_SEPARATOR_BETWEEN_PAIRS: '%s'" % seg)
		if v.ends_with("."):
			errors.append("TRAILING_FULL_STOP_IN_PAIR: '%s'" % seg)
		parsed_pairs.append({"key": k, "verb": v})

	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_8_8_HINT_GRAMMAR_ID,
		"pairs": parsed_pairs,
		"errors": errors,
	}


static func get_esc_verb(context: String) -> Dictionary:
	var ctx: String = context.strip_edges().to_lower()
	if not ESC_VERBS_TABLE.has(ctx):
		return {
			"ok": false,
			"vrf_id": VRF_8_8_ESC_VERBS_ID,
			"context": ctx,
			"verb": "",
			"error": "UNDERIVABLE_ESC_CONTEXT: '%s' requires a new VRF row." % ctx,
		}
	return {
		"ok": true,
		"vrf_id": VRF_8_8_ESC_VERBS_ID,
		"context": ctx,
		"verb": str(ESC_VERBS_TABLE[ctx]),
		"error": "",
	}


static func validate_esc_verb(context: String, verb: String) -> Dictionary:
	var lookup: Dictionary = get_esc_verb(context)
	if not bool(lookup["ok"]):
		return lookup
	var expected: String = str(lookup["verb"])
	if verb != expected:
		return {
			"ok": false,
			"vrf_id": VRF_8_8_ESC_VERBS_ID,
			"context": context,
			"expected": expected,
			"actual": verb,
			"error": "ESC_VERB_MISMATCH: context='%s' expected='%s' got='%s'." % [context, expected, verb],
		}
	return {
		"ok": true,
		"vrf_id": VRF_8_8_ESC_VERBS_ID,
		"context": context,
		"expected": expected,
		"actual": verb,
		"error": "",
	}


static func validate_scroll_select_verb(context: String, key: String, verb: String) -> Dictionary:
	var ctx: String = context.strip_edges().to_lower()
	var k: String = key.strip_edges()
	var expected: String = ""
	if k == "+/-":
		if not PLUS_MINUS_VERBS_TABLE.has(ctx):
			return {"ok": false, "vrf_id": VRF_8_8_SCROLL_SELECT_VERBS_ID, "error": "UNDERIVABLE_PLUS_MINUS_CONTEXT: '%s'" % ctx}
		expected = str(PLUS_MINUS_VERBS_TABLE[ctx])
	elif k == "Enter":
		if not ENTER_VERBS_TABLE.has(ctx):
			return {"ok": false, "vrf_id": VRF_8_8_SCROLL_SELECT_VERBS_ID, "error": "UNDERIVABLE_ENTER_CONTEXT: '%s'" % ctx}
		expected = str(ENTER_VERBS_TABLE[ctx])
	else:
		return {"ok": false, "vrf_id": VRF_8_8_SCROLL_SELECT_VERBS_ID, "error": "UNKNOWN_SCROLL_SELECT_KEY: '%s'" % k}
	if verb != expected:
		return {
			"ok": false,
			"vrf_id": VRF_8_8_SCROLL_SELECT_VERBS_ID,
			"expected": expected,
			"actual": verb,
			"error": "VERB_MISMATCH: key='%s' context='%s' expected='%s' got='%s'." % [k, ctx, expected, verb],
		}
	return {"ok": true, "vrf_id": VRF_8_8_SCROLL_SELECT_VERBS_ID, "expected": expected, "actual": verb, "error": ""}


## ============================================================================
## EMPTY FORMS (VRF-8.8-empty-forms)
## ============================================================================

static func get_empty_form(family: String, list_kind: String = "") -> Dictionary:
	var fam: String = family.strip_edges().to_lower()
	if fam == "list" or fam == "full_list":
		var lk: String = list_kind.strip_edges().to_lower()
		if not EMPTY_LIST_FORMS.has(lk):
			return {
				"ok": false,
				"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
				"text": "",
				"error": "UNDERIVABLE_EMPTY_LIST: list_kind='%s' not in named VRF-8.8-empty-forms table." % lk,
			}
		return {
			"ok": true,
			"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
			"family": "list",
			"text": str(EMPTY_LIST_FORMS[lk]),
			"fg": EMPTY_TEXT_FG,
			"bg": EMPTY_TEXT_BG,
			"first_row": true,
			"footer_title_indicator_unchanged": true,
		}
	elif fam == "right_section" or fam == "section":
		return {
			"ok": true,
			"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
			"family": "right_section",
			"text": EMPTY_RIGHT_SECTION,
			"fg": EMPTY_TEXT_FG,
			"bg": EMPTY_TEXT_BG,
			"first_row": true,
			"footer_title_indicator_unchanged": true,
		}
	elif fam == "menu":
		return {
			"ok": true,
			"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
			"family": "menu",
			"text": EMPTY_MENU,
			"fg": EMPTY_TEXT_FG,
			"bg": EMPTY_TEXT_BG,
			"first_row": true,
			"footer_title_indicator_unchanged": true,
		}
	return {
		"ok": false,
		"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
		"text": "",
		"error": "UNDERIVABLE_EMPTY_FAMILY: '%s'" % fam,
	}


static func validate_empty_form(family: String, actual_text: String, list_kind: String = "") -> Dictionary:
	var fam: String = family.strip_edges().to_lower()
	if fam == "menu" and actual_text == EMPTY_RIGHT_SECTION:
		return {"ok": false, "vrf_id": VRF_8_8_EMPTY_FORMS_ID, "error": "REJECT_MENU_NONE: menu empty form must be blank, never '(none)'."}
	if (fam == "right_section" or fam == "section") and actual_text.begins_with("No ") and actual_text.ends_with("."):
		return {"ok": false, "vrf_id": VRF_8_8_EMPTY_FORMS_ID, "error": "REJECT_SECTION_NO_PLURAL: right-column section must use '(none)', never 'No <plural>.'."}
	var expected_res: Dictionary = get_empty_form(fam, list_kind)
	if not bool(expected_res["ok"]):
		return expected_res
	var exp_txt: String = str(expected_res["text"])
	if actual_text != exp_txt:
		return {
			"ok": false,
			"vrf_id": VRF_8_8_EMPTY_FORMS_ID,
			"expected": exp_txt,
			"actual": actual_text,
			"error": "EMPTY_FORM_MISMATCH: family='%s' expected='%s' got='%s'." % [fam, exp_txt, actual_text],
		}
	return {"ok": true, "vrf_id": VRF_8_8_EMPTY_FORMS_ID, "expected": exp_txt, "actual": actual_text, "error": ""}


## ============================================================================
## SPELLING, PALETTE NAMES & v50 WATCHLIST VALIDATION
## ============================================================================

## Validates player-facing string spelling against VRF-8.8-spelling (DF US verbatim)
## and VRF-8.8-cancelled-spelling ("Digging designation cancelled" double-l).
## Does NOT auto-correct either way.
static func validate_player_spelling(text: String) -> Dictionary:
	var errors: Array[String] = []
	var lower: String = text.to_lower()
	var re := RegEx.new()
	for uk_word in UK_DISALLOWED_PLAYER_VARIANTS.keys():
		if re.compile("\\b" + str(uk_word) + "\\b") == OK:
			if re.search(lower) != null:
				errors.append("UK_SPELLING_IN_PLAYER_STRING: found '%s' (expected DF US '%s' verbatim)." % [str(uk_word), str(UK_DISALLOWED_PLAYER_VARIANTS[uk_word])])
	if lower.find("digging designation canceled") != -1:
		errors.append("SINGLE_L_CANCELLED: expected interim double-l '%s' (VRF-8.8-cancelled-spelling)." % CANCELLED_DIGGING_STRING)
	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_8_8_SPELLING_ID,
		"errors": errors,
	}


## Audits any text for case-insensitive 'gray' occurrences.
## Only DGRAY and LGRAY tokens are legal; prose must use grey / dark grey / light grey.
static func audit_gray_tokens_in_text(text: String) -> Dictionary:
	var violations: Array[String] = []
	var re := RegEx.new()
	if re.compile("(?i)[A-Za-z0-9_]*gray[A-Za-z0-9_]*") == OK:
		var matches: Array[RegExMatch] = re.search_all(text)
		for m in matches:
			var tok: String = m.get_string()
			if not (tok in PALETTE_ALLOWED_GRAY_TOKENS):
				violations.append("ILLEGAL_GRAY_OUTSIDE_TOKEN: '%s' (only DGRAY/LGRAY tokens allowed; prose uses grey/dark grey/light grey)." % tok)
	return {
		"ok": violations.is_empty(),
		"vrf_id": VRF_8_8_PALETTE_NAMES_ID,
		"violations": violations,
	}


static func validate_v50_watchlist() -> Dictionary:
	var errors: Array[String] = []
	var expected_items: Array[String] = [
		"Locations and Occupations",
		"tavern/library/temple name fields",
		"guildhall names",
	]
	var found_items: Array[String] = []
	for entry in V50_WATCHLIST:
		var item_name: String = str(entry.get("item", ""))
		found_items.append(item_name)
		if str(entry.get("watchlist_label", "")).strip_edges().is_empty():
			errors.append("UNLABELLED_WATCHLIST_ITEM: '%s'" % item_name)
		if str(entry.get("action", "")) != "neither_delete_nor_promote":
			errors.append("WATCHLIST_ACTION_DEFECT: '%s' must be neither_delete_nor_promote." % item_name)
		if str(entry.get("interim_status", "")) != INTERIM_LABEL:
			errors.append("WATCHLIST_INTERIM_DEFECT: '%s' must carry interim non-classic label." % item_name)
		if item_name == "guildhall names" and str(entry.get("cites", "")) != "58.14":
			errors.append("WATCHLIST_GUILDHALL_CITE: guildhall names must cite 58.14.")
	for req in expected_items:
		if not (req in found_items):
			errors.append("MISSING_WATCHLIST_ITEM: '%s'" % req)
	return {
		"ok": errors.is_empty(),
		"vrf_id": VRF_8_8_V50_WATCHLIST_ID,
		"count": V50_WATCHLIST.size(),
		"errors": errors,
	}
