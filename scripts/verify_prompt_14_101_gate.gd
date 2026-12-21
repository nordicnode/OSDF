extends SceneTree
## Prompt 14.101 gate PASS PARTIAL VERIFY-274-01-F18-14-101-ratification
const Owner = preload("res://scripts/scheduler_reciprocity_ratification_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["ratified_subject_evidenced", "ratifier_evidenced", "original_actor_evidenced", "ratification_trigger_evidenced", "ratification_scope_evidenced", "effective_date_evidenced", "refusal_rule_evidenced", "ratification_display_rule_evidenced", "ratification_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["menu_confirm_bind_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["ratification_census", "ratification_tuple", "ratification_grant_rule", "refusal_revocation_boundary", "hazard_labelling", "ratification_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("ratification census")
	if Owner.reachable("priority_entries", "effective_date"): fails.append("impossible 1")
	if Owner.reachable("repeating_order_lists", "refusal_rule"): fails.append("impossible 2")
	if not Owner.reachable("manager_orders", "ratification_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "ratification_scope") or Owner.reachable("manager_orders", "sideways"): fails.append("unknown reachable")
	if Owner.ratify_case(true, true, true, true, true) != "ratified_rowed_ratifier_actor_trigger_scope_stated_never_offered_or_unratified": fails.append("ratify")
	if Owner.ratify_case(false, true, true, true, true) != "ratification_refused_no_rowed_ratifier_nothing_ratified_stated": fails.append("unrowed ratifier")
	if Owner.ratify_case(true, false, true, true, true) != "ratification_refused_no_rowed_original_actor_nothing_ratified_stated": fails.append("unrowed actor")
	if Owner.ratify_case(true, true, false, true, true) != "ratification_refused_no_rowed_trigger_nothing_ratified_stated": fails.append("unrowed trigger")
	if Owner.ratify_case(true, true, true, false, true) != "ratification_refused_no_rowed_scope_nothing_ratified_stated": fails.append("unrowed scope")
	if Owner.ratify_case(true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_ratified_or_no_ratification": fails.append("refused beyond")
	if Owner.present("offered", true, "ratified") != "ratified_rowed_effective_date_stated_never_merely_offered": fails.append("ratified")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_effective_date_stated_never_ratified_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_effective_date_stated_never_refused_or_ratified": fails.append("active")
	if Owner.present("offered", true, "refused") != "refused_rowed_effective_date_stated_never_expired_or_no_ratification": fails.append("refused outcome")
	if Owner.present("offered", true, "expired") != "expired_rowed_effective_date_stated_never_revoked_or_no_ratification": fails.append("expired")
	if Owner.present("offered", true, "revoked") != "revoked_rowed_effective_date_stated_never_void_or_no_ratification": fails.append("revoked")
	if Owner.present("offered", true, "void") != "void_rowed_effective_date_stated_never_conditional_or_no_ratification": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_effective_date_stated_never_ratified_or_unratified": fails.append("offered")
	if Owner.present("offered", false, "ratified") != "presentation_refused_no_rowed_effective_date_case_held_offered_stated_never_ratified": fails.append("present unrowed")
	if Owner.present("unratified", true, "ratified") != "presentation_refused_state_unratified_stated_never_ratified": fails.append("present unratified")
	if Owner.present("sideways", true, "ratified") != "refused": fails.append("present refused")
	if Owner.refuse("offered", true) != "refused_rowed_rule_stated_never_expired_void_or_no_ratification": fails.append("refuse")
	if Owner.refuse("offered", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("active", true) != "refusal_refused_state_active_stated_never_refused": fails.append("refuse active")
	if Owner.revoke("active", true) != "revoked_rowed_rule_stated_never_void_expired_or_no_ratification": fails.append("revoke")
	if Owner.revoke("active", false) != "revocation_refused_no_rowed_rule_case_held_stated_never_revoked": fails.append("revoke unrowed")
	if Owner.revoke("refused", true) != "revocation_refused_state_refused_stated_never_revoked": fails.append("revoke refused")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_revoked_or_no_ratification": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("revoked", true) != "void_refused_state_revoked_stated_never_void": fails.append("void revoked")
	if Owner.expire("ratified", true, false) != "standing_rowed_effective_date_stated_never_expired": fails.append("standing")
	if Owner.expire("active", true, true) != "expired_rowed_effective_date_elapsed_stated_never_revoked_or_no_ratification": fails.append("expired elapsed")
	if Owner.expire("ratified", false, true) != "expiry_refused_no_rowed_effective_date_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("unratified", true, true) != "expiry_refused_state_unratified_stated_never_expired": fails.append("expire unratified")
	for ev in ["no_subject", "no_ratifier", "no_original_actor", "no_trigger", "no_scope", "no_effective_date", "no_refusal_rule", "no_display_rule", "no_ratification"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "ratification_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_orders", "ratification")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_101_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-274-01-F18-14-101-ratification"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
