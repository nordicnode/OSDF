class_name BlockedJobArbitration
extends RefCounted
## Prompt 18.11 sole owner: blocked-job arbitration - wait,
## abandon, steal and player override per state. Cites 18.7 for
## every blocked state, 18.5 for ignorance rules and 18.8 for
## job identity, restates none of them. Timing/cadence cite
## 14.29-14.33 (retest cadence 14.30 in particular), agency and
## preemption cite 140.12/88.8, matrix cites 177.12, ladder and
## register cite 218.47/284.33, cadence register cites 286.14,
## intent record and ladder cite 379.5/373.8; those owners are
## cited, their tables never restated here.
## Exact-DF check first: ref 26-job-list and the fresh real
## 200x75 jobs capture show unworked jobs as grey "Inactive"
## with no wait/abandon/steal behaviour observable, and no
## staged genuine 0.47.05 record pins worker behaviour per
## blocked scope. Every row below is therefore candidate
## interim project-chosen non-classic behind
## VERIFY-31.11-blocked-arbitration. PARTIAL while open.
const VERIFY := "VERIFY-31.11-blocked-arbitration"
const FeedbackOwner = preload(
	"res://scripts/blocked_job_feedback.gd")
const STATES := ["waiting", "blocked", "suspended"]
const SCOPES := ["job_global", "worker_specific",
	"material", "path"]
const VERDICTS := ["wait_in_place",
	"wait_available_interim", "take_interim_and_return",
	"abandon_to_pool", "impossible"]
## Interim candidate constants, unpinned: retests align to the
## 18.7 evaluation cadence until 14.30 lands its own table
## (cited, not restated); a wait verdict escalates to abandon
## after this many consecutive blocked retests, aligning with
## the 18.7 ageing bound so feedback and arbitration agree.
const RETEST_CADENCE := 25
const ESCALATE_RETESTS := 48
## One row per state x scope. steal_lawful is a candidate
## interim ruling per scope; impossible rows print their
## reason, never omitted silently. Job identity through every
## verdict cites 18.8 (id+generation unchanged).
const MATRIX: Array[Dictionary] = [
	{"state": "waiting", "scope": "job_global",
		"verdict": "wait_available_interim",
		"steal_lawful": false,
		"why": "inputs/worker en route; not yet blocked"},
	{"state": "waiting", "scope": "worker_specific",
		"verdict": "impossible", "steal_lawful": false,
		"why": "known worker blocker promotes to blocked (18.7)"},
	{"state": "waiting", "scope": "material",
		"verdict": "impossible", "steal_lawful": false,
		"why": "known material blocker promotes to blocked (18.7)"},
	{"state": "waiting", "scope": "path",
		"verdict": "impossible", "steal_lawful": false,
		"why": "known path blocker promotes to blocked (18.7)"},
	{"state": "blocked", "scope": "job_global",
		"verdict": "abandon_to_pool", "steal_lawful": false,
		"why": "no worker can progress; release, job persists"},
	{"state": "blocked", "scope": "worker_specific",
		"verdict": "abandon_to_pool", "steal_lawful": true,
		"why": "blocker is this worker; eligible other may steal"},
	{"state": "blocked", "scope": "material",
		"verdict": "wait_available_interim",
		"steal_lawful": false,
		"why": "material may arrive or unforbid; claim retained"},
	{"state": "blocked", "scope": "path",
		"verdict": "take_interim_and_return",
		"steal_lawful": false,
		"why": "site path may clear; claim retained, work interim"},
	{"state": "suspended", "scope": "job_global",
		"verdict": "abandon_to_pool", "steal_lawful": false,
		"why": "suspension releases worker; unsuspend re-pools"},
	{"state": "suspended", "scope": "worker_specific",
		"verdict": "abandon_to_pool", "steal_lawful": false,
		"why": "suspension dominates scope; no steal while held"},
	{"state": "suspended", "scope": "material",
		"verdict": "abandon_to_pool", "steal_lawful": false,
		"why": "suspension dominates scope; no steal while held"},
	{"state": "suspended", "scope": "path",
		"verdict": "abandon_to_pool", "steal_lawful": false,
		"why": "suspension dominates scope; no steal while held"},
]
## Player override set per state: the offered set and the
## honoured set are this same printed set. Binding moment and
## retraction scope cite 14.33; cancellation hands agency and
## retry ownership to 12.46 by citation.
const OVERRIDES := {
	"waiting": ["cancel", "reassign", "suspend",
		"forbid_inputs"],
	"blocked": ["cancel", "reassign", "suspend",
		"forbid_inputs"],
	"suspended": ["cancel", "unsuspend", "forbid_inputs"],
}
const EARLY_EXITS := ["blocker_clears", "need_interrupt",
	"mood_preemption_12.45", "military_preemption_12.44",
	"player_override"]

static func row_for(state: String, scope: String) -> Dictionary:
	for r in MATRIX:
		if str(r["state"]) == state and str(r["scope"]) == scope:
			return r
	return {}

## Scope from staged/live facts. Worker-specific covers
## burrow, labour and personal path failure; material covers
## forbidden/unreachable inputs; path is a site path failure
## affecting every worker; anything else is job-global.
static func scope_of(facts: Dictionary) -> String:
	if bool(facts.get("worker_burrow_blocked", false)) \
			or bool(facts.get("worker_labour_blocked", false)) \
			or bool(facts.get("worker_path_failed", false)):
		return "worker_specific"
	if bool(facts.get("material_forbidden", false)) \
			or bool(facts.get("material_unreachable", false)):
		return "material"
	if bool(facts.get("no_path", false)):
		return "path"
	return "job_global"

static func next_retest(tick: int) -> int:
	# Retest cadence cites 14.30; interim alignment candidate.
	return tick + (RETEST_CADENCE - tick % RETEST_CADENCE)

## Arbitrate one job. facts carry blocker facts plus
## consecutive blocked retests for escalation. No verdict
## waits forever: wait rows carry a retest tick, early exits
## and an escalation bound; abandon rows return the job to
## the pool where retest continues (14.30, budget deferral
## may delay per 14.32, silent clearing caught at retest).
static func arbitrate(job: Dictionary, facts: Dictionary,
		tick: int) -> Dictionary:
	var bf: Dictionary = FeedbackOwner.row_form(job, facts)
	var state := str(bf["state"])
	var scope := scope_of(facts)
	var row := row_for(state, scope)
	var verdict := str(row.get("verdict", "impossible"))
	var retests := int(facts.get("blocked_retests", 0))
	var escalated := false
	if verdict in ["wait_available_interim",
			"take_interim_and_return"] \
			and state == "blocked" \
			and retests >= ESCALATE_RETESTS:
		verdict = "abandon_to_pool"
		escalated = true
	return {"state": state, "scope": scope,
		"verdict": verdict, "escalated": escalated,
		"steal_lawful": bool(row.get("steal_lawful", false))
			and state == "blocked",
		"retest_tick": next_retest(tick),
		"early_exits": EARLY_EXITS.duplicate(),
		"interim_qualifies":
			"work not needing the blocked material or site, "
			+ "lower priority than the blocked job",
		"interim_forfeits": false,
		"interim_return":
			"at the retest where the blocker clears, finish "
			+ "the current interim step, then return; a long "
			+ "interim job is abandoned to the pool instead",
		"observable":
			"feedback state 18.7, intent fields 16.11, "
			+ "list indicator 17.10",
		"job_id": int(job.get("id", 0)),
		"generation": int(job.get("generation", 0))}

## Apply a verdict: abandon releases the worker, job identity
## (18.8) and partial work persist; wait/interim retain the
## claim. Impossible verdicts change nothing.
static func apply_verdict(job: Dictionary,
		arb: Dictionary) -> Dictionary:
	if str(arb.get("verdict", "")) == "abandon_to_pool":
		job["assigned_id"] = 0
		return {"applied": true, "released": true}
	if str(arb.get("verdict", "")) == "impossible":
		return {"applied": false, "released": false}
	return {"applied": true, "released": false}

## Steal eligibility re-checks every gate that governed the
## original take: labour, burrow/alert, military, mood.
## Contention breaks under 14.31 (cited); interim candidate
## tie-break is lowest worker id. The displaced worker's
## intent fate cites 12.46.
static func steal_eligible(arb: Dictionary,
		worker: Dictionary) -> bool:
	if not bool(arb.get("steal_lawful", false)):
		return false
	return bool(worker.get("labour_enabled", false)) \
		and not bool(worker.get("burrow_blocked", false)) \
		and not bool(worker.get("alert_restricted", false)) \
		and not bool(worker.get("military_duty", false)) \
		and not bool(worker.get("mood_active", false))

static func steal(job: Dictionary, arb: Dictionary,
		candidates: Array) -> Dictionary:
	var eligible: Array = []
	for w in candidates:
		if steal_eligible(arb, w):
			eligible.append(w)
	if eligible.is_empty():
		return {"stolen": false, "worker_id": 0}
	eligible.sort_custom(func(a, b):
		return int(a.get("id", 0)) < int(b.get("id", 0)))
	var winner: Dictionary = eligible[0]
	job["assigned_id"] = int(winner.get("id", 0))
	return {"stolen": true,
		"worker_id": int(winner.get("id", 0)),
		"displaced_intent": "cites 12.46"}

## Player overrides: offered set == honoured set.
static func player_actions(state: String) -> Array:
	return (OVERRIDES.get(state, []) as Array).duplicate()

static func apply_override(job: Dictionary, state: String,
		action: String) -> Dictionary:
	if not player_actions(state).has(action):
		return {"applied": false,
			"reason": "not lawful in state " + state}
	match action:
		"cancel":
			job["cancelled"] = true
			job["assigned_id"] = 0
		"suspend":
			job["suspended"] = true
			job["assigned_id"] = 0
		"unsuspend":
			job["suspended"] = false
		"reassign":
			job["assigned_id"] = 0
		"forbid_inputs":
			job["material_forbidden"] = true
	return {"applied": true, "action": action,
		"identity": "job id+generation unchanged (18.8)",
		"partial_work": "retained on the job record"}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if MATRIX.size() != STATES.size() * SCOPES.size():
		errs.append("matrix incomplete")
	for s in STATES:
		for sc in SCOPES:
			var r := row_for(s, sc)
			if r.is_empty():
				errs.append("missing " + s + "/" + sc)
			elif not VERDICTS.has(str(r["verdict"])):
				errs.append("bad verdict " + s + "/" + sc)
			elif str(r["verdict"]) == "impossible" \
					and str(r["why"]).is_empty():
				errs.append("impossible without reason")
		if player_actions(s).is_empty():
			errs.append("no overrides " + s)
	if RETEST_CADENCE <= 0 or ESCALATE_RETESTS <= 0:
		errs.append("bounds")
	return errs
