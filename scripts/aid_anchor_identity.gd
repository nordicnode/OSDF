extends RefCounted
## Prompt 7.10 owner PARTIAL: aid anchor
## identity, entity versus tile. Host 7.1
## cited, never restated; identity template
## Prompt 70.29 cited, never redefined
## (not landed, rows interim); follow host
## 7.3, load validation 20.28, registers
## 140.17/444.14 cited by label only.
## Genuine pins: notes/points/routes binds
## D_NOTE KEY:N, PLACE p, DELETE d, NAME n,
## ENTER t, POINTS p, ROUTE r (interface
## .txt); placement by cursor + symbol, no
## entity-anchor affordance shown (capture
## 31); 16 hotkey slots. Patrol wording
## unevidenced in genuine files checked.
## Anchor form, fate on move/haul/death/
## deconstruction/rename/containerisation,
## stale presentation, ID reuse:
## unobservable, interim, never classic.
const VERIFY_ROW := "VERIFY-37.17-identity"
const LABEL := "candidate interim project-chosen non-classic"
const AIDS := ["note", "hotkey_slot",
	"patrol_waypoint", "follow_target"]
const ANCHORS := ["unit", "building",
	"item", "bare_tile"]
const TRANSITIONS := ["move", "haul",
	"transform", "death", "deconstruction",
	"rename", "containerisation"]
const GENUINE := {"note_key": "N",
	"note_place_key": "p", "route_key": "r",
	"hotkey_slots": 16,
	"placement_by_cursor": true,
	"entity_anchor_affordance_shown": false,
	"patrol_wording_evidenced": false,
	"anchor_fate_evidenced": false}

# Interim anchor forms: placed aids denote
# coordinates (cursor placement is the
# evidenced surface); follow denotes the
# entity. No aid silently follows a hauled
# item, corpse or building contents.
static func _form(aid: String) -> String:
	return "entity ID" if aid == "follow_target" \
		else "coordinates"

static func _fate(aid: String, anchor: String,
		transition: String) -> String:
	if anchor == "bare_tile":
		return "stay" if transition in \
			["move", "rename"] else "impossible"
	if aid == "follow_target":
		match transition:
			"move", "haul", "transform", \
			"rename", "containerisation":
				return "follow"
			"death", "deconstruction":
				return "tombstone marker"
	return "stay"

static func _presentation(fate: String) -> String:
	match fate:
		"follow":
			return "marker tracks entity; shown entity-anchored"
		"stay":
			return "marker fixed at placement tile; shown coordinate-anchored"
		"tombstone marker":
			return "tombstone marker at last entitled position; not tracking"
		"drop with notice":
			return "removed with notice; never presented as tracking"
	return "impossible combination, printed"

static func row(aid: String, anchor: String) -> Dictionary:
	if aid not in AIDS or anchor not in ANCHORS:
		return {"ok": false,
			"error": "unknown aid or anchor refused"}
	var fates := {}
	for tr in TRANSITIONS:
		fates[tr] = _fate(aid, anchor, tr)
	return {"ok": true, "aid": aid,
		"anchor_kind": anchor,
		"entity_class": anchor,
		"identity_key_form": _form(aid),
		"anchor_form": _form(aid),
		"transitions": TRANSITIONS.duplicate(),
		"fate_by_transition": fates,
		"heir_or_successor": "none; no successor, namesake or same-tile replacement inherits the aid",
		"reference_class": "player aid reference",
		"id_reuse_epoch": "entity ID plus epoch; a reused ID in a later epoch never rebinds",
		"stale_presentation": _presentation(
			fates["death"]),
		"fallback": "none; coordinate aids never attach, entity aid never falls back silently",
		"host": "Prompt 7.1 cited; follow Prompt 7.3 cited",
		"template": "Prompt 70.29 cited, not landed",
		"verify": VERIFY_ROW, "label": LABEL}

static func census() -> Array:
	var rows: Array = []
	for aid in AIDS:
		for anchor in ANCHORS:
			rows.append(row(aid, anchor))
	return rows

# Resolve an aid against an anchor history.
# events: [{transition, entity_id, epoch,
# pos}] in order. Coordinate aids never
# move; follow tracks only the same ID and
# epoch, tombstones on death, and never
# retargets to replacement or namesake.
static func resolve(aid: String, anchor: String,
		placed_pos: Vector3i, entity_id: int,
		epoch: int, events: Array) -> Dictionary:
	var r := row(aid, anchor)
	if not r["ok"]:
		return r
	var pos := placed_pos
	var state := "coordinate-anchored" \
		if _form(aid) == "coordinates" \
		else "entity-anchored"
	for ev in events:
		var tr := String(ev.get("transition", ""))
		if tr not in TRANSITIONS:
			return {"ok": false,
				"error": "unknown transition refused"}
		if _form(aid) != "entity ID":
			continue
		if int(ev.get("entity_id", -1)) != entity_id \
				or int(ev.get("epoch", -1)) != epoch:
			continue
		if state == "tombstone":
			continue
		var fate := _fate(aid, anchor, tr)
		if fate == "follow":
			pos = ev.get("pos", pos)
			state = "entity-anchored"
		elif fate == "tombstone marker":
			state = "tombstone"
	return {"ok": true, "aid": aid,
		"anchor_kind": anchor, "pos": pos,
		"state": state,
		"retargeted": false,
		"reattached": false,
		"label": LABEL}

static func hazards() -> Array:
	return [
		["aid follows or strands contrary to its anchor row", "repaired-interim"],
		["patrol waypoint retargets to same-tile replacement entity", "repaired-interim"],
		["hotkey jumps to namesake or corpse successor", "repaired-interim"],
		["fallback re-attaches silently after engaging", "repaired-interim"]]
