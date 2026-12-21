extends SceneTree
## Prompt 14.63 gate PASS PARTIAL VERIFY-236-01-F18-14-63-reversibility
const Owner = preload("res://scripts/scheduler_reversibility_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["job_cancellation_undo_evidenced", "queue_position_restore_evidenced", "work_started_point_of_no_return_evidenced", "redo_identity_evidenced", "labour_reenable_resurrection_evidenced", "reserved_material_restore_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["designate_undo_x_evidenced", "buildjob_cancel_suspend_repeat_evidenced", "cancel_job_announcements_evidenced", "suspended_construction_manual_unsuspend_evidenced", "manager_cancelled_requeued_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["reversibility_census", "reversibility_tuple", "queue_cancel_suspend", "worker_labour_completion", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("reversibility census")
	if Owner.reachable("order_completion", "reversal_window") or Owner.reachable("order_completion", "reversal_of_reversal"): fails.append("scoped impossible")
	if not Owner.reachable("order_completion", "reversal_mode") or not Owner.reachable("job_cancellation_suspension", "reversal_window") or not Owner.reachable("labour_enabling_disabling", "retained_effects"): fails.append("reachable forms")
	if Owner.reachable("lottery", "reversal_mode") or Owner.reachable("worker_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.undo_cancel(0, false, false) != "restored_same_job_exact" or Owner.undo_cancel(1200, false, false) != "restored_same_job_exact": fails.append("undo window interim")
	if Owner.undo_cancel(1201, false, false) != "expired_window_reissue_as_new_job": fails.append("undo expired interim")
	if Owner.undo_cancel(0, true, false) != "irreversible_work_started_compensation_only": fails.append("point of no return interim")
	if Owner.undo_cancel(0, false, true) != "irreversible_materials_consumed_compensation_only" or Owner.undo_cancel(-1, false, false) != "refused": fails.append("materials consumed interim")
	if Owner.window_state(0) != "reversible_window_remaining_1200" or Owner.window_state(1200) != "reversible_window_remaining_0": fails.append("window state interim")
	if Owner.window_state(1201) != "expired_window" or Owner.window_state(-1) != "refused": fails.append("window expired interim")
	if Owner.restore_position(3, 10, 0) != "restored_exact_position_3": fails.append("restore exact interim")
	if Owner.restore_position(3, 10, 2) != "restored_approximate_position_5_behind_moved_up_2": fails.append("restore behind moved up interim")
	if Owner.restore_position(9, 10, 5) != "restored_approximate_position_10_behind_moved_up_5": fails.append("restore capped interim")
	if Owner.restore_position(11, 10, 0) != "refused" or Owner.restore_position(-1, 10, 0) != "refused": fails.append("restore refused interim")
	if Owner.resume_suspended(true, 4) != "resumed_same_job_reserved_4_once" or Owner.resume_suspended(false, 4) != "refused_not_suspended": fails.append("resume same job interim")
	if Owner.resume_suspended(true, -1) != "refused": fails.append("resume refused interim")
	if Owner.restore_reservations(4, 4) != "reserved_total_4_added_0" or Owner.restore_reservations(4, 1) != "reserved_total_4_added_3": fails.append("reservations not duplicated interim")
	if Owner.restore_reservations(4, 5) != "refused": fails.append("reservations refused interim")
	if Owner.unassign(true, 100, 40) != "prior_assignee_restored_retained_labour_100_travel_40": fails.append("unassign prior interim")
	if Owner.unassign(false, 100, 40) != "no_prior_assignee_retained_labour_100_travel_40" or Owner.unassign(true, -1, 0) != "refused": fails.append("unassign retained interim")
	if Owner.partial_restore(5, 5) != "restored_all_5" or Owner.partial_restore(5, 2) != "partially_restored_2_remaining_3": fails.append("partial restore interim")
	if Owner.partial_restore(5, 6) != "refused": fails.append("partial refused interim")
	if Owner.labour_reenable(3) != "future_assignment_only_cancelled_stay_cancelled_3" or Owner.labour_reenable(-1) != "refused": fails.append("labour reenable interim")
	if Owner.redo_completed(2, 6) != "reissued_new_job_products_retained_once_2_materials_not_returned_6": fails.append("redo reissue interim")
	if Owner.redo_completed(-1, 0) != "refused": fails.append("redo refused interim")
	if Owner.double_reversal(false) != "reversed_once_recorded" or Owner.double_reversal(true) != "refused_already_reversed": fails.append("double reversal interim")
	if Owner.exactness(false, true) != "exactly_restored" or Owner.exactness(true, false) != "compensated_not_restored": fails.append("exactness interim")
	if Owner.exactness(true, true) != "refused_compensated_is_not_exact" or Owner.exactness(false, false) != "no_reversal_stated": fails.append("exactness refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "reversibility_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("worker_assignment", "reversibility")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean reversibility")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_63_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-236-01-F18-14-63-reversibility"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
