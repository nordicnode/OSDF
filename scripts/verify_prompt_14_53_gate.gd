extends SceneTree
## Prompt 14.53 gate PASS PARTIAL VERIFY-226-01-F18-14-53-failure
const Owner = preload("res://scripts/scheduler_failure_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["retry_bound_evidenced", "backoff_evidenced", "partial_work_preservation_evidenced", "degraded_mode_evidenced", "corruption_detection_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["cancel_job_announcement_evidenced", "dig_cancel_announcements_evidenced", "burrow_cancel_loop_evidenced", "construction_suspend_no_autoretry_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["failure_census", "failure_tuple", "assignment_and_cancellation", "recurring_worker_queue", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 40 or c["reachable"] != 36 or c["impossible"] != 4: fails.append("failure census")
	if Owner.reachable("job_cancellation", "degraded_operation") or Owner.reachable("worker_loss", "degraded_operation") or Owner.reachable("recurring_jobs", "corruption_detection") or Owner.reachable("queue_recovery", "partial_failure"): fails.append("scoped impossible")
	if not Owner.reachable("job_assignment", "retry_idempotence") or not Owner.reachable("queue_recovery", "corruption_detection") or not Owner.reachable("worker_loss", "recovery_invariant"): fails.append("reachable forms")
	if Owner.reachable("lottery", "retry_idempotence") or Owner.reachable("job_assignment", "sideways"): fails.append("unknown refused reachable")
	# Retry bounds interim exact boundaries.
	if Owner.retry_outcome("unreachable", 0) != "retry" or Owner.retry_outcome("unreachable", 2) != "retry" or Owner.retry_outcome("unreachable", 3) != "cancel_surfaced": fails.append("unreachable bound interim")
	if Owner.retry_outcome("worker_incapacitated", 4) != "retry" or Owner.retry_outcome("worker_incapacitated", 5) != "cancel_surfaced": fails.append("worker bound interim")
	if Owner.retry_outcome("interruption", 4) != "retry" or Owner.retry_outcome("interruption", 5) != "cancel_surfaced": fails.append("interruption bound interim")
	if Owner.retry_outcome("material_gone", 0) != "cancel_surfaced" or Owner.retry_outcome("construction_blocked", 0) != "suspend" or Owner.retry_outcome("construction_blocked", 9) != "suspend": fails.append("material construction interim")
	if Owner.retry_outcome("unreachable", -1) != "refused" or Owner.retry_outcome("lottery", 0) != "refused": fails.append("retry refused")
	# Backoff interim exact.
	if Owner.backoff_ticks(0) != 0 or Owner.backoff_ticks(1) != 100 or Owner.backoff_ticks(2) != 300 or Owner.backoff_ticks(3) != 700 or Owner.backoff_ticks(4) != 1200 or Owner.backoff_ticks(9) != 1200 or Owner.backoff_ticks(-1) != -1: fails.append("backoff interim")
	# Idempotence key stable interim.
	if Owner.idempotence_key(7, 2) != "7|2" or Owner.idempotence_key(-1, 0) != "refused" or Owner.idempotence_key(7, -1) != "refused": fails.append("idempotence key interim")
	# Partial work preserved exact interim.
	if Owner.partial_work_after_cancel(3, 10) != 3 or Owner.partial_work_after_cancel(0, 10) != 0 or Owner.partial_work_after_cancel(10, 10) != 10 or Owner.partial_work_after_cancel(11, 10) != -1 or Owner.partial_work_after_cancel(-1, 10) != -1: fails.append("partial work interim")
	# Release exactly once interim.
	if Owner.release_exactly_once(false) != "released" or Owner.release_exactly_once(true) != "refused": fails.append("release once interim")
	# Recurring backlog capped interim.
	if Owner.recurring_backlog(0) != 0 or Owner.recurring_backlog(1) != 1 or Owner.recurring_backlog(9) != 1 or Owner.recurring_backlog(-1) != -1: fails.append("backlog interim")
	if Owner.recurring_skipped(0) != 0 or Owner.recurring_skipped(1) != 0 or Owner.recurring_skipped(9) != 8 or Owner.recurring_skipped(-1) != -1: fails.append("skipped interim")
	if Owner.queue_mode(true) != "normal" or Owner.queue_mode(false) != "degraded_assignment_paused": fails.append("queue mode interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "failure_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment", "failure")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean failure")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_53_gate PASS PARTIAL census combinations 40 reachable 36 VERIFY-226-01-F18-14-53-failure"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
