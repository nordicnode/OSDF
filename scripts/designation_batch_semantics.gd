extends RefCounted
## Prompt 9.7 sole owner: rectangle designation batch/scale
## semantics. 9.4 geometry, 9.3/9.5 knowledge, 9.6 authority,
## 70.26 scale-tier template, 6.14 fixture cited, never
## restated. Genuine pins: interface.txt D_DESIGNATE and
## DESIGNATE_* binds; designations menu "-+: Set Priority
## 1234567" (player-set 1-7 priority). Job grain, batching,
## partial-application reporting and huge-rectangle limits
## unevidenced. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-34.18-scale"]
const GENUINE := {
	"designate_binds": true,
	"priority_1_to_7_menu": true,
	"job_grain_evidenced": false,
	"batching_evidenced": false,
	"partial_report_evidenced": false,
	"huge_limit_evidenced": false,
}
const CLASSES := ["valid", "refused", "mixed_terrain",
	"mixed_ownership", "unrevealed"]
const SIZES := ["small", "huge"]
const TRANSITIONS := ["apply", "partial_refuse", "materialise",
	"cancel_part", "cancel_all"]

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		for s in SIZES:
			for t in TRANSITIONS:
				rows.append(table_row(c, s, t))
	return rows

static func table_row(cls: String, size: String,
		transition: String) -> Dictionary:
	if cls not in CLASSES or size not in SIZES \
			or transition not in TRANSITIONS:
		return {"ok": false, "reason": "unknown row"}
	return {
		"ok": true, "class": cls, "size": size,
		"transition": transition,
		"tuple": "70.26 scale-tier template cited; 9.4 host " +
			"cited; 9.3/9.5/9.6 neighbours cited; 6.14 " +
			"fixture cited",
		"grain": "per-tile individual at every size, no " +
			"aggregate job, no queued batches, interim",
		"cadence_tier": "materialises at apply tick, no " +
			"cadence tier change by size, interim",
		"materialise": "one job per applied tile at apply, " +
			"priority 1-7 carried per tile, interim",
		"dematerialise": "cancel removes exactly the named " +
			"tiles' jobs, same per-tile grain, interim",
		"loss_ledger": "no field lost: tile, designation, " +
			"priority and refusal reason accounted per " +
			"tile; remainder none, interim",
		"boundary": "count is a tally over individuals, " +
			"never a pool replacing them, interim",
		"conservation": "tiles = jobs created + refusals " +
			"by reason, at every step, interim",
		"actions": "apply per tile granted; apply as " +
			"aggregate refused; apply in batches refused; " +
			"report refusal granted aggregate by entitled " +
			"reason; cancel at per-tile grain granted, " +
			"interim",
		"observable": "applied and refused tallies and job " +
			"list reconcile exactly; no detail finer than " +
			"per-tile grain, interim",
		"hazards": "repaired-interim: tiles vanishing into " +
			"aggregate jobs, partial refusal unreported, " +
			"cancellation grain contradicting job grain " +
			"are all repaired, interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Conservation check: every designated tile is exactly one
## job or one refusal with a reason. No remainder, no cap.
static func reconcile(tiles: int, jobs: int,
		refusals: Dictionary) -> Dictionary:
	if tiles < 0 or jobs < 0:
		return {"ok": false, "reason": "negative count"}
	var refused := 0
	for k in refusals:
		if int(refusals[k]) < 0:
			return {"ok": false, "reason": "negative refusal"}
		refused += int(refusals[k])
	return {"ok": tiles == jobs + refused, "tiles": tiles,
		"jobs": jobs, "refused": refused,
		"remainder": tiles - jobs - refused}

## Apply: per-tile materialisation, priority validated 1-7,
## no size cap (huge rectangles obey identical grain).
static func apply_batch(tiles: int, refused: int,
		priority: int) -> Dictionary:
	if tiles < 0 or refused < 0 or refused > tiles:
		return {"ok": false, "reason": "bad counts"}
	if priority < 1 or priority > 7:
		return {"ok": false, "reason": "priority outside 1-7"}
	return {"ok": true, "jobs": tiles - refused,
		"refused": refused, "priority": priority,
		"grain": "per-tile", "capped": false}

## Cancel part or all: removes exactly named jobs, tally
## still reconciles with refusals unchanged.
static func cancel(jobs: int, cancel_tiles: int) -> Dictionary:
	if jobs < 0 or cancel_tiles < 0 or cancel_tiles > jobs:
		return {"ok": false, "reason": "bad cancel"}
	return {"ok": true, "jobs": jobs - cancel_tiles,
		"cancelled": cancel_tiles, "grain": "per-tile"}
