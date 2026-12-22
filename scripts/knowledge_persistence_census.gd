class_name KnowledgePersistenceCensus
extends RefCounted

## Prompt 20.13 sole owner: the knowledge-state persistence
## census only. Which states recording what the player, a
## civilisation or an adventurer knows are stored, recomputed
## from a named stored source, or reset across save, autosave,
## abandon and reclaim. The states themselves stay with their
## owners and are cited, never re-owned: revealed mask Prompt
## 2.3, underground discovery Prompt 48.5, site knowledge keyed
## by knower Prompt 60.30, per-entity known history Prompt
## 63.7, rumour truth Prompt 70.6, stocks staleness Prompt
## 19.16, knowledge predicates Prompt 63.14, alias links Prompt
## 68.11, diagnosis Prompt 19.4, announcement and report flags
## Prompts 12.31 and 13.11, notes, hotkeys and follow Prompt
## 7.6, trigger and metal knowledge Prompt 39.4, transition
## rules Prompt 21.6, export filters Prompts 28.14 and 70.12,
## fixture route Prompt 6.14, register Prompt 12.17.
##
## Genuine evidence first (DF2014 older-version wiki pages):
## stocks accuracy relies on the bookkeeper, counts carry
## question marks until records are updated and updating takes
## time in an office, so a stale count is real player knowledge
## distinct from the true inventory. Discovering a cavern layer
## or magma sea is a game-changing announcement that pauses,
## zooms and presents a box, and feature discovery is its own
## announcement kind, so discovery is an event that can wrongly
## re-fire. Save Game saves, unloads the fortress and returns to
## the title with no save-and-continue; retiring ends player
## control while most of the fortress remains and may later be
## unretired; abandoning permanently ends the fortress, saves
## the map for later reclaim, dwarves leave and items scatter.
## Agents and vampires assume false identities, a vampire
## migrant hides behind a fake name and true names surface on
## death or exposure, so who has penetrated an alias is
## knowledge separate from the link itself. No classic source
## found pins the stored form of each knowledge state, so every
## fate, keying and migration row below is interim,
## project-chosen, non-classic behind the 1 open row
## VRF-20.13-knowledge-persistence. Owner not yet wired into
## the live save loop. No FULL claim.
##
## Boundary ruling, printed: saving and loading is not an
## in-game event. It advances no clock, delivers no news and
## changes no grade. Recomputing any row from authoritative
## truth, resetting it silently, re-firing an already-fired
## event or back-filling a missing field omnisciently is
## refused by this owner, never done quietly.

const PROMPT_OWNER := "20.13"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.13-knowledge-persistence"
const VRF_IDS: Array[String] = [VRF_ID]

const TRANSITIONS: Array[String] = [
	"save_load", "autosave_crash", "abandon_retire",
	"reclaim_unretire",
]
const STORAGE_KINDS: Array[String] = [
	"stored", "recomputed_from_named_stored_source", "reset",
]
const FATES: Array[String] = [
	"preserved", "preserved_stale_labelled",
	"preserved_aged_labelled", "reset", "cleared_session_only",
]

# One row per knowledge state. knower is the key the state is
# stored under; a row keyed to the world where its owner keys
# it to the knower would be a census defect, so validate()
# refuses world keying outright. fate is the 4-column fate in
# TRANSITIONS order. migration_default is what a save lacking
# the field loads as: never omniscient back-fill.
const ROWS := {
	"revealed_mask": {
		"cited_owner": "2.3", "knower": "player_site",
		"storage": "stored",
		"stored_form": "per-tile revealed bit, never derived from dug state",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "unrevealed",
	},
	"underground_discovery": {
		"cited_owner": "48.5", "knower": "player_site",
		"storage": "stored",
		"stored_form": "discovered feature class set with discovery tick",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "undiscovered",
	},
	"known_sites": {
		"cited_owner": "60.30", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "site ids known per knower with as-of tick",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "unknown",
	},
	"rumoured_sites": {
		"cited_owner": "60.30", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "site ids rumoured per knower, never upgraded by load",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "unknown",
	},
	"known_figures": {
		"cited_owner": "60.30", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "figure ids known per knower with naming form",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "unknown",
	},
	"rumour_grades": {
		"cited_owner": "70.6", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "grade, as-of tick and source channel per rumour",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "no_rumour",
	},
	"per_entity_known_history": {
		"cited_owner": "63.7", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "known event ids per knower and entity",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "unknown",
	},
	"witness_sets": {
		"cited_owner": "63.7", "knower": "witness_entity",
		"storage": "stored",
		"stored_form": "witness ids per incident, as witnessed",
		"fate": ["preserved", "preserved", "preserved", "reset"],
		"migration_default": "no_witnesses",
	},
	"justice_case_state": {
		"cited_owner": "63.7", "knower": "player_site",
		"storage": "stored",
		"stored_form": "open cases with accused, evidence and state",
		"fate": ["preserved", "preserved", "reset", "reset"],
		"migration_default": "no_cases",
	},
	"false_identity_links": {
		"cited_owner": "68.11", "knower": "alias_holder",
		"storage": "stored",
		"stored_form": "alias to true identity link, naming form kept apart",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "alias_name_only",
	},
	"alias_penetration": {
		"cited_owner": "68.11", "knower": "knower_entity",
		"storage": "stored",
		"stored_form": "which knowers have penetrated which alias, and when",
		"fate": ["preserved", "preserved",
			"preserved_aged_labelled", "preserved_stale_labelled"],
		"migration_default": "unpenetrated",
	},
	"bookkeeper_staleness": {
		"cited_owner": "19.16", "knower": "player_site",
		"storage": "stored",
		"stored_form": "last-update tick and stale counts as last counted",
		"fate": ["preserved_stale_labelled",
			"preserved_stale_labelled", "reset", "reset"],
		"migration_default": "stale_unknown_counts",
	},
	"diagnosis_last_examined": {
		"cited_owner": "19.4", "knower": "player_site",
		"storage": "stored",
		"stored_form": "diagnosis and last-examined tick per patient",
		"fate": ["preserved", "preserved", "reset", "reset"],
		"migration_default": "unexamined",
	},
	"already_fired_announcements": {
		"cited_owner": "12.31", "knower": "player_site",
		"storage": "stored",
		"stored_form": "fired announcement event ids, not session memory",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "suppress_refire",
	},
	"already_fired_boxes": {
		"cited_owner": "12.31", "knower": "player_site",
		"storage": "stored",
		"stored_form": "fired feature-discovery box ids",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "suppress_refire",
	},
	"report_flags": {
		"cited_owner": "13.11", "knower": "player_site",
		"storage": "stored",
		"stored_form": "generated report ids and read state",
		"fate": ["preserved", "preserved", "reset", "reset"],
		"migration_default": "no_reports",
	},
	"notes": {
		"cited_owner": "7.6", "knower": "player_site",
		"storage": "stored",
		"stored_form": "player notes with tile anchors",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "no_notes",
	},
	"hotkeys": {
		"cited_owner": "7.6", "knower": "player_site",
		"storage": "stored",
		"stored_form": "hotkey bindings with tile anchors",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "no_hotkeys",
	},
	"follow_state": {
		"cited_owner": "7.6", "knower": "player_session",
		"storage": "reset",
		"stored_form": "session only, cleared on load by printed row",
		"fate": ["cleared_session_only", "cleared_session_only",
			"cleared_session_only", "cleared_session_only"],
		"migration_default": "not_following",
	},
	"trigger_metal_knowledge": {
		"cited_owner": "39.4", "knower": "player_site",
		"storage": "stored",
		"stored_form": "known trigger and metal facts with as-of tick",
		"fate": ["preserved", "preserved", "preserved", "preserved"],
		"migration_default": "unknown",
	},
}

# Pattern state for the staged leg (Prompt 6.14 fixture route
# in the live game; here the same 5 pattern facts round-trip
# through this owner): undiscovered vampire, unbreached
# cavern, stale site rumour, penetrated alias, stale
# bookkeeper count.
const PATTERN_STATES: Array[String] = [
	"undiscovered_vampire", "unbreached_cavern",
	"stale_site_rumour", "penetrated_alias",
	"stale_bookkeeper_count",
]

var entries: Array = []  # {state, knower, entity, grade,
	# as_of_tick, naming_form, value}
var fired: Dictionary = {}  # event id -> tick first fired
var clock_tick: int = 0

static func census() -> Dictionary:
	var stored := 0
	var reset_rows := 0
	var knowers := {}
	var owners := {}
	for state in ROWS:
		var r: Dictionary = ROWS[state]
		if str(r["storage"]) == "stored":
			stored += 1
		elif str(r["storage"]) == "reset":
			reset_rows += 1
		knowers[str(r["knower"])] = true
		owners[str(r["cited_owner"])] = true
	return {
		"rows": ROWS.size(), "stored": stored,
		"reset": reset_rows, "recomputed_from_truth": 0,
		"transitions": TRANSITIONS.size(),
		"fate_cells": ROWS.size() * TRANSITIONS.size(),
		"knowers": knowers.size(), "cited_owners": owners.size(),
		"pattern_states": PATTERN_STATES.size(),
		"vrf_rows": VRF_IDS.size(),
		"boundary_advances_clock": false,
		"boundary_delivers_news": false,
		"boundary_changes_grade": false,
		"omniscient_backfill": false,
		"generic_form": false,
	}

static func row(state: String) -> Dictionary:
	if not ROWS.has(state):
		return {}
	var r: Dictionary = (ROWS[state] as Dictionary).duplicate(true)
	r["state"] = state
	r["interim"] = true
	r["label"] = INTERIM_LABEL
	r["verify"] = VRF_IDS.duplicate()
	var fate: Dictionary = {}
	for i in TRANSITIONS.size():
		fate[TRANSITIONS[i]] = str((r["fate"] as Array)[i])
	r["fate_by_transition"] = fate
	return r

static func validate() -> Array:
	var errs: Array = []
	if ROWS.size() != 20:
		errs.append("row count %d" % ROWS.size())
	for state in ROWS:
		var r: Dictionary = ROWS[state]
		if str(r["knower"]) == "world" or str(r["knower"]).is_empty():
			errs.append("world-keyed row " + state)
		if not STORAGE_KINDS.has(str(r["storage"])):
			errs.append("storage kind " + state)
		if str(r["storage"]) == "recomputed_from_named_stored_source" \
				and not str(r["stored_form"]).contains("from "):
			errs.append("unnamed recompute source " + state)
		var fate: Array = r["fate"]
		if fate.size() != TRANSITIONS.size():
			errs.append("fate columns " + state)
		for f in fate:
			if not FATES.has(str(f)):
				errs.append("fate value %s %s" % [state, str(f)])
		# Save and autosave never reset stored knowledge: a
		# reset there would silently change the knower.
		if str(r["storage"]) == "stored" \
				and (str(fate[0]) == "reset" or str(fate[1]) == "reset"):
			errs.append("save reset " + state)
		if str(r["migration_default"]).is_empty():
			errs.append("migration default " + state)
		if str(r["cited_owner"]).is_empty():
			errs.append("cited owner " + state)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

# Record one knowledge fact. Grade and naming form are the
# knower's, never the truth's: an unpenetrated alias records
# the alias name, a rumour records its grade and channel date.
func record(state: String, knower: String, entity: String,
		grade: String, as_of_tick: int, naming_form: String,
		value: String = "") -> Dictionary:
	if not ROWS.has(state):
		return {"standing": "rejected_unknown_state"}
	if knower.is_empty() or entity.is_empty():
		return {"standing": "rejected_no_knower_or_entity"}
	var e := {
		"state": state, "knower": knower, "entity": entity,
		"grade": grade, "as_of_tick": as_of_tick,
		"naming_form": naming_form, "value": value,
		"stale_labelled": false,
	}
	entries.append(e)
	return e.duplicate(true)

func entry_for(state: String, knower: String,
		entity: String) -> Dictionary:
	for e in entries:
		if str(e["state"]) == state and str(e["knower"]) == knower \
				and str(e["entity"]) == entity:
			return (e as Dictionary).duplicate(true)
	return {}

# Already-fired guard: first call fires, every later call,
# including after save and load, does not. The flag is a
# census state with stored form, not session memory.
func fire_once(event_id: String, tick: int) -> bool:
	if event_id.is_empty() or fired.has(event_id):
		return false
	fired[event_id] = tick
	return true

# The one refused shortcut, named so consumers cannot take it
# silently: deriving knowledge from authoritative truth.
func recompute_from_truth(state: String) -> Dictionary:
	return {
		"standing": "rejected_recompute_from_truth",
		"state": state, "label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}

func save_dict() -> Dictionary:
	return {
		"owner": PROMPT_OWNER, "clock_tick": clock_tick,
		"entries": entries.duplicate(true),
		"fired": fired.duplicate(true),
	}

# Load restores exactly what was saved. The boundary advances
# no clock, delivers no news and changes no grade; a save
# lacking the knowledge fields loads printed defaults, never
# omniscient back-fill.
func load_dict(data: Dictionary) -> Dictionary:
	entries.clear()
	fired.clear()
	if not data.has("entries"):
		return {
			"standing": "loaded_migration_defaults",
			"defaults": migration_defaults(),
			"omniscient_backfill": false,
		}
	clock_tick = int(data.get("clock_tick", 0))
	for e in data.get("entries", []):
		entries.append((e as Dictionary).duplicate(true))
	fired = (data.get("fired", {}) as Dictionary).duplicate(true)
	return {
		"standing": "loaded", "entries": entries.size(),
		"clock_tick": clock_tick,
		"boundary_advances_clock": false,
		"boundary_delivers_news": false,
		"boundary_changes_grade": false,
	}

static func migration_defaults() -> Dictionary:
	var out: Dictionary = {}
	for state in ROWS:
		out[state] = str(ROWS[state]["migration_default"])
	return out

# Apply one transition column. Preserved rows keep grade,
# as-of tick and naming form byte-identical; aged and stale
# rows keep the same facts labelled stale, never refreshed;
# reset rows drop their entries by printed row only.
func apply_transition(transition: String,
		interval_ticks: int = 0) -> Dictionary:
	var idx := TRANSITIONS.find(transition)
	if idx < 0:
		return {"standing": "rejected_unknown_transition"}
	var kept: Array = []
	var dropped := 0
	var labelled := 0
	for e in entries:
		var fate := str((ROWS[str(e["state"])]["fate"] as Array)[idx])
		if fate == "reset" or fate == "cleared_session_only":
			dropped += 1
			continue
		var copy: Dictionary = (e as Dictionary).duplicate(true)
		if fate == "preserved_stale_labelled" \
				or fate == "preserved_aged_labelled":
			copy["stale_labelled"] = true
			labelled += 1
		kept.append(copy)
	entries = kept
	if transition == "abandon_retire" \
			or transition == "reclaim_unretire":
		clock_tick += maxi(interval_ticks, 0)
	return {
		"standing": "applied", "transition": transition,
		"kept": kept.size(), "dropped": dropped,
		"stale_labelled": labelled, "clock_tick": clock_tick,
		"grades_changed": 0, "news_delivered": 0,
	}

# Export entitlement: what a surface may name for this knower.
# Hidden entities and unpenetrated true names never appear,
# before or after a load, so the save file is not a side
# channel around reveal settings.
func visible_naming_forms(knower: String) -> Array:
	var out: Array = []
	for e in entries:
		if str(e["knower"]) != knower:
			continue
		if str(e["grade"]) == "unknown" \
				or str(e["grade"]) == "undiscovered":
			continue
		out.append(str(e["naming_form"]))
	out.sort()
	return out
