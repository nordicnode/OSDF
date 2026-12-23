class_name KnowledgeAidSaveFate
extends RefCounted

## Prompt 20.17 sole owner: knowledge-aid save fate only.
## Which player-authored aids that carry knowledge between
## sessions are saved, reset on load, or derived on load
## from saved state; what loading an older save does to
## knowledge gained or lost since; and why aid state never
## leaks between worlds. Extends Prompt 20.13, whose census
## rows for notes, hotkeys, follow and report flags are
## cited, never restated. Prompt 20.14 is pruned synthetic
## form-layer and was skipped, so its stored, derived and
## session classes are cited only as the classes these rows
## use, never as a live owner. Each aid's surface keeps its
## own rendering rules: notes and routes Prompt 7.1,
## hotkeys Prompt 7.2, notes, hotkeys and follow as cited
## by Prompt 20.13 under Prompt 7.6, announcement and
## report flags Prompts 12.31 and 13.11 as cited there.
## Fixture route Prompt 6.14, register Prompt 12.17. No
## rival knowledge, entitlement or feedback register is
## made; consumers cite this table.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): notes, also called points, are placed on a tile
## with a name, note text and a chosen symbol, are read in
## the points, routes and notes menu, and are required to
## create patrol routes linking points together; hot keys
## are their own menu, 16 slots on F1 to F8 and Shift+F1
## to F8, zooming to a bookmarked map point, with F1 set
## to the starting location on a fresh embark; report
## flags in the upper left mark new combat, hunting and
## sparring reports and reset once the reports screen is
## viewed; announcements are listed in dated order in the
## announcements list and are not reports. No genuine
## source found pins which aids classic stores in the
## save, resets on load or derives, nor older-save
## behaviour, so every fate row below is candidate
## interim, project-chosen and non-classic behind the 1
## open row VRF-20.17-knowledge-aid-persistence. Owner
## not yet wired into the live save loop. No FULL claim.
##
## Fate ruling, printed: aids reset or derive on load
## unless a row prints them saved. Saved, 4 rows: notes,
## hotkeys or points, routes, and unread or read flags,
## because each is player-authored or records what the
## player has already seen, and losing it on load would
## silently change the knower. Reset on load, 2 rows:
## search strings and list selections, session state that
## never enters the save. Derived on load, 1 row:
## recently-seen ordering, recomputed only from stored
## last-seen ticks, so it cannot rank an entity the
## player has never seen.
##
## Older-save ruling, printed: faithful restore. The save
## is the world, so loading an older save restores that
## save's aid and knowledge state exactly, including
## unread flags that were read in a newer save and
## undiscovered states discovered since; loading a newer
## save restores the newer state the same way. No guard
## refuses the resurrection and no state merges across
## the two. Quirk-versus-defect row: this is claimed as
## faithful, not a defect, and the save-scumming surface
## it opens is printed here rather than hidden; a guarded
## form would need quoted genuine evidence before it
## could replace this interim ruling.
##
## Contamination ruling, printed: every saved aid is
## keyed per save, by world and fortress identity inside
## that save's own storage, never in a global or
## per-install store. Loading clears session aids first
## and then installs only the loaded save's aids, so
## nothing merges from the previously loaded world.
## Copying or renaming a save folder outside the game
## copies its aids with it as a separate branch; the copy
## and the source then diverge independently and neither
## writes the other.

const PROMPT_OWNER := "20.17"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.17-knowledge-aid-persistence"
const VRF_IDS: Array[String] = [VRF_ID]

const FATES: Array[String] = ["saved", "reset_on_load",
	"derived_on_load"]
const KEYING := "per_save_world_and_fortress"
const OLDER_SAVE_RULING := "faithful_restore"
const QUIRK_VERDICT := "faithful_not_defect"

# One row per aid in the printed inventory. fate is saved,
# reset_on_load or derived_on_load; stored_form names the
# stored state or the derivation source; surface is where
# the player can observe the difference; guard is what
# stops the row manufacturing knowledge.
const ROWS: Dictionary = {
	"notes": {
		"cited_owner": "7.1",
		"fate": "saved",
		"stored_form": "note id, tile, name, text, symbol and colours per save",
		"surface": "points, routes and notes menu and map symbol",
		"keying": KEYING,
		"older_save": "older save notes restored exactly",
		"guard": "a note names only what the player wrote",
	},
	"hotkeys_points": {
		"cited_owner": "7.2",
		"fate": "saved",
		"stored_form": "16 slots with name, mode and target per save",
		"surface": "hot keys menu and F1 to Shift+F8 zoom or follow",
		"keying": KEYING,
		"older_save": "older save slots restored exactly",
		"guard": "a slot zooms only where the player set it",
	},
	"routes": {
		"cited_owner": "7.1",
		"fate": "saved",
		"stored_form": "route id, name and ordered waypoint note ids per save",
		"surface": "routes menu and patrol orders",
		"keying": KEYING,
		"older_save": "older save routes restored exactly",
		"guard": "waypoints resolve only to notes in the same save",
	},
	"search_strings": {
		"cited_owner": "20.13",
		"fate": "reset_on_load",
		"stored_form": "session only, never enters the save",
		"surface": "search field on the owning list surface",
		"keying": "session_cleared_on_load",
		"older_save": "empty after any load, older or newer",
		"guard": "an empty search confirms nothing undiscovered",
	},
	"list_selections": {
		"cited_owner": "20.13",
		"fate": "reset_on_load",
		"stored_form": "session only, never enters the save",
		"surface": "highlighted row on the owning list surface",
		"keying": "session_cleared_on_load",
		"older_save": "first visible row or none after any load",
		"guard": "selection never lands on a row knowledge hides",
	},
	"recently_seen_ordering": {
		"cited_owner": "20.13",
		"fate": "derived_on_load",
		"stored_form": "derived from stored last-seen tick per entity",
		"surface": "recently-seen ordering on the owning surface",
		"keying": KEYING,
		"older_save": "recomputed from the older save last-seen ticks",
		"guard": "an entity never seen has no tick and is unranked",
	},
	"unread_read_flags": {
		"cited_owner": "12.31",
		"fate": "saved",
		"stored_form": "read or unread per report and announcement id per save",
		"surface": "report flags and announcements list",
		"keying": KEYING,
		"older_save": "flags unread in the older save are unread again",
		"guard": "a flag records only reports already generated",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"cited_owner", "fate", "stored_form", "surface",
	"keying", "older_save", "guard",
]

var saves: Dictionary = {}
var current_save := ""
var session_search := ""
var session_selection := ""
var added_rows: Dictionary = {}


static func row(aid: String) -> Dictionary:
	if not ROWS.has(aid):
		return {}
	var out: Dictionary = (ROWS[aid] as Dictionary) \
		.duplicate(true)
	out["aid"] = aid
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	return out


static func census() -> Dictionary:
	var saved := 0
	var reset := 0
	var derived := 0
	for aid in ROWS.keys():
		match str(ROWS[aid]["fate"]):
			"saved": saved += 1
			"reset_on_load": reset += 1
			"derived_on_load": derived += 1
	return {
		"rows": ROWS.size(),
		"saved": saved,
		"reset_on_load": reset,
		"derived_on_load": derived,
		"older_save_ruling": OLDER_SAVE_RULING,
		"quirk_verdict": QUIRK_VERDICT,
		"keying": KEYING,
		"cross_save_leak": false,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 7:
		problems.append("row count")
	for aid in ROWS.keys():
		var r := row(str(aid))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [aid, field])
		if str(r["fate"]) not in FATES:
			problems.append("%s fate" % aid)
		if str(r["fate"]) == "saved" \
				and str(r["keying"]) != KEYING:
			problems.append("%s keying" % aid)
		if str(r["fate"]) == "derived_on_load" \
				and not str(r["stored_form"]) \
					.contains("from stored"):
			problems.append("%s derivation source" % aid)
	var c := census()
	if int(c["saved"]) != 4 or int(c["reset_on_load"]) != 2 \
			or int(c["derived_on_load"]) != 1:
		problems.append("fate counts")
	# Cited owners pinned, never re-owned: the 20.13 census
	# validates, and hotkeys stay 16 slots under 7.2.
	var census_owner = load(
		"res://scripts/knowledge_persistence_census.gd")
	if not census_owner.validate().is_empty():
		problems.append("cited 20.13 disagrees")
	var hotkeys = load("res://scripts/hotkey_slots.gd")
	if int(hotkeys.SLOT_COUNT) != 16:
		problems.append("cited 7.2 slots disagree")
	return problems


## Store one save with its own aids. Saved aids live inside
## the save record keyed by world and fortress; search and
## selection are refused here because session state never
## enters the save.
func store_save(save_id: String, world_id: String,
		fortress_id: String, tick: int,
		aids: Dictionary) -> Dictionary:
	if aids.has("search_strings") \
			or aids.has("list_selections"):
		return {"standing": "rejected_session_aid_in_save"}
	saves[save_id] = {
		"world_id": world_id,
		"fortress_id": fortress_id,
		"tick": tick,
		"aids": aids.duplicate(true),
	}
	return {"standing": "stored", "save": save_id}


## Load one save: session aids clear first, then only that
## save's aids install. Nothing merges from the previously
## loaded world, and an older or newer save restores its
## own state faithfully, unread flags included.
func load_save(save_id: String) -> Dictionary:
	if not saves.has(save_id):
		return {"standing": "rejected_unknown_save"}
	session_search = ""
	session_selection = ""
	current_save = save_id
	var record: Dictionary = saves[save_id]
	var aids: Dictionary = record["aids"]
	return {
		"standing": "loaded",
		"save": save_id,
		"world_id": str(record["world_id"]),
		"tick": int(record["tick"]),
		"notes": (aids.get("notes", []) as Array).duplicate(true),
		"hotkeys_points": (aids.get("hotkeys_points", [])
			as Array).duplicate(true),
		"routes": (aids.get("routes", []) as Array) \
			.duplicate(true),
		"unread_read_flags": (aids.get("unread_read_flags", {})
			as Dictionary).duplicate(true),
		"recently_seen_ordering": derive_recently_seen(
			aids.get("last_seen_ticks", {})),
		"search_strings": session_search,
		"list_selections": session_selection,
		"merged_from_previous": false,
	}


## Derived ordering: rank only entities with a stored
## last-seen tick, newest first. An entity the player has
## never seen has no tick and cannot be ranked, so the
## derivation manufactures no knowledge.
func derive_recently_seen(last_seen_ticks: Dictionary) -> Array:
	var ids: Array = last_seen_ticks.keys()
	ids.sort_custom(func(a, b):
		return int(last_seen_ticks[a]) \
			> int(last_seen_ticks[b]))
	return ids


## Reset selection lands on the first row the current
## knowledge state shows, or none. A hidden row is never
## selected, however the session selection pointed before.
func reset_selection(visible_rows: Array) -> String:
	session_selection = str(visible_rows[0]) \
		if not visible_rows.is_empty() else ""
	return session_selection


## Copying a save folder outside the game copies its aids
## as a separate branch under the new name. Source and
## copy then diverge independently; neither writes the
## other, and loading the copy installs only its aids.
func copy_save(source_id: String, copy_id: String) -> Dictionary:
	if not saves.has(source_id):
		return {"standing": "rejected_unknown_save"}
	if saves.has(copy_id):
		return {"standing": "rejected_duplicate_save"}
	saves[copy_id] = (saves[source_id] as Dictionary) \
		.duplicate(true)
	return {"standing": "copied", "save": copy_id,
		"source": source_id}


## A later aid adds a row here with the full tuple;
## incomplete tuples, unkeyed saved aids and private fate
## rules are refused by name.
func add_aid_row(aid: String, tuple: Dictionary) -> Dictionary:
	if ROWS.has(aid) or added_rows.has(aid):
		return {"standing": "rejected_duplicate_aid"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field):
			return {"standing": "rejected_incomplete_tuple",
				"missing": field}
	if str(tuple["fate"]) not in FATES:
		return {"standing": "rejected_unknown_fate"}
	if str(tuple["fate"]) == "saved" \
			and str(tuple["keying"]) != KEYING:
		return {"standing": "rejected_unkeyed_saved_aid"}
	added_rows[aid] = tuple.duplicate(true)
	return {"standing": "row_added"}


func private_fate_rule(aid: String) -> Dictionary:
	return {"standing": "rejected_private_fate_rule",
		"aid": aid}
