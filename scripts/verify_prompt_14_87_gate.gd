extends SceneTree
## Prompt 14.87 gate PASS PARTIAL VERIFY-260-01-F18-14-87-saturation
const Owner = preload("res://scripts/scheduler_saturation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["saturated_subject_evidenced", "saturation_source_evidenced", "saturation_kind_evidenced", "onset_threshold_evidenced", "marginal_effect_rule_evidenced", "hard_cap_evidenced", "overflow_handling_evidenced", "relief_trigger_evidenced", "display_rule_evidenced", "saturation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_quantity_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["saturation_census", "saturation_tuple", "onset_marginal_rule", "cap_overflow_relief_boundary", "hazard_labelling", "saturation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("saturation census")
	if Owner.reachable("scheduled_order_totals", "overflow_handling"): fails.append("impossible 1")
	if Owner.reachable("labour_assignment_entries", "relief_trigger"): fails.append("impossible 2")
	if not Owner.reachable("job_task_queues", "saturation_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "saturation_kind") or Owner.reachable("job_task_queues", "sideways"): fails.append("unknown reachable")
	if Owner.onset(true, true, true) != "onset_rowed_source_kind_threshold_stated_never_diminishing": fails.append("onset")
	if Owner.onset(false, true, true) != "onset_refused_no_rowed_source_nothing_saturated_stated": fails.append("onset unrowed source")
	if Owner.onset(true, false, true) != "onset_refused_no_rowed_kind_nothing_saturated_stated": fails.append("onset unrowed kind")
	if Owner.onset(true, true, false) != "approaching_onset_unreached_stated_never_onset": fails.append("approaching")
	if Owner.diminish("onset", true, false) != "diminishing_rowed_marginal_rule_stated_never_saturated": fails.append("diminish")
	if Owner.diminish("diminishing", true, true) != "saturated_rowed_hard_cap_reached_stated_never_diminishing": fails.append("cap")
	if Owner.diminish("onset", false, false) != "diminish_refused_no_rowed_rule_case_held_stated_never_diminishing": fails.append("diminish unrowed")
	if Owner.diminish("relieved", true, false) != "diminish_refused_state_relieved_stated_never_diminishing": fails.append("diminish relieved")
	if Owner.diminish("sideways", true, false) != "refused": fails.append("diminish refused")
	if Owner.overflow("saturated", true) != "overflow_rowed_handling_stated_never_diminishing": fails.append("overflow")
	if Owner.overflow("saturated", false) != "overflow_refused_no_rowed_handling_held_saturated_stated_never_overflow": fails.append("overflow unrowed")
	if Owner.overflow("diminishing", true) != "overflow_refused_state_diminishing_stated_never_overflow": fails.append("overflow diminishing")
	if Owner.relieve("overflow", true, false) != "relieving_rowed_trigger_stated_never_relieved": fails.append("relieve")
	if Owner.relieve("relieving", true, true) != "relieved_rowed_floor_reached_stated_never_unsaturated": fails.append("relieved")
	if Owner.relieve("saturated", false, false) != "relief_refused_no_rowed_trigger_case_held_stated_never_relieving": fails.append("relief unrowed")
	if Owner.relieve("unsaturated", true, true) != "relief_refused_state_unsaturated_stated_never_relieved": fails.append("relief unsaturated")
	if Owner.boundary("no_subject") != "no_saturated_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_source") != "no_saturation_source_absence_stated_nothing_saturated": fails.append("b source")
	if Owner.boundary("no_kind") != "no_saturation_kind_absence_stated_nothing_saturated": fails.append("b kind")
	if Owner.boundary("no_onset") != "no_onset_threshold_absence_stated_never_onset": fails.append("b onset")
	if Owner.boundary("no_marginal_rule") != "no_marginal_effect_rule_absence_stated_never_diminishing": fails.append("b marginal")
	if Owner.boundary("no_cap") != "no_hard_cap_absence_stated_never_saturated": fails.append("b cap")
	if Owner.boundary("no_overflow") != "no_overflow_handling_absence_stated_never_overflow": fails.append("b overflow")
	if Owner.boundary("no_relief_trigger") != "no_relief_trigger_absence_stated_never_relieved": fails.append("b relief")
	if Owner.boundary("no_saturation") != "no_saturation_surface_row_stated_never_unsaturated": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("onset") == Owner.variant_state("unsaturated"): fails.append("distinct onset")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "saturation_census")["ok"]: fails.append("unknown surface")
	if Owner.row("job_task_queues", "saturation")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_87_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-260-01-F18-14-87-saturation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
