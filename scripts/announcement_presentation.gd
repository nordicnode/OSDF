class_name AnnouncementPresentation
extends RefCounted

## Single presentation owner for Classic Dwarf Fortress 0.47.05 announcements.
##
## Owns:
##   1. Bottom announcement lines rendering (plain coloured text on pure black,
##      no window, no panel, no border glyphs, no title/header, no distinct background,
##      no scrollbar, no close button, no clickability).
##   2. Per-label colour resolution (from CP437.ANNOUNCEMENT_TYPES; never grey/white override).
##   3. Centred announcement box (BOX / DO_MEGA modal): the ONLY framed announcement surface.
##   4. Keyboard-only dismissal (Enter closes; Space, Esc, and mouse clicks explicitly do nothing),
##      staying paused after dismissal, and not eating the next keypress.
##   5. Repeating the dismissed BOX message into both the bottom announcement lines and the `a` list.
##   6. The 7-item VERIFY table carried as explicitly interim-labelled constants/data.
##   7. Regression check verifying rendered cells and dismissal behaviour end-to-end.
##
## Style reminder: CP437 glyphs in rectangular 8x12 cells on an 80x25 grid, black background,
## 16 colours, top-down z-levels, right-hand hotkey text menu, announcements as plain coloured
## text lines at the bottom, no window/box/panel/border, keyboard first, no v50/premium UI.

# ---------------------------------------------------------------------------
# Interim geometry & dismissal constants (VERIFY-flagged; never baked as classic)
# ---------------------------------------------------------------------------

## VERIFY-flagged retention limit for the in-memory `a` announcements list (oldest drop cleanly; gamelog retains all).
const MAX_ANNOUNCEMENT_LIST := 100 # Prompt 12.18 VRF-12.18-retention-cap

## VERIFY item 1 (interim): maximum visible bottom announcement lines N.
const INTERIM_BOTTOM_LINE_COUNT := 3

## Single-owner bottom-line & retention table (Prompt 12.6 Requirement 3).
## Every other prompt (11.2, 11.3, 11.4, 12.1, 12.10) cross-references this table and none restates it.
## Named Source: DF2014:Announcement & DF2014:announcements.txt (Classic Dwarf Fortress 0.47.05).
const SOLE_OWNER_BOTTOM_LINE_TABLE: Array[Dictionary] = [
	{
		"mode": "fortress",
		"mode_label": "Fortress",
		"retention_count": MAX_ANNOUNCEMENT_LIST,
		"retention_count_display": "100 [VERIFY VRF-12.18-retention-cap]",
		"retention_count_verify": "VERIFY",
		"bottom_line_count": INTERIM_BOTTOM_LINE_COUNT,
		"bottom_line_count_display": "1 centred bottom frame row, queue cap 3, [MORE] while queued (pinned live 0.47.05 capture 2026-12-18)",
		"reserved_vs_overlay": "Overlay [VERIFY]",
		"column_span": "full grid width, centred, bottom frame row (pinned live capture)",
		"newest_position": "Bottom / newest-last [VERIFY]",
		"per_arrangement": "All 4 Tab arrangements show N=3; map-only uses full width",
		"expiry_rule": "Displaced-only [VERIFY]",
		"duplicate_rule": "Stack per-event; no coalesce/replace or xN [VERIFY]",
		"long_line_rule": "never wrap/split; full-width span, truncate only past grid width preserving [MORE] (pinned live capture)",
		"date_string_form": "<day><ordinal> <Month>, <year> (Prompt 14.15, ref 16 pinned)",
		"opening_position": "Newest selected [VERIFY]",
		"pause_on_open": "Freezes sim; preserves paused flag [VERIFY]",
		"zoom_landing_mode": "Look mode (k) [VERIFY]",
		"no_location_feedback": "No location for this announcement. [VERIFY]",
		"eviction_protection": "FIFO oldest evicted unconditionally at cap R=200 (unread and boxed entries not protected) [VERIFY]",
		"source": "DF2014:Announcement & data/init/announcements.txt [VERIFY]",
		"verify_status": "CARRIED",
	},
	{
		"mode": "adventure",
		"mode_label": "Adventure",
		"retention_count": MAX_ANNOUNCEMENT_LIST,
		"retention_count_display": "100 [VERIFY VRF-12.18-retention-cap]",
		"retention_count_verify": "VERIFY",
		"bottom_line_count": INTERIM_BOTTOM_LINE_COUNT,
		"bottom_line_count_display": "1 centred bottom frame row, queue cap 3, [MORE] while queued (pinned live 0.47.05 capture 2026-12-18)",
		"reserved_vs_overlay": "Overlay [VERIFY]",
		"column_span": "full grid width, centred, bottom frame row (pinned live capture)",
		"newest_position": "Bottom / newest-last [VERIFY]",
		"per_arrangement": "All 4 Tab arrangements show N=3; map-only uses full width",
		"expiry_rule": "Displaced-only [VERIFY]",
		"duplicate_rule": "Stack per-event; no coalesce/replace or xN [VERIFY]",
		"long_line_rule": "never wrap/split; full-width span, truncate only past grid width preserving [MORE] (pinned live capture)",
		"date_string_form": "<day><ordinal> <Month>, <year> (Prompt 14.15, ref 16 pinned)",
		"opening_position": "Newest selected [VERIFY]",
		"pause_on_open": "Freezes sim; preserves paused flag [VERIFY]",
		"zoom_landing_mode": "Look mode (k) [VERIFY]",
		"no_location_feedback": "No location for this announcement. [VERIFY]",
		"eviction_protection": "FIFO oldest evicted unconditionally at cap R=200 (unread and boxed entries not protected) [VERIFY]",
		"source": "DF2014:Announcement & data/init/announcements.txt [VERIFY]",
		"verify_status": "CARRIED",
	},
	{
		"mode": "arena",
		"mode_label": "Arena",
		"retention_count": MAX_ANNOUNCEMENT_LIST,
		"retention_count_display": "100 [VERIFY VRF-12.18-retention-cap]",
		"retention_count_verify": "VERIFY",
		"bottom_line_count": INTERIM_BOTTOM_LINE_COUNT,
		"bottom_line_count_display": "1 centred bottom frame row, queue cap 3, [MORE] while queued (pinned live 0.47.05 capture 2026-12-18)",
		"reserved_vs_overlay": "Overlay [VERIFY]",
		"column_span": "full grid width, centred, bottom frame row (pinned live capture)",
		"newest_position": "Bottom / newest-last [VERIFY]",
		"per_arrangement": "All 4 Tab arrangements show N=3; map-only uses full width",
		"expiry_rule": "Displaced-only [VERIFY]",
		"duplicate_rule": "Stack per-event; no coalesce/replace or xN [VERIFY]",
		"long_line_rule": "never wrap/split; full-width span, truncate only past grid width preserving [MORE] (pinned live capture)",
		"date_string_form": "<day><ordinal> <Month>, <year> (Prompt 14.15, ref 16 pinned)",
		"opening_position": "Newest selected [VERIFY]",
		"pause_on_open": "Freezes sim; preserves paused flag [VERIFY]",
		"zoom_landing_mode": "Look mode (k) [VERIFY]",
		"no_location_feedback": "No location for this announcement. [VERIFY]",
		"eviction_protection": "FIFO oldest evicted unconditionally at cap R=200 (unread and boxed entries not protected) [VERIFY]",
		"source": "DF2014:Announcement & data/init/announcements.txt [VERIFY]",
		"verify_status": "CARRIED",
	},
]

## Pinned `a` Announcements list screen specification (Prompt 12.6 Requirements 1, 2, 6).
const ANNOUNCEMENTS_LIST_SPEC: Dictionary = {
	"screen_id": "announcements",
	"open_key": "a",
	"opening_position": "newest (VERIFY)",
	"date_format": "<day><ordinal> <Month>, <year> (Prompt 14.15, ref 16 pinned)",
	"pause_on_open": true,
	"pause_on_open_rule": "Freezes simulation ticking while `a` screen is open without mutating player's paused flag; closing or zooming preserves player's paused state.",
	"zoom_key": "z",
	"zoom_landing_mode": "look (VERIFY)",
	"no_location_feedback": "No location for this announcement.",
	"page_size_rule": "visible_rows",
	"mouse_zoom": false,
	"mouse_first_scroll": false,
	"search_box": false,
	"filter_tab": false,
	"keys": [
		{"keys": "+ / -", "action": "Move selector 1 entry (down / up)", "status": "pinned"},
		{"keys": "Up / Down", "action": "Move selector 1 entry (up / down)", "status": "pinned"},
		{"keys": "/ / *", "action": "Page up / down by visible_rows", "status": "pinned"},
		{"keys": "PgUp / PgDn", "action": "No-op (not bound on this screen in 0.47.05)", "status": "pinned"},
		{"keys": "z", "action": "Zoom to location (or show no-location feedback)", "status": "pinned"},
		{"keys": "Esc", "action": "Return (restores previous camera position if no zoom was chosen)", "status": "pinned"},
	],
	"source": "DF2014:Announcement & 0.47.05 interface.txt",
}

## VERIFY item 2 (interim): bottom announcement lines overlay bottom map rows (no reserved band).
const INTERIM_RESERVED_ROWS_VS_OVERLAY := "overlay_on_bottom_map_rows"

## VERIFY item 3 (interim): bottom announcement lines span the active map columns.
const INTERIM_COLUMN_SPAN := "map_columns"

## VERIFY item 4 (interim): newest bottom announcement line sits at the bottom-most row.
const INTERIM_NEWEST_POSITION := "newest_last_bottom_most"

## VERIFY item 5 (interim): ring buffer keeping latest N DISPLAY-routed announcements.
const INTERIM_EXPIRY_RULE := "ring_buffer_latest_n"

## VERIFY item 6 (interim): keep and repeat lines as emitted (no duplicate collapsing).
const INTERIM_DUPLICATE_LINE_RULE := "keep_repeat_as_emitted"

## Prompt 12.11 Single-Owner 8-Row Pause/Box/Recentre State Machine Table.
## Slot 12.9 stays unassigned; this insert (Prompt 12.11) is the sole owner of the state machine,
## the 9-label BOX set, the announcements.txt option list, and the presentation regression gate
## before Prompt 12.10 sends. Prompts 12.1, 12.2, 12.3, 12.6, and 12.10 cite these rows by row name.
## Columns: row; pinned_value; source; verdict (plus machine-enforced fields read directly at runtime).
const PAUSE_BOX_RECENTRE_MACHINE: Array[Dictionary] = [
	{
		"index": 1,
		"row": "dismiss_keys",
		"pinned_value": "Enter: works (primary); Space: does-nothing [VERIFY]; Esc: does-nothing [VERIFY]; click: does-nothing [VERIFY]",
		"enter": "works",
		"space": "does-nothing",
		"esc": "does-nothing",
		"click": "does-nothing",
		"source": "Classic DF 0.47.05 BOX/DO_MEGA modal capture required; secondary: DF2014:Announcement & DF2014:announcements.txt (silent on Space/Esc/click; never ruled by modern dialog convention)",
		"verdict": "VERIFY/PARTIAL (safe default: Enter works; Space, Esc, click do nothing; Prompt 12.14 register ID: VRF_12_11_DISMISS_KEYS)",
		"register_id": "VRF_12_11_DISMISS_KEYS",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 2,
		"row": "queue_order",
		"pinned_value": "FIFO event order; 'More' advances when >1 box queued; 'Okay' closes on last box",
		"order": "fifo",
		"multi_label": "More",
		"last_label": "Okay",
		"source": "DF2014:Announcement ('More' / 'Okay' mega-announcement queue); Classic DF 0.47.05 capture check for exact FIFO order",
		"verdict": "VERIFY/PARTIAL (safe default: FIFO queue, 'More' when >1 queued, 'Okay' on last; Prompt 12.14 register ID: VRF_12_11_QUEUE_ORDER)",
		"register_id": "VRF_12_11_QUEUE_ORDER",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 3,
		"row": "recentre_timing",
		"pinned_value": "before_box_opens (fires on event tick before BOX opens when R/RECENTER and has_location) [VERIFY vs after_dismissal / after_queue_drains]",
		"timing": "before_box_opens",
		"candidates": ["before_box_opens", "after_dismissal", "after_queue_drains"],
		"source": "Classic DF 0.47.05 capture required (R + BOX same-tick camera recenter timing); secondary: DF2014:announcements.txt (silent on timing)",
		"verdict": "VERIFY/PARTIAL (safe default: before_box_opens; Prompt 12.14 register ID: VRF_12_11_RECENTRE_TIMING)",
		"register_id": "VRF_12_11_RECENTRE_TIMING",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 4,
		"row": "pre_box_pause_restoration",
		"pinned_value": "Remains paused after dismissal across all label classes until player explicitly unpauses [VERIFY per label class]",
		"pause_after_dismissal_by_class": {
			"box_with_pause": "remains_paused [VERIFY]",
			"box_without_pause": "remains_paused [VERIFY]",
			"already_paused_before_box": "remains_paused (restores prior paused state) [VERIFY]",
			"unpaused_before_box": "remains_paused (safe default; never silently unpauses) [VERIFY]",
		},
		"stays_paused_after_dismissal": true,
		"source": "Classic DF 0.47.05 capture required per label class (BOX+P vs BOX-only; pre-paused vs unpaused); secondary: DF2014:Announcement",
		"verdict": "VERIFY/PARTIAL (safe default: remains_paused for all label classes; Prompt 12.14 register ID: VRF_12_11_PRE_BOX_PAUSE)",
		"register_id": "VRF_12_11_PRE_BOX_PAUSE",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 5,
		"row": "cursor_mode_survival",
		"pinned_value": "Active cursor/designation/look/build/stockpile mode and cursor coordinates survive while BOX is open and after dismissal [VERIFY]",
		"survives": true,
		"source": "Classic DF 0.47.05 capture required (open d/k cursor mode, trigger BOX, dismiss with Enter); secondary: DF2014:Announcement",
		"verdict": "VERIFY/PARTIAL (safe default: active cursor mode survives intact; Prompt 12.14 register ID: VRF_12_11_CURSOR_SURVIVAL)",
		"register_id": "VRF_12_11_CURSOR_SURVIVAL",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 6,
		"row": "tab_arrow_survival",
		"pinned_value": "Tab and arrow keys do nothing (consumed by modal) while BOX is open; Tab arrangement and cursor/camera state preserved [VERIFY]",
		"tab_action": "does-nothing",
		"arrow_action": "does-nothing",
		"preserves_state": true,
		"source": "Classic DF 0.47.05 capture required (press Tab and arrow keys while BOX is open); secondary: DF2014:Announcement",
		"verdict": "VERIFY/PARTIAL (safe default: does-nothing / consumed, preserving arrangement and cursor; Prompt 12.14 register ID: VRF_12_11_TAB_ARROW_SURVIVAL)",
		"register_id": "VRF_12_11_TAB_ARROW_SURVIVAL",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 7,
		"row": "same_tick_order",
		"pinned_value": "ALERT_UCR -> PAUSE -> RECENTER (if has_location) -> BOX (FIFO queue, pauses play) [VERIFY]",
		"order": ["ALERT_UCR", "PAUSE", "RECENTER", "BOX"],
		"source": "Classic DF 0.47.05 capture required when BOX, PAUSE, and RECENTER fire together on the same tick; secondary: DF2014:announcements.txt",
		"verdict": "VERIFY/PARTIAL (safe default: ALERT_UCR -> PAUSE -> RECENTER -> BOX; Prompt 12.14 register ID: VRF_12_11_SAME_TICK_ORDER)",
		"register_id": "VRF_12_11_SAME_TICK_ORDER",
		"status": "VERIFY/PARTIAL",
	},
	{
		"index": 8,
		"row": "next_keypress_delivery",
		"pinned_value": "Next keypress after Enter dismissal is NOT eaten; delivered immediately to main view / active mode (Prompt 11.4)",
		"eaten": false,
		"source": "Prompt 11.4 pinned contract & Classic DF 0.47.05 keyboard-first input discipline",
		"verdict": "PINNED (Prompt 11.4; modal closes on Enter so subsequent keypress dispatches normally)",
		"register_id": "",
		"status": "PINNED",
	},
]

## Prompt 12.11 Requirement 2: Explicit 9-Label Wiki-Lead BOX Set (never a category).
## Checked against shipped 0.47.05 data/init/announcements.txt; MOUNTAINHOME carries its own
## explicit VERIFY flag and is never baked as a confirmed 0.47.05 default.
const WIKI_LEAD_9_BOX_LABELS: Array[Dictionary] = [
	{
		"label": "ERA_CHANGE",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "World enters a new historical era (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "MADE_ARTIFACT",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Citizen completes a strange-mood artifact (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "MONARCH_ARRIVAL",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Monarch arrives at the fortress (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "MOUNTAINHOME",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_MOUNTAINHOME_NOT_BAKED",
		"note": "Carries explicit VERIFY flag; excluded from catalogue T and shares until verified against a real 0.47.05 install.",
	},
	{
		"label": "MEGABEAST_ARRIVAL",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Megabeast / Forgotten Beast arrives (DF2014 wiki lead: BOX/DO_MEGA, no RECENTER).",
	},
	{
		"label": "WEREBEAST_ARRIVAL",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Werebeast arrives (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "UNDEAD_ATTACK",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Undead attack / necromancer siege (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "DEITY_CURSE",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "Deity curse event (DF2014 wiki lead: BOX/DO_MEGA).",
	},
	{
		"label": "NEW_HOLDING",
		"wiki_lead_box": true,
		"wiki_lead_pause": false,
		"wiki_lead_recenter": false,
		"verify_flag": "VERIFY_047_TXT_DIFF",
		"note": "New holding established (DF2014 wiki lead: BOX/DO_MEGA).",
	},
]

## VERIFY item 7 (interim): mirrors PAUSE_BOX_RECENTRE_MACHINE rows 1, 4, and 8.
const INTERIM_BOX_DISMISSAL: Dictionary = {
	"enter": "works",
	"space": "does-nothing",
	"escape": "does-nothing",
	"click": "does-nothing",
	"stays_paused_after_dismissal": true,
	"next_keypress_eaten": false,
	"verify_status": "VERIFY_per_label_class",
}

## 7-item VERIFY table (columns: item, interim_value_carried, source_checked, verdict).
## Kept explicitly interim until verified cell-by-cell against DF2014:Announcement,
## DF2014:announcements.txt, and real 0.47.05 behaviour.
const VERIFY_TABLE: Array[Dictionary] = [
	{
		"index": 1,
		"item": "bottom_line_count_N",
		"interim_value_carried": "3",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 2,
		"item": "reserved_rows_versus_overlay",
		"interim_value_carried": "overlay on bottom map rows (no reserved band/window)",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 3,
		"item": "column_span",
		"interim_value_carried": "map columns (map_rect.position.x .. map_rect.size.x)",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 4,
		"item": "newest_position",
		"interim_value_carried": "newest last / bottom-most row",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 5,
		"item": "expiry_rule",
		"interim_value_carried": "displaced-only (VERIFY)",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 6,
		"item": "duplicate_line_rule",
		"interim_value_carried": "per-event, no xN compression",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
	{
		"index": 7,
		"item": "box_space_esc_click_and_stay_paused_per_label_class",
		"interim_value_carried": "Enter: works; Space: does nothing; Esc: does nothing; Click: does nothing; stays paused after dismissal (VERIFY per label class); next keypress not eaten",
		"source_checked": "Prompt 12.6 sole-owner table vs DF2014:Announcement & DF2014:announcements.txt",
		"verdict": "INTERIM_VERIFY",
	},
]

## Audit record of superseded implemented sentences (Prompts 1, 11, 11.1, 12, and 6.6 bottom-line wording).
## Winners: Prompt 6.5 ("announcements as coloured text lines along the bottom", "remove the boxed panel borders")
## and Prompt 6.6 (framed centred announcement box only; grey/white bottom-line wording superseded).
const SUPERSEDED_IMPLEMENTED_SENTENCES: Array[Dictionary] = [
	{
		"prompt": "Prompt 1",
		"superseded_behaviour": "Bottom announcement area / bar treated as a reserved bottom panel/container.",
		"winner": "Prompt 6.5 (plain coloured text lines along the bottom, no boxed panel borders).",
	},
	{
		"prompt": "Prompt 6.6 (bottom-line wording only)",
		"superseded_behaviour": "Grey/white single-line wording as applied to the bottom announcement lines.",
		"winner": "Per-label colour from CP437.ANNOUNCEMENT_TYPES on plain bottom announcement lines; Prompt 6.6's framed centred BOX modal survives.",
	},
	{
		"prompt": "Prompt 11 / Prompt 11.1",
		"superseded_behaviour": "Any wording or layout treating bottom announcements as a boxed window/panel, border glyphs, header/title, distinct background, scrollbar, close button, or clickable strip.",
		"winner": "Prompt 6.5 (plain coloured text lines on black, zero container chrome or clickability).",
	},
	{
		"prompt": "Prompt 12",
		"superseded_behaviour": "\"ticker\" model and Enter/Space/Esc dismissal of the announcement box.",
		"winner": "\"bottom announcement lines\" + \"announcement box (BOX modal)\" with Enter-only dismissal, Space/Esc/click explicitly ignored, stay-paused after dismissal, and post-dismissal repeat into bottom lines and `a` list.",
	},
]

## Forbidden border/box-drawing CP437 glyph codes that must NEVER appear in bottom announcement lines.
const BORDER_GLYPH_CODES: Array[int] = [
	CP437.G_BOX_H,
	CP437.G_BOX_V,
	CP437.G_BOX_TL,
	CP437.G_BOX_TR,
	CP437.G_BOX_BL,
	CP437.G_BOX_BR,
	CP437.G_BOX_DH,
	CP437.G_BOX_DV,
	CP437.G_BOX_DTL,
	CP437.G_BOX_DTR,
	CP437.G_BOX_DBL,
	CP437.G_BOX_DBR,
]


## Two distinct indicator families on the fortress main view (Classic DF 0.47.05):
##   Family 1: ALERT routing indicators — lit ONLY by ALERT routing in data/init/announcements.txt.
##   Family 2: Report flags — lit ONLY by report creation via UCR (never UCR_A, never ALERT).
##             DF2014: "In the upper left corner... report flags... C: new combat report, H: hunting, S: sparring. Press r... flags will be reset."
##             Report-flag sentences belong to `r: Reports` only; NO report-flag sentence appears on the main view (VERIFY).
const INDICATOR_FAMILIES_TABLE: Array[Dictionary] = [
	{
		"family": "ALERT_ROUTING",
		"letter": "A",
		"glyph": CP437.G_A_UPPER,
		"fg": CP437.YELLOW,
		"bg": CP437.BLACK,
		"position": "bottom-left of active map immediately above visible bottom announcement lines",
		"trigger": "ALERT routing option in data/init/announcements.txt",
		"clearing_screen": "a (Announcements)",
		"ui_flag": "unread_announcements",
		"main_view_sentence": "None",
	},
	{
		"family": "REPORT_FLAGS",
		"letter": "C",
		"glyph": CP437.G_C_UPPER,
		"fg": CP437.LRED,
		"bg": CP437.BLACK,
		"position": "upper-left corner of active map (below FPS / *PAUSED* if shown)",
		"trigger": "New combat report created via UCR / UNIT_COMBAT_REPORT",
		"clearing_screen": "r (Reports)",
		"ui_flag": "unread_report_combat",
		"main_view_sentence": "None (belongs to r: Reports only; VERIFY)",
	},
	{
		"family": "REPORT_FLAGS",
		"letter": "H",
		"glyph": CP437.G_H_UPPER,
		"fg": CP437.LGREEN,
		"bg": CP437.BLACK,
		"position": "upper-left corner of active map (below FPS / *PAUSED* if shown)",
		"trigger": "New hunting report created via UCR / UNIT_COMBAT_REPORT",
		"clearing_screen": "r (Reports)",
		"ui_flag": "unread_report_hunting",
		"main_view_sentence": "None (belongs to r: Reports only; VERIFY)",
	},
	{
		"family": "REPORT_FLAGS",
		"letter": "S",
		"glyph": CP437.G_S_UPPER,
		"fg": CP437.LCYAN,
		"bg": CP437.BLACK,
		"position": "upper-left corner of active map (below FPS / *PAUSED* if shown)",
		"trigger": "New sparring report created via UCR / UNIT_COMBAT_REPORT",
		"clearing_screen": "r (Reports)",
		"ui_flag": "unread_report_sparring",
		"main_view_sentence": "None (belongs to r: Reports only; VERIFY)",
	},
]

# ---------------------------------------------------------------------------
# Per-label colour resolution
# ---------------------------------------------------------------------------

## Resolves the per-label CP437 foreground colour for an announcement record.
## Per-label colour always wins over any grey/white bottom-line override.
static func resolve_color_slot(entry: Dictionary) -> int:
	var ev_u: String = str(entry.get("event_type", "")).strip_edges().to_upper()
	if not ev_u.is_empty() and AnnouncementCatalogue.has_label(ev_u):
		return AnnouncementCatalogue.get_label_color_slot(ev_u, CP437.LGRAY)
	var lbl: String = str(entry.get("label", "")).strip_edges().to_lower()
	if not lbl.is_empty() and CP437.ANNOUNCEMENT_TYPES.has(lbl):
		return CP437.get_announcement_color(lbl, CP437.LGRAY)
	var ev_type: String = ev_u.to_lower()
	if not ev_type.is_empty() and CP437.ANNOUNCEMENT_TYPES.has(ev_type):
		return CP437.get_announcement_color(ev_type, CP437.LGRAY)
	var fallback_slot: int = int(entry.get("color_slot", entry.get("color", CP437.LGRAY)))
	return CP437.safe_fg(fallback_slot, CP437.BLACK)


# ---------------------------------------------------------------------------
# Bottom announcement lines (plain coloured text on black, nothing else)
# ---------------------------------------------------------------------------

## Vertical row stride (in grid cells) between adjacent bottom announcement lines.
## Stride 1 packs up to INTERIM_BOTTOM_LINE_COUNT (3) plain lines cleanly inside
## the 3-row announcement_rect, newest last (bottom-aligned to total_rows - 1).
const BOTTOM_LINE_ROW_STRIDE := 1


## Returns the total vertical row span (in grid cells) occupied from the topmost bottom
## announcement line down to the bottom-most row of the announcement area.
static func get_bottom_lines_row_span(lines_count: int) -> int:
	if lines_count <= 0:
		return 0
	return 1 + (lines_count - 1) * BOTTOM_LINE_ROW_STRIDE


## Returns the grid row index of bottom announcement line `line_index`
## (0 = oldest shown, lines_count - 1 = newest bottom-most at area_bottom - 1).
static func get_bottom_line_row(area_bottom: int, lines_count: int, line_index: int) -> int:
	var span: int = get_bottom_lines_row_span(lines_count)
	var start_row: int = area_bottom - span
	return start_row + line_index * BOTTOM_LINE_ROW_STRIDE


## Classic 0.47.05 bottom announcement (pinned by live capture 2026-12-18,
## realdf-ann-6..12 at 80x25): ONE announcement at a time, centred in the
## bottom frame row (grid.rows - 1) spanning the full grid width, coloured
## text on black over the grey frame, with a light-grey " [MORE]" suffix
## while further announcements are queued behind it. The queue cycles
## oldest-first; each announcement holds the row for BOTTOM_DISPLAY_TICKS
## ticks, then the next takes over, and the row returns to plain grey frame
## once the queue drains. Long text is never wrapped or split across rows:
## it fits the full-width span, truncating only past the whole grid width
## (with [MORE] preserved). This replaces the interim 3-line map-width
## stack, which clipped long names at the map edge (Mikey playtest
## 2026-12-18: mandate name split/clipped, stray alert A).
const BOTTOM_DISPLAY_TICKS := 200

static func render_bottom_lines(grid: TerminalGrid, sim: Simulation, _target_rect: Rect2i) -> int:
	if grid == null or sim == null or grid.cols <= 0 or grid.rows <= 0:
		return 0
	var lines: Array[Dictionary] = sim.get_bottom_announcement_lines(INTERIM_BOTTOM_LINE_COUNT)
	if lines.is_empty():
		return 0
	var first_tick: int = int(lines[0].get("tick", sim.tick))
	var slot: int = maxi(0, (sim.tick - first_tick) / BOTTOM_DISPLAY_TICKS)
	if slot >= lines.size():
		return 0
	var a_entry: Dictionary = lines[slot]
	var ann_col: int = resolve_color_slot(a_entry)
	var ann_txt: String = str(a_entry.get("text", "")).replace("\n", " ").replace("\r", "").strip_edges()
	if ann_txt.is_empty():
		return 0
	var more_suffix: String = " [MORE]" if slot < lines.size() - 1 else ""
	var max_text: int = maxi(0, grid.cols - more_suffix.length())
	if ann_txt.length() > max_text:
		ann_txt = ann_txt.substr(0, max_text).strip_edges(false, true)
	var total_w: int = ann_txt.length() + more_suffix.length()
	var start_x: int = maxi(0, (grid.cols - total_w + 1) / 2)
	var row_y: int = grid.rows - 1
	grid.fill_rect(start_x, row_y, total_w, 1, CP437.G_SPACE, CP437.LIGHT_GREY, CP437.BLACK)
	grid.put_text(start_x, row_y, ann_txt, ann_col, CP437.BLACK, ann_txt.length(), TerminalGrid.JUSTIFY_CENTER if more_suffix.is_empty() else TerminalGrid.JUSTIFY_LEFT)
	if not more_suffix.is_empty():
		grid.put_text(start_x + ann_txt.length(), row_y, more_suffix, CP437.LIGHT_GREY, CP437.BLACK, more_suffix.length(), TerminalGrid.JUSTIFY_CENTER)
	return 1


# ---------------------------------------------------------------------------
# Prompt 12.11: Single-owner 8-row state machine accessors & 9-label BOX diff
# ---------------------------------------------------------------------------

static func get_pause_box_recentre_machine() -> Array[Dictionary]:
	return PAUSE_BOX_RECENTRE_MACHINE.duplicate(true)


static func get_machine_row(row_name: String) -> Dictionary:
	for row in PAUSE_BOX_RECENTRE_MACHINE:
		if str(row.get("row", "")) == row_name:
			return row
	return {}


static func get_wiki_lead_9_box_labels() -> Array[Dictionary]:
	return WIKI_LEAD_9_BOX_LABELS.duplicate(true)


## Produces the 9-row transcription-diff of WIKI_LEAD_9_BOX_LABELS against data/init/announcements.txt.
## Columns per row: label, present_in_txt, box_default, pause_default, recenter_default, verdict, note.
static func diff_9_label_box_set(announcements_txt_path: String = AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH) -> Dictionary:
	var rows: Array[Dictionary] = []
	var mismatches: Array[String] = []
	var verify_flagged: Array[String] = []
	var parsed: Dictionary = {}

	if FileAccess.file_exists(announcements_txt_path):
		var f: FileAccess = FileAccess.open(announcements_txt_path, FileAccess.READ)
		if f != null:
			var raw: String = f.get_as_text()
			f.close()
			parsed = AnnouncementsConfig.parse_announcements_txt_string(raw, announcements_txt_path, false)

	var seen_keys: Dictionary = parsed.get("seen_keys", {})
	var rules: Dictionary = parsed.get("rules", {})

	for entry in WIKI_LEAD_9_BOX_LABELS:
		var lbl: String = str(entry.get("label", ""))
		var present: bool = seen_keys.has(lbl)
		var r: Dictionary = rules.get(lbl, {}) if present else {}
		var box_def: bool = bool(r.get("box", false))
		var pause_def: bool = bool(r.get("pause", false))
		var recenter_def: bool = bool(r.get("recenter", false))
		var vflag: String = str(entry.get("verify_flag", "VERIFY"))
		var verdict: String = ""
		if not present:
			verdict = "MISMATCH_ABSENT_IN_TXT"
			mismatches.append("%s: present in wiki-lead 9-label set, ABSENT in %s" % [lbl, announcements_txt_path])
		elif not box_def:
			verdict = "MISMATCH_BOX_ABSENT"
			mismatches.append("%s: BOX/DO_MEGA default ABSENT in %s" % [lbl, announcements_txt_path])
		elif lbl == "MOUNTAINHOME":
			verdict = "VERIFY_NOT_BAKED (MOUNTAINHOME carries explicit VERIFY flag; excluded from T/shares)"
			verify_flagged.append(lbl)
		else:
			verdict = "MATCH_WIKI_LEAD_VERIFY_047_INSTALL"
			verify_flagged.append(lbl)

		rows.append({
			"label": lbl,
			"present_in_txt": present,
			"box_default": "present" if box_def else "absent",
			"pause_default": "present" if pause_def else "absent",
			"recenter_default": "present" if recenter_def else "absent",
			"verify_flag": vflag,
			"verdict": verdict,
			"note": str(entry.get("note", "")),
		})

	return {
		"ok": mismatches.is_empty() and rows.size() == 9,
		"count": rows.size(),
		"rows": rows,
		"mismatches": mismatches,
		"verify_flagged": verify_flagged,
		"source": announcements_txt_path,
	}


## Prompt 12.10 Same-Tick Ordering & Tick Timing Specification.
## Cross-references Prompt 12.11 (PAUSE_BOX_RECENTRE_MACHINE) and Prompt 12.6 (SOLE_OWNER_BOTTOM_LINE_TABLE)
## without restating or overriding any of their owned values.
const SAME_TICK_ORDERING_RULE: Dictionary = {
	"rule": "generation_order",
	"sort_keys": ["tick", "seq", "id"],
	"tie_breaker": "monotonic_seq_then_id",
	"processing_point": "end_of_tick_step_7",
	"phase_order": [
		"_step_1_drain_inputs",
		"_step_2_update_creatures",
		"_step_3_update_jobs",
		"_step_4_update_fluids",
		"_step_5_update_temperature",
		"_step_6_update_events",
		"_step_7_commit_tick_announcements",
	],
	"display_latency": "end_of_generating_tick_before_next_render [1-tick display latency VERIFY against 0.47.05]",
	"frame_step_rule": "Identical to running play: one step (.) runs one step_tick() including _step_7_commit_tick_announcements() and routes exactly that step's announcements.",
	"machine_owner_ref": "Prompt 12.11 (AnnouncementPresentation.PAUSE_BOX_RECENTRE_MACHINE)",
	"bottom_line_owner_ref": "Prompt 12.6 Requirement 3 (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE)",
	"verify_status": "VERIFY/PARTIAL (strict generation order (tick, seq, id) + end-of-tick commit safe default; no invented priority table)",
}

## Prompt 12.10 Recenter Mode Interaction Table.
## Timing relative to BOX dismissal is owned solely by Prompt 12.11 (PAUSE_BOX_RECENTRE_MACHINE row 'recentre_timing').
const RECENTER_MODE_INTERACTION_TABLE: Array[Dictionary] = [
	{
		"mode_id": "look",
		"key": "k",
		"mode_survives": true,
		"cursor_moves_with_view": true,
		"follow_effect": "n/a",
		"status": "VERIFY/PARTIAL",
	},
	{
		"mode_id": "view_units",
		"key": "v",
		"mode_survives": true,
		"cursor_moves_with_view": true,
		"follow_effect": "n/a",
		"status": "VERIFY/PARTIAL",
	},
	{
		"mode_id": "designate",
		"key": "d",
		"mode_survives": true,
		"cursor_moves_with_view": true,
		"follow_effect": "n/a",
		"status": "VERIFY/PARTIAL",
	},
	{
		"mode_id": "build_place",
		"key": "b",
		"mode_survives": true,
		"cursor_moves_with_view": true,
		"follow_effect": "n/a",
		"status": "VERIFY/PARTIAL",
	},
	{
		"mode_id": "follow",
		"key": "f",
		"mode_survives": false,
		"cursor_moves_with_view": true,
		"follow_effect": "cancelled_cleanly (follow_target_id=0; never retargeted)",
		"status": "PINNED",
	},
]


static func get_same_tick_ordering_rule() -> Dictionary:
	return SAME_TICK_ORDERING_RULE.duplicate(true)


static func get_recenter_mode_interaction_table() -> Array[Dictionary]:
	return RECENTER_MODE_INTERACTION_TABLE.duplicate(true)


# ---------------------------------------------------------------------------
# Announcement Queue Persistence Successor (succeeds 12.6, 12.7, 12.11, 12.15)
# Sole owner of the 7-row serialisation table (Prompt 20.4 & 12.10 cite this).
# Interim defaults gated greppably behind Prompt 12.14 VRF_12_Q_* register IDs.
# ---------------------------------------------------------------------------

const SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN: Dictionary = {
	"register_id": "VRF_12_Q_OPEN_BOX_REOPEN",
	"reopen_open_box_on_load": true,
	"reopen_ahead_of_pending": true,
	"dismiss_advances_by": 1,
	"serialise_mode": "serialise_exactly",
	"rebuild_from_log_shipped": false,
	"load_generates_announcement": false,
	"owner": "12.11.1",
	"deadline": "12.12",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_Q_RECENTER_ON_LOAD: Dictionary = {
	"register_id": "VRF_12_Q_RECENTER_ON_LOAD",
	"refire_recenter_on_load": false,
	"discharge_recenter_flag_at_load": true,
	"camera_restores_as_saved": true,
	"owner": "12.11.1",
	"deadline": "12.12",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_Q_COALESCE_BOX: Dictionary = {
	"register_id": "VRF_12_Q_COALESCE_BOX",
	"coalesce_duplicates_on_save": false,
	"coalesce_duplicates_on_load": false,
	"owner": "12.11.1",
	"deadline": "12.12",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_Q_MODE_TRANSITION: Dictionary = {
	"register_id": "VRF_12_Q_MODE_TRANSITION",
	"fortress_box_crosses_mode_boundary": false,
	"discharge_on_retire": true,
	"discharge_on_abandon": true,
	"discharge_on_fortress_death": true,
	"keep_announcements_in_fortress_history": true,
	"unretire_reclaim_empty_queue": true,
	"unretire_reclaim_no_inherited_pause": true,
	"separate_queues_for_adventure_and_legends": true,
	"owner": "12.11.1",
	"deadline": "21",
	"status": "VERIFY",
}

## Sole-owner 7-row Announcement Queue Serialisation Table (rows a-g).
## Retention counts and bottom-line geometry remain owned by Prompt 12.15 / 12.6 (cited, not restated).
## Interim default: every row is serialise-exactly; rebuild-from-log is NOT shipped.
const ANNOUNCEMENT_QUEUE_SERIALISATION_TABLE: Array[Dictionary] = [
	{
		"row_id": "a",
		"item": "Pending BOX queue (ordered FIFO behind open BOX)",
		"fields": "Array of entries in order: label (event_type/label), rendered text with substitutions resolved, firing date_str/tick, location (x,y,z) or explicit location_marker='none', queue_position (1..k), plus id, seq, color_slot, involved_entities, routing",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.pending_box_queue; rebuild-from-log not shipped)",
		"commit_point": "Fortress save commit point (atomic with world save; never torn half-queue); updated on BOX enqueue and dismissal",
		"exactly_once_rule": "Preserved in exact FIFO order without coalescing duplicates (VRF_12_Q_COALESCE_BOX); missing/out-of-bounds location keeps text & position with location_marker='none' (Prompt 12.15 no-location behaviour, never dropped); discharged on retire/abandon/fortress death (VRF_12_Q_MODE_TRANSITION); isolated per mode (Fortress/Adventure/Legends)",
		"verify_register_id": "VRF_12_Q_COALESCE_BOX",
		"status": "VERIFY (interim default: serialise-exactly, no coalescing)",
	},
	{
		"row_id": "b",
		"item": "BOX open at save time (distinguished from merely pending entries)",
		"fields": "Single entry dict (same schema as row a, queue_position=0, is_open_box=true) or empty {} when no BOX is open",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.open_box, distinct from pending_box_queue)",
		"commit_point": "Fortress save commit point; cleared immediately at dismissal moment before next pending entry presentation",
		"exactly_once_rule": "Reopens once on load ahead of pending_box_queue in saved order without replaying announcement, duplicating bottom line/log, or firing a second pause (VRF_12_Q_OPEN_BOX_REOPEN); dismissing consumes exactly this entry; discharged on mode transition (VRF_12_Q_MODE_TRANSITION)",
		"verify_register_id": "VRF_12_Q_OPEN_BOX_REOPEN",
		"status": "VERIFY (interim default: reopens once ahead of pending entries)",
	},
	{
		"row_id": "c",
		"item": "Pending PAUSE flag and the entry that raised it",
		"fields": "pending_pause (bool), paused (bool), pause_reason (String), pending_pause_entry ({id, seq, tick, event_type, text} or {}), pending_pause_queue (deferred pauses raised while BOX open)",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.{pending_pause, paused, pause_reason, pending_pause_entry, pending_pause_queue})",
		"commit_point": "Fortress save commit point; mutated on PAUSE routing, BOX open/dismissal, or explicit player unpause",
		"exactly_once_rule": "Restores paused state on load without a second pause event, replayed announcement, or duplicate bottom line/log entry; deferred pauses apply once when BOX queue drains; discharged on retire/abandon/fortress death so unretire/reclaim inherits no pause (VRF_12_Q_MODE_TRANSITION)",
		"verify_register_id": "VRF_12_Q_OPEN_BOX_REOPEN",
		"status": "VERIFY (interim default: restores paused state silently, no second pause)",
	},
	{
		"row_id": "d",
		"item": "Pending RECENTER flag, its target, and the entry that raised it",
		"fields": "pending_recenter (bool), pending_recenter_target ({has_location, x, y, z, location_marker}), pending_recenter_entry ({id, seq, tick, event_type, text} or {})",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.{pending_recenter, pending_recenter_target, pending_recenter_entry})",
		"commit_point": "Fortress save commit point; cleared on execution, load discharge, or mode transition",
		"exactly_once_rule": "Does NOT re-fire on load under interim default: camera restores as saved and pending_recenter discharges at load (VRF_12_Q_RECENTER_ON_LOAD); discharged on mode transition without affecting Legends/Adventure",
		"verify_register_id": "VRF_12_Q_RECENTER_ON_LOAD",
		"status": "VERIFY (interim default: discharges at load, camera stays as saved)",
	},
	{
		"row_id": "e",
		"item": "ALERT state raised by a queued entry",
		"fields": "alert_active (bool / unread_announcements), alert_entry ({id, seq, tick, event_type, text} or {})",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.{alert_active, alert_entry})",
		"commit_point": "Fortress save commit point; lit by ALERT-routed entry, cleared on opening 'a' Announcements or mode transition",
		"exactly_once_rule": "Restores 'A' ALERT indicator on load without re-firing announcement or duplicating log; discharged on retire/abandon/fortress death; never leaks into Legends/Adventure (VRF_12_Q_MODE_TRANSITION)",
		"verify_register_id": "VRF_12_Q_MODE_TRANSITION",
		"status": "VERIFY (interim default: serialise-exactly, discharged on mode transition)",
	},
	{
		"row_id": "f",
		"item": "Dismissal / acknowledgement state (already-dismissed entries)",
		"fields": "dismissed_box_ids (Array[int]), dismissed_box_entries (Array[{id, seq, tick, event_type, dismissed_at_tick}]), last_dismissed_id (int), last_dismissed_seq (int), dismissal_count (int)",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.{dismissed_box_ids, dismissed_box_entries, last_dismissed_id, last_dismissed_seq, dismissal_count})",
		"commit_point": "Recorded immediately upon Enter dismissal before next entry presentation; committed atomically at fortress save commit point",
		"exactly_once_rule": "Dismissing open BOX consumes exactly that entry and records dismissal immediately; saving between dismissal and presentation, loading, and dismissing again neither resurrects the dismissed entry nor skips its successor",
		"verify_register_id": "VRF_12_Q_OPEN_BOX_REOPEN",
		"status": "PINNED (exactly-once dismissal across save/load boundary)",
	},
	{
		"row_id": "g",
		"item": "Bottom announcement line contents, order, and expiry/age counter",
		"fields": "bottom_lines (ordered oldest-shown to newest bottom-most; retention count N=3 and geometry cited from Prompt 12.15/12.6 SOLE_OWNER_BOTTOM_LINE_TABLE); each entry carries id, seq, tick, date_str, event_type, label, text, color_slot, has_location, x/y/z, location_marker, age_ticks, expiry_ticks (-1 = displaced-only)",
		"stored_form": "serialised field (serialise-exactly: fortress_sim.announcement_queue_state.bottom_lines; rebuild-from-log not shipped)",
		"commit_point": "Fortress save commit point; updated on display-visible announcement commit or dismissed-BOX repeat",
		"exactly_once_rule": "Restored verbatim in saved order on load; load generates no announcement of its own; mode-isolated and cleared on mode transition while announcements remain in fortress history",
		"verify_register_id": "VRF_12_Q_OPEN_BOX_REOPEN",
		"status": "VERIFY (interim default: serialise-exactly, zero load announcement)",
	},
]


static func get_announcement_queue_serialisation_table() -> Array[Dictionary]:
	return ANNOUNCEMENT_QUEUE_SERIALISATION_TABLE.duplicate(true)


## Deterministically sorts a batch of announcements by (tick, seq, id) so same-tick ordering
## is strictly identical across save/load, frame caps, window sizes, and hash iteration order.
static func sort_same_tick_announcements(batch: Array[Dictionary]) -> Array[Dictionary]:
	var sorted: Array[Dictionary] = []
	for item in batch:
		sorted.append(item)
	sorted.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ta: int = int(a.get("tick", 0))
		var tb: int = int(b.get("tick", 0))
		if ta != tb:
			return ta < tb
		var sa: int = int(a.get("seq", a.get("id", 0)))
		var sb: int = int(b.get("seq", b.get("id", 0)))
		if sa != sb:
			return sa < sb
		return int(a.get("id", 0)) < int(b.get("id", 0))
	)
	return sorted


## Executes same-tick routing for a single announcement strictly according to
## PAUSE_BOX_RECENTRE_MACHINE rows `same_tick_order` and `recentre_timing`.
## If a PAUSE announcement arrives while a BOX modal is already open, it queues in
## `ui["pending_pause_queue"]` in deterministic (tick, seq, id) order and applies when
## the BOX queue drains (never dropped, never applied silently behind an open box).
static func apply_same_tick_routing(
	a: Dictionary,
	routing: Dictionary,
	ui: Dictionary,
	sim: Simulation,
	cur_screen: String,
	recenter_cb: Callable = Callable()
) -> Dictionary:
	var order_row: Dictionary = get_machine_row("same_tick_order")
	var timing_row: Dictionary = get_machine_row("recentre_timing")
	var step_order: Array = order_row.get("order", ["ALERT_UCR", "PAUSE", "RECENTER", "BOX"])
	var timing_mode: String = str(timing_row.get("timing", "before_box_opens"))

	var executed_steps: Array[String] = []
	var paused_triggered: bool = false
	var deferred_pause_queued: bool = false
	var recentered: bool = false
	var box_queued: bool = false
	var alert_lit: bool = false
	var report_flag_lit: String = ""

	# Record pre-box pause state and whether a BOX modal is already open before routing this record.
	var was_paused_before: bool = bool(ui.get("paused", false))
	var pre_box_pause_reason: String = str(ui.get("pause_reason", "player" if was_paused_before else "running"))
	if pre_box_pause_reason.is_empty():
		pre_box_pause_reason = "player" if was_paused_before else "running"
	var box_already_open: bool = is_box_modal_open(ui)

	for step_v in step_order:
		var step: String = str(step_v)
		match step:
			"ALERT_UCR":
				if bool(routing.get("alert", false)) and (sim == null or sim.is_announcement_visible_for_display(a)):
					if cur_screen != "announcements":
						ui["unread_announcements"] = true
						ui["alert_entry"] = _make_entry_ref(a)
						alert_lit = true
						executed_steps.append("ALERT")
				if bool(a.get("created_report", false)) and cur_screen != "reports":
					var rkind: String = str(a.get("created_report_kind", "combat"))
					if rkind == "hunting":
						ui["unread_report_hunting"] = true
					elif rkind == "sparring":
						ui["unread_report_sparring"] = true
					else:
						ui["unread_report_combat"] = true
					report_flag_lit = rkind
					executed_steps.append("UCR_FLAG_%s" % rkind.to_upper())
			"PAUSE":
				if bool(routing.get("pause", false)):
					var pause_ref: Dictionary = _make_entry_ref(a)
					if box_already_open:
						var pq: Array = ui.get("pending_pause_queue", [])
						pq.append(pause_ref)
						var pq_typed: Array[Dictionary] = []
						for pitem in pq:
							if pitem is Dictionary:
								pq_typed.append(pitem as Dictionary)
						ui["pending_pause_queue"] = sort_same_tick_announcements(pq_typed)
						ui["pending_pause"] = true
						if not (ui.get("pending_pause_entry") is Dictionary) or (ui.get("pending_pause_entry") as Dictionary).is_empty():
							ui["pending_pause_entry"] = pause_ref
						deferred_pause_queued = true
						executed_steps.append("DEFER_PAUSE")
					else:
						ui["paused"] = true
						ui["pause_reason"] = "announcement"
						ui["pending_pause"] = true
						ui["pending_pause_entry"] = pause_ref
						paused_triggered = true
						executed_steps.append("PAUSE")
			"RECENTER":
				if bool(routing.get("recenter", false)) and bool(a.get("has_location", false)):
					if timing_mode == "before_box_opens" or not bool(routing.get("box", false)):
						if recenter_cb.is_valid():
							recentered = bool(recenter_cb.call(a))
							clear_pending_recenter(ui)
						else:
							stage_pending_recenter(ui, a)
							recentered = true
						executed_steps.append("RECENTER")
					else:
						stage_pending_recenter(ui, a)
						executed_steps.append("DEFER_RECENTER")
			"BOX":
				if bool(routing.get("box", false)):
					var box_entry: Dictionary = a.duplicate(false)
					box_entry["_pre_box_paused"] = was_paused_before
					box_entry["_pre_box_pause_reason"] = pre_box_pause_reason
					box_entry["_had_pause_token"] = bool(routing.get("pause", false))
					queue_box_announcement(ui, box_entry, sim)
					box_queued = true
					executed_steps.append("BOX")

	if sim != null:
		sim.announcement_queue_state = capture_queue_state(ui, sim)

	return {
		"executed_steps": executed_steps,
		"paused_triggered": paused_triggered,
		"deferred_pause_queued": deferred_pause_queued,
		"recentered": recentered,
		"box_queued": box_queued,
		"alert_lit": alert_lit,
		"report_flag_lit": report_flag_lit,
		"recentre_timing": timing_mode,
	}


# ---------------------------------------------------------------------------
# Announcement Queue Persistence Helpers (Rows a-g, Two-Phase Dismissal, Mode Discharge)
# ---------------------------------------------------------------------------

static func _make_entry_ref(a: Dictionary) -> Dictionary:
	if a.is_empty():
		return {}
	return {
		"id": int(a.get("id", 0)),
		"seq": int(a.get("seq", a.get("id", 0))),
		"tick": int(a.get("tick", 0)),
		"date_str": str(a.get("date_str", a.get("date", ""))),
		"event_type": str(a.get("event_type", "")),
		"label": str(a.get("label", "")),
		"text": str(a.get("text", "")),
	}


static func make_empty_queue_state(mode: String = "fortress") -> Dictionary:
	return {
		"schema": 1,
		"mode": mode,
		"saved_tick": 0,
		"serialise_mode": str(SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN.get("serialise_mode", "serialise_exactly")),
		# (a) pending BOX queue (FIFO behind open BOX)
		"pending_box_queue": [],
		# (b) open BOX at save time (distinguished from merely pending entries)
		"open_box": {},
		# (c) pending PAUSE flag and entry that raised it
		"pending_pause": false,
		"paused": false,
		"pause_reason": "",
		"pending_pause_entry": {},
		"pending_pause_queue": [],
		# (d) pending RECENTER flag, target, and entry that raised it
		"pending_recenter": false,
		"pending_recenter_target": {"has_location": false, "location_marker": "none"},
		"pending_recenter_entry": {},
		# (e) ALERT state raised by a queued entry
		"alert_active": false,
		"alert_entry": {},
		# (f) dismissal / acknowledgement state
		"dismissed_box_ids": [],
		"dismissed_box_entries": [],
		"last_dismissed_id": 0,
		"last_dismissed_seq": 0,
		"dismissal_count": 0,
		# (g) bottom announcement line contents, order, and expiry/age counters
		"bottom_lines": [],
		# Mode-transition discharge metadata
		"discharged_reason": "",
		"discharged_at_tick": -1,
	}


static func make_empty_ui_queue_state(mode: String = "fortress") -> Dictionary:
	var ui: Dictionary = {}
	init_ui_queue_fields(ui, mode)
	return ui


static func init_ui_queue_fields(ui: Dictionary, mode: String = "fortress") -> void:
	ui["queue_mode"] = mode
	if not ui.has("open_box"):
		ui["open_box"] = {}
	if not ui.has("pending_box_queue"):
		ui["pending_box_queue"] = []
	if not ui.has("popup_queue"):
		ui["popup_queue"] = []
	if not ui.has("pending_pause"):
		ui["pending_pause"] = false
	if not ui.has("paused"):
		ui["paused"] = false
	if not ui.has("pause_reason"):
		ui["pause_reason"] = ""
	if not ui.has("pending_pause_entry"):
		ui["pending_pause_entry"] = {}
	if not ui.has("pending_pause_queue"):
		ui["pending_pause_queue"] = []
	if not ui.has("last_applied_deferred_pauses"):
		ui["last_applied_deferred_pauses"] = []
	if not ui.has("pending_recenter"):
		ui["pending_recenter"] = false
	if not ui.has("pending_recenter_target"):
		ui["pending_recenter_target"] = {"has_location": false, "location_marker": "none"}
	if not ui.has("pending_recenter_entry"):
		ui["pending_recenter_entry"] = {}
	if not ui.has("unread_announcements"):
		ui["unread_announcements"] = false
	if not ui.has("alert_entry"):
		ui["alert_entry"] = {}
	if not ui.has("dismissed_box_ids"):
		ui["dismissed_box_ids"] = []
	if not ui.has("dismissed_box_entries"):
		ui["dismissed_box_entries"] = []
	if not ui.has("last_dismissed_id"):
		ui["last_dismissed_id"] = 0
	if not ui.has("last_dismissed_seq"):
		ui["last_dismissed_seq"] = 0
	if not ui.has("dismissal_count"):
		ui["dismissal_count"] = 0


static func reset_ui_queue_state(ui: Dictionary, mode: String = "fortress") -> void:
	ui["queue_mode"] = mode
	ui["open_box"] = {}
	ui["pending_box_queue"] = []
	ui["popup_queue"] = []
	ui["pending_pause"] = false
	ui["paused"] = false
	ui["pause_reason"] = ""
	ui["pending_pause_entry"] = {}
	ui["pending_pause_queue"] = []
	ui["last_applied_deferred_pauses"] = []
	ui["pending_recenter"] = false
	ui["pending_recenter_target"] = {"has_location": false, "location_marker": "none"}
	ui["pending_recenter_entry"] = {}
	ui["unread_announcements"] = false
	ui["alert_entry"] = {}
	ui["dismissed_box_ids"] = []
	ui["dismissed_box_entries"] = []
	ui["last_dismissed_id"] = 0
	ui["last_dismissed_seq"] = 0
	ui["dismissal_count"] = 0


static func stage_pending_recenter(ui: Dictionary, entry: Dictionary) -> void:
	var has_loc: bool = bool(entry.get("has_location", false)) and entry.get("x", null) != null and entry.get("y", null) != null and entry.get("z", null) != null
	if not has_loc:
		ui["pending_recenter"] = false
		ui["pending_recenter_target"] = {"has_location": false, "location_marker": "none"}
		ui["pending_recenter_entry"] = {}
		return
	ui["pending_recenter"] = true
	ui["pending_recenter_target"] = {
		"has_location": true,
		"x": int(entry["x"]),
		"y": int(entry["y"]),
		"z": int(entry["z"]),
		"location_marker": "coords",
	}
	ui["pending_recenter_entry"] = _make_entry_ref(entry)


static func clear_pending_recenter(ui: Dictionary) -> void:
	ui["pending_recenter"] = false
	ui["pending_recenter_target"] = {"has_location": false, "location_marker": "none"}
	ui["pending_recenter_entry"] = {}


## Normalizes a BOX entry for exact serialisation (rows a and b).
## Preserves text, label, firing date/tick, queue_position, and explicit location or location_marker='none'.
## If a location target is out of world bounds / no longer exists, keeps text & position with Prompt 12.15 no-location behaviour.
static func normalize_box_entry(entry: Dictionary, queue_position: int, world: SimWorld = null, is_open: bool = false) -> Dictionary:
	var out: Dictionary = entry.duplicate(true)
	var ev_type: String = str(out.get("event_type", "ANNOUNCEMENT"))
	var lbl: String = str(out.get("label", ev_type.to_lower()))
	var cslot: int = resolve_color_slot(out)
	out["id"] = int(out.get("id", 0))
	out["seq"] = int(out.get("seq", out["id"]))
	out["tick"] = int(out.get("tick", 0))
	out["date_str"] = str(out.get("date_str", out.get("date", "")))
	out["date"] = str(out["date_str"])
	out["event_type"] = ev_type
	out["label"] = lbl
	out["text"] = str(out.get("text", ""))
	out["color_slot"] = cslot
	out["color"] = cslot
	out["queue_position"] = queue_position
	out["is_open_box"] = is_open

	var has_loc: bool = bool(out.get("has_location", false)) and out.get("x", null) != null and out.get("y", null) != null and out.get("z", null) != null
	if has_loc:
		var lx: int = int(out["x"])
		var ly: int = int(out["y"])
		var lz: int = int(out["z"])
		if world != null and not world.in_bounds(lx, ly, lz):
			has_loc = false
		else:
			out["x"] = lx
			out["y"] = ly
			out["z"] = lz
			out["has_location"] = true
			out["location_marker"] = "coords"
	if not has_loc:
		out["has_location"] = false
		out["x"] = null
		out["y"] = null
		out["z"] = null
		out["location_marker"] = "none"

	if not (out.get("involved_entities") is Array):
		out["involved_entities"] = []
	if not (out.get("routing") is Dictionary):
		out["routing"] = AnnouncementsConfig.get_routing(ev_type)
	return out


## Normalizes a bottom announcement line entry (row g) with explicit age_ticks and expiry_ticks (-1 = displaced-only).
static func normalize_bottom_line_entry(entry: Dictionary, cur_tick: int = 0) -> Dictionary:
	var out: Dictionary = entry.duplicate(true)
	var ev_type: String = str(out.get("event_type", "SYSTEM"))
	var cslot: int = resolve_color_slot(out)
	var etick: int = int(out.get("tick", cur_tick))
	out["id"] = int(out.get("id", 0))
	out["seq"] = int(out.get("seq", out["id"]))
	out["tick"] = etick
	out["date_str"] = str(out.get("date_str", out.get("date", "")))
	out["date"] = str(out["date_str"])
	out["event_type"] = ev_type
	out["label"] = str(out.get("label", ev_type.to_lower()))
	out["text"] = str(out.get("text", ""))
	out["color_slot"] = cslot
	out["color"] = cslot
	var has_loc: bool = bool(out.get("has_location", false)) and out.get("x", null) != null and out.get("y", null) != null and out.get("z", null) != null
	out["has_location"] = has_loc
	out["location_marker"] = "coords" if has_loc else "none"
	if not has_loc:
		out["x"] = null
		out["y"] = null
		out["z"] = null
	else:
		out["x"] = int(out["x"])
		out["y"] = int(out["y"])
		out["z"] = int(out["z"])
	if not out.has("age_ticks"):
		out["age_ticks"] = maxi(0, cur_tick - etick)
	else:
		out["age_ticks"] = maxi(0, int(out.get("age_ticks", 0)))
	# Prompt 12.6 / 12.15 expiry rule is displaced-only (-1); counter carried explicitly for row (g).
	out["expiry_ticks"] = int(out.get("expiry_ticks", -1))
	return out


static func _sync_box_queues_from_ui(ui: Dictionary) -> void:
	# Reconcile legacy callers that mutated ui["popup_queue"] directly without touching open_box/pending_box_queue.
	var has_open_key: bool = ui.has("open_box") and ui["open_box"] is Dictionary
	var has_pend_key: bool = ui.has("pending_box_queue") and ui["pending_box_queue"] is Array
	var popup_q: Array = ui.get("popup_queue", []) if ui.get("popup_queue") is Array else []
	if not has_open_key and not has_pend_key:
		if popup_q.is_empty():
			ui["open_box"] = {}
			ui["pending_box_queue"] = []
		else:
			ui["open_box"] = normalize_box_entry(popup_q[0] as Dictionary, 0, null, true)
			var pend: Array = []
			for i in range(1, popup_q.size()):
				if popup_q[i] is Dictionary:
					pend.append(normalize_box_entry(popup_q[i] as Dictionary, i, null, false))
			ui["pending_box_queue"] = pend
		return
	if not has_open_key:
		ui["open_box"] = {}
	if not has_pend_key:
		ui["pending_box_queue"] = []
	# If legacy code cleared popup_queue directly, mirror only if open_box was set and pending was empty
	if popup_q.is_empty() and not (ui["open_box"] as Dictionary).is_empty() and (ui["pending_box_queue"] as Array).is_empty():
		ui["open_box"] = {}


static func _rebuild_popup_queue_view(ui: Dictionary) -> void:
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	var pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []
	var view: Array = []
	if not open_b.is_empty():
		open_b["queue_position"] = 0
		open_b["is_open_box"] = true
		view.append(open_b)
	for i in range(pend.size()):
		if pend[i] is Dictionary:
			var pe: Dictionary = pend[i] as Dictionary
			pe["queue_position"] = i + 1
			pe["is_open_box"] = false
			if not open_b.is_empty():
				view.append(pe)
	ui["popup_queue"] = view


static func _is_box_id_dismissed(ui: Dictionary, box_id: int) -> bool:
	if box_id <= 0:
		return false
	var dismissed_ids: Array = ui.get("dismissed_box_ids", []) if ui.get("dismissed_box_ids") is Array else []
	for did in dismissed_ids:
		if int(did) == box_id:
			return true
	return false


static func _record_box_dismissal(ui: Dictionary, dismissed_rec: Dictionary, cur_tick: int = 0) -> void:
	var did: int = int(dismissed_rec.get("id", 0))
	var dseq: int = int(dismissed_rec.get("seq", did))
	var dismissed_ids: Array = ui.get("dismissed_box_ids", []) if ui.get("dismissed_box_ids") is Array else []
	if did > 0 and not _is_box_id_dismissed(ui, did):
		dismissed_ids.append(did)
	ui["dismissed_box_ids"] = dismissed_ids
	var dismissed_entries: Array = ui.get("dismissed_box_entries", []) if ui.get("dismissed_box_entries") is Array else []
	dismissed_entries.append({
		"id": did,
		"seq": dseq,
		"tick": int(dismissed_rec.get("tick", 0)),
		"event_type": str(dismissed_rec.get("event_type", "")),
		"dismissed_at_tick": cur_tick,
	})
	ui["dismissed_box_entries"] = dismissed_entries
	ui["last_dismissed_id"] = did
	ui["last_dismissed_seq"] = dseq
	ui["dismissal_count"] = int(ui.get("dismissal_count", 0)) + 1


# ---------------------------------------------------------------------------
# Centred announcement box (BOX / DO_MEGA modal)
# ---------------------------------------------------------------------------

## Returns true when a centred announcement box (BOX modal) is currently open.
static func is_box_modal_open(ui: Dictionary) -> bool:
	_sync_box_queues_from_ui(ui)
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	if not open_b.is_empty():
		return true
	var popup_q: Array = ui.get("popup_queue", []) if ui.get("popup_queue") is Array else []
	return not popup_q.is_empty()


## Queues a BOX / DO_MEGA announcement into the centred modal queue (FIFO per `queue_order`)
## and pauses the game. Active cursor/designation/look modes survive intact (`cursor_mode_survival`).
## Never coalesces duplicate BOX entries (SAFE_DEFAULT_VRF_12_Q_COALESCE_BOX).
static func queue_box_announcement(ui: Dictionary, entry: Dictionary, sim: Simulation = null) -> void:
	_sync_box_queues_from_ui(ui)
	var world_ref: SimWorld = sim.world if sim != null else null
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	var pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []

	var decision: Dictionary = BoxModal.enqueue_decision(0 if open_b.is_empty() else 1, pend, entry)
	ui["box_enqueue_decision"] = decision
	if str(decision.get("action","")) == "coalesce":
		for pe in pend:
			if pe is Dictionary and str(pe.get("event_type","")) == str(entry.get("event_type","")):
				pe["coalesced_count"] = int(decision.get("coalesced_count", 1))
				break
		ui["pending_box_queue"] = pend
	elif str(decision.get("action","")) == "drop_incoming":
		ui["pending_box_queue"] = pend
	elif open_b.is_empty():
		ui["open_box"] = normalize_box_entry(entry, 0, world_ref, true)
		ui["box_page"] = 0
	else:
		pend.append(normalize_box_entry(entry, pend.size() + 1, world_ref, false))
		ui["pending_box_queue"] = BoxModal.sort_pending(pend)
	_rebuild_popup_queue_view(ui)

	# Centred BOX / DO_MEGA modal always pauses the game immediately without clearing cursor mode.
	ui["paused"] = true
	ui["pending_pause"] = true
	if str(ui.get("pause_reason", "")).is_empty() or str(ui.get("pause_reason", "")) == "running":
		ui["pause_reason"] = "box"
	if not (ui.get("pending_pause_entry") is Dictionary) or (ui.get("pending_pause_entry") as Dictionary).is_empty():
		ui["pending_pause_entry"] = _make_entry_ref(entry)
	if sim != null:
		sim.announcement_queue_state = capture_queue_state(ui, sim)


## Phase 1 of dismissal: consumes ONLY the currently open BOX, records dismissal immediately
## in serialised state, repeats the dismissed message into bottom lines & `a` list, and
## leaves pending_box_queue ready for presentation (so a save strictly between dismissal and
## presentation neither resurrects the dismissed entry nor skips its successor).
static func dismiss_open_box_only(ui: Dictionary, sim: Simulation) -> Dictionary:
	_sync_box_queues_from_ui(ui)
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	if open_b.is_empty():
		return {"dismissed": false, "dismissed_record": {}, "repeat_record": {}, "applied_deferred_pauses": []}

	var pause_row: Dictionary = get_machine_row("pre_box_pause_restoration")
	var dismissed_rec: Dictionary = open_b.duplicate(true)
	ui["open_box"] = {}
	_rebuild_popup_queue_view(ui)

	# Record dismissal immediately in serialised state BEFORE presenting next pending entry.
	var cur_tick: int = sim.tick if sim != null else 0
	_record_box_dismissal(ui, dismissed_rec, cur_tick)

	var pause_class: String = "box_with_pause" if bool(dismissed_rec.get("_had_pause_token", false)) else "box_without_pause"
	if bool(pause_row.get("stays_paused_after_dismissal", true)):
		ui["paused"] = true
		ui["pending_pause"] = true

	var pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []
	var applied_deferred_pauses: Array[Dictionary] = []
	if pend.is_empty():
		var raw_pq: Array = ui.get("pending_pause_queue", [])
		if not raw_pq.is_empty():
			var typed_pq: Array[Dictionary] = []
			for pitem in raw_pq:
				if pitem is Dictionary:
					typed_pq.append(pitem as Dictionary)
			applied_deferred_pauses = sort_same_tick_announcements(typed_pq)
			ui["pending_pause_queue"] = []
			ui["last_applied_deferred_pauses"] = applied_deferred_pauses.duplicate(true)
			ui["paused"] = true
			ui["pending_pause"] = true
			ui["pause_reason"] = "announcement"
			if not applied_deferred_pauses.is_empty():
				ui["pending_pause_entry"] = applied_deferred_pauses[applied_deferred_pauses.size() - 1].duplicate(true)

	var repeat_rec: Dictionary = repeat_dismissed_to_bottom_and_log(sim, dismissed_rec, ui)
	if sim != null:
		sim.announcement_queue_state = capture_queue_state(ui, sim)

	return {
		"dismissed": true,
		"pause_class": pause_class,
		"dismissed_record": dismissed_rec,
		"repeat_record": repeat_rec,
		"applied_deferred_pauses": applied_deferred_pauses,
		"remaining_pending": pend.size(),
	}


## Phase 2 of dismissal: promotes the next non-dismissed entry from pending_box_queue into open_box.
static func present_next_pending_box(ui: Dictionary, sim: Simulation = null) -> Dictionary:
	_sync_box_queues_from_ui(ui)
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	if not open_b.is_empty():
		_rebuild_popup_queue_view(ui)
		return open_b

	var pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []
	var world_ref: SimWorld = sim.world if sim != null else null
	var presented: Dictionary = {}
	while not pend.is_empty():
		var cand_v: Variant = pend.pop_front()
		if not (cand_v is Dictionary):
			continue
		var cand: Dictionary = cand_v as Dictionary
		var cid: int = int(cand.get("id", 0))
		if cid > 0 and _is_box_id_dismissed(ui, cid):
			continue
		presented = normalize_box_entry(cand, 0, world_ref, true)
		break

	ui["open_box"] = presented
	ui["pending_box_queue"] = pend
	_rebuild_popup_queue_view(ui)
	if not presented.is_empty():
		ui["paused"] = true
		ui["pending_pause"] = true
	if sim != null:
		sim.announcement_queue_state = capture_queue_state(ui, sim)
	return presented


## Captures all 7 rows (a)-(g) of the Announcement Queue Serialisation Table verbatim (serialise-exactly).
static func capture_queue_state(ui: Dictionary, sim: Simulation) -> Dictionary:
	_sync_box_queues_from_ui(ui)
	var mode_s: String = sim.game_mode if sim != null else str(ui.get("queue_mode", "fortress"))
	var cur_tick: int = sim.tick if sim != null else 0
	var world_ref: SimWorld = sim.world if sim != null else null

	# Row (b): open BOX at save time, distinguished from pending entries
	var raw_open: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	var open_box_out: Dictionary = {}
	if not raw_open.is_empty():
		open_box_out = normalize_box_entry(raw_open, 0, world_ref, true)

	# Row (a): pending BOX queue in exact FIFO order (never coalesced per VRF_12_Q_COALESCE_BOX)
	var raw_pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []
	var pending_out: Array[Dictionary] = []
	for i in range(raw_pend.size()):
		if raw_pend[i] is Dictionary:
			pending_out.append(normalize_box_entry(raw_pend[i] as Dictionary, i + 1, world_ref, false))

	# Row (c): pending PAUSE flag and entry that raised it
	var raw_pq: Array = ui.get("pending_pause_queue", []) if ui.get("pending_pause_queue") is Array else []
	var pq_out: Array[Dictionary] = []
	for pitem in raw_pq:
		if pitem is Dictionary:
			pq_out.append((pitem as Dictionary).duplicate(true))
	var pause_entry_out: Dictionary = (ui.get("pending_pause_entry", {}) as Dictionary).duplicate(true) if ui.get("pending_pause_entry") is Dictionary else {}
	var is_paused: bool = bool(ui.get("paused", false))
	var pending_pause_flag: bool = bool(ui.get("pending_pause", false)) or not pq_out.is_empty() or (is_paused and str(ui.get("pause_reason", "")) in ["announcement", "box"])

	# Row (d): pending RECENTER flag, target, and entry that raised it
	var pend_rec: bool = bool(ui.get("pending_recenter", false))
	var rec_target_out: Dictionary = {"has_location": false, "location_marker": "none"}
	if pend_rec and ui.get("pending_recenter_target") is Dictionary:
		var rt: Dictionary = ui["pending_recenter_target"] as Dictionary
		if bool(rt.get("has_location", false)) and rt.get("x", null) != null and rt.get("y", null) != null and rt.get("z", null) != null:
			rec_target_out = {
				"has_location": true,
				"x": int(rt["x"]),
				"y": int(rt["y"]),
				"z": int(rt["z"]),
				"location_marker": "coords",
			}
	var rec_entry_out: Dictionary = (ui.get("pending_recenter_entry", {}) as Dictionary).duplicate(true) if ui.get("pending_recenter_entry") is Dictionary else {}

	# Row (e): ALERT state raised by a queued entry
	var alert_active: bool = bool(ui.get("unread_announcements", false))
	var alert_entry_out: Dictionary = (ui.get("alert_entry", {}) as Dictionary).duplicate(true) if ui.get("alert_entry") is Dictionary else {}

	# Row (f): dismissal / acknowledgement state
	var dismissed_ids_out: Array[int] = []
	if ui.get("dismissed_box_ids") is Array:
		for did in (ui["dismissed_box_ids"] as Array):
			dismissed_ids_out.append(int(did))
	var dismissed_entries_out: Array[Dictionary] = []
	if ui.get("dismissed_box_entries") is Array:
		for de in (ui["dismissed_box_entries"] as Array):
			if de is Dictionary:
				dismissed_entries_out.append((de as Dictionary).duplicate(true))

	# Row (g): bottom announcement line contents, order, and age/expiry counters (serialise-exactly)
	var bottom_out: Array[Dictionary] = []
	if sim != null:
		var src_bottom: Array[Dictionary] = sim.get_bottom_announcement_lines(INTERIM_BOTTOM_LINE_COUNT)
		for bl in src_bottom:
			bottom_out.append(normalize_bottom_line_entry(bl, cur_tick))

	return {
		"schema": 1,
		"mode": mode_s,
		"saved_tick": cur_tick,
		"serialise_mode": str(SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN.get("serialise_mode", "serialise_exactly")),
		"pending_box_queue": pending_out,
		"open_box": open_box_out,
		"pending_pause": pending_pause_flag,
		"paused": is_paused,
		"pause_reason": str(ui.get("pause_reason", "")),
		"pending_pause_entry": pause_entry_out,
		"pending_pause_queue": pq_out,
		"pending_recenter": pend_rec,
		"pending_recenter_target": rec_target_out,
		"pending_recenter_entry": rec_entry_out,
		"alert_active": alert_active,
		"alert_entry": alert_entry_out,
		"dismissed_box_ids": dismissed_ids_out,
		"dismissed_box_entries": dismissed_entries_out,
		"last_dismissed_id": int(ui.get("last_dismissed_id", 0)),
		"last_dismissed_seq": int(ui.get("last_dismissed_seq", 0)),
		"dismissal_count": int(ui.get("dismissal_count", 0)),
		"bottom_lines": bottom_out,
		"discharged_reason": "",
		"discharged_at_tick": -1,
	}


## Restores all 7 rows (a)-(g) on load with ZERO side-effect re-firing:
## - Open BOX reopens once ahead of pending_box_queue (VRF_12_Q_OPEN_BOX_REOPEN).
## - If saved between dismissal and presentation (open_box empty, pending non-empty), promotes next pending.
## - Dismissed entries never resurrect; duplicate pending BOXes never coalesce (VRF_12_Q_COALESCE_BOX).
## - Restored PAUSE restores paused state without firing a second pause/announcement/log/bottom-line.
## - Restored RECENTER discharges at load without re-firing (VRF_12_Q_RECENTER_ON_LOAD; camera stays as saved).
## - Bottom lines restore verbatim in saved order; load generates NO announcement of its own.
static func restore_queue_state_on_load(ui: Dictionary, sim: Simulation) -> Dictionary:
	var mode_s: String = sim.game_mode if sim != null else "fortress"
	reset_ui_queue_state(ui, mode_s)
	if sim == null:
		return {"ok": false, "restored_open_box": false, "restored_pending_count": 0, "recenter_discharged": false}

	var qs: Dictionary = sim.announcement_queue_state if sim.announcement_queue_state is Dictionary else {}
	if qs.is_empty():
		qs = make_empty_queue_state(mode_s)

	# Row (f): restore dismissal state first so dismissed entries can never resurrect
	var dismissed_ids: Array[int] = []
	if qs.get("dismissed_box_ids") is Array:
		for did in (qs["dismissed_box_ids"] as Array):
			dismissed_ids.append(int(did))
	ui["dismissed_box_ids"] = dismissed_ids
	var dismissed_entries: Array[Dictionary] = []
	if qs.get("dismissed_box_entries") is Array:
		for de in (qs["dismissed_box_entries"] as Array):
			if de is Dictionary:
				dismissed_entries.append((de as Dictionary).duplicate(true))
	ui["dismissed_box_entries"] = dismissed_entries
	ui["last_dismissed_id"] = int(qs.get("last_dismissed_id", 0))
	ui["last_dismissed_seq"] = int(qs.get("last_dismissed_seq", 0))
	ui["dismissal_count"] = int(qs.get("dismissal_count", 0))

	# Row (b) & Row (a): restore open_box and pending_box_queue without coalescing or resurrecting dismissed entries
	var open_box_restored: Dictionary = {}
	if bool(SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN.get("reopen_open_box_on_load", true)):
		var raw_open: Variant = qs.get("open_box", {})
		if raw_open is Dictionary and not (raw_open as Dictionary).is_empty():
			var ob_dict: Dictionary = raw_open as Dictionary
			var ob_id: int = int(ob_dict.get("id", 0))
			if ob_id <= 0 or not _is_box_id_dismissed(ui, ob_id):
				open_box_restored = normalize_box_entry(ob_dict, 0, sim.world, true)

	var pending_restored: Array[Dictionary] = []
	var raw_pend: Variant = qs.get("pending_box_queue", [])
	if raw_pend is Array:
		for pe_v in (raw_pend as Array):
			if pe_v is Dictionary:
				var pe: Dictionary = pe_v as Dictionary
				var pe_id: int = int(pe.get("id", 0))
				if pe_id > 0 and _is_box_id_dismissed(ui, pe_id):
					continue
				pending_restored.append(normalize_box_entry(pe, pending_restored.size() + 1, sim.world, false))

	# If saved strictly between dismissal (open_box cleared) and next presentation, promote next pending entry.
	if open_box_restored.is_empty() and not pending_restored.is_empty() and bool(SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN.get("reopen_open_box_on_load", true)):
		open_box_restored = normalize_box_entry(pending_restored.pop_front(), 0, sim.world, true)
		for idx_p in range(pending_restored.size()):
			pending_restored[idx_p]["queue_position"] = idx_p + 1

	ui["open_box"] = open_box_restored
	ui["pending_box_queue"] = pending_restored
	_rebuild_popup_queue_view(ui)

	# Row (c): restore PAUSE state silently without firing a second pause event or replaying announcement
	var pq_restored: Array[Dictionary] = []
	if qs.get("pending_pause_queue") is Array:
		for pitem in (qs["pending_pause_queue"] as Array):
			if pitem is Dictionary:
				pq_restored.append((pitem as Dictionary).duplicate(true))
	ui["pending_pause_queue"] = pq_restored
	var saved_paused: bool = bool(qs.get("paused", false))
	var saved_pending_pause: bool = bool(qs.get("pending_pause", false))
	ui["paused"] = saved_paused or saved_pending_pause or (not open_box_restored.is_empty())
	ui["pending_pause"] = saved_pending_pause or (not pq_restored.is_empty()) or (not open_box_restored.is_empty())
	ui["pause_reason"] = str(qs.get("pause_reason", "box" if not open_box_restored.is_empty() else ""))
	if qs.get("pending_pause_entry") is Dictionary:
		ui["pending_pause_entry"] = (qs["pending_pause_entry"] as Dictionary).duplicate(true)

	# Row (d): pending RECENTER discharges at load without re-firing (VRF_12_Q_RECENTER_ON_LOAD)
	var had_pending_recenter: bool = bool(qs.get("pending_recenter", false))
	var recenter_discharged: bool = false
	if bool(SAFE_DEFAULT_VRF_12_Q_RECENTER_ON_LOAD.get("discharge_recenter_flag_at_load", true)):
		clear_pending_recenter(ui)
		recenter_discharged = had_pending_recenter
	else:
		ui["pending_recenter"] = had_pending_recenter
		if qs.get("pending_recenter_target") is Dictionary:
			ui["pending_recenter_target"] = (qs["pending_recenter_target"] as Dictionary).duplicate(true)
		if qs.get("pending_recenter_entry") is Dictionary:
			ui["pending_recenter_entry"] = (qs["pending_recenter_entry"] as Dictionary).duplicate(true)

	# Row (e): ALERT state restored without re-firing
	ui["unread_announcements"] = bool(qs.get("alert_active", false))
	if qs.get("alert_entry") is Dictionary:
		ui["alert_entry"] = (qs["alert_entry"] as Dictionary).duplicate(true)

	# Row (g): bottom announcement lines restored verbatim in saved order; ZERO load announcement generated
	if qs.has("bottom_lines") and qs["bottom_lines"] is Array:
		var restored_bottom: Array[Dictionary] = []
		for bl_v in (qs["bottom_lines"] as Array):
			if bl_v is Dictionary:
				restored_bottom.append(normalize_bottom_line_entry(bl_v as Dictionary, sim.tick))
		sim.bottom_announcement_lines = restored_bottom

	# Sync normalized/discharged state back onto sim.announcement_queue_state
	sim.announcement_queue_state = capture_queue_state(ui, sim)

	return {
		"ok": true,
		"restored_open_box": not open_box_restored.is_empty(),
		"restored_pending_count": pending_restored.size(),
		"restored_paused": bool(ui.get("paused", false)),
		"recenter_discharged": recenter_discharged,
		"alert_active": bool(ui.get("unread_announcements", false)),
		"dismissal_count": int(ui.get("dismissal_count", 0)),
		"bottom_lines_count": sim.bottom_announcement_lines.size(),
	}


## Mode-transition discharge rule (VRF_12_Q_MODE_TRANSITION):
## At retire, abandon, or fortress death, discharges the fortress BOX queue and all pending
## PAUSE/RECENTER/ALERT flags without displaying them in Legends or Adventure.
## Preserves sim.announcements and sim.session_gamelog as fortress history.
static func discharge_mode_queue(ui: Dictionary, sim: Simulation, transition_reason: String = "retire") -> Dictionary:
	_sync_box_queues_from_ui(ui)
	var open_b: Dictionary = ui.get("open_box", {}) if ui.get("open_box") is Dictionary else {}
	var pend: Array = ui.get("pending_box_queue", []) if ui.get("pending_box_queue") is Array else []
	var discharged_box_count: int = (1 if not open_b.is_empty() else 0) + pend.size()
	var had_pause: bool = bool(ui.get("paused", false)) or bool(ui.get("pending_pause", false)) or not (ui.get("pending_pause_queue", []) as Array).is_empty()
	var had_recenter: bool = bool(ui.get("pending_recenter", false))
	var had_alert: bool = bool(ui.get("unread_announcements", false))

	var mode_s: String = sim.game_mode if sim != null else str(ui.get("queue_mode", "fortress"))
	reset_ui_queue_state(ui, mode_s)
	ui["unread_report_combat"] = false
	ui["unread_report_hunting"] = false
	ui["unread_report_sparring"] = false
	ui["unread_reports"] = false
	ui["unread_combat"] = false

	if sim != null:
		sim.bottom_announcement_lines.clear()
		var empty_qs: Dictionary = make_empty_queue_state(mode_s)
		empty_qs["discharged_reason"] = transition_reason
		empty_qs["discharged_at_tick"] = sim.tick
		sim.announcement_queue_state = empty_qs

	return {
		"discharged": true,
		"reason": transition_reason,
		"discharged_box_count": discharged_box_count,
		"had_pending_pause": had_pause,
		"had_pending_recenter": had_recenter,
		"had_alert": had_alert,
		"history_preserved_count": sim.announcements.size() if sim != null else 0,
	}


## Handles keyboard input while a centred announcement box (BOX modal) is open.
## Enforces PAUSE_BOX_RECENTRE_MACHINE rows:
##   - `dismiss_keys`: Enter works; Space and Esc explicitly do nothing.
##   - `queue_order`: FIFO pop_front; 'More' advances when >1 queued, 'Okay' closes on last.
##   - `pre_box_pause_restoration`: stays paused after dismissal across all label classes (VERIFY).
##   - `cursor_mode_survival`: never clears or mutates active cursor/designation/look mode.
##   - `tab_arrow_survival`: Tab and arrow keys do nothing (consumed), preserving arrangement & cursor.
##   - `next_keypress_delivery`: modal closes immediately on Enter so the next keypress is never eaten.
static func handle_box_modal_key(kc: int, ui: Dictionary, sim: Simulation) -> Dictionary:
	_sync_box_queues_from_ui(ui)
	var popup_q: Array = ui.get("popup_queue", []) if ui.get("popup_queue") is Array else []
	if popup_q.is_empty():
		return {"handled": false, "dismissed": false, "action": "none"}

	var dismiss_row: Dictionary = get_machine_row("dismiss_keys")
	var tab_arrow_row: Dictionary = get_machine_row("tab_arrow_survival")

	var rebound_key: int = int(ui.get("box_dismiss_key", 0))
	if ((kc == KEY_ENTER or kc == KEY_KP_ENTER) or (rebound_key != 0 and kc == rebound_key)) and str(dismiss_row.get("enter", "works")) == "works":
		var head: Dictionary = popup_q[0] if not popup_q.is_empty() else {}
		var geom: Dictionary = BoxModal.geometry(BoxModal.display_text(head), 80, 25, int(ui.get("box_page", 0)))
		if int(ui.get("box_page", 0)) < int(geom.get("pages", 1)) - 1:
			ui["box_page"] = int(ui.get("box_page", 0)) + 1
			return {"handled": true, "dismissed": false, "action": "box_page_more", "page": ui["box_page"]}
		ui["box_page"] = 0
		BoxModal.record_dismissal_intent(ui, head, sim.tick if sim != null else 0)
		var d_res: Dictionary = dismiss_open_box_only(ui, sim)
		var next_box: Dictionary = present_next_pending_box(ui, sim)
		var rem_q: Array = ui.get("popup_queue", []) if ui.get("popup_queue") is Array else []
		return {
			"handled": true,
			"dismissed": true,
			"action": "dismiss_enter",
			"pause_class": str(d_res.get("pause_class", "box_without_pause")),
			"remaining_queue": rem_q.size(),
			"dismissed_record": d_res.get("dismissed_record", {}),
			"repeat_record": d_res.get("repeat_record", {}),
			"applied_deferred_pauses": d_res.get("applied_deferred_pauses", []),
			"next_open_box": next_box,
		}

	if kc == KEY_SPACE and str(dismiss_row.get("space", "does-nothing")) == "does-nothing":
		return {"handled": true, "dismissed": false, "action": "ignore_space"}

	if kc == KEY_ESCAPE and str(dismiss_row.get("esc", "does-nothing")) == "does-nothing":
		return {"handled": true, "dismissed": false, "action": "ignore_escape"}

	if kc == KEY_TAB and str(tab_arrow_row.get("tab_action", "does-nothing")) == "does-nothing":
		return {"handled": true, "dismissed": false, "action": "ignore_tab"}

	if (kc == KEY_UP or kc == KEY_DOWN or kc == KEY_LEFT or kc == KEY_RIGHT) and str(tab_arrow_row.get("arrow_action", "does-nothing")) == "does-nothing":
		return {"handled": true, "dismissed": false, "action": "ignore_arrow"}

	# All other keys are ignored while the centred BOX modal is open.
	return {"handled": true, "dismissed": false, "action": "ignore_other"}


## Handles mouse button input while a centred announcement box (BOX modal) is open.
## Enforces `dismiss_keys.click` ("does-nothing": keyboard-only dismissal).
static func handle_box_modal_mouse(ui: Dictionary) -> Dictionary:
	if not is_box_modal_open(ui):
		return {"handled": false, "dismissed": false, "action": "none"}
	var dismiss_row: Dictionary = get_machine_row("dismiss_keys")
	if str(dismiss_row.get("click", "does-nothing")) == "does-nothing":
		return {"handled": true, "dismissed": false, "action": "ignore_click"}
	return {"handled": true, "dismissed": false, "action": "ignore_click"}


## Repeats a dismissed BOX/DO_MEGA message into both the bottom announcement lines
## and the `a` announcements list so dismissing the box never loses it.
static func repeat_dismissed_to_bottom_and_log(sim: Simulation, dismissed_rec: Dictionary, ui: Dictionary) -> Dictionary:
	if sim == null or dismissed_rec.is_empty():
		return {}
	var repeat_rec: Dictionary = sim.append_dismissed_box_repeat(dismissed_rec)
	if str(ui.get("overlay", "")) != "announcements":
		ui["unread_announcements"] = true
	return repeat_rec


## Returns the classic modal dismissal prompt label from `queue_order`:
##   "More" when further BOX announcements are queued behind the current one,
##   "Okay" on the last (or only) queued BOX announcement,
##   "" when no BOX modal is open.
static func get_box_modal_prompt_label(ui: Dictionary) -> String:
	var popup_q: Array = ui.get("popup_queue", [])
	if popup_q.is_empty():
		return ""
	var q_row: Dictionary = get_machine_row("queue_order")
	var multi_lbl: String = str(q_row.get("multi_label", "More"))
	var last_lbl: String = str(q_row.get("last_label", "Okay"))
	return multi_lbl if popup_q.size() > 1 else last_lbl


## Renders the centred announcement box (BOX / DO_MEGA modal) — the ONLY framed announcement surface.
## Returns the rendered box Rect2i (or empty Rect2i when no BOX modal is open).
static func render_box_modal(grid: TerminalGrid, ui: Dictionary) -> Rect2i:
	# Prompt 11.6 owner BoxModal: geometry/wrap/hint/colours/disclosure interim.
	_sync_box_queues_from_ui(ui)
	_rebuild_popup_queue_view(ui)
	return BoxModal.render(grid, ui)


static func _wrap_plain_text(text: String, max_w: int) -> Array[String]:
	var lines: Array[String] = []
	if max_w <= 1:
		lines.append(text)
		return lines
	var words: PackedStringArray = text.split(" ")
	var cur: String = ""
	for w in words:
		if cur.is_empty():
			cur = w
		elif cur.length() + 1 + w.length() <= max_w:
			cur += " " + w
		else:
			lines.append(cur)
			cur = w
	if not cur.is_empty():
		lines.append(cur)
	if lines.is_empty():
		lines.append("")
	return lines


static func get_verify_table() -> Array[Dictionary]:
	return VERIFY_TABLE.duplicate(true)


static func get_sole_owner_bottom_line_table() -> Array[Dictionary]:
	return SOLE_OWNER_BOTTOM_LINE_TABLE.duplicate(true)


static func get_bottom_line_spec(mode: String = "fortress") -> Dictionary:
	var m: String = mode.strip_edges().to_lower()
	if m == "adventurer":
		m = "adventure"
	for row in SOLE_OWNER_BOTTOM_LINE_TABLE:
		if str(row.get("mode", "")) == m:
			return row.duplicate(true)
	return SOLE_OWNER_BOTTOM_LINE_TABLE[0].duplicate(true)


static func get_announcements_list_spec() -> Dictionary:
	return ANNOUNCEMENTS_LIST_SPEC.duplicate(true)


static func get_indicator_families_table() -> Array[Dictionary]:
	return INDICATOR_FAMILIES_TABLE.duplicate(true)


# ---------------------------------------------------------------------------
# Regression check: BOX announcement + cancellation burst rendered together
# ---------------------------------------------------------------------------

## Renders a BOX announcement and a cancellation burst together on `grid` using `renderer`,
## then asserts directly from rendered cells and dismissal calls:
##   1. Framed centre box present and centred with CP437 single-line border glyphs.
##   2. Plain coloured bottom announcement lines on black in per-label colour (not grey/white).
##   3. Zero border/header/non-black-background cells in the bottom announcement rows.
##   4. Alert/report letters only above the bottom announcement lines.
##   5. Keyboard-only dismissal (Enter closes; Space, Esc, and mouse click do nothing).
##   6. Game stays paused after dismissal.
##   7. Dismissed BOX message repeats in bottom announcement lines AND `a` list.
##   8. Next keypress after dismissal is NOT eaten (modal no longer intercepts).
static func run_regression_check(grid: TerminalGrid, renderer: Object, sim: Simulation, ui: Dictionary) -> Dictionary:
	var errors: Array[String] = []
	var checks: Array[String] = []

	if grid == null or renderer == null or sim == null:
		return {"ok": false, "errors": ["Null grid, renderer, or sim"], "checks": checks}

	# Ensure announcements config is initialized
	AnnouncementsConfig.init_config()

	# Snapshot state we touch so we can test cleanly
	var test_ui: Dictionary = ui.duplicate(true)
	test_ui["overlay"] = ""
	test_ui["mode"] = "main"
	test_ui["paused"] = false
	test_ui["popup_queue"] = []
	test_ui["unread_announcements"] = true
	test_ui["unread_report_combat"] = true
	test_ui["unread_report_hunting"] = false
	test_ui["unread_report_sparring"] = false
	test_ui["unread_reports"] = true
	test_ui["unread_combat"] = false

	# Emit a BOX-routed UNDEAD_ATTACK announcement + a 4-line JOB_CANCEL burst
	var box_text: String = "The dead walk. Hide while you still can!"
	var box_rec: Dictionary = sim.add_announcement(box_text, "danger", "UNDEAD_ATTACK", Vector3i(10, 10, sim.world.surface_z))
	queue_box_announcement(test_ui, box_rec)

	var cancel_texts: Array[String] = [
		"Urist cancels Dig: Damp stone located.",
		"Doren cancels Dig: Warm stone located.",
		"Kogan cancels Store Item: No stockpile.",
		"Bomrek cancels Construct Wall: Needs stone.",
	]
	for ct in cancel_texts:
		sim.add_announcement(ct, "job_cancel", "JOB_CANCEL", Vector3i(12, 12, sim.world.surface_z))

	# Render full fortress frame (map + menu + bottom announcement lines + indicators + BOX modal)
	renderer.call("render", grid, sim, test_ui)
	var map_r: Rect2i = renderer.get("map_rect") as Rect2i

	# 1) Assert framed centre box from rendered cells
	var expected_box_w: int = clampi(66, 36, maxi(36, grid.cols - 4))
	var expected_bx: int = maxi(0, (grid.cols - expected_box_w) / 2)
	var found_tl: Vector2i = Vector2i(-1, -1)
	var found_br: Vector2i = Vector2i(-1, -1)
	for gy in range(grid.rows):
		var c_left: Dictionary = grid.get_resolved_cell(expected_bx, gy)
		if int(c_left.get("glyph", 0)) == CP437.G_BOX_TL:
			found_tl = Vector2i(expected_bx, gy)
		if int(c_left.get("glyph", 0)) == CP437.G_BOX_BL:
			found_br = Vector2i(expected_bx + expected_box_w - 1, gy)
	if found_tl.x < 0 or found_br.x < 0:
		errors.append("Framed centre BOX modal corners not found at expected centred X=%d." % expected_bx)
	else:
		var tl_g: int = int(grid.get_resolved_cell(found_tl.x, found_tl.y).get("glyph", 0))
		var tr_g: int = int(grid.get_resolved_cell(found_br.x, found_tl.y).get("glyph", 0))
		var bl_g: int = int(grid.get_resolved_cell(found_tl.x, found_br.y).get("glyph", 0))
		var br_g: int = int(grid.get_resolved_cell(found_br.x, found_br.y).get("glyph", 0))
		if tl_g != CP437.G_BOX_TL or tr_g != CP437.G_BOX_TR or bl_g != CP437.G_BOX_BL or br_g != CP437.G_BOX_BR:
			errors.append("Framed centre BOX modal corner glyphs mismatch.")
		else:
			checks.append("framed_centre_box_corners_ok")
		var top_mid_g: int = int(grid.get_resolved_cell(found_tl.x + 1, found_tl.y).get("glyph", 0))
		var side_mid_g: int = int(grid.get_resolved_cell(found_tl.x, found_tl.y + 1).get("glyph", 0))
		if top_mid_g != CP437.G_BOX_H or side_mid_g != CP437.G_BOX_V:
			errors.append("Framed centre BOX modal edge glyphs mismatch.")
		else:
			checks.append("framed_centre_box_edges_ok")

	# 2) Assert plain bottom announcement lines (latest 3 of the 4 cancellations, in YELLOW, on BLACK, newest last)
	var bottom_n: int = INTERIM_BOTTOM_LINE_COUNT
	var ann_r: Rect2i = renderer.announcement_rect if (renderer.announcement_rect.size.x > 0 and renderer.announcement_rect.size.y > 0) else map_r
	var ann_bottom: int = mini(grid.rows, ann_r.position.y + ann_r.size.y)
	var row_span: int = get_bottom_lines_row_span(bottom_n)
	var start_row: int = ann_bottom - row_span
	var expected_bottom_texts: Array[String] = [cancel_texts[1], cancel_texts[2], cancel_texts[3]]
	var expected_cancel_fg: int = CP437.get_announcement_color("job_cancel", CP437.YELLOW)
	for i in range(bottom_n):
		var row_y: int = get_bottom_line_row(ann_bottom, bottom_n, i)
		var exp_txt: String = expected_bottom_texts[i]
		var avail_cols: int = maxi(0, ann_r.size.x)
		var check_len: int = mini(exp_txt.length(), avail_cols)
		var row_ok: bool = true
		for cx in range(check_len):
			var cell: Dictionary = grid.get_resolved_cell(ann_r.position.x + cx, row_y)
			var g: int = int(cell.get("glyph", 0))
			var fg: int = int(cell.get("fg", -1))
			var bg: int = int(cell.get("bg", -1))
			var exp_g: int = CP437.char_to_code(exp_txt.substr(cx, 1))
			if g != exp_g or fg != expected_cancel_fg or bg != CP437.BLACK:
				errors.append("Bottom line %d col %d mismatch: got (g=%d,fg=%d,bg=%d) expected (g=%d,fg=%d,bg=%d)" % [i, cx, g, fg, bg, exp_g, expected_cancel_fg, CP437.BLACK])
				row_ok = false
				break
		if row_ok:
			checks.append("bottom_line_%d_per_label_color_ok" % i)

	# 3) Assert NO border glyphs, NO header/title, NO non-black background in the bottom announcement rows
	var forbidden_border_found: bool = false
	var non_black_bg_found: bool = false
	for i in range(bottom_n):
		var row_y: int = get_bottom_line_row(ann_bottom, bottom_n, i)
		var txt_len: int = mini(expected_bottom_texts[i].length(), ann_r.size.x)
		for cx in range(txt_len):
			var cell: Dictionary = grid.get_resolved_cell(ann_r.position.x + cx, row_y)
			if int(cell.get("glyph", 0)) in BORDER_GLYPH_CODES:
				forbidden_border_found = true
			if int(cell.get("bg", CP437.BLACK)) != CP437.BLACK:
				non_black_bg_found = true
	if forbidden_border_found:
		errors.append("Forbidden border glyph detected in bottom announcement rows.")
	else:
		checks.append("no_border_glyphs_in_bottom_rows_ok")
	if non_black_bg_found:
		errors.append("Non-black background cell detected in bottom announcement rows.")
	else:
		checks.append("pure_black_bg_in_bottom_rows_ok")

	# 4) Assert two distinct indicator families: ALERT 'A' at flag_y (bottom-left above bottom lines)
	#    and Report flag 'C' at upper-left corner of active map (below FPS / *PAUSED* if shown)
	var map_bottom: int = mini(grid.rows, map_r.position.y + map_r.size.y)
	var flag_y: int = maxi(map_r.position.y, (map_bottom - 1) if renderer.announcement_rect.size.y > 0 else (start_row - 1))
	var cell_a: Dictionary = grid.get_resolved_cell(map_r.position.x, flag_y)
	var show_fps: bool = InitConfig.is_fps_enabled()
	var rep_y: int = map_r.position.y + (1 if show_fps else 0) + (1 if bool(test_ui.get("paused", false)) else 0)
	var cell_c: Dictionary = grid.get_resolved_cell(map_r.position.x, rep_y)
	if int(cell_a.get("glyph", 0)) != CP437.G_A_UPPER or int(cell_a.get("fg", -1)) != CP437.YELLOW or int(cell_a.get("bg", -1)) != CP437.BLACK:
		errors.append("ALERT letter 'A' missing or wrong colour at (%d,%d)." % [map_r.position.x, flag_y])
	elif int(cell_c.get("glyph", 0)) != CP437.G_C_UPPER or int(cell_c.get("fg", -1)) != CP437.LRED or int(cell_c.get("bg", -1)) != CP437.BLACK:
		errors.append("Report flag 'C' missing or wrong colour at (%d,%d)." % [map_r.position.x, rep_y])
	else:
		checks.append("alert_and_report_indicator_families_ok")

	# 5) Assert keyboard-only dismissal (mouse click, Space, Esc do nothing; Enter dismisses)
	var r_click: Dictionary = handle_box_modal_mouse(test_ui)
	if bool(r_click.get("dismissed", true)) or not is_box_modal_open(test_ui):
		errors.append("Mouse click wrongly dismissed the BOX modal.")
	else:
		checks.append("box_click_ignored_ok")

	var r_space: Dictionary = handle_box_modal_key(KEY_SPACE, test_ui, sim)
	if bool(r_space.get("dismissed", true)) or not is_box_modal_open(test_ui) or not bool(test_ui.get("paused", false)):
		errors.append("Space key wrongly dismissed the BOX modal or unpaused.")
	else:
		checks.append("box_space_ignored_ok")

	var r_esc: Dictionary = handle_box_modal_key(KEY_ESCAPE, test_ui, sim)
	if bool(r_esc.get("dismissed", true)) or not is_box_modal_open(test_ui) or not bool(test_ui.get("paused", false)):
		errors.append("Esc key wrongly dismissed the BOX modal or unpaused.")
	else:
		checks.append("box_esc_ignored_ok")

	var r_enter: Dictionary = handle_box_modal_key(KEY_ENTER, test_ui, sim)
	if not bool(r_enter.get("dismissed", false)) or is_box_modal_open(test_ui):
		errors.append("Enter key failed to dismiss the BOX modal.")
	else:
		checks.append("box_enter_dismiss_ok")

	# 6) Assert game stays paused after dismissal
	if not bool(test_ui.get("paused", false)):
		errors.append("Game unpaused itself after BOX dismissal.")
	else:
		checks.append("stays_paused_after_dismissal_ok")

	# 7) Assert dismissed BOX message surfaces in bottom announcement lines AND `a` list with ZERO duplicates
	var post_bottom: Array[Dictionary] = sim.get_bottom_announcement_lines(INTERIM_BOTTOM_LINE_COUNT)
	var bottom_matches: int = 0
	for b_rec in post_bottom:
		if str(b_rec.get("text", "")) == box_text:
			bottom_matches += 1
	if post_bottom.is_empty() or str(post_bottom[post_bottom.size() - 1].get("text", "")) != box_text or bottom_matches != 1:
		errors.append("Dismissed BOX message mismatch in bottom announcement lines (matches=%d)." % bottom_matches)
	else:
		checks.append("dismissed_repeated_in_bottom_lines_ok")

	var post_logs: Array[Dictionary] = sim.get_log_announcements()
	var log_matches: int = 0
	for l_rec in post_logs:
		if str(l_rec.get("text", "")) == box_text:
			log_matches += 1
	var repeated_in_a_list: bool = (not post_logs.is_empty() and str(post_logs[post_logs.size() - 1].get("text", "")) == box_text and log_matches == 1)
	if not repeated_in_a_list:
		errors.append("Dismissed BOX message mismatch in `a` announcements list (matches=%d)." % log_matches)
	else:
		checks.append("dismissed_repeated_in_a_list_ok")

	# Re-render after dismissal and verify bottom-most row shows dismissed BOX text in UNDEAD_ATTACK colour (LMAGENTA)
	renderer.call("render", grid, sim, test_ui)
	var siege_fg: int = AnnouncementCatalogue.get_label_color_slot("UNDEAD_ATTACK", CP437.LMAGENTA)
	var check_box_len: int = mini(box_text.length(), map_r.size.x)
	var post_row_y: int = map_bottom - 1
	var post_render_ok: bool = true
	for cx in range(check_box_len):
		var cell: Dictionary = grid.get_resolved_cell(map_r.position.x + cx, post_row_y)
		if int(cell.get("glyph", 0)) != CP437.char_to_code(box_text.substr(cx, 1)) or int(cell.get("fg", -1)) != siege_fg or int(cell.get("bg", -1)) != CP437.BLACK:
			errors.append("Post-dismissal bottom-most line mismatch at col %d." % cx)
			post_render_ok = false
			break
	if post_render_ok:
		checks.append("post_dismissal_bottom_render_ok")

	# 8) Assert next keypress is NOT eaten by BOX modal handler
	var r_next: Dictionary = handle_box_modal_key(KEY_SPACE, test_ui, sim)
	if bool(r_next.get("handled", true)):
		errors.append("Next keypress after BOX dismissal was wrongly eaten by BOX modal handler.")
	else:
		checks.append("next_keypress_not_eaten_ok")

	return {
		"ok": errors.is_empty(),
		"errors": errors,
		"checks": checks,
		"verify_table_count": VERIFY_TABLE.size(),
	}
