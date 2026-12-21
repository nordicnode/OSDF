extends SceneTree
## Prompt 14.112 gate PASS PARTIAL VERIFY-285-01-F18-14-112-protest
const Owner = preload("res://scripts/scheduler_reciprocity_protest_forms.gd")
func _init() -> void:
	var fails: Array = []
	if Owner.GENUINE["protest_subject_evidenced"] or Owner.GENUINE["protester_evidenced"] or Owner.GENUINE["protest_beneficiary_evidenced"] or Owner.GENUINE["protest_trigger_evidenced"] or Owner.GENUINE["protest_scope_evidenced"] or Owner.GENUINE["sustaining_rule_evidenced"] or Owner.GENUINE["protest_duration_evidenced"] or Owner.GENUINE["protest_display_rule_evidenced"] or Owner.GENUINE["protest_recording_evidenced"]: fails.append("unevidenced")
	if not Owner.GENUINE["merchant_protest_on_seize_evidenced"] or not Owner.GENUINE["manager_order_binds_evidenced"] or not Owner.GENUINE["auction_heap_cap_evidenced"]: fails.append("genuine pins")
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["protest_census", "protest_tuple", "protest_rule", "sustain_withdrawal_boundary", "hazard_labelling", "protest_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("census")
	if Owner.reachable("seasonal_schedule_rows", "sustaining_rule"): fails.append("impossible 1")
	if Owner.reachable("hauling_task_priority_rows", "protest_beneficiary"): fails.append("impossible 2")
	if not Owner.reachable("manager_order_rows", "protest_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "protest_scope") or Owner.reachable("hauling_task_priority_rows", "sideways"): fails.append("unknown reachable")
	if Owner.lodge_case(true, true, true, true, true, true) != "protested_rowed_protester_beneficiary_trigger_scope_sustaining_stated_never_proposed_or_unprotested": fails.append("lodge")
	if Owner.lodge_case(false, true, true, true, true, true) != "protest_refused_no_rowed_protester_nothing_lodged_stated": fails.append("unrowed protester")
	if Owner.lodge_case(true, false, true, true, true, true) != "protest_refused_no_rowed_beneficiary_nothing_lodged_stated": fails.append("unrowed beneficiary")
	if Owner.lodge_case(true, true, false, true, true, true) != "protest_refused_no_rowed_trigger_nothing_lodged_stated": fails.append("unrowed trigger")
	if Owner.lodge_case(true, true, true, false, true, true) != "protest_refused_no_rowed_scope_nothing_lodged_stated": fails.append("unrowed scope")
	if Owner.lodge_case(true, true, true, true, false, true) != "refused_beyond_rowed_scope_stated_never_protested_or_no_protest": fails.append("beyond scope")
	if Owner.lodge_case(true, true, true, true, true, false) != "protest_refused_no_rowed_sustaining_rule_nothing_lodged_stated": fails.append("unrowed sustaining")
	if Owner.present("proposed", true, "protested") != "protested_rowed_duration_stated_never_merely_proposed": fails.append("protested")
	if Owner.present("proposed", true, "conditional") != "conditional_rowed_duration_stated_never_protested_or_void": fails.append("conditional")
	if Owner.present("proposed", true, "suspended") != "suspended_rowed_duration_stated_never_sustained_or_protested": fails.append("suspended")
	if Owner.present("proposed", true, "sustained") != "sustained_rowed_duration_stated_never_expired_or_no_protest": fails.append("sustained")
	if Owner.present("proposed", true, "expired") != "expired_rowed_duration_stated_never_void_or_no_protest": fails.append("expired")
	if Owner.present("proposed", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_protest": fails.append("void")
	if Owner.present("proposed", true, "withdrawn") != "withdrawn_rowed_duration_stated_never_protested_or_no_protest": fails.append("withdrawn")
	if Owner.present("proposed", true, "") != "proposed_rowed_duration_stated_never_protested_or_unprotested": fails.append("proposed")
	if Owner.present("proposed", false, "protested") != "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_protested": fails.append("present unrowed")
	if Owner.present("unprotested", true, "protested") != "presentation_refused_state_unprotested_stated_never_protested": fails.append("present unprotested")
	if Owner.present("sideways", true, "protested") != "refused": fails.append("present refused")
	if Owner.suspend("protested", true) != "suspended_rowed_rule_stated_never_sustained_void_or_no_protest": fails.append("suspend")
	if Owner.suspend("protested", false) != "suspension_refused_no_rowed_rule_case_held_stated_never_suspended": fails.append("suspend unrowed")
	if Owner.suspend("sustained", true) != "suspension_refused_state_sustained_stated_never_suspended": fails.append("suspend sustained")
	if Owner.sustain("protested", true, true) != "sustained_rowed_sustain_met_stated_never_unprotested_or_no_protest": fails.append("sustain")
	if Owner.sustain("protested", true, false) != "standing_rowed_sustain_unmet_stated_never_sustained": fails.append("standing sustain")
	if Owner.sustain("protested", false, true) != "sustain_refused_no_rowed_sustaining_rule_case_held_stated_never_sustained": fails.append("sustain unrowed")
	if Owner.sustain("expired", true, true) != "sustain_refused_state_expired_stated_never_sustained": fails.append("sustain expired")
	if Owner.expire("suspended", true, true) != "expired_rowed_duration_elapsed_stated_never_void_or_no_protest": fails.append("expire")
	if Owner.expire("suspended", true, false) != "standing_rowed_duration_unelapsed_stated_never_expired": fails.append("standing expire")
	if Owner.expire("suspended", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("void", true, true) != "expiry_refused_state_void_stated_never_expired": fails.append("expire void")
	if Owner.void_case("suspended", true) != "void_rowed_rule_stated_never_conditional_expired_or_no_protest": fails.append("void case")
	if Owner.void_case("suspended", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("sustained", true) != "void_refused_state_sustained_stated_never_void": fails.append("void sustained")
	if Owner.withdraw("conditional", true) != "withdrawn_rowed_rule_stated_never_suspended_void_or_no_protest": fails.append("withdraw")
	if Owner.withdraw("conditional", false) != "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn": fails.append("withdraw unrowed")
	if Owner.withdraw("suspended", true) != "withdrawal_refused_state_suspended_stated_never_withdrawn": fails.append("withdraw suspended")
	for ev in ["no_subject", "no_protester", "no_beneficiary", "no_trigger", "no_scope", "no_sustaining_rule", "no_duration", "no_display_rule", "no_protest"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	var vs := ["unprotested", "proposed", "protested", "conditional", "suspended", "sustained", "expired", "void", "withdrawn", "no_protest"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "protest_census")["ok"]: fails.append("unknown surface")
	if Owner.row("hauling_task_priority_rows", "protest")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_112_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-285-01-F18-14-112-protest"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
