extends SceneTree
## Prompt 14.62 gate PASS PARTIAL VERIFY-235-01-F18-14-62-capacity
const Owner = preload("res://scripts/scheduler_capacity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["job_queue_quota_evidenced", "workers_per_job_workshop_burrow_evidenced", "urgent_standing_reserve_evidenced", "waitlist_order_evidenced", "tool_workplace_contention_evidenced", "labour_pool_capacity_change_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["application_heap_cap_2000_evidenced", "workshop_profile_named_skill_evidenced", "manager_validation_evidenced", "quota_filled_announcement_evidenced", "cancel_job_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["capacity_census", "capacity_tuple", "queue_and_worker", "hauling_tool_cancelled", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 55 or c["reachable"] != 53 or c["impossible"] != 2: fails.append("capacity census")
	if Owner.reachable("cancelled_suspended_jobs", "expansion_contraction") or Owner.reachable("cancelled_suspended_jobs", "queueing_waiting"): fails.append("scoped impossible")
	if not Owner.reachable("hauling_queues", "queueing_waiting") or not Owner.reachable("worker_allocation", "allocation_reservation") or not Owner.reachable("cancelled_suspended_jobs", "capacity_recording"): fails.append("reachable forms")
	if Owner.reachable("lottery", "quota_limit") or Owner.reachable("hauling_queues", "sideways"): fails.append("unknown refused reachable")
	if Owner.application_round(0) != "processed_0_deferred_0" or Owner.application_round(2000) != "processed_2000_deferred_0": fails.append("heap cap genuine")
	if Owner.application_round(2001) != "processed_2000_deferred_1" or Owner.application_round(5000) != "processed_2000_deferred_3000": fails.append("heap overflow interim")
	if Owner.application_round(-1) != "refused": fails.append("heap refused interim")
	if Owner.headroom(10, 4) != 6 or Owner.headroom(10, 10) != 0 or Owner.headroom(10, 13) != -3: fails.append("headroom interim")
	if Owner.headroom(-1, 0) != -999999 or Owner.headroom(10, -1) != -999999: fails.append("headroom refused interim")
	if Owner.capacity_kind(false, 0) != "no_capacity_stated_not_unlimited" or Owner.capacity_kind(true, 0) != "zero_quota" or Owner.capacity_kind(true, 7) != "quota_7" or Owner.capacity_kind(true, -1) != "refused": fails.append("capacity kind interim")
	if Owner.capacity_state(10, 4, 2) != "under_capacity_headroom_6" or Owner.capacity_state(10, 9, 2) != "reserved_headroom_1": fails.append("capacity state interim")
	if Owner.capacity_state(10, 10, 2) != "at_capacity" or Owner.capacity_state(10, 13, 2) != "over_capacity_excess_3": fails.append("at over interim")
	if Owner.capacity_state(10, 4, 11) != "refused" or Owner.capacity_state(-1, 0, 0) != "refused": fails.append("capacity state refused interim")
	if Owner.admit(10, 7, 2, false) != "admitted_unreserved" or Owner.admit(10, 8, 2, false) != "waitlisted_reserve_held_stated": fails.append("admit ordinary interim")
	if Owner.admit(10, 9, 2, true) != "admitted_from_stated_reserve" or Owner.admit(10, 10, 2, true) != "waitlisted_at_capacity": fails.append("admit urgent interim")
	if Owner.admit(10, 11, 2, true) != "waitlisted_at_capacity" or Owner.admit(10, 4, 11, false) != "refused": fails.append("admit refused interim")
	if Owner.waitlist_admit(3, 0) != "admitted_from_waitlist" or Owner.waitlist_admit(3, 2) != "admitted_from_waitlist": fails.append("waitlist admit interim")
	if Owner.waitlist_admit(3, 3) != "waitlisted_position_3" or Owner.waitlist_admit(0, 0) != "refused_no_headroom" or Owner.waitlist_admit(-1, 0) != "refused": fails.append("waitlist refused interim")
	if Owner.allocate(false) != "allocated" or Owner.allocate(true) != "refused_double_allocation": fails.append("double allocation interim")
	if Owner.release_on_cancel(true, true) != "worker_and_tool_reservations_released" or Owner.release_on_cancel(true, false) != "worker_reservation_released": fails.append("release interim")
	if Owner.release_on_cancel(false, true) != "tool_reservation_released" or Owner.release_on_cancel(false, false) != "no_reservation_stated": fails.append("release stated interim")
	if Owner.capacity_change(10, 14, 6) != "expanded_headroom_8" or Owner.capacity_change(14, 10, 6) != "contracted_headroom_4": fails.append("capacity change interim")
	if Owner.capacity_change(14, 10, 12) != "contracted_over_allocated_excess_2" or Owner.capacity_change(10, 10, 6) != "unchanged_headroom_4": fails.append("capacity excess interim")
	if Owner.capacity_change(-1, 10, 0) != "refused": fails.append("capacity change refused interim")
	if Owner.pool_change(20, 12, 30) != "pool_expanded_headroom_18" or Owner.pool_change(30, 12, 20) != "pool_contracted_headroom_8": fails.append("pool change interim")
	if Owner.pool_change(30, 25, 20) != "over_allocated_recorded_excess_5" or Owner.pool_change(20, 12, 20) != "pool_unchanged_headroom_8": fails.append("pool excess interim")
	if Owner.pool_change(20, -1, 20) != "refused": fails.append("pool refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "capacity_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling_queues", "capacity")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean capacity")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_62_gate PASS PARTIAL census combinations 55 reachable 53 VERIFY-235-01-F18-14-62-capacity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
