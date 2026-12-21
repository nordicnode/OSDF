extends SceneTree
## Prompt 14.106 gate PASS PARTIAL VERIFY-279-01-F18-14-106-nomination
const Owner = preload("res://scripts/scheduler_reciprocity_nomination_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["nominated_subject_evidenced", "nominator_evidenced", "nominee_evidenced", "nomination_beneficiary_evidenced", "nomination_trigger_evidenced", "nomination_scope_evidenced", "nomination_term_evidenced", "withdrawal_rule_evidenced", "nomination_display_rule_evidenced", "nomination_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["election_results_announcement_evidenced", "menu_confirm_bind_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["nomination_census", "nomination_tuple", "nomination_rule", "refusal_expiry_boundary", "hazard_labelling", "nomination_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("nomination census")
	if Owner.reachable("seasonal_and_repeat_orders", "withdrawal_rule"): fails.append("impossible 1")
	if Owner.reachable("workshop_order_queues", "nominee"): fails.append("impossible 2")
	if not Owner.reachable("manager_work_orders", "nomination_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "nomination_scope") or Owner.reachable("manager_work_orders", "sideways"): fails.append("unknown reachable")
	if Owner.nominate_case(true, true, true, true, true, true) != "nominated_rowed_nominator_nominee_beneficiary_trigger_scope_stated_never_proposed_or_unnominated": fails.append("nominate")
	if Owner.nominate_case(false, true, true, true, true, true) != "nomination_refused_no_rowed_nominator_nothing_nominated_stated": fails.append("unrowed nominator")
	if Owner.nominate_case(true, false, true, true, true, true) != "nomination_refused_no_rowed_nominee_nothing_nominated_stated": fails.append("unrowed nominee")
	if Owner.nominate_case(true, true, false, true, true, true) != "nomination_refused_no_rowed_beneficiary_nothing_nominated_stated": fails.append("unrowed beneficiary")
	if Owner.nominate_case(true, true, true, false, true, true) != "nomination_refused_no_rowed_trigger_nothing_nominated_stated": fails.append("unrowed trigger")
	if Owner.nominate_case(true, true, true, true, false, true) != "nomination_refused_no_rowed_scope_nothing_nominated_stated": fails.append("unrowed scope")
	if Owner.nominate_case(true, true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_nominated_or_no_nomination": fails.append("refused beyond")
	if Owner.present("proposed", true, "nominated") != "nominated_rowed_term_stated_never_merely_proposed": fails.append("nominated")
	if Owner.present("proposed", true, "conditional") != "conditional_rowed_term_stated_never_nominated_or_void": fails.append("conditional")
	if Owner.present("proposed", true, "confirmed") != "confirmed_rowed_term_stated_never_refused_or_nominated": fails.append("confirmed")
	if Owner.present("proposed", true, "refused") != "refused_rowed_term_stated_never_expired_or_no_nomination": fails.append("refused outcome")
	if Owner.present("proposed", true, "expired") != "expired_rowed_term_stated_never_withdrawn_or_no_nomination": fails.append("expired")
	if Owner.present("proposed", true, "withdrawn") != "withdrawn_rowed_term_stated_never_void_or_no_nomination": fails.append("withdrawn")
	if Owner.present("proposed", true, "void") != "void_rowed_term_stated_never_conditional_or_no_nomination": fails.append("void")
	if Owner.present("proposed", true, "") != "proposed_rowed_term_stated_never_nominated_or_unnominated": fails.append("proposed")
	if Owner.present("proposed", false, "nominated") != "presentation_refused_no_rowed_term_case_held_proposed_stated_never_nominated": fails.append("present unrowed")
	if Owner.present("unnominated", true, "nominated") != "presentation_refused_state_unnominated_stated_never_nominated": fails.append("present unnominated")
	if Owner.present("sideways", true, "nominated") != "refused": fails.append("present refused")
	if Owner.refuse("proposed", true) != "refused_rowed_rule_stated_never_expired_void_or_no_nomination": fails.append("refuse")
	if Owner.refuse("proposed", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("confirmed", true) != "refusal_refused_state_confirmed_stated_never_refused": fails.append("refuse confirmed")
	if Owner.expire("confirmed", true, true) != "expired_rowed_term_elapsed_stated_never_withdrawn_or_no_nomination": fails.append("expire")
	if Owner.expire("confirmed", true, false) != "standing_rowed_term_unelapsed_stated_never_expired": fails.append("standing")
	if Owner.expire("confirmed", false, true) != "expiry_refused_no_rowed_term_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("refused", true, true) != "expiry_refused_state_refused_stated_never_expired": fails.append("expire refused")
	if Owner.withdraw("confirmed", true) != "withdrawn_rowed_rule_stated_never_void_expired_or_no_nomination": fails.append("withdraw")
	if Owner.withdraw("confirmed", false) != "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn": fails.append("withdraw unrowed")
	if Owner.withdraw("expired", true) != "withdrawal_refused_state_expired_stated_never_withdrawn": fails.append("withdraw expired")
	if Owner.void_case("confirmed", true) != "void_rowed_rule_stated_never_conditional_withdrawn_or_no_nomination": fails.append("void case")
	if Owner.void_case("confirmed", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("withdrawn", true) != "void_refused_state_withdrawn_stated_never_void": fails.append("void withdrawn")
	for ev in ["no_subject", "no_nominator", "no_nominee", "no_beneficiary", "no_trigger", "no_scope", "no_term", "no_withdrawal_rule", "no_display_rule", "no_nomination"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "nomination_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_work_orders", "nomination")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_106_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-279-01-F18-14-106-nomination"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
