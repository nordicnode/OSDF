extends SceneTree
## Prompt 14.94 gate PASS PARTIAL VERIFY-267-01-F18-14-94-sanction
const Owner = preload("res://scripts/scheduler_sanction_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["sanctioned_subject_evidenced", "sanctioning_authority_evidenced", "sanction_kind_evidenced", "sanction_trigger_evidenced", "severity_or_amount_evidenced", "sanction_duration_evidenced", "remission_rule_evidenced", "sanction_display_rule_evidenced", "sanction_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "crime_witness_announcements_evidenced", "joblist_manager_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["sanction_census", "sanction_tuple", "sanction_impose_rule", "remission_escalation_boundary", "hazard_labelling", "sanction_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("sanction census")
	if Owner.reachable("labour_assignment_queues", "sanction_duration"): fails.append("impossible 1")
	if Owner.reachable("repeating_order_schedules", "remission_rule"): fails.append("impossible 2")
	if not Owner.reachable("manager_order_queues", "sanction_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "sanction_kind") or Owner.reachable("manager_order_queues", "sideways"): fails.append("unknown reachable")
	if Owner.impose(true, true, true, true, true) != "sanctioned_rowed_authority_trigger_kind_severity_stated_never_charged_or_unsanctioned": fails.append("impose")
	if Owner.impose(false, true, true, true, true) != "sanction_refused_no_rowed_authority_nothing_sanctioned_stated": fails.append("impose unrowed authority")
	if Owner.impose(true, false, true, true, true) != "sanction_refused_no_rowed_trigger_nothing_sanctioned_stated": fails.append("impose unrowed trigger")
	if Owner.impose(true, true, false, true, true) != "sanction_refused_no_rowed_kind_nothing_sanctioned_stated": fails.append("impose unrowed kind")
	if Owner.impose(true, true, true, false, true) != "sanction_refused_no_rowed_severity_nothing_sanctioned_stated": fails.append("impose unrowed severity")
	if Owner.impose(true, true, true, true, false) != "dismissed_beyond_rowed_trigger_stated_never_sanctioned_or_no_sanction": fails.append("dismissed beyond trigger")
	if Owner.present("charged", true, "sanctioned") != "sanctioned_rowed_duration_stated_never_serving_or_charged": fails.append("sanctioned")
	if Owner.present("charged", true, "serving") != "serving_rowed_duration_stated_never_merely_sanctioned": fails.append("serving")
	if Owner.present("charged", true, "dismissed") != "dismissed_rowed_duration_stated_never_no_sanction_or_unsanctioned": fails.append("dismissed")
	if Owner.present("charged", true, "") != "charged_rowed_duration_stated_never_sanctioned_or_dismissed": fails.append("charged")
	if Owner.present("charged", false, "sanctioned") != "presentation_refused_no_rowed_duration_case_held_charged_stated_never_sanctioned": fails.append("present unrowed")
	if Owner.present("unsanctioned", true, "sanctioned") != "presentation_refused_state_unsanctioned_stated_never_sanctioned": fails.append("present unsanctioned")
	if Owner.present("sideways", true, "sanctioned") != "refused": fails.append("present refused")
	if Owner.remit("sanctioned", true, false) != "remitting_rowed_rule_stated_never_remitted": fails.append("remit")
	if Owner.remit("serving", true, true) != "remitted_rowed_remission_complete_stated_never_expired_or_no_sanction": fails.append("remitted")
	if Owner.remit("sanctioned", false, false) != "remission_refused_no_rowed_rule_case_held_stated_never_remitted": fails.append("remit unrowed")
	if Owner.remit("unsanctioned", true, true) != "remission_refused_state_unsanctioned_stated_never_remitted": fails.append("remit unsanctioned")
	if Owner.escalate("charged", true) != "escalated_rowed_trigger_stated_never_dismissed_or_no_sanction": fails.append("escalate")
	if Owner.escalate("charged", false) != "escalation_refused_no_rowed_trigger_case_held_stated_never_escalated": fails.append("escalate unrowed")
	if Owner.escalate("remitted", true) != "escalation_refused_state_remitted_stated_never_escalated": fails.append("escalate remitted")
	for ev in ["no_subject", "no_authority", "no_trigger", "no_kind", "no_severity", "no_duration", "no_remission", "no_display_rule", "no_sanction"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "sanction_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_order_queues", "sanction")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_94_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-267-01-F18-14-94-sanction"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
