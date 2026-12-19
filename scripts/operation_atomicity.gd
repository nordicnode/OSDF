class_name OperationAtomicity
extends RefCounted

## Prompt 1.4 sole owner: multi-step operation atomicity table and
## its enforcing executor. Prompt 1 owns the tick core (cited, not
## restated); neighbours 14.1, 14.36, 20.14 cited, not re-audited.
## Concurrency records use the Prompt 70.31 template (cited, never
## redefined; not landed, so rows are labelled interim and report
## PARTIAL naming 70.31). Registers 140.19/444.16 cited by label.
## VERIFY-39.15-1-4-concurrency carried un-baked: no classic tick
## order, claim winner, snapshot basis, atomicity or queue timing
## is claimed; every ruling below is interim, project-chosen and
## non-classic while that row is open.
##
## Rulings (interim): consume+produce, damage+death+drop,
## trade exchange and fluid transfer are INDIVISIBLE - no system
## observes, pauses in, saves or exports an intermediate; the
## executor runs all remaining steps in one call and pause/save
## inside is refused, never queued silently. Move+claim,
## pickup+carry+drop, build+place and assign-job have PRINTED
## observable intermediates; pause/save are permitted only at
## those named boundaries and resume continues with the next
## step exactly once (completed-step prefix + effect ledger are
## validated on restore; a repeated or skipped step is refused).
## Simultaneous claims: winner is the lowest claimant id under
## the printed order key (stated order-dependence, permutation
## of examination order cannot change the winner); loser is
## refused and re-queued by its host, never half-applied.
## Deferred queue: FIFO, chain bound 8, exactly-once by entry
## id; re-entrant enqueue past the bound is refused in words.

const TEMPLATE_OWNER := "Prompt 70.31"
const VERIFY_ROW := "VERIFY-39.15-1-4-concurrency"
const LABEL := "interim project-chosen non-classic"
const QUEUE_CHAIN_BOUND := 8

const FAMILIES := {
	"move_claim": {
		"steps": ["claim_target", "move_to_target", "confirm_arrival"],
		"atomic": "observable_intermediates",
		"intermediates": ["claimed_not_moved", "moved_unconfirmed"],
		"claim": "lowest claimant id wins target claim",
		"queue": "loser re-queued by host",
	},
	"consume_produce": {
		"steps": ["consume_input", "transform", "produce_output"],
		"atomic": "indivisible",
		"intermediates": [],
		"claim": "lowest claimant id wins input claim",
		"queue": "no queue",
	},
	"damage_death_drop": {
		"steps": ["apply_damage", "resolve_death", "drop_inventory"],
		"atomic": "indivisible",
		"intermediates": [],
		"claim": "no competing claim",
		"queue": "no queue",
	},
	"pickup_carry_drop": {
		"steps": ["claim_item", "pickup_item", "drop_at_destination"],
		"atomic": "observable_intermediates",
		"intermediates": ["claimed_not_carried", "carried_not_delivered"],
		"claim": "lowest claimant id wins item claim",
		"queue": "loser re-queued by host",
	},
	"build_place": {
		"steps": ["consume_material", "place_construction", "register_building"],
		"atomic": "observable_intermediates",
		"intermediates": ["material_consumed_not_placed", "placed_not_registered"],
		"claim": "lowest claimant id wins material claim",
		"queue": "loser re-queued by host",
	},
	"trade_exchange": {
		"steps": ["offer_goods", "exchange_payment", "transfer_goods"],
		"atomic": "indivisible",
		"intermediates": [],
		"claim": "no competing claim",
		"queue": "no queue",
	},
	"assign_job": {
		"steps": ["claim_worker", "assign_task", "start_task"],
		"atomic": "observable_intermediates",
		"intermediates": ["worker_claimed_unassigned", "assigned_not_started"],
		"claim": "lowest claimant id wins worker claim",
		"queue": "loser re-queued by host",
	},
	"fluid_transfer": {
		"steps": ["remove_from_source", "move_volume", "add_to_destination"],
		"atomic": "indivisible",
		"intermediates": [],
		"claim": "no competing claim",
		"queue": "no queue",
	},
}
const OBSERVERS := ["simulation", "pause", "save", "screen_announcement", "export"]
const BOUNDARIES := ["before_first", "after_step_1", "after_step_2", "after_last"]


static func census() -> Array:
	var rows := []
	for fam in FAMILIES:
		var f: Dictionary = FAMILIES[fam]
		for bi in BOUNDARIES.size():
			var boundary: String = BOUNDARIES[bi]
			var internal := bi == 1 or bi == 2
			var indivisible: bool = f["atomic"] == "indivisible"
			for obs in OBSERVERS:
				var impossible := indivisible and internal
				rows.append({
					"operation": fam, "host": "Prompt 1.4 atomicity",
					"boundary": boundary, "observer": obs,
					"actors_systems": "host system + " + obs,
					"order_key": "phase, subsystem, lowest claimant id (Prompt 14.5 cited)",
					"read_basis": "live at named boundary" if not impossible else "none: boundary unobservable",
					"atomic_unit": f["atomic"],
					"observable_intermediates": f["intermediates"] if not indivisible else ["none stated: indivisible"],
					"claim_winner": f["claim"],
					"loser_fate": "refused, never half-applied",
					"queue": f["queue"],
					"exactly_once_scope": "pause, save, load, activation: completed prefix never repeats, remaining never skips",
					"permutation": "examination order cannot change outcome; winner by printed order key (stated order-dependence)",
					"pause_permitted": not impossible,
					"save_permitted": not impossible,
					"visible_surface": "intermediate shown only where rowed observable" if not indivisible else "no intermediate surface",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
					"impossible": impossible,
					"note": "indivisible unit: no observer, pause or save inside" if impossible else "lawful boundary",
				})
	return rows


static func begin(family: String, instance_id: int) -> Dictionary:
	if not FAMILIES.has(family):
		return {"error": "unknown operation family"}
	return {"family": family, "id": instance_id, "next_step": 0,
		"completed": [], "effects": {}, "status": "ready"}


static func _apply_step(state: Dictionary, world: Dictionary) -> Dictionary:
	var f: Dictionary = FAMILIES[state["family"]]
	var step: String = f["steps"][state["next_step"]]
	if state["effects"].has(step):
		return {"error": "step already applied: exactly-once refusal", "step": step}
	state["effects"][step] = 1
	state["completed"].append(step)
	state["next_step"] += 1
	var key: String = state["family"] + ":" + step
	world[key] = int(world.get(key, 0)) + 1
	if state["next_step"] >= f["steps"].size():
		state["status"] = "complete"
	return {"applied": step, "next_step": state["next_step"]}


## Advance: indivisible families run every remaining step in this
## one call; observable families run exactly one step, landing on
## a printed boundary where pause/save/observe are lawful.
static func advance(state: Dictionary, world: Dictionary) -> Dictionary:
	if state.has("error"):
		return state
	var f: Dictionary = FAMILIES[state["family"]]
	if state["status"] == "complete":
		return {"error": "operation already complete"}
	if f["atomic"] == "indivisible":
		var applied := []
		while state["next_step"] < f["steps"].size():
			var r := _apply_step(state, world)
			if r.has("error"):
				return r
			applied.append(r["applied"])
		return {"applied": applied, "status": "complete", "indivisible": true}
	var r := _apply_step(state, world)
	r["intermediate"] = intermediate_name(state)
	return r


static func intermediate_name(state: Dictionary) -> String:
	var f: Dictionary = FAMILIES[state["family"]]
	var n: int = state["next_step"]
	if n == 0:
		return "before_first"
	if n >= f["steps"].size():
		return "after_last"
	if f["atomic"] == "indivisible":
		return "none stated: indivisible"
	return f["intermediates"][n - 1]


static func observe(state: Dictionary, _observer: String) -> Dictionary:
	var name := intermediate_name(state)
	if name.begins_with("none stated"):
		return {"observable": false, "intermediate": name}
	return {"observable": true, "intermediate": name}


## Pause/save snapshot: lawful only at a printed boundary.
## Inside an indivisible unit it is refused in words, never
## deferred silently to a later boundary.
static func snapshot(state: Dictionary) -> Dictionary:
	if intermediate_name(state).begins_with("none stated"):
		return {"error": "pause/save inside indivisible unit refused"}
	return {"snapshot": state.duplicate(true)}


static func restore(snap: Dictionary) -> Dictionary:
	if not snap.has("snapshot"):
		return {"error": "not a snapshot"}
	var s: Dictionary = snap["snapshot"]
	if not FAMILIES.has(s.get("family", "")):
		return {"error": "unknown family in snapshot"}
	var f: Dictionary = FAMILIES[s["family"]]
	var n: int = s.get("next_step", -1)
	if n < 0 or n > f["steps"].size():
		return {"error": "next_step out of range"}
	# Completed must be the exact prefix; effects must match it.
	# A repeated, skipped or reordered step fails closed.
	if s["completed"].size() != n or s["effects"].size() != n:
		return {"error": "completed/effects do not match next_step"}
	for i in n:
		if s["completed"][i] != f["steps"][i] or not s["effects"].has(f["steps"][i]):
			return {"error": "completed prefix mismatch: step repeated or skipped"}
	if f["atomic"] == "indivisible" and n > 0 and n < f["steps"].size():
		return {"error": "snapshot inside indivisible unit refused"}
	return {"state": s.duplicate(true)}


## Simultaneous claims: winner by printed order key (lowest id),
## independent of examination permutation. Losers refused whole.
static func resolve_claims(claimant_ids: Array) -> Dictionary:
	if claimant_ids.is_empty():
		return {"error": "no claimants"}
	var winner: int = claimant_ids[0]
	for id in claimant_ids:
		winner = mini(winner, int(id))
	var losers := []
	for id in claimant_ids:
		if int(id) != winner:
			losers.append(int(id))
	return {"winner": winner, "losers": losers,
		"loser_fate": "refused, never half-applied"}


## Deferred queue: FIFO, chain bound, exactly-once by entry id.
static func queue_new() -> Dictionary:
	return {"entries": [], "done": {}}


static func queue_enqueue(q: Dictionary, entry_id: int) -> Dictionary:
	if q["done"].has(entry_id):
		return {"error": "entry already executed: exactly-once refusal"}
	if entry_id in q["entries"]:
		return {"error": "entry already queued"}
	if q["entries"].size() >= QUEUE_CHAIN_BOUND:
		return {"error": "deferred chain bound reached: enqueue refused"}
	q["entries"].append(entry_id)
	return {"queued": entry_id, "depth": q["entries"].size()}


static func queue_execute_next(q: Dictionary) -> Dictionary:
	if q["entries"].is_empty():
		return {"error": "queue empty"}
	var entry_id: int = q["entries"].pop_front()
	q["done"][entry_id] = 1
	return {"executed": entry_id}


## Unnotated concurrency prose is a defect, never a ruling.
static func audit_phrase(text: String) -> Dictionary:
	var t := text.to_lower()
	for word in ["simultaneous", "atomic", "eventually"]:
		if t.contains(word) and not t.contains("prompt 1.4"):
			return {"lawful": false, "note": "unnotated '" + word + "' forbidden"}
	return {"lawful": true}
