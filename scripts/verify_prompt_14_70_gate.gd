extends SceneTree
## Prompt 14.70 gate PASS PARTIAL VERIFY-243-01-F18-14-70-interruption
const Owner = preload("res://scripts/scheduler_interruption_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["suspension_point_evidenced", "saved_state_evidenced", "resumption_point_evidenced", "interruption_cost_evidenced", "nested_handling_evidenced", "interruption_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["suspend_building_bind_evidenced", "buildjob_now_bind_evidenced", "buildjob_suspend_bind_evidenced", "cancel_job_announcement_evidenced", "construction_suspended_announcement_evidenced", "need_cancel_thresholds_evidenced", "do_it_now_preemption_outline_evidenced", "manual_unsuspend_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["interruption_census", "interruption_tuple", "source_priority_suspension", "resumption_nesting", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("interruption census")
	if Owner.reachable("idle_worker_handling", "state_saved_on_suspension") or Owner.reachable("idle_worker_handling", "nested_interruption_handling"): fails.append("scoped impossible")
	if not Owner.reachable("workshop_queueing", "resumption_point") or not Owner.reachable("hauling_dispatch", "interruption_cost"): fails.append("reachable forms")
	if Owner.reachable("lottery", "interruption_source") or Owner.reachable("job_scheduling_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.interrupt("danger", 7, 4, false, false) != "preempted_by_danger_displaced_job_requeued_not_cancelled_one_holder_stated": fails.append("preempt interim")
	if Owner.interrupt("order", 4, 4, false, false) != "queued_source_priority_not_above_subject_stated": fails.append("equal queues interim")
	if Owner.interrupt("order", 3, 4, false, false) != "queued_source_priority_not_above_subject_stated": fails.append("lower queues interim")
	if Owner.interrupt("danger", 7, 4, true, false) != "queued_worker_carrying_not_snatched_stated": fails.append("carrying interim")
	if Owner.interrupt("danger", 7, 4, false, true) != "queued_subject_uninterruptible_source_danger_stated": fails.append("uninterruptible interim")
	if Owner.interrupt("sideways", 7, 4, false, false) != "interruption_refused_unrowed_source_stated": fails.append("unrowed source interim")
	if Owner.need_interrupt("hunger", 64999, true, false) != "busy_keeps_working_hunger_below_65000_stated": fails.append("hunger below interim")
	if Owner.need_interrupt("hunger", 65000, true, false) != "busy_job_cancelled_at_hunger_65000_stated": fails.append("hunger cancel interim")
	if Owner.need_interrupt("thirst", 35000, true, false) != "busy_job_cancelled_at_thirst_35000_stated": fails.append("thirst cancel interim")
	if Owner.need_interrupt("drowsiness", 65000, true, false) != "busy_job_cancelled_at_drowsiness_65000_stated": fails.append("sleep cancel interim")
	if Owner.need_interrupt("hunger", 100, true, true) != "quittable_job_left_for_hunger_counter_100_stated": fails.append("quittable interim")
	if Owner.need_interrupt("thirst", 22000, false, false) != "idle_decides_need_thirst_counter_22000_stated": fails.append("idle need interim")
	if Owner.need_interrupt("sideways", 1, true, false) != "refused" or Owner.need_interrupt("hunger", -1, true, false) != "refused": fails.append("need refused")
	if Owner.suspend("safe_boundary", 400, 2) != "suspended_at_safe_boundary_progress_400_inputs_2_saved_stated": fails.append("suspend interim")
	if Owner.suspend("immediately", 0, 0) != "suspended_at_immediately_progress_0_inputs_0_saved_stated": fails.append("suspend immediate interim")
	if Owner.suspend("never", 400, 2) != "suspension_refused_never_point_stated": fails.append("suspend never interim")
	if Owner.suspend("sideways", 400, 2) != "suspension_refused_unrowed_point_stated": fails.append("suspend unrowed interim")
	if Owner.suspend("safe_boundary", 1001, 0) != "refused" or Owner.suspend("safe_boundary", 0, -1) != "refused": fails.append("suspend refused")
	if Owner.resume("continue", "manual_unsuspend", true, 400) != "resumed_continue_from_progress_400_on_manual_unsuspend_stated": fails.append("resume continue interim")
	if Owner.resume("restart", "requeue", true, 400) != "resumed_restart_progress_400_discarded_stated": fails.append("resume restart interim")
	if Owner.resume("compensate", "settlement", true, 400) != "compensated_partial_progress_400_credited_stated_never_completed": fails.append("compensate interim")
	if Owner.resume("abandon", "destruction", true, 400) != "abandoned_closed_stated_never_completes": fails.append("abandon interim")
	if Owner.resume("continue", "manual_unsuspend", false, 400) != "resumption_refused_prerequisites_vanished_stated_never_resumed": fails.append("resume vanished interim")
	if Owner.resume("continue", "", true, 400) != "resumption_refused_no_trigger_stated": fails.append("resume no trigger interim")
	if Owner.resume("sideways", "x", true, 400) != "resumption_refused_unrowed_path_stated": fails.append("resume unrowed interim")
	if Owner.resume("continue", "x", true, 1001) != "refused": fails.append("resume refused")
	if Owner.nest(0, false) != "no_nesting_single_suspension_stated": fails.append("nest none interim")
	if Owner.nest(2, false) != "nested_depth_2_resumes_last_in_first_out_stated": fails.append("nest interim")
	if Owner.nest(8, false) != "nested_depth_8_resumes_last_in_first_out_stated": fails.append("nest cap interim")
	if Owner.nest(9, false) != "nesting_refused_depth_9_above_cap_8_stated": fails.append("nest above cap interim")
	if Owner.nest(2, true) != "outer_abandoned_inner_depth_2_abandoned_stated_never_completes": fails.append("nest outer abandoned interim")
	if Owner.nest(-1, false) != "refused": fails.append("nest refused")
	if Owner.cost("continue", 400) != "cost_continue_50_permille_stated": fails.append("cost continue interim")
	if Owner.cost("compensate", 400) != "cost_compensate_600_permille_unfinished_stated": fails.append("cost compensate interim")
	if Owner.cost("restart", 400) != "cost_restart_400_permille_discarded_stated": fails.append("cost restart interim")
	if Owner.cost("abandon", 400) != "cost_abandon_400_permille_lost_stated": fails.append("cost abandon interim")
	if Owner.cost("sideways", 400) != "refused" or Owner.cost("continue", -1) != "refused": fails.append("cost refused")
	if Owner.boundary("workshop_destroyed") != "queue_entry_abandoned_stated_never_completes": fails.append("boundary destroyed interim")
	if Owner.boundary("holder_died") != "job_requeued_one_holder_stated": fails.append("boundary holder interim")
	if Owner.boundary("no_source") != "no_interrupting_source_absence_stated_never_blank": fails.append("boundary source interim")
	if Owner.boundary("no_resumption_path") != "no_resumption_path_absence_stated_never_blank": fails.append("boundary resumption interim")
	if Owner.boundary("no_interruption") != "no_interruption_stated_never_interrupted": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("running") == Owner.variant_state("interrupted") or Owner.variant_state("interrupted") == Owner.variant_state("preempted"): fails.append("variants distinct")
	if Owner.variant_state("suspended") == Owner.variant_state("resumed") or Owner.variant_state("resumed") == Owner.variant_state("restarted"): fails.append("variants distinct 2")
	if Owner.variant_state("abandoned") == Owner.variant_state("compensated") or Owner.variant_state("uninterruptible") == Owner.variant_state("running"): fails.append("variants distinct 3")
	if Owner.variant_state("no_interruption") == Owner.variant_state("running"): fails.append("variants distinct 4")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "interruption_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_scheduling_assignment", "interruption")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean interruption")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_70_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-243-01-F18-14-70-interruption"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
