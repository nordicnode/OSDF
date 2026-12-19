class_name ScreenChromeStandard
extends RefCounted

## Prompt 8.7 — Screen-Chrome Standard (Canonical, Interim Candidate Non-Classic).
##
## Visual style lock: Classic Dwarf Fortress 0.47.05 ASCII/CP437 8x12, 80x25 anchor (640x300),
## pure black background, strict 16-colour palette (CP437 slots 0..15), top-down map,
## right-hand menu, plain bottom announcements, keyboard-first, no v50/v52 chrome.
##
## Single canonical owner for:
##   1. 4x8 = 32 CHR-<FAMILY>-<LEG> constants & CHR_TABLE across families MENU, LIST, TEXT, ENTRY
##      and legs selector, indicator, reservation, paging, search, cursor, truncation, empty.
##      No silent/blank legs; non-applicable legs explicitly print "none".
##   2. Per-arrangement cell-coordinate table derived from total_cols, total_rows, menu_cols,
##      announcement_rows (citing Prompt 6.12 FortressLayoutTable), never hardcoded 80x25.
##      Overlap precedence: announcements > indicator_11_5 > chrome_hints > map.
##      Chrome never overwrites menu; truncation clips right marker and never wraps into map.
##      Zero chrome drawn in map when menu arrangement is hidden.
##   3. Stable selector identity (VRF-8.7-selector-identity): stored/restored by stable
##      entity/entry ID (never row index); deleted selected falls back to next survivor in
##      list order (never index-clamping to a stranger).
##   4. Session-only search/filter state per screen unless printed; cleared on load and mode switch.
##   5. Successor-leg helpers:
##      - VRF-2.4-derived-state-fate (spatial caches derived never authoritative/stored tile-lists;
##        job ID + goal + ADMT version; load rebuild & revalidate; invalid -> pinned 12.23 cancel;
##        ADMT mismatch -> full invalidation).
##      - VRF-6.12-geometry-persistence (window/cell config, Tab printed, camera/cursor saved &
##        clamped to embark without revealing, minimap printed; load clamps nearest lawful).
##      - VRF-6.13-restoration (Tab/cursor restoration per route: load, unretire, reclaim,
##        adventure same/different site; nearest lawful, never reveal/centre unless printed).

const PROMPT_OWNER := "8.7"
const INTERIM_LABEL := "candidate non-classic"
const GEOMETRY_SOURCE := "6.12"
const GEOMETRY_IDENTITY_CITED := "6.13"

## Greppable VRF IDs owned by 8.7 and successor legs.
const VRF_8_7_CHR_MENU_ID := "VRF-8.7-chr-menu"
const VRF_8_7_CHR_LIST_ID := "VRF-8.7-chr-list"
const VRF_8_7_CHR_TEXT_ID := "VRF-8.7-chr-text"
const VRF_8_7_CHR_ENTRY_ID := "VRF-8.7-chr-entry"
const VRF_8_7_SELECTOR_IDENTITY_ID := "VRF-8.7-selector-identity"
const VRF_8_7_CHROME_CELLS_ID := "VRF-8.7-chrome-cells"
const VRF_2_4_DERIVED_STATE_FATE_ID := "VRF-2.4-derived-state-fate"
const VRF_6_12_GEOMETRY_PERSISTENCE_ID := "VRF-6.12-geometry-persistence"
const VRF_6_13_RESTORATION_ID := "VRF-6.13-restoration"

const ALL_PROMPT_8_7_VRF_IDS: Array[String] = [
	VRF_8_7_CHR_MENU_ID,
	VRF_8_7_CHR_LIST_ID,
	VRF_8_7_CHR_TEXT_ID,
	VRF_8_7_CHR_ENTRY_ID,
	VRF_8_7_SELECTOR_IDENTITY_ID,
	VRF_8_7_CHROME_CELLS_ID,
	VRF_2_4_DERIVED_STATE_FATE_ID,
	VRF_6_12_GEOMETRY_PERSISTENCE_ID,
	VRF_6_13_RESTORATION_ID,
]

## Families (4) and legs (8) -> 4x8 = 32 CHR IDs.
const CHR_FAMILIES: Array[String] = ["MENU", "LIST", "TEXT", "ENTRY"]
const CHR_LEGS: Array[String] = [
	"selector",
	"indicator",
	"reservation",
	"paging",
	"search",
	"cursor",
	"truncation",
	"empty",
]

## 32 canonical CHR-<FAMILY>-<LEG> constants.
const CHR_MENU_SELECTOR := "CHR-MENU-selector"
const CHR_MENU_INDICATOR := "CHR-MENU-indicator"
const CHR_MENU_RESERVATION := "CHR-MENU-reservation"
const CHR_MENU_PAGING := "CHR-MENU-paging"
const CHR_MENU_SEARCH := "CHR-MENU-search"
const CHR_MENU_CURSOR := "CHR-MENU-cursor"
const CHR_MENU_TRUNCATION := "CHR-MENU-truncation"
const CHR_MENU_EMPTY := "CHR-MENU-empty"

const CHR_LIST_SELECTOR := "CHR-LIST-selector"
const CHR_LIST_INDICATOR := "CHR-LIST-indicator"
const CHR_LIST_RESERVATION := "CHR-LIST-reservation"
const CHR_LIST_PAGING := "CHR-LIST-paging"
const CHR_LIST_SEARCH := "CHR-LIST-search"
const CHR_LIST_CURSOR := "CHR-LIST-cursor"
const CHR_LIST_TRUNCATION := "CHR-LIST-truncation"
const CHR_LIST_EMPTY := "CHR-LIST-empty"

const CHR_TEXT_SELECTOR := "CHR-TEXT-selector"
const CHR_TEXT_INDICATOR := "CHR-TEXT-indicator"
const CHR_TEXT_RESERVATION := "CHR-TEXT-reservation"
const CHR_TEXT_PAGING := "CHR-TEXT-paging"
const CHR_TEXT_SEARCH := "CHR-TEXT-search"
const CHR_TEXT_CURSOR := "CHR-TEXT-cursor"
const CHR_TEXT_TRUNCATION := "CHR-TEXT-truncation"
const CHR_TEXT_EMPTY := "CHR-TEXT-empty"

const CHR_ENTRY_SELECTOR := "CHR-ENTRY-selector"
const CHR_ENTRY_INDICATOR := "CHR-ENTRY-indicator"
const CHR_ENTRY_RESERVATION := "CHR-ENTRY-reservation"
const CHR_ENTRY_PAGING := "CHR-ENTRY-paging"
const CHR_ENTRY_SEARCH := "CHR-ENTRY-search"
const CHR_ENTRY_CURSOR := "CHR-ENTRY-cursor"
const CHR_ENTRY_TRUNCATION := "CHR-ENTRY-truncation"
const CHR_ENTRY_EMPTY := "CHR-ENTRY-empty"

const CHR_IDS: Array[String] = [
	CHR_MENU_SELECTOR, CHR_MENU_INDICATOR, CHR_MENU_RESERVATION, CHR_MENU_PAGING,
	CHR_MENU_SEARCH, CHR_MENU_CURSOR, CHR_MENU_TRUNCATION, CHR_MENU_EMPTY,
	CHR_LIST_SELECTOR, CHR_LIST_INDICATOR, CHR_LIST_RESERVATION, CHR_LIST_PAGING,
	CHR_LIST_SEARCH, CHR_LIST_CURSOR, CHR_LIST_TRUNCATION, CHR_LIST_EMPTY,
	CHR_TEXT_SELECTOR, CHR_TEXT_INDICATOR, CHR_TEXT_RESERVATION, CHR_TEXT_PAGING,
	CHR_TEXT_SEARCH, CHR_TEXT_CURSOR, CHR_TEXT_TRUNCATION, CHR_TEXT_EMPTY,
	CHR_ENTRY_SELECTOR, CHR_ENTRY_INDICATOR, CHR_ENTRY_RESERVATION, CHR_ENTRY_PAGING,
	CHR_ENTRY_SEARCH, CHR_ENTRY_CURSOR, CHR_ENTRY_TRUNCATION, CHR_ENTRY_EMPTY,
]

## Overlap precedence (highest to lowest): announcements > indicator_11_5 > chrome_hints > map.
const OVERLAP_PRECEDENCE: Array[String] = [
	"announcements",
	"indicator_11_5",
	"chrome_hints",
	"map",
]

## Palette & glyph constants (strictly within CP437 0..15 palette slots).
const LIST_SELECTOR_GLYPH := CP437.G_GREATER        # '>' (62)
const LIST_SELECTOR_FG := CP437.LGREEN              # light green col 0
const LIST_SELECTED_FG := CP437.WHITE               # selected white, no inversion
const LIST_UNSELECTED_FG := CP437.LGRAY             # unselected light grey
const LIST_INDICATOR_FG := CP437.LGRAY              # right footer light grey
const LIST_SEARCH_FG := CP437.WHITE                 # "Search: " white
const LIST_EMPTY_FG := CP437.LGRAY                  # empty string col 2 light grey
const MENU_HOTKEY_FG := CP437.LGREEN                # hotkey colour citing 8.6
const MENU_LABEL_FG := CP437.LGRAY                  # label light grey
const TEXT_BODY_FG := CP437.LGRAY                   # text body light grey
const TEXT_INDICATOR_FG := CP437.LGRAY              # "Page n/N" right footer light grey
const ENTRY_CURSOR_GLYPH := CP437.G_BLOCK_FULL      # glyph 219 (█)
const ENTRY_CURSOR_FG := CP437.LGREEN               # light green
const ENTRY_CURSOR_BLINK_MS := 500                  # 500 ms blink period
const CHROME_BG := CP437.BLACK                      # pure black background

## Authoritative 4x8 = 32 CHR_TABLE (interim candidate non-classic; no silent/blank legs).
const CHR_TABLE: Dictionary = {
	# ---- MENU (VRF-8.7-chr-menu) ----
	CHR_MENU_SELECTOR: {
		"id": CHR_MENU_SELECTOR,
		"family": "MENU",
		"leg": "selector",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none; hotkey only, colour per 8.6 (CP437.LGREEN hotkey accent on CP437.BLACK)",
		"hotkey_fg": MENU_HOTKEY_FG,
		"label_fg": MENU_LABEL_FG,
		"bg": CHROME_BG,
		"cites": ["8.6"],
	},
	CHR_MENU_INDICATOR: {
		"id": CHR_MENU_INDICATOR,
		"family": "MENU",
		"leg": "indicator",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none; no scrollbar",
		"has_scrollbar": false,
	},
	CHR_MENU_RESERVATION: {
		"id": CHR_MENU_RESERVATION,
		"family": "MENU",
		"leg": "reservation",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "header=0, footer=0",
		"header_rows": 0,
		"footer_rows": 0,
	},
	CHR_MENU_PAGING: {
		"id": CHR_MENU_PAGING,
		"family": "MENU",
		"leg": "paging",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none; overflow handled by 8.6 truncation",
		"cites": ["8.6"],
	},
	CHR_MENU_SEARCH: {
		"id": CHR_MENU_SEARCH,
		"family": "MENU",
		"leg": "search",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_MENU_CURSOR: {
		"id": CHR_MENU_CURSOR,
		"family": "MENU",
		"leg": "cursor",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_MENU_TRUNCATION: {
		"id": CHR_MENU_TRUNCATION,
		"family": "MENU",
		"leg": "truncation",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "hard cut at menu_cols; no ellipsis, no wrap",
		"mode": "hard_cut",
		"ellipsis": false,
		"wrap": false,
	},
	CHR_MENU_EMPTY: {
		"id": CHR_MENU_EMPTY,
		"family": "MENU",
		"leg": "empty",
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "blank; conditional omit/swap per screen owners",
	},

	# ---- LIST (VRF-8.7-chr-list) ----
	CHR_LIST_SELECTOR: {
		"id": CHR_LIST_SELECTOR,
		"family": "LIST",
		"leg": "selector",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "cols 0-1: '>' light green col 0, blank col 1, content col 2; selected white, unselected light grey, no inversion; stable entity/entry ID never row index (VRF-8.7-selector-identity)",
		"selector_col": 0,
		"gap_col": 1,
		"content_col": 2,
		"glyph": LIST_SELECTOR_GLYPH,
		"selector_fg": LIST_SELECTOR_FG,
		"selected_fg": LIST_SELECTED_FG,
		"unselected_fg": LIST_UNSELECTED_FG,
		"bg": CHROME_BG,
		"inversion": false,
		"identity_vrf": VRF_8_7_SELECTOR_IDENTITY_ID,
	},
	CHR_LIST_INDICATOR: {
		"id": CHR_LIST_INDICATOR,
		"family": "LIST",
		"leg": "indicator",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "no scrollbar; n/N right footer light grey always shown, 0/0 when empty",
		"has_scrollbar": false,
		"format": "%d/%d",
		"empty_format": "0/0",
		"align": "right",
		"fg": LIST_INDICATOR_FG,
		"bg": CHROME_BG,
	},
	CHR_LIST_RESERVATION: {
		"id": CHR_LIST_RESERVATION,
		"family": "LIST",
		"leg": "reservation",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "header=2, footer=2, page_rows = rows - 4",
		"header_rows": 2,
		"footer_rows": 2,
		"page_formula": "rows - 4",
	},
	CHR_LIST_PAGING: {
		"id": CHR_LIST_PAGING,
		"family": "LIST",
		"leg": "paging",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "Up/Down 1, PageUp/PageDown page_rows, Home/End; clamp never wrap; keep selection visible with minimum scroll",
		"wrap_ends": false,
		"min_scroll": true,
	},
	CHR_LIST_SEARCH: {
		"id": CHR_LIST_SEARCH,
		"family": "LIST",
		"leg": "search",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "declared screens only; 'Search: ' white, case-insensitive substring live filter, Esc clear, Enter keep; session-only cleared on load and mode switch",
		"prefix": "Search: ",
		"fg": LIST_SEARCH_FG,
		"bg": CHROME_BG,
		"case_insensitive": true,
		"live": true,
		"session_only": true,
	},
	CHR_LIST_CURSOR: {
		"id": CHR_LIST_CURSOR,
		"family": "LIST",
		"leg": "cursor",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none outside search",
	},
	CHR_LIST_TRUNCATION: {
		"id": CHR_LIST_TRUNCATION,
		"family": "LIST",
		"leg": "truncation",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "hard cut at column/pane right edge; columns never shift, never wrap into map",
		"mode": "hard_cut",
		"columns_shift": false,
		"wrap": false,
	},
	CHR_LIST_EMPTY: {
		"id": CHR_LIST_EMPTY,
		"family": "LIST",
		"leg": "empty",
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "own empty string at col 2 light grey with 0/0 footer indicator",
		"col": 2,
		"fg": LIST_EMPTY_FG,
		"bg": CHROME_BG,
		"indicator": "0/0",
	},

	# ---- TEXT (VRF-8.7-chr-text) ----
	CHR_TEXT_SELECTOR: {
		"id": CHR_TEXT_SELECTOR,
		"family": "TEXT",
		"leg": "selector",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_TEXT_INDICATOR: {
		"id": CHR_TEXT_INDICATOR,
		"family": "TEXT",
		"leg": "indicator",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "no scrollbar; 'Page n/N' right footer light grey always shown",
		"has_scrollbar": false,
		"format": "Page %d/%d",
		"align": "right",
		"fg": TEXT_INDICATOR_FG,
		"bg": CHROME_BG,
	},
	CHR_TEXT_RESERVATION: {
		"id": CHR_TEXT_RESERVATION,
		"family": "TEXT",
		"leg": "reservation",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "header=1, footer=2, body_rows = rows - 3",
		"header_rows": 1,
		"footer_rows": 2,
		"body_formula": "rows - 3",
	},
	CHR_TEXT_PAGING: {
		"id": CHR_TEXT_PAGING,
		"family": "TEXT",
		"leg": "paging",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "PageUp/PageDown/Space step by body_rows; clamp never wrap; last page part-filled",
		"wrap_ends": false,
		"part_filled_last_page": true,
	},
	CHR_TEXT_SEARCH: {
		"id": CHR_TEXT_SEARCH,
		"family": "TEXT",
		"leg": "search",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none; when declared by screen, verbatim CHR-LIST-search rules",
	},
	CHR_TEXT_CURSOR: {
		"id": CHR_TEXT_CURSOR,
		"family": "TEXT",
		"leg": "cursor",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_TEXT_TRUNCATION: {
		"id": CHR_TEXT_TRUNCATION,
		"family": "TEXT",
		"leg": "truncation",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "word-wrap at width - 2 with indent 2; hard-cut long words exceeding wrap width",
		"mode": "word_wrap",
		"indent": 2,
		"width_offset": 2,
		"hard_cut_long_words": true,
	},
	CHR_TEXT_EMPTY: {
		"id": CHR_TEXT_EMPTY,
		"family": "TEXT",
		"leg": "empty",
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "own empty string at col 2 light grey",
		"col": 2,
		"fg": TEXT_BODY_FG,
		"bg": CHROME_BG,
	},

	# ---- ENTRY (VRF-8.7-chr-entry) ----
	CHR_ENTRY_SELECTOR: {
		"id": CHR_ENTRY_SELECTOR,
		"family": "ENTRY",
		"leg": "selector",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_ENTRY_INDICATOR: {
		"id": CHR_ENTRY_INDICATOR,
		"family": "ENTRY",
		"leg": "indicator",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_ENTRY_RESERVATION: {
		"id": CHR_ENTRY_RESERVATION,
		"family": "ENTRY",
		"leg": "reservation",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "1 row: label + space + field of declared width",
		"reserved_rows": 1,
		"label_gap_cols": 1,
	},
	CHR_ENTRY_PAGING: {
		"id": CHR_ENTRY_PAGING,
		"family": "ENTRY",
		"leg": "paging",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_ENTRY_SEARCH: {
		"id": CHR_ENTRY_SEARCH,
		"family": "ENTRY",
		"leg": "search",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "none",
	},
	CHR_ENTRY_CURSOR: {
		"id": CHR_ENTRY_CURSOR,
		"family": "ENTRY",
		"leg": "cursor",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "glyph 219 (CP437.G_BLOCK_FULL) light green blink 500ms; after last char or on overwritten char at max_len",
		"glyph": ENTRY_CURSOR_GLYPH,
		"fg": ENTRY_CURSOR_FG,
		"bg": CHROME_BG,
		"blink_ms": ENTRY_CURSOR_BLINK_MS,
	},
	CHR_ENTRY_TRUNCATION: {
		"id": CHR_ENTRY_TRUNCATION,
		"family": "ENTRY",
		"leg": "truncation",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "no wrap; horizontal scroll within declared field width; max_len and charset per flow",
		"wrap": false,
		"horizontal_scroll": true,
	},
	CHR_ENTRY_EMPTY: {
		"id": CHR_ENTRY_EMPTY,
		"family": "ENTRY",
		"leg": "empty",
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"interim_status": INTERIM_LABEL,
		"spec": "label + space + cursor; Enter confirm, Esc cancel restore, Backspace/Delete, Left/Right/Home/End",
	},
}

## Current ADMT version tag for VRF-2.4-derived-state-fate validation.
const CURRENT_ADMT_VERSION := "2.4-admt-v1"
const PINNED_CANCELLATION_OWNER := "12.23"

## Persistence classes table for VRF-6.12-geometry-persistence.
const GEOMETRY_PERSISTENCE_CLASSES: Dictionary = {
	"window_cell_config": {
		"storage": "config",
		"persisted_in_save": false,
		"vrf_id": VRF_6_12_GEOMETRY_PERSISTENCE_ID,
		"rule": "Window/cell size persisted in init.txt config; load clamps grid cleanly.",
	},
	"tab_arrangement": {
		"storage": "printed_per_route",
		"persisted_in_save": false,
		"vrf_id": VRF_6_12_GEOMETRY_PERSISTENCE_ID,
		"rule": "Tab arrangement resets to printed route default (0 on load); never carried across save/load.",
	},
	"camera_cursor": {
		"storage": "save",
		"persisted_in_save": true,
		"vrf_id": VRF_6_12_GEOMETRY_PERSISTENCE_ID,
		"rule": "Camera and cursor saved in world save; load clamps to nearest lawful embark tile and NEVER reveals unrevealed tiles.",
	},
	"minimap": {
		"storage": "printed_derived",
		"persisted_in_save": false,
		"vrf_id": VRF_6_12_GEOMETRY_PERSISTENCE_ID,
		"rule": "Minimap visibility printed from Tab arrangement; contents derived strictly from revealed tiles.",
	},
}

## Session-only search/filter store keyed by screen_id (cleared on load and mode switch).
static var _session_search_filters: Dictionary = {}


## ============================================================================
## 1. CHR TABLE LOOKUP & VALIDATION
## ============================================================================

static func get_chr_entry(chr_id: String) -> Dictionary:
	return CHR_TABLE.get(chr_id, {})


static func is_valid_palette_slot(slot: int) -> bool:
	return slot >= 0 and slot < CP437.PALETTE_SIZE


static func validate_chr_table() -> Dictionary:
	var errors: Array[String] = []
	if CHR_IDS.size() != 32:
		errors.append("CHR_IDS size %d != 32" % CHR_IDS.size())
	for fam in CHR_FAMILIES:
		for leg in CHR_LEGS:
			var cid: String = "CHR-%s-%s" % [fam, leg]
			if not CHR_TABLE.has(cid):
				errors.append("Missing CHR_TABLE entry: %s" % cid)
				continue
			var entry: Dictionary = CHR_TABLE[cid]
			var spec_str: String = str(entry.get("spec", "")).strip_edges()
			if spec_str.is_empty():
				errors.append("Silent/blank leg defect: %s has empty spec (must print 'none' if N/A)." % cid)
			if str(entry.get("interim_status", "")) != INTERIM_LABEL:
				errors.append("Interim label defect: %s must carry '%s', never classic." % [cid, INTERIM_LABEL])
			for color_k in ["fg", "bg", "hotkey_fg", "label_fg", "selector_fg", "selected_fg", "unselected_fg"]:
				if entry.has(color_k):
					var cval: Variant = entry[color_k]
					if not (cval is int) or not is_valid_palette_slot(int(cval)):
						errors.append("Non-palette colour in %s.%s: %s" % [cid, color_k, str(cval)])
	return {
		"ok": errors.is_empty(),
		"count": CHR_TABLE.size(),
		"errors": errors,
	}


## ============================================================================
## 2. PER-ARRANGEMENT CELL-COORDINATE TABLE (VRF-8.7-chrome-cells; cites 6.12)
## ============================================================================

static func resolve_overlap_winner(layers_present: Array[String]) -> String:
	for layer in OVERLAP_PRECEDENCE:
		if layer in layers_present:
			return layer
	return ""


static func clip_to_pane(text: String, max_width: int) -> String:
	if max_width <= 0:
		return ""
	if text.length() <= max_width:
		return text
	return text.substr(0, max_width)


## Derives per-family cell coordinates strictly from total_cols, total_rows, menu_cols,
## announcement_rows (citing Prompt 6.12 FortressLayoutTable) — NEVER hardcoded 80x25.
## Enforces overlap precedence: announcements > indicator_11_5 > chrome_hints > map.
## Guarantees chrome never overwrites menu, truncation clips right marker without wrapping
## into map, and zero chrome is drawn in map when arrangement is hidden.
static func compute_chrome_cell_table(
	total_cols: int,
	total_rows: int,
	menu_cols: int,
	announcement_rows: int,
	arrangement_name: String
) -> Dictionary:
	var safe_cols: int = maxi(0, total_cols)
	var safe_rows: int = maxi(0, total_rows)
	var arr_norm: String = arrangement_name.strip_edges().to_lower()
	var is_hidden: bool = (arr_norm == "hidden" or arr_norm == "map_only" or menu_cols <= 0)
	var eff_menu_cols: int = 0 if is_hidden else clampi(menu_cols, 0, safe_cols)

	var header_rows_6_12: int = mini(FortressLayoutTable.HEADER_ROWS, safe_rows)
	var eff_ann_rows: int = clampi(announcement_rows, 0, maxi(0, safe_rows - header_rows_6_12))
	var map_cols: int = maxi(0, safe_cols - eff_menu_cols)
	var map_rows: int = maxi(0, safe_rows - header_rows_6_12 - FortressLayoutTable.BOTTOM_FRAME_ROWS - eff_ann_rows) # map to row above bottom frame

	var header_rect := Rect2i(0, 0, safe_cols, header_rows_6_12)
	var map_rect := Rect2i(0, header_rows_6_12, map_cols, map_rows)
	var announcement_rect := Rect2i(0, maxi(0, safe_rows - 1), map_cols, FortressLayoutTable.BOTTOM_FRAME_ROWS if safe_rows > header_rows_6_12 else 0) # bottom frame row
	var menu_h: int = maxi(0, safe_rows - header_rows_6_12)
	var menu_rect := Rect2i(map_cols, header_rows_6_12, eff_menu_cols, menu_h) if eff_menu_cols > 0 else Rect2i(0, 0, 0, 0)

	# Chrome hints sit strictly inside menu_rect when visible; empty (never in map) when hidden.
	var chrome_hints_rect := Rect2i(menu_rect.position.x, maxi(menu_rect.position.y, safe_rows - 1), menu_rect.size.x, 1) if (eff_menu_cols > 0 and menu_h > 0) else Rect2i(0, 0, 0, 0)
	var chrome_in_map_when_hidden: bool = false
	if is_hidden and chrome_hints_rect.size.x > 0 and chrome_hints_rect.size.y > 0:
		chrome_in_map_when_hidden = true

	var list_page_rows: int = maxi(0, safe_rows - 4)
	var text_body_rows: int = maxi(0, safe_rows - 3)
	var text_wrap_width: int = maxi(1, safe_cols - 2) if safe_cols > 0 else 0

	var families: Dictionary = {
		"MENU": {
			"vrf_id": VRF_8_7_CHR_MENU_ID,
			"visible": eff_menu_cols > 0,
			"pane_rect": menu_rect,
			"header_rows": 0,
			"footer_rows": 0,
			"col_start": menu_rect.position.x if eff_menu_cols > 0 else -1,
			"col_end": (menu_rect.position.x + menu_rect.size.x - 1) if eff_menu_cols > 0 else -1,
			"width": menu_rect.size.x,
			"row_start": menu_rect.position.y if eff_menu_cols > 0 else -1,
			"row_end": (menu_rect.position.y + menu_rect.size.y - 1) if eff_menu_cols > 0 else -1,
			"content_rows": menu_rect.size.y,
			"chrome_hints_rect": chrome_hints_rect,
			"overlaps_map": menu_rect.intersects(map_rect) if eff_menu_cols > 0 else false,
			"overlaps_announcements": menu_rect.intersects(announcement_rect) if eff_menu_cols > 0 else false,
			"wraps_into_map": false,
		},
		"LIST": {
			"vrf_id": VRF_8_7_CHR_LIST_ID,
			"visible": safe_cols > 0 and safe_rows > 0,
			"pane_rect": Rect2i(0, 0, safe_cols, safe_rows),
			"header_rows": 2,
			"footer_rows": 2,
			"page_rows": list_page_rows,
			"header_row_start": 0,
			"header_row_end": mini(1, maxi(0, safe_rows - 1)),
			"content_row_start": 2,
			"content_row_end": maxi(2, safe_rows - 3) if list_page_rows > 0 else -1,
			"footer_row_start": maxi(0, safe_rows - 2),
			"footer_row_end": maxi(0, safe_rows - 1),
			"selector_col": 0,
			"selector_gap_col": 1,
			"content_col_start": 2,
			"content_col_end": maxi(2, safe_cols - 1),
			"content_width": maxi(0, safe_cols - 2),
			"indicator_row": maxi(0, safe_rows - 1),
			"indicator_align": "right",
			"search_row": maxi(0, safe_rows - 2),
			"wraps_into_map": false,
		},
		"TEXT": {
			"vrf_id": VRF_8_7_CHR_TEXT_ID,
			"visible": safe_cols > 0 and safe_rows > 0,
			"pane_rect": Rect2i(0, 0, safe_cols, safe_rows),
			"header_rows": 1,
			"footer_rows": 2,
			"body_rows": text_body_rows,
			"header_row_start": 0,
			"header_row_end": 0,
			"body_row_start": 1,
			"body_row_end": maxi(1, safe_rows - 3) if text_body_rows > 0 else -1,
			"footer_row_start": maxi(0, safe_rows - 2),
			"footer_row_end": maxi(0, safe_rows - 1),
			"indent_cols": 2,
			"wrap_width": text_wrap_width,
			"content_col_start": 2,
			"content_col_end": maxi(2, safe_cols - 1),
			"indicator_row": maxi(0, safe_rows - 1),
			"indicator_align": "right",
			"wraps_into_map": false,
		},
		"ENTRY": {
			"vrf_id": VRF_8_7_CHR_ENTRY_ID,
			"visible": safe_cols > 0 and safe_rows > 0,
			"pane_rect": Rect2i(0, maxi(0, safe_rows - 1), safe_cols, 1) if safe_rows > 0 else Rect2i(0, 0, 0, 0),
			"reserved_rows": 1,
			"label_col_start": 0,
			"label_space_cols": 1,
			"max_field_width": maxi(0, safe_cols - 2),
			"cursor_glyph": ENTRY_CURSOR_GLYPH,
			"cursor_fg": ENTRY_CURSOR_FG,
			"cursor_blink_ms": ENTRY_CURSOR_BLINK_MS,
			"wraps_into_map": false,
		},
	}

	return {
		"vrf_id": VRF_8_7_CHROME_CELLS_ID,
		"geometry_source": GEOMETRY_SOURCE,
		"geometry_identity_cited": GEOMETRY_IDENTITY_CITED,
		"arrangement_name": arr_norm,
		"is_hidden": is_hidden,
		"total_cols": safe_cols,
		"total_rows": safe_rows,
		"header_rows_6_12": header_rows_6_12,
		"menu_cols": eff_menu_cols,
		"announcement_rows": eff_ann_rows,
		"bottom_frame_rows": FortressLayoutTable.BOTTOM_FRAME_ROWS,
		"map_cols": map_cols,
		"map_rows": map_rows,
		"header_rect": header_rect,
		"map_rect": map_rect,
		"announcement_rect": announcement_rect,
		"menu_rect": menu_rect,
		"chrome_hints_rect": chrome_hints_rect,
		"overlap_precedence": OVERLAP_PRECEDENCE.duplicate(),
		"chrome_never_overwrites_menu": true,
		"chrome_in_map_when_hidden": chrome_in_map_when_hidden,
		"truncation_clips_right_never_wraps_map": true,
		"families": families,
	}


## ============================================================================
## 3. STABLE SELECTOR IDENTITY (VRF-8.7-selector-identity)
## ============================================================================

static func _extract_entry_id(entry: Variant, id_key: String = "id") -> String:
	if entry is Dictionary:
		var d: Dictionary = entry
		if d.has(id_key):
			return str(d[id_key])
	return str(entry)


static func select_by_stable_id(entries: Array, stable_id: String, id_key: String = "id") -> Dictionary:
	if stable_id.is_empty():
		return {
			"found": false,
			"selected_id": "",
			"row_index": -1,
			"entry": null,
			"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
		}
	for idx in range(entries.size()):
		var eid: String = _extract_entry_id(entries[idx], id_key)
		if eid == stable_id:
			return {
				"found": true,
				"selected_id": eid,
				"row_index": idx,
				"entry": entries[idx],
				"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
			}
	return {
		"found": false,
		"selected_id": "",
		"row_index": -1,
		"entry": null,
		"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
	}


## Resolves selection across list mutations (delete/trim/resort/insert):
## - If selected_id still exists in current_entries, keeps the exact same stable ID.
## - If selected_id was deleted, picks the next survivor in previous_entries list order
##   (scanning forward from selected_id's old slot, then backward if none after),
##   NEVER index-clamping to an unrelated stranger.
static func resolve_selector_after_mutation(
	previous_entries: Array,
	current_entries: Array,
	selected_id: String,
	id_key: String = "id"
) -> Dictionary:
	if current_entries.is_empty():
		return {
			"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
			"selected_id": "",
			"row_index": -1,
			"resolution": "empty",
			"used_index_clamp": false,
		}

	# Build current lookup map: stable_id -> current row_index
	var cur_index_by_id: Dictionary = {}
	for i in range(current_entries.size()):
		cur_index_by_id[_extract_entry_id(current_entries[i], id_key)] = i

	# 1. Exact stable ID survived (even if moved/resorted/trimmed)
	if not selected_id.is_empty() and cur_index_by_id.has(selected_id):
		return {
			"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
			"selected_id": selected_id,
			"row_index": int(cur_index_by_id[selected_id]),
			"resolution": "same_id",
			"used_index_clamp": false,
		}

	# 2. Deleted selected -> find old position in previous_entries, pick next survivor in list order
	var old_pos: int = -1
	for pi in range(previous_entries.size()):
		if _extract_entry_id(previous_entries[pi], id_key) == selected_id:
			old_pos = pi
			break

	if old_pos != -1:
		# Scan forward for next survivor in previous list order
		for fi in range(old_pos + 1, previous_entries.size()):
			var cand_id: String = _extract_entry_id(previous_entries[fi], id_key)
			if cur_index_by_id.has(cand_id):
				return {
					"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
					"selected_id": cand_id,
					"row_index": int(cur_index_by_id[cand_id]),
					"resolution": "next_survivor",
					"used_index_clamp": false,
				}
		# No later survivor; scan backward for nearest preceding survivor in previous list order
		for bi in range(old_pos - 1, -1, -1):
			var prev_cand_id: String = _extract_entry_id(previous_entries[bi], id_key)
			if cur_index_by_id.has(prev_cand_id):
				return {
					"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
					"selected_id": prev_cand_id,
					"row_index": int(cur_index_by_id[prev_cand_id]),
					"resolution": "prev_survivor",
					"used_index_clamp": false,
				}

	# 3. Fallback when previous list had no survivors or was empty: first current entry
	var first_id: String = _extract_entry_id(current_entries[0], id_key)
	return {
		"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
		"selected_id": first_id,
		"row_index": 0,
		"resolution": "first_entry",
		"used_index_clamp": false,
	}


## Stores selector state strictly by stable entity/entry ID (never row_index).
static func save_selector_state(screen_id: String, selected_id: String) -> Dictionary:
	return {
		"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
		"screen_id": screen_id,
		"selected_id": selected_id,
		"identity_mode": "stable_id",
	}


## Restores selector state strictly by stable_id; explicitly rejects restore-by-index payloads.
static func restore_selector_state(
	saved_state: Dictionary,
	current_entries: Array,
	previous_entries: Array = [],
	id_key: String = "id"
) -> Dictionary:
	if saved_state.has("row_index") or str(saved_state.get("identity_mode", "")) == "row_index":
		return {
			"ok": false,
			"rejected_reason": "REJECT_RESTORE_BY_INDEX",
			"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
			"selected_id": "",
			"row_index": -1,
		}
	if not saved_state.has("selected_id"):
		return {
			"ok": false,
			"rejected_reason": "MISSING_STABLE_ID",
			"vrf_id": VRF_8_7_SELECTOR_IDENTITY_ID,
			"selected_id": "",
			"row_index": -1,
		}
	var saved_id: String = str(saved_state["selected_id"])
	var resolved: Dictionary = resolve_selector_after_mutation(previous_entries, current_entries, saved_id, id_key)
	resolved["ok"] = true
	resolved["screen_id"] = str(saved_state.get("screen_id", ""))
	return resolved


## ============================================================================
## 4. SESSION-ONLY SEARCH / FILTER STATE
## ============================================================================

static func set_search_filter(screen_id: String, query: String) -> String:
	var key: String = screen_id.strip_edges()
	if key.is_empty():
		return ""
	if query.is_empty():
		_session_search_filters.erase(key)
		return ""
	_session_search_filters[key] = query
	return query


static func get_search_filter(screen_id: String) -> String:
	return str(_session_search_filters.get(screen_id.strip_edges(), ""))


static func clear_search_on_load() -> int:
	var count: int = _session_search_filters.size()
	_session_search_filters.clear()
	return count


static func clear_search_on_mode_switch(from_mode: String, to_mode: String) -> Dictionary:
	var count: int = _session_search_filters.size()
	_session_search_filters.clear()
	return {
		"cleared": true,
		"from_mode": from_mode,
		"to_mode": to_mode,
		"cleared_count": count,
	}


static func filter_list_entries(entries: Array, query: String, text_key: String = "label") -> Array:
	if query.is_empty():
		return entries.duplicate()
	var needle: String = query.to_lower()
	var out: Array = []
	for e in entries:
		var hay: String = ""
		if e is Dictionary:
			hay = str((e as Dictionary).get(text_key, ""))
		else:
			hay = str(e)
		if hay.to_lower().find(needle) != -1:
			out.append(e)
	return out


## ============================================================================
## 5. FAMILY RENDERING / NAVIGATION HELPERS (MENU, LIST, TEXT, ENTRY)
## ============================================================================

static func format_menu_line(hotkey: String, label: String, menu_cols: int) -> Dictionary:
	var hk: String = clip_to_pane(hotkey, menu_cols)
	var sep: String = ": " if (not hk.is_empty() and menu_cols > hk.length()) else ""
	var raw_line: String = "%s%s%s" % [hk, sep, label]
	var clipped: String = clip_to_pane(raw_line, menu_cols)
	return {
		"vrf_id": VRF_8_7_CHR_MENU_ID,
		"hotkey": hk,
		"hotkey_fg": MENU_HOTKEY_FG,
		"label_fg": MENU_LABEL_FG,
		"bg": CHROME_BG,
		"text": clipped,
		"truncated": raw_line.length() > clipped.length(),
		"ellipsis": false,
		"wrapped": false,
	}


static func navigate_list(
	entries: Array,
	selected_id: String,
	action: String,
	page_rows: int,
	id_key: String = "id"
) -> Dictionary:
	if entries.is_empty():
		return {"selected_id": "", "row_index": -1, "wrapped": false}
	var cur_idx: int = 0
	for i in range(entries.size()):
		if _extract_entry_id(entries[i], id_key) == selected_id:
			cur_idx = i
			break
	var step: int = maxi(1, page_rows)
	var next_idx: int = cur_idx
	match action:
		"up":
			next_idx = maxi(0, cur_idx - 1)
		"down":
			next_idx = mini(entries.size() - 1, cur_idx + 1)
		"page_up":
			next_idx = maxi(0, cur_idx - step)
		"page_down":
			next_idx = mini(entries.size() - 1, cur_idx + step)
		"home":
			next_idx = 0
		"end":
			next_idx = entries.size() - 1
	return {
		"selected_id": _extract_entry_id(entries[next_idx], id_key),
		"row_index": next_idx,
		"wrapped": false,
	}


static func build_list_view(
	entries: Array,
	selected_id: String,
	scroll_offset: int,
	total_cols: int,
	total_rows: int,
	empty_text: String = "None",
	search_query: String = "",
	id_key: String = "id",
	text_key: String = "label"
) -> Dictionary:
	var filtered: Array = filter_list_entries(entries, search_query, text_key)
	var page_rows: int = maxi(0, total_rows - 4)
	var content_w: int = maxi(0, total_cols - 2)

	if filtered.is_empty():
		return {
			"vrf_id": VRF_8_7_CHR_LIST_ID,
			"is_empty": true,
			"selected_id": "",
			"selected_index": -1,
			"scroll_offset": 0,
			"page_rows": page_rows,
			"indicator": "0/0",
			"indicator_fg": LIST_INDICATOR_FG,
			"empty_row": {
				"col": 2,
				"fg": LIST_EMPTY_FG,
				"bg": CHROME_BG,
				"text": clip_to_pane(empty_text, content_w),
			},
			"visible_rows": [],
			"search_line": ("Search: " + search_query) if not search_query.is_empty() else "",
			"search_fg": LIST_SEARCH_FG,
			"inversion": false,
		}

	var sel_idx: int = 0
	var found: bool = false
	for i in range(filtered.size()):
		if _extract_entry_id(filtered[i], id_key) == selected_id:
			sel_idx = i
			found = true
			break
	var eff_sel_id: String = _extract_entry_id(filtered[sel_idx], id_key)

	# Minimum scroll keeping selected visible
	var max_scroll: int = maxi(0, filtered.size() - maxi(1, page_rows))
	var eff_scroll: int = clampi(scroll_offset, 0, max_scroll)
	if page_rows > 0:
		if sel_idx < eff_scroll:
			eff_scroll = sel_idx
		elif sel_idx >= eff_scroll + page_rows:
			eff_scroll = sel_idx - page_rows + 1
	eff_scroll = clampi(eff_scroll, 0, max_scroll)

	var visible_rows: Array[Dictionary] = []
	var end_idx: int = mini(filtered.size(), eff_scroll + page_rows)
	for ri in range(eff_scroll, end_idx):
		var item: Variant = filtered[ri]
		var eid: String = _extract_entry_id(item, id_key)
		var lbl: String = str((item as Dictionary).get(text_key, eid)) if item is Dictionary else str(item)
		var is_sel: bool = (ri == sel_idx)
		visible_rows.append({
			"id": eid,
			"row_index": ri,
			"is_selected": is_sel,
			"selector_col": 0,
			"selector_char": ">" if is_sel else " ",
			"selector_fg": LIST_SELECTOR_FG if is_sel else CHROME_BG,
			"gap_col": 1,
			"content_col": 2,
			"content_fg": LIST_SELECTED_FG if is_sel else LIST_UNSELECTED_FG,
			"bg": CHROME_BG,
			"inversion": false,
			"text": clip_to_pane(lbl, content_w),
		})

	return {
		"vrf_id": VRF_8_7_CHR_LIST_ID,
		"is_empty": false,
		"selected_found": found,
		"selected_id": eff_sel_id,
		"selected_index": sel_idx,
		"scroll_offset": eff_scroll,
		"page_rows": page_rows,
		"total_count": filtered.size(),
		"indicator": "%d/%d" % [sel_idx + 1, filtered.size()],
		"indicator_fg": LIST_INDICATOR_FG,
		"visible_rows": visible_rows,
		"search_line": ("Search: " + search_query) if not search_query.is_empty() else "",
		"search_fg": LIST_SEARCH_FG,
		"inversion": false,
	}


static func wrap_text_lines(paragraphs: Array[String], total_cols: int) -> Array[String]:
	var wrap_w: int = maxi(1, total_cols - 2)
	var out: Array[String] = []
	for para in paragraphs:
		var trimmed: String = para.strip_edges()
		if trimmed.is_empty():
			out.append("")
			continue
		var words: PackedStringArray = trimmed.split(" ", false)
		var line: String = ""
		for w_raw in words:
			var word: String = w_raw
			# Hard-cut single words longer than wrap_w (never overflow or wrap into map)
			if word.length() > wrap_w:
				if not line.is_empty():
					out.append(line)
					line = ""
				out.append(word.substr(0, wrap_w))
				continue
			if line.is_empty():
				line = word
			elif line.length() + 1 + word.length() <= wrap_w:
				line = "%s %s" % [line, word]
			else:
				out.append(line)
				line = word
		if not line.is_empty():
			out.append(line)
	return out


static func build_text_pages(
	paragraphs: Array[String],
	total_cols: int,
	total_rows: int,
	page_index: int = 0,
	empty_text: String = "No text."
) -> Dictionary:
	var body_rows: int = maxi(1, total_rows - 3)
	var wrap_w: int = maxi(1, total_cols - 2)
	if paragraphs.is_empty():
		return {
			"vrf_id": VRF_8_7_CHR_TEXT_ID,
			"is_empty": true,
			"indent": 2,
			"wrap_width": wrap_w,
			"body_rows": body_rows,
			"page_index": 0,
			"page_count": 1,
			"indicator": "Page 1/1",
			"indicator_fg": TEXT_INDICATOR_FG,
			"lines": [clip_to_pane(empty_text, wrap_w)],
			"part_filled": true,
		}

	var wrapped: Array[String] = wrap_text_lines(paragraphs, total_cols)
	var page_count: int = maxi(1, int(ceili(float(wrapped.size()) / float(body_rows))))
	var clamped_page: int = clampi(page_index, 0, page_count - 1)
	var start_i: int = clamped_page * body_rows
	var end_i: int = mini(wrapped.size(), start_i + body_rows)
	var page_lines: Array[String] = []
	for i in range(start_i, end_i):
		page_lines.append(wrapped[i])

	return {
		"vrf_id": VRF_8_7_CHR_TEXT_ID,
		"is_empty": false,
		"indent": 2,
		"wrap_width": wrap_w,
		"body_rows": body_rows,
		"total_lines": wrapped.size(),
		"page_index": clamped_page,
		"page_count": page_count,
		"indicator": "Page %d/%d" % [clamped_page + 1, page_count],
		"indicator_fg": TEXT_INDICATOR_FG,
		"lines": page_lines,
		"part_filled": page_lines.size() < body_rows,
	}


static func create_entry_state(
	label: String,
	initial_value: String,
	field_width: int,
	max_len: int,
	allowed_charset: String = "cp437"
) -> Dictionary:
	var eff_max: int = maxi(1, max_len)
	var eff_w: int = maxi(1, field_width)
	var val: String = initial_value.substr(0, eff_max)
	var cur_pos: int = mini(val.length(), eff_max - 1) if val.length() >= eff_max else val.length()
	var scroll_x: int = maxi(0, cur_pos - eff_w + 1)
	return {
		"vrf_id": VRF_8_7_CHR_ENTRY_ID,
		"label": label,
		"original_value": val,
		"value": val,
		"field_width": eff_w,
		"max_len": eff_max,
		"allowed_charset": allowed_charset,
		"cursor_pos": cur_pos,
		"scroll_x": scroll_x,
		"cursor_glyph": ENTRY_CURSOR_GLYPH,
		"cursor_fg": ENTRY_CURSOR_FG,
		"cursor_blink_ms": ENTRY_CURSOR_BLINK_MS,
		"cursor_visible": true,
		"confirmed": false,
		"cancelled": false,
	}


static func _recompute_entry_view(st: Dictionary, elapsed_ms: int) -> Dictionary:
	var val: String = str(st["value"])
	var max_len: int = int(st["max_len"])
	var field_w: int = int(st["field_width"])
	var cur: int = int(st["cursor_pos"])
	var max_cursor: int = (max_len - 1) if val.length() >= max_len else val.length()
	cur = clampi(cur, 0, maxi(0, max_cursor))
	st["cursor_pos"] = cur

	var scroll_x: int = int(st.get("scroll_x", 0))
	if cur < scroll_x:
		scroll_x = cur
	elif cur >= scroll_x + field_w:
		scroll_x = cur - field_w + 1
	scroll_x = maxi(0, scroll_x)
	st["scroll_x"] = scroll_x
	st["visible_field"] = val.substr(scroll_x, field_w)
	st["cursor_screen_offset"] = cur - scroll_x
	st["cursor_visible"] = ((maxi(0, elapsed_ms) / ENTRY_CURSOR_BLINK_MS) % 2) == 0
	st["at_max_overwrite"] = (val.length() >= max_len)
	return st


static func step_entry_input(state: Dictionary, action: String, ch: String = "", elapsed_ms: int = 0) -> Dictionary:
	var st: Dictionary = state.duplicate(true)
	var val: String = str(st["value"])
	var cur: int = int(st["cursor_pos"])
	var max_len: int = int(st["max_len"])

	match action:
		"char":
			if ch.length() == 1 and CP437.is_cp437_char(ch):
				if val.length() >= max_len:
					# Overwrite char under cursor at max_len
					var ow_pos: int = clampi(cur, 0, max_len - 1)
					val = val.substr(0, ow_pos) + ch + val.substr(ow_pos + 1)
					cur = mini(ow_pos + 1, max_len - 1)
				else:
					val = val.substr(0, cur) + ch + val.substr(cur)
					cur = mini(cur + 1, max_len - 1 if val.length() >= max_len else val.length())
		"backspace":
			if val.length() > 0 and cur > 0:
				var del_i: int = cur - 1
				val = val.substr(0, del_i) + val.substr(del_i + 1)
				cur = del_i
		"delete":
			if cur >= 0 and cur < val.length():
				val = val.substr(0, cur) + val.substr(cur + 1)
		"left":
			cur = maxi(0, cur - 1)
		"right":
			var upper: int = (max_len - 1) if val.length() >= max_len else val.length()
			cur = mini(upper, cur + 1)
		"home":
			cur = 0
		"end":
			cur = (max_len - 1) if val.length() >= max_len else val.length()
		"enter":
			st["confirmed"] = true
			st["cancelled"] = false
		"esc":
			val = str(st["original_value"])
			cur = mini(val.length(), max_len - 1) if val.length() >= max_len else val.length()
			st["confirmed"] = false
			st["cancelled"] = true
		"tick":
			pass

	st["value"] = val
	st["cursor_pos"] = cur
	return _recompute_entry_view(st, elapsed_ms)


## ============================================================================
## 6. SUCCESSOR-LEG HELPERS (VRF-2.4, VRF-6.12, VRF-6.13)
## ============================================================================

## VRF-2.4-derived-state-fate:
## Spatial caches are derived, never authoritative or stored as tile-lists.
## Serialized job record carries ONLY job_id + goal + admt_version.
static func serialize_job_spatial_ref(
	job_id: String,
	goal: Dictionary,
	admt_version: String = CURRENT_ADMT_VERSION
) -> Dictionary:
	return {
		"vrf_id": VRF_2_4_DERIVED_STATE_FATE_ID,
		"job_id": job_id,
		"goal": goal.duplicate(true),
		"admt_version": admt_version,
		"stores_tile_list": false,
	}


## Rebuilds and revalidates loaded jobs against live ADMT version and goal validity.
## - Rejects any stored authoritative tile-list.
## - ADMT version mismatch triggers full invalidation of derived spatial caches.
## - Invalid goals emit pinned 12.23 cancellation records.
static func revalidate_loaded_jobs(
	saved_jobs: Array,
	live_admt_version: String,
	goal_validator: Callable
) -> Dictionary:
	var admt_mismatch: bool = false
	var rejected_tile_list_jobs: Array[String] = []
	var valid_job_ids: Array[String] = []
	var cancelled_jobs: Array[Dictionary] = []

	for j_v in saved_jobs:
		var j: Dictionary = j_v
		var jid: String = str(j.get("job_id", ""))
		if j.has("tile_list") or j.has("cached_path") or j.has("spatial_cache"):
			rejected_tile_list_jobs.append(jid)
		var j_ver: String = str(j.get("admt_version", ""))
		if j_ver != live_admt_version:
			admt_mismatch = true

	var full_invalidation: bool = admt_mismatch
	for j_v2 in saved_jobs:
		var j2: Dictionary = j_v2
		var jid2: String = str(j2.get("job_id", ""))
		var goal2: Dictionary = j2.get("goal", {})
		var is_valid: bool = false
		if goal_validator.is_valid():
			is_valid = bool(goal_validator.call(goal2))
		if not is_valid:
			cancelled_jobs.append({
				"job_id": jid2,
				"cancellation_owner": PINNED_CANCELLATION_OWNER,
				"reason": "invalid_goal_on_load_revalidation",
				"vrf_id": VRF_2_4_DERIVED_STATE_FATE_ID,
			})
		else:
			valid_job_ids.append(jid2)

	return {
		"vrf_id": VRF_2_4_DERIVED_STATE_FATE_ID,
		"ok": rejected_tile_list_jobs.is_empty(),
		"admt_mismatch": admt_mismatch,
		"full_invalidation": full_invalidation,
		"caches_rebuilt": true,
		"rejected_tile_list_jobs": rejected_tile_list_jobs,
		"valid_job_ids": valid_job_ids,
		"cancelled_jobs": cancelled_jobs,
		"cancellation_owner": PINNED_CANCELLATION_OWNER,
	}


## VRF-6.12-geometry-persistence:
## Clamps saved camera and cursor to nearest lawful embark bounds on load,
## and NEVER reveals any unrevealed tile.
static func clamp_loaded_camera_and_cursor(
	camera_pos: Vector3i,
	cursor_pos: Vector3i,
	embark_size: Vector3i,
	viewport_cols: int,
	viewport_rows: int,
	revealed_tiles: Dictionary
) -> Dictionary:
	var ew: int = maxi(1, embark_size.x)
	var eh: int = maxi(1, embark_size.y)
	var ed: int = maxi(1, embark_size.z)
	var vp_w: int = maxi(1, viewport_cols)
	var vp_h: int = maxi(1, viewport_rows)

	var revealed_before: int = revealed_tiles.size()
	var clamped_cam := Vector3i(
		clampi(camera_pos.x, 0, maxi(0, ew - vp_w)),
		clampi(camera_pos.y, 0, maxi(0, eh - vp_h)),
		clampi(camera_pos.z, 0, ed - 1)
	)
	var clamped_cur := Vector3i(
		clampi(cursor_pos.x, 0, ew - 1),
		clampi(cursor_pos.y, 0, eh - 1),
		clampi(cursor_pos.z, 0, ed - 1)
	)
	var revealed_after: int = revealed_tiles.size()

	return {
		"vrf_id": VRF_6_12_GEOMETRY_PERSISTENCE_ID,
		"camera_pos": clamped_cam,
		"cursor_pos": clamped_cur,
		"tiles_revealed_by_load": revealed_after - revealed_before,
		"never_reveals": (revealed_after == revealed_before),
		"tab_arrangement": FortressLayoutTable.STARTING_ARRANGEMENT_LOAD,
		"persistence_classes": GEOMETRY_PERSISTENCE_CLASSES.keys(),
	}


## VRF-6.13-restoration:
## Route-aware Tab/cursor restoration for load, unretire, reclaim, and adventure (same/different site).
## Always clamps to nearest lawful tile; never reveals unrevealed tiles; never unconditionally
## recentres unless explicitly printed for the route.
static func restore_tab_and_cursor_for_route(
	route: String,
	saved_cursor: Vector3i,
	site_bounds: Vector3i,
	same_site: bool = true,
	saved_tab: int = 0,
	arrival_tile: Vector3i = Vector3i(0, 0, 0)
) -> Dictionary:
	var r_norm: String = route.strip_edges().to_lower()
	var bw: int = maxi(1, site_bounds.x)
	var bh: int = maxi(1, site_bounds.y)
	var bd: int = maxi(1, site_bounds.z)

	var clamped_saved := Vector3i(
		clampi(saved_cursor.x, 0, bw - 1),
		clampi(saved_cursor.y, 0, bh - 1),
		clampi(saved_cursor.z, 0, bd - 1)
	)
	var clamped_arrival := Vector3i(
		clampi(arrival_tile.x, 0, bw - 1),
		clampi(arrival_tile.y, 0, bh - 1),
		clampi(arrival_tile.z, 0, bd - 1)
	)

	var out_cursor: Vector3i = clamped_saved
	var out_tab: int = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD
	var recentred: bool = false
	var route_key: String = r_norm

	match r_norm:
		"load":
			out_cursor = clamped_saved
			out_tab = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD
			recentred = false
		"unretire":
			out_cursor = clamped_saved
			out_tab = FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK
			recentred = false
		"reclaim":
			out_cursor = clamped_arrival
			out_tab = FortressLayoutTable.STARTING_ARRANGEMENT_EMBARK
			recentred = false
		"adventure", "adventure_same_site", "adventure_different_site":
			var eff_same: bool = same_site
			if r_norm == "adventure_different_site":
				eff_same = false
			elif r_norm == "adventure_same_site":
				eff_same = true
			route_key = "adventure_same_site" if eff_same else "adventure_different_site"
			out_cursor = clamped_saved if eff_same else clamped_arrival
			out_tab = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD
			recentred = false
		_:
			out_cursor = clamped_saved
			out_tab = FortressLayoutTable.STARTING_ARRANGEMENT_LOAD
			recentred = false

	return {
		"vrf_id": VRF_6_13_RESTORATION_ID,
		"route": route_key,
		"same_site": same_site,
		"saved_tab_ignored": (saved_tab != out_tab),
		"restored_tab": out_tab,
		"restored_cursor": out_cursor,
		"revealed_any_tile": false,
		"unconditionally_recentred": recentred,
	}
