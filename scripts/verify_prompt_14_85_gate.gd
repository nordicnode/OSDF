extends SceneTree
## Prompt 14.85 gate PASS PARTIAL VERIFY-258-01-F18-14-85-exception
const Owner = preload("res://scripts/scheduler_exception_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["excepted_subject_evidenced", "exception_source_evidenced", "exception_kind_evidenced", "applicability_condition_evidenced", "precedence_rule_evidenced", "expiry_revocation_trigger_evidenced", "conflict_handling_evidenced", "display_rule_evidenced", "exception_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "orders_exceptions_bind_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_quantity_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["exception_census", "exception_tuple", "grant_apply_rule", "precedence_conflict_boundary", "hazard_labelling", "exception_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("exception census")
	if Owner.reachable("manager_order_totals", "conflict_handling"): fails.append("exception impossible 1")
	if Owner.reachable("pending_suspended_task_displays", "precedence_over_general_rule"): fails.append("exception impossible 2")
	if not Owner.reachable("job_task_queues", "exception_kind") or not Owner.reachable("standing_order_exceptions", "applicability_condition"): fails.append("reachable forms")
	if Owner.reachable("lottery", "exception_kind") or Owner.reachable("job_task_queues", "sideways"): fails.append("unknown refused reachable")
	if Owner.grant(true, true, true) != "excepted_rowed_source_kind_condition_stated_never_exempt": fails.append("grant interim")
	if Owner.grant(false, true, true) != "grant_refused_no_rowed_source_nothing_excepted_stated": fails.append("grant unrowed source interim")
	if Owner.grant(true, false, true) != "grant_refused_no_rowed_kind_nothing_excepted_stated": fails.append("grant unrowed kind interim")
	if Owner.grant(true, true, false) != "grant_refused_no_rowed_condition_nothing_excepted_stated": fails.append("grant unrowed condition interim")
	if Owner.apply_exception("excepted", true) != "excepted_condition_met_stated_never_general": fails.append("apply interim")
	if Owner.apply_exception("conditional", false) != "conditional_condition_unmet_stated_never_excepted": fails.append("apply condition unmet interim")
	if Owner.apply_exception("expired", true) != "apply_refused_state_expired_stated_never_excepted": fails.append("apply expired interim")
	if Owner.apply_exception("revoked", true) != "apply_refused_state_revoked_stated_never_excepted": fails.append("apply revoked interim")
	if Owner.apply_exception("sideways", true) != "refused": fails.append("apply refused")
	if Owner.precedence(true, true) != "overridden_rowed_precedence_stated_never_conditional": fails.append("precedence interim")
	if Owner.precedence(false, true) != "general_rule_stands_no_rowed_precedence_stated_never_overridden": fails.append("precedence unrowed interim")
	if Owner.precedence(true, false) != "general_rule_stands_exception_not_applicable_stated_never_overridden": fails.append("precedence not applicable interim")
	if Owner.expire("excepted", true) != "expired_rowed_trigger_stated_never_live": fails.append("expire interim")
	if Owner.expire("excepted", false) != "expiry_refused_no_rowed_trigger_case_held_stated_never_expired": fails.append("expire unrowed interim")
	if Owner.expire("general", true) != "expiry_refused_state_general_stated_never_expired": fails.append("expire general interim")
	if Owner.revoke("conditional", true) != "revoked_rowed_trigger_stated_never_suspended": fails.append("revoke interim")
	if Owner.revoke("conditional", false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked": fails.append("revoke unrowed interim")
	if Owner.revoke("sideways", true) != "refused": fails.append("revoke refused")
	if Owner.conflict(true, true) != "excepted_first_rowed_conflict_rule_stated_never_general": fails.append("conflict first interim")
	if Owner.conflict(true, false) != "excepted_second_rowed_conflict_rule_stated_never_general": fails.append("conflict second interim")
	if Owner.conflict(false, true) != "conditional_conflict_unresolved_held_stated_never_excepted": fails.append("conflict unrowed interim")
	if Owner.boundary("no_subject") != "no_excepted_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_exception_source_absence_stated_nothing_excepted": fails.append("boundary source interim")
	if Owner.boundary("no_kind") != "no_exception_kind_absence_stated_nothing_excepted": fails.append("boundary kind interim")
	if Owner.boundary("no_condition") != "no_applicability_condition_absence_stated_nothing_excepted": fails.append("boundary condition interim")
	if Owner.boundary("no_precedence") != "no_precedence_rule_absence_stated_general_rule_stands": fails.append("boundary precedence interim")
	if Owner.boundary("no_expiry_trigger") != "no_expiry_revocation_trigger_absence_stated_never_expired": fails.append("boundary expiry interim")
	if Owner.boundary("no_conflict_rule") != "no_conflict_handling_absence_stated_case_held_conditional": fails.append("boundary conflict interim")
	if Owner.boundary("no_exception") != "no_exception_surface_row_stated_never_general": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("conditional") == Owner.variant_state("general"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "exception_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_task_queues", "exception")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean exception")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_85_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-258-01-F18-14-85-exception"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
