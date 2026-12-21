extends SceneTree
## Prompt 14.109 gate PASS PARTIAL VERIFY-282-01-F18-14-109-quorum
const Owner = preload("res://scripts/scheduler_reciprocity_quorum_forms.gd")
func _init() -> void:
	var fails: Array = []
	if Owner.GENUINE["quorum_subject_evidenced"] or Owner.GENUINE["quorum_counter_evidenced"] or Owner.GENUINE["quorum_beneficiary_evidenced"] or Owner.GENUINE["quorum_trigger_evidenced"] or Owner.GENUINE["quorum_scope_evidenced"] or Owner.GENUINE["quorum_threshold_evidenced"] or Owner.GENUINE["quorum_duration_evidenced"] or Owner.GENUINE["quorum_display_rule_evidenced"] or Owner.GENUINE["quorum_recording_evidenced"]: fails.append("unevidenced")
	if not Owner.GENUINE["pause_bind_evidenced"] or not Owner.GENUINE["manager_order_binds_evidenced"] or not Owner.GENUINE["auction_heap_cap_evidenced"]: fails.append("genuine pins")
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["quorum_census", "quorum_tuple", "quorum_rule", "threshold_lapse_boundary", "hazard_labelling", "quorum_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("census")
	if Owner.reachable("scheduler_totals_by_job_type", "quorum_threshold"): fails.append("impossible 1")
	if Owner.reachable("hauling", "quorum_beneficiary"): fails.append("impossible 2")
	if not Owner.reachable("construction_and_workshop_orders", "quorum_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "quorum_scope") or Owner.reachable("hauling", "sideways"): fails.append("unknown reachable")
	if Owner.count_case(true, true, true, true, true, true, true) != "quorate_rowed_counter_beneficiary_trigger_scope_threshold_stated_never_proposed_or_unquorate": fails.append("count")
	if Owner.count_case(false, true, true, true, true, true, true) != "quorum_refused_no_rowed_counter_nothing_counted_stated": fails.append("unrowed counter")
	if Owner.count_case(true, false, true, true, true, true, true) != "quorum_refused_no_rowed_beneficiary_nothing_counted_stated": fails.append("unrowed beneficiary")
	if Owner.count_case(true, true, false, true, true, true, true) != "quorum_refused_no_rowed_trigger_nothing_counted_stated": fails.append("unrowed trigger")
	if Owner.count_case(true, true, true, false, true, true, true) != "quorum_refused_no_rowed_scope_nothing_counted_stated": fails.append("unrowed scope")
	if Owner.count_case(true, true, true, true, false, true, true) != "refused_beyond_rowed_scope_stated_never_quorate_or_no_quorum": fails.append("beyond scope")
	if Owner.count_case(true, true, true, true, true, false, true) != "quorum_refused_no_rowed_threshold_nothing_counted_stated": fails.append("unrowed threshold")
	if Owner.count_case(true, true, true, true, true, true, false) != "unquorate_rowed_threshold_unmet_stated_never_quorate_or_no_quorum": fails.append("threshold unmet")
	if Owner.present("proposed", true, "quorate") != "quorate_rowed_duration_stated_never_merely_proposed": fails.append("quorate")
	if Owner.present("proposed", true, "conditional") != "conditional_rowed_duration_stated_never_quorate_or_void": fails.append("conditional")
	if Owner.present("proposed", true, "suspended") != "suspended_rowed_duration_stated_never_lapsed_or_quorate": fails.append("suspended")
	if Owner.present("proposed", true, "lapsed") != "lapsed_rowed_duration_stated_never_expired_or_no_quorum": fails.append("lapsed")
	if Owner.present("proposed", true, "expired") != "expired_rowed_duration_stated_never_void_or_no_quorum": fails.append("expired")
	if Owner.present("proposed", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_quorum": fails.append("void")
	if Owner.present("proposed", true, "recessed") != "recessed_rowed_duration_stated_never_quorate_or_no_quorum": fails.append("recessed")
	if Owner.present("proposed", true, "") != "proposed_rowed_duration_stated_never_quorate_or_unquorate": fails.append("proposed")
	if Owner.present("proposed", false, "quorate") != "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_quorate": fails.append("present unrowed")
	if Owner.present("unquorate", true, "quorate") != "presentation_refused_state_unquorate_stated_never_quorate": fails.append("present unquorate")
	if Owner.present("sideways", true, "quorate") != "refused": fails.append("present refused")
	if Owner.suspend("quorate", true) != "suspended_rowed_rule_stated_never_lapsed_void_or_no_quorum": fails.append("suspend")
	if Owner.suspend("quorate", false) != "suspension_refused_no_rowed_rule_case_held_stated_never_suspended": fails.append("suspend unrowed")
	if Owner.suspend("lapsed", true) != "suspension_refused_state_lapsed_stated_never_suspended": fails.append("suspend lapsed")
	if Owner.lapse("quorate", true, false) != "lapsed_rowed_threshold_unmet_stated_never_unquorate_or_no_quorum": fails.append("lapse")
	if Owner.lapse("quorate", true, true) != "standing_rowed_threshold_met_stated_never_lapsed": fails.append("standing lapse")
	if Owner.lapse("quorate", false, false) != "lapse_refused_no_rowed_threshold_case_held_stated_never_lapsed": fails.append("lapse unrowed")
	if Owner.lapse("expired", true, false) != "lapse_refused_state_expired_stated_never_lapsed": fails.append("lapse expired")
	if Owner.expire("recessed", true, true) != "expired_rowed_duration_elapsed_stated_never_void_or_no_quorum": fails.append("expire")
	if Owner.expire("recessed", true, false) != "standing_rowed_duration_unelapsed_stated_never_expired": fails.append("standing expire")
	if Owner.expire("recessed", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("void", true, true) != "expiry_refused_state_void_stated_never_expired": fails.append("expire void")
	if Owner.void_case("suspended", true) != "void_rowed_rule_stated_never_conditional_expired_or_no_quorum": fails.append("void case")
	if Owner.void_case("suspended", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("lapsed", true) != "void_refused_state_lapsed_stated_never_void": fails.append("void lapsed")
	if Owner.recess("conditional", true) != "recessed_rowed_rule_stated_never_suspended_void_or_no_quorum": fails.append("recess")
	if Owner.recess("conditional", false) != "recess_refused_no_rowed_rule_case_held_stated_never_recessed": fails.append("recess unrowed")
	if Owner.recess("suspended", true) != "recess_refused_state_suspended_stated_never_recessed": fails.append("recess suspended")
	for ev in ["no_subject", "no_counter", "no_beneficiary", "no_trigger", "no_scope", "no_threshold", "no_duration", "no_display_rule", "no_quorum"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	var vs := ["unquorate", "proposed", "quorate", "conditional", "suspended", "lapsed", "expired", "void", "recessed", "no_quorum"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "quorum_census")["ok"]: fails.append("unknown surface")
	if Owner.row("hauling", "quorum")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_109_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-282-01-F18-14-109-quorum"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
