extends SceneTree
## Prompt 14.102 gate PASS PARTIAL VERIFY-275-01-F18-14-102-waiver
const Owner = preload("res://scripts/scheduler_reciprocity_waiver_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["waived_subject_evidenced", "waiving_party_evidenced", "waiver_consequence_evidenced", "waiver_trigger_evidenced", "waiver_scope_evidenced", "waiver_duration_evidenced", "reinstatement_rule_evidenced", "waiver_display_rule_evidenced", "waiver_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["menu_confirm_bind_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["waiver_census", "waiver_tuple", "waiver_grant_rule", "refusal_reinstatement_boundary", "hazard_labelling", "waiver_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("waiver census")
	if Owner.reachable("priority_entries", "waiver_duration"): fails.append("impossible 1")
	if Owner.reachable("repeating_order_lists", "reinstatement_rule"): fails.append("impossible 2")
	if not Owner.reachable("manager_orders", "waiver_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "waiver_scope") or Owner.reachable("manager_orders", "sideways"): fails.append("unknown reachable")
	if Owner.waive_case(true, true, true, true, true) != "waived_rowed_waiving_party_consequence_trigger_scope_stated_never_offered_or_unwaived": fails.append("waive")
	if Owner.waive_case(false, true, true, true, true) != "waiver_refused_no_rowed_waiving_party_nothing_waived_stated": fails.append("unrowed waiving_party")
	if Owner.waive_case(true, false, true, true, true) != "waiver_refused_no_rowed_waiver_consequence_nothing_waived_stated": fails.append("unrowed consequence")
	if Owner.waive_case(true, true, false, true, true) != "waiver_refused_no_rowed_trigger_nothing_waived_stated": fails.append("unrowed trigger")
	if Owner.waive_case(true, true, true, false, true) != "waiver_refused_no_rowed_scope_nothing_waived_stated": fails.append("unrowed scope")
	if Owner.waive_case(true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_waived_or_no_waiver": fails.append("refused beyond")
	if Owner.present("offered", true, "waived") != "waived_rowed_waiver_duration_stated_never_merely_offered": fails.append("waived")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_waiver_duration_stated_never_waived_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_waiver_duration_stated_never_refused_or_waived": fails.append("active")
	if Owner.present("offered", true, "refused") != "refused_rowed_waiver_duration_stated_never_expired_or_no_waiver": fails.append("refused outcome")
	if Owner.present("offered", true, "expired") != "expired_rowed_waiver_duration_stated_never_reinstated_or_no_waiver": fails.append("expired")
	if Owner.present("offered", true, "reinstated") != "reinstated_rowed_waiver_duration_stated_never_void_or_no_waiver": fails.append("reinstated")
	if Owner.present("offered", true, "void") != "void_rowed_waiver_duration_stated_never_conditional_or_no_waiver": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_waiver_duration_stated_never_waived_or_unwaived": fails.append("offered")
	if Owner.present("offered", false, "waived") != "presentation_refused_no_rowed_waiver_duration_case_held_offered_stated_never_waived": fails.append("present unrowed")
	if Owner.present("unwaived", true, "waived") != "presentation_refused_state_unwaived_stated_never_waived": fails.append("present unwaived")
	if Owner.present("sideways", true, "waived") != "refused": fails.append("present refused")
	if Owner.refuse("offered", true) != "refused_rowed_rule_stated_never_expired_void_or_no_waiver": fails.append("refuse")
	if Owner.refuse("offered", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("active", true) != "refusal_refused_state_active_stated_never_refused": fails.append("refuse active")
	if Owner.reinstate("active", true) != "reinstated_rowed_rule_stated_never_void_expired_or_no_waiver": fails.append("reinstate")
	if Owner.reinstate("active", false) != "reinstatement_refused_no_rowed_rule_case_held_stated_never_reinstated": fails.append("reinstate unrowed")
	if Owner.reinstate("refused", true) != "reinstatement_refused_state_refused_stated_never_reinstated": fails.append("reinstate refused")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_reinstated_or_no_waiver": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("reinstated", true) != "void_refused_state_reinstated_stated_never_void": fails.append("void reinstated")
	if Owner.expire("waived", true, false) != "standing_rowed_waiver_duration_stated_never_expired": fails.append("standing")
	if Owner.expire("active", true, true) != "expired_rowed_waiver_duration_elapsed_stated_never_reinstated_or_no_waiver": fails.append("expired elapsed")
	if Owner.expire("waived", false, true) != "expiry_refused_no_rowed_waiver_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("unwaived", true, true) != "expiry_refused_state_unwaived_stated_never_expired": fails.append("expire unwaived")
	for ev in ["no_subject", "no_waiving_party", "no_waiver_consequence", "no_trigger", "no_scope", "no_waiver_duration", "no_reinstatement_rule", "no_display_rule", "no_waiver"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "waiver_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_orders", "waiver")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_102_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-275-01-F18-14-102-waiver"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
