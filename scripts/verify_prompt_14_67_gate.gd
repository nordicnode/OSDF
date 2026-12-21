extends SceneTree
## Prompt 14.67 gate PASS PARTIAL VERIFY-240-01-F18-14-67-custody
const Owner = preload("res://scripts/scheduler_custody_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["holder_custodian_evidenced", "custody_kind_evidenced", "acquisition_mode_evidenced", "transfer_handover_evidenced", "loss_seizure_theft_evidenced", "contested_claim_resolution_evidenced", "reclaim_return_evidenced", "custody_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_buildjob_binds_evidenced", "cancel_job_announcements_evidenced", "job_auction_single_holder_outline_evidenced", "suspend_repeat_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["custody_census", "custody_tuple", "acquisition_transfer", "loss_contest_reclaim", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("custody census")
	if Owner.reachable("cancelled_schedule", "acquisition_mode") or Owner.reachable("suspended_schedule", "transfer_handover"): fails.append("scoped impossible")
	if not Owner.reachable("due_task", "contested_claim_resolution") or not Owner.reachable("recurring_schedule", "holder_custodian"): fails.append("reachable forms")
	if Owner.reachable("lottery", "custody_kind") or Owner.reachable("due_task", "sideways"): fails.append("unknown refused reachable")
	if Owner.acquire("", "worker_a", "assignment") != "acquired_by_worker_a_via_assignment": fails.append("acquire interim")
	if Owner.acquire("worker_a", "worker_b", "assignment") != "acquisition_refused_held_by_worker_a_contested_stated": fails.append("second holder refused")
	if Owner.acquire("worker_a", "worker_a", "assignment") != "already_held_by_worker_a_stated": fails.append("already held interim")
	if Owner.acquire("", "", "assignment") != "refused" or Owner.acquire("", "w", "sideways") != "refused": fails.append("acquire refused")
	if Owner.transfer("queue", "worker_a", true, false) != "transferred_queue_to_worker_a_payload_timing_together": fails.append("transfer interim")
	if Owner.transfer("queue", "worker_a", false, false) != "transfer_refused_custody_stays_queue_stated": fails.append("transfer refused interim")
	if Owner.transfer("queue", "worker_a", true, true) != "transfer_interrupted_custody_stays_queue_stated": fails.append("transfer interrupted interim")
	if Owner.transfer("queue", "queue", true, false) != "refused" or Owner.transfer("", "w", true, false) != "refused": fails.append("transfer refused")
	if Owner.holder_loss("holder_died", "w") != "released_to_queue_holder_died_stated": fails.append("holder died interim")
	if Owner.holder_loss("cancelled", "w") != "custody_closed_cancelled_reclaims_nothing": fails.append("cancelled interim")
	if Owner.holder_loss("abandoned", "w") == Owner.holder_loss("seized", "w"): fails.append("abandoned seized distinct")
	if Owner.holder_loss("timer_expired_unheld", "timer") != "expired_unheld_stated_no_holder_invented": fails.append("expired unheld interim")
	if Owner.holder_loss("sideways", "w") != "refused" or Owner.holder_loss("holder_died", "") != "refused": fails.append("holder loss refused")
	if Owner.contest([10, 30, 20]) != "contest_winner_1_losers_recorded_2": fails.append("contest interim")
	if Owner.contest([30, 30]) != "contest_winner_0_losers_recorded_1": fails.append("contest tie earliest")
	if Owner.contest([]) != "refused": fails.append("contest refused")
	if Owner.reclaim(true, false, false) != "reclaimed_on_surviving_claim_stated": fails.append("reclaim interim")
	if Owner.reclaim(false, false, false) != "reclaim_refused_no_surviving_claim_stated": fails.append("reclaim no claim interim")
	if Owner.reclaim(true, true, false) != "reclaim_refused_cancelled_reclaims_nothing": fails.append("reclaim cancelled interim")
	if Owner.reclaim(true, false, true) != "reclaimed_substitute_returned_stated_never_original": fails.append("reclaim substitute interim")
	if Owner.recurring_between_firings(0) != "held_by_schedule_between_firings_stated": fails.append("recurring held interim")
	if Owner.recurring_between_firings(1) != "one_pending_instance_held_stated" or Owner.recurring_between_firings(2) != "refused_backlog_above_one_pending": fails.append("recurring pending interim")
	if Owner.recurring_between_firings(-1) != "refused": fails.append("recurring refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("possessed") == Owner.variant_state("owned") or Owner.variant_state("claimed") == Owner.variant_state("contested"): fails.append("variants distinct")
	if Owner.variant_state("abandoned") == Owner.variant_state("unheld") or Owner.variant_state("unheld") == Owner.variant_state("no_custody"): fails.append("variants distinct 2")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "custody_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("due_task", "custody")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean custody")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_67_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-240-01-F18-14-67-custody"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
