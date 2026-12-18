class_name ReportsSystem
extends RefCounted

## Classic Dwarf Fortress 0.47.05 Reports System (Prompts 13 & 13.1).
##
## Authoritative single source of truth for:
##   - Exact 8 report types: combat, sparring, hunting, mission, interrogation, spoils, tribute, unique_action.
##   - Flag table (letters for main view ONLY; list sentences for Reports list ONLY; S-collision disambiguated by colour & sentence).
##   - Split between flag-clear (opening `r` Reports) and unread-clear (Enter on a report).
##   - Per-creature grouped report records with immutable creation-time categorization & recorded text (never regenerated on open).
##   - Finite retention rules & arithmetically closed VERIFY table (VRF_13_1_RETENTION).

## Prompt 13.1 VERIFY safe defaults (greppably behind VERIFY register IDs; deadline 13.5).
const SAFE_DEFAULT_VRF_13_1_I_SENTENCE := "[VERIFY] Interrogation: %s"
const SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR := CP437.LGRAY
const SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE := "[VERIFY] Unique action: %s"
const SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S := {
	"flag_letter": "S",
	"color": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR,
	"sentence_template": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE,
}
const SAFE_DEFAULT_VRF_13_1_MAIN_VIEW_SENTENCE := false

## Prompt 13.3 VERIFY safe default for unique-combat-action report format (owner 13.3, deadline 13.5).
const SAFE_DEFAULT_VRF_13_3_UNIQUE_ACTION_FORMAT := {
	"verify_id": "VRF_13_3_UNIQUE_ACTION_FORMAT",
	"trigger_events_status": "VERIFY",
	"report_fields_order_status": "VERIFY",
	"title_or_first_line_status": "VERIFY",
	"zoom_target_status": "VERIFY",
	"unread_state_status": "pinned",
	"prefix": "[VERIFY]",
}

## Prompt 13.3 Unique-Action Report Format Table (every unpinned cell stays VERIFY; no contents invented).
const UNIQUE_ACTION_FORMAT_TABLE: Array[Dictionary] = [
	{
		"field": "flag_letter",
		"value": "S",
		"status": "pinned",
		"verify_id": "",
		"source": "Classic DF 0.47.05 three-way S collision (sparring/spoils/unique_action)",
	},
	{
		"field": "flag_color",
		"value": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR,
		"status": "VERIFY",
		"verify_id": "VRF_13_1_UNIQUE_ACTION_S",
		"source": "Not stated in available source; verify against Classic DF 0.47.05 reports screen (must not borrow LCYAN or YELLOW)",
	},
	{
		"field": "list_sentence",
		"value": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE,
		"status": "VERIFY",
		"verify_id": "VRF_13_1_UNIQUE_ACTION_S",
		"source": "Not stated in available source; verify against Classic DF 0.47.05 reports screen",
	},
	{
		"field": "trigger_events",
		"value": "VERIFY",
		"status": "VERIFY",
		"verify_id": "VRF_13_3_UNIQUE_ACTION_FORMAT",
		"source": "Not stated in available source; verify exact unique-combat-action triggers against Classic DF 0.47.05",
	},
	{
		"field": "report_fields_order",
		"value": "VERIFY",
		"status": "VERIFY",
		"verify_id": "VRF_13_3_UNIQUE_ACTION_FORMAT",
		"source": "Not stated in available source; verify exact field list and order against Classic DF 0.47.05",
	},
	{
		"field": "title_or_first_line",
		"value": "VERIFY",
		"status": "VERIFY",
		"verify_id": "VRF_13_3_UNIQUE_ACTION_FORMAT",
		"source": "Not stated in available source; verify exact title/first line against Classic DF 0.47.05",
	},
	{
		"field": "zoom_target",
		"value": "VERIFY",
		"status": "VERIFY",
		"verify_id": "VRF_13_3_UNIQUE_ACTION_FORMAT",
		"source": "Not stated in available source; verify whether unique-action report zooms and to where in Classic DF 0.47.05",
	},
	{
		"field": "unread_state",
		"value": "r clears main-view flag only; Enter on report clears per-report unread",
		"status": "pinned",
		"verify_id": "",
		"source": "Classic DF 0.47.05 reports screen unread-clear split",
	},
]

## Prompt 13.3 Mission Report Animated CP437 Map constants (pure CP437 glyphs & 16 colours on BLACK).
const MISSION_MAP_COLS := 24
const MISSION_MAP_ROWS := 12
const MISSION_MAP_FRAME_INTERVAL_SEC := 0.45

const MISSION_MAP_GLYPH_LEGEND: Array[Dictionary] = [
	{"glyph": CP437.G_HOUSE, "char": "H", "color": CP437.WHITE, "meaning": "Home Fortress"},
	{"glyph": CP437.G_DIAMOND, "char": "T", "color": CP437.LRED, "meaning": "Target Site"},
	{"glyph": CP437.G_SMILE_BLACK, "char": "S", "color": CP437.YELLOW, "meaning": "Squad (Marching)"},
	{"glyph": CP437.G_SMILE_BLACK, "char": "!", "color": CP437.LRED, "meaning": "Squad (Engaged)"},
	{"glyph": CP437.G_BULLET, "char": ".", "color": CP437.DGRAY, "meaning": "Visited Trail"},
	{"glyph": CP437.G_CARET, "char": "^", "color": CP437.LGRAY, "meaning": "Mountains"},
	{"glyph": CP437.G_CLUB, "char": "f", "color": CP437.GREEN, "meaning": "Forest"},
	{"glyph": CP437.G_TILDE, "char": "~", "color": CP437.BLUE, "meaning": "River / Water"},
	{"glyph": CP437.G_DOT, "char": ".", "color": CP437.BROWN, "meaning": "Plains / Hills"},
]

## Prompt 13.5 named VERIFY register IDs (owner 13.5, deadline 14; greppable across code & register).
const VRF_13_5_FLAG_H_COLOUR_ID := "VRF-13.5-flag-h-colour"
const VRF_13_5_FLAG_M_COLOUR_ID := "VRF-13.5-flag-m-colour"
const VRF_13_5_FLAG_T_COLOUR_ID := "VRF-13.5-flag-t-colour"
const VRF_13_5_FLAG_I_COLOUR_ID := "VRF-13.5-flag-i-colour"
const VRF_13_5_FLAG_I_SENTENCE_ID := "VRF-13.5-flag-i-sentence"
const VRF_13_5_FLAG_UNIQUE_S_COLOUR_ID := "VRF-13.5-flag-unique-s-colour"
const VRF_13_5_FLAG_UNIQUE_S_SENTENCE_ID := "VRF-13.5-flag-unique-s-sentence"
const VRF_13_5_ZOOM_LANDING_ID := "VRF-13.5-zoom-landing"
const VRF_13_5_RETENTION_ENTRIES_PER_PAGE_ID := "VRF-13.5-retention-entries-per-page"
const VRF_13_5_RETENTION_PAGE_COUNT_ID := "VRF-13.5-retention-page-count"
const VRF_13_5_RETENTION_LIST_CAP_ID := "VRF-13.5-retention-list-cap"
const VRF_13_5_RETENTION_DETAIL_HORIZON_ID := "VRF-13.5-retention-detail-horizon"
const VRF_13_5_RETENTION_INACTIVITY_WINDOW_ID := "VRF-13.5-retention-inactivity-window"

## Prompt 13.5 Zoom Landing interim safe default (unpinned; greppably behind VRF-13.5-zoom-landing).
const SAFE_DEFAULT_VRF_13_5_ZOOM_LANDING := {
	"verify_id": VRF_13_5_ZOOM_LANDING_ID,
	"unpinned": true,
	"interim": true,
	"status": "VERIFY",
	"mode": "move_view_to_report_location_tile",
	"centering": "unpinned_interim",
	"cursor_placement": "unpinned_interim",
}

## Prompt 13.8 Retention Constants (owner transferred 13.5->13.8, IDs unchanged; sole table ReportRetention) (unpinned/interim placeholders behind VRF-13.5-retention-* IDs; deadline 14).
## Each constant is anchored to its own named VERIFY row (self-balancing arithmetic is not proof of any constant).
const SAFE_DEFAULT_VRF_13_1_ENTRIES_PER_PAGE := 20 # unpinned/interim (VRF-13.5-retention-entries-per-page)
const SAFE_DEFAULT_VRF_13_1_PAGE_COUNT := 11 # unpinned/interim (VRF-13.5-retention-page-count)
const SAFE_DEFAULT_VRF_13_1_LIST_CAP := 220 # unpinned/interim (VRF-13.5-retention-list-cap); eviction: oldest-first
const SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS := 403200 # unpinned/interim ticks from last_appended_tick (VRF-13.5-retention-detail-horizon)
## Inclusive boundary: delta <= VRF_13_2_INACTIVITY_WINDOW stays in the same active report;
## delta > VRF_13_2_INACTIVITY_WINDOW closes the active report and starts a new report.
## Unpinned/interim VERIFY constant (VRF-13.5-retention-inactivity-window, deadline 14).
const SAFE_DEFAULT_VRF_13_2_INACTIVITY_WINDOW := 100 # unpinned/interim ticks (VRF-13.5-retention-inactivity-window)
const VRF_13_2_INACTIVITY_WINDOW := SAFE_DEFAULT_VRF_13_2_INACTIVITY_WINDOW
const SAFE_DEFAULT_VRF_13_1_ACTIVE_INACTIVITY_TICKS := VRF_13_2_INACTIVITY_WINDOW
const SAFE_DEFAULT_VRF_13_1_RETENTION := {
	"entries_per_page": SAFE_DEFAULT_VRF_13_1_ENTRIES_PER_PAGE,
	"entries_per_page_verify_id": VRF_13_5_RETENTION_ENTRIES_PER_PAGE_ID,
	"page_count": SAFE_DEFAULT_VRF_13_1_PAGE_COUNT,
	"page_count_verify_id": VRF_13_5_RETENTION_PAGE_COUNT_ID,
	"list_cap": SAFE_DEFAULT_VRF_13_1_LIST_CAP,
	"list_cap_verify_id": VRF_13_5_RETENTION_LIST_CAP_ID,
	"detail_horizon_ticks": SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS,
	"detail_horizon_unit": "ticks",
	"detail_horizon_epoch": "last_appended_tick",
	"detail_horizon_verify_id": VRF_13_5_RETENTION_DETAIL_HORIZON_ID,
	"active_report_inactivity_window": VRF_13_2_INACTIVITY_WINDOW,
	"inactivity_window_unit": "ticks",
	"inactivity_window_inclusive_boundary": "delta <= window stays same report; delta > window closes and starts new report",
	"inactivity_window_verify_id": VRF_13_5_RETENTION_INACTIVITY_WINDOW_ID,
	"unpinned": true,
	"interim": true,
}

const ADVENTURE_FEED_MAX_LINES := 5
const ADVENTURE_PERCEPTION_RADIUS := 18
const DETAIL_UNAVAILABLE_TEXT := "Detail no longer available."

## Prompt 13.5 Five-Row Retention VERIFY Table (unpinned/interim placeholders behind VRF-13.5-retention-* IDs).
## Each constant carries its own VERIFY ID, unit/epoch/boundary, and source observation status (deadline 14).
const RETENTION_VERIFY_TABLE: Array[Dictionary] = [
	{
		"key": "entries_per_page",
		"value": SAFE_DEFAULT_VRF_13_1_ENTRIES_PER_PAGE,
		"unit": "entries/page",
		"unpinned": true,
		"interim": true,
		"source": "Unpinned interim placeholder (VRF-13.5-retention-entries-per-page; verify against Classic DF 0.47.05)",
		"status": "VERIFY",
		"verify_id": VRF_13_5_RETENTION_ENTRIES_PER_PAGE_ID,
		"owner": "13.8",
		"origin": "13.5",
		"deadline": "before manifest batch and before Prompt 14",
	},
	{
		"key": "page_count",
		"value": SAFE_DEFAULT_VRF_13_1_PAGE_COUNT,
		"unit": "pages",
		"unpinned": true,
		"interim": true,
		"source": "Unpinned interim placeholder (VRF-13.5-retention-page-count; verify against Classic DF 0.47.05)",
		"status": "VERIFY",
		"verify_id": VRF_13_5_RETENTION_PAGE_COUNT_ID,
		"owner": "13.8",
		"origin": "13.5",
		"deadline": "before manifest batch and before Prompt 14",
	},
	{
		"key": "list_cap",
		"value": SAFE_DEFAULT_VRF_13_1_LIST_CAP,
		"unit": "entries",
		"eviction_rule": "Evict oldest entry when mode-scoped report count exceeds list_cap",
		"unpinned": true,
		"interim": true,
		"source": "Unpinned interim placeholder (VRF-13.5-retention-list-cap; verify cap and eviction rule against Classic DF 0.47.05)",
		"status": "VERIFY",
		"verify_id": VRF_13_5_RETENTION_LIST_CAP_ID,
		"owner": "13.8",
		"origin": "13.5",
		"deadline": "before manifest batch and before Prompt 14",
	},
	{
		"key": "detail_horizon_ticks",
		"value": SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS,
		"unit": "ticks",
		"epoch": "last_appended_tick",
		"measured_from": "last_appended_tick (last_tick of the most recent appended line in the report)",
		"unpinned": true,
		"interim": true,
		"source": "Unpinned interim placeholder in ticks from last_appended_tick (VRF-13.5-retention-detail-horizon; verify against Classic DF 0.47.05)",
		"status": "VERIFY",
		"verify_id": VRF_13_5_RETENTION_DETAIL_HORIZON_ID,
		"owner": "13.8",
		"origin": "13.5",
		"deadline": "before manifest batch and before Prompt 14",
	},
	{
		"key": "active_report_inactivity_window",
		"value": VRF_13_2_INACTIVITY_WINDOW,
		"unit": "ticks",
		"inclusive_boundary": "delta <= VRF_13_2_INACTIVITY_WINDOW stays same report; delta > VRF_13_2_INACTIVITY_WINDOW starts new report",
		"measured_from": "last_appended_tick (last_tick of the most recent appended line before inactivity closes the report)",
		"unpinned": true,
		"interim": true,
		"source": "Unpinned interim placeholder in ticks with inclusive boundary (VRF-13.5-retention-inactivity-window; verify against Classic DF 0.47.05)",
		"status": "VERIFY",
		"verify_id": VRF_13_5_RETENTION_INACTIVITY_WINDOW_ID,
		"owner": "13.8",
		"origin": "13.5",
		"deadline": "before manifest batch and before Prompt 14",
	},
]

## Prompt 13.4 VERIFY safe defaults (greppably behind VERIFY register IDs; owner 13.4, deadline 13.5).
const SAFE_DEFAULT_VRF_13_4_RECIPIENT_MATRIX := {
	"verify_id": "VRF_13_4_RECIPIENT_MATRIX",
	"fortress_ucr": ["citizen", "resident", "visitor", "pet", "invader"],
	"fortress_ucr_a": "active_report_owner_only",
	"adventure_ucr": ["adventurer", "companion", "nearby_participant"],
	"adventure_ucr_a": "active_report_owner_only",
	"off_map_on_map_combat": "excluded",
	"withhold_for_sleep_unconscious_caged_offscreen": false,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_13_4_DEGRADATION_CADENCE := {
	"verify_id": "VRF_13_4_DEGRADATION_CADENCE",
	"evaluation_cadence": "per_simulation_tick_exactly_once",
	"active_report_policy": "partial_prune_lines_older_than_horizon",
	"closed_report_policy": "detail_unavailable_past_horizon_no_summary",
	"zoom_target": "last_event",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_13_4_LIFECYCLE_MODES := {
	"verify_id": "VRF_13_4_LIFECYCLE_MODES",
	"recipient_death": "keep_closed_with_snapshot",
	"recipient_retire": "keep_closed_with_snapshot",
	"recipient_emigrate": "keep_closed_with_snapshot",
	"fortress_reports_in_legends": "invisible",
	"degradation_touches_history": false,
	"cross_mode_visibility": "mode_scoped_hidden",
	"status": "VERIFY",
}

## Prompt 13.4 Req 1: Inactivity-window refresh rules (measured strictly from last_appended_tick).
const INACTIVITY_REFRESH_RULES: Array[Dictionary] = [
	{"candidate": "combat_line", "refreshes": true, "status": "confirmed", "note": "Appending a UCR combat/hunting/sparring line refreshes last_appended_tick."},
	{"candidate": "non_combat_appended_line", "refreshes": true, "status": "VERIFY", "verify_id": "VRF_13_2_INACTIVITY_WINDOW", "note": "UCR_A incidental line refreshes last_appended_tick ONLY if actually appended to an active report."},
	{"candidate": "proximity", "refreshes": false, "status": "rejected", "note": "Mere spatial proximity without an appended report line never refreshes the inactivity window."},
	{"candidate": "unreported_damage", "refreshes": false, "status": "rejected", "note": "Unreported damage without an appended report line never refreshes the inactivity window."},
	{"candidate": "reading_report", "refreshes": false, "status": "rejected", "note": "Opening the Reports list or reading detail never freezes or refreshes the inactivity window."},
]

## Prompt 13.4 Round-10 Lifecycle Table (r10-a-C10; SP1 + SP3 compliant).
const ROUND_10_LIFECYCLE_TABLE: Array[Dictionary] = [
	{
		"case": "recipient_death",
		"behaviour": "kept_closed_with_snapshot",
		"stored_form": "serialised report fields: recipient_id, recipient_name, recipient_status='deceased', active=false, closed_reason='death'",
		"commit_point": "Simulation.kill_creature / fatal combat exchange or aftermath",
		"exactly_once_rule": "Idempotent closure on report record; no orphaned creature pointer; survives save/load unchanged.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "recipient_retire",
		"behaviour": "kept_closed_with_snapshot",
		"stored_form": "serialised report fields: recipient_id, recipient_name, recipient_status='retired', active=false, closed_reason='retired'",
		"commit_point": "Simulation.retire_creature / handle_creature_report_lifecycle('retired')",
		"exactly_once_rule": "Idempotent closure on report record; no orphaned creature pointer; survives save/load unchanged.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "recipient_emigrate",
		"behaviour": "kept_closed_with_snapshot",
		"stored_form": "serialised report fields: recipient_id, recipient_name, recipient_status='emigrated', active=false, closed_reason='emigrated'",
		"commit_point": "Simulation.emigrate_creature / handle_creature_report_lifecycle('emigrated')",
		"exactly_once_rule": "Idempotent closure on report record; no orphaned creature pointer; survives save/load unchanged.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "fortress_reports_in_legends",
		"behaviour": "invisible",
		"stored_form": "fortress reports stay in Simulation.reports (mode='fortress'); Legends reads only legends_entries",
		"commit_point": "Fortress retire/abandon/death transition",
		"exactly_once_rule": "Mode transition discharges live flags once via report_mode_transition_discharged; Legends never imports live r reports.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "degradation_vs_history_permanence",
		"behaviour": "live_list_only_never_touches_history",
		"stored_form": "detail_available & degraded_at_tick on Simulation.reports; Simulation.legends_entries is strictly separate",
		"commit_point": "Simulation.evaluate_report_degradation at tick > last_report_degradation_tick",
		"exactly_once_rule": "last_report_degradation_tick prevents double/skipped cull across pause, frame-step, and save/load; legends_entries untouched.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "fortress_reports_in_adventure_save",
		"behaviour": "stored_mode_scoped_hidden",
		"stored_form": "serialised report field mode='fortress'; filtered out by get_mode_scoped_reports() when game_mode=='adventurer'",
		"commit_point": "Report creation (mode stamped immutably) and save/load",
		"exactly_once_rule": "Fortress reports never appear in Adventure live r list or feed, and never duplicate or vanish across save/load.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
	{
		"case": "adventure_reports_in_fortress_save",
		"behaviour": "stored_mode_scoped_hidden",
		"stored_form": "serialised report field mode='adventurer'; filtered out by get_mode_scoped_reports() when game_mode=='fortress'",
		"commit_point": "Report creation (mode stamped immutably) and save/load",
		"exactly_once_rule": "Adventure reports never appear in Fortress live r list or main-view flags, and never duplicate or vanish across save/load.",
		"status": "VERIFY",
		"verify_id": "VRF_13_4_LIFECYCLE_MODES",
		"owner": "13.4",
		"deadline": "13.5",
	},
]

## Canonical 8 report types in Prompt 13 order.
const REPORT_TYPES: Array[String] = [
	"combat",
	"sparring",
	"hunting",
	"mission",
	"interrogation",
	"spoils",
	"tribute",
	"unique_action",
]

## Main-view upper-left flag letter render order (deterministic, 1-space separated).
## Keeps C, H, S first to match Classic DF 0.47.05 and Prompt 12.11 indicator invariants.
## Three S flags appear in distinct colours: sparring (LCYAN), spoils (YELLOW), unique_action (LGRAY VERIFY).
const MAIN_VIEW_FLAG_ORDER: Array[String] = [
	"combat",
	"hunting",
	"sparring",
	"mission",
	"spoils",
	"tribute",
	"interrogation",
	"unique_action",
]

## Authoritative single-table 8-flag specification — OWNED BY PROMPT 13.3 (r11-a-C1).
## Prompt 13.3 is the single owner of the 8 flag rows (letter, colour, meaning, list sentence).
## Prompt 13.5 cites these 8 rows by flag_letter and type ONLY (never restates colour or sentence cells).
## Flag letters appear on the main view ONLY; list sentences appear in the Reports list (`r`) ONLY.
## Three S types are distinct and never merged: sparring (S), spoils (S), unique_action (S).
const CATEGORY_META: Dictionary = {
	"combat": {
		"id": "combat",
		"owner_prompt": "13.3",
		"label": "Combat",
		"short_label": "Combat",
		"meaning": "combat",
		"flag_letter": "C",
		"flag_glyph": CP437.G_C_UPPER,
		"filter_key": "c",
		"color": CP437.LRED,
		"color_status": "pinned",
		"sentence_status": "pinned",
		"ui_flag": "unread_report_combat",
		"flag_sentence": "%s is fighting!",
		"raised_by": "New or appended combat engagement report (UCR)",
		"sentence_names": "Participating creature name",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
	"sparring": {
		"id": "sparring",
		"owner_prompt": "13.3",
		"label": "Sparring",
		"short_label": "Spar",
		"meaning": "sparring",
		"flag_letter": "S",
		"flag_glyph": CP437.G_S_UPPER,
		"filter_key": "s",
		"color": CP437.LCYAN,
		"color_status": "pinned",
		"sentence_status": "pinned",
		"ui_flag": "unread_report_sparring",
		"flag_sentence": "%s is sparring.",
		"raised_by": "New or appended barracks sparring exchange report (UCR)",
		"sentence_names": "Sparring creature name",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "No ALERT indicator; ALERT `A` is separate and clears only on `a`",
	},
	"hunting": {
		"id": "hunting",
		"owner_prompt": "13.3",
		"label": "Hunting",
		"short_label": "Hunt",
		"meaning": "hunting",
		"flag_letter": "H",
		"flag_glyph": CP437.G_H_UPPER,
		"filter_key": "h",
		"color": CP437.LGREEN,
		"color_status": "VERIFY",
		"color_unpinned": true,
		"color_verify_id": VRF_13_5_FLAG_H_COLOUR_ID,
		"sentence_status": "pinned",
		"ui_flag": "unread_report_hunting",
		"flag_sentence": "the %s is hunting.",
		"raised_by": "New or appended hunting engagement report (hunter and prey)",
		"sentence_names": "Hunter or hunted creature name (prefixed with 'the ')",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "No ALERT indicator; ALERT `A` is separate and clears only on `a`",
	},
	"mission": {
		"id": "mission",
		"owner_prompt": "13.3",
		"label": "Mission",
		"short_label": "Miss",
		"meaning": "mission",
		"flag_letter": "M",
		"flag_glyph": 77, # 'M'
		"filter_key": "m",
		"color": CP437.YELLOW,
		"color_status": "VERIFY",
		"color_unpinned": true,
		"color_verify_id": VRF_13_5_FLAG_M_COLOUR_ID,
		"sentence_status": "pinned",
		"ui_flag": "unread_report_mission",
		"flag_sentence": "Mission Report: %s (Set out %s)",
		"raised_by": "Squad off-site raid/pillage/raze/rescue/tribute mission report",
		"sentence_names": "Target site (or squad) and departure date",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
	"interrogation": {
		"id": "interrogation",
		"owner_prompt": "13.3",
		"label": "Interrogation",
		"short_label": "Intr",
		"meaning": "interrogation",
		"flag_letter": "I",
		"flag_glyph": CP437.G_I_UPPER,
		"filter_key": "i",
		"color": CP437.LCYAN,
		"color_status": "VERIFY",
		"color_unpinned": true,
		"color_verify_id": VRF_13_5_FLAG_I_COLOUR_ID,
		"sentence_status": "VERIFY",
		"sentence_verify_id": VRF_13_5_FLAG_I_SENTENCE_ID,
		"verify_id": "VRF_13_1_I_SENTENCE",
		"ui_flag": "unread_report_interrogation",
		"flag_sentence": SAFE_DEFAULT_VRF_13_1_I_SENTENCE,
		"raised_by": "Completed justice interrogation (confession, partial revelation, denial, refusal, or failure)",
		"sentence_names": "Interrogated subject name (exact sentence format VERIFY: VRF-13.5-flag-i-sentence)",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
	"spoils": {
		"id": "spoils",
		"owner_prompt": "13.3",
		"label": "Spoils",
		"short_label": "Spoil",
		"meaning": "spoils",
		"flag_letter": "S",
		"flag_glyph": CP437.G_S_UPPER,
		"filter_key": "p",
		"color": CP437.YELLOW,
		"color_status": "pinned",
		"sentence_status": "pinned",
		"ui_flag": "unread_report_spoils",
		"flag_sentence": "Spoils Report: %s, %s",
		"raised_by": "Squad returning with raid/pillage spoils transferred to fortress",
		"sentence_names": "Source site (or squad) and date",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
	"tribute": {
		"id": "tribute",
		"owner_prompt": "13.3",
		"label": "Tribute",
		"short_label": "Trib",
		"meaning": "tribute",
		"flag_letter": "T",
		"flag_glyph": CP437.G_T_UPPER,
		"filter_key": "t",
		"color": CP437.YELLOW,
		"color_status": "VERIFY",
		"color_unpinned": true,
		"color_verify_id": VRF_13_5_FLAG_T_COLOUR_ID,
		"sentence_status": "pinned",
		"ui_flag": "unread_report_tribute",
		"flag_sentence": "Tribute Report: %s, %s",
		"raised_by": "Tributary site delivering or refusing tribute",
		"sentence_names": "Tributary site (or civilization) and date",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
	"unique_action": {
		"id": "unique_action",
		"owner_prompt": "13.3",
		"label": "Unique Action",
		"short_label": "Uniq",
		"meaning": "unique combat actions",
		"flag_letter": "S",
		"flag_glyph": CP437.G_S_UPPER,
		"filter_key": "u",
		"color": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR,
		"color_status": "VERIFY",
		"color_unpinned": true,
		"color_verify_id": VRF_13_5_FLAG_UNIQUE_S_COLOUR_ID,
		"sentence_status": "VERIFY",
		"sentence_verify_id": VRF_13_5_FLAG_UNIQUE_S_SENTENCE_ID,
		"verify_id": "VRF_13_1_UNIQUE_ACTION_S",
		"ui_flag": "unread_report_unique_action",
		"flag_sentence": SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE,
		"raised_by": "VERIFY (VRF_13_3_UNIQUE_ACTION_FORMAT): unique combat action event",
		"sentence_names": "VERIFY (VRF-13.5-flag-unique-s-sentence): acting creature name",
		"main_view_position": "Upper-left edge of main view (letter only; 1-space separated)",
		"cleared_by": "Opening Reports screen (`r`); per-report unread clears only on Enter",
		"alert_cleared_by": "Separate system: ALERT indicator `A` clears only on `a: View Announcements`",
	},
}

## Prompt 13.5 Req 1 & 2: [r] List-entry ownership table (8 rows).
## Cites Prompt 13.3's 8 flag rows STRICTLY by `flag_letter` and `type` (never restates colour or sentence cells).
const PROMPT_13_5_LIST_ENTRIES: Array[Dictionary] = [
	{"type": "combat", "flag_letter": "C", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "hunting", "flag_letter": "H", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "sparring", "flag_letter": "S", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "mission", "flag_letter": "M", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "spoils", "flag_letter": "S", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "tribute", "flag_letter": "T", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "interrogation", "flag_letter": "I", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
	{"type": "unique_action", "flag_letter": "S", "flag_owner": "13.3", "unread_form": "bright_category_color_and_marker", "grouping_header": "per_creature"},
]

## Prompt 13.5 Req 3: Reports List (`r`) key table (6 rows).
const PROMPT_13_5_LIST_KEYS: Array[Dictionary] = [
	{"screen": "reports", "key": "r", "action": "open_reports_list", "result": "opens list at top; clears main-view flag letters ONLY; unread stays true"},
	{"screen": "reports", "key": "Up/Down/-/+", "action": "move_selection", "result": "moves selected report index by 1; updates scroll offset"},
	{"screen": "reports", "key": "//*", "action": "page_scroll", "result": "moves selection by one page; updates scroll offset"},
	{"screen": "reports", "key": "Enter", "action": "open_selected_report", "result": "clears ONLY selected report unread; pushes reports_detail preserving list position"},
	{"screen": "reports", "key": "z", "action": "zoom_to_report_location", "result": "moves view to report tile (unpinned/interim: VRF-13.5-zoom-landing)", "verify_id": VRF_13_5_ZOOM_LANDING_ID},
	{"screen": "reports", "key": "Esc", "action": "leave_reports_list", "result": "returns to main view"},
]

## Prompt 13.5 Req 3: Report Detail key table (4 rows).
const PROMPT_13_5_DETAIL_KEYS: Array[Dictionary] = [
	{"screen": "reports_detail", "key": "Up/Down/-/+", "action": "scroll_detail_line", "result": "scrolls detail view by 1 line"},
	{"screen": "reports_detail", "key": "//*", "action": "scroll_detail_page", "result": "scrolls detail view by 1 page"},
	{"screen": "reports_detail", "key": "z", "action": "zoom_to_report_location", "result": "moves view to report tile (unpinned/interim: VRF-13.5-zoom-landing)", "verify_id": VRF_13_5_ZOOM_LANDING_ID},
	{"screen": "reports_detail", "key": "Esc", "action": "return_to_reports_list", "result": "pops detail; returns to reports list keeping exact selection and page"},
]

const FILTER_KEY_ALL := "a"


static func validate_retention_table() -> Dictionary:
	var errors: Array[String] = []
	var by_key: Dictionary = {}
	for row in RETENTION_VERIFY_TABLE:
		var k: String = str(row.get("key", ""))
		if k.is_empty():
			errors.append("Retention table row missing key.")
			continue
		by_key[k] = row
		var st: String = str(row.get("status", ""))
		if st != "pinned" and st != "VERIFY":
			errors.append("Retention row '%s' has invalid status '%s'." % [k, st])
		if str(row.get("source", "")).strip_edges().is_empty():
			errors.append("Retention row '%s' missing source." % k)
	var required_keys: Array[String] = [
		"entries_per_page",
		"page_count",
		"list_cap",
		"detail_horizon_ticks",
		"active_report_inactivity_window",
	]
	for rk in required_keys:
		if not by_key.has(rk):
			errors.append("Retention table missing required row '%s'." % rk)
	var epp: int = int((by_key.get("entries_per_page", {}) as Dictionary).get("value", 0))
	var pc: int = int((by_key.get("page_count", {}) as Dictionary).get("value", 0))
	var cap: int = int((by_key.get("list_cap", {}) as Dictionary).get("value", 0))
	if epp <= 0 or pc <= 0 or cap <= 0 or epp * pc != cap:
		errors.append("Retention arithmetic does not close: %d * %d != %d." % [epp, pc, cap])
	return {
		"ok": errors.is_empty(),
		"entries_per_page": epp,
		"page_count": pc,
		"list_cap": cap,
		"detail_horizon_ticks": int((by_key.get("detail_horizon_ticks", {}) as Dictionary).get("value", 0)),
		"active_report_inactivity_window": int((by_key.get("active_report_inactivity_window", {}) as Dictionary).get("value", 0)),
		"row_count": RETENTION_VERIFY_TABLE.size(),
		"errors": errors,
	}


static func is_valid_kind(kind: String) -> bool:
	return CATEGORY_META.has(kind.strip_edges().to_lower())


static func normalize_kind(kind: String) -> String:
	var k: String = kind.strip_edges().to_lower()
	if CATEGORY_META.has(k):
		return k
	return "combat"


static func get_category_meta(kind: String) -> Dictionary:
	var k: String = normalize_kind(kind)
	return CATEGORY_META[k]


static func get_category_color(kind: String) -> int:
	return int(get_category_meta(kind).get("color", CP437.LGRAY))


static func get_flag_letter(kind: String) -> String:
	return str(get_category_meta(kind).get("flag_letter", "C"))


static func get_flag_sentence(kind: String) -> String:
	return str(get_category_meta(kind).get("flag_sentence", ""))


static func format_report_list_sentence(
	kind: String,
	unit_name: String,
	ev: Dictionary = {},
	date_str: String = ""
) -> String:
	var k: String = normalize_kind(kind)
	var subj: String = unit_name.strip_edges()
	if subj.is_empty():
		subj = "Unknown"
	var d_str: String = date_str.strip_edges()
	if d_str.is_empty():
		d_str = str(ev.get("date_str", "")).strip_edges()
	if d_str.is_empty():
		d_str = "recently"
	match k:
		"combat":
			return "%s is fighting!" % subj
		"hunting":
			return "the %s is hunting." % subj
		"sparring":
			return "%s is sparring." % subj
		"mission":
			var target: String = str(ev.get("target_site", ev.get("squad_name", subj))).strip_edges()
			if target.is_empty():
				target = subj
			return "Mission Report: %s (Set out %s)" % [target, d_str]
		"spoils":
			var src: String = str(ev.get("source_site", ev.get("squad_name", subj))).strip_edges()
			if src.is_empty():
				src = subj
			return "Spoils Report: %s, %s" % [src, d_str]
		"tribute":
			var site: String = str(ev.get("site_name", ev.get("payer_civ", subj))).strip_edges()
			if site.is_empty():
				site = subj
			return "Tribute Report: %s, %s" % [site, d_str]
		"interrogation":
			return SAFE_DEFAULT_VRF_13_1_I_SENTENCE % subj
		"unique_action":
			return SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE % subj
	return "%s is fighting!" % subj


static func get_ui_flag_key(kind: String) -> String:
	return str(get_category_meta(kind).get("ui_flag", "unread_report_combat"))


static func make_empty_flags() -> Dictionary:
	var out: Dictionary = {}
	for k in REPORT_TYPES:
		out[k] = false
	return out


static func normalize_flags(raw: Variant) -> Dictionary:
	var out: Dictionary = make_empty_flags()
	if raw is Dictionary:
		var rd: Dictionary = raw as Dictionary
		for k in REPORT_TYPES:
			out[k] = bool(rd.get(k, false))
	return out


static func apply_flags_to_ui(flags: Dictionary, ui: Dictionary, overwrite: bool = false) -> void:
	var any_lit: bool = false
	for k in REPORT_TYPES:
		var ui_key: String = get_ui_flag_key(k)
		var val: bool = bool(flags.get(k, false))
		if overwrite:
			ui[ui_key] = val
		elif val:
			ui[ui_key] = true
		if bool(ui.get(ui_key, false)):
			any_lit = true
	ui["unread_reports"] = any_lit


static func get_lit_flag_categories_from_ui(ui: Dictionary) -> Array[String]:
	var lit: Array[String] = []
	for k in MAIN_VIEW_FLAG_ORDER:
		var ui_key: String = get_ui_flag_key(k)
		if bool(ui.get(ui_key, false)):
			lit.append(k)
	return lit


## Deterministic main-view flag strip in MAIN_VIEW_FLAG_ORDER with 1-space separation (offset_x = idx * 2).
## Preserves each flag's exact letter and 16-colour slot (including 2 or 3 simultaneous S flags).
static func get_main_view_flag_strip(ui: Dictionary) -> Array[Dictionary]:
	var strip: Array[Dictionary] = []
	var lit: Array[String] = get_lit_flag_categories_from_ui(ui)
	for i in range(lit.size()):
		var k: String = lit[i]
		var meta: Dictionary = get_category_meta(k)
		strip.append({
			"kind": k,
			"flag_letter": str(meta["flag_letter"]),
			"flag_glyph": int(meta["flag_glyph"]),
			"color": int(meta["color"]),
			"offset_x": i * 2,
		})
	return strip


static func validate_unique_action_format_table() -> Dictionary:
	var errors: Array[String] = []
	var by_field: Dictionary = {}
	for row in UNIQUE_ACTION_FORMAT_TABLE:
		var f: String = str(row.get("field", ""))
		if f.is_empty():
			errors.append("Unique-action format row missing field.")
			continue
		by_field[f] = row
		var st: String = str(row.get("status", ""))
		if st != "pinned" and st != "VERIFY":
			errors.append("Unique-action row '%s' has invalid status '%s'." % [f, st])
	var verify_required: Array[String] = ["flag_color", "list_sentence", "trigger_events", "report_fields_order", "title_or_first_line", "zoom_target"]
	for vf in verify_required:
		if not by_field.has(vf):
			errors.append("Unique-action format table missing required row '%s'." % vf)
		elif str((by_field[vf] as Dictionary).get("status", "")) != "VERIFY":
			errors.append("Unique-action row '%s' must remain VERIFY until 0.47.05 evidence is pinned." % vf)
	var pinned_required: Array[String] = ["flag_letter", "unread_state"]
	for pf in pinned_required:
		if not by_field.has(pf):
			errors.append("Unique-action format table missing pinned row '%s'." % pf)
	return {
		"ok": errors.is_empty(),
		"row_count": UNIQUE_ACTION_FORMAT_TABLE.size(),
		"by_field": by_field,
		"errors": errors,
	}


## Clears ONLY main-view report flags (when opening `r`).
## NEVER clears per-report `unread` indicators.
## Returns the list of categories that were lit before clearing (for display as flag sentences inside `r`).
static func clear_ui_report_flags(ui: Dictionary) -> Array[String]:
	var previously_lit: Array[String] = get_lit_flag_categories_from_ui(ui)
	for k in REPORT_TYPES:
		ui[get_ui_flag_key(k)] = false
	ui["unread_reports"] = false
	ui["unread_combat"] = false
	return previously_lit


static func has_any_ui_flag(ui: Dictionary) -> bool:
	for k in REPORT_TYPES:
		if bool(ui.get(get_ui_flag_key(k), false)):
			return true
	return false


static func get_flag_sentences_for_categories(categories: Array[String]) -> Array[String]:
	var out: Array[String] = []
	for k in categories:
		if CATEGORY_META.has(k):
			var s: String = get_flag_sentence(k)
			if not s.is_empty() and not (s in out):
				out.append(s)
	return out


## Pure filter: returns reports matching `category_filter` ("all" or one of REPORT_TYPES).
## NEVER deletes, mutates, or clears any report or unread state.
static func filter_reports(reports: Array[Dictionary], category_filter: String = "all") -> Array[Dictionary]:
	var f: String = category_filter.strip_edges().to_lower()
	if f.is_empty() or f == "all":
		var all_copy: Array[Dictionary] = []
		for r in reports:
			all_copy.append(r)
		return all_copy
	var out: Array[Dictionary] = []
	for r in reports:
		if normalize_kind(str(r.get("kind", "combat"))) == f:
			out.append(r)
	return out


## Stable per-creature grouping key for the Reports list (`r`).
static func get_creature_group_key(rep: Dictionary) -> String:
	var uid: int = int(rep.get("unit_id", 0))
	if uid > 0:
		return "u:%d" % uid
	return "n:%s" % str(rep.get("unit_name", "")).strip_edges().to_lower()


## Groups reports per creature (one entry per report, grouped under each creature's name).
## Pure read/sort: NEVER clears, merges, or mutates reports or unread state.
static func group_reports_by_creature(
	reports: Array[Dictionary],
	category_filter: String = "all"
) -> Array[Dictionary]:
	var filtered: Array[Dictionary] = filter_reports(reports, category_filter)
	var groups_by_key: Dictionary = {}
	var group_keys: Array[String] = []
	for rep in filtered:
		var gkey: String = get_creature_group_key(rep)
		if not groups_by_key.has(gkey):
			groups_by_key[gkey] = {
				"group_key": gkey,
				"unit_id": int(rep.get("unit_id", 0)),
				"unit_name": str(rep.get("unit_name", "")),
				"latest_tick": int(rep.get("last_tick", rep.get("created_tick", 0))),
				"latest_id": int(rep.get("id", 0)),
				"reports": [] as Array[Dictionary],
			}
			group_keys.append(gkey)
		var g: Dictionary = groups_by_key[gkey]
		var g_reps: Array[Dictionary] = g["reports"]
		g_reps.append(rep)
		var r_tick: int = int(rep.get("last_tick", rep.get("created_tick", 0)))
		var r_id: int = int(rep.get("id", 0))
		if r_tick > int(g["latest_tick"]) or (r_tick == int(g["latest_tick"]) and r_id > int(g["latest_id"])):
			g["latest_tick"] = r_tick
			g["latest_id"] = r_id
		if str(g["unit_name"]).is_empty():
			g["unit_name"] = str(rep.get("unit_name", ""))

	var groups: Array[Dictionary] = []
	for gk in group_keys:
		var grp: Dictionary = groups_by_key[gk]
		var g_reps: Array[Dictionary] = grp["reports"]
		# Within each creature group, most recent engagement first (tie-break higher report id)
		g_reps.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
			var ta: int = int(a.get("last_tick", a.get("created_tick", 0)))
			var tb: int = int(b.get("last_tick", b.get("created_tick", 0)))
			if ta != tb:
				return ta > tb
			return int(a.get("id", 0)) > int(b.get("id", 0))
		)
		groups.append(grp)

	# Order creature groups by most recent activity descending (tie-break highest latest_id)
	groups.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ta: int = int(a.get("latest_tick", 0))
		var tb: int = int(b.get("latest_tick", 0))
		if ta != tb:
			return ta > tb
		return int(a.get("latest_id", 0)) > int(b.get("latest_id", 0))
	)
	return groups


## Returns the flat selectable array of reports in exact per-creature grouped display order.
static func flatten_grouped_reports(
	reports: Array[Dictionary],
	category_filter: String = "all"
) -> Array[Dictionary]:
	var groups: Array[Dictionary] = group_reports_by_creature(reports, category_filter)
	var out: Array[Dictionary] = []
	for g in groups:
		var g_reps: Array[Dictionary] = g["reports"]
		for rep in g_reps:
			out.append(rep)
	return out


## Builds display rows (creature group headers + indented selectable report entries) for `r`.
static func build_grouped_display_rows(
	reports: Array[Dictionary],
	category_filter: String = "all"
) -> Array[Dictionary]:
	var groups: Array[Dictionary] = group_reports_by_creature(reports, category_filter)
	var rows: Array[Dictionary] = []
	var sel_idx: int = 0
	for g in groups:
		var g_reps: Array[Dictionary] = g["reports"]
		var unread_cnt: int = 0
		for rep in g_reps:
			if bool(rep.get("unread", false)):
				unread_cnt += 1
		rows.append({
			"row_type": "header",
			"group_key": str(g["group_key"]),
			"unit_id": int(g["unit_id"]),
			"unit_name": str(g["unit_name"]),
			"count": g_reps.size(),
			"unread_count": unread_cnt,
		})
		for rep in g_reps:
			rows.append({
				"row_type": "report",
				"report": rep,
				"select_idx": sel_idx,
			})
			sel_idx += 1
	return rows


static func count_reports_by_category(reports: Array[Dictionary]) -> Dictionary:
	var counts: Dictionary = {"all": reports.size()}
	for k in REPORT_TYPES:
		counts[k] = 0
	for r in reports:
		var k: String = normalize_kind(str(r.get("kind", "combat")))
		counts[k] = int(counts.get(k, 0)) + 1
	return counts


static func count_unread_by_category(reports: Array[Dictionary]) -> Dictionary:
	var counts: Dictionary = {"all": 0}
	for k in REPORT_TYPES:
		counts[k] = 0
	for r in reports:
		if bool(r.get("unread", false)):
			var k: String = normalize_kind(str(r.get("kind", "combat")))
			counts[k] = int(counts.get(k, 0)) + 1
			counts["all"] = int(counts["all"]) + 1
	return counts


static func normalize_mode_id(mode: String) -> String:
	var m: String = mode.strip_edges().to_lower()
	if m == "adventure" or m == "adventurer":
		return "adventurer"
	if m == "legends":
		return "legends"
	return "fortress"


static func filter_reports_by_mode(reports: Array[Dictionary], mode: String) -> Array[Dictionary]:
	var target_mode: String = normalize_mode_id(mode)
	var out: Array[Dictionary] = []
	for rep in reports:
		var rmode: String = normalize_mode_id(str(rep.get("mode", "fortress")))
		if rmode == target_mode:
			out.append(rep)
	return out


static func is_report_within_inactivity_window(report: Dictionary, current_tick: int) -> bool:
	if not bool(report.get("active", false)):
		return false
	var last_t: int = int(report.get("last_appended_tick", report.get("last_tick", report.get("created_tick", 0))))
	return (current_tick - last_t) <= VRF_13_2_INACTIVITY_WINDOW


static func get_remaining_inactivity_window(report: Dictionary, current_tick: int) -> int:
	if not bool(report.get("active", false)):
		return 0
	var last_t: int = int(report.get("last_appended_tick", report.get("last_tick", report.get("created_tick", 0))))
	var rem: int = VRF_13_2_INACTIVITY_WINDOW - (current_tick - last_t)
	return maxi(0, rem)


static func validate_round10_lifecycle_table() -> Dictionary:
	var errors: Array[String] = []
	var required_cases: Array[String] = [
		"recipient_death",
		"recipient_retire",
		"recipient_emigrate",
		"fortress_reports_in_legends",
		"degradation_vs_history_permanence",
		"fortress_reports_in_adventure_save",
		"adventure_reports_in_fortress_save",
	]
	var seen: Dictionary = {}
	for row in ROUND_10_LIFECYCLE_TABLE:
		var c: String = str(row.get("case", ""))
		seen[c] = row
		for f in ["behaviour", "stored_form", "commit_point", "exactly_once_rule", "status", "verify_id", "owner", "deadline"]:
			if str(row.get(f, "")).strip_edges().is_empty():
				errors.append("Round-10 lifecycle row '%s' missing field '%s'." % [c, f])
	for rc in required_cases:
		if not seen.has(rc):
			errors.append("Round-10 lifecycle table missing required case '%s'." % rc)
	return {
		"ok": errors.is_empty(),
		"row_count": ROUND_10_LIFECYCLE_TABLE.size(),
		"errors": errors,
	}


static func discharge_mode_reports_on_transition(ui: Dictionary, sim: Simulation, reason: String) -> Dictionary:
	clear_ui_report_flags(ui)
	if sim == null:
		return {"discharged": false, "closed_reports": 0}
	return sim.discharge_reports_for_mode_transition(reason)


## Normalizes a report dictionary on load/deserialization so all Prompt 13, 13.1, 13.2, 13.3 & 13.4 fields exist cleanly.
## Preserves recorded flag_letter, flag_color, list_sentence, detail_available, unread, last_appended_tick, recipient snapshot, and mode.
static func normalize_report(raw: Dictionary) -> Dictionary:
	var rep: Dictionary = raw.duplicate(true)
	var kind: String = normalize_kind(str(rep.get("kind", "combat")))
	rep["kind"] = kind
	rep["id"] = int(rep.get("id", 0))
	rep["active"] = bool(rep.get("active", false))
	var is_unread: bool = bool(rep.get("unread", not bool(rep.get("is_read", false))))
	rep["unread"] = is_unread
	rep["is_read"] = not is_unread
	rep["created_tick"] = int(rep.get("created_tick", 0))
	var last_t: int = int(rep.get("last_appended_tick", rep.get("last_tick", rep["created_tick"])))
	rep["last_tick"] = last_t
	rep["last_appended_tick"] = last_t
	rep["date_str"] = str(rep.get("date_str", ""))
	rep["mode"] = normalize_mode_id(str(rep.get("mode", "fortress")))
	rep["degraded_at_tick"] = int(rep.get("degraded_at_tick", -1))
	rep["pruned_line_count"] = int(rep.get("pruned_line_count", 0))
	rep["zoom_target_kind"] = str(rep.get("zoom_target_kind", "last_event"))
	rep["has_location"] = bool(rep.get("has_location", false))
	if not rep.has("x"):
		rep["x"] = null
	if not rep.has("y"):
		rep["y"] = null
	if not rep.has("z"):
		rep["z"] = null

	var pids: Array = rep.get("participant_ids", [])
	var pnames: Array = rep.get("participant_names", [])
	if not rep.has("unit_id"):
		rep["unit_id"] = int(pids[0]) if not pids.is_empty() else 0
	else:
		rep["unit_id"] = int(rep["unit_id"])
	if not rep.has("unit_name") or str(rep["unit_name"]).is_empty():
		if not pnames.is_empty():
			rep["unit_name"] = str(pnames[0])
		else:
			rep["unit_name"] = "Unit #%d" % int(rep["id"])
	else:
		rep["unit_name"] = str(rep["unit_name"])

	# Immutable recipient identity snapshot (survives recipient death, retire, or emigration without orphan pointers)
	if not rep.has("recipient_id"):
		rep["recipient_id"] = int(rep["unit_id"])
	else:
		rep["recipient_id"] = int(rep["recipient_id"])
	if not rep.has("recipient_name") or str(rep["recipient_name"]).is_empty():
		rep["recipient_name"] = str(rep["unit_name"])
	else:
		rep["recipient_name"] = str(rep["recipient_name"])
	if not rep.has("recipient_status") or str(rep["recipient_status"]).is_empty():
		rep["recipient_status"] = "active"
	else:
		rep["recipient_status"] = str(rep["recipient_status"])

	# Immutable creation-time categorization snapshots (never re-derived from later creature changes)
	var meta: Dictionary = get_category_meta(kind)
	if not rep.has("flag_letter") or str(rep["flag_letter"]).is_empty():
		rep["flag_letter"] = str(meta["flag_letter"])
	else:
		rep["flag_letter"] = str(rep["flag_letter"])
	if not rep.has("flag_color"):
		rep["flag_color"] = int(meta["color"])
	else:
		rep["flag_color"] = int(rep["flag_color"])

	if not (rep.get("events") is Array):
		rep["events"] = []
	if not (rep.get("entries") is Array):
		rep["entries"] = []
	if not (rep.get("participant_ids") is Array):
		rep["participant_ids"] = []
	if not (rep.get("participant_names") is Array):
		rep["participant_names"] = []
	if not (rep.get("witness_ids") is Array):
		rep["witness_ids"] = []

	var first_ev: Dictionary = {}
	var evs_arr: Array = rep["events"]
	if not evs_arr.is_empty() and evs_arr[0] is Dictionary:
		first_ev = evs_arr[0] as Dictionary
	if not rep.has("list_sentence") or str(rep["list_sentence"]).is_empty():
		rep["list_sentence"] = format_report_list_sentence(kind, str(rep["unit_name"]), first_ev, str(rep["date_str"]))
	else:
		rep["list_sentence"] = str(rep["list_sentence"])

	if not rep.has("detail_available"):
		rep["detail_available"] = true
	else:
		rep["detail_available"] = bool(rep["detail_available"])

	if not bool(rep["detail_available"]):
		rep["entries"] = []
		rep["events"] = []
		rep.erase("mission_map")
	else:
		if kind == "mission" and not (rep.get("mission_map") is Dictionary and not (rep["mission_map"] as Dictionary).is_empty()):
			if first_ev.get("mission_map") is Dictionary and not (first_ev["mission_map"] as Dictionary).is_empty():
				rep["mission_map"] = (first_ev["mission_map"] as Dictionary).duplicate(true)
			elif not first_ev.is_empty():
				rep["mission_map"] = build_mission_map(first_ev)
		if (rep["entries"] as Array).is_empty() and not evs_arr.is_empty():
			# One-time migration for legacy saves that stored events without recorded entries
			var migrated: Array = []
			for ev_v in evs_arr:
				if ev_v is Dictionary:
					for ln in generate_event_lines(ev_v as Dictionary):
						migrated.append(ln)
			rep["entries"] = migrated
	return rep


# ---------------------------------------------------------------------------
# Procedural Blow-by-Blow Text Generation (from structured event records only)
# ---------------------------------------------------------------------------

static func _format_weapon_phrase(weapon_name: String, weapon_material: String) -> String:
	var w: String = weapon_name.strip_edges()
	var m: String = weapon_material.strip_edges()
	if w.is_empty():
		return "bare hands"
	if not m.is_empty() and w.to_lower().find(m.to_lower()) == -1:
		return "the %s %s" % [m, w]
	if w.begins_with("the ") or w.begins_with("a ") or w.begins_with("an ") or w.begins_with("his ") or w.begins_with("her ") or w.begins_with("its "):
		return w
	return "the %s" % w


static func _format_tissue_list(layers: Array) -> String:
	var clean: Array[String] = []
	for l in layers:
		var s: String = str(l).strip_edges()
		if not s.is_empty():
			clean.append(s)
	if clean.is_empty():
		return "tissue"
	if clean.size() == 1:
		return "the %s" % clean[0]
	if clean.size() == 2:
		return "the %s and %s" % [clean[0], clean[1]]
	var head: PackedStringArray = []
	for i in range(clean.size() - 1):
		head.append(clean[i])
	return "the %s and %s" % [", ".join(head), clean[clean.size() - 1]]


static func _attack_verb(attack_type: String) -> String:
	match attack_type.strip_edges().to_lower():
		"slash":
			return "slashes"
		"stab", "pierce":
			return "stabs"
		"bash", "strike", "blunt":
			return "strikes"
		"shoot", "projectile":
			return "shoots"
		"bite":
			return "bites"
		"scratch", "claw":
			return "scratches"
		"kick":
			return "kicks"
		"punch":
			return "punches"
		"lash", "whip":
			return "lashes"
		"wrestle", "grab":
			return "grabs"
	return "strikes"


static func _severity_gerund(severity: String) -> String:
	match severity.strip_edges().to_lower():
		"bruised", "bruise":
			return "bruising"
		"torn", "tear", "lacerated":
			return "tearing"
		"fractured", "fracture":
			return "fracturing"
		"shattered", "shatter":
			return "shattering"
		"mangled", "mangle":
			return "mangling"
		"pulped", "pulp":
			return "pulping"
		"crushed", "crush":
			return "crushing"
		"pierced", "pierce":
			return "piercing"
		"severed", "sever":
			return "severing"
		"burned", "burn":
			return "scorching"
	return "damaging"


static func _make_line(text: String, color_slot: int, ev: Dictionary) -> Dictionary:
	return {
		"text": text,
		"color_slot": color_slot,
		"tick": int(ev.get("tick", 0)),
		"date_str": str(ev.get("date_str", "")),
		"event_id": int(ev.get("event_id", 0)),
	}


## Procedurally generates one or more blow-by-blow text lines from a single structured event record.
## Never uses canned paragraphs: every phrase is built directly from the record's structured fields.
static func generate_event_lines(ev: Dictionary) -> Array[Dictionary]:
	var kind: String = normalize_kind(str(ev.get("kind", "combat")))
	match kind:
		"combat", "sparring", "hunting":
			return _generate_combat_like_lines(ev, kind)
		"mission":
			return _generate_mission_lines(ev)
		"interrogation":
			return _generate_interrogation_lines(ev)
		"spoils":
			return _generate_spoils_lines(ev)
		"tribute":
			return _generate_tribute_lines(ev)
		"unique_action":
			return _generate_unique_action_lines(ev)
	return _generate_combat_like_lines(ev, kind)


static func _generate_combat_like_lines(ev: Dictionary, kind: String) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var atk: String = str(ev.get("attacker_name", "Attacker"))
	var def: String = str(ev.get("defender_name", "Defender"))
	var w_name: String = str(ev.get("weapon_name", "fist"))
	var w_mat: String = str(ev.get("weapon_material", ""))
	var w_phrase: String = _format_weapon_phrase(w_name, w_mat)
	var atk_type: String = str(ev.get("attack_type", "strike")).to_lower()
	var part: String = str(ev.get("body_part", "upper body"))
	var hit_res: String = str(ev.get("hit_result", "hit")).to_lower()
	var def_item: String = str(ev.get("defense_item", "")).strip_edges()
	var tissues: Array = ev.get("tissue_layers", [])
	var severity: String = str(ev.get("damage_severity", "none")).to_lower()
	var dmg: int = int(ev.get("damage_amount", 0))
	var severed: bool = bool(ev.get("severed", false))
	var bleeding: String = str(ev.get("bleeding", "none")).to_lower()
	var artery: bool = bool(ev.get("artery_torn", false))
	var outcome: String = str(ev.get("outcome", "ongoing")).to_lower()

	# Prompt 13.2 Req 3: Sparring and hunting report text is generated identically to combat text;
	# only the report flag and colour on the reports screen differ.
	var base_hit_col: int = CP437.RED

	# 1. Attack / miss / dodge / parry / block / deflection line
	match hit_res:
		"miss":
			if atk_type == "shoot" or atk_type == "projectile":
				lines.append(_make_line(
					"%s fires %s at %s's %s, but the shot misses!" % [atk, w_phrase, def, part],
					CP437.LGRAY, ev
				))
			else:
				lines.append(_make_line(
					"%s swings %s at %s's %s, but misses!" % [atk, w_phrase, def, part],
					CP437.LGRAY, ev
				))
		"dodged":
			lines.append(_make_line(
				"%s %s at %s's %s with %s, but %s jumps away!" % [atk, _attack_verb(atk_type), def, part, w_phrase, def],
				CP437.LGRAY, ev
			))
		"parried":
			var p_item: String = ("with %s" % _format_weapon_phrase(def_item, "")) if not def_item.is_empty() else "aside"
			lines.append(_make_line(
				"%s %s at %s's %s with %s, but %s parries the attack %s!" % [atk, _attack_verb(atk_type), def, part, w_phrase, def, p_item],
				CP437.LCYAN, ev
			))
		"blocked":
			var b_item: String = ("with %s" % _format_weapon_phrase(def_item, "")) if not def_item.is_empty() else "cleanly"
			lines.append(_make_line(
				"%s %s at %s's %s with %s, but %s blocks the attack %s!" % [atk, _attack_verb(atk_type), def, part, w_phrase, def, b_item],
				CP437.LCYAN, ev
			))
		"deflected":
			var d_surf: String = _format_weapon_phrase(def_item, "") if not def_item.is_empty() else ("%s's %s" % [def, part])
			lines.append(_make_line(
				"%s %s %s in the %s with %s, but the attack glances away off %s!" % [atk, _attack_verb(atk_type), def, part, w_phrase, d_surf],
				CP437.YELLOW, ev
			))
		_:
			# Landed hit with tissue damage
			var verb: String = _attack_verb(atk_type)
			var dmg_clause: String = ""
			if severity != "none" and not severity.is_empty():
				var gerund: String = _severity_gerund(severity)
				var t_str: String = _format_tissue_list(tissues)
				dmg_clause = ", %s %s" % [gerund, t_str]
				if dmg > 0:
					dmg_clause += " (%d dmg)" % dmg
			elif dmg > 0:
				dmg_clause = " (%d dmg)" % dmg
			lines.append(_make_line(
				"%s %s %s in the %s with %s%s!" % [atk, verb, def, part, w_phrase, dmg_clause],
				base_hit_col, ev
			))

	# 2. Severing line
	if severed:
		lines.append(_make_line(
			"%s's %s is severed and sails off in an arc!" % [def, part],
			CP437.LRED, ev
		))

	# 3. Artery & bleeding lines
	if artery:
		lines.append(_make_line(
			"A major artery in %s's %s has been opened by the attack!" % [def, part],
			CP437.LRED, ev
		))
	if bleeding == "arterial":
		lines.append(_make_line(
			"Blood sprays from %s's %s!" % [def, part],
			CP437.LRED, ev
		))
	elif bleeding == "heavy":
		lines.append(_make_line(
			"%s's %s is bleeding heavily." % [def, part],
			CP437.RED, ev
		))
	elif bleeding == "light":
		lines.append(_make_line(
			"%s's %s is bleeding." % [def, part],
			CP437.RED, ev
		))

	# 4. Outcome line
	match outcome:
		"slain", "prey_slain":
			lines.append(_make_line("%s has been struck down." % def, CP437.LRED, ev))
		"bled_to_death", "bleed_out":
			lines.append(_make_line("%s has bled to death!" % def, CP437.LRED, ev))
		"knocked_unconscious":
			lines.append(_make_line("%s has been knocked unconscious!" % def, CP437.LRED, ev))
		"unable_to_stand":
			lines.append(_make_line("%s is no longer able to stand." % def, CP437.LRED, ev))
		"stunned":
			lines.append(_make_line("%s is stunned!" % def, CP437.YELLOW, ev))
		"staggered":
			lines.append(_make_line("%s is knocked back!" % def, CP437.YELLOW, ev))
		"yielded":
			lines.append(_make_line("%s yields!" % def, CP437.LCYAN, ev))
		"fled", "prey_fled":
			lines.append(_make_line("%s flees in terror!" % def, CP437.YELLOW, ev))
		"sparring_point":
			lines.append(_make_line("%s and %s reset their sparring stance." % [atk, def], CP437.LCYAN, ev))

	return lines


static func _parse_quality_level(raw_q: Variant) -> int:
	if raw_q is int:
		return clampi(int(raw_q), 0, 5)
	if raw_q is float:
		return clampi(int(raw_q), 0, 5)
	var s: String = str(raw_q).strip_edges().to_lower()
	match s:
		"", "0", "ordinary", "plain", "normal":
			return 0
		"1", "-", "well-crafted", "well crafted":
			return 1
		"2", "+", "finely-crafted", "finely crafted":
			return 2
		"3", "*", "superior":
			return 3
		"4", "≡", "exceptional":
			return 4
		"5", "☼", "masterwork", "masterful", "artifact":
			return 5
	return 0


static func _parse_wear_level(raw_w: Variant) -> int:
	if raw_w is int:
		return clampi(int(raw_w), 0, 3)
	if raw_w is float:
		return clampi(int(raw_w), 0, 3)
	var s: String = str(raw_w).strip_edges().to_lower()
	match s:
		"", "0", "unworn", "new":
			return 0
		"1", "x", "worn":
			return 1
		"2", "X", "frayed", "threadbare":
			return 2
		"3", "XX", "tattered", "damaged":
			return 3
	return 0


## Formats a spoils/tribute item in classic DF 0.47.05 quality (- + * ≡ ☼), material, and wear (x X XX) form.
static func format_classic_item_entry(it: Dictionary) -> String:
	var mat: String = str(it.get("material", "")).strip_edges()
	var iname: String = str(it.get("name", "item")).strip_edges()
	if iname.is_empty():
		iname = "item"
	var base: String = iname
	if not mat.is_empty() and iname.to_lower().find(mat.to_lower()) == -1:
		base = "%s %s" % [mat, iname]
	var q: int = _parse_quality_level(it.get("quality", 0))
	var w: int = _parse_wear_level(it.get("wear", 0))
	var deco: String = str(it.get("decoration", "")).strip_edges()
	var art_name: String = str(it.get("artifact_name", "")).strip_edges()
	var formatted: String = GlyphTable.format_item_name({
		"name": base,
		"quality": q,
		"wear": w,
		"decoration": deco,
		"artifact_name": art_name,
	})
	return formatted


static func _classify_item_group(it: Dictionary) -> String:
	var grp: String = str(it.get("group", "")).strip_edges()
	if not grp.is_empty():
		return grp
	var kind: String = str(it.get("kind", "")).strip_edges().to_lower()
	var art: String = str(it.get("artifact_name", "")).strip_edges()
	if not art.is_empty() or bool(it.get("artifact", false)) or kind == "artifact":
		return "Artifacts"
	if kind in ["weapon", "armor", "shield", "helm", "ammo", "quiver"]:
		return "Weapons & Armor"
	if kind in ["crown", "goblet", "ring", "amulet", "figurine", "craft", "furniture", "instrument", "book", "scroll", "masterpiece"]:
		return "Crafted Goods"
	return "Materials & Goods"


static func _group_items_for_report(items: Array) -> Array[Dictionary]:
	var group_order: Array[String] = ["Artifacts", "Weapons & Armor", "Crafted Goods", "Materials & Goods"]
	var buckets: Dictionary = {}
	for it_v in items:
		if not (it_v is Dictionary):
			continue
		var itd: Dictionary = it_v as Dictionary
		var gname: String = _classify_item_group(itd)
		if not (gname in group_order):
			group_order.append(gname)
		if not buckets.has(gname):
			buckets[gname] = [] as Array[Dictionary]
		(buckets[gname] as Array[Dictionary]).append(itd)

	var out: Array[Dictionary] = []
	for gname in group_order:
		if not buckets.has(gname):
			continue
		var arr: Array[Dictionary] = buckets[gname]
		arr.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
			var qa: int = _parse_quality_level(a.get("quality", 0))
			var qb: int = _parse_quality_level(b.get("quality", 0))
			if qa != qb:
				return qa > qb
			return format_classic_item_entry(a).to_lower() < format_classic_item_entry(b).to_lower()
		)
		out.append({"group": gname, "items": arr})
	return out


## Builds a deterministic 24x12 animated CP437 mission map (no drawn images, sprites, or vector route lines).
static func build_mission_map(ev: Dictionary) -> Dictionary:
	var cols: int = MISSION_MAP_COLS
	var rows: int = MISSION_MAP_ROWS
	var target: String = str(ev.get("target_site", ev.get("defender_name", "distant site")))
	var squad: String = str(ev.get("squad_name", "Fortress Squad"))
	var mtype: String = str(ev.get("mission_type", "raid"))
	var outcome: String = str(ev.get("outcome", "returned_victorious"))
	var seed_val: int = int(ev.get("tick", 1)) * 31 + target.hash() + squad.hash()
	if seed_val < 0:
		seed_val = -seed_val

	var home_x: int = 2
	var home_y: int = clampi(2 + (seed_val % (rows - 4)), 2, rows - 3)
	var target_x: int = cols - 3
	var target_y: int = clampi(2 + ((seed_val / 7) % (rows - 4)), 2, rows - 3)

	# Build deterministic terrain grid (CP437 glyph + 16-colour fg on BLACK)
	var cells: Array = []
	for ry in range(rows):
		var row_arr: Array = []
		for rx in range(cols):
			var h: int = abs((rx * 73 + ry * 139 + seed_val) % 100)
			var g: int = CP437.G_DOT
			var fg: int = CP437.BROWN
			if rx == cols / 2 + ((ry % 3) - 1):
				g = CP437.G_TILDE
				fg = CP437.BLUE
			elif h < 16:
				g = CP437.G_CARET
				fg = CP437.LGRAY
			elif h < 42:
				g = CP437.G_CLUB
				fg = CP437.GREEN
			elif h < 65:
				g = CP437.G_DOT
				fg = CP437.GREEN
			row_arr.append({"glyph": g, "fg": fg})
		cells.append(row_arr)

	# Compute discrete cell-by-cell outbound path from home -> target
	var outbound: Array[Vector2i] = []
	var cx: int = home_x
	var cy: int = home_y
	outbound.append(Vector2i(cx, cy))
	var steps_out: int = 5
	for s in range(1, steps_out + 1):
		var t: float = float(s) / float(steps_out)
		var nx: int = int(round(lerpf(float(home_x), float(target_x), t)))
		var ny: int = int(round(lerpf(float(home_y), float(target_y), t)))
		var pt: Vector2i = Vector2i(clampi(nx, 0, cols - 1), clampi(ny, 0, rows - 1))
		if pt != outbound[outbound.size() - 1]:
			outbound.append(pt)

	# Build animation frames: outbound -> engaged at target -> return
	var frames: Array[Dictionary] = []
	var trail: Array = []
	for i in range(outbound.size()):
		var p: Vector2i = outbound[i]
		var phase_lbl: String = "departing" if i == 0 else ("engaged" if i == outbound.size() - 1 else "outbound")
		var cap: String = ""
		if i == 0:
			cap = "%s sets out from Fortress." % squad
		elif i == outbound.size() - 1:
			cap = "%s conducts %s at %s." % [squad, mtype, target]
		else:
			cap = "%s marches toward %s." % [squad, target]
		frames.append({
			"x": p.x,
			"y": p.y,
			"phase": phase_lbl,
			"engaged": (phase_lbl == "engaged"),
			"caption": cap,
			"trail": trail.duplicate(true),
		})
		trail.append([p.x, p.y])

	# Return frames (reverse of outbound)
	for i in range(outbound.size() - 2, -1, -1):
		var p: Vector2i = outbound[i]
		var is_home: bool = (i == 0)
		var cap_ret: String = ("%s returns to Fortress (%s)." % [squad, outcome.replace("_", " ")]) if is_home else ("%s marches back toward Fortress." % squad)
		frames.append({
			"x": p.x,
			"y": p.y,
			"phase": "returned" if is_home else "returning",
			"engaged": false,
			"caption": cap_ret,
			"trail": trail.duplicate(true),
		})
		trail.append([p.x, p.y])

	return {
		"cols": cols,
		"rows": rows,
		"home": [home_x, home_y],
		"target": [target_x, target_y],
		"target_name": target,
		"squad_name": squad,
		"cells": cells,
		"frames": frames,
		"frame_count": frames.size(),
	}


## Renders one frame of a mission's 24x12 CP437 animated map into `grid` at (ox, oy).
## Pure CP437 glyphs and 16 colours on BLACK; returns metadata about the rendered frame.
static func render_mission_map_frame(
	grid: TerminalGrid,
	mission_map: Dictionary,
	frame_idx: int,
	ox: int,
	oy: int
) -> Dictionary:
	if grid == null or mission_map.is_empty():
		return {"ok": false, "frame_idx": 0, "frame_count": 0, "caption": ""}
	var cols: int = int(mission_map.get("cols", MISSION_MAP_COLS))
	var rows: int = int(mission_map.get("rows", MISSION_MAP_ROWS))
	var cells: Array = mission_map.get("cells", [])
	var frames: Array = mission_map.get("frames", [])
	var fcount: int = frames.size()
	if fcount == 0 or cells.size() < rows:
		return {"ok": false, "frame_idx": 0, "frame_count": 0, "caption": ""}
	var idx: int = posmod(frame_idx, fcount)
	var fr: Dictionary = frames[idx] as Dictionary

	# 1. Terrain cells
	for ry in range(rows):
		var row_arr: Array = cells[ry]
		for rx in range(cols):
			if ox + rx >= grid.cols or oy + ry >= grid.rows:
				continue
			var cd: Dictionary = row_arr[rx] as Dictionary
			grid.set_cell(ox + rx, oy + ry, int(cd.get("glyph", CP437.G_DOT)), int(cd.get("fg", CP437.BROWN)), CP437.BLACK)

	# 2. Visited trail breadcrumbs (CP437 bullet in DGRAY)
	var trail_arr: Array = fr.get("trail", [])
	for pt_v in trail_arr:
		if pt_v is Array and (pt_v as Array).size() >= 2:
			var tx: int = int((pt_v as Array)[0])
			var ty: int = int((pt_v as Array)[1])
			if ox + tx < grid.cols and oy + ty < grid.rows:
				grid.set_cell(ox + tx, oy + ty, CP437.G_BULLET, CP437.DGRAY, CP437.BLACK)

	# 3. Home fortress and target site
	var home_pt: Array = mission_map.get("home", [2, rows / 2])
	var tgt_pt: Array = mission_map.get("target", [cols - 3, rows / 2])
	if home_pt.size() >= 2:
		var hx: int = ox + int(home_pt[0])
		var hy: int = oy + int(home_pt[1])
		if hx < grid.cols and hy < grid.rows:
			grid.set_cell(hx, hy, CP437.G_HOUSE, CP437.WHITE, CP437.BLACK)
	if tgt_pt.size() >= 2:
		var gx: int = ox + int(tgt_pt[0])
		var gy: int = oy + int(tgt_pt[1])
		if gx < grid.cols and gy < grid.rows:
			grid.set_cell(gx, gy, CP437.G_DIAMOND, CP437.LRED, CP437.BLACK)

	# 4. Squad marker for current frame
	var sx: int = ox + int(fr.get("x", 0))
	var sy: int = oy + int(fr.get("y", 0))
	var engaged: bool = bool(fr.get("engaged", false))
	var squad_fg: int = CP437.LRED if engaged else CP437.YELLOW
	if sx < grid.cols and sy < grid.rows:
		grid.set_cell(sx, sy, CP437.G_SMILE_BLACK, squad_fg, CP437.BLACK)

	return {
		"ok": true,
		"frame_idx": idx,
		"frame_count": fcount,
		"squad_x": int(fr.get("x", 0)),
		"squad_y": int(fr.get("y", 0)),
		"phase": str(fr.get("phase", "")),
		"caption": str(fr.get("caption", "")),
	}


static func _generate_mission_lines(ev: Dictionary) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var leader: String = str(ev.get("leader_name", ev.get("attacker_name", "Squad Leader")))
	var squad: String = str(ev.get("squad_name", "Fortress Squad"))
	var mtype: String = str(ev.get("mission_type", "raid"))
	var target: String = str(ev.get("target_site", ev.get("defender_name", "distant site")))
	var casualties: int = int(ev.get("casualties", 0))
	var rescued: int = int(ev.get("prisoners_rescued", 0))
	var loot_cnt: int = int(ev.get("loot_count", 0))
	var outcome: String = str(ev.get("outcome", "returned_victorious"))

	lines.append(_make_line(
		"%s led %s on a %s mission against %s." % [leader, squad, mtype, target],
		CP437.YELLOW, ev
	))
	lines.append(_make_line(
		"Mission outcome: %s (casualties: %d, prisoners rescued: %d, items seized: %d)." % [
			outcome.replace("_", " "), casualties, rescued, loot_cnt
		],
		CP437.LGREEN if casualties == 0 else CP437.LRED, ev
	))
	var mmap_v: Variant = ev.get("mission_map", {})
	if mmap_v is Dictionary and not (mmap_v as Dictionary).is_empty():
		var mmap: Dictionary = mmap_v as Dictionary
		var frames: Array = mmap.get("frames", [])
		for fr_v in frames:
			if fr_v is Dictionary:
				var fr: Dictionary = fr_v as Dictionary
				var cap: String = str(fr.get("caption", "")).strip_edges()
				if not cap.is_empty():
					var fcol: int = CP437.LRED if bool(fr.get("engaged", false)) else CP437.LGRAY
					lines.append(_make_line("  %s" % cap, fcol, ev))
	return lines


## Prompt 13.3 Req 4: Pinned Interrogation format & strict knowledge gating.
## Order:
##   1. Who interrogated whom & what was asked.
##   2. Cooperation / outcome (confessed, partial_revelation, denied, refused, failed).
##   3. Ordered learned revelations (confession -> implicated persons -> conspiracies/plots -> other facts).
## Unlearned simulation truth NEVER appears in this report.
static func _generate_interrogation_lines(ev: Dictionary) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var interr: String = str(ev.get("interrogator_name", ev.get("attacker_name", "Captain of the Guard")))
	var subj: String = str(ev.get("subject_name", ev.get("defender_name", "Suspect")))
	var crime: String = str(ev.get("case_crime", "conspiracy"))
	var asked: String = str(ev.get("questions_asked", "")).strip_edges()
	var outcome: String = str(ev.get("outcome", "")).strip_edges().to_lower()
	var refused: bool = bool(ev.get("refused", false)) or outcome == "refused"
	var failed: bool = bool(ev.get("failed", false)) or outcome == "failed"
	var confessed: bool = bool(ev.get("confessed", false)) and not refused and not failed
	if outcome.is_empty():
		outcome = "refused" if refused else ("failed" if failed else ("confession" if confessed else "denied"))

	# 1. Who interrogated whom & what was asked
	lines.append(_make_line(
		"%s interrogated %s regarding %s." % [interr, subj, crime],
		CP437.LCYAN, ev
	))
	if not asked.is_empty():
		lines.append(_make_line(
			"Questioned about: %s." % asked,
			CP437.LGRAY, ev
		))

	# 2. Failed / Refused interrogations produce their pinned report and leak NOTHING further
	if refused:
		lines.append(_make_line(
			"%s refused to answer any questions regarding %s." % [subj, crime],
			CP437.LGRAY, ev
		))
		lines.append(_make_line("Interrogation outcome: refused (no new justice knowledge).", CP437.DGRAY, ev))
		return lines
	if failed:
		lines.append(_make_line(
			"The interrogation of %s regarding %s yielded no usable information." % [subj, crime],
			CP437.LGRAY, ev
		))
		lines.append(_make_line("Interrogation outcome: failed (no new justice knowledge).", CP437.DGRAY, ev))
		return lines

	# 3. Ordered revelations (strictly from learned fields only)
	if confessed:
		lines.append(_make_line(
			"%s confessed to involvement in %s." % [subj, crime],
			CP437.YELLOW, ev
		))
	else:
		lines.append(_make_line(
			"%s denied any role in %s." % [subj, crime],
			CP437.LGRAY, ev
		))

	# Ordered implicated persons
	var imp_list: Array[String] = []
	var raw_imps: Variant = ev.get("implicated_names", [])
	if raw_imps is Array:
		for nm in (raw_imps as Array):
			var s_nm: String = str(nm).strip_edges()
			if not s_nm.is_empty() and not (s_nm in imp_list):
				imp_list.append(s_nm)
	var single_imp: String = str(ev.get("implicated_name", "")).strip_edges()
	if not single_imp.is_empty() and not (single_imp in imp_list):
		imp_list.append(single_imp)
	for imp_nm in imp_list:
		lines.append(_make_line(
			"%s implicated %s during questioning." % [subj, imp_nm],
			CP437.LRED, ev
		))

	# Ordered conspiracies / plots learned
	var plot_list: Array[String] = []
	var raw_plots: Variant = ev.get("plots_discovered", [])
	if raw_plots is Array:
		for pl in (raw_plots as Array):
			var s_pl: String = str(pl).strip_edges()
			if not s_pl.is_empty() and not (s_pl in plot_list):
				plot_list.append(s_pl)
	var single_plot: String = str(ev.get("plot_discovered", "")).strip_edges()
	if not single_plot.is_empty() and not (single_plot in plot_list):
		plot_list.append(single_plot)
	for pl_str in plot_list:
		lines.append(_make_line(
			"Uncovered conspiracy: %s." % pl_str,
			CP437.WHITE, ev
		))

	# Additional explicit ordered revelations (learned only)
	var rev_raw: Variant = ev.get("revelations", [])
	if rev_raw is Array:
		for rv in (rev_raw as Array):
			if rv is Dictionary:
				var rvd: Dictionary = rv as Dictionary
				var detail: String = str(rvd.get("detail", "")).strip_edges()
				if not detail.is_empty():
					lines.append(_make_line("Revealed: %s." % detail, CP437.WHITE, ev))

	lines.append(_make_line(
		"Interrogation outcome: %s." % outcome.replace("_", " "),
		CP437.LGRAY, ev
	))
	return lines


## Prompt 13.3 Req 3: Spoils report lists actual transferred items in deterministic grouping & order,
## with classic quality (- + * ≡ ☼), material, and wear (x X XX) forms, plus totals.
static func _generate_spoils_lines(ev: Dictionary) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var leader: String = str(ev.get("leader_name", ev.get("attacker_name", "Squad Leader")))
	var squad: String = str(ev.get("squad_name", "Fortress Squad"))
	var source: String = str(ev.get("source_site", ev.get("defender_name", "raided site")))
	var items_src: Array = ev.get("transferred_items", [])
	if items_src.is_empty():
		items_src = ev.get("items", [])
	var total_val: int = int(ev.get("total_value", 0))
	var outcome: String = str(ev.get("outcome", "delivered_to_fortress"))

	lines.append(_make_line(
		"%s (%s) brought back spoils from %s:" % [leader, squad, source],
		CP437.YELLOW, ev
	))
	var total_qty: int = 0
	if items_src.is_empty():
		lines.append(_make_line("  No spoils recovered.", CP437.DGRAY, ev))
	else:
		var grouped: Array[Dictionary] = _group_items_for_report(items_src)
		for g in grouped:
			lines.append(_make_line("  [%s]" % str(g["group"]), CP437.LCYAN, ev))
			var g_items: Array[Dictionary] = g["items"]
			for itd in g_items:
				var qty: int = maxi(1, int(itd.get("qty", 1)))
				total_qty += qty
				var fmt_name: String = format_classic_item_entry(itd)
				var qty_str: String = ("%d x %s" % [qty, fmt_name]) if qty > 1 else fmt_name
				lines.append(_make_line("    %s" % qty_str, CP437.WHITE, ev))
	if total_val > 0:
		lines.append(_make_line(
			"Total spoils transferred: %d item(s) (estimated value: %d; %s)." % [total_qty, total_val, outcome.replace("_", " ")],
			CP437.LGRAY, ev
		))
	else:
		lines.append(_make_line(
			"Total spoils transferred: %d item(s) (%s)." % [total_qty, outcome.replace("_", " ")],
			CP437.LGRAY, ev
		))
	return lines


## Prompt 13.3 Req 3: Tribute report lists actual transferred items and creatures,
## clearly distinguishing what was received from what was demanded or promised.
## Never invents received contents from demanded items.
static func _generate_tribute_lines(ev: Dictionary) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var envoy: String = str(ev.get("envoy_name", ev.get("attacker_name", "Envoy")))
	var site: String = str(ev.get("site_name", ev.get("defender_name", "Tributary Site")))
	var civ: String = str(ev.get("payer_civ", "Neighboring Realm"))
	var recv_items: Array = ev.get("transferred_items", [])
	if recv_items.is_empty() and not ev.has("transferred_items"):
		recv_items = ev.get("items", [])
	var recv_creatures: Array = ev.get("transferred_creatures", [])
	if recv_creatures.is_empty() and not ev.has("transferred_creatures"):
		recv_creatures = ev.get("creatures", [])
	var demanded: Array = ev.get("demanded_items", [])
	var total_val: int = int(ev.get("total_value", 0))
	var outcome: String = str(ev.get("outcome", "tribute_paid"))

	if outcome == "tribute_refused":
		lines.append(_make_line(
			"%s of %s (%s) refused to pay tribute!" % [envoy, site, civ],
			CP437.LRED, ev
		))
	else:
		lines.append(_make_line(
			"%s of %s (%s) delivered tribute:" % [envoy, site, civ],
			CP437.YELLOW, ev
		))

	# Received items (actual transferred only)
	var total_item_qty: int = 0
	lines.append(_make_line("  Received Items:", CP437.LGREEN, ev))
	if recv_items.is_empty():
		lines.append(_make_line("    None received.", CP437.DGRAY, ev))
	else:
		var grouped: Array[Dictionary] = _group_items_for_report(recv_items)
		for g in grouped:
			lines.append(_make_line("    [%s]" % str(g["group"]), CP437.LCYAN, ev))
			var g_items: Array[Dictionary] = g["items"]
			for itd in g_items:
				var qty: int = maxi(1, int(itd.get("qty", 1)))
				total_item_qty += qty
				var fmt_name: String = format_classic_item_entry(itd)
				var qty_str: String = ("%d x %s" % [qty, fmt_name]) if qty > 1 else fmt_name
				lines.append(_make_line("      %s" % qty_str, CP437.YELLOW, ev))

	# Received creatures (actual transferred only)
	if not recv_creatures.is_empty():
		lines.append(_make_line("  Received Creatures:", CP437.LGREEN, ev))
		for cr_v in recv_creatures:
			if cr_v is Dictionary:
				var crd: Dictionary = cr_v as Dictionary
				var cname: String = str(crd.get("name", "Creature"))
				var cspecies: String = str(crd.get("species", "")).strip_edges()
				var clbl: String = ("%s (%s)" % [cname, cspecies]) if not cspecies.is_empty() else cname
				lines.append(_make_line("    %s" % clbl, CP437.YELLOW, ev))
			else:
				lines.append(_make_line("    %s" % str(cr_v), CP437.YELLOW, ev))

	# Demanded / Promised section (strictly distinguished from received)
	if not demanded.is_empty():
		lines.append(_make_line("  Demanded / Promised:", CP437.LGRAY, ev))
		for dm_v in demanded:
			if dm_v is Dictionary:
				var dmd: Dictionary = dm_v as Dictionary
				var dqty: int = maxi(1, int(dmd.get("qty", 1)))
				var dfmt: String = format_classic_item_entry(dmd)
				var dstr: String = ("%d x %s" % [dqty, dfmt]) if dqty > 1 else dfmt
				lines.append(_make_line("    %s" % dstr, CP437.DGRAY, ev))
			else:
				lines.append(_make_line("    %s" % str(dm_v), CP437.DGRAY, ev))

	var total_line: String = "Tribute received total: %d item(s), %d creature(s)" % [total_item_qty, recv_creatures.size()]
	if total_val > 0 and outcome != "tribute_refused":
		total_line += " (value: %d)" % total_val
	total_line += " [%s]." % outcome.replace("_", " ")
	lines.append(_make_line(total_line, CP437.LGRAY, ev))
	return lines


## Prompt 13.3 Req 3: Unique-action report format is VERIFY-flagged (VRF_13_3_UNIQUE_ACTION_FORMAT).
## No unpinned 0.47.05 fields are invented; minimal safe-default lines stay explicitly [VERIFY]-prefixed.
static func _generate_unique_action_lines(ev: Dictionary) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var prefix: String = str(SAFE_DEFAULT_VRF_13_3_UNIQUE_ACTION_FORMAT["prefix"])
	var actor: String = str(ev.get("actor_name", ev.get("attacker_name", "Unit")))
	var akind: String = str(ev.get("action_kind", "unique_action")).replace("_", " ")
	lines.append(_make_line(
		"%s Unique combat action format unpinned (VRF_13_3_UNIQUE_ACTION_FORMAT): %s (%s)." % [prefix, actor, akind],
		CP437.LGRAY, ev
	))
	return lines


## Returns the recorded report flag letter snapshot (immutable after creation).
static func get_report_flag_letter(report: Dictionary) -> String:
	var fl: String = str(report.get("flag_letter", "")).strip_edges()
	if not fl.is_empty():
		return fl
	return get_flag_letter(str(report.get("kind", "combat")))


## Returns the recorded report flag colour snapshot (immutable after creation).
static func get_report_flag_color(report: Dictionary) -> int:
	if report.has("flag_color"):
		return int(report["flag_color"])
	return get_category_color(str(report.get("kind", "combat")))


## Returns the recorded list sentence snapshot for a report entry in `r`.
static func get_report_list_sentence(report: Dictionary) -> String:
	var s: String = str(report.get("list_sentence", "")).strip_edges()
	if not s.is_empty():
		return s
	var kind: String = normalize_kind(str(report.get("kind", "combat")))
	var unit_nm: String = str(report.get("unit_name", "Unit"))
	var evs: Array = report.get("events", [])
	var first_ev: Dictionary = (evs[0] as Dictionary) if (not evs.is_empty() and evs[0] is Dictionary) else {}
	return format_report_list_sentence(kind, unit_nm, first_ev, str(report.get("date_str", "")))


## Returns the recorded detail lines for a report (NEVER regenerated on open).
## If detail has expired past the retention horizon (`detail_available == false`), returns empty array
## so the detail screen displays DETAIL_UNAVAILABLE_TEXT rather than a degraded summary.
static func get_report_detail_lines(report: Dictionary) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	if not bool(report.get("detail_available", true)):
		return out
	var entries: Array = report.get("entries", [])
	if not entries.is_empty():
		for ent_v in entries:
			if ent_v is Dictionary:
				var ent: Dictionary = ent_v as Dictionary
				out.append({
					"text": str(ent.get("text", "")),
					"color_slot": int(ent.get("color_slot", CP437.LGRAY)),
					"tick": int(ent.get("tick", 0)),
					"date_str": str(ent.get("date_str", "")),
					"event_id": int(ent.get("event_id", ent.get("announcement_id", 0))),
				})
		return out
	# Legacy fallback only if entries is empty while events exist on a still-available report
	var events: Array = report.get("events", [])
	for ev_v in events:
		if ev_v is Dictionary:
			for ln in generate_event_lines(ev_v as Dictionary):
				out.append(ln)
	return out


## Backwards-compatible alias for recorded report lines (never regenerates on open).
static func generate_report_lines(report: Dictionary) -> Array[Dictionary]:
	return get_report_detail_lines(report)


## Returns a short one-line summary for a report row in the Reports list (`r`).
static func get_report_summary_line(report: Dictionary) -> String:
	return get_report_list_sentence(report)


## Prompt 13.2 Req 6: Adventure mode upper-centre combat report display.
## Plain coloured CP437 text lines on pure BLACK in the upper-centre of map_rect.
## Strict visual style lock: no window, no box, no panel, no border.
## Fortress mode NEVER displays this upper-centre feed (returns 0 immediately).
static func render_adventure_combat_feed(grid: TerminalGrid, sim: Simulation, map_rect: Rect2i) -> int:
	if grid == null or sim == null or not sim.is_adventure_mode():
		return 0
	var feed: Array[Dictionary] = sim.adventure_combat_feed
	if feed.is_empty() or map_rect.size.x < 8 or map_rect.size.y < 3:
		return 0
	var max_rows: int = mini(ADVENTURE_FEED_MAX_LINES, maxi(1, map_rect.size.y / 3))
	var start_idx: int = maxi(0, feed.size() - max_rows)
	var max_w: int = maxi(4, map_rect.size.x - 4)
	var drawn: int = 0
	for i in range(start_idx, feed.size()):
		var y: int = map_rect.position.y + 1 + drawn
		if y >= map_rect.position.y + map_rect.size.y - 2:
			break
		var item: Dictionary = feed[i]
		var txt: String = str(item.get("text", "")).strip_edges()
		if txt.is_empty():
			continue
		if txt.length() > max_w:
			txt = txt.substr(0, maxi(1, max_w - 3)) + "..."
		var col: int = CP437.safe_fg(int(item.get("color_slot", CP437.LGRAY)), CP437.BLACK)
		var x: int = map_rect.position.x + maxi(0, (map_rect.size.x - txt.length()) / 2)
		grid.put_text(x, y, txt, col, CP437.BLACK, maxi(0, map_rect.position.x + map_rect.size.x - x))
		drawn += 1
	return drawn

