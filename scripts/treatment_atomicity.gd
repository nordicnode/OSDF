extends RefCounted
## Prompt 19.46 sole owner: concurrent treatment
## atomicity (patient/supply claim, double-dose
## exclusion, loser fate). Host 19.4 owns the health
## screen, patients, treatment and supplies, cited
## never restated; neighbours 19.40 and 18.14 cited,
## not re-audited. Concurrency rows use the single
## template owned by Prompt 70.31 (operation or
## reader and host, actors, processing-order key,
## read basis per step, atomic unit and observable
## intermediates, claim winner and loser fate, queue
## timing and chain bound, exactly-once scope,
## permutation invariance or stated order-dependence,
## VERIFY ID and interim label), cited never
## redefined; registers 140.19/444.16 cited by label
## only. Built before 70.31 lands: labelled interim,
## PARTIAL naming 70.31 and
## VERIFY-39.11-19-46-concurrency; every row
## candidate interim project-chosen non-classic while
## open. No remembered classic tick order, winner,
## snapshot, atomicity or queue rule is baked in.
##
## Exact-DF evidence first (genuine 0.47.05):
## interface.txt pins D_STATUS z,
## D_STATUS_OVERALL_HEALTH_RECENTER r,
## A_STATUS_HEALTH and UNITVIEW_HEALTH; ref45 shows
## no Health tab without a chief, and the 19.4 health
## surface shows patients and supply counts with no
## claim, double-dose or loser marker, so none is
## invented -- a veteran would spot one instantly.
## No genuine staging pins whether classic treatment
## claims patient, part and supplies together,
## whether two treaters can both apply, or the loser
## fate, so those cells stay interim behind the
## VERIFY row.
const REGISTER_IDS := ["VERIFY-39.11-19-46-concurrency"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.31"
const LABEL := "candidate interim project-chosen non-classic"
const TREATMENTS := ["diagnosis", "dressing",
	"surgery", "suturing", "bone_setting",
	"traction", "crutch", "rest"]
const PAIRINGS := ["two_treaters_same_part",
	"two_treaters_different_parts",
	"treater_and_queued_order"]
const STATE_CHANGES := ["none", "amputated",
	"closed", "healed", "dead"]
# Supply units one application consumes, interim.
const SUPPLY_NEED := {"diagnosis": 0, "dressing": 1,
	"surgery": 1, "suturing": 1, "bone_setting": 1,
	"traction": 1, "crutch": 1, "rest": 0}
# Surgery claims the whole part; other part
# treatments exclude only their own double dose.
const PART_EXCLUSIVE := ["surgery"]
const HAZARDS := [
	"supplies consumed twice for one treatment: " \
		+ "repaired interim (patient, body part " \
		+ "and supplies are claimed together " \
		+ "before consumption; supplies are " \
		+ "consumed once, at application, by " \
		+ "the winning claim only, never once " \
		+ "per contender; gate asserts one " \
		+ "consumption from one stack under " \
		+ "two treaters)",
	"double application where rows allow one: " \
		+ "repaired interim (the same treatment " \
		+ "on the same part admits exactly one " \
		+ "claim; both-apply occurs only on " \
		+ "different parts, where the combined " \
		+ "effect is one application per part; " \
		+ "a second application of a committed " \
		+ "claim is refused)",
	"the winner decided by unprinted unit-list " \
		+ "order: repaired interim (same-tick " \
		+ "treaters resolve by the printed tie " \
		+ "key (tick, ready_tick, job_id, " \
		+ "actor_id) citing Prompt 14.5; " \
		+ "permuting treater, patient or job " \
		+ "list order changes neither winner " \
		+ "nor consumed supplies, asserted in " \
		+ "the gate)",
]
static func _impossible(treatment: String,
		pairing: String, change: String) -> String:
	if change == "dead" and treatment == "diagnosis":
		return "impossible: a dead patient is not " \
			+ "diagnosed; the claim is refused " \
			+ "at claim, no supply is touched"
	if change == "amputated" \
			and pairing == "two_treaters_different_parts" \
			and treatment in ["rest", "diagnosis"]:
		return "impossible: " + treatment \
			+ " claims the patient, not a part, " \
			+ "so a different-parts pairing " \
			+ "cannot arise for it"
	return ""
static func tuple_for(treatment: String,
		pairing: String, change: String) -> Dictionary:
	var both := pairing \
		== "two_treaters_different_parts"
	return {
		"operation_reader": treatment \
			+ " application against " + pairing \
			+ " with mid-treatment change " \
			+ change,
		"host": "19.4 health screen, patients, " \
			+ "treatment and supplies (cited, " \
			+ "restated none)",
		"actors": "the treating dwarf, the " \
			+ "competing treater or queued order " \
			+ "where the pairing names one, the " \
			+ "patient",
		"processing_order_key": "(tick, " \
			+ "ready_tick, job_id, actor_id), " \
			+ "same-tick tie key citing Prompt " \
			+ "14.5; unit-list order never " \
			+ "decides",
		"read_basis": "claim reads patient, part " \
			+ "state and unclaimed supply " \
			+ "quantity at the claim step only; " \
			+ "application reads the claim's own " \
			+ "reserved set, never a re-scan",
		"atomic_unit": "patient, body part and " \
			+ "supplies claimed together before " \
			+ "consumption; application and " \
			+ "supply consumption commit " \
			+ "together, no observable " \
			+ "intermediate between them",
		"observable_intermediates": "claimed " \
			+ "state at step boundaries only; a " \
			+ "half-applied treatment is never " \
			+ "observable, pausable, savable or " \
			+ "exportable",
		"claim_unit": "patient and body part " \
			+ "for " + treatment \
			+ (", whole part exclusive" \
				if treatment in PART_EXCLUSIVE \
				else ", double dose of the same " \
					+ "treatment excluded") \
			+ ", plus " \
			+ str(int(SUPPLY_NEED[treatment])) \
			+ " supply unit(s) from the stack",
		"claim_winner": ("both apply: one " \
			+ "application per part, combined " \
			+ "effect is the two part " \
			+ "treatments, supplies consumed " \
			+ "once per application" if both \
			else "exactly one treater wins " \
				+ "under the processing-order " \
				+ "key; no steal of a claimed " \
				+ "patient, part or supply unit"),
		"loser_fate": ("no loser: both claims " \
			+ "stand on their own parts" if both \
			else "loser claims nothing, releases " \
				+ "any partial claim exactly " \
				+ "once, and waits queued with " \
				+ "the contested part named; " \
				+ "re-entering the surface never " \
				+ "enqueues a second copy"),
		"queue_timing": "queued loser is " \
			+ "reconsidered only when the " \
			+ "winning claim commits or is " \
			+ "released; chain bound 1, " \
			+ "resubmission coalesces",
		"exactly_once": "one application and one " \
			+ "supply consumption per winning " \
			+ "claim; release of a reservation " \
			+ "exactly once; pause or save " \
			+ "between claim and application " \
			+ "preserves the claim exactly once",
		"stale_target_fate": ("no state change: " \
			+ "the rowed application proceeds" \
			if change == "none" else \
			"target " + change \
			+ " mid-treatment cancels the " \
			+ "claim before application: " \
			+ "reservation released exactly " \
			+ "once, supplies unconsumed, no " \
			+ "treatment lands on a state that " \
			+ "no longer exists, stale target " \
			+ "named"),
		"permutation_invariance": "permuting " \
			+ "unit, patient or job list order " \
			+ "changes neither winner nor " \
			+ "consumed supplies",
		"feedback_surface": "the winning treater " \
			+ "visibly treats the patient; the " \
			+ "loser visibly waits or takes " \
			+ "other work; no claim, odds or " \
			+ "loser marker is shown, matching " \
			+ "the 19.4 surface",
		"verify_id": REGISTER_IDS[0],
		"interim_label": LABEL,
		"template_owner": TEMPLATE_OWNER,
		"registers": "140.19, 444.16 (cited by " \
			+ "label only)",
		"impossible": _impossible(treatment,
			pairing, change),
	}
static func census() -> Array:
	var out: Array = []
	for t in TREATMENTS:
		for p in PAIRINGS:
			for c in STATE_CHANGES:
				out.append(tuple_for(t, p, c))
	return out
# --- mechanical model ---
# state: {patient_id, parts:{part:state},
# supply_qty, reserved, consumed, claims:{job_id:
# claim}, applications:[], queue:[]}
static func new_state(patient_id: int,
		parts: Dictionary, supply_qty: int) -> Dictionary:
	return {"patient_id": patient_id,
		"parts": parts.duplicate(true),
		"supply_qty": supply_qty, "reserved": 0,
		"consumed": 0, "claims": {},
		"applications": [], "queue": [],
		"released": []}
static func _sort_jobs(jobs: Array) -> Array:
	var out := jobs.duplicate()
	out.sort_custom(func(a, b):
		for k in ["tick", "ready_tick", "job_id",
				"actor_id"]:
			if int(a.get(k, 0)) != int(b.get(k, 0)):
				return int(a.get(k, 0)) \
					< int(b.get(k, 0))
		return false)
	return out
static func _conflict(state: Dictionary,
		job: Dictionary) -> String:
	for cid in state["claims"]:
		var c: Dictionary = state["claims"][cid]
		if str(c["part"]) != str(job["part"]):
			continue
		if str(c["treatment"]) \
				== str(job["treatment"]):
			return "double_dose:" + str(job["part"])
		if str(c["treatment"]) in PART_EXCLUSIVE \
				or str(job["treatment"]) \
					in PART_EXCLUSIVE:
			return "part_claimed:" + str(job["part"])
	return ""
static func submit(state: Dictionary,
		jobs: Array) -> Dictionary:
	var results := {}
	for job in _sort_jobs(jobs):
		var jid := str(int(job["job_id"]))
		if state["claims"].has(jid) \
				or jid in state["queue"]:
			results[jid] = {"ok": true,
				"coalesced": true}
			continue
		var treatment := str(job["treatment"])
		var part := str(job["part"])
		if not TREATMENTS.has(treatment) \
				or not state["parts"].has(part):
			results[jid] = {"ok": false,
				"reason": "unknown_target"}
			continue
		var pstate := str(state["parts"][part])
		if pstate in ["amputated", "dead"] \
				or (pstate == "dead" \
					and treatment == "diagnosis"):
			results[jid] = {"ok": false,
				"reason": "stale_target:" + pstate}
			continue
		var conflict := _conflict(state, job)
		var need := int(SUPPLY_NEED[treatment])
		if conflict != "" or int(state["supply_qty"]) \
				- int(state["reserved"]) < need:
			state["queue"].append(jid)
			results[jid] = {"ok": false,
				"queued": true,
				"reason": conflict if conflict != "" \
					else "supply_shortage"}
			continue
		state["reserved"] = int(state["reserved"]) \
			+ need
		state["claims"][jid] = {
			"job_id": int(job["job_id"]),
			"actor_id": int(job["actor_id"]),
			"treatment": treatment, "part": part,
			"need": need, "applied": false}
		results[jid] = {"ok": true, "claimed": true,
			"actor_id": int(job["actor_id"])}
	return results
static func _release(state: Dictionary,
		jid: String, why: String) -> Dictionary:
	if not state["claims"].has(jid):
		return {"ok": false,
			"reason": "no_claim:" + jid}
	var c: Dictionary = state["claims"][jid]
	state["reserved"] = int(state["reserved"]) \
		- int(c["need"])
	state["claims"].erase(jid)
	state["released"].append(jid + ":" + why)
	return {"ok": true, "released": jid,
		"why": why, "supplies_returned": int(c["need"])}
static func cancel(state: Dictionary,
		job_id: int) -> Dictionary:
	var jid := str(job_id)
	if jid in state["queue"]:
		state["queue"].erase(jid)
		return {"ok": true, "dequeued": jid}
	return _release(state, jid, "cancelled")
static func change_target(state: Dictionary,
		part: String, new_state: String) -> Dictionary:
	if not state["parts"].has(part):
		return {"ok": false, "reason": "unknown_part"}
	state["parts"][part] = new_state
	var cancelled: Array = []
	if new_state in ["amputated", "closed",
			"healed", "dead"]:
		for jid in state["claims"].keys():
			var c: Dictionary = state["claims"][jid]
			if str(c["part"]) == part \
					or new_state == "dead":
				_release(state, jid,
					"stale_target:" + new_state)
				cancelled.append(jid)
	return {"ok": true, "part": part,
		"state": new_state, "cancelled": cancelled}
static func apply_claim(state: Dictionary,
		job_id: int) -> Dictionary:
	var jid := str(job_id)
	if not state["claims"].has(jid):
		return {"ok": false,
			"reason": "no_claim:" + jid}
	var c: Dictionary = state["claims"][jid]
	var pstate := str(state["parts"][str(c["part"])])
	if pstate in ["amputated", "closed", "healed",
			"dead"]:
		_release(state, jid, "stale_target:" + pstate)
		return {"ok": false,
			"reason": "stale_target:" + pstate}
	state["reserved"] = int(state["reserved"]) \
		- int(c["need"])
	state["supply_qty"] = int(state["supply_qty"]) \
		- int(c["need"])
	state["consumed"] = int(state["consumed"]) \
		+ int(c["need"])
	state["applications"].append({
		"job_id": job_id,
		"actor_id": int(c["actor_id"]),
		"treatment": str(c["treatment"]),
		"part": str(c["part"]),
		"supplies": int(c["need"])})
	state["claims"].erase(jid)
	return {"ok": true, "applied": jid,
		"supplies_consumed": int(c["need"])}
static func save_state(state: Dictionary) -> String:
	return JSON.stringify(state)
static func load_state(text: String) -> Dictionary:
	var v: Variant = JSON.parse_string(text)
	return v if v is Dictionary else {}
