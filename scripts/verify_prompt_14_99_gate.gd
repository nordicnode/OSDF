extends SceneTree
## Prompt 14.99 gate PASS PARTIAL VERIFY-272-01-F18-14-99-guarantee
const Owner = preload("res://scripts/scheduler_guarantee_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["guaranteed_subject_evidenced", "guarantor_evidenced", "guarantee_trigger_evidenced", "guarantee_scope_evidenced", "guarantee_coverage_evidenced", "guarantee_duration_evidenced", "claim_rule_evidenced", "guarantee_display_rule_evidenced", "guarantee_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "manager_conditions_confirm_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["guarantee_census", "guarantee_tuple", "guarantee_grant_rule", "claim_honour_boundary", "hazard_labelling", "guarantee_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("guarantee census")
	if Owner.reachable("cancellation_and_completion_totals", "claim_rule"): fails.append("impossible 1")
	if Owner.reachable("priority_and_repeat_states", "guarantee_duration"): fails.append("impossible 2")
	if not Owner.reachable("manager_and_work_order_entries", "guarantee_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "guarantee_scope") or Owner.reachable("manager_and_work_order_entries", "sideways"): fails.append("unknown reachable")
	if Owner.guarantee(true, true, true, true) != "guaranteed_rowed_guarantor_trigger_scope_stated_never_offered_or_unguaranteed": fails.append("guarantee")
	if Owner.guarantee(false, true, true, true) != "guarantee_refused_no_rowed_guarantor_nothing_guaranteed_stated": fails.append("unrowed guarantor")
	if Owner.guarantee(true, false, true, true) != "guarantee_refused_no_rowed_trigger_nothing_guaranteed_stated": fails.append("unrowed trigger")
	if Owner.guarantee(true, true, false, true) != "guarantee_refused_no_rowed_scope_nothing_guaranteed_stated": fails.append("unrowed scope")
	if Owner.guarantee(true, true, true, false) != "refused_beyond_rowed_scope_coverage_stated_never_guaranteed_or_no_guarantee": fails.append("refused beyond")
	if Owner.present("offered", true, "guaranteed") != "guaranteed_rowed_duration_stated_never_merely_offered": fails.append("guaranteed")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_duration_stated_never_guaranteed_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_duration_stated_never_claimed_or_guaranteed": fails.append("active")
	if Owner.present("offered", true, "claimed") != "claimed_rowed_duration_stated_never_merely_active_or_honoured": fails.append("claimed")
	if Owner.present("offered", true, "honoured") != "honoured_rowed_duration_stated_never_merely_claimed_or_void": fails.append("honoured")
	if Owner.present("offered", true, "expired") != "expired_rowed_duration_stated_never_void_or_no_guarantee": fails.append("expired")
	if Owner.present("offered", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_guarantee": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_duration_stated_never_guaranteed_or_unguaranteed": fails.append("offered")
	if Owner.present("offered", false, "guaranteed") != "presentation_refused_no_rowed_duration_case_held_offered_stated_never_guaranteed": fails.append("present unrowed")
	if Owner.present("unguaranteed", true, "guaranteed") != "presentation_refused_state_unguaranteed_stated_never_guaranteed": fails.append("present unguaranteed")
	if Owner.present("sideways", true, "guaranteed") != "refused": fails.append("present refused")
	if Owner.claim("active", true, true) != "claimed_rowed_rule_stated_never_honoured_expired_or_no_guarantee": fails.append("claim")
	if Owner.claim("active", false, true) != "claim_refused_no_rowed_rule_case_held_stated_never_claimed": fails.append("claim unrowed")
	if Owner.claim("active", true, false) != "claim_refused_beyond_rowed_scope_coverage_stated_never_claimed_or_no_guarantee": fails.append("claim beyond")
	if Owner.claim("void", true, true) != "claim_refused_state_void_stated_never_claimed": fails.append("claim void")
	if Owner.honour("claimed", true) != "honoured_rowed_coverage_stated_never_merely_claimed_void_or_no_guarantee": fails.append("honour")
	if Owner.honour("claimed", false) != "honour_refused_no_rowed_coverage_case_held_claimed_stated_never_honoured": fails.append("honour unrowed")
	if Owner.honour("active", true) != "honour_refused_state_active_stated_never_honoured": fails.append("honour active")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_expired_or_no_guarantee": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("honoured", true) != "void_refused_state_honoured_stated_never_void": fails.append("void honoured")
	if Owner.expire("guaranteed", true, false) != "standing_rowed_duration_stated_never_expired": fails.append("standing")
	if Owner.expire("active", true, true) != "expired_rowed_duration_elapsed_stated_never_void_or_no_guarantee": fails.append("expired elapsed")
	if Owner.expire("guaranteed", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("unguaranteed", true, true) != "expiry_refused_state_unguaranteed_stated_never_expired": fails.append("expire unguaranteed")
	for ev in ["no_subject", "no_guarantor", "no_trigger", "no_scope", "no_coverage", "no_duration", "no_claim_rule", "no_display_rule", "no_guarantee"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "guarantee_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_and_work_order_entries", "guarantee")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_99_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-272-01-F18-14-99-guarantee"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
