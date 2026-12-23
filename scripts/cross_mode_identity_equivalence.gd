class_name CrossModeIdentityEquivalence
extends RefCounted

## Prompt 20.18 sole owner: cross-mode identity
## equivalence only. Whether fortress, legends,
## adventure, reclaim and world-activation views of 1
## figure, site, item, civilisation, position or
## geographic feature share 1 stable ID or hold
## mode-local IDs with a mapping, and what references
## do when a mode culls or abbreviates the entity.
## Prompt 20.14 is pruned synthetic form-layer and was
## skipped, so its stable-ID and clone or branch rules
## are cited only as the rules these rows use, never as
## a live owner. Prompt 62.90 keeps the persistence
## boundary, Prompt 60.28 keeps retire, abandon and
## reclaim contracts, and Prompt 62.7 will keep
## culled-figure reference integrity, all cited and
## never restated. Fixture route Prompt 6.14, register
## Prompt 12.17. No rival identity, name or reference
## register is made; consumers cite this table and key
## every reference by stable ID, never by name string.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): historical figures are the explicitly
## tracked people whose history the game keeps, and
## that tracking is what keeps fortress, adventurer
## and legends views consistent, so people encountered
## do not vanish when offloaded; everything generated
## on exploring vanishes on leaving a site except what
## relates to historical figures and artifacts. All
## fortress citizens become historical figures as they
## appear and stay tracked if they leave, retire or
## abandon; an adventurer becomes a historical figure
## on entering and is re-initialised from historical
## figure data when the local map offloads. Adventure
## mode can visit previously abandoned or retired
## fortresses and take items created there, and a
## retired fortress still holds its inhabitants from
## the year of retirement. Legends browsing covers
## every historical figure, their relationships, and
## named artifacts. No genuine source found pins 1 ID
## versus mapped mode-local IDs per class, culling
## reference fate, or clone and migration identity, so
## every row below is candidate interim,
## project-chosen and non-classic behind the 1 open
## row VRF-20.18-cross-mode-identity. Owner not yet
## wired into the live mode loop. No FULL claim.
##
## Equivalence ruling, printed: 1 stable ID everywhere
## for all 6 classes, 0 mapped classes. No consumer
## invents a private equivalence, matches by name
## string, or treats a lookalike record as the same
## entity. A future mapped row must print its mapping
## owner here before any consumer uses it. Historical
## text keeps its mint-time name form; live mode views
## read the current name. A rename never changes the
## ID and never rewrites a mint-time citation.
##
## Culling ruling, printed: a culled, abbreviated,
## dead or destroyed entity keeps its own distinct
## tombstone ID. Citations from events, family links,
## artifacts, positions and claims resolve to that
## tombstone, never to 1 shared placeholder and never
## silently to a lookalike. Promotion back to a full
## record reuses the tombstone ID. A same-name
## successor is a new ID and pre-departure references
## never rebind to it.
##
## Branch ruling, printed: save and reload inside 1
## mode preserve identity exactly, migration carries
## IDs exactly, and a failed or partial load never
## re-mints surviving entities. A cloned world forks
## as a distinct branch: numeric IDs carry inside the
## copy, but identity is branch plus class plus ID, so
## references never cross branches by ID or by name
## resemblance.

const PROMPT_OWNER := "20.18"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.18-cross-mode-identity"
const VRF_IDS: Array[String] = [VRF_ID]

const MODES: Array[String] = ["fortress", "legends",
	"adventure", "reclaim", "world_activation"]
const EQUIVALENCES: Array[String] = ["one_id", "mapped_id"]
const CITATION_KINDS: Array[String] = ["event",
	"family_link", "artifact", "position", "claim"]
const ROUND_TRIPS: Array[String] = [
	"abandon_reclaim", "retire_unretire",
	"adventure_entry_retirement", "legends_viewing"]

# 1 row per entity class. Every row prints the full
# fate tuple: rename, merge, split, transform, death
# or destruction and culling, plus abbreviation,
# round trip, clone or branch and migration.
const ROWS: Dictionary = {
	"figure": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the figure ID",
		"round_trip": "survivor resumes ID after retire, adventure and reclaim",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged figure tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "death tombstones the figure ID, never reused",
		"citation": "event and family citations resolve by figure ID",
		"guard": "same-name successor is a new figure ID",
	},
	"site": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the site ID",
		"round_trip": "survivor resumes ID after abandon, reclaim and adventure visit",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged site tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "destruction tombstones the site ID, never reused",
		"citation": "event and claim citations resolve by site ID",
		"guard": "same-name successor is a new site ID",
	},
	"item": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the item ID",
		"round_trip": "survivor resumes ID after retire, adventure taking and reclaim",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged item tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "destruction tombstones the item ID, never reused",
		"citation": "artifact and event citations resolve by item ID",
		"guard": "same-name successor is a new item ID",
	},
	"civilisation": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the civilisation ID",
		"round_trip": "survivor resumes ID across fortress, legends and adventure",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged civilisation tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "collapse tombstones the civilisation ID, never reused",
		"citation": "event and claim citations resolve by civilisation ID",
		"guard": "same-name successor is a new civilisation ID",
	},
	"position": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the position ID",
		"round_trip": "survivor resumes ID across retire, reclaim and legends",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged position tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "abolition tombstones the position ID, never reused",
		"citation": "position and event citations resolve by position ID",
		"guard": "same-name successor is a new position ID",
	},
	"geographic_feature": {
		"equivalence": "one_id",
		"mapping_owner": "none_one_id",
		"culling": "distinct tombstone ID, citations resolve to it, promotion reuses it",
		"abbreviation": "abbreviated view keeps the feature ID",
		"round_trip": "survivor resumes ID across fortress, legends and adventure",
		"clone_branch": "ID carries inside the copy, branch identity forks",
		"migration": "ID carries exactly",
		"rename": "ID unchanged, historical text keeps mint-time name",
		"merge": "primary ID continues, merged feature tombstones distinct",
		"split": "original ID continues, split part takes a new ID",
		"transform": "same ID while identity continues, else tombstone plus new ID",
		"death_destruction": "destruction tombstones the feature ID, never reused",
		"citation": "event and claim citations resolve by feature ID",
		"guard": "same-name successor is a new feature ID",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"equivalence", "mapping_owner", "culling",
	"abbreviation", "round_trip", "clone_branch",
	"migration", "rename", "merge", "split",
	"transform", "death_destruction", "citation",
	"guard",
]

var entities: Dictionary = {}
var added_rows: Dictionary = {}
var allocator: Dictionary = {}


static func row(entity_class: String) -> Dictionary:
	if not ROWS.has(entity_class):
		return {}
	var out: Dictionary = (ROWS[entity_class] as Dictionary) \
		.duplicate(true)
	out["entity_class"] = entity_class
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["modes"] = MODES.duplicate()
	return out


static func census() -> Dictionary:
	var one_id := 0
	var mapped := 0
	for entity_class in ROWS.keys():
		match str(ROWS[entity_class]["equivalence"]):
			"one_id": one_id += 1
			"mapped_id": mapped += 1
	return {
		"rows": ROWS.size(),
		"one_id": one_id,
		"mapped_id": mapped,
		"modes": MODES.size(),
		"citation_kinds": CITATION_KINDS.size(),
		"round_trips": ROUND_TRIPS.size(),
		"name_keyed": false,
		"placeholder_collapse": false,
		"cross_branch": false,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 6:
		problems.append("row count")
	for entity_class in ROWS.keys():
		var r := row(str(entity_class))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [entity_class, field])
		if str(r["equivalence"]) not in EQUIVALENCES:
			problems.append("%s equivalence" % entity_class)
		if str(r["equivalence"]) == "mapped_id" \
				and str(r["mapping_owner"]) \
					== "none_one_id":
			problems.append("%s mapping owner"
				% entity_class)
	var c := census()
	if int(c["one_id"]) != 6 or int(c["mapped_id"]) != 0 \
			or int(c["modes"]) != 5:
		problems.append("equivalence counts")
	# Neighbour preserved, never re-owned: knowledge-aid
	# save fate 20.17 validates.
	var neighbour = load(
		"res://scripts/knowledge_aid_save_fate.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.17 disagrees")
	return problems


func _key(branch: String, entity_class: String,
		entity_id: int) -> String:
	return "%s|%s|%d" % [branch, entity_class, entity_id]


## Register 1 entity under its stable ID in 1 branch.
## IDs are never reused in a branch and class, so a
## tombstoned ID refuses re-registration.
func register(branch: String, entity_class: String,
		entity_id: int, entity_name: String) -> Dictionary:
	if not ROWS.has(entity_class) \
			and not added_rows.has(entity_class):
		return {"standing": "rejected_unknown_class"}
	var key := _key(branch, entity_class, entity_id)
	if entities.has(key):
		return {"standing": "rejected_duplicate_id",
			"state": str(entities[key]["state"])}
	entities[key] = {
		"branch": branch, "entity_class": entity_class,
		"id": entity_id, "name": entity_name,
		"mint_name": entity_name, "state": "live",
	}
	var alloc_key := "%s|%s" % [branch, entity_class]
	allocator[alloc_key] = maxi(
		int(allocator.get(alloc_key, 0)), entity_id)
	return {"standing": "registered", "id": entity_id,
		"branch": branch, "entity_class": entity_class}


## Mint a fresh ID: monotonic per branch and class, so
## a successor never inherits a tombstoned ID.
func mint(branch: String, entity_class: String,
		entity_name: String) -> Dictionary:
	var alloc_key := "%s|%s" % [branch, entity_class]
	var next_id := int(allocator.get(alloc_key, 0)) + 1
	var out := register(branch, entity_class, next_id,
		entity_name)
	out["minted_id"] = next_id
	return out


## 1 mode view of 1 entity: the same ID in every mode.
## Legends historical text keeps the mint-time name;
## live views read the current name.
func view(branch: String, mode: String,
		entity_class: String, entity_id: int) -> Dictionary:
	if mode not in MODES:
		return {"standing": "rejected_unknown_mode"}
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	var e: Dictionary = entities[key]
	return {
		"standing": "resolved", "mode": mode,
		"branch": branch, "entity_class": entity_class,
		"id": entity_id, "state": str(e["state"]),
		"name": str(e["mint_name"]) if mode == "legends" \
			else str(e["name"]),
		"name_form": "mint_time" if mode == "legends" \
			else "live",
		"equivalence": "one_id",
	}


## Citations resolve by stable ID only. A culled or
## dead target resolves to its own distinct tombstone,
## keyed by its ID, never 1 shared placeholder.
func resolve_reference(branch: String,
		citation_kind: String, entity_class: String,
		entity_id: int) -> Dictionary:
	if citation_kind not in CITATION_KINDS:
		return {"standing": "rejected_unknown_citation"}
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	var e: Dictionary = entities[key]
	var state := str(e["state"])
	return {
		"standing": "resolved_tombstone" \
			if state != "live" else "resolved_live",
		"citation_kind": citation_kind,
		"entity_class": entity_class, "id": entity_id,
		"state": state,
		"tombstone_key": key if state != "live" else "",
		"placeholder": false, "retargeted": false,
	}


## Name strings never resolve identity. A lookalike
## with the same name is a different entity.
func resolve_by_name(branch: String,
		entity_class: String, entity_name: String) -> Dictionary:
	return {"standing": "rejected_name_keyed",
		"branch": branch, "entity_class": entity_class,
		"name": entity_name}


func is_same_entity(branch: String, entity_class: String,
		id_a: int, id_b: int) -> bool:
	return id_a == id_b \
		and entities.has(_key(branch, entity_class, id_a))


## Rename: ID unchanged, mint-time name preserved for
## historical text.
func rename(branch: String, entity_class: String,
		entity_id: int, new_name: String) -> Dictionary:
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	entities[key]["name"] = new_name
	return {"standing": "renamed", "id": entity_id,
		"name": new_name,
		"mint_name": str(entities[key]["mint_name"])}


## Cull or abbreviate: the record shrinks, the ID and
## its distinct tombstone stay. Promotion reuses it.
func cull(branch: String, entity_class: String,
		entity_id: int) -> Dictionary:
	return _set_state(branch, entity_class, entity_id,
		"culled", "culled")


func promote(branch: String, entity_class: String,
		entity_id: int) -> Dictionary:
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	if str(entities[key]["state"]) != "culled":
		return {"standing": "rejected_not_culled"}
	return _set_state(branch, entity_class, entity_id,
		"live", "promoted_same_id")


## Death, destruction, collapse or abolition:
## tombstone the ID, never reuse it.
func terminate(branch: String, entity_class: String,
		entity_id: int) -> Dictionary:
	return _set_state(branch, entity_class, entity_id,
		"tombstone", "tombstoned")


func _set_state(branch: String, entity_class: String,
		entity_id: int, state: String,
		standing: String) -> Dictionary:
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	entities[key]["state"] = state
	return {"standing": standing, "id": entity_id,
		"state": state, "tombstone_key": key}


## Merge: primary continues, merged entity tombstones
## distinct and citations to it do not retarget.
func merge(branch: String, entity_class: String,
		primary_id: int, merged_id: int) -> Dictionary:
	if primary_id == merged_id:
		return {"standing": "rejected_self_merge"}
	if not entities.has(_key(branch, entity_class,
			primary_id)):
		return {"standing": "rejected_unknown_entity"}
	var out := terminate(branch, entity_class, merged_id)
	out["primary_id"] = primary_id
	out["retargeted"] = false
	return out


## Split: original continues, the split part mints a
## new ID under its own name.
func split(branch: String, entity_class: String,
		entity_id: int, part_name: String) -> Dictionary:
	if not entities.has(_key(branch, entity_class,
			entity_id)):
		return {"standing": "rejected_unknown_entity"}
	var out := mint(branch, entity_class, part_name)
	out["original_id"] = entity_id
	return out


## Transform: same ID while identity continues; when
## it does not, the old ID tombstones and a new ID
## mints, with no silent rebind between them.
func transform(branch: String, entity_class: String,
		entity_id: int, new_name: String,
		identity_continues: bool) -> Dictionary:
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	if identity_continues:
		entities[key]["name"] = new_name
		return {"standing": "transformed_same_id",
			"id": entity_id, "name": new_name}
	terminate(branch, entity_class, entity_id)
	var out := mint(branch, entity_class, new_name)
	out["standing"] = "transformed_new_id"
	out["old_id"] = entity_id
	out["rebound"] = false
	return out


## Round trip through mode views: a survivor resumes
## its ID at every step. Interval death or destruction
## tombstones it instead, and a same-name successor
## met on return mints a new ID.
func round_trip(branch: String, entity_class: String,
		entity_id: int, modes: Array,
		interval_fate: String) -> Dictionary:
	var key := _key(branch, entity_class, entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_entity"}
	if interval_fate == "died_or_destroyed":
		terminate(branch, entity_class, entity_id)
	elif interval_fate != "survived":
		return {"standing": "rejected_unknown_interval_fate"}
	var views: Array = []
	for mode in modes:
		var v := view(branch, str(mode), entity_class,
			entity_id)
		if str(v["standing"]) != "resolved":
			return v
		views.append(v)
	return {"standing": "round_tripped", "id": entity_id,
		"state": str(entities[key]["state"]),
		"views": views, "lookalike_rebound": false}


## Clone: numeric IDs carry inside the copy, branch
## identity forks, source untouched. References keyed
## to the source branch never resolve in the copy by
## resemblance; the copy resolves only its own branch.
func clone_branch(source: String, copy: String) -> Dictionary:
	var copied := 0
	for key in entities.keys():
		var e: Dictionary = entities[key]
		if str(e["branch"]) != source:
			continue
		var new_key := _key(copy,
			str(e["entity_class"]), int(e["id"]))
		if entities.has(new_key):
			return {"standing": "rejected_branch_exists"}
		var record: Dictionary = e.duplicate(true)
		record["branch"] = copy
		entities[new_key] = record
		var alloc_key := "%s|%s" % [copy,
			str(e["entity_class"])]
		allocator[alloc_key] = maxi(
			int(allocator.get(alloc_key, 0)), int(e["id"]))
		copied += 1
	return {"standing": "cloned_branch_forked",
		"source": source, "copy": copy,
		"entities": copied, "cross_branch": false}


## Migration and save or reload carry IDs exactly. A
## failed or partial load re-mints nothing: survivors
## keep their IDs and tombstones keep theirs.
func migrate(branch: String) -> Dictionary:
	return {"standing": "migrated_ids_carried",
		"branch": branch, "ids": _branch_ids(branch),
		"remapped": false}


func save_reload(branch: String) -> Dictionary:
	return {"standing": "reloaded_ids_preserved",
		"branch": branch, "ids": _branch_ids(branch),
		"reminted": false}


func failed_load(branch: String) -> Dictionary:
	return {"standing": "failed_load_nothing_reminted",
		"branch": branch, "ids": _branch_ids(branch),
		"reminted": false}


func _branch_ids(branch: String) -> Array:
	var ids: Array = []
	for key in entities.keys():
		var e: Dictionary = entities[key]
		if str(e["branch"]) == branch:
			ids.append("%s:%d:%s" % [
				str(e["entity_class"]), int(e["id"]),
				str(e["state"])])
	ids.sort()
	return ids


## A later class adds a row here with the full tuple;
## incomplete tuples, mapped rows with no named
## mapping owner and private equivalence schemes are
## refused by name.
func add_class_row(entity_class: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(entity_class) \
			or added_rows.has(entity_class):
		return {"standing": "rejected_duplicate_class"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field):
			return {"standing": "rejected_incomplete_tuple",
				"missing": field}
	if str(tuple["equivalence"]) not in EQUIVALENCES:
		return {"standing": "rejected_unknown_equivalence"}
	if str(tuple["equivalence"]) == "mapped_id" \
			and str(tuple["mapping_owner"]) \
				in ["", "none_one_id"]:
		return {"standing": "rejected_unowned_mapping"}
	added_rows[entity_class] = tuple.duplicate(true)
	return {"standing": "row_added"}


func private_equivalence(entity_class: String) -> Dictionary:
	return {"standing": "rejected_private_equivalence",
		"entity_class": entity_class}
