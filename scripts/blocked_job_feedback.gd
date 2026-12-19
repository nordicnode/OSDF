class_name BlockedJobFeedback
extends RefCounted
## Prompt 18.7 sole owner: blocked-job feedback, waiting /
## blocked / suspended visible states (extends 18.5).
## Exact evidence: ref 26-job-list viewed decent-sized - every
## unworked job shows grey "Inactive", no blocked marker, reason
## or ageing signal is pinned in genuine 0.47.05. So marking,
## ageing and announcement rows below are interim candidate
## project-chosen non-classic behind
## VRF-18.7-blocked-job-feedback (EVIDENCE, deadline before
## consumers rely on this insert). PARTIAL while open, never
## pass. Cites 18.5 entitlement, 12.23 cancellation reasons and
## 18.6 stale-row actions, never restated; no rival register.
const VRF := "VRF-18.7-blocked-job-feedback"
## Interim constants, unpinned: blockage must persist this long
## before the visible state flips (hysteresis vs path retries),
## clear this long before returning to waiting, announce once
## per episode after AGE_TICKS, re-announce no sooner than
## REPEAT_TICKS, evaluation on a fixed cadence.
const CONFIRM_TICKS := 100
const CLEAR_TICKS := 50
const AGE_TICKS := 1200
const REPEAT_TICKS := 12000
const EVAL_CADENCE := 25
const STATES := ["waiting", "blocked", "suspended"]
## One row per blockage class. marker/reason are the interim
## jobs-list forms; reason_unentitled is the degraded form when
## the true cause is undiscovered (18.5): it never names the
## material, workshop or worker, and unreachable vs absent are
## indistinguishable unentitled. announce=false rows print
## their silence as a ruling.
const ROWS: Array[Dictionary] = [
	{"class": "waiting", "marker": "", "announce": false,
		"reason": "", "reason_unentitled": "",
		"differs": "inputs/worker en route; Inactive only"},
	{"class": "unreachable_material", "marker": "[blocked]",
		"announce": true,
		"reason": "material unreachable",
		"reason_unentitled": "material unavailable",
		"differs": "marked blocked, not merely Inactive"},
	{"class": "forbidden_item", "marker": "[blocked]",
		"announce": true,
		"reason": "material forbidden",
		"reason_unentitled": "material unavailable",
		"differs": "marked blocked; unforbid clears it"},
	{"class": "no_path_to_site", "marker": "[blocked]",
		"announce": true,
		"reason": "no path to site",
		"reason_unentitled": "site unavailable",
		"differs": "marked blocked; sealed layout unmapped"},
	{"class": "no_eligible_worker", "marker": "[blocked]",
		"announce": true,
		"reason": "no eligible worker",
		"reason_unentitled": "no eligible worker",
		"differs": "marked blocked, labour cause named"},
	{"class": "suspended_player", "marker": "[suspended]",
		"announce": false,
		"reason": "suspended",
		"reason_unentitled": "suspended",
		"differs": "player act only; never announced"},
	{"class": "suspended_system", "marker": "[suspended]",
		"announce": false,
		"reason": "suspended",
		"reason_unentitled": "suspended",
		"differs": "system act only; never announced"},
]

static func row_for(cls: String) -> Dictionary:
	for r in ROWS:
		if str(r["class"]) == cls:
			return r
	return ROWS[0]

## Classify from staged/live facts. Suspended is entered only
## by its acts (suspended flags set by player/system suspend),
## never inferred from blockage.
static func classify(job: Dictionary, facts: Dictionary) -> String:
	if bool(job.get("suspended", false)):
		return "suspended_system" if bool(facts.get(
			"suspended_by_system", false)) else "suspended_player"
	if bool(facts.get("material_forbidden", false)):
		return "forbidden_item"
	if bool(facts.get("material_unreachable", false)):
		return "unreachable_material"
	if bool(facts.get("no_path", false)):
		return "no_path_to_site"
	if int(job.get("assigned_id", 0)) <= 0 and int(facts.get(
			"eligible_workers", 1)) <= 0:
		return "no_eligible_worker"
	return "waiting"

static func state_of_class(cls: String) -> String:
	if cls == "waiting":
		return "waiting"
	if cls.begins_with("suspended"):
		return "suspended"
	return "blocked"

## Entitlement-degraded reason (18.5). entitled=false whenever
## the material/site/worker behind the cause is undiscovered;
## the degraded form names nothing hidden.
static func reason(cls: String, entitled: bool = true) -> String:
	var r := row_for(cls)
	return str(r["reason"] if entitled else r["reason_unentitled"])

static func row_form(job: Dictionary, facts: Dictionary,
		entitled: bool = true) -> Dictionary:
	var cls := classify(job, facts)
	var r := row_for(cls)
	return {"state": state_of_class(cls), "class": cls,
		"marker": str(r["marker"]),
		"reason": reason(cls, entitled)}

## Visible-state machine with hysteresis. tracker is per-job
## state carried by the caller: {state, class, since,
## clear_since, announced_at, episode}. Evaluation only on
## EVAL_CADENCE boundaries, so per-tick path retries cannot
## oscillate the visible state. Suspended flips immediately
## on its acts and only on them.
static func evaluate(job: Dictionary, facts: Dictionary,
		tick: int, tracker: Dictionary) -> Dictionary:
	var cls := classify(job, facts)
	var want := state_of_class(cls)
	if tracker.is_empty():
		tracker = {"state": "waiting", "class": "waiting",
			"since": tick, "clear_since": -1,
			"announced_at": -1, "episode": 0}
	var cur := str(tracker["state"])
	if want == "suspended" or cur == "suspended":
		if want != cur:
			tracker["state"] = want
			tracker["class"] = cls
			tracker["since"] = tick
			tracker["clear_since"] = -1
			if want == "blocked":
				tracker["episode"] = int(tracker["episode"]) + 1
				tracker["announced_at"] = -1
		return tracker
	if tick % EVAL_CADENCE != 0:
		return tracker
	if want == "blocked" and cur == "waiting":
		if str(tracker["class"]) != cls:
			tracker["class"] = cls
			tracker["since"] = tick
		elif tick - int(tracker["since"]) >= CONFIRM_TICKS:
			tracker["state"] = "blocked"
			tracker["episode"] = int(tracker["episode"]) + 1
			tracker["announced_at"] = -1
			tracker["clear_since"] = -1
	elif want == "blocked" and cur == "blocked":
		tracker["class"] = cls
		tracker["clear_since"] = -1
	elif want == "waiting" and cur == "blocked":
		if int(tracker["clear_since"]) < 0:
			tracker["clear_since"] = tick
		elif tick - int(tracker["clear_since"]) >= CLEAR_TICKS:
			tracker["state"] = "waiting"
			tracker["class"] = "waiting"
			tracker["since"] = tick
			tracker["clear_since"] = -1
	elif want == "waiting":
		tracker["class"] = "waiting"
		tracker["since"] = tick
	return tracker

## Ageing announcements due at tick. entries: [{job, facts,
## tracker, entitled, cause_key}]. One signal per
## (class, cause_key) coalescing every due job, with count
## and job ids still inspectable; per-job announce once per
## episode, re-announce only after REPEAT_TICKS. Suspended
## and waiting never announce (silence is the ruling).
static func announcements_due(entries: Array, tick: int) -> Array:
	var groups := {}
	for e in entries:
		var tracker: Dictionary = e["tracker"]
		if str(tracker.get("state", "")) != "blocked":
			continue
		var cls := str(tracker.get("class", ""))
		if not bool(row_for(cls)["announce"]):
			continue
		var blocked_since := int(tracker.get("since", tick))
		if tick - blocked_since < AGE_TICKS:
			continue
		var last := int(tracker.get("announced_at", -1))
		if last >= 0 and tick - last < REPEAT_TICKS:
			continue
		var key := cls + "|" + str(e.get("cause_key", ""))
		if not groups.has(key):
			groups[key] = {"class": cls,
				"reason": reason(cls, bool(e.get("entitled", true))),
				"job_ids": [], "count": 0}
		groups[key]["job_ids"].append(int(e["job"].get("id", 0)))
		groups[key]["count"] = int(groups[key]["count"]) + 1
		tracker["announced_at"] = tick
	var out: Array = []
	for k in groups.keys():
		out.append(groups[k])
	return out

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if ROWS.size() != 7:
		errs.append("row count")
	for r in ROWS:
		if str(r["class"]) != "waiting" and str(r["marker"]) == "":
			errs.append("unmarked class " + str(r["class"]))
		if str(r["reason_unentitled"]) == "" and \
				str(r["class"]) != "waiting":
			errs.append("no degraded reason " + str(r["class"]))
	if CONFIRM_TICKS <= 0 or CLEAR_TICKS <= 0 or \
			AGE_TICKS <= CONFIRM_TICKS or \
			REPEAT_TICKS <= AGE_TICKS:
		errs.append("timing order")
	return errs
