extends SceneTree
## Prompt 14.108 gate PASS PARTIAL VERIFY-281-01-F18-14-108-adjournment
const Owner = preload("res://scripts/scheduler_reciprocity_adjournment_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["adjourned_subject_evidenced", "adjourner_evidenced", "adjournment_beneficiary_evidenced", "adjournment_trigger_evidenced", "adjournment_scope_evidenced", "resumption_condition_evidenced", "adjournment_duration_evidenced", "adjournment_display_rule_evidenced", "adjournment_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["pause_bind_evidenced", "suspend_building_bind_evidenced", "build_job_suspend_bind_evidenced", "manager_order_binds_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["adjournment_census", "adjournment_tuple", "adjournment_rule", "resumption_expiry_boundary", "hazard_labelling", "adjournment_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("adjournment census")
	if Owner.reachable("scheduler_totals_by_job_type", "resumption_condition"): fails.append("impossible 1")
	if Owner.reachable("hauling", "adjournment_beneficiary"): fails.append("impossible 2")
	if not Owner.reachable("construction_and_workshop_orders", "adjournment_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "adjournment_scope") or Owner.reachable("hauling", "sideways"): fails.append("unknown reachable")
	if Owner.adjourn_case(true, true, true, true, true, true) != "adjourned_rowed_adjourner_beneficiary_trigger_scope_resumption_stated_never_proposed_or_unadjourned": fails.append("adjourn")
	if Owner.adjourn_case(false, true, true, true, true, true) != "adjournment_refused_no_rowed_adjourner_nothing_adjourned_stated": fails.append("unrowed adjourner")
	if Owner.adjourn_case(true, false, true, true, true, true) != "adjournment_refused_no_rowed_beneficiary_nothing_adjourned_stated": fails.append("unrowed beneficiary")
	if Owner.adjourn_case(true, true, false, true, true, true) != "adjournment_refused_no_rowed_trigger_nothing_adjourned_stated": fails.append("unrowed trigger")
	if Owner.adjourn_case(true, true, true, false, true, true) != "adjournment_refused_no_rowed_scope_nothing_adjourned_stated": fails.append("unrowed scope")
	if Owner.adjourn_case(true, true, true, true, false, true) != "refused_beyond_rowed_scope_stated_never_adjourned_or_no_adjournment": fails.append("refused beyond")
	if Owner.adjourn_case(true, true, true, true, true, false) != "adjournment_refused_no_rowed_resumption_condition_nothing_adjourned_stated": fails.append("unrowed resumption")
	if Owner.present("proposed", true, "adjourned") != "adjourned_rowed_duration_stated_never_merely_proposed": fails.append("adjourned")
	if Owner.present("proposed", true, "conditional") != "conditional_rowed_duration_stated_never_adjourned_or_void": fails.append("conditional")
	if Owner.present("proposed", true, "suspended") != "suspended_rowed_duration_stated_never_resumed_or_adjourned": fails.append("suspended")
	if Owner.present("proposed", true, "resumed") != "resumed_rowed_duration_stated_never_expired_or_no_adjournment": fails.append("resumed outcome")
	if Owner.present("proposed", true, "expired") != "expired_rowed_duration_stated_never_void_or_no_adjournment": fails.append("expired")
	if Owner.present("proposed", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_adjournment": fails.append("void")
	if Owner.present("proposed", true, "recessed") != "recessed_rowed_duration_stated_never_adjourned_or_no_adjournment": fails.append("recessed")
	if Owner.present("proposed", true, "") != "proposed_rowed_duration_stated_never_adjourned_or_unadjourned": fails.append("proposed")
	if Owner.present("proposed", false, "adjourned") != "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_adjourned": fails.append("present unrowed")
	if Owner.present("unadjourned", true, "adjourned") != "presentation_refused_state_unadjourned_stated_never_adjourned": fails.append("present unadjourned")
	if Owner.present("sideways", true, "adjourned") != "refused": fails.append("present refused")
	if Owner.suspend("adjourned", true) != "suspended_rowed_rule_stated_never_resumed_void_or_no_adjournment": fails.append("suspend")
	if Owner.suspend("adjourned", false) != "suspension_refused_no_rowed_rule_case_held_stated_never_suspended": fails.append("suspend unrowed")
	if Owner.suspend("resumed", true) != "suspension_refused_state_resumed_stated_never_suspended": fails.append("suspend resumed")
	if Owner.resume("suspended", true, true) != "resumed_rowed_condition_met_stated_never_unadjourned_or_no_adjournment": fails.append("resume")
	if Owner.resume("suspended", true, false) != "standing_rowed_condition_unmet_stated_never_resumed": fails.append("standing resume")
	if Owner.resume("suspended", false, true) != "resumption_refused_no_rowed_condition_case_held_stated_never_resumed": fails.append("resume unrowed")
	if Owner.resume("expired", true, true) != "resumption_refused_state_expired_stated_never_resumed": fails.append("resume expired")
	if Owner.expire("recessed", true, true) != "expired_rowed_duration_elapsed_stated_never_void_or_no_adjournment": fails.append("expire")
	if Owner.expire("recessed", true, false) != "standing_rowed_duration_unelapsed_stated_never_expired": fails.append("standing expire")
	if Owner.expire("recessed", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("void", true, true) != "expiry_refused_state_void_stated_never_expired": fails.append("expire void")
	if Owner.void_case("suspended", true) != "void_rowed_rule_stated_never_conditional_expired_or_no_adjournment": fails.append("void case")
	if Owner.void_case("suspended", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("resumed", true) != "void_refused_state_resumed_stated_never_void": fails.append("void resumed")
	if Owner.recess("conditional", true) != "recessed_rowed_rule_stated_never_suspended_void_or_no_adjournment": fails.append("recess")
	if Owner.recess("conditional", false) != "recess_refused_no_rowed_rule_case_held_stated_never_recessed": fails.append("recess unrowed")
	if Owner.recess("suspended", true) != "recess_refused_state_suspended_stated_never_recessed": fails.append("recess suspended")
	for ev in ["no_subject", "no_adjourner", "no_beneficiary", "no_trigger", "no_scope", "no_resumption_condition", "no_duration", "no_display_rule", "no_adjournment"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "adjournment_census")["ok"]: fails.append("unknown surface")
	if Owner.row("hauling", "adjournment")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_108_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-281-01-F18-14-108-adjournment"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
