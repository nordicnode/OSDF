extends SceneTree
## Prompt 14.92 gate PASS PARTIAL VERIFY-265-01-F18-14-92-appeal
const Owner = preload("res://scripts/scheduler_appeal_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["appealed_subject_evidenced", "appellant_evidenced", "reviewer_evidenced", "appeal_kind_evidenced", "appeal_grounds_evidenced", "review_method_evidenced", "stay_suspension_rule_evidenced", "appeal_outcome_evidenced", "appeal_display_rule_evidenced", "appeal_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["appeal_census", "appeal_tuple", "appeal_review_rule", "stay_withdrawal_boundary", "hazard_labelling", "appeal_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("appeal census")
	if Owner.reachable("priority_queue_entries", "stay_suspension_rule"): fails.append("impossible 1")
	if Owner.reachable("scheduler_warning_status_lists", "review_method"): fails.append("impossible 2")
	if not Owner.reachable("work_order_manager_lists", "appeal_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "appeal_kind") or Owner.reachable("work_order_manager_lists", "sideways"): fails.append("unknown reachable")
	if Owner.appeal(true, true, true, true, true) != "appealing_rowed_appellant_reviewer_kind_grounds_stated_never_under_review_or_unappealed": fails.append("appeal")
	if Owner.appeal(false, true, true, true, true) != "appeal_refused_no_rowed_appellant_nothing_appealed_stated": fails.append("appeal unrowed appellant")
	if Owner.appeal(true, false, true, true, true) != "appeal_refused_no_rowed_reviewer_nothing_appealed_stated": fails.append("appeal unrowed reviewer")
	if Owner.appeal(true, true, false, true, true) != "appeal_refused_no_rowed_kind_nothing_appealed_stated": fails.append("appeal unrowed kind")
	if Owner.appeal(true, true, true, false, true) != "appeal_refused_no_rowed_grounds_nothing_appealed_stated": fails.append("appeal unrowed grounds")
	if Owner.appeal(true, true, true, true, false) != "refused_beyond_rowed_grounds_stated_never_appealed": fails.append("refused beyond grounds")
	if Owner.present("appealing", true, "overturned") != "overturned_rowed_review_stated_never_merely_under_review": fails.append("overturned")
	if Owner.present("appealing", true, "upheld") != "upheld_rowed_review_stated_never_overturned_or_under_review": fails.append("upheld")
	if Owner.present("appealing", true, "remanded") != "remanded_rowed_review_stated_never_under_review_or_withdrawn": fails.append("remanded")
	if Owner.present("appealing", true, "") != "under_review_rowed_review_stated_never_upheld_or_overturned": fails.append("under review")
	if Owner.present("appealing", false, "overturned") != "presentation_refused_no_rowed_review_case_held_appealing_stated_never_under_review": fails.append("present unrowed")
	if Owner.present("unappealed", true, "overturned") != "presentation_refused_state_unappealed_stated_never_under_review": fails.append("present unappealed")
	if Owner.present("sideways", true, "overturned") != "refused": fails.append("present refused")
	if Owner.withdraw("appealing", true, false) != "withdrawing_rowed_trigger_stated_never_withdrawn": fails.append("withdraw")
	if Owner.withdraw("under_review", true, true) != "withdrawn_rowed_withdrawal_complete_stated_never_no_appeal_or_unappealed": fails.append("withdrawn")
	if Owner.withdraw("appealing", false, false) != "withdrawal_refused_no_rowed_trigger_case_held_stated_never_withdrawn": fails.append("withdraw unrowed")
	if Owner.withdraw("unappealed", true, true) != "withdrawal_refused_state_unappealed_stated_never_withdrawn": fails.append("withdraw unappealed")
	if Owner.lapse("appealing", true) != "lapsed_rowed_lapse_stated_never_withdrawn_or_no_appeal": fails.append("lapse")
	if Owner.lapse("appealing", false) != "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed": fails.append("lapse unrowed")
	if Owner.lapse("withdrawn", true) != "lapse_refused_state_withdrawn_stated_never_lapsed": fails.append("lapse withdrawn")
	if Owner.boundary("no_subject") != "no_appealed_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_appellant") != "no_appellant_absence_stated_nothing_appealed": fails.append("b appellant")
	if Owner.boundary("no_reviewer") != "no_reviewer_absence_stated_nothing_appealed": fails.append("b reviewer")
	if Owner.boundary("no_kind") != "no_appeal_kind_absence_stated_nothing_appealed": fails.append("b kind")
	if Owner.boundary("no_grounds") != "no_appeal_grounds_absence_stated_never_appealed": fails.append("b grounds")
	if Owner.boundary("no_review") != "no_review_method_absence_stated_never_reviewed": fails.append("b review")
	if Owner.boundary("no_stay") != "no_stay_suspension_rule_absence_stated_never_stayed": fails.append("b stay")
	if Owner.boundary("no_outcome") != "no_appeal_outcome_absence_stated_never_decided": fails.append("b outcome")
	if Owner.boundary("no_display_rule") != "no_appeal_display_rule_absence_stated_never_shown": fails.append("b display")
	if Owner.boundary("no_appeal") != "no_appeal_surface_row_stated_never_unappealed": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("under_review") == Owner.variant_state("unappealed"): fails.append("distinct under review")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "appeal_census")["ok"]: fails.append("unknown surface")
	if Owner.row("work_order_manager_lists", "appeal")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_92_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-265-01-F18-14-92-appeal"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
