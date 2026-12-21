extends SceneTree
## Prompt 14.105 gate PASS PARTIAL VERIFY-278-01-F18-14-105-registration
const Owner = preload("res://scripts/scheduler_reciprocity_registration_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["registered_subject_evidenced", "registrar_evidenced", "registration_beneficiary_evidenced", "registration_trigger_evidenced", "registration_scope_evidenced", "registration_identifier_evidenced", "registration_duration_evidenced", "deregistration_rule_evidenced", "registration_display_rule_evidenced", "registration_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["menu_confirm_bind_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["registration_census", "registration_tuple", "registration_rule", "refusal_expiry_boundary", "hazard_labelling", "registration_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("registration census")
	if Owner.reachable("seasonal_and_repeating_entries", "registration_identifier"): fails.append("impossible 1")
	if Owner.reachable("queue_and_priority_lists", "deregistration_rule"): fails.append("impossible 2")
	if not Owner.reachable("manager_work_orders", "registration_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "registration_scope") or Owner.reachable("manager_work_orders", "sideways"): fails.append("unknown reachable")
	if Owner.register_case(true, true, true, true, true, true) != "registered_rowed_registrar_beneficiary_trigger_scope_identifier_stated_never_offered_or_unregistered": fails.append("register")
	if Owner.register_case(false, true, true, true, true, true) != "registration_refused_no_rowed_registrar_nothing_registered_stated": fails.append("unrowed registrar")
	if Owner.register_case(true, false, true, true, true, true) != "registration_refused_no_rowed_beneficiary_nothing_registered_stated": fails.append("unrowed beneficiary")
	if Owner.register_case(true, true, false, true, true, true) != "registration_refused_no_rowed_trigger_nothing_registered_stated": fails.append("unrowed trigger")
	if Owner.register_case(true, true, true, false, true, true) != "registration_refused_no_rowed_scope_nothing_registered_stated": fails.append("unrowed scope")
	if Owner.register_case(true, true, true, true, false, true) != "registration_refused_no_rowed_identifier_nothing_registered_stated": fails.append("unrowed identifier")
	if Owner.register_case(true, true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_registered_or_no_registration": fails.append("refused beyond")
	if Owner.present("offered", true, "registered") != "registered_rowed_duration_stated_never_merely_offered": fails.append("registered")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_duration_stated_never_registered_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_duration_stated_never_refused_or_registered": fails.append("active")
	if Owner.present("offered", true, "refused") != "refused_rowed_duration_stated_never_expired_or_no_registration": fails.append("refused outcome")
	if Owner.present("offered", true, "expired") != "expired_rowed_duration_stated_never_deregistered_or_no_registration": fails.append("expired")
	if Owner.present("offered", true, "deregistered") != "deregistered_rowed_duration_stated_never_void_or_no_registration": fails.append("deregistered")
	if Owner.present("offered", true, "void") != "void_rowed_duration_stated_never_conditional_or_no_registration": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_duration_stated_never_registered_or_unregistered": fails.append("offered")
	if Owner.present("offered", false, "registered") != "presentation_refused_no_rowed_duration_case_held_offered_stated_never_registered": fails.append("present unrowed")
	if Owner.present("unregistered", true, "registered") != "presentation_refused_state_unregistered_stated_never_registered": fails.append("present unregistered")
	if Owner.present("sideways", true, "registered") != "refused": fails.append("present refused")
	if Owner.refuse("offered", true) != "refused_rowed_rule_stated_never_expired_void_or_no_registration": fails.append("refuse")
	if Owner.refuse("offered", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("active", true) != "refusal_refused_state_active_stated_never_refused": fails.append("refuse active")
	if Owner.expire("active", true, true) != "expired_rowed_duration_elapsed_stated_never_deregistered_or_no_registration": fails.append("expire")
	if Owner.expire("active", true, false) != "standing_rowed_duration_unelapsed_stated_never_expired": fails.append("standing")
	if Owner.expire("active", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("refused", true, true) != "expiry_refused_state_refused_stated_never_expired": fails.append("expire refused")
	if Owner.deregister("active", true) != "deregistered_rowed_rule_stated_never_void_expired_or_no_registration": fails.append("deregister")
	if Owner.deregister("active", false) != "deregistration_refused_no_rowed_rule_case_held_stated_never_deregistered": fails.append("deregister unrowed")
	if Owner.deregister("expired", true) != "deregistration_refused_state_expired_stated_never_deregistered": fails.append("deregister expired")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_deregistered_or_no_registration": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("deregistered", true) != "void_refused_state_deregistered_stated_never_void": fails.append("void deregistered")
	for ev in ["no_subject", "no_registrar", "no_beneficiary", "no_trigger", "no_scope", "no_identifier", "no_duration", "no_deregistration_rule", "no_display_rule", "no_registration"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "registration_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_work_orders", "registration")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_105_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-278-01-F18-14-105-registration"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
