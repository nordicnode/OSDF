extends SceneTree
## Prompt 14.110 gate PASS PARTIAL VERIFY-283-01-F18-14-110-veto
const Owner = preload("res://scripts/scheduler_reciprocity_veto_forms.gd")
func _init() -> void:
	var fails: Array = []
	if Owner.GENUINE["veto_subject_evidenced"] or Owner.GENUINE["vetoer_evidenced"] or Owner.GENUINE["veto_beneficiary_evidenced"] or Owner.GENUINE["veto_trigger_evidenced"] or Owner.GENUINE["veto_scope_evidenced"] or Owner.GENUINE["override_rule_evidenced"] or Owner.GENUINE["veto_duration_evidenced"] or Owner.GENUINE["veto_display_rule_evidenced"] or Owner.GENUINE["veto_recording_evidenced"]: fails.append("unevidenced")
	if not Owner.GENUINE["pause_bind_evidenced"] or not Owner.GENUINE["manager_order_binds_evidenced"] or not Owner.GENUINE["auction_heap_cap_evidenced"]: fails.append("genuine pins")
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["veto_census", "veto_tuple", "veto_rule", "override_withdrawal_boundary", "hazard_labelling", "veto_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("census")
	if Owner.reachable("completion_totals", "override_rule"): fails.append("impossible 1")
	if Owner.reachable("queue_position", "veto_beneficiary"): fails.append("impossible 2")
	if not Owner.reachable("manager_order", "veto_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "veto_scope") or Owner.reachable("queue_position", "sideways"): fails.append("unknown reachable")
	if Owner.block_case(true, true, true, true, true, true) != "vetoed_rowed_vetoer_beneficiary_trigger_scope_override_stated_never_proposed_or_unvetoed": fails.append("block")
	if Owner.block_case(false, true, true, true, true, true) != "veto_refused_no_rowed_vetoer_nothing_blocked_stated": fails.append("unrowed vetoer")
	if Owner.block_case(true, false, true, true, true, true) != "veto_refused_no_rowed_beneficiary_nothing_blocked_stated": fails.append("unrowed beneficiary")
	if Owner.block_case(true, true, false, true, true, true) != "veto_refused_no_rowed_trigger_nothing_blocked_stated": fails.append("unrowed trigger")
	if Owner.block_case(true, true, true, false, true, true) != "veto_refused_no_rowed_scope_nothing_blocked_stated": fails.append("unrowed scope")
	if Owner.block_case(true, true, true, true, false, true) != "refused_beyond_rowed_scope_stated_never_vetoed_or_no_veto": fails.append("beyond scope")
	if Owner.block_case(true, true, true, true, true, false) != "veto_refused_no_rowed_override_rule_nothing_blocked_stated": fails.append("unrowed override")
	if Owner.present("proposed", true, "vetoed") != "vetoed_rowed_duration_stated_never_merely_proposed": fails.append("vetoed")
	if Owner.present("proposed", true, "conditional") != "conditional_rowed_duration_stated_never_vetoed_or_void": fails.append("conditional")
	if Owner.present("proposed", true, "suspended") != "suspended_rowed_duration_stated_never_overridden_or_vetoed": fails.append("suspended")
	if Owner.present("proposed", true, "overridden") != "overridden_rowed_duration_stated_never_expired_or_no_veto": fails.append("overridden")
	if Owner.present("proposed", true, "expired") != "expired_rowed_duration_stated_never_void_or_no_veto": fails.append("expired")
	if Owner.present("proposed", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_veto": fails.append("void")
	if Owner.present("proposed", true, "withdrawn") != "withdrawn_rowed_duration_stated_never_vetoed_or_no_veto": fails.append("withdrawn")
	if Owner.present("proposed", true, "") != "proposed_rowed_duration_stated_never_vetoed_or_unvetoed": fails.append("proposed")
	if Owner.present("proposed", false, "vetoed") != "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_vetoed": fails.append("present unrowed")
	if Owner.present("unvetoed", true, "vetoed") != "presentation_refused_state_unvetoed_stated_never_vetoed": fails.append("present unvetoed")
	if Owner.present("sideways", true, "vetoed") != "refused": fails.append("present refused")
	if Owner.suspend("vetoed", true) != "suspended_rowed_rule_stated_never_overridden_void_or_no_veto": fails.append("suspend")
	if Owner.suspend("vetoed", false) != "suspension_refused_no_rowed_rule_case_held_stated_never_suspended": fails.append("suspend unrowed")
	if Owner.suspend("overridden", true) != "suspension_refused_state_overridden_stated_never_suspended": fails.append("suspend overridden")
	if Owner.override("vetoed", true, true) != "overridden_rowed_override_met_stated_never_unvetoed_or_no_veto": fails.append("override")
	if Owner.override("vetoed", true, false) != "standing_rowed_override_unmet_stated_never_overridden": fails.append("standing override")
	if Owner.override("vetoed", false, true) != "override_refused_no_rowed_override_rule_case_held_stated_never_overridden": fails.append("override unrowed")
	if Owner.override("expired", true, true) != "override_refused_state_expired_stated_never_overridden": fails.append("override expired")
	if Owner.expire("suspended", true, true) != "expired_rowed_duration_elapsed_stated_never_void_or_no_veto": fails.append("expire")
	if Owner.expire("suspended", true, false) != "standing_rowed_duration_unelapsed_stated_never_expired": fails.append("standing expire")
	if Owner.expire("suspended", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("void", true, true) != "expiry_refused_state_void_stated_never_expired": fails.append("expire void")
	if Owner.void_case("suspended", true) != "void_rowed_rule_stated_never_conditional_expired_or_no_veto": fails.append("void case")
	if Owner.void_case("suspended", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("overridden", true) != "void_refused_state_overridden_stated_never_void": fails.append("void overridden")
	if Owner.withdraw("conditional", true) != "withdrawn_rowed_rule_stated_never_suspended_void_or_no_veto": fails.append("withdraw")
	if Owner.withdraw("conditional", false) != "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn": fails.append("withdraw unrowed")
	if Owner.withdraw("suspended", true) != "withdrawal_refused_state_suspended_stated_never_withdrawn": fails.append("withdraw suspended")
	for ev in ["no_subject", "no_vetoer", "no_beneficiary", "no_trigger", "no_scope", "no_override_rule", "no_duration", "no_display_rule", "no_veto"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	var vs := ["unvetoed", "proposed", "vetoed", "conditional", "suspended", "overridden", "expired", "void", "withdrawn", "no_veto"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "veto_census")["ok"]: fails.append("unknown surface")
	if Owner.row("queue_position", "veto")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_110_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-283-01-F18-14-110-veto"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
