extends SceneTree
## Prompt 14.103 gate PASS PARTIAL VERIFY-276-01-F18-14-103-custody
const Owner = preload("res://scripts/scheduler_reciprocity_custody_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["held_subject_evidenced", "custodian_evidenced", "depositor_evidenced", "custody_trigger_evidenced", "custody_scope_evidenced", "release_condition_evidenced", "custody_duration_evidenced", "custody_display_rule_evidenced", "custody_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["menu_confirm_bind_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["custody_census", "custody_tuple", "custody_deposit_rule", "refusal_release_boundary", "hazard_labelling", "custody_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("custody census")
	if Owner.reachable("repeat_condition_settings", "custody_duration"): fails.append("impossible 1")
	if Owner.reachable("hauling_labour_queues", "release_condition"): fails.append("impossible 2")
	if not Owner.reachable("manager_order_entries", "custody_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "custody_scope") or Owner.reachable("manager_order_entries", "sideways"): fails.append("unknown reachable")
	if Owner.deposit_case(true, true, true, true, true) != "held_rowed_custodian_depositor_trigger_scope_stated_never_offered_or_unheld": fails.append("deposit")
	if Owner.deposit_case(false, true, true, true, true) != "custody_refused_no_rowed_custodian_nothing_held_stated": fails.append("unrowed custodian")
	if Owner.deposit_case(true, false, true, true, true) != "custody_refused_no_rowed_depositor_nothing_held_stated": fails.append("unrowed depositor")
	if Owner.deposit_case(true, true, false, true, true) != "custody_refused_no_rowed_trigger_nothing_held_stated": fails.append("unrowed trigger")
	if Owner.deposit_case(true, true, true, false, true) != "custody_refused_no_rowed_scope_nothing_held_stated": fails.append("unrowed scope")
	if Owner.deposit_case(true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_held_or_no_custody": fails.append("refused beyond")
	if Owner.present("offered", true, "held") != "held_rowed_release_condition_stated_never_merely_offered": fails.append("held")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_release_condition_stated_never_held_or_void": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_release_condition_stated_never_refused_or_held": fails.append("active")
	if Owner.present("offered", true, "refused") != "refused_rowed_release_condition_stated_never_released_or_no_custody": fails.append("refused outcome")
	if Owner.present("offered", true, "released") != "released_rowed_release_condition_stated_never_reclaimed_or_no_custody": fails.append("released")
	if Owner.present("offered", true, "reclaimed") != "reclaimed_rowed_release_condition_stated_never_void_or_no_custody": fails.append("reclaimed")
	if Owner.present("offered", true, "void") != "void_rowed_release_condition_stated_never_conditional_or_no_custody": fails.append("void")
	if Owner.present("offered", true, "") != "offered_rowed_release_condition_stated_never_held_or_unheld": fails.append("offered")
	if Owner.present("offered", false, "held") != "presentation_refused_no_rowed_release_condition_case_held_offered_stated_never_held": fails.append("present unrowed")
	if Owner.present("unheld", true, "held") != "presentation_refused_state_unheld_stated_never_held": fails.append("present unheld")
	if Owner.present("sideways", true, "held") != "refused": fails.append("present refused")
	if Owner.refuse("offered", true) != "refused_rowed_rule_stated_never_released_void_or_no_custody": fails.append("refuse")
	if Owner.refuse("offered", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("active", true) != "refusal_refused_state_active_stated_never_refused": fails.append("refuse active")
	if Owner.release("active", true, true) != "released_rowed_release_condition_met_stated_never_reclaimed_or_no_custody": fails.append("release")
	if Owner.release("active", true, false) != "standing_rowed_release_condition_unmet_stated_never_released": fails.append("standing")
	if Owner.release("active", false, true) != "release_refused_no_rowed_release_condition_case_held_stated_never_released": fails.append("release unrowed")
	if Owner.release("refused", true, true) != "release_refused_state_refused_stated_never_released": fails.append("release refused")
	if Owner.reclaim("active", true) != "reclaimed_rowed_rule_stated_never_void_released_or_no_custody": fails.append("reclaim")
	if Owner.reclaim("active", false) != "reclaim_refused_no_rowed_rule_case_held_stated_never_reclaimed": fails.append("reclaim unrowed")
	if Owner.reclaim("released", true) != "reclaim_refused_state_released_stated_never_reclaimed": fails.append("reclaim released")
	if Owner.void_case("active", true) != "void_rowed_rule_stated_never_conditional_reclaimed_or_no_custody": fails.append("void case")
	if Owner.void_case("active", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("reclaimed", true) != "void_refused_state_reclaimed_stated_never_void": fails.append("void reclaimed")
	for ev in ["no_subject", "no_custodian", "no_depositor", "no_trigger", "no_scope", "no_release_condition", "no_custody_duration", "no_display_rule", "no_custody"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "custody_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_order_entries", "custody")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_103_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-276-01-F18-14-103-custody"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
