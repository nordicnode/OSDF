extends SceneTree
## Prompt 14.96 gate PASS PARTIAL VERIFY-269-01-F18-14-96-reciprocity
const Owner = preload("res://scripts/scheduler_reciprocity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["reciprocated_subject_evidenced", "counterpart_evidenced", "return_kind_evidenced", "reciprocal_trigger_evidenced", "return_amount_or_value_evidenced", "return_timing_evidenced", "imbalance_tolerance_evidenced", "reciprocity_display_rule_evidenced", "reciprocity_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "joblist_manager_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["reciprocity_census", "reciprocity_tuple", "reciprocity_return_rule", "imbalance_deferral_boundary", "hazard_labelling", "reciprocity_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("reciprocity census")
	if Owner.reachable("priority_repeat_settings", "return_timing"): fails.append("impossible 1")
	if Owner.reachable("cancellation_suspension_rows", "imbalance_tolerance"): fails.append("impossible 2")
	if not Owner.reachable("job_and_task_queues", "return_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "return_kind") or Owner.reachable("job_and_task_queues", "sideways"): fails.append("unknown reachable")
	if Owner.reciprocate(true, true, true, true, true) != "reciprocated_rowed_counterpart_trigger_kind_amount_stated_never_accepted_or_unreciprocated": fails.append("reciprocate")
	if Owner.reciprocate(false, true, true, true, true) != "reciprocity_refused_no_rowed_counterpart_nothing_reciprocated_stated": fails.append("unrowed counterpart")
	if Owner.reciprocate(true, false, true, true, true) != "reciprocity_refused_no_rowed_trigger_nothing_reciprocated_stated": fails.append("unrowed trigger")
	if Owner.reciprocate(true, true, false, true, true) != "reciprocity_refused_no_rowed_kind_nothing_reciprocated_stated": fails.append("unrowed kind")
	if Owner.reciprocate(true, true, true, false, true) != "reciprocity_refused_no_rowed_amount_nothing_reciprocated_stated": fails.append("unrowed amount")
	if Owner.reciprocate(true, true, true, true, false) != "refused_beyond_rowed_trigger_stated_never_reciprocated_or_no_reciprocity": fails.append("refused beyond")
	if Owner.present("accepted", true, "reciprocated") != "reciprocated_rowed_timing_stated_never_merely_accepted": fails.append("reciprocated")
	if Owner.present("accepted", true, "imbalanced") != "imbalanced_rowed_timing_stated_never_merely_deferred": fails.append("imbalanced")
	if Owner.present("accepted", true, "deferred") != "deferred_rowed_timing_stated_never_imbalanced_or_reciprocated": fails.append("deferred")
	if Owner.present("accepted", true, "refused") != "refused_rowed_timing_stated_never_no_reciprocity_or_unreciprocated": fails.append("refused")
	if Owner.present("accepted", true, "waived") != "waived_rowed_timing_stated_never_refused_or_no_reciprocity": fails.append("waived")
	if Owner.present("accepted", true, "") != "accepted_rowed_timing_stated_never_reciprocated_or_refused": fails.append("accepted")
	if Owner.present("accepted", false, "reciprocated") != "presentation_refused_no_rowed_timing_case_held_accepted_stated_never_reciprocated": fails.append("present unrowed")
	if Owner.present("unreciprocated", true, "reciprocated") != "presentation_refused_state_unreciprocated_stated_never_reciprocated": fails.append("present unreciprocated")
	if Owner.present("sideways", true, "reciprocated") != "refused": fails.append("present refused")
	if Owner.imbalance("reciprocated", true, false) != "balancing_rowed_tolerance_stated_never_imbalanced": fails.append("balancing")
	if Owner.imbalance("deferred", true, true) != "imbalanced_rowed_tolerance_exceeded_stated_never_deferred_or_no_reciprocity": fails.append("imbalanced complete")
	if Owner.imbalance("reciprocated", false, false) != "imbalance_refused_no_rowed_tolerance_case_held_stated_never_imbalanced": fails.append("imbalance unrowed")
	if Owner.imbalance("unreciprocated", true, true) != "imbalance_refused_state_unreciprocated_stated_never_imbalanced": fails.append("imbalance unreciprocated")
	if Owner.waive("offered", true) != "waived_rowed_trigger_stated_never_refused_or_no_reciprocity": fails.append("waive")
	if Owner.waive("offered", false) != "waiver_refused_no_rowed_trigger_case_held_stated_never_waived": fails.append("waive unrowed")
	if Owner.waive("imbalanced", true) != "waiver_refused_state_imbalanced_stated_never_waived": fails.append("waive imbalanced")
	for ev in ["no_subject", "no_counterpart", "no_trigger", "no_kind", "no_amount", "no_timing", "no_tolerance", "no_display_rule", "no_reciprocity"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "reciprocity_census")["ok"]: fails.append("unknown surface")
	if Owner.row("job_and_task_queues", "reciprocity")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_96_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-269-01-F18-14-96-reciprocity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
