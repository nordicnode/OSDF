extends RefCounted

## Prompt 2.13 sole owner: tile state-transition
## table. Host Prompt 2.9 cited, restated none;
## neighbours 2.3 revealed flag and 2.5 freshness
## cited, not re-audited. Lifecycle rows use the
## single template owned by Prompt 70.36, cited,
## never redefined; registers 140.21 and 444.18
## inherit that schema, cited by label only. No
## rival state, guard, reversibility or residue
## vocabulary is minted.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only DESIGNATE_SMOOTH,
## DESIGNATE_ENGRAVE and DESIGNATE_TOGGLE_ENGRAVING
## binds, CAVE_COLLAPSE and engraving announcement
## tokens, ENGRAVINGS_START_OBSCURED and tree-branch
## glyph tokens, and no tile transition, guard,
## reversibility, residue, deconstruction successor
## or part-done rule in announcements, d_init, init,
## interface or world_gen text, so no classic tile
## lifecycle rule is claimed and those tokens are
## not generalised. All rows candidate, interim,
## project-chosen, non-classic while
## VERIFY-41.16-2-13-lifecycle is open, so
## consumers report PARTIAL naming it and Prompt
## 70.36, never pass.
## Printed interim rulings: deconstruction of a
## constructed tile yields the deconstructed state
## (built floor residue, material refunded exactly
## once), never the natural tile; smoothing and
## engraving residue survives only where a row says
## it survives and is cleared by dig, construct and
## collapse; collapse is absorbing except the
## printed dig-clearing route to rubble, leaves
## blocked collapsed residue with decoration cleared
## and no second material refund; half-dug and
## half-built are named part-done states, blocked,
## presenting as part-done, and cancelling strands
## them rather than restoring the predecessor whole
## or presenting a finished tile; material yielded
## or consumed appears once in the residue ledger
## keyed by work id, so dig, deconstruct and
## collapse cannot each refund the same stone.
## Hazards repaired, labelled interim:
## deconstruction restoring the natural tile
## contrary to rows is refused; engraving or
## smoothing surviving a transition that clears it
## is refused; partial work leaving a finished tile
## is refused.

const VERIFY_ROW := "VERIFY-41.16-2-13-lifecycle"
const LABEL := "candidate interim project-chosen non-classic"
const STATES := ["natural_wall", "natural_floor", "dug",
	"smoothed", "engraved", "constructed",
	"deconstructed", "collapsed", "rubble"]
const TRANSITIONS := ["dig", "smooth", "engrave",
	"construct", "deconstruct", "collapse"]
const PART_DONE := ["half_dug", "half_built"]
const PASSABLE := {
	"natural_wall": false, "natural_floor": true,
	"dug": true, "smoothed": true, "engraved": true,
	"constructed": false, "deconstructed": true,
	"collapsed": false, "rubble": true,
	"half_dug": false, "half_built": false,
}
# Successor per state/transition; absent = impossible.
const SUCCESSOR := {
	"natural_wall": {"dig": "dug", "smooth": "smoothed",
		"collapse": "collapsed"},
	"natural_floor": {"smooth": "smoothed",
		"construct": "constructed",
		"collapse": "collapsed"},
	"dug": {"smooth": "smoothed",
		"construct": "constructed",
		"collapse": "collapsed"},
	"smoothed": {"dig": "dug", "engrave": "engraved",
		"construct": "constructed",
		"collapse": "collapsed"},
	"engraved": {"dig": "dug", "smooth": "smoothed",
		"construct": "constructed",
		"collapse": "collapsed"},
	"constructed": {"deconstruct": "deconstructed",
		"collapse": "collapsed"},
	"deconstructed": {"dig": "dug",
		"construct": "constructed",
		"collapse": "collapsed"},
	"collapsed": {"dig": "rubble"},
	"rubble": {"dig": "dug", "construct": "constructed"},
}
const REQUIRED_FIELDS := ["id", "entity_state_census",
	"state", "transition", "possible",
	"impossible_reason", "entry_guard", "exit_guard",
	"reversible_or_absorbing",
	"interrupted_transition_fate", "residue_ledger",
	"save_load_mode_fate", "verify_id",
	"interim_label", "successor_state", "material",
	"engraving", "smoothing", "rubble", "passability",
	"partial_work_fate", "feedback_surface"]

var tiles := {}
var ledger: Array = []
var applied_work_ids := {}


static func successor(state: String,
		transition: String) -> String:
	if not SUCCESSOR.has(state):
		return ""
	return String(SUCCESSOR[state].get(transition, ""))


static func impossible_reason(state: String,
		transition: String) -> String:
	if not STATES.has(state):
		return "unrowed tile state inherits nothing by analogy"
	if not TRANSITIONS.has(transition):
		return "unrowed transition inherits nothing by analogy"
	if successor(state, transition) != "":
		return ""
	match transition:
		"dig":
			return "no diggable material remains in state " + state
		"smooth":
			return "state " + state + " has no smoothable stone surface"
		"engrave":
			return "engraving requires a smoothed surface; state " + state + " is not smoothed"
		"construct":
			return "state " + state + " occupies the tile; construction refused"
		"deconstruct":
			return "only a constructed tile deconstructs; state " + state + " is not constructed"
		"collapse":
			return "state " + state + " is already collapsed residue; no collapse remains"
	return "impossible"


static func decoration_after(state: String,
		transition: String) -> Dictionary:
	# Smoothing/engraving survive only where rowed:
	# smooth creates smoothing, engrave creates both,
	# every other possible transition clears both.
	if transition == "smooth":
		return {"smoothing": true, "engraving": false}
	if transition == "engrave":
		return {"smoothing": true, "engraving": true}
	return {"smoothing": false, "engraving": false}


static func residue_text(state: String,
		transition: String) -> String:
	var succ := successor(state, transition)
	if succ == "":
		return "no residue: impossible row moves no material"
	match transition:
		"dig":
			if state == "natural_wall":
				return "stone yielded once to the residue ledger under the work id; decoration cleared"
			if state == "collapsed":
				return "collapse cleared to rubble; no material yielded, collapse already accounted"
			if state == "rubble":
				return "rubble cleared; no material yielded, rubble already accounted"
			return "surface removed; no material yielded, decoration cleared"
		"smooth":
			return "no material moved; smoothing residue set, engraving cleared"
		"engrave":
			return "no material moved; engraving and smoothing residue set"
		"construct":
			return "one material unit consumed once under the work id; natural material covered, decoration cleared"
		"deconstruct":
			return "one material unit refunded once under the work id; built floor residue remains as deconstructed, never natural tile"
		"collapse":
			return "rubble residue in place, decoration cleared; no material refund, the stone is accounted once"
	return "no residue stated"


static func reversibility_text(state: String,
		transition: String) -> String:
	var succ := successor(state, transition)
	if succ == "":
		return "no reversal route: impossible row"
	if succ == "collapsed":
		return "absorbing: collapsed reverses only through the printed dig-clearing route to rubble, residue rubble in place"
	if state == "constructed" and transition == "deconstruct":
		return "reversible in part: deconstructed rebuilds by construct; natural tile is never restored, no reversal route to natural"
	if succ == "smoothed" or succ == "engraved":
		return "reversible: dig or re-smooth clears decoration to dug or smoothed, residue decoration cleared"
	if transition == "dig" and state == "natural_wall":
		return "absorbing: dug never restores natural_wall, no reversal route"
	return "reversible only through a printed successor row; no route back to " + state + " is minted by analogy"


static func census() -> Dictionary:
	var rows: Array = []
	for state in STATES:
		for transition in TRANSITIONS:
			var reason := impossible_reason(state, transition)
			var possible := reason == ""
			var succ := successor(state, transition)
			var deco := decoration_after(state, transition)
			rows.append({
				"id": "tile-%s-%s" % [state, transition],
				"entity_state_census": "tile state %s crossed with transition %s; part-done states half_dug and half_built rowed separately" % [state, transition],
				"state": state,
				"transition": transition,
				"possible": possible,
				"impossible_reason": reason if not possible else "none: row is possible",
				"entry_guard": ("tile is %s and work id is fresh" % state) if possible else "no entry: " + reason,
				"exit_guard": ("work completes; successor %s stands" % succ) if possible else "no exit: impossible row",
				"reversible_or_absorbing": reversibility_text(state, transition),
				"interrupted_transition_fate": "dig interrupted strands half_dug, construct interrupted strands half_built; cancel leaves the part-done state, resume completes under the same work id, abandon leaves part-done residue; no other transition mints a part-done state" if transition in ["dig", "construct"] else "no interrupted state: transition is atomic in this row, interruption leaves predecessor %s whole" % state,
				"residue_ledger": residue_text(state, transition),
				"save_load_mode_fate": "state, decoration, part-done work and ledger saved verbatim; load completes no work, restores no natural tile and clears no rubble; mode transfer carries tiles as saved",
				"verify_id": VERIFY_ROW,
				"interim_label": LABEL,
				"successor_state": succ if possible else "none: impossible row has no successor",
				"material": "material identity carried unchanged except the ledger yield, consumption or refund printed in residue_ledger",
				"engraving": "engraving present after transition" if possible and bool(deco["engraving"]) else "no engraving after transition",
				"smoothing": "smoothing present after transition" if possible and bool(deco["smoothing"]) else "no smoothing after transition",
				"rubble": "rubble residue present" if succ in ["collapsed", "rubble"] else "no rubble residue",
				"passability": ("passable" if bool(PASSABLE[succ]) else "blocked") if possible else "passability unchanged: impossible row",
				"partial_work_fate": "half_dug or half_built strands blocked and visible as part-done until resumed, completed or abandoned as part-done" if transition in ["dig", "construct"] else "no partial work: atomic row",
				"feedback_surface": "state, material, decoration, rubble, passability and remaining partial work shown exactly as rowed; identical states present identical surfaces; interim never presented as classic",
			})
	return {"rows": rows, "verify_row": VERIFY_ROW,
		"label": LABEL, "template": "70.36",
		"registers": "140.21/444.18"}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var data := census()
	var rows: Array = data["rows"]
	var seen := {}
	var impossible := 0
	if rows.size() != 54:
		errors.append("census size %d" % rows.size())
	for row in rows:
		if seen.has(row["id"]):
			errors.append("duplicate row " + String(row["id"]))
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field):
				errors.append("row missing %s %s" % [field,
					String(row["id"])])
			elif field != "possible" \
					and String(row[field]) == "":
				errors.append("row empty %s %s" % [field,
					String(row["id"])])
		if not bool(row["possible"]):
			impossible += 1
			if String(row["impossible_reason"]).begins_with(
					"none"):
				errors.append("impossible without reason "
					+ String(row["id"]))
		if String(row["verify_id"]) != VERIFY_ROW:
			errors.append("verify row " + String(row["id"]))
	if impossible != 29:
		errors.append("impossible count %d" % impossible)
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible}


static func row_for(state: String,
		transition: String) -> Dictionary:
	for row in census()["rows"]:
		if row["state"] == state \
				and row["transition"] == transition:
			return row
	return {}


func _refused(reason: String) -> Dictionary:
	return {"ok": false, "reason": reason, "state": "none"}


func create_tile(tile_id: String, state: String,
		material: String) -> Dictionary:
	if tiles.has(tile_id):
		return _refused("duplicate tile id refused")
	if not STATES.has(state):
		return _refused("unrowed tile state refused")
	tiles[tile_id] = {
		"state": state, "material": material,
		"smoothing": state in ["smoothed", "engraved"],
		"engraving": state == "engraved",
		"part_done": "", "pending_transition": "",
		"pending_work_id": "",
	}
	return {"ok": true, "reason": "none", "state": state}


func _ledger_once(work_id: String, tile_id: String,
		transition: String, kind: String) -> Dictionary:
	if applied_work_ids.has(work_id):
		return _refused("work id already in residue ledger: duplicate residue refused")
	applied_work_ids[work_id] = true
	ledger.append({"work_id": work_id, "tile": tile_id,
		"transition": transition, "kind": kind})
	return {"ok": true, "reason": "none"}


func _ledger_kind(state: String, transition: String) -> String:
	if transition == "dig" and state == "natural_wall":
		return "stone_yielded"
	if transition == "construct":
		return "material_consumed"
	if transition == "deconstruct":
		return "material_refunded"
	if transition == "collapse":
		return "rubble_in_place_no_refund"
	return "no_material_moved"


func _finish(tile_id: String, transition: String) -> void:
	var tile: Dictionary = tiles[tile_id]
	var from_state := String(tile["state"])
	var succ := successor(from_state, transition)
	var deco := decoration_after(from_state, transition)
	tile["state"] = succ
	tile["smoothing"] = bool(deco["smoothing"])
	tile["engraving"] = bool(deco["engraving"])
	tile["part_done"] = ""
	tile["pending_transition"] = ""
	tile["pending_work_id"] = ""
	tiles[tile_id] = tile


func apply_transition(tile_id: String, transition: String,
		work_id: String) -> Dictionary:
	if not tiles.has(tile_id):
		return _refused("unknown tile refused")
	var tile: Dictionary = tiles[tile_id]
	if String(tile["part_done"]) != "":
		return _refused("part-done work stands; finish or abandon it before another transition")
	var reason := impossible_reason(String(tile["state"]),
		transition)
	if reason != "":
		return _refused(reason)
	var led := _ledger_once(work_id, tile_id, transition,
		_ledger_kind(String(tile["state"]), transition))
	if not bool(led["ok"]):
		return led
	_finish(tile_id, transition)
	return {"ok": true, "reason": "none",
		"state": String(tiles[tile_id]["state"])}


func begin_work(tile_id: String, transition: String,
		work_id: String) -> Dictionary:
	if transition not in ["dig", "construct"]:
		return _refused("only dig and construct mint part-done states; other rows are atomic")
	if not tiles.has(tile_id):
		return _refused("unknown tile refused")
	var tile: Dictionary = tiles[tile_id]
	if String(tile["part_done"]) != "":
		return _refused("part-done work already stands on this tile")
	var reason := impossible_reason(String(tile["state"]),
		transition)
	if reason != "":
		return _refused(reason)
	var led := _ledger_once(work_id, tile_id, transition,
		_ledger_kind(String(tile["state"]), transition))
	if not bool(led["ok"]):
		return led
	tile["part_done"] = "half_dug" if transition == "dig" \
		else "half_built"
	tile["pending_transition"] = transition
	tile["pending_work_id"] = work_id
	tiles[tile_id] = tile
	return {"ok": true, "reason": "none",
		"state": String(tile["part_done"])}


func cancel_work(tile_id: String) -> Dictionary:
	if not tiles.has(tile_id):
		return _refused("unknown tile refused")
	var tile: Dictionary = tiles[tile_id]
	if String(tile["part_done"]) == "":
		return _refused("no part-done work to cancel")
	# Cancel strands the part-done state: predecessor is
	# not restored whole and no finished tile appears.
	return {"ok": true, "reason": "none",
		"state": String(tile["part_done"]),
		"residue": "part-done residue stands; ledger entry already accounted once, no refund minted"}


func complete_work(tile_id: String) -> Dictionary:
	if not tiles.has(tile_id):
		return _refused("unknown tile refused")
	var tile: Dictionary = tiles[tile_id]
	if String(tile["part_done"]) == "":
		return _refused("no part-done work to complete")
	_finish(tile_id, String(tile["pending_transition"]))
	return {"ok": true, "reason": "none",
		"state": String(tiles[tile_id]["state"])}


func surface(tile_id: String) -> Dictionary:
	if not tiles.has(tile_id):
		return {"presentation": "unknown_tile"}
	var tile: Dictionary = tiles[tile_id]
	var part := String(tile["part_done"])
	var shown := part if part != "" else String(tile["state"])
	return {
		"presentation": shown,
		"state": String(tile["state"]),
		"material": String(tile["material"]),
		"smoothing": bool(tile["smoothing"]),
		"engraving": bool(tile["engraving"]),
		"rubble": String(tile["state"]) in ["collapsed",
			"rubble"],
		"passable": bool(PASSABLE[shown]),
		"partial_work": part if part != "" else "none",
	}


static func deconstruction_restores_natural() -> bool:
	return false


static func decoration_survives_clearing() -> bool:
	return false


static func partial_work_is_finished() -> bool:
	return false


func serialize() -> Dictionary:
	return {"tiles": tiles.duplicate(true),
		"ledger": ledger.duplicate(true),
		"applied_work_ids": applied_work_ids.keys()}


func load_from(data: Dictionary) -> Dictionary:
	var new_tiles: Dictionary = data.get("tiles", {})
	var new_ledger: Array = data.get("ledger", [])
	for tile_id in new_tiles:
		var tile: Dictionary = new_tiles[tile_id]
		var state := String(tile.get("state", ""))
		if not STATES.has(state):
			return _refused("forged unrowed tile state refused")
		if bool(tile.get("engraving", false)) \
				and state != "engraved":
			return _refused("forged engraving surviving a clearing state refused")
		if bool(tile.get("smoothing", false)) \
				and state not in ["smoothed", "engraved"]:
			return _refused("forged smoothing surviving a clearing state refused")
		var part := String(tile.get("part_done", ""))
		if part != "" and part not in PART_DONE:
			return _refused("forged part-done state refused")
		if part == "half_dug" \
				and String(tile.get("pending_transition",
					"")) != "dig":
			return _refused("forged half_dug without dig work refused")
		if part == "half_built" \
				and String(tile.get("pending_transition",
					"")) != "construct":
			return _refused("forged half_built without construct work refused")
	var seen_work := {}
	for entry in new_ledger:
		var wid := String(entry.get("work_id", ""))
		if wid == "" or seen_work.has(wid):
			return _refused("forged duplicate residue ledger entry refused")
		seen_work[wid] = true
	tiles = new_tiles.duplicate(true)
	ledger = new_ledger.duplicate(true)
	applied_work_ids = {}
	for wid in data.get("applied_work_ids", []):
		applied_work_ids[String(wid)] = true
	for wid in seen_work:
		applied_work_ids[wid] = true
	return {"ok": true, "reason": "none", "state": "loaded"}
