extends RefCounted
## Prompt 2.41: tile contention forms. Sole owner of
## contenders and contested claim, priority,
## arbitration, winner/loser, fairness and starvation
## for tiles. Host Prompt 2.40 cited, restated none.
## Template Prompt 70.64 cited, never redefined;
## registers 140.49/444.46 by label only;
## synchronisation 68, dependency 60, selection 50,
## authority 52, capacity 56, obligation 53,
## failure 47, absence 43, provenance 48 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-69-01-F16-2-41-contention.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names only SETUP_RECLAIM, DESIGNATE_CLAIM,
## DESIGNATE_UNCLAIM and D_MILITARY_EQUIP_PRIORITY
## binds, MOOD_BUILDING_CLAIMED announcement token
## and process PRIORITY in init.txt; no contending
## subjects, contested resource, contention kind,
## claim strength, arbitration rule, winner/loser
## outcome, queueing/fairness rule, starvation or
## deadlock handling or recording rule for tiles is
## claimed, and those tokens are not generalised.

const VERIFY_ID := \
	"VERIFY-69-01-F16-2-41-contention"
const SURFACES := ["tile_occupancy",
	"tile_designation", "building_placement",
	"item_placement", "creature_movement",
	"fluid_occupation",
	"digging_channeling_designation"]
const TRANSITIONS := ["claim", "contest",
	"arbitrate", "preempt", "release"]
const VARIANTS := ["uncontested", "contested",
	"won", "lost", "queued", "preempted",
	"starved", "deadlocked", "no_contention"]
const KINDS := ["exclusive", "shared", "queued",
	"preemptive", "none"]
const SUBJECT_KINDS := ["creature", "item_stack",
	"building", "designation", "fluid", "plant"]
const ARBITRATION_RULES := ["highest_priority",
	"first_arrival", "ageing"]
const LOSER_HANDLINGS := ["queue", "retry",
	"abandon", "compensate"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "contending_subjects",
	"contested_resource_or_claim", "contention_kind",
	"claim_strength_or_priority",
	"arbitration_rule", "winner_loser_outcome",
	"queueing_and_fairness_rule",
	"starvation_or_deadlock_handling",
	"contention_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_contention":
		return "no contention rowed, so no " \
			+ transition + " is invented; " \
			+ "no-contention distinct from " \
			+ "uncontested and deadlocked, and " \
			+ "the surface prints its " \
			+ "no-contention row explicitly"
	if variant == "uncontested" and transition \
			in ["arbitrate", "preempt"]:
		return "a single uncontested claimant " \
			+ "has no rival to " + transition \
			+ " against; arbitration and " \
			+ "preemption invented contrary " \
			+ "to rows refused"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for variant in VARIANTS:
				var reason := _impossible(
					transition, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + transition
						+ "/" + variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on " + surface
						+ " via " + transition
						+ "; uncontested distinct "
						+ "contested, contested "
						+ "distinct won, won "
						+ "distinct lost, lost "
						+ "distinct queued, queued "
						+ "distinct preempted, "
						+ "preempted distinct "
						+ "starved, starved distinct "
						+ "deadlocked, deadlocked "
						+ "distinct no-contention, "
						+ "queued distinct starved",
					"outcome": variant,
					"contending_subjects":
						"creature, item stack, "
						+ "building, designation, "
						+ "fluid or plant claiming "
						+ "the same tile as rowed "
						+ "for " + surface
						+ "; absence of a "
						+ "contender stated in "
						+ "words, never assumed, "
						+ "dependency 60 cited",
					"contested_resource_or_claim":
						"rowed tile resource or "
						+ "claim; absence stated "
						+ "in words, never blank",
					"contention_kind":
						"exclusive, shared, "
						+ "queued, preemptive or "
						+ "none as rowed, never "
						+ "blended or unnamed; "
						+ "absence of contention "
						+ "stated explicitly",
					"claim_strength_or_priority":
						"rowed strength each "
						+ "contender carries "
						+ "before it counts; a "
						+ "contender counted "
						+ "without it refused, "
						+ "selection 50 and "
						+ "authority 52 cited",
					"arbitration_rule":
						"rowed rule deciding "
						+ "rival claims, never "
						+ "arrival order alone "
						+ "unless rowed; a winner "
						+ "by an unrowed rule "
						+ "refused",
					"winner_loser_outcome":
						"what the winner gets, "
						+ "what the loser retains "
						+ "and whether the loser "
						+ "queues, retries, "
						+ "abandons or is "
						+ "compensated; queued "
						+ "strictly apart from lost",
					"queueing_and_fairness_rule":
						"rowed ordering, ageing "
						+ "while waiting and "
						+ "starvation bound past "
						+ "which queued counts "
						+ "starved, capacity 56 "
						+ "and obligation 53 cited",
					"starvation_or_deadlock_handling":
						"starvation bound and "
						+ "deadlock cycle "
						+ "detection with the "
						+ "yielding claim rowed; "
						+ "starved strictly apart "
						+ "from deadlocked, "
						+ "failure 47 and absence "
						+ "43 cited",
					"contention_recording":
						"claim, arbitration, "
						+ "preemption, starvation "
						+ "and deadlock events "
						+ "recorded where rowed, "
						+ "surviving save/load/"
						+ "transform/transfer and "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors, "rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"claims": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, cid: String,
		surface: String, kind: String,
		resource: String, arbitration: String,
		starvation_bound: int, preempt_cost: int,
		loser_handling: String) -> Dictionary:
	if state["claims"].has(cid):
		return _refuse("duplicate contention id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed contention kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_contention(state, cid,
			surface)
	if resource == "":
		return _refuse("contested resource or "
			+ "claim must be rowed; absence "
			+ "stated, never blank")
	if arbitration not in ARBITRATION_RULES:
		return _refuse("unrowed arbitration rule; "
			+ "a winner declared by it refused")
	if starvation_bound <= 0:
		return _refuse("starvation bound invented "
			+ "contrary to rows refused")
	if preempt_cost < 0:
		return _refuse("preemption cost invented "
			+ "contrary to rows refused")
	if loser_handling not in LOSER_HANDLINGS:
		return _refuse("unrowed loser handling")
	state["claims"][cid] = {
		"id": cid, "surface": surface,
		"kind": kind, "resource": resource,
		"arbitration": arbitration,
		"starvation_bound": starvation_bound,
		"preempt_cost": preempt_cost,
		"loser_handling": loser_handling,
		"contenders": {}, "holders": [],
		"queue": [], "variant": "uncontested",
		"arbitration_rule_used": "",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "uncontested"}


static func define_no_contention(
		state: Dictionary, cid: String,
		surface: String) -> Dictionary:
	if state["claims"].has(cid):
		return _refuse("duplicate contention id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["claims"][cid] = {
		"id": cid, "surface": surface,
		"kind": "none",
		"resource":
			"absent: no contested resource rowed",
		"arbitration": "highest_priority",
		"starvation_bound": 0, "preempt_cost": 0,
		"loser_handling": "abandon",
		"contenders": {}, "holders": [],
		"queue": [], "variant": "no_contention",
		"arbitration_rule_used": "",
		"events": ["no_contention"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_contention"}


static func _entry(state: Dictionary,
		cid: String) -> Dictionary:
	return state["claims"].get(cid, {})


static func claim(state: Dictionary, cid: String,
		subject: String, subject_kind: String,
		strength: int, arrival: int,
		waits_on: String = "") -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if e["variant"] == "no_contention":
		return _refuse("no contention rowed; no "
			+ "claim invented, no-contention "
			+ "distinct from uncontested")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed contending subject "
			+ "kind; subjects are rowed, never "
			+ "assumed")
	if strength <= 0:
		return _refuse("contender counted without "
			+ "its rowed claim strength refused")
	if e["contenders"].has(subject):
		return _refuse("duplicate contender")
	e["contenders"][subject] = {
		"kind": subject_kind, "strength": strength,
		"arrival": arrival, "waited": 0,
		"state": "contested", "waits_on": waits_on,
		"retained": "claim retained pending "
			+ "arbitration",
	}
	e["events"].append("claim:" + subject)
	if e["contenders"].size() == 1 and \
			e["holders"].is_empty():
		e["variant"] = "uncontested"
	else:
		e["variant"] = "contested"
	return {"ok": true, "outcome": e["variant"]}


static func _rank(e: Dictionary,
		subject: String) -> Array:
	var c: Dictionary = e["contenders"][subject]
	match e["arbitration"]:
		"first_arrival":
			return [-int(c["arrival"]),
				int(c["strength"])]
		"ageing":
			return [int(c["strength"])
				+ int(c["waited"]),
				-int(c["arrival"])]
		_:
			return [int(c["strength"]),
				-int(c["arrival"])]


static func arbitrate(state: Dictionary,
		cid: String, rule: String) -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if e["variant"] == "no_contention":
		return _refuse("no contention rowed; no "
			+ "arbitration invented")
	if rule != e["arbitration"]:
		return _refuse("winner declared by an "
			+ "unrowed arbitration rule refused")
	var pending: Array = []
	for subject in e["contenders"]:
		if e["contenders"][subject]["state"] \
				in ["contested", "queued",
					"starved"]:
			pending.append(subject)
	if pending.is_empty():
		return _refuse("no contender to arbitrate")
	pending.sort_custom(func(a, b):
		return _rank(e, a) > _rank(e, b))
	e["arbitration_rule_used"] = rule
	if e["kind"] == "shared":
		for subject in pending:
			e["contenders"][subject]["state"] = "won"
			if subject not in e["holders"]:
				e["holders"].append(subject)
		e["variant"] = "won"
		e["events"].append("shared_grant")
		return {"ok": true, "outcome": "won",
			"holders": e["holders"].duplicate()}
	if not e["holders"].is_empty():
		return _refuse("exclusive tile already "
			+ "held; two claimants both granted "
			+ "exclusive occupancy refused")
	var winner: String = pending[0]
	e["contenders"][winner]["state"] = "won"
	e["holders"] = [winner]
	e["queue"] = []
	for subject in pending.slice(1):
		if e["loser_handling"] == "queue" \
				or e["kind"] == "queued":
			e["contenders"][subject]["state"] = \
				"queued"
			e["contenders"][subject]["retained"] = \
				"queued claim retained, "
			e["contenders"][subject]["retained"] += \
				"queued distinct from lost"
			e["queue"].append(subject)
		else:
			e["contenders"][subject]["state"] = \
				"lost"
			e["contenders"][subject]["retained"] = \
				e["loser_handling"] \
				+ " as rowed; lost distinct " \
				+ "from queued"
	e["variant"] = "won"
	e["events"].append("won:" + winner)
	return {"ok": true, "outcome": "won",
		"winner": winner,
		"queue": e["queue"].duplicate()}


static func preempt(state: Dictionary,
		cid: String, subject: String,
		subject_kind: String, strength: int,
		arrival: int) -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if e["kind"] != "preemptive":
		return _refuse("preemption invented "
			+ "contrary to rows refused; no "
			+ "preemption where none is rowed")
	if e["holders"].is_empty():
		return _refuse("no holder to preempt")
	if strength <= 0:
		return _refuse("contender counted without "
			+ "its rowed claim strength refused")
	var holder: String = e["holders"][0]
	if strength <= int(
			e["contenders"][holder]["strength"]):
		return _refuse("preemption only by a "
			+ "stronger rowed claim; equal or "
			+ "weaker refused")
	var r := claim(state, cid, subject,
		subject_kind, strength, arrival)
	if not r["ok"]:
		return r
	e["contenders"][holder]["state"] = "preempted"
	e["contenders"][holder]["retained"] = \
		"restoration queued at rowed cost " \
		+ str(e["preempt_cost"]) \
		+ "; preempted distinct from lost"
	if holder not in e["queue"]:
		e["queue"].append(holder)
	e["contenders"][subject]["state"] = "won"
	e["holders"] = [subject]
	e["variant"] = "preempted"
	e["events"].append("preempted:" + holder
		+ ":by:" + subject + ":cost:"
		+ str(e["preempt_cost"]))
	return {"ok": true, "outcome": "preempted",
		"holder": subject, "preempted": holder,
		"cost": e["preempt_cost"]}


static func release(state: Dictionary,
		cid: String, subject: String) -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if subject not in e["holders"]:
		return _refuse("only a holder releases; "
			+ "a transient occupant claim never "
			+ "released starving a designation "
			+ "is the hazard, not a release")
	e["holders"].erase(subject)
	e["contenders"][subject]["state"] = "released"
	e["events"].append("released:" + subject)
	if e["queue"].is_empty():
		e["variant"] = "uncontested"
		return {"ok": true,
			"outcome": "uncontested"}
	var next: String = e["queue"].pop_front()
	e["contenders"][next]["state"] = "won"
	e["contenders"][next]["waited"] = 0
	e["holders"] = [next]
	e["variant"] = "won"
	e["events"].append("won_from_queue:" + next)
	return {"ok": true, "outcome": "won",
		"winner": next}


static func wait_ticks(state: Dictionary,
		cid: String, ticks: int) -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if ticks < 0:
		return _refuse("negative wait invented "
			+ "contrary to rows refused")
	var starved: Array = []
	for subject in e["queue"]:
		var c: Dictionary = e["contenders"][subject]
		c["waited"] = int(c["waited"]) + ticks
		if int(c["waited"]) > int(
				e["starvation_bound"]):
			c["state"] = "starved"
			starved.append(subject)
	if not starved.is_empty():
		e["variant"] = "starved"
		e["events"].append("starved:"
			+ ",".join(starved))
		return {"ok": true, "outcome": "starved",
			"starved": starved}
	return {"ok": true, "outcome": "queued",
		"queue": e["queue"].duplicate()}


static func detect_deadlock(state: Dictionary,
		cid: String) -> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	for start in e["contenders"]:
		var seen := {}
		var cur: String = start
		while cur != "" and \
				e["contenders"].has(cur):
			if seen.has(cur):
				e["variant"] = "deadlocked"
				var cycle: Array = seen.keys()
				var yielding: String = cycle[0]
				for subject in cycle:
					if int(e["contenders"]
							[subject]["strength"]) \
							< int(e["contenders"]
							[yielding]
							["strength"]):
						yielding = subject
				e["contenders"][yielding][
					"state"] = "lost"
				e["contenders"][yielding][
					"retained"] = \
					"yielded to break deadlock " \
					+ "as rowed; deadlocked " \
					+ "distinct from starved"
				e["events"].append(
					"deadlocked:yield:"
					+ yielding)
				return {"ok": true,
					"outcome": "deadlocked",
					"yielding": yielding}
			seen[cur] = true
			cur = e["contenders"][cur]["waits_on"]
	return {"ok": true, "outcome": e["variant"],
		"deadlocked": false}


static func present(state: Dictionary,
		cid: String, as_variant: String) \
		-> Dictionary:
	var e := _entry(state, cid)
	if e.is_empty():
		return _refuse("unknown contention")
	if as_variant not in VARIANTS:
		return _refuse("unrowed variant")
	if as_variant != e["variant"]:
		return _refuse("never present "
			+ e["variant"] + " as " + as_variant
			+ "; queued never lost, starved "
			+ "never deadlocked, no-contention "
			+ "never uncontested, interim never "
			+ "classic")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("claims"):
		return _refuse("forged save: no claims")
	for cid in saved["claims"]:
		var e: Dictionary = saved["claims"][cid]
		if e["kind"] in ["exclusive", "queued",
				"preemptive"] and \
				e["holders"].size() > 1:
			return _refuse("forged save: two "
				+ "claimants both granted "
				+ "exclusive occupancy of one "
				+ "tile")
		if e["kind"] == "none" and \
				not e["contenders"].is_empty():
			return _refuse("forged save: "
				+ "no-contention carrying "
				+ "contenders")
		if e["arbitration_rule_used"] != "" and \
				e["arbitration_rule_used"] \
				!= e["arbitration"]:
			return _refuse("forged save: winner "
				+ "declared by an unrowed "
				+ "arbitration rule")
		for subject in e["contenders"]:
			var c: Dictionary = \
				e["contenders"][subject]
			if int(c["strength"]) <= 0:
				return _refuse("forged save: "
					+ "contender without its "
					+ "rowed claim strength")
			if c["state"] == "queued" and \
					subject not in e["queue"]:
				return _refuse("forged save: "
					+ "queued presented as "
					+ "lost, absent from queue")
			if c["state"] == "starved" and \
					int(c["waited"]) <= int(
					e["starvation_bound"]):
				return _refuse("forged save: "
					+ "starved before its "
					+ "rowed bound")
	return {"ok": true, "state": saved.duplicate(true)}
