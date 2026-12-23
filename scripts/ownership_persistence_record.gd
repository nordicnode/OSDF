class_name OwnershipPersistenceRecord
extends RefCounted

## Prompt 20.22 sole owner: the ownership record
## template for parents 1 to 70. Title, custody,
## claim and dispute record classes across save,
## load, migration and clone. Every other ownership
## entry cites these fields and mints no per-system
## owner fields. Prompt 20.14 and Prompt 20.21 are
## pruned synthetic form-layer and were skipped, so
## their stored, derived and dropped classes and
## tombstone rules are cited only as the classes
## these rows use, never as live owners. Transfer
## commit order follows Prompt 14.36, cited and
## never restated. Fixture route Prompt 6.14,
## register Prompt 12.17. Owner not yet wired into
## the live save loop. No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): clothes are worn and owned by sapient
## creatures, owned clothing cannot be claimed or
## hauled by other dwarves, personal clothing is
## stored in the owner room or cabinet, and clothing
## neither worn nor in the owner quarters reverts to
## unowned after 1 season. Factions lay claims on a
## site or an object, usually an artifact; a mood
## creator claims an artifact for themselves, their
## family as a family heirloom, or gifts it to their
## entity, scholars and priests claim books and holy
## relics, each new owner may lay an additional claim
## and seek it back when it changes hands, and wars
## may be declared over unresolved ownership change.
## A stolen foreign artifact keeps the site entity
## claim on it. Pets are adopted, follow and are fed
## by their owner, the stocks animals screen lists
## the owner name, and if the owner dies the pet
## keeps its name but becomes a stray. Everything on
## the map belongs to the fortress except merchant
## animal and wagon goods, trade depot goods, which
## belong to the caravan until moved out, and items
## worn by non-fortress units. No genuine source
## found pins save, load or migration persistence
## per entity class, migration defaults, orphan
## repair or dispute survival, so every row below is
## candidate interim, project-chosen and non-classic
## behind the 1 open row
## VRF-20.22-ownership-persistence-record, carrying
## the spec row for ownership persistence. Classic
## silence prints as silence, not a guessed rule.
##
## Template ruling, printed: 6 entity classes, 7
## record fields, 42 census cells. Owner kind plus
## identity, possessor, custodian, claimants,
## dispute state and transfer history are stored.
## The rights bundle is derived from stored owner
## kind plus dispute state, never stored as a rival
## truth; a stored bundle that disagrees is repaired
## to the derived bundle with an observable notice.
## No field is dropped whole; transfer history past
## the printed retention is the only dropped part,
## and its loss is stated per class. Owner identity
## and dispute state are never derived from custody
## or possession, and claimants are never rebuilt
## from whoever holds the asset at load.
##
## Migration ruling, printed: a field absent from an
## older save defaults per class to ownerless or
## contested, never silent communal reversion, so
## foreign or personal property cannot become
## fortress property by omission. Orphan owners keep
## a tombstone reference and enter contested dispute;
## a custodian who died in the interval clears to
## none with title unchanged; duplicate claimants
## dedupe; every repair leaves a notice the surface
## can show, so a repaired record is distinguishable
## from 1 that loaded intact.
##
## Hazard ruling, printed, all 4 repaired and none
## faithful-preserved by omission: confiscated goods
## do not revert to a foreign owner on load, estate
## property does not become communal by migration
## default, a released claim does not revive after
## reload because releases are stored, and dispute
## state does not clear at the save boundary.

const PROMPT_OWNER := "20.22"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.22-ownership-persistence-record"
const VRF_IDS: Array[String] = [VRF_ID]

const FIELDS: Array[String] = ["owner", "possessor",
	"custodian", "claimants", "rights_bundle",
	"dispute_state", "transfer_history"]
const FIELD_CLASSES: Dictionary = {
	"owner": "stored",
	"possessor": "stored",
	"custodian": "stored",
	"claimants": "stored",
	"rights_bundle": "derived",
	"dispute_state": "stored",
	"transfer_history": "stored",
}
const OWNER_KINDS: Array[String] = ["person", "family",
	"entity", "fortress", "foreign_entity", "ownerless"]
const DISPUTES: Array[String] = ["none", "contested",
	"contested_orphan", "released", "confiscated"]
const HAZARDS: Array[String] = [
	"confiscated_reverts_on_load",
	"estate_becomes_communal_by_default",
	"released_claim_revives_after_reload",
	"dispute_clears_at_save_boundary",
]

# 1 row per entity class. Every row prints the full
# tuple: owner kinds, possessor, custodian,
# claimants, rights granted and refused, dispute and
# resolution, history retention and dropped loss,
# migration default, orphan repair and surface.
const ROWS: Dictionary = {
	"item": {
		"owner_kinds": "person, fortress, foreign_entity, ownerless",
		"possessor": "carrier, wearer or none, stored apart from owner",
		"custodian": "hauler, container or workshop, custody is not title",
		"claimants": "stored claimant list, released claims stored apart",
		"rights_granted": "owner haul, wear, forbid; fortress forbid, dump, melt when communal",
		"rights_refused": "other dwarves claim or haul owned clothing; melt or sell personal or foreign items",
		"dispute": "contested until claim resolved or released",
		"history_retention": "last_transfer_only",
		"history_loss": "earlier transfers dropped, contested title judged on last transfer plus claimants",
		"migration_default": "ownerless_contested, never communal",
		"orphan_repair": "owner tombstone kept, dispute contested_orphan, notice shown",
		"surface": "look and stocks show owner, custodian and dispute marker after load",
	},
	"animal": {
		"owner_kinds": "person, fortress, foreign_entity, ownerless",
		"possessor": "animal itself roaming, pasture or cage as place not title",
		"custodian": "trainer, pasturer or cage holder, custody is not title",
		"claimants": "stored claimant list, adoption availability is not a claim",
		"rights_granted": "owner follow, feed and retain; fortress assign work animal, slaughter unowned livestock",
		"rights_refused": "slaughter or reassign a pet without a transfer row",
		"dispute": "contested until adoption, release or owner death resolves it",
		"history_retention": "last_transfer_only",
		"history_loss": "earlier owners dropped, current owner and claimants decide title",
		"migration_default": "ownerless, never fortress by omission",
		"orphan_repair": "dead owner makes the animal stray, name kept, notice shown",
		"surface": "stocks animals and unit list show owner name or stray after load",
	},
	"person": {
		"owner_kinds": "entity, fortress, foreign_entity, ownerless",
		"possessor": "the person, custody by a cage or escort is not title",
		"custodian": "prison, hospital or escort holder, custody is not title",
		"claimants": "stored claimant entities, kin claim is not custody",
		"rights_granted": "home entity retain and recall; fortress hold prisoner, assign resident labour by status row",
		"rights_refused": "confiscate carried property by custody alone; sell or destroy a person",
		"dispute": "contested until release, ransom, escape or status change resolves it",
		"history_retention": "last_transfer_only",
		"history_loss": "earlier custody dropped, current status and claimants decide rights",
		"migration_default": "ownerless_contested, never fortress by omission",
		"orphan_repair": "claimant tombstone kept, dispute contested_orphan, notice shown",
		"surface": "unit list and profile show status, custodian and dispute marker after load",
	},
	"building_contents": {
		"owner_kinds": "person, fortress, foreign_entity, ownerless",
		"possessor": "building partition holding the contents, place is not title",
		"custodian": "workshop, room assignee or container holder, custody is not title",
		"claimants": "stored claimant list per partition, fabric and contents apart",
		"rights_granted": "owner remove and retain; fortress deconstruct communal fabric, consume communal inputs",
		"rights_refused": "consume, sell or melt personal or foreign contents by installation alone",
		"dispute": "contested until contents removed, returned or claim released",
		"history_retention": "last_transfer_only",
		"history_loss": "earlier staging dropped, current partition owner decides rights",
		"migration_default": "ownerless_contested, never communal",
		"orphan_repair": "owner tombstone kept per partition, dispute contested_orphan, notice shown",
		"surface": "building view shows fabric owner, contents owner and dispute marker after load",
	},
	"site_territory": {
		"owner_kinds": "entity, foreign_entity, fortress, ownerless",
		"possessor": "occupying entity or garrison, occupation is not title",
		"custodian": "site government or steward, custody is not title",
		"claimants": "stored claimant entities, every laying of claim kept",
		"rights_granted": "owner govern, tax and defend; claimant petition, quest and declare war by dispute row",
		"rights_refused": "insurrection or transfer against a held fortress by claim alone",
		"dispute": "contested until conquest, treaty, abandonment or claim release resolves it",
		"history_retention": "full_history",
		"history_loss": "none dropped, claim history decides contested title",
		"migration_default": "contested, never fortress by omission",
		"orphan_repair": "claimant tombstone kept, dispute contested_orphan, notice shown",
		"surface": "world and legends views show owner, claimants and dispute marker after load",
	},
	"artifact_written_work": {
		"owner_kinds": "person, family, entity, foreign_entity, ownerless",
		"possessor": "holder, displayer or library shelf, possession is not title",
		"custodian": "keeper, scholar, priest or display holder, custody is not title",
		"claimants": "stored claimant list, each new owner may add a claim",
		"rights_granted": "owner retain, gift and display; claimant petition and quest for return",
		"rights_refused": "dump or melt an artifact; theft or trade clearing prior claims by itself",
		"dispute": "contested until return, gift, petition outcome or war resolves it",
		"history_retention": "full_history",
		"history_loss": "none dropped, claim history decides contested title",
		"migration_default": "contested, never fortress by omission",
		"orphan_repair": "claimant tombstone kept, dispute contested_orphan, notice shown",
		"surface": "artifact list and legends show owner, claimants and dispute marker after load",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"owner_kinds", "possessor", "custodian",
	"claimants", "rights_granted", "rights_refused",
	"dispute", "history_retention", "history_loss",
	"migration_default", "orphan_repair", "surface",
]

var records: Dictionary = {}
var added_rows: Dictionary = {}


static func row(entity_class: String) -> Dictionary:
	if not ROWS.has(entity_class):
		return {}
	var out: Dictionary = (ROWS[entity_class] as Dictionary) \
		.duplicate(true)
	out["entity_class"] = entity_class
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["fields"] = FIELDS.duplicate()
	out["field_classes"] = FIELD_CLASSES.duplicate()
	return out


static func census() -> Dictionary:
	var stored := 0
	var derived := 0
	var dropped := 0
	for field in FIELDS:
		match str(FIELD_CLASSES[field]):
			"stored": stored += 1
			"derived": derived += 1
			"dropped": dropped += 1
	var full := 0
	var last := 0
	var communal_defaults := 0
	for entity_class in ROWS.keys():
		match str(ROWS[entity_class]["history_retention"]):
			"full_history": full += 1
			"last_transfer_only": last += 1
		if str(ROWS[entity_class]["migration_default"]) \
				.begins_with("communal"):
			communal_defaults += 1
	return {
		"rows": ROWS.size(),
		"fields": FIELDS.size(),
		"cells": ROWS.size() * FIELDS.size(),
		"stored": stored, "derived": derived,
		"dropped": dropped,
		"full_history": full, "last_transfer": last,
		"communal_defaults": communal_defaults,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 6 or FIELDS.size() != 7:
		problems.append("census size")
	for entity_class in ROWS.keys():
		var r := row(str(entity_class))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [entity_class, field])
		if "never" not in str(r["migration_default"]):
			problems.append("%s migration default"
				% entity_class)
	var c := census()
	if int(c["cells"]) != 42 or int(c["stored"]) != 6 \
			or int(c["derived"]) != 1 \
			or int(c["dropped"]) != 0 \
			or int(c["full_history"]) != 2 \
			or int(c["last_transfer"]) != 4 \
			or int(c["communal_defaults"]) != 0 \
			or int(c["hazards_repaired"]) != 4:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: cross-mode
	# identity equivalence 20.18 validates.
	var neighbour = load(
		"res://scripts/cross_mode_identity_equivalence.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.18 disagrees")
	return problems


func _key(entity_class: String, asset_id: int) -> String:
	return "%s|%d" % [entity_class, asset_id]


## Rights are derived from stored owner kind plus
## dispute state. Contested or confiscated title
## grants no sell, melt or destroy right to anyone.
static func derive_rights(owner_kind: String,
		dispute: String) -> Dictionary:
	var open_dispute := dispute in ["contested",
		"contested_orphan", "confiscated"]
	return {
		"haul": owner_kind != "ownerless",
		"forbid": true,
		"sell": not open_dispute \
			and owner_kind in ["fortress", "person"],
		"melt": not open_dispute \
			and owner_kind == "fortress",
		"destroy": false,
		"retain": owner_kind != "ownerless",
		"source": "owner_kind plus dispute_state",
	}


## Register 1 asset with the full template tuple.
## Private per-system owner fields are refused.
func register_record(entity_class: String,
		asset_id: int, tuple: Dictionary) -> Dictionary:
	if not ROWS.has(entity_class) \
			and not added_rows.has(entity_class):
		return {"standing": "rejected_unknown_class"}
	for extra in tuple.keys():
		if str(extra) not in ["owner_kind", "owner_id",
				"possessor", "custodian", "claimants",
				"released_claimants", "dispute",
				"history"]:
			return {"standing": "rejected_private_field",
				"field": str(extra)}
	if str(tuple.get("owner_kind", "")) not in OWNER_KINDS:
		return {"standing": "rejected_unknown_owner_kind"}
	if str(tuple.get("dispute", "none")) not in DISPUTES:
		return {"standing": "rejected_unknown_dispute"}
	var key := _key(entity_class, asset_id)
	if records.has(key):
		return {"standing": "rejected_duplicate_asset"}
	var record := {
		"entity_class": entity_class, "asset_id": asset_id,
		"owner_kind": str(tuple["owner_kind"]),
		"owner_id": int(tuple.get("owner_id", 0)),
		"possessor": str(tuple.get("possessor", "none")),
		"custodian": str(tuple.get("custodian", "none")),
		"claimants": (tuple.get("claimants", []) as Array) \
			.duplicate(),
		"released_claimants": (tuple.get(
			"released_claimants", []) as Array).duplicate(),
		"dispute": str(tuple.get("dispute", "none")),
		"history": (tuple.get("history", []) as Array) \
			.duplicate(true),
		"repair_notices": [],
	}
	record["rights_bundle"] = derive_rights(
		record["owner_kind"], record["dispute"])
	records[key] = record
	return {"standing": "registered",
		"entity_class": entity_class, "asset_id": asset_id}


func record(entity_class: String,
		asset_id: int) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {}
	return (records[key] as Dictionary).duplicate(true)


## Custody and possession move without touching
## title, claimants or dispute.
func set_custody(entity_class: String, asset_id: int,
		possessor: String, custodian: String) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {"standing": "rejected_unknown_asset"}
	records[key]["possessor"] = possessor
	records[key]["custodian"] = custodian
	return {"standing": "custody_moved_title_kept",
		"owner_kind": str(records[key]["owner_kind"]),
		"owner_id": int(records[key]["owner_id"])}


## A printed transfer moves title at its moment and
## appends history. Claimants and dispute survive
## unless the transfer row resolves them.
func transfer(entity_class: String, asset_id: int,
		to_kind: String, to_id: int, trigger: String,
		moment: int) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {"standing": "rejected_unknown_asset"}
	if to_kind not in OWNER_KINDS:
		return {"standing": "rejected_unknown_owner_kind"}
	var before := "%s:%d" % [records[key]["owner_kind"],
		int(records[key]["owner_id"])]
	records[key]["owner_kind"] = to_kind
	records[key]["owner_id"] = to_id
	(records[key]["history"] as Array).append({
		"from": before, "to": "%s:%d" % [to_kind, to_id],
		"trigger": trigger, "moment": moment})
	records[key]["rights_bundle"] = derive_rights(
		to_kind, str(records[key]["dispute"]))
	return {"standing": "transferred", "from": before,
		"to": "%s:%d" % [to_kind, to_id],
		"trigger": trigger, "moment": moment}


## Claimants are stored. A released claim is stored
## as released, so reload cannot revive it; only a
## new lawful claim event can claim again.
func add_claimant(entity_class: String, asset_id: int,
		claimant: String, via_load: bool) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {"standing": "rejected_unknown_asset"}
	if claimant in records[key]["released_claimants"] \
			and via_load:
		return {"standing": "rejected_released_revival"}
	if claimant in records[key]["claimants"]:
		return {"standing": "already_claimant"}
	(records[key]["claimants"] as Array).append(claimant)
	if claimant in records[key]["released_claimants"]:
		(records[key]["released_claimants"] as Array) \
			.erase(claimant)
	return {"standing": "claim_added"}


func release_claim(entity_class: String, asset_id: int,
		claimant: String) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {"standing": "rejected_unknown_asset"}
	(records[key]["claimants"] as Array).erase(claimant)
	if claimant not in records[key]["released_claimants"]:
		(records[key]["released_claimants"] as Array) \
			.append(claimant)
	if (records[key]["claimants"] as Array).is_empty() \
			and str(records[key]["dispute"]) == "contested":
		records[key]["dispute"] = "none"
		records[key]["rights_bundle"] = derive_rights(
			str(records[key]["owner_kind"]), "none")
	return {"standing": "claim_released_stored"}


func set_dispute(entity_class: String, asset_id: int,
		dispute: String) -> Dictionary:
	var key := _key(entity_class, asset_id)
	if not records.has(key):
		return {"standing": "rejected_unknown_asset"}
	if dispute not in DISPUTES:
		return {"standing": "rejected_unknown_dispute"}
	records[key]["dispute"] = dispute
	records[key]["rights_bundle"] = derive_rights(
		str(records[key]["owner_kind"]), dispute)
	return {"standing": "dispute_set", "dispute": dispute}


## Save snapshot: history trimmed to the printed
## retention, every other stored field exact.
func save_snapshot() -> Dictionary:
	var out := {}
	for key in records.keys():
		var r: Dictionary = (records[key] as Dictionary) \
			.duplicate(true)
		var retention := str(ROWS[r["entity_class"]] \
			["history_retention"]) \
			if ROWS.has(r["entity_class"]) \
			else "last_transfer_only"
		if retention == "last_transfer_only" \
				and (r["history"] as Array).size() > 1:
			r["history"] = [(r["history"] as Array).back()]
		out[key] = r
	return out


## Load snapshot with printed repair: orphan owner
## keeps its tombstone reference and enters contested
## dispute, never communal; a dead custodian clears
## with title kept; duplicate claimants dedupe; a
## stored rights bundle that disagrees with the
## derived bundle is repaired. Every repair notices.
func load_snapshot(snapshot: Dictionary,
		dead_owner_ids: Array,
		dead_custodians: Array) -> Dictionary:
	records = {}
	var notices: Array = []
	for key in snapshot.keys():
		var r: Dictionary = (snapshot[key] as Dictionary) \
			.duplicate(true)
		if int(r["owner_id"]) in dead_owner_ids \
				and str(r["owner_kind"]) != "ownerless":
			if str(r["entity_class"]) == "animal":
				r["owner_kind"] = "ownerless"
				r["owner_id"] = 0
				notices.append("%s owner dead, stray" % key)
			else:
				r["dispute"] = "contested_orphan"
				notices.append(
					"%s orphan owner tombstone kept" % key)
		if str(r["custodian"]) in dead_custodians:
			r["custodian"] = "none"
			notices.append("%s custodian cleared" % key)
		var deduped: Array = []
		for claimant in r["claimants"]:
			if claimant not in deduped \
					and claimant not in \
						r["released_claimants"]:
				deduped.append(claimant)
		if deduped.size() != (r["claimants"] as Array).size():
			notices.append("%s claimants deduped" % key)
		r["claimants"] = deduped
		var derived := derive_rights(
			str(r["owner_kind"]), str(r["dispute"]))
		if r.get("rights_bundle", {}) != derived:
			notices.append("%s rights repaired" % key)
		r["rights_bundle"] = derived
		r["repair_notices"] = notices.filter(
			func(n): return str(n).begins_with(str(key)))
		records[key] = r
	return {"standing": "loaded", "records": records.size(),
		"notices": notices}


## Older save missing fields: printed per-class
## default, ownerless or contested, never communal.
func migrate_older(entity_class: String, asset_id: int,
		partial: Dictionary) -> Dictionary:
	if not ROWS.has(entity_class):
		return {"standing": "rejected_unknown_class"}
	var default := str(ROWS[entity_class] \
		["migration_default"])
	var tuple := partial.duplicate(true)
	if not tuple.has("owner_kind"):
		tuple["owner_kind"] = "ownerless"
		tuple["owner_id"] = 0
		tuple["dispute"] = "contested" \
			if "contested" in default else "none"
	for field in ["possessor", "custodian"]:
		if not tuple.has(field):
			tuple[field] = "none"
	for field in ["claimants", "released_claimants",
			"history"]:
		if not tuple.has(field):
			tuple[field] = []
	if not tuple.has("dispute"):
		tuple["dispute"] = "none"
	var out := register_record(entity_class, asset_id, tuple)
	out["migration_default"] = default
	out["communal"] = false
	return out


## Transfer interrupted by the save boundary, commit
## order cited from Prompt 14.36: committed means
## title moved, uncommitted means it did not, never
## both across a reload.
func interrupted_transfer(entity_class: String,
		asset_id: int, to_kind: String, to_id: int,
		committed: bool, moment: int) -> Dictionary:
	if not committed:
		var r := record(entity_class, asset_id)
		return {"standing": "uncommitted_title_kept",
			"owner_kind": str(r.get("owner_kind", "")),
			"owner_id": int(r.get("owner_id", 0))}
	return transfer(entity_class, asset_id, to_kind,
		to_id, "interrupted_transfer_committed", moment)


## Clone carries records exactly; the copy is a
## distinct branch and the source is untouched.
func clone_records() -> Dictionary:
	var copy = get_script().new()
	copy.records = records.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	return {"standing": "cloned_records_carried",
		"records": copy.records.size(), "copy": copy}


## A later class adds a row here with the full tuple;
## incomplete tuples and private owner fields are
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
	if "communal" == str(tuple["migration_default"]):
		return {"standing": "rejected_communal_default"}
	added_rows[entity_class] = tuple.duplicate(true)
	return {"standing": "row_added"}


func private_owner_field(entity_class: String) -> Dictionary:
	return {"standing": "rejected_private_owner_field",
		"entity_class": entity_class}
