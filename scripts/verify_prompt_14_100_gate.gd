extends SceneTree
## Prompt 14.100 gate PASS PARTIAL VERIFY-273-01-F18-14-100-delegation
const Owner = preload("res://scripts/scheduler_reciprocity_delegation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["delegated_subject_evidenced", "delegator_evidenced", "delegate_evidenced", "delegation_trigger_evidenced", "delegation_scope_evidenced", "delegation_duration_evidenced", "revocation_rule_evidenced", "delegation_display_rule_evidenced", "delegation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "manager_conditions_confirm_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["delegation_census", "delegation_tuple", "delegation_grant_rule", "exercise_revocation_boundary", "hazard_labelling", "delegation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("delegation census")
	if Owner.reachable("cancellation_and_suspension_entries", "revocation_rule"): fails.append("impossible 1")
	if Owner.reachable("priority_and_repeat_settings", "delegation_duration"): fails.append("impossible 2")
	if not Owner.reachable("workshop_and_manager_orders", "delegation_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "delegation_scope") or Owner.reachable("workshop_and_manager_orders", "sideways"): fails.append("unknown reachable")
	if Owner.delegate_case(true, true, true, true, true) != "delegated_rowed_delegator_delegate_trigger_scope_stated_never_offered_or_undelegated": fails.append("delegate")
	if Owner.delegate_case(false, true, true, true, true) != "delegation_refused_no_rowed_delegator_nothing_delegated_stated": fails.append("unrowed delegator")
	if Owner.delegate_case(true, false, true, true, true) != "delegation_refused_no_rowed_delegate_nothing_delegated_stated": fails.append("unrowed delegate")
	if Owner.delegate_case(true, true, false, true, true) != "delegation_refused_no_rowed_trigger_nothing_delegated_stated": fails.append("unrowed trigger")
	if Owner.delegate_case(true, true, true, false, true) != "delegation_refused_no_rowed_scope_nothing_delegated_stated": fails.append("unrowed scope")
	if Owner.delegate_case(true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_delegated_or_no_delegation": fails.append("refused beyond")
	if Owner.present("offered", true, "delegated") != "delegated_rowed_duration_stated_never_merely_offered": fails.append("delegated")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_duration_stated_never_delegated_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_duration_stated_never_exercised_or_delegated": fails.append("active")
	if Owner.present("offered", true, "exercised") != "exercised_rowed_duration_stated_never_merely_active_or_revoked": fails.append("exercised")
	if Owner.present("offered", true, "expired") != "expired_rowed_duration_stated_never_revoked_or_no_delegation": fails.append("expired")
	if Owner.present("offered", true, "revoked") != "revoked_rowed_duration_stated_never_void_or_no_delegation": fails.append("revoked")
	if Owner.present("offered", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_delegation": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_duration_stated_never_delegated_or_undelegated": fails.append("offered")
	if Owner.present("offered", false, "delegated") != "presentation_refused_no_rowed_duration_case_held_offered_stated_never_delegated": fails.append("present unrowed")
	if Owner.present("undelegated", true, "delegated") != "presentation_refused_state_undelegated_stated_never_delegated": fails.append("present undelegated")
	if Owner.present("sideways", true, "delegated") != "refused": fails.append("present refused")
	if Owner.exercise("active", true, true) != "exercised_rowed_scope_stated_never_expired_revoked_or_no_delegation": fails.append("exercise")
	if Owner.exercise("active", false, true) != "exercise_refused_no_rowed_scope_case_held_stated_never_exercised": fails.append("exercise unrowed")
	if Owner.exercise("active", true, false) != "exercise_refused_beyond_rowed_scope_stated_never_exercised_or_no_delegation": fails.append("exercise beyond")
	if Owner.exercise("void", true, true) != "exercise_refused_state_void_stated_never_exercised": fails.append("exercise void")
	if Owner.revoke("active", true) != "revoked_rowed_rule_stated_never_void_expired_or_no_delegation": fails.append("revoke")
	if Owner.revoke("active", false) != "revocation_refused_no_rowed_rule_case_held_stated_never_revoked": fails.append("revoke unrowed")
	if Owner.revoke("exercised", true) != "revocation_refused_state_exercised_stated_never_revoked": fails.append("revoke exercised")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_revoked_or_no_delegation": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("revoked", true) != "void_refused_state_revoked_stated_never_void": fails.append("void revoked")
	if Owner.expire("delegated", true, false) != "standing_rowed_duration_stated_never_expired": fails.append("standing")
	if Owner.expire("active", true, true) != "expired_rowed_duration_elapsed_stated_never_revoked_or_no_delegation": fails.append("expired elapsed")
	if Owner.expire("delegated", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("undelegated", true, true) != "expiry_refused_state_undelegated_stated_never_expired": fails.append("expire undelegated")
	for ev in ["no_subject", "no_delegator", "no_delegate", "no_trigger", "no_scope", "no_duration", "no_revocation_rule", "no_display_rule", "no_delegation"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "delegation_census")["ok"]: fails.append("unknown surface")
	if Owner.row("workshop_and_manager_orders", "delegation")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_100_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-273-01-F18-14-100-delegation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
