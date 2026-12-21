extends SceneTree
## Prompt 14.78 gate PASS PARTIAL VERIFY-251-01-F18-14-78-partitioning
const Owner = preload("res://scripts/scheduler_partition_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["boundary_rule_evidenced", "segment_assignment_evidenced", "remainder_handling_evidenced", "merge_rule_evidenced", "split_trigger_evidenced", "partition_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "labour_bind_evidenced", "manager_binds_evidenced", "hauling_binds_evidenced", "military_schedule_bind_evidenced", "cancel_suspended_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "monthly_schedule_cells_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["partitioning_census", "partitioning_tuple", "boundary_assignment", "remainder_merge_split_boundary", "hazard_labelling", "partitioning_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("partitioning census")
	if Owner.reachable("seasonal_schedule_divisions", "remainder_segment_handling"): fails.append("scoped impossible 1")
	if Owner.reachable("workshop_order_queues", "merge_rule"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_queue_segments", "boundary_rule") or not Owner.reachable("hauling_segments", "split_trigger"): fails.append("reachable forms")
	if Owner.reachable("lottery", "boundary_rule") or Owner.reachable("job_queue_segments", "sideways"): fails.append("unknown refused reachable")
	if Owner.partition(23, 10, "disjoint", true) != "partitioned_kind_disjoint_elements_23_full_segments_2_segment_size_10_remainder_3_stated_never_dropped": fails.append("partition remainder interim")
	if Owner.partition(20, 10, "disjoint", true) != "partitioned_kind_disjoint_elements_20_full_segments_2_segment_size_10_remainder_0_stated_never_dropped": fails.append("partition exact interim")
	if Owner.partition(5, 10, "flat", true) != "partitioned_kind_flat_elements_5_full_segments_0_segment_size_10_remainder_5_stated_never_dropped": fails.append("partition all remainder interim")
	if Owner.partition(0, 10, "disjoint", true) != "partitioned_empty_subject_stated_never_unpartitioned": fails.append("partition empty interim")
	if Owner.partition(23, 10, "none", true) != "no_partition_kind_none_elements_23_stated_never_unpartitioned": fails.append("partition none interim")
	if Owner.partition(23, 10, "disjoint", false) != "partition_refused_no_rowed_boundary_rule_nothing_partitioned_stated": fails.append("partition unrowed interim")
	if Owner.partition(23, 10, "sideways", true) != "partition_refused_unrowed_kind_nothing_partitioned_stated": fails.append("partition unrowed kind interim")
	if Owner.partition(-1, 10, "disjoint", true) != "refused" or Owner.partition(23, 0, "disjoint", true) != "refused": fails.append("partition refused")
	if Owner.assign(1, "disjoint") != "assigned_element_one_segment_kind_disjoint_stated": fails.append("assign one interim")
	if Owner.assign(2, "disjoint") != "assignment_refused_disjoint_element_in_2_segments_double_booking_stated": fails.append("assign double-booked interim")
	if Owner.assign(2, "overlapping") != "overlapping_element_in_2_segments_stated_never_disjoint": fails.append("assign overlapping interim")
	if Owner.assign(3, "nested") != "nested_element_in_3_segments_stated_never_overlapping": fails.append("assign nested interim")
	if Owner.assign(0, "disjoint") != "unpartitioned_element_no_segment_stated_never_remainder": fails.append("assign none interim")
	if Owner.assign(1, "none") != "no_partition_assignment_refused_stated_never_unpartitioned": fails.append("assign no-partition interim")
	if Owner.assign(-1, "disjoint") != "refused" or Owner.assign(1, "sideways") != "refused": fails.append("assign refused")
	if Owner.remainder(3, "held") != "remainder_segment_3_held_stated_never_unpartitioned": fails.append("remainder held interim")
	if Owner.remainder(3, "returned") != "remainder_segment_3_returned_stated_never_unpartitioned": fails.append("remainder returned interim")
	if Owner.remainder(3, "merged_back") != "remainder_segment_3_merged_back_stated_never_unpartitioned": fails.append("remainder merged back interim")
	if Owner.remainder(3, "released") != "remainder_segment_3_released_stated_never_unpartitioned": fails.append("remainder released interim")
	if Owner.remainder(3, "left_unpartitioned") != "remainder_segment_3_left_unpartitioned_stated_never_dropped": fails.append("remainder left interim")
	if Owner.remainder(0, "held") != "no_remainder_segment_stated_never_unpartitioned": fails.append("remainder none interim")
	if Owner.remainder(3, "sideways") != "refused" or Owner.remainder(-1, "held") != "refused": fails.append("remainder refused")
	if Owner.merge(3, true) != "merged_segments_3_into_one_stated_never_split": fails.append("merge interim")
	if Owner.merge(3, false) != "merge_refused_no_rowed_trigger_segments_3_stated_never_merged_silently": fails.append("merge unrowed interim")
	if Owner.merge(1, true) != "merge_refused_fewer_than_two_segments_stated_never_merged": fails.append("merge one interim")
	if Owner.merge(-1, true) != "refused": fails.append("merge refused")
	if Owner.split(25, 10) != "split_segment_25_past_trigger_10_into_3_stated_never_merged": fails.append("split interim")
	if Owner.split(20, 10) != "split_segment_20_past_trigger_10_into_2_stated_never_merged": fails.append("split exact interim")
	if Owner.split(10, 10) != "segment_10_at_or_under_trigger_10_stated_never_split": fails.append("split boundary interim")
	if Owner.split(4, 10) != "segment_4_at_or_under_trigger_10_stated_never_split": fails.append("split under interim")
	if Owner.split(25, 0) != "refused" or Owner.split(-1, 10) != "refused": fails.append("split refused")
	if Owner.boundary("no_subject") != "no_partitioned_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_partition_set") != "no_partition_set_absence_stated_never_blank": fails.append("boundary set interim")
	if Owner.boundary("no_boundary_rule") != "no_boundary_rule_absence_stated_nothing_partitioned": fails.append("boundary rule interim")
	if Owner.boundary("no_assignment_rule") != "no_segment_assignment_rule_absence_stated_nothing_assigned": fails.append("boundary assignment interim")
	if Owner.boundary("no_remainder") != "no_remainder_segment_absence_stated_never_blank": fails.append("boundary remainder interim")
	if Owner.boundary("no_partition") != "no_partition_kind_none_stated_never_unpartitioned": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("unpartitioned") == Owner.variant_state("partitioned") or Owner.variant_state("partitioned") == Owner.variant_state("disjoint"): fails.append("variants distinct")
	if Owner.variant_state("disjoint") == Owner.variant_state("overlapping") or Owner.variant_state("overlapping") == Owner.variant_state("nested"): fails.append("variants distinct 2")
	if Owner.variant_state("nested") == Owner.variant_state("remainder") or Owner.variant_state("remainder") == Owner.variant_state("merged"): fails.append("variants distinct 3")
	if Owner.variant_state("merged") == Owner.variant_state("split") or Owner.variant_state("split") == Owner.variant_state("no_partition"): fails.append("variants distinct 4")
	if Owner.variant_state("remainder") == Owner.variant_state("unpartitioned"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "partitioning_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_queue_segments", "partitioning")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean partitioning")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_78_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-251-01-F18-14-78-partitioning"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
