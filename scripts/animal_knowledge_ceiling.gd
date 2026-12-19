extends RefCounted
## Prompt 19.49 sole owner: animal knowledge ceiling.
## Host 19.3 cited, restated none; neighbours
## 19.29/19.39 cited, not re-audited. Template owner
## 70.34 cited, never redefined; registers
## 140.20/444.17 by label only.
## Exact evidence: genuine interface.txt pins animal
## order keys (19.39: PET_BUTCHER, PET_GELD,
## ANIMAL_SELECT_TRAINER, ANIMAL_WAR_TRAINING,
## ANIMAL_HUNTING_TRAINING); ref46 animals surface
## shows per-animal rows/owner labels, no undiscovered
## or missing marker. No staged genuine scene pins
## ceilings, leakage, belief or forgetting, so every
## ceiling below is interim/project-chosen/non-classic,
## PARTIAL naming VERIFY-40.03-19-49-knowledge. No
## invented marker on the animals screen.
const TEMPLATE_OWNER := "70.34"
const VERIFY_ID := "VERIFY-40.03-19-49-knowledge"
const STATES: Array[String] = [
	"undiscovered", "owned_observed", "escaped",
	"missing", "believed_dead", "pregnant",
	"training_decayed", "gelded"]
const SOURCES: Array[String] = [
	"seen", "owned_record", "rumour", "none"]
const SURFACES: Array[String] = [
	"row", "count", "bulk_order"]
const HAZARDS: Array = [
	["undiscovered_animal_changes_visible_count",
		"repaired interim: undiscovered and rumour-only " +
		"animals change no row, count, ordering or " +
		"bulk-order eligibility; totals computed " +
		"inside the same ceiling as rows"],
	["bulk_order_targets_unobserved_animal",
		"repaired interim: bulk orders execute only " +
		"against observed owned animals; a merely " +
		"believed (escaped/missing) animal's order " +
		"pends unexecuted until sighting, and an " +
		"undiscovered/absent target is refused " +
		"neither-confirm-nor-deny"],
	["missing_dead_belief_resolves_without_channel",
		"repaired interim: unseen death, escape or " +
		"state change moves no belief; only sighting, " +
		"corpse discovery or a named report resolves " +
		"missing-versus-dead belief"],
]
const REFUSAL := "No such animal is available."

static func _impossible(state: String,
		source: String) -> String:
	if state == "undiscovered" and source != "none":
		return "impossible: a seen, owned or " + \
			"rumoured animal is not undiscovered"
	if state in ["owned_observed", "pregnant",
			"training_decayed", "gelded"] and \
			source in ["rumour", "none"]:
		return "impossible: owned observed " + \
			"state requires sighting or owned record"
	if state in ["escaped", "missing",
			"believed_dead"] and \
			source in ["seen", "none"]:
		return "impossible: escaped/missing/" + \
			"believed-dead belief requires an " + \
			"owned record or report, and a " + \
			"sighting resolves it"
	return ""

static func _entitled(state: String,
		source: String) -> bool:
	# Row/count/order entitlement interim: owned states
	# with sighting or owned record; escaped/missing/
	# believed-dead keep row+count from owned record
	# but bulk order only pends (see surface rules).
	if _impossible(state, source) != "":
		return false
	return state != "undiscovered"

static func census() -> Array:
	var rows: Array = []
	for state in STATES:
		for source in SOURCES:
			for surface in SURFACES:
				var imp := _impossible(state, source)
				var ent := _entitled(state, source)
				var pending := ent and \
					surface == "bulk_order" and \
					state in ["escaped", "missing",
						"believed_dead"]
				rows.append({
				"subject_host": "animal " + state +
					" (host 19.3 cited)",
				"animal_state": state,
				"knowledge_source": source,
				"surface": surface,
				"impossible": imp,
				"knower_set": "fortress player",
				"per_knower_state": "impossible" if \
					imp != "" else ("unknown" if \
					state == "undiscovered" else
					("believed-true" if state in
					["escaped", "missing"] else
					("believed-false" if
					state == "believed_dead" else
					"known"))),
				"learning_channel": "none" if \
					state == "undiscovered" else
					("sighting" if source == "seen"
					else ("owned record" if
					source == "owned_record" else
					"rumour report")),
				"discovery_moment": "first sighting " +
					"or owned-record creation" if \
					ent else "none",
				"ceiling_per_surface": "fortress and " +
					"player: no row, no count, no " +
					"order; refusal neither confirms " +
					"nor denies" if not ent else
					("row and count from owned " +
					"record; bulk order pends " +
					"unexecuted until sighting" if
					pending else "row, count and " +
					"bulk order entitled; unobserved " +
					"state shown stale-as-of last " +
					"observation"),
				"row_visibility": "listed" if ent \
					else "not listed",
				"count_visibility": "counted" if ent \
					else "not counted",
				"order_visibility": "pending until " +
					"sighting" if pending else
					("orderable" if ent else
					"not orderable; refusal wording " +
					"identical for absent"),
				"missing_vs_dead_belief": "missing" \
					if state in ["escaped",
					"missing"] else
					("believed-dead" if
					state == "believed_dead" else
					"not applicable"),
				"resolution_channel": "sighting, " +
					"corpse discovery or named " +
					"report only" if state in
					["escaped", "missing",
					"believed_dead"] else "none",
				"stale_state_refresh": "observation " +
					"moment only; pregnancy, " +
					"training decay and gelding " +
					"never refresh from live truth",
				"leakage_verdict": "closed; ordering, " +
					"sorting, filtering, totals, " +
					"timing, refusal wording, " +
					"absence and silence neither " +
					"confirm nor deny; faithful " +
					"leak: none",
				"inference_bound": "no aggregate " +
					"betrays what its rows withhold; " +
					"totals computed inside the " +
					"same ceiling",
				"propagation_rule": "sighting or " +
					"corpse report teaches fortress " +
					"and player at report moment; " +
					"no other propagation",
				"persistence_decay_forgetting":
					"missing/stale belief persists " +
					"until resolution channel; no " +
					"decay, no forgetting interim",
				"correction_channel": "sighting or " +
					"corpse discovery corrects " +
					"belief and pending orders" if
					state in ["escaped", "missing",
					"believed_dead"] else
					"observation refresh",
				"stale_false_action": "pending order " +
					"executes on sighting, cancels " +
					"with notice on corpse " +
					"discovery" if pending else
					"none",
				"save_load_mode_transfer": "truth " +
					"and belief save/load " +
					"separately; mode transfer " +
					"keeps fortress belief, player " +
					"ceiling recomputed from surface",
				"feedback_surface": "animals row " +
					"only where entitled, stale " +
					"state as last observed; " +
					"identical knowledge states " +
					"present identical surfaces",
				"verify_id": VERIFY_ID,
				"interim_label": "interim " +
					"project-chosen non-classic " +
					"PARTIAL naming 70.34",
				})
	return rows

static func validate() -> Array:
	var bad: Array = []
	var rows := census()
	if rows.size() != 96:
		bad.append("census size")
	var seen := {}
	for r in rows:
		var key := str(r["animal_state"]) + "|" + \
			str(r["knowledge_source"]) + "|" + \
			str(r["surface"])
		if seen.has(key):
			bad.append("duplicate " + key)
		seen[key] = true
		if str(r["verify_id"]) != VERIFY_ID:
			bad.append("verify id")
	return bad

# State: live truth separate from fortress belief.
# belief_state: unknown / owned / missing /
# believed_dead / dead_known. known_* fields are the
# stale-as-of observation snapshot.
static func new_state(animal_id: int, species: String,
		owned: bool) -> Dictionary:
	return {"animal_id": animal_id, "species": species,
		"truth_alive": true, "truth_present": owned,
		"truth_pregnant": false,
		"truth_training": "trained",
		"truth_gelded": false,
		"belief_state": "owned" if owned else "unknown",
		"known_pregnant": false,
		"known_training": "trained",
		"known_gelded": false,
		"pending_orders": [], "tick": 0}

static func _dup(s: Dictionary) -> Dictionary:
	return JSON.parse_string(JSON.stringify(s))

static func _observe(out: Dictionary) -> void:
	out["known_pregnant"] = bool(out["truth_pregnant"])
	out["known_training"] = str(out["truth_training"])
	out["known_gelded"] = bool(out["truth_gelded"])

static func apply_event(s: Dictionary,
		event: String) -> Dictionary:
	var out := _dup(s)
	out["tick"] = int(out["tick"]) + 1
	match event:
		"sighting":
			if not bool(out["truth_alive"]) or \
					not bool(out["truth_present"]):
				return {"ok": false, "state": s,
					"reason": "not_there"}
			var was: String = str(out["belief_state"])
			out["belief_state"] = "owned"
			_observe(out)
			var executed: Array = out["pending_orders"]
			out["pending_orders"] = []
			return {"ok": true, "state": out,
				"executed_orders": executed,
				"corrected": was != "owned"}
		"escape_unseen", "leave_unseen":
			out["truth_present"] = false
		"missing_report":
			if str(out["belief_state"]) == "owned":
				out["belief_state"] = "missing"
		"death_report":
			# Named report channel: belief moves to
			# believed-dead, truth untouched either way.
			if str(out["belief_state"]) in ["owned",
					"missing"]:
				out["belief_state"] = "believed_dead"
		"die_unseen":
			out["truth_alive"] = false
			out["truth_present"] = false
		"corpse_discovery":
			if bool(out["truth_alive"]):
				return {"ok": false, "state": s,
					"reason": "no_corpse"}
			out["belief_state"] = "dead_known"
			var cancelled: Array = out["pending_orders"]
			out["pending_orders"] = []
			return {"ok": true, "state": out,
				"cancelled_orders": cancelled}
		"pregnancy_onset_unobserved":
			out["truth_pregnant"] = true
		"training_decay_unobserved":
			out["truth_training"] = "decayed"
		"geld_unobserved":
			out["truth_gelded"] = true
		"observe_state":
			if str(out["belief_state"]) != "owned":
				return {"ok": false, "state": s,
					"reason": "not_observed"}
			_observe(out)
		"rumour":
			if str(out["belief_state"]) == "unknown":
				out["belief_state"] = "rumoured"
		_:
			return {"ok": false, "state": s,
				"reason": "unknown_event"}
	return {"ok": true, "state": out}

static func surface(s: Dictionary) -> Dictionary:
	# Player/fortress surface from belief only, never
	# live truth. Undiscovered and rumoured animals
	# present exactly like an absent animal.
	var b := str(s["belief_state"])
	if b in ["unknown", "rumoured", "dead_known"]:
		return {"listed": false, "counted": false,
			"orderable": false, "label": "",
			"known_pregnant": false,
			"known_training": "",
			"known_gelded": false}
	return {"listed": true, "counted": true,
		"orderable": b == "owned",
		"pending_only": b in ["missing",
			"believed_dead"],
		"label": str(s["species"]),
		"belief_state": b,
		"known_pregnant": bool(s["known_pregnant"]),
		"known_training": str(s["known_training"]),
		"known_gelded": bool(s["known_gelded"])}

static func totals(states: Array) -> Dictionary:
	# Aggregates inside the same ceiling as rows.
	var listed := 0
	var orderable := 0
	var ids: Array = []
	for s in states:
		var sf := surface(s)
		if bool(sf["listed"]):
			listed += 1
			ids.append(int(s["animal_id"]))
		if bool(sf["orderable"]):
			orderable += 1
	ids.sort()
	return {"listed": listed, "counted": listed,
		"orderable": orderable, "row_ids": ids}

static func bulk_order(s: Dictionary,
		action: String) -> Dictionary:
	var b := str(s["belief_state"])
	if b == "owned":
		return {"ok": true, "executed": true,
			"pending": false, "state": s,
			"action": action}
	if b in ["missing", "believed_dead"]:
		var out := _dup(s)
		out["pending_orders"].append(action)
		return {"ok": true, "executed": false,
			"pending": true, "state": out,
			"action": action}
	# Undiscovered, rumoured, dead-known and absent
	# targets: identical NCND refusal.
	return {"ok": false, "executed": false,
		"pending": false, "state": s,
		"wording": REFUSAL}
