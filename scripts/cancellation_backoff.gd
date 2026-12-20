class_name CancellationBackoff
extends RefCounted
## Prompt 12.30 — Cancellation backoff by reason class and
## recovery latency. SOLE OWNER of retry cadence/backoff by reason
## class, recovery-latency bound, filter-none gamelog ruling at
## announcement/scheduling-contract layer only. Genuine:
## announcements.txt:117 CANCEL_JOB A_D:D_D (display, no pause,
## no recenter, no BOX); :62/:63 DIG_CANCEL_WARM/DAMP A_D:D_D:P:R
## cited 12.28. No backoff/retry token anywhere in genuine
## data/init: every cadence below is interim. 12.5 cancellation
## catalogue + per-tick-retry ban, 12.13 filter, 12.25
## displacement, 12.24 threat lifecycle, 12.27 ghost, 12.18
## FOOD_WARNING, 12.21 cascade-timer row, 6.14 fixture cited
## never restated. PARTIAL under VRF-12.30-cancellation-backoff.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.30-cancellation-backoff"
const GENUINE := {
	"cancel_job_token": true, "cancel_job_dd": true,
	"cancel_job_pause": false, "cancel_job_box": false,
	"backoff_token": false, "retry_token": false,
	"cadence_evidenced": false, "latency_evidenced": false,
	"filter_none_evidenced": false,
}
# class: [initial_delay_ticks, growth, cap_ticks, reset]
const ROWS := {
	"unreachable_target": [100, "x2", 1200, "blocker_clears+manual_redesignation"],
	"forbidden_or_unavailable_item": [50, "x2", 600, "blocker_clears+manual_redesignation"],
	"dangerous_terrain": [200, "x2", 2400, "blocker_clears_only"],
	"interrupted_by_threat": [25, "x2", 300, "threat_departed_12_24+manual_redesignation"],
	"worker_unavailable": [50, "x2", 600, "worker_available+manual_redesignation"],
}
# recovery job class: latency bound ticks after blocker clears
const RECOVERY := {"burial": 100, "memorial": 100, "food_hauling": 100}
static func row(cls: String) -> Dictionary:
	if cls not in ROWS:
		return {"ok": false, "reason": "unknown reason class"}
	var r: Array = ROWS[cls]
	return {"ok": true, "class": cls, "initial_delay": r[0],
		"growth": r[1], "cap": r[2], "reset": r[3],
		"per_tick_retry": false, "jitter": "none_no_stream_invented",
		"season_reset": false, "label": LABEL, "verify": VERIFY}
static func retry_delay(cls: String, attempt: int) -> Dictionary:
	var r := row(cls)
	if not r["ok"]:
		return r
	if attempt < 0:
		return {"ok": false, "reason": "negative attempt refused"}
	var d: int = r["initial_delay"]
	for i in attempt:
		d = mini(d * 2, r["cap"])
	return {"ok": true, "class": cls, "attempt": attempt,
		"delay": mini(d, r["cap"]), "label": LABEL, "verify": VERIFY}
static func latency(job_class: String, clearing_count: int) -> Dictionary:
	if job_class not in RECOVERY:
		return {"ok": false, "reason": "unknown recovery job class"}
	if clearing_count < 0:
		return {"ok": false, "reason": "negative clearing count refused"}
	# Bound holds idle; under mass-clear flood iteration order is
	# job-id ascending (determinism owners cited, never list
	# order) and each job is taken within bound of its turn, so
	# worst case bound + clearing_count ticks, printed not hidden.
	return {"ok": true, "class": job_class,
		"bound_ticks": RECOVERY[job_class],
		"flood_order": "job_id_ascending_determinism_cited",
		"flood_worst_ticks": RECOVERY[job_class] + clearing_count,
		"ghost_starvation": "12.27/12.18 cited",
		"label": LABEL, "verify": VERIFY}
static func filter_ruling(filter: String) -> Dictionary:
	# Discharged here, not carried: filter none (12.13 cited)
	# hides cancellation bottom lines, gamelog still records
	# CANCEL_JOB for every reason class, so blocked-recovery
	# signal is never silently lost; bottom/gamelog disagreement
	# under filter none is a printed hazard, labelled interim.
	match filter:
		"none":
			return {"ok": true, "class": "filter_none",
				"bottom_lines": "hidden_12_13_cited",
				"gamelog": "records_all_reason_classes",
				"agree": false, "blindness": "printed_hazard_not_silent",
				"label": LABEL, "verify": VERIFY}
		"all":
			return {"ok": true, "class": "filter_all",
				"bottom_lines": "shown", "gamelog": "records_all_reason_classes",
				"agree": true, "blindness": "none",
				"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": false, "reason": "unknown filter"}
static func census() -> Array:
	var rows := []
	for cls in ROWS:
		rows.append(row(cls))
	for jc in RECOVERY:
		rows.append(latency(jc, 0))
	rows.append(filter_ruling("none"))
	rows.append(filter_ruling("all"))
	return rows
