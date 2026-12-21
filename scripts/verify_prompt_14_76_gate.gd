extends SceneTree
## Prompt 14.76 gate PASS PARTIAL VERIFY-249-01-F18-14-76-allocation
const Owner = preload("res://scripts/scheduler_allocation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["share_quota_values_evidenced", "rotation_period_evidenced", "remainder_handling_evidenced", "over_allocation_handling_evidenced", "reallocation_trigger_evidenced", "allocation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "manager_binds_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "cancel_suspended_announcements_evidenced", "quota_filled_announcement_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "caravan_seasons_evidenced", "manager_quantity_perpetual_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["allocation_census", "allocation_tuple", "distribution_share_quota", "reallocation_remainder_over_boundary", "hazard_labelling", "allocation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("allocation census")
	if Owner.reachable("siege_incident_timing", "share_or_quota"): fails.append("scoped impossible 1")
	if Owner.reachable("seasonal_periodic_event_timing", "over_allocation_handling"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_task_scheduling", "allocation_rule") or not Owner.reachable("tick_budget_distribution", "share_or_quota"): fails.append("reachable forms")
	if Owner.reachable("lottery", "allocation_rule") or Owner.reachable("job_task_scheduling", "sideways"): fails.append("unknown refused reachable")
	if Owner.distribute("exclusive_first", 100, 4, 60) != "allocated_exclusive_first_recipient_60_of_100_remainder_40_stated_never_shared": fails.append("distribute exclusive quota interim")
	if Owner.distribute("exclusive_first", 50, 4, 60) != "allocated_exclusive_first_recipient_50_of_50_remainder_0_stated_never_shared": fails.append("distribute exclusive whole interim")
	if Owner.distribute("shared_equal", 100, 4, 60) != "allocated_shared_equal_each_25_recipients_4_remainder_0_stated_never_unallocated": fails.append("distribute shared interim")
	if Owner.distribute("shared_equal", 103, 4, 60) != "allocated_shared_equal_each_25_recipients_4_remainder_3_stated_never_unallocated": fails.append("distribute shared remainder interim")
	if Owner.distribute("shared_equal", 400, 4, 60) != "allocated_shared_equal_each_60_recipients_4_remainder_160_stated_never_unallocated": fails.append("distribute shared quota cap interim")
	if Owner.distribute("sideways", 100, 4, 60) != "allocation_refused_unrowed_rule_nothing_allocated_stated": fails.append("distribute unrowed interim")
	if Owner.distribute("shared_equal", 100, 4, 0) != "allocation_refused_recipient_without_rowed_quota_stated": fails.append("distribute no quota interim")
	if Owner.distribute("shared_equal", -1, 4, 60) != "refused" or Owner.distribute("shared_equal", 100, 0, 60) != "refused": fails.append("distribute refused")
	if Owner.proportional_share(100, 1, 4) != "allocated_proportional_share_25_weight_1_of_4_rounding_remainder_stated_never_unallocated": fails.append("proportional interim")
	if Owner.proportional_share(103, 1, 4) != "allocated_proportional_share_25_weight_1_of_4_rounding_remainder_stated_never_unallocated": fails.append("proportional floor interim")
	if Owner.proportional_share(100, 0, 4) != "allocated_proportional_share_0_weight_0_of_4_rounding_remainder_stated_never_unallocated": fails.append("proportional zero interim")
	if Owner.proportional_share(100, 5, 4) != "refused" or Owner.proportional_share(100, 1, 0) != "refused": fails.append("proportional refused")
	if Owner.rotate(true, 0, 4, 99, 100) != "rotated_not_yet_holder_0_elapsed_99_inside_period_100_stated": fails.append("rotate early interim")
	if Owner.rotate(true, 0, 4, 100, 100) != "rotated_holder_1_steps_1_period_100_stated_never_reallocated": fails.append("rotate boundary interim")
	if Owner.rotate(true, 3, 4, 250, 100) != "rotated_holder_1_steps_2_period_100_stated_never_reallocated": fails.append("rotate wrap interim")
	if Owner.rotate(false, 0, 4, 10000, 100) != "rotation_refused_none_rowed_holder_keeps_share_stated": fails.append("rotate unrowed interim")
	if Owner.rotate(true, 4, 4, 100, 100) != "refused" or Owner.rotate(true, 0, 4, 100, 0) != "refused": fails.append("rotate refused")
	if Owner.reallocate(true, 30, true) != "reallocated_share_30_old_quota_released_before_new_counts_stated_never_rotated": fails.append("reallocate interim")
	if Owner.reallocate(true, 30, false) != "reallocation_refused_old_quota_still_blocks_remainder_stated": fails.append("reallocate blocked interim")
	if Owner.reallocate(false, 30, true) != "reallocation_refused_unrowed_trigger_share_stays_stated": fails.append("reallocate unrowed interim")
	if Owner.reallocate(true, -1, true) != "refused": fails.append("reallocate refused")
	if Owner.remainder_outcome("held", 3) != "remainder_3_held_stated_never_unallocated": fails.append("remainder held interim")
	if Owner.remainder_outcome("pooled", 3) != "remainder_3_pooled_stated_never_unallocated": fails.append("remainder pooled interim")
	if Owner.remainder_outcome("discarded", 0) != "remainder_0_discarded_stated_never_unallocated": fails.append("remainder discarded interim")
	if Owner.remainder_outcome("carried_forward", 3) != "remainder_3_carried_forward_stated_never_unallocated": fails.append("remainder carried interim")
	if Owner.remainder_outcome("stranded", 3) != "remainder_3_left_stranded_stated_never_unallocated": fails.append("remainder stranded interim")
	if Owner.remainder_outcome("sideways", 3) != "refused" or Owner.remainder_outcome("held", -1) != "refused": fails.append("remainder refused")
	if Owner.over_allocation(80, 100, "refuse") != "allocated_80_inside_capacity_100_stated_never_over_allocated": fails.append("over inside interim")
	if Owner.over_allocation(100, 100, "refuse") != "allocated_100_inside_capacity_100_stated_never_over_allocated": fails.append("over boundary interim")
	if Owner.over_allocation(130, 100, "refuse") != "over_allocated_excess_30_refused_stated_never_shared": fails.append("over refuse interim")
	if Owner.over_allocation(130, 100, "queue") != "over_allocated_excess_30_queued_stated_never_shared": fails.append("over queue interim")
	if Owner.over_allocation(130, 100, "scale_back") != "over_allocated_excess_30_scaled_back_to_capacity_100_stated_never_shared": fails.append("over scale interim")
	if Owner.over_allocation(130, 100, "withdraw") != "over_allocated_excess_30_withdrawn_stated_never_shared": fails.append("over withdraw interim")
	if Owner.over_allocation(130, 100, "allow") != "over_allocated_excess_30_allowed_past_bound_stated_never_shared": fails.append("over allow interim")
	if Owner.over_allocation(130, 100, "sideways") != "refused" or Owner.over_allocation(-1, 100, "refuse") != "refused": fails.append("over refused")
	if Owner.withdraw(20, "pool") != "withdrawn_released_20_returned_to_pool_stated_never_remainder": fails.append("withdraw pool interim")
	if Owner.withdraw(20, "remainder") != "withdrawn_released_20_to_remainder_stated_never_unallocated": fails.append("withdraw remainder interim")
	if Owner.withdraw(20, "discarded") != "withdrawn_released_20_discarded_stated_never_remainder": fails.append("withdraw discarded interim")
	if Owner.withdraw(20, "sideways") != "refused" or Owner.withdraw(-1, "pool") != "refused": fails.append("withdraw refused")
	if Owner.boundary("no_subject") != "no_allocated_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_pool") != "no_recipient_pool_absence_stated_never_blank": fails.append("boundary pool interim")
	if Owner.boundary("no_quota") != "no_share_or_quota_absence_stated_never_blank": fails.append("boundary quota interim")
	if Owner.boundary("no_rule") != "no_allocation_rule_absence_stated_nothing_allocated": fails.append("boundary rule interim")
	if Owner.boundary("no_trigger") != "no_reallocation_trigger_absence_stated_never_blank": fails.append("boundary trigger interim")
	if Owner.boundary("no_allocation") != "no_allocation_kind_none_stated_never_unallocated": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("unallocated") == Owner.variant_state("allocated") or Owner.variant_state("allocated") == Owner.variant_state("shared"): fails.append("variants distinct")
	if Owner.variant_state("shared") == Owner.variant_state("rotated") or Owner.variant_state("rotated") == Owner.variant_state("reallocated"): fails.append("variants distinct 2")
	if Owner.variant_state("reallocated") == Owner.variant_state("remainder") or Owner.variant_state("remainder") == Owner.variant_state("over_allocated"): fails.append("variants distinct 3")
	if Owner.variant_state("over_allocated") == Owner.variant_state("withdrawn") or Owner.variant_state("withdrawn") == Owner.variant_state("no_allocation"): fails.append("variants distinct 4")
	if Owner.variant_state("remainder") == Owner.variant_state("unallocated"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "allocation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_task_scheduling", "allocation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean allocation")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_76_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-249-01-F18-14-76-allocation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
