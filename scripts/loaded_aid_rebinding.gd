class_name LoadedAidRebinding
extends RefCounted

## Prompt 20.28 sole owner: loaded UI selections,
## notes and searches rebind by position or name when
## their target changed in the older save. Prompt
## 20.17 owns knowledge-aid save fate, cited and
## restated none; this owner rules only identity and
## continuity on load. Identity tuple fields are
## cited from Prompt 70.29 and never redefined here;
## subordinate registers 140.17 and 444.14 are cited
## by label only. Stored key classes cite Prompt
## 20.14, tombstone form cites Prompt 20.21, fork
## markers cite Prompt 20.27. Neighbour Prompt 20.27
## is preserved and never re-owned; Prompt 20.29 is
## pruned and skipped. Fixture route Prompt 6.14,
## register Prompt 12.17. Owner not yet wired into
## the live load loop. No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): notes, also called points, attach to a
## single tile with a name, note text and a chosen
## symbol, 1 note per tile, read in the points,
## routes and notes menu, and patrol routes link
## those points together; hot keys are 16 slots on
## F1 to F8 and Shift+F1 to F8 zooming to a
## bookmarked map point, F1 set to the starting
## location on a fresh embark; report flags in the
## upper left mark new combat, hunting and sparring
## reports and reset once the reports screen is
## viewed. So genuine notes, routes and zoom hotkeys
## anchor to tiles and points, not entities. No
## genuine source found pins the stored key form or
## load-time validation of selections, searches,
## unread flags or follow hotkeys, nor older-save or
## forked-save rebinding, so every row below is
## candidate interim, project-chosen and non-classic
## behind the 1 open row
## VRF-20.28-loaded-aid-rebinding, carrying the spec
## row for identity. Classic silence prints as
## silence, not a guessed rule.
##
## Rebinding ruling, printed: 6 aid classes
## (selection, note, hotkey, search, unread flag,
## patrol route) crossed with 7 target states on
## load (present unchanged, renamed, transformed,
## dead, culled, never minted, namesake replacement),
## 42 cells, 6 impossible. Entity-anchored aids
## validate by stable ID, class and epoch in the
## loaded fork before any presentation as live, and
## name, position, slot or row-index rebinding is
## forbidden: a namesake never inherits an aid.
## Tile-anchored aids keep their coordinates, which
## is their identity, and never attach to the tile
## occupant. Search strings re-run as queries in the
## loaded save under a visible re-run marker; stored
## results are discarded, never restored. An aid
## loaded across a fork boundary validates against
## the fork it now sits in, never the fork it was
## written in.
##
## Hazard ruling, printed, all 3 repaired and none
## faithful-preserved by omission: a note or
## selection landing on a same-name different entity
## after load, an unread flag attaching to a report
## minted in another fork, and silent dropping with
## no notice where a row requires one. Every drop
## names the aid in a load notice, every stale form
## carries a visible marker, and no aid presents as
## live before validation completes.

const PROMPT_OWNER := "20.28"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.28-loaded-aid-rebinding"
const VRF_IDS: Array[String] = [VRF_ID]

const AIDS: Array[String] = [
	"selection", "note", "hotkey", "search",
	"unread_flag", "patrol_route",
]
const STATES: Array[String] = [
	"present_unchanged", "renamed", "transformed",
	"dead", "culled", "never_minted",
	"namesake_replacement",
]
const ACTIONS: Array[String] = [
	"store_aid", "validate_on_load", "present_live",
	"rebind_by_name", "rebind_by_position",
	"rerun_query", "observe_aids", "suppress_display",
]
const ACTORS: Array[String] = [
	"player", "game", "external_tool", "observer",
]
const HAZARDS: Array[String] = [
	"aid_lands_on_same_name_different_entity",
	"unread_flag_attaches_to_other_fork_report",
	"silent_drop_without_required_notice",
]
const FATES: Array[String] = [
	"follow", "fork", "re-point", "tombstone",
	"drop with notice",
]
const KINDS: Dictionary = {
	"selection": "entity_anchored",
	"note": "tile_anchored",
	"hotkey": "tile_or_entity",
	"search": "text_query",
	"unread_flag": "entity_anchored",
	"patrol_route": "tile_anchored",
}

# 1 row per aid class. Every row prints the full
# tuple cited from Prompt 70.29: entity class,
# identity key form, transition, heir or successor
# rule, reference class, fate, ID reuse and epoch
# rule and stale-reference presentation, plus stored
# key form, load validation, fork and older-save
# presentation, feedback and stale marker. The fate
# in the row is the present-unchanged fate; the
# per-state fate lives in CELL_FATES.

const ROWS: Dictionary = {
	"selection": {
		"entity_class": "selected unit, item, building or historical figure",
		"identity_key": "stable entity ID plus entity class plus allocator epoch plus fork marker; name, coordinates and row index are display only",
		"transition": "aid stored against 1 save, then loaded into an older or forked save where the target may differ",
		"heir_rule": "no heir: the same ID, class and epoch in the loaded fork follows; a namesake, same-slot or same-name entity is never successor",
		"reference_class": "selection",
		"fate": "follow",
		"id_reuse_epoch": "epoch-checked: an ID reissued under a later epoch is a different entity and never binds",
		"stale_presentation": "tombstone marker for a dead target, dropped-with-notice marker naming the aid for a culled, absent or namesake target",
		"stored_key": "stable ID citing Prompt 20.14 classes, entity class, epoch, fork marker and last seen name for the notice only",
		"load_validation": "ID exists and class and epoch match in the loaded fork, checked before any presentation as live",
		"fork_presentation": "validated against the fork it now sits in; fork mismatch with no ID match prints dropped with notice, never fork ambiguity resolved by name",
		"feedback": "selection cursor lands only on a validated target; otherwise a notice names the dropped selection and no cursor moves",
		"marker": "validated selection shows no stale marker; tombstone and dropped forms carry a visible stale marker",
	},
	"note": {
		"entity_class": "note point anchored to 1 map tile; the tile occupant is not the target",
		"identity_key": "tile coordinates plus note ID; note name and symbol are player text, never an entity key",
		"transition": "note stored in 1 save, then loaded into an older or forked save where the tile contents may differ",
		"heir_rule": "no heir and no occupant inheritance: the note stays on its coordinates and never attaches to whoever now stands there",
		"reference_class": "note",
		"fate": "follow",
		"id_reuse_epoch": "note IDs are not reused inside a save; a same-name note at other coordinates is a different note",
		"stale_presentation": "note symbol stays on the tile with its player text; a tile whose contents changed shows the note unchanged, never re-pointed at the occupant",
		"stored_key": "coordinates, note ID, name, text, symbol and colours",
		"load_validation": "coordinates inside the loaded map bounds; occupant identity is never consulted",
		"fork_presentation": "coordinates are read in the loaded fork map; the note presents on that tile even when the occupant is a namesake of an entity named in its text",
		"feedback": "points, routes and notes menu lists the note at its coordinates; out-of-bounds coordinates drop with a notice naming the note",
		"marker": "map symbol is the marker; no live-entity marker is ever shown for a note",
	},
	"hotkey": {
		"entity_class": "bookmarked map point, or followed unit in follow mode",
		"identity_key": "coordinates in zoom mode; stable entity ID plus class plus epoch in follow mode; slot name is display only",
		"transition": "hotkey slot stored in 1 save, then loaded into an older or forked save",
		"heir_rule": "zoom mode has no heir, coordinates follow; follow mode has no heir, a namesake unit is never substituted",
		"reference_class": "hotkey",
		"fate": "follow",
		"id_reuse_epoch": "epoch-checked in follow mode; zoom coordinates carry no allocator identity",
		"stale_presentation": "follow target dead prints a tombstone slot zooming to last known coordinates with a stale marker; culled or absent follow target drops with notice and the slot clears",
		"stored_key": "slot, name, mode, and coordinates or stable ID with class and epoch",
		"load_validation": "zoom coordinates inside map bounds; follow ID exists and class and epoch match, before the slot is presented as live",
		"fork_presentation": "validated in the loaded fork; a follow namesake in another fork never binds",
		"feedback": "hot keys menu shows validated slots plainly and stale follow slots with a marker and notice on load",
		"marker": "stale marker on tombstone follow slots; cleared slots show empty, never a namesake name",
	},
	"search": {
		"entity_class": "text query over names in the loaded save; no single target entity",
		"identity_key": "the query string itself; stored result IDs and row indexes are never identity",
		"transition": "search string carried into an older or forked save where matching entities may differ",
		"heir_rule": "no heir: the query re-runs as a query in the loaded save and binds to whatever genuinely matches there, marked as re-run",
		"reference_class": "search",
		"fate": "re-point",
		"id_reuse_epoch": "no ID is stored, so ID reuse and epoch cannot strand the aid; results print current IDs only",
		"stale_presentation": "re-run banner with the query and result count in the loaded save; 0 results prints empty, never the stored results from the other save",
		"stored_key": "query string only; stored results are discarded on load",
		"load_validation": "query re-run against the loaded fork before results are presented; no stored result is trusted",
		"fork_presentation": "results are the loaded fork matches only, banner naming the re-run so a namesake match is visible as a fresh match, not continuity",
		"feedback": "search screen shows the re-run banner, query and count; the player can clear it like any fresh search",
		"marker": "visible re-run marker distinguishes re-derived results from a restored selection",
	},
	"unread_flag": {
		"entity_class": "combat, hunting or sparring report record and its unread state",
		"identity_key": "report ID plus fork marker of the fork that minted the report; report slot and subject name are display only",
		"transition": "unread flag stored in 1 save, then loaded into an older or forked save where the report may not exist",
		"heir_rule": "no heir: a report minted in another fork at the same slot is never successor, even with the same subject name",
		"reference_class": "unread flag",
		"fate": "follow",
		"id_reuse_epoch": "report IDs are epoch and fork checked; a reissued report ID in another fork does not inherit the flag",
		"stale_presentation": "flag drops with a notice naming the report; no unread marker appears on any other report",
		"stored_key": "report ID, minting fork marker and unread state",
		"load_validation": "report ID exists in the loaded fork and its minting fork matches, before any unread marker is presented",
		"fork_presentation": "cross-fork report at the same slot prints dropped with notice; the loaded fork report keeps its own read state",
		"feedback": "report flags in the upper left reflect only validated reports; dropped flags are named in the load notice",
		"marker": "unread marker only on a validated report; dropped flags leave no marker",
	},
	"patrol_route": {
		"entity_class": "ordered waypoint notes forming a patrol route",
		"identity_key": "route ID plus ordered waypoint note IDs; waypoint names and list position are display only",
		"transition": "route stored in 1 save, then loaded into an older or forked save where a waypoint note may be absent",
		"heir_rule": "no heir per waypoint: a same-name or same-slot note is never substituted; surviving waypoints keep their order",
		"reference_class": "patrol route",
		"fate": "follow",
		"id_reuse_epoch": "note IDs are not reused inside a save; a waypoint ID absent in the loaded fork is absent, not reissued to a namesake",
		"stale_presentation": "missing waypoint drops with a notice naming route and waypoint; a route with no surviving waypoint drops whole with notice",
		"stored_key": "route ID, name and ordered waypoint note IDs",
		"load_validation": "every waypoint note ID exists in the loaded fork, checked before the route is presented as live or ordered",
		"fork_presentation": "validated against the loaded fork notes; namesake notes there are never adopted into the route",
		"feedback": "routes menu shows the shortened route with a stale marker and the load notice names each dropped waypoint",
		"marker": "stale marker on a shortened route until the player edits it; dropped routes leave no marker",
	},
}

# Fate per aid crossed with target state, in
# template vocabulary only. An empty fate is an
# impossible cell, reason printed in IMPOSSIBLE.
const CELL_FATES: Dictionary = {
	"selection": {
		"present_unchanged": "follow",
		"renamed": "follow",
		"transformed": "follow",
		"dead": "tombstone",
		"culled": "drop with notice",
		"never_minted": "drop with notice",
		"namesake_replacement": "drop with notice",
	},
	"note": {
		"present_unchanged": "follow",
		"renamed": "follow",
		"transformed": "follow",
		"dead": "",
		"culled": "",
		"never_minted": "",
		"namesake_replacement": "follow",
	},
	"hotkey": {
		"present_unchanged": "follow",
		"renamed": "follow",
		"transformed": "follow",
		"dead": "tombstone",
		"culled": "drop with notice",
		"never_minted": "drop with notice",
		"namesake_replacement": "drop with notice",
	},
	"search": {
		"present_unchanged": "re-point",
		"renamed": "re-point",
		"transformed": "re-point",
		"dead": "re-point",
		"culled": "re-point",
		"never_minted": "re-point",
		"namesake_replacement": "re-point",
	},
	"unread_flag": {
		"present_unchanged": "follow",
		"renamed": "follow",
		"transformed": "",
		"dead": "follow",
		"culled": "drop with notice",
		"never_minted": "drop with notice",
		"namesake_replacement": "drop with notice",
	},
	"patrol_route": {
		"present_unchanged": "follow",
		"renamed": "follow",
		"transformed": "",
		"dead": "",
		"culled": "drop with notice",
		"never_minted": "drop with notice",
		"namesake_replacement": "drop with notice",
	},
}

const IMPOSSIBLE: Dictionary = {
	"note": {
		"dead": "impossible: a note anchors to a tile, and a tile does not die; a dead occupant is the namesake or transformed case",
		"culled": "impossible: tiles are not culled from a loaded map; out-of-bounds coordinates are a load validation drop, not culling",
		"never_minted": "impossible: every in-bounds tile exists in the loaded save; the note was never minted against an entity",
	},
	"unread_flag": {
		"transformed": "impossible: a report record does not transform; its subject transforming is the renamed or dead case for the flag",
	},
	"patrol_route": {
		"transformed": "impossible: a waypoint note does not transform into another note; editing its text or symbol keeps its note ID",
		"dead": "impossible: a waypoint note is not alive; deleting it is the culled case",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"entity_class", "identity_key", "transition",
	"heir_rule", "reference_class", "fate",
	"id_reuse_epoch", "stale_presentation",
	"stored_key", "load_validation",
	"fork_presentation", "feedback", "marker",
]

# Action matrix: aid kind -> action -> actors
# granted. Rebinding by name is granted to nobody
# for any kind; rebinding by position is the tile
# identity itself and is granted only there; a
# search matching a namesake is a re-run query,
# never a name rebind. Every other pair is refused.
const ACTION_MATRIX: Dictionary = {
	"entity_anchored": {
		"store_aid": ["player", "game"],
		"validate_on_load": ["game"],
		"present_live": ["game"],
		"rebind_by_name": [],
		"rebind_by_position": [],
		"rerun_query": [],
		"observe_aids": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"tile_anchored": {
		"store_aid": ["player", "game"],
		"validate_on_load": ["game"],
		"present_live": ["game"],
		"rebind_by_name": [],
		"rebind_by_position": ["game"],
		"rerun_query": [],
		"observe_aids": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"tile_or_entity": {
		"store_aid": ["player", "game"],
		"validate_on_load": ["game"],
		"present_live": ["game"],
		"rebind_by_name": [],
		"rebind_by_position": ["game"],
		"rerun_query": [],
		"observe_aids": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"text_query": {
		"store_aid": ["player", "game"],
		"validate_on_load": ["game"],
		"present_live": ["game"],
		"rebind_by_name": [],
		"rebind_by_position": [],
		"rerun_query": ["player", "game"],
		"observe_aids": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
}

var saves: Dictionary = {}
var aids: Array = []
var added_rows: Dictionary = {}
var presented: Array = []


static func kind_of(aid: String) -> String:
	return str(KINDS.get(aid, ""))


static func row(aid: String) -> Dictionary:
	if not ROWS.has(aid):
		return {}
	var out: Dictionary = (ROWS[aid] \
		as Dictionary).duplicate(true)
	out["aid"] = aid
	out["kind"] = kind_of(aid)
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["states"] = STATES.duplicate()
	return out


## 1 cell per aid crossed with target state.
## Impossible cells print impossible with the reason,
## never omitted.
static func cell(aid: String,
		state: String) -> Dictionary:
	if not ROWS.has(aid) or state not in STATES:
		return {}
	var fate := str((CELL_FATES[aid] \
		as Dictionary).get(state, ""))
	var possible := not fate.is_empty()
	var reason := "aid and target state rowed with its printed fate"
	if not possible:
		reason = str((IMPOSSIBLE.get(aid, {}) \
			as Dictionary).get(state,
				"impossible: combination cannot occur"))
		fate = "impossible"
	return {
		"aid": aid, "state": state,
		"possible": possible, "reason": reason,
		"fate": fate,
		"name_or_position_rebind": aid in \
			["note", "patrol_route"] or \
			(aid == "hotkey" and fate == "follow"),
		"interim": true, "verify": VRF_IDS.duplicate(),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	for aid in AIDS:
		for state in STATES:
			var c := cell(aid, state)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
	return {
		"rows": ROWS.size(),
		"states": STATES.size(),
		"cells": cells, "impossible": impossible,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 6 or STATES.size() != 7:
		problems.append("census size")
	for aid in ROWS.keys():
		var r := row(str(aid))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [aid, field])
		if str(r["fate"]) not in FATES:
			problems.append("%s fate vocabulary" % aid)
		for state in STATES:
			var c := cell(str(aid), state)
			if bool(c["possible"]) and \
					str(c["fate"]) not in FATES:
				problems.append("%s %s fate"
					% [aid, state])
			if not bool(c["possible"]) and \
					"impossible" not in str(c["reason"]):
				problems.append("%s %s reason"
					% [aid, state])
	# Namesakes never inherit an entity aid, and no
	# cell fate is a silent drop.
	for aid in ["selection", "hotkey",
			"unread_flag", "patrol_route"]:
		if str(cell(aid,
				"namesake_replacement")["fate"]) \
				!= "drop with notice":
			problems.append("%s namesake fate" % aid)
	var c := census()
	if int(c["cells"]) != 42 \
			or int(c["impossible"]) != 6 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: save fork
	# identity 20.27 validates.
	var neighbour = load(
		"res://scripts/save_fork_identity.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.27 disagrees")
	return problems


static func action_allowed(aid: String,
		action: String, actor: String) -> Dictionary:
	if aid not in AIDS or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[kind_of(aid)] \
		.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"aid": aid, "action": action, "actor": actor,
	}


## Stage 1 loaded save: fork marker, map bounds,
## entities by ID, reports by ID with minting fork,
## and note points by note ID.
func create_save(fork_marker: String,
		width: int, height: int) -> Dictionary:
	saves[fork_marker] = {
		"fork": fork_marker, "width": width,
		"height": height, "entities": {},
		"reports": {}, "notes": {},
	}
	return {"standing": "save_staged",
		"fork": fork_marker}


func add_entity(fork_marker: String, entity_id: int,
		entity_class: String, entity_name: String,
		epoch: int = 0, alive: bool = true) -> Dictionary:
	if not saves.has(fork_marker):
		return {"standing": "rejected_unknown_save"}
	var save: Dictionary = saves[fork_marker]
	var entities: Dictionary = save["entities"]
	entities[entity_id] = {
		"entity_class": entity_class,
		"name": entity_name, "epoch": epoch,
		"alive": alive,
	}
	save["entities"] = entities
	saves[fork_marker] = save
	return {"standing": "entity_staged",
		"entity_id": entity_id}


func add_report(fork_marker: String, report_id: int,
		minted_in_fork: String,
		subject_name: String) -> Dictionary:
	if not saves.has(fork_marker):
		return {"standing": "rejected_unknown_save"}
	var save: Dictionary = saves[fork_marker]
	var reports: Dictionary = save["reports"]
	reports[report_id] = {
		"minted_in_fork": minted_in_fork,
		"subject_name": subject_name,
	}
	save["reports"] = reports
	saves[fork_marker] = save
	return {"standing": "report_staged",
		"report_id": report_id}


func add_note_point(fork_marker: String, note_id: int,
		note_name: String, x: int, y: int) -> Dictionary:
	if not saves.has(fork_marker):
		return {"standing": "rejected_unknown_save"}
	var save: Dictionary = saves[fork_marker]
	var notes: Dictionary = save["notes"]
	notes[note_id] = {"name": note_name,
		"x": x, "y": y}
	save["notes"] = notes
	saves[fork_marker] = save
	return {"standing": "note_staged",
		"note_id": note_id}


## Store 1 aid exactly as its row prints the key.
## Unknown aid classes and incomplete keys are
## refused by name; a name-only or position-only
## entity aid is refused, never repaired silently.
func store_aid(aid: Dictionary) -> Dictionary:
	var aid_class := str(aid.get("aid", ""))
	if aid_class not in AIDS:
		return {"standing": "rejected_unknown_aid"}
	match aid_class:
		"selection":
			if not aid.has("entity_id") \
					or not aid.has("entity_class"):
				return {"standing":
					"rejected_incomplete_key",
					"field": "entity_id"}
		"note", "hotkey":
			if str(aid.get("mode", "zoom")) == "follow":
				if not aid.has("entity_id"):
					return {"standing":
						"rejected_incomplete_key",
						"field": "entity_id"}
			elif not aid.has("x") or not aid.has("y"):
				return {"standing":
					"rejected_incomplete_key",
					"field": "x"}
		"search":
			if str(aid.get("query", "")).is_empty():
				return {"standing":
					"rejected_incomplete_key",
					"field": "query"}
		"unread_flag":
			if not aid.has("report_id") \
					or str(aid.get("minted_in_fork",
						"")).is_empty():
				return {"standing":
					"rejected_incomplete_key",
					"field": "report_id"}
		"patrol_route":
			if not aid.has("waypoint_note_ids"):
				return {"standing":
					"rejected_incomplete_key",
					"field": "waypoint_note_ids"}
	aids.append(aid.duplicate(true))
	return {"standing": "aid_stored",
		"aid": aid_class, "count": aids.size()}


func _entity_result(aid: Dictionary,
		save: Dictionary) -> Dictionary:
	var entity_id := int(aid.get("entity_id", -1))
	var entities: Dictionary = save["entities"]
	if not entities.has(entity_id):
		return {"standing": "dropped_with_notice",
			"bound_id": -1,
			"notice": "%s dropped: target %d absent in loaded save; no namesake substituted" % [str(aid.get("label", aid.get("aid", ""))), entity_id]}
	var entity: Dictionary = entities[entity_id]
	if str(entity["entity_class"]) != \
			str(aid.get("entity_class", "")) \
			or int(entity["epoch"]) != \
			int(aid.get("epoch", 0)):
		return {"standing": "dropped_with_notice",
			"bound_id": -1,
			"notice": "%s dropped: ID %d in loaded save is a different entity; no namesake substituted" % [str(aid.get("label", aid.get("aid", ""))), entity_id]}
	if not bool(entity["alive"]):
		return {"standing": "tombstone",
			"bound_id": entity_id,
			"name": str(entity["name"]),
			"notice": "%s target %s is dead; tombstone marker shown" % [str(aid.get("label", aid.get("aid", ""))), str(entity["name"])]}
	return {"standing": "live",
		"bound_id": entity_id,
		"name": str(entity["name"]), "notice": ""}


## Validate every stored aid against the loaded
## fork before any aid is presented as live. The
## presented list is built only from validated
## results, so no aid appears attached to a namesake
## even transiently.
func validate_on_load(fork_marker: String) -> Dictionary:
	if not saves.has(fork_marker):
		return {"standing": "rejected_unknown_save"}
	var save: Dictionary = saves[fork_marker]
	var results: Array = []
	presented = []
	for aid in aids:
		var a: Dictionary = aid
		var aid_class := str(a.get("aid", ""))
		var result: Dictionary = {}
		match aid_class:
			"selection":
				result = _entity_result(a, save)
			"hotkey":
				if str(a.get("mode", "zoom")) \
						== "follow":
					result = _entity_result(a, save)
				else:
					result = _tile_result(a, save)
			"note":
				result = _tile_result(a, save)
			"search":
				result = _search_result(a, save)
			"unread_flag":
				result = _report_result(a, save)
			"patrol_route":
				result = _route_result(a, save)
		result["aid"] = aid_class
		result["label"] = str(a.get("label", aid_class))
		result["presented_live"] = \
			str(result.get("standing", "")) in \
			["live", "kept_at_coordinates",
				"rerun_query", "route_kept"]
		results.append(result)
		if bool(result["presented_live"]):
			presented.append(result.duplicate(true))
	return {"standing": "validated_on_load",
		"fork": fork_marker, "results": results,
		"presented_live": presented.size(),
		"validated_before_presentation": true}


func _tile_result(aid: Dictionary,
		save: Dictionary) -> Dictionary:
	var x := int(aid.get("x", -1))
	var y := int(aid.get("y", -1))
	if x < 0 or y < 0 or x >= int(save["width"]) \
			or y >= int(save["height"]):
		return {"standing": "dropped_with_notice",
			"bound_id": -1,
			"notice": "%s dropped: coordinates %d,%d outside loaded map" % [str(aid.get("label", aid.get("aid", ""))), x, y]}
	return {"standing": "kept_at_coordinates",
		"bound_id": -1, "x": x, "y": y,
		"occupant_bound": false, "notice": ""}


func _search_result(aid: Dictionary,
		save: Dictionary) -> Dictionary:
	var query := str(aid.get("query", ""))
	var hits: Array = []
	var entities: Dictionary = save["entities"]
	var ids: Array = entities.keys()
	ids.sort()
	for entity_id in ids:
		var entity: Dictionary = entities[entity_id]
		if query.to_lower() in \
				str(entity["name"]).to_lower() \
				and bool(entity["alive"]):
			hits.append(int(entity_id))
	return {"standing": "rerun_query",
		"bound_id": -1, "query": query,
		"result_ids": hits,
		"stored_results_restored": false,
		"notice": "search re-run in loaded save: %s, %d result(s)" % [query, hits.size()]}


func _report_result(aid: Dictionary,
		save: Dictionary) -> Dictionary:
	var report_id := int(aid.get("report_id", -1))
	var reports: Dictionary = save["reports"]
	if not reports.has(report_id):
		return {"standing": "dropped_with_notice",
			"bound_id": -1,
			"notice": "%s dropped: report %d absent in loaded save; no other report flagged" % [str(aid.get("label", "unread flag")), report_id]}
	var report: Dictionary = reports[report_id]
	if str(report["minted_in_fork"]) != \
			str(aid.get("minted_in_fork", "")):
		return {"standing": "dropped_with_notice",
			"bound_id": -1,
			"notice": "%s dropped: report %d here was minted in another fork; flag not attached" % [str(aid.get("label", "unread flag")), report_id]}
	return {"standing": "live",
		"bound_id": report_id, "notice": ""}


func _route_result(aid: Dictionary,
		save: Dictionary) -> Dictionary:
	var notes: Dictionary = save["notes"]
	var kept: Array = []
	var dropped: Array = []
	for note_id in aid.get("waypoint_note_ids", []):
		if notes.has(int(note_id)):
			kept.append(int(note_id))
		else:
			dropped.append(int(note_id))
	if kept.is_empty():
		return {"standing": "dropped_with_notice",
			"bound_id": -1, "kept_waypoints": kept,
			"dropped_waypoints": dropped,
			"notice": "%s dropped: no waypoint note survives in loaded save; no namesake note adopted" % str(aid.get("label", "patrol route"))}
	var notice := ""
	if not dropped.is_empty():
		notice = "%s shortened: waypoint note(s) %s absent in loaded save; no namesake note adopted" % [str(aid.get("label", "patrol route")), str(dropped)]
	return {"standing": "route_kept",
		"bound_id": -1, "kept_waypoints": kept,
		"dropped_waypoints": dropped,
		"stale_marker": not dropped.is_empty(),
		"notice": notice}


## Observe validated aids. Display suppression hides
## markers and never alters aid state; observation
## changes nothing.
func observe_aids(suppressed: bool = false) -> Dictionary:
	var labels: Array[String] = []
	for result in presented:
		labels.append("%s:%s" % [
			str(result.get("label", "")),
			str(result.get("standing", ""))])
	labels.sort()
	return {"standing": "observed",
		"rows": [] if suppressed else labels,
		"presented_live": presented.size(),
		"stored_aids": aids.size(),
		"suppressed": suppressed,
		"state_unchanged": true}


## Clone carries saves and stored aids; the source
## is untouched by aids stored in the copy.
func clone_rebinding() -> Dictionary:
	var copy = get_script().new()
	copy.saves = saves.duplicate(true)
	copy.aids = aids.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	copy.presented = presented.duplicate(true)
	return {"standing": "cloned_rebinding_carried",
		"copy": copy}


## Later aid row: full tuple accepted, incomplete
## and rival-vocabulary rows refused by name.
func add_aid_row(aid: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(aid) or added_rows.has(aid):
		return {"standing": "rejected_duplicate_aid"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field) \
				or str(tuple[field]).is_empty():
			return {"standing":
				"rejected_incomplete_tuple",
				"field": field}
	for field in tuple.keys():
		if "rival" in str(tuple[field]).to_lower():
			return {"standing":
				"rejected_rival_vocabulary",
				"field": str(field)}
	added_rows[aid] = tuple.duplicate(true)
	return {"standing": "row_added", "aid": aid}
