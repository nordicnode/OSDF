class_name AnnouncementFamilies
extends RefCounted

## Prompt 12.12 Single Authoritative Data Owner for the 17-Row Announcement Family Tables:
##   1. Caravan lifecycle table (6 rows, in firing order)
##   2. Migrant family table (4 rows, wiki leads carried as leads, no wave-size announcement)
##   3. Society family table (7 rows; lines here, screens elsewhere)
##
## Source: Shipped Classic Dwarf Fortress 0.47.05 data/init/announcements.txt for every label
##         and BOX/PAUSE/RECENTER/ALERT default, and DF2014:Announcement for exact text pattern,
##         colour, and firing moment. Unchecked/unpinned cells remain explicitly VERIFY-flagged
##         and linked to Prompt 12.14 VERIFY register IDs (VRF_12_12_*). Nothing is invented
##         or borrowed from v50.
##
## Cross-references only (screens & deeper mechanics live there, not duplicated here):
##   Prompts 131.3, 182.5, 352.5, 363.5, 364, 365.5, 385, 385.4, 386.1, 108.6.

const SOURCE_PRIMARY := "Classic DF 0.47.05 data/init/announcements.txt & DF2014:Announcement"

const EXPECTED_TOTAL_ROWS := 17
const EXPECTED_CARAVAN_ROWS := 6
const EXPECTED_MIGRANT_ROWS := 4
const EXPECTED_SOCIETY_ROWS := 7

## Exact 6 required verbatim fragments from Prompt 12.12 (must appear verbatim in their row's exact_text_pattern).
const REQUIRED_FRAGMENTS: Dictionary = {
	"MERCHANTS_UNLOADING": "merchants are unloading",
	"WAGONS_BYPASSED": "wagons have bypassed",
	"CARAVAN_EMBARKED": "embarked on their journey",
	"MANDATE_IMPOSED": "mandated the production",
	"DEMAND_MADE": "has demanded",
	"MAYOR_ELECTED": "has been elected",
}

## Exact 2 verbatim migrant strings from Prompt 12.12 (never altered, never decorated with a wave count).
const REQUIRED_EXACT_MIGRANT_STRINGS: Dictionary = {
	"D_MIGRANTS_ARRIVAL": "Some migrants have arrived.",
	"D_NO_MIGRANT_ARRIVAL": "The fortress attracted no migrants this season.",
}

## Exact 3 wiki leads carried as VERIFY leads (not baked as confirmed 0.47.05 defaults).
const MIGRANT_WIKI_LEADS: Dictionary = {
	"D_MIGRANTS_ARRIVAL": "[D_MIGRANTS_ARRIVAL:A_D:D_D]",
	"D_MIGRANT_ARRIVAL_DISCOURAGED": "[D_MIGRANT_ARRIVAL_DISCOURAGED:A_D:D_D]",
	"D_NO_MIGRANT_ARRIVAL": "[D_NO_MIGRANT_ARRIVAL:A_D:D_D]",
}

## Explicit safe defaults behind Prompt 12.14 VRF_12_12_* register IDs.
const SAFE_DEFAULT_VRF_12_12_CARAVAN_LIFECYCLE: Dictionary = {
	"register_id": "VRF_12_12_CARAVAN_LIFECYCLE",
	"arrival_label": "CARAVAN_ARRIVAL",
	"unloading_label": "MERCHANTS_UNLOADING",
	"leaving_soon_label": "CARAVAN_LEAVING_SOON",
	"embarked_label": "CARAVAN_EMBARKED",
	"trade_stay_ticks": 12,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_12_CARAVAN_DEPOT_STATES: Dictionary = {
	"register_id": "VRF_12_12_CARAVAN_DEPOT_STATES",
	"need_depot_label": "NEED_DEPOT",
	"wagons_bypassed_label": "WAGONS_BYPASSED",
	"pack_animals_still_trade_silent_on_bypass": true,
	"pack_animals_still_unload_at_depot": true,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_12_MIGRANT_FAMILY: Dictionary = {
	"register_id": "VRF_12_12_MIGRANT_FAMILY",
	"arrival_label": "D_MIGRANTS_ARRIVAL",
	"no_migrants_label": "D_NO_MIGRANT_ARRIVAL",
	"arrival_wiki_lead": "[D_MIGRANTS_ARRIVAL:A_D:D_D]",
	"no_migrants_wiki_lead": "[D_NO_MIGRANT_ARRIVAL:A_D:D_D]",
	"wave_size_announced": false,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_12_MIGRANT_DANGER_DISCOURAGED: Dictionary = {
	"register_id": "VRF_12_12_MIGRANT_DANGER_DISCOURAGED",
	"danger_label": "D_MIGRANT_ARRIVAL_DANGER",
	"discouraged_label": "D_MIGRANT_ARRIVAL_DISCOURAGED",
	"discouraged_wiki_lead": "[D_MIGRANT_ARRIVAL_DISCOURAGED:A_D:D_D]",
	"separate_triggers": true,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_12_SOCIETY_MANDATES_DEMANDS: Dictionary = {
	"register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
	"mandate_imposed_label": "MANDATE_IMPOSED",
	"mandate_ended_label": "MANDATE_ENDED",
	"export_ban_label": "EXPORT_BAN",
	"demand_made_label": "DEMAND_MADE",
	"demand_forgotten_label": "DEMAND_FORGOTTEN",
	"silent_removal_on_noble_loss": true,
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_12_MAYOR_AND_BARON: Dictionary = {
	"register_id": "VRF_12_12_MAYOR_AND_BARON",
	"mayor_label": "MAYOR_ELECTED",
	"baron_label": "BARON_ELEVATED",
	"mayor_pause_default": false,
	"mayor_in_nobles_menu_presentation": "Announcement line logged; nobles screen updates live if open (352.5 leg; VERIFY)",
	"mayor_incumbent_defeat_presentation": "Single MAYOR_ELECTED line names winner; defeated incumbent steps down without separate defeat announcement (VERIFY)",
	"mayor_expedition_leader_rule": "At pop 50+, expedition leader either wins election (becomes Mayor) or steps down; demands/rooms begin under Mayor office (cited from 352/352.5; VERIFY)",
	"status": "VERIFY",
}


static func _make_defaults(
	bracket_token: String,
	a_d: bool,
	d_d: bool,
	box: bool,
	pause: bool,
	recenter: bool,
	alert: bool,
	wiki_lead: String = ""
) -> Dictionary:
	return {
		"bracket_token": bracket_token,
		"a_display": a_d,
		"d_display": d_d,
		"box": box,
		"pause": pause,
		"recenter": recenter,
		"alert": alert,
		"wiki_lead": wiki_lead,
		"summary": "BOX=%s PAUSE=%s RECENTER=%s ALERT=%s" % [
			"yes" if box else "no",
			"yes" if pause else "no",
			"yes" if recenter else "no",
			"yes" if alert else "no",
		],
	}


static var _table_cache: Array[Dictionary] = []
static var _by_label_cache: Dictionary = {}
static var _by_event_cache: Dictionary = {}
static var _alias_to_label_cache: Dictionary = {}


## Returns the single authoritative 17-row table (6 Caravan + 4 Migrant + 7 Society).
## Columns per row:
##   event, label, exact_text_pattern, color, color_name, defaults, firing_moment,
##   firing_moment_detail, verdict, verify_register_id, source, family, catalogue_alias,
##   has_location, cross_refs.
static func get_table() -> Array[Dictionary]:
	if not _table_cache.is_empty():
		return _table_cache

	var rows: Array[Dictionary] = [
		# =====================================================================
		# TABLE 1: CARAVAN LIFECYCLE (6 rows, in firing order)
		# Cross-refs: Prompts 131.3, 182.5.
		# Distinct firing moments: map_edge_entry -> depot_check -> depot_arrival
		#   -> unloading_complete_stay_end -> map_edge_exit.
		# Distinct depot states: no_depot vs wagons_bypassed_pack_animals_trade vs accessible.
		# =====================================================================
		{
			"index": 1,
			"family": "caravan",
			"event": "caravan_arrival",
			"label": "CARAVAN_ARRIVAL",
			"catalogue_alias": "CARAVAN_ARRIVAL",
			"exact_text_pattern": "A caravan from <civ> has arrived.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[CARAVAN_ARRIVAL:D_D:ALERT]", false, true, false, false, false, true),
			"firing_moment": "map_edge_entry",
			"firing_moment_detail": "Caravan enters at map edge (distinct from depot arrival and unloading complete).",
			"verdict": "VERIFY (exact 0.47.05 wording/defaults checked against shipped announcements.txt)",
			"verify_register_id": "VRF_12_12_CARAVAN_LIFECYCLE",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["131.3", "182.5"],
		},
		{
			"index": 2,
			"family": "caravan",
			"event": "merchants_unloading",
			"label": "MERCHANTS_UNLOADING",
			"catalogue_alias": "MERCHANT_UNLOAD",
			"exact_text_pattern": "The merchants are unloading their goods.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[MERCHANTS_UNLOADING:D_D]", false, true, false, false, false, false),
			"firing_moment": "depot_arrival",
			"firing_moment_detail": "Caravan merchants (or pack animals when wagons bypassed) reach the Trade Depot and begin unloading (never on map-edge entry; never same tick as leaving_soon).",
			"verdict": "VERIFY (contains verbatim fragment 'merchants are unloading'; 0.47.05 label/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_CARAVAN_LIFECYCLE",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["131.3", "182.5"],
		},
		{
			"index": 3,
			"family": "caravan",
			"event": "need_depot",
			"label": "NEED_DEPOT",
			"catalogue_alias": "MERCHANT_NEED_DEPOT",
			"exact_text_pattern": "The merchants need a trade depot to unload their goods.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[NEED_DEPOT:D_D:P:ALERT]", false, true, false, true, false, true),
			"firing_moment": "depot_check_no_depot",
			"firing_moment_detail": "Caravan checks site on arrival and finds NO Trade Depot built (distinct state 'no_depot'; never merged with wagon-inaccessible or pack-animals-still-trade).",
			"verdict": "VERIFY (distinct no-depot state; 0.47.05 exact label/wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_CARAVAN_DEPOT_STATES",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"depot_state": "no_depot",
			"cross_refs": ["131.3", "182.5"],
		},
		{
			"index": 4,
			"family": "caravan",
			"event": "wagons_bypassed",
			"label": "WAGONS_BYPASSED",
			"catalogue_alias": "MERCHANT_WAGONS_BYPASSED",
			"exact_text_pattern": "The merchant wagons have bypassed your inaccessible site.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[WAGONS_BYPASSED:D_D:P:ALERT]", false, true, false, true, false, true),
			"firing_moment": "depot_check_wagons_bypassed",
			"firing_moment_detail": "Trade Depot exists, but 3-tile-wide wagon path is blocked: wagons bypass the site with this line while pack animals still proceed to the depot and trade silently until MERCHANTS_UNLOADING fires at depot arrival (distinct from NEED_DEPOT).",
			"verdict": "VERIFY (contains verbatim fragment 'wagons have bypassed'; pack-animals-still-trade kept distinct; 0.47.05 label/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_CARAVAN_DEPOT_STATES",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"depot_state": "wagons_bypassed_pack_animals_trade",
			"pack_animals_still_trade": true,
			"cross_refs": ["131.3", "182.5"],
		},
		{
			"index": 5,
			"family": "caravan",
			"event": "leaving_soon",
			"label": "CARAVAN_LEAVING_SOON",
			"catalogue_alias": "MERCHANT_LEAVING_SOON",
			"exact_text_pattern": "The merchants from <civ> will be leaving soon.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[CARAVAN_LEAVING_SOON:D_D]", false, true, false, false, false, false),
			"firing_moment": "unloading_complete_stay_end",
			"firing_moment_detail": "Trade stay finishes after unloading completes and merchants begin packing up to leave (distinct tick from depot_arrival and from map_edge_exit).",
			"verdict": "VERIFY (0.47.05 exact label/wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_CARAVAN_LIFECYCLE",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["131.3", "182.5"],
		},
		{
			"index": 6,
			"family": "caravan",
			"event": "embarked",
			"label": "CARAVAN_EMBARKED",
			"catalogue_alias": "MERCHANT_DEPARTED",
			"exact_text_pattern": "The merchants from <civ> have embarked on their journey.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[CARAVAN_EMBARKED:D_D]", false, true, false, false, false, false),
			"firing_moment": "map_edge_exit",
			"firing_moment_detail": "Departing caravan merchants cross the map edge and leave the site (distinct from leaving_soon).",
			"verdict": "VERIFY (contains verbatim fragment 'embarked on their journey'; 0.47.05 label/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_CARAVAN_LIFECYCLE",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["131.3", "182.5"],
		},

		# =====================================================================
		# TABLE 2: MIGRANT FAMILY (4 rows, wiki leads carried as leads)
		# No wave-size announcement: no row or extra line announces migrant count.
		# Danger and discouraged are separate rows with separate triggers.
		# =====================================================================
		{
			"index": 7,
			"family": "migrant",
			"event": "migrant_arrival",
			"label": "D_MIGRANTS_ARRIVAL",
			"catalogue_alias": "D_MIGRANTS_ARRIVAL",
			"exact_text_pattern": "Some migrants have arrived.",
			"color": CP437.LGREEN,
			"color_name": CP437.slot_name(CP437.LGREEN),
			"defaults": _make_defaults("[D_MIGRANTS_ARRIVAL:D_D:ALERT]", false, true, false, false, false, true, "[D_MIGRANTS_ARRIVAL:A_D:D_D]"),
			"firing_moment": "season_check_arrival",
			"firing_moment_detail": "Seasonal migration check (after season boundary line) when normal migrant wave enters at map edge with no active danger/siege. Never decorated with wave size.",
			"season_check_timing": "Evaluated after season boundary announcement on seasonal migration window (exact tick offset VERIFY).",
			"variant_trigger": "Normal seasonal migration wave attracted (not siege/danger, not discouraged, wave > 0).",
			"verdict": "VERIFY (exact text verbatim; wiki lead [D_MIGRANTS_ARRIVAL:A_D:D_D] shows A_D+D_D with no pause/alert — carried as lead, not baked)",
			"verify_register_id": "VRF_12_12_MIGRANT_FAMILY",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"wave_size_announced": false,
			"cross_refs": ["108.6"],
		},
		{
			"index": 8,
			"family": "migrant",
			"event": "migrant_danger",
			"label": "D_MIGRANT_ARRIVAL_DANGER",
			"catalogue_alias": "MIGRANTS_ARRIVAL_DANGER",
			"exact_text_pattern": "Some migrants have arrived, despite the danger.",
			"color": CP437.LGREEN,
			"color_name": CP437.slot_name(CP437.LGREEN),
			"defaults": _make_defaults("[D_MIGRANT_ARRIVAL_DANGER:D_D:ALERT]", false, true, false, false, false, true, "VERIFY"),
			"firing_moment": "season_check_danger",
			"firing_moment_detail": "Seasonal migration check (after season boundary line) when migrants arrive despite active danger/siege (separate trigger from discouraged; no wave size).",
			"season_check_timing": "Evaluated after season boundary announcement when siege/active threat is present (VERIFY).",
			"variant_trigger": "Migrant wave arrives while active danger/siege flag is set.",
			"verdict": "VERIFY (exact text pattern, label, and defaults VERIFY against 0.47.05)",
			"verify_register_id": "VRF_12_12_MIGRANT_DANGER_DISCOURAGED",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"wave_size_announced": false,
			"cross_refs": ["108.6"],
		},
		{
			"index": 9,
			"family": "migrant",
			"event": "migrant_discouraged",
			"label": "D_MIGRANT_ARRIVAL_DISCOURAGED",
			"catalogue_alias": "MIGRANTS_DISCOURAGED",
			"exact_text_pattern": "The fortress has been discouraged from attracting migrants.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[D_MIGRANT_ARRIVAL_DISCOURAGED:D_D]", false, true, false, false, false, false, "[D_MIGRANT_ARRIVAL_DISCOURAGED:A_D:D_D]"),
			"firing_moment": "season_check_discouraged",
			"firing_moment_detail": "Seasonal migration check (after season boundary line) when fortress conditions/casualties discourage migrants from arriving (separate trigger from danger).",
			"season_check_timing": "Evaluated at seasonal migration window after season boundary line (VERIFY).",
			"variant_trigger": "Fortress reputation/danger conditions discourage migration wave (zero migrants arrive due to discouragement).",
			"verdict": "VERIFY (wiki lead [D_MIGRANT_ARRIVAL_DISCOURAGED:A_D:D_D] carried as lead, not baked; text/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_MIGRANT_DANGER_DISCOURAGED",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"wave_size_announced": false,
			"cross_refs": ["108.6"],
		},
		{
			"index": 10,
			"family": "migrant",
			"event": "no_migrants",
			"label": "D_NO_MIGRANT_ARRIVAL",
			"catalogue_alias": "NO_MIGRANTS",
			"exact_text_pattern": "The fortress attracted no migrants this season.",
			"color": CP437.LGRAY,
			"color_name": CP437.slot_name(CP437.LGRAY),
			"defaults": _make_defaults("[D_NO_MIGRANT_ARRIVAL:D_D]", false, true, false, false, false, false, "[D_NO_MIGRANT_ARRIVAL:A_D:D_D]"),
			"firing_moment": "season_check_no_migrants",
			"firing_moment_detail": "Seasonal migration check (after season boundary line) when migration window passes with zero migrants attracted (and not discouraged).",
			"season_check_timing": "Evaluated at seasonal migration window after season boundary line (VERIFY).",
			"variant_trigger": "Migration window closes with zero migrants attracted (not discouraged).",
			"verdict": "VERIFY (exact text verbatim; wiki lead [D_NO_MIGRANT_ARRIVAL:A_D:D_D] carried as lead, not baked)",
			"verify_register_id": "VRF_12_12_MIGRANT_FAMILY",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"wave_size_announced": false,
			"cross_refs": ["108.6"],
		},

		# =====================================================================
		# TABLE 3: SOCIETY FAMILY (7 rows; lines here, screens elsewhere)
		# Cross-refs: 352.5, 363.5, 364, 365.5, 385, 385.4, 386.1, 108.6.
		# =====================================================================
		{
			"index": 11,
			"family": "society",
			"event": "mandate_imposed",
			"label": "MANDATE_IMPOSED",
			"catalogue_alias": "NEW_MANDATE",
			"exact_text_pattern": "<name>, <Profession> has mandated the production of <item>.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[MANDATE_IMPOSED:D_D:ALERT]", false, true, false, false, false, true),
			"firing_moment": "mandate_imposed_event",
			"firing_moment_detail": "Noble imposes a production mandate during simulation (never on menu open/close; screen owned by Prompt 363.5).",
			"verdict": "VERIFY (contains verbatim fragment 'mandated the production'; 0.47.05 label/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["363.5"],
		},
		{
			"index": 12,
			"family": "society",
			"event": "mandate_ended",
			"label": "MANDATE_ENDED",
			"catalogue_alias": "MANDATE_ENDED",
			"exact_text_pattern": "The mandate of <name>, <Profession> for <item> has ended.",
			"color": CP437.LGRAY,
			"color_name": CP437.slot_name(CP437.LGRAY),
			"defaults": _make_defaults("[MANDATE_ENDED:D_D]", false, true, false, false, false, false),
			"firing_moment": "mandate_ended_event",
			"firing_moment_detail": "Mandate is satisfied or expires on deadline (Prompt 363.5 lifecycle: satisfaction emits MANDATE_ENDED; noble death/departure removes mandate silently).",
			"verdict": "VERIFY (matches Prompt 363.5 satisfaction vs silent removal lifecycle; 0.47.05 wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"cross_refs": ["363.5"],
		},
		{
			"index": 13,
			"family": "society",
			"event": "export_ban",
			"label": "EXPORT_BAN",
			"catalogue_alias": "EXPORT_BAN",
			"exact_text_pattern": "<name>, <Profession> has banned the export of <item>.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[EXPORT_BAN:D_D:ALERT]", false, true, false, false, false, true),
			"firing_moment": "export_ban_event",
			"firing_moment_detail": "Noble imposes an export ban during simulation (never on menu open/close; screen owned by Prompt 364).",
			"verdict": "VERIFY (0.47.05 exact wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["364"],
		},
		{
			"index": 14,
			"family": "society",
			"event": "demand_made",
			"label": "DEMAND_MADE",
			"catalogue_alias": "DEMAND_MADE",
			"exact_text_pattern": "<name>, <Profession> has demanded <item>.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[DEMAND_MADE:D_D:ALERT]", false, true, false, false, false, true),
			"firing_moment": "demand_made_event",
			"firing_moment_detail": "Noble issues a demand during simulation (never on menu open/close; screen owned by Prompt 365.5).",
			"verdict": "VERIFY (contains verbatim fragment 'has demanded'; 0.47.05 wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["365.5"],
		},
		{
			"index": 15,
			"family": "society",
			"event": "demand_forgotten",
			"label": "DEMAND_FORGOTTEN",
			"catalogue_alias": "DEMAND_FORGOTTEN",
			"exact_text_pattern": "<name>, <Profession> has forgotten the demand for <item>.",
			"color": CP437.LGRAY,
			"color_name": CP437.slot_name(CP437.LGRAY),
			"defaults": _make_defaults("[DEMAND_FORGOTTEN:D_D]", false, true, false, false, false, false),
			"firing_moment": "demand_forgotten_event",
			"firing_moment_detail": "Noble forgets or expires an active demand (matches Prompt 365.5).",
			"verdict": "VERIFY (0.47.05 wording/defaults VERIFY)",
			"verify_register_id": "VRF_12_12_SOCIETY_MANDATES_DEMANDS",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"cross_refs": ["365.5"],
		},
		{
			"index": 16,
			"family": "society",
			"event": "mayor_elected",
			"label": "MAYOR_ELECTED",
			"catalogue_alias": "MAYOR_ELECTED",
			"exact_text_pattern": "<name>, <Profession> has been elected mayor!",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[MAYOR_ELECTED:D_D:ALERT]", false, true, false, false, false, true),
			"firing_moment": "mayor_election_trigger",
			"firing_moment_detail": "Population crosses 50 / annual election (season start at 50+, annual 17th summer 16:00, nobles-screen trigger only when mayorless — cited from 352/352.5, not restated).",
			"mayor_meta": {
				"pause_verify": "VERIFY (safe default: pause=false in announcements.txt)",
				"timing_cite": "Cited from Prompts 352/352.5: season start at 50+, annual 17th summer 16:00, nobles-screen trigger only when mayorless.",
				"incumbent_defeat_presentation": "VERIFY (single MAYOR_ELECTED line names winner; incumbent steps down without separate defeat line).",
				"in_nobles_menu_presentation": "VERIFY (352.5 leg: nobles menu refreshes live if open when election fires; announcement line still logged).",
				"expedition_leader_rule": "VERIFY (expedition leader either wins Mayor office or steps down; Mayor demands and room requirements begin).",
			},
			"verdict": "VERIFY (contains verbatim fragment 'has been elected'; pause, incumbent-defeat, in-nobles-menu presentation, and expedition-leader transition VERIFY)",
			"verify_register_id": "VRF_12_12_MAYOR_AND_BARON",
			"source": SOURCE_PRIMARY,
			"has_location": true,
			"cross_refs": ["352.5"],
		},
		{
			"index": 17,
			"family": "society",
			"event": "baron_elevated",
			"label": "BARON_ELEVATED",
			"catalogue_alias": "LAND_GAINS_STATUS",
			"exact_text_pattern": "<fortress> has become a barony under <name>, <Profession>.",
			"color": CP437.YELLOW,
			"color_name": CP437.slot_name(CP437.YELLOW),
			"defaults": _make_defaults("[BARON_ELEVATED:D_D]", false, true, false, false, false, false),
			"firing_moment": "baron_elevation_event",
			"firing_moment_detail": "Fortress gains landed status and a Baron is elevated (cross-ref 385, 385.4, 386.1, 108.6; county/duchy tiers route to LAND_ELEVATED_STATUS).",
			"verdict": "VERIFY (0.47.05 exact label LAND_GAINS_STATUS vs BARON_ELEVATED, wording, and defaults VERIFY)",
			"verify_register_id": "VRF_12_12_MAYOR_AND_BARON",
			"source": SOURCE_PRIMARY,
			"has_location": false,
			"cross_refs": ["385", "385.4", "386.1", "108.6"],
		},
	]

	_table_cache = rows
	_by_label_cache.clear()
	_by_event_cache.clear()
	_alias_to_label_cache.clear()
	for r in _table_cache:
		var lbl: String = str(r["label"]).to_upper()
		var ev: String = str(r["event"]).to_lower()
		var alias: String = str(r.get("catalogue_alias", lbl)).to_upper()
		_by_label_cache[lbl] = r
		_by_event_cache[ev] = r
		if alias != lbl:
			_alias_to_label_cache[alias] = lbl
	return _table_cache


static func get_family_rows(family_name: String) -> Array[Dictionary]:
	var fam: String = family_name.strip_edges().to_lower()
	var out: Array[Dictionary] = []
	for r in get_table():
		if str(r.get("family", "")) == fam:
			out.append(r.duplicate(true))
	return out


static func has_label(label_id: String) -> bool:
	if _by_label_cache.is_empty():
		get_table()
	return _by_label_cache.has(label_id.strip_edges().to_upper())


static func resolve_canonical_label(label_or_alias: String) -> String:
	if _by_label_cache.is_empty():
		get_table()
	var key: String = label_or_alias.strip_edges().to_upper()
	if _by_label_cache.has(key):
		return key
	if _alias_to_label_cache.has(key):
		return str(_alias_to_label_cache[key])
	return ""


static func get_row_by_label(label_or_alias: String) -> Dictionary:
	var canon: String = resolve_canonical_label(label_or_alias)
	if canon.is_empty():
		return {}
	return (_by_label_cache[canon] as Dictionary).duplicate(true)


static func get_row_by_event(event_name: String) -> Dictionary:
	if _by_event_cache.is_empty():
		get_table()
	var key: String = event_name.strip_edges().to_lower()
	if _by_event_cache.has(key):
		return (_by_event_cache[key] as Dictionary).duplicate(true)
	return {}


static func get_exact_text_pattern(label_or_alias: String) -> String:
	var row: Dictionary = get_row_by_label(label_or_alias)
	return str(row.get("exact_text_pattern", ""))


static func get_color_slot(label_or_alias: String, fallback: int = CP437.LGRAY) -> int:
	var row: Dictionary = get_row_by_label(label_or_alias)
	if row.is_empty():
		return CP437.safe_fg(fallback, CP437.BLACK)
	return CP437.safe_fg(int(row.get("color", fallback)), CP437.BLACK)


static func format_text(label_or_alias: String, params: Dictionary = {}) -> String:
	var row: Dictionary = get_row_by_label(label_or_alias)
	if row.is_empty():
		return ""
	var out: String = str(row.get("exact_text_pattern", ""))
	# Migrant arrival lines NEVER accept a count/wave_size decoration
	if str(row.get("family", "")) == "migrant":
		return out
	for k in params.keys():
		out = out.replace("<%s>" % str(k), str(params[k]))
	return out


## Produces the 17-row cell-by-cell transcription-diff against shipped data/init/announcements.txt
## and verifies all 6 required fragments, 2 exact migrant strings, 3 wiki leads, and no wave-size count.
static func build_transcription_diff(announcements_txt_path: String = AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH) -> Dictionary:
	var table: Array[Dictionary] = get_table()
	var parsed: Dictionary = {}
	if FileAccess.file_exists(announcements_txt_path):
		var f: FileAccess = FileAccess.open(announcements_txt_path, FileAccess.READ)
		if f != null:
			var raw: String = f.get_as_text()
			f.close()
			parsed = AnnouncementsConfig.parse_announcements_txt_string(raw, announcements_txt_path, false)

	var seen_keys: Dictionary = parsed.get("seen_keys", {})
	var rules: Dictionary = parsed.get("rules", {})
	var diff_rows: Array[Dictionary] = []
	var mismatches: Array[String] = []
	var unsettled_cells: Array[String] = []
	var counts: Dictionary = {"caravan": 0, "migrant": 0, "society": 0}

	for row in table:
		var fam: String = str(row["family"])
		counts[fam] = int(counts.get(fam, 0)) + 1
		var lbl: String = str(row["label"])
		var ev: String = str(row["event"])
		var pat: String = str(row["exact_text_pattern"])
		var defs: Dictionary = row["defaults"]
		var present_in_txt: bool = seen_keys.has(lbl)
		var r_txt: Dictionary = rules.get(lbl, {}) if present_in_txt else {}

		if not present_in_txt:
			mismatches.append("Missing label '%s' (event '%s') in %s" % [lbl, ev, announcements_txt_path])
		else:
			if bool(r_txt.get("box", false)) != bool(defs.get("box", false)):
				mismatches.append("%s BOX mismatch: txt=%s table=%s" % [lbl, str(r_txt.get("box", false)), str(defs.get("box", false))])
			if bool(r_txt.get("pause", false)) != bool(defs.get("pause", false)):
				mismatches.append("%s PAUSE mismatch: txt=%s table=%s" % [lbl, str(r_txt.get("pause", false)), str(defs.get("pause", false))])
			if bool(r_txt.get("recenter", false)) != bool(defs.get("recenter", false)):
				mismatches.append("%s RECENTER mismatch: txt=%s table=%s" % [lbl, str(r_txt.get("recenter", false)), str(defs.get("recenter", false))])
			if bool(r_txt.get("alert", false)) != bool(defs.get("alert", false)):
				mismatches.append("%s ALERT mismatch: txt=%s table=%s" % [lbl, str(r_txt.get("alert", false)), str(defs.get("alert", false))])

		if REQUIRED_FRAGMENTS.has(lbl):
			var frag: String = str(REQUIRED_FRAGMENTS[lbl])
			if pat.find(frag) == -1:
				mismatches.append("%s missing required fragment '%s' in '%s'" % [lbl, frag, pat])

		if REQUIRED_EXACT_MIGRANT_STRINGS.has(lbl):
			var exp_str: String = str(REQUIRED_EXACT_MIGRANT_STRINGS[lbl])
			if pat != exp_str:
				mismatches.append("%s exact migrant string mismatch: got '%s', expected '%s'" % [lbl, pat, exp_str])

		if fam == "migrant":
			if pat.find("<count>") != -1 or pat.find("<size>") != -1 or pat.find("wave") != -1:
				mismatches.append("%s must never include a wave-size count: '%s'" % [lbl, pat])

		if str(row.get("verdict", "")).find("VERIFY") != -1:
			unsettled_cells.append("%s (%s): %s" % [lbl, str(row.get("verify_register_id", "")), str(row.get("verdict", ""))])

		diff_rows.append({
			"index": int(row["index"]),
			"family": fam,
			"event": ev,
			"label": lbl,
			"exact_text_pattern": pat,
			"color": str(row["color_name"]),
			"defaults": str(defs.get("bracket_token", "")),
			"wiki_lead": str(defs.get("wiki_lead", "")),
			"firing_moment": str(row["firing_moment"]),
			"present_in_txt": present_in_txt,
			"verdict": str(row["verdict"]),
			"verify_register_id": str(row["verify_register_id"]),
		})

	if table.size() != EXPECTED_TOTAL_ROWS or int(counts["caravan"]) != EXPECTED_CARAVAN_ROWS or int(counts["migrant"]) != EXPECTED_MIGRANT_ROWS or int(counts["society"]) != EXPECTED_SOCIETY_ROWS:
		mismatches.append("Row count mismatch: total=%d (caravan=%d, migrant=%d, society=%d); expected 17 (6+4+7)." % [
			table.size(), int(counts["caravan"]), int(counts["migrant"]), int(counts["society"])
		])

	return {
		"ok": mismatches.is_empty(),
		"total_rows": table.size(),
		"counts": counts,
		"rows": diff_rows,
		"mismatches": mismatches,
		"unsettled_cells": unsettled_cells,
		"source": announcements_txt_path,
	}
