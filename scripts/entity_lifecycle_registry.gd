class_name EntityLifecycleRegistry
extends RefCounted

## Prompt 1.5 sole owner: core entity lifecycle registry -
## creation, destruction marking, sweep and residue. Host Prompt
## 1.4 cited, not restated; neighbours 1.3 and 20.21 cited, not
## re-audited. Lifecycle records use the Prompt 70.36 template
## (cited, never redefined; not landed, so rows are labelled
## interim and report PARTIAL naming 70.36). Registers
## 140.21/444.18 cited by label only.
## VERIFY-41.15-1-5-lifecycle carried un-baked: no classic
## transition, guard, reversibility or residue rule is claimed;
## every ruling below is interim, project-chosen and non-classic
## while that row is open.
##
## Rulings (interim, hazards REPAIRED, labelled non-classic):
## a creating entity is invisible - no claim, count, job target
## or screen selection may reference it; only its creator holds
## the creating handle. Interrupted creation rolls back leaving
## NO entity and no residue; retry with the same id is lawful
## and never duplicates a half-registered predecessor. Marking
## for destruction is reversible by explicit unmark only while
## marked; a marked entity starts no new work and takes no new
## claims, in-flight claims finish or are released at destroy.
## Destruction is a distinct transition from marked only (live
## destroy refused), is absorbing, releases claims/job targets,
## clears screen selection, and leaves history + count residue:
## references resolve to a tombstone, never to the entity.
## Sweep is distinct again, only after retention has ended; it
## removes the count contribution and the entity record, leaving
## only the history tombstone. Swept ids are never reused.
## Save/load/mode transfer preserve every state distinctly:
## reload never completes creation, unmarks, destroys or sweeps.

const TEMPLATE_OWNER := "Prompt 70.36"
const VERIFY_ROW := "VERIFY-41.15-1-5-lifecycle"
const LABEL := "interim project-chosen non-classic"
const CLASSES := ["unit", "item", "building", "plant", "projectile", "site"]
const STATES := ["creating", "live", "marked", "destroyed", "swept"]
const REFERENCES := ["claim", "job_target", "history", "count", "screen_selection"]


static func _impossible(state: String, ref: String) -> bool:
	match state:
		"creating":
			return true  # no reference class may point at it
		"marked":
			return ref == "screen_selection" and false
		"destroyed":
			return ref in ["claim", "job_target", "screen_selection"]
		"swept":
			return ref != "history"
	return false


static func census() -> Array:
	var rows := []
	for cls in CLASSES:
		for state in STATES:
			for ref in REFERENCES:
				var impossible := _impossible(state, ref)
				rows.append({
					"entity_class": cls, "state": state, "reference": ref,
					"impossible": impossible,
					"entry_guard": _entry_guard(state),
					"exit_guard": _exit_guard(state),
					"reversibility": _reversibility(state),
					"interrupted_fate": _interrupted(state),
					"residue": "none: impossible combination" if impossible else _residue(state, ref),
					"save_load_mode": "state preserved distinctly; reload never advances lifecycle",
					"visible_surface": "none: impossible" if impossible else _surface(state, ref),
					"verify_row": VERIFY_ROW, "template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


static func _entry_guard(state: String) -> String:
	match state:
		"creating": return "begin_create with fresh, never-used id"
		"live": return "complete_create registration guard from creating"
		"marked": return "explicit mark from live"
		"destroyed": return "explicit destroy from marked only"
		"swept": return "explicit sweep from destroyed after retention ended"
	return ""


static func _exit_guard(state: String) -> String:
	match state:
		"creating": return "complete_create to live, or interrupt_create rollback to none"
		"live": return "mark to marked"
		"marked": return "unmark to live, or destroy to destroyed"
		"destroyed": return "sweep to swept after retention ended"
		"swept": return "none: absorbing, no exit"
	return ""


static func _reversibility(state: String) -> String:
	match state:
		"creating": return "reversible by rollback; no residue"
		"live": return "reversible via mark/unmark cycle"
		"marked": return "reversible by explicit unmark only"
		"destroyed": return "absorbing: no reversal route"
		"swept": return "absorbing: no reversal route"
	return ""


static func _interrupted(state: String) -> String:
	match state:
		"creating": return "rollback leaves no entity, no residue; retry same id lawful, no duplicate"
		"marked": return "marking is atomic; part-done mark does not exist"
		"destroyed": return "destruction atomic; claims released exactly once"
		"swept": return "sweep atomic; tombstone written before record removal"
	return "no interrupted state"


static func _residue(state: String, ref: String) -> String:
	match state:
		"live": return ref + " resolves to the entity"
		"marked": return ref + " retained; no new " + ref + " may attach" if ref in ["claim", "job_target"] else ref + " resolves to the entity"
		"destroyed": return ref + " residue retained; resolves to tombstone, not entity"
		"swept": return "history tombstone only; entity record gone"
	return "none"


static func _surface(state: String, ref: String) -> String:
	match state:
		"creating": return "invisible to every system except creator"
		"live": return "entity shown normally via " + ref
		"marked": return "entity shown marked; starts no new work"
		"destroyed": return "tombstone/history entry only via " + ref
		"swept": return "history tombstone only"
	return ""


# --- enforcing registry (instance state) ---

var _entities := {}  # id -> {class, state, claims:Array, retention_ended:bool}
var _used_ids := {}  # every id ever begun; swept ids never reused


func begin_create(cls: String, id: int) -> Dictionary:
	if cls not in CLASSES:
		return {"error": "unknown entity class: " + cls}
	if _used_ids.has(id):
		return {"error": "id already used, never reused: %d" % id}
	_used_ids[id] = true
	_entities[id] = {"class": cls, "state": "creating", "claims": [],
		"retention_ended": false}
	return {"ok": true, "state": "creating"}


func complete_create(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "creating":
		return {"error": "complete_create requires creating state"}
	_entities[id]["state"] = "live"
	return {"ok": true, "state": "live"}


func interrupt_create(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "creating":
		return {"error": "interrupt_create requires creating state"}
	_entities.erase(id)
	_used_ids.erase(id)  # rollback: retry same id lawful, no duplicate
	return {"ok": true, "state": "none", "residue": "none"}


func mark(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "live":
		return {"error": "mark requires live state"}
	_entities[id]["state"] = "marked"
	return {"ok": true, "state": "marked"}


func unmark(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "marked":
		return {"error": "unmark requires marked state; destroyed/swept absorbing"}
	_entities[id]["state"] = "live"
	return {"ok": true, "state": "live"}


func destroy(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "marked":
		return {"error": "destroy requires marked state; live destroy refused"}
	var released: Array = _entities[id]["claims"].duplicate()
	_entities[id]["claims"] = []
	_entities[id]["state"] = "destroyed"
	return {"ok": true, "state": "destroyed", "released_claims": released}


func end_retention(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "destroyed":
		return {"error": "retention ends only for destroyed entities"}
	_entities[id]["retention_ended"] = true
	return {"ok": true}


func sweep(id: int) -> Dictionary:
	if not _entities.has(id) or _entities[id]["state"] != "destroyed":
		return {"error": "sweep requires destroyed state"}
	if not _entities[id]["retention_ended"]:
		return {"error": "sweep refused: retention has not ended"}
	_entities[id] = {"class": _entities[id]["class"], "state": "swept",
		"claims": [], "retention_ended": true, "tombstone": true}
	return {"ok": true, "state": "swept"}


func attach_claim(id: int, claimant: int) -> Dictionary:
	if not _entities.has(id):
		return {"error": "no such entity"}
	if _entities[id]["state"] != "live":
		return {"error": "claims attach only to live entities; state=" + _entities[id]["state"]}
	_entities[id]["claims"].append(claimant)
	return {"ok": true}


func resolve(id: int, ref: String) -> Dictionary:
	if not _entities.has(id):
		return {"resolves": false, "reason": "no entity, no residue"}
	var state: String = _entities[id]["state"]
	if _impossible(state, ref):
		return {"resolves": false, "reason": ref + " cannot reference " + state}
	if state in ["destroyed", "swept"]:
		return {"resolves": true, "target": "tombstone", "state": state}
	return {"resolves": true, "target": "entity", "state": state}


func count_live(cls: String) -> int:
	var n := 0
	for id in _entities:
		if _entities[id]["class"] == cls and _entities[id]["state"] in ["live", "marked"]:
			n += 1
	return n


func count_residue(cls: String) -> int:
	var n := 0
	for id in _entities:
		if _entities[id]["class"] == cls and _entities[id]["state"] == "destroyed":
			n += 1
	return n


func snapshot() -> Dictionary:
	return {"entities": _entities.duplicate(true), "used_ids": _used_ids.duplicate()}


func restore(snap: Dictionary) -> Dictionary:
	if not snap.has("entities") or not snap.has("used_ids"):
		return {"error": "malformed lifecycle snapshot"}
	for id in snap["entities"]:
		var e: Dictionary = snap["entities"][id]
		if e.get("class", "") not in CLASSES or e.get("state", "") not in STATES:
			return {"error": "forged lifecycle state refused"}
		if e["state"] == "swept" and not e.get("tombstone", false):
			return {"error": "swept without tombstone refused"}
	_entities = snap["entities"].duplicate(true)
	_used_ids = snap["used_ids"].duplicate()
	return {"ok": true}
