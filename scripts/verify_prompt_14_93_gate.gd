extends SceneTree
## Prompt 14.93 gate PASS PARTIAL VERIFY-266-01-F18-14-93-exemption
const Owner = preload("res://scripts/scheduler_exemption_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exempted_subject_evidenced", "exemption_grantor_evidenced", "exemption_kind_evidenced", "eligibility_condition_evidenced", "exemption_scope_evidenced", "duration_expiry_rule_evidenced", "revocation_trigger_evidenced", "exemption_display_rule_evidenced", "exemption_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["exemption_census", "exemption_tuple", "exemption_grant_rule", "scope_revocation_boundary", "hazard_labelling", "exemption_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("exemption census")
	if Owner.reachable("hauling_tasks", "duration_expiry_rule"): fails.append("impossible 1")
	if Owner.reachable("schedule_priority_lists", "revocation_trigger"): fails.append("impossible 2")
	if not Owner.reachable("workshop_orders", "exemption_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "exemption_kind") or Owner.reachable("workshop_orders", "sideways"): fails.append("unknown reachable")
	if Owner.grant(true, true, true, true, true) != "exempt_rowed_grantor_kind_eligibility_scope_stated_never_applying_or_unexempted": fails.append("grant")
	if Owner.grant(false, true, true, true, true) != "exemption_refused_no_rowed_grantor_nothing_exempted_stated": fails.append("grant unrowed grantor")
	if Owner.grant(true, false, true, true, true) != "exemption_refused_no_rowed_kind_nothing_exempted_stated": fails.append("grant unrowed kind")
	if Owner.grant(true, true, false, true, true) != "exemption_refused_no_rowed_eligibility_nothing_exempted_stated": fails.append("grant unrowed eligibility")
	if Owner.grant(true, true, true, false, true) != "exemption_refused_no_rowed_scope_nothing_exempted_stated": fails.append("grant unrowed scope")
	if Owner.grant(true, true, true, true, false) != "denied_beyond_rowed_eligibility_stated_never_exempt_or_no_exemption": fails.append("denied beyond eligibility")
	if Owner.present("applying", true, "exempt") != "exempt_rowed_scope_stated_never_partially_exempt_or_applying": fails.append("exempt")
	if Owner.present("applying", true, "partially_exempt") != "partially_exempt_rowed_scope_part_bound_stated_never_full_exempt": fails.append("partial")
	if Owner.present("applying", true, "denied") != "denied_rowed_scope_stated_never_no_exemption_or_unexempted": fails.append("denied")
	if Owner.present("applying", true, "") != "applying_rowed_scope_stated_never_exempt_or_denied": fails.append("applying")
	if Owner.present("applying", false, "exempt") != "presentation_refused_no_rowed_scope_case_held_applying_stated_never_exempt": fails.append("present unrowed")
	if Owner.present("unexempted", true, "exempt") != "presentation_refused_state_unexempted_stated_never_exempt": fails.append("present unexempted")
	if Owner.present("sideways", true, "exempt") != "refused": fails.append("present refused")
	if Owner.revoke("exempt", true, false) != "revoking_rowed_trigger_stated_never_revoked": fails.append("revoke")
	if Owner.revoke("partially_exempt", true, true) != "revoked_rowed_revocation_complete_stated_never_expired_or_no_exemption": fails.append("revoked")
	if Owner.revoke("exempt", false, false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked": fails.append("revoke unrowed")
	if Owner.revoke("unexempted", true, true) != "revocation_refused_state_unexempted_stated_never_revoked": fails.append("revoke unexempted")
	if Owner.lapse("applying", true) != "lapsed_rowed_lapse_stated_never_denied_or_no_exemption": fails.append("lapse")
	if Owner.lapse("applying", false) != "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed": fails.append("lapse unrowed")
	if Owner.lapse("revoked", true) != "lapse_refused_state_revoked_stated_never_lapsed": fails.append("lapse revoked")
	for ev in ["no_subject", "no_grantor", "no_kind", "no_eligibility", "no_scope", "no_duration", "no_revocation", "no_display_rule", "no_exemption"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "exemption_census")["ok"]: fails.append("unknown surface")
	if Owner.row("workshop_orders", "exemption")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_93_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-266-01-F18-14-93-exemption"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
