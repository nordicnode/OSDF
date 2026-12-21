extends SceneTree
## Prompt 14.89 gate PASS PARTIAL VERIFY-262-01-F18-14-89-delegation
const Owner = preload("res://scripts/scheduler_delegation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["delegated_subject_evidenced", "delegator_evidenced", "delegate_or_proxy_evidenced", "delegation_kind_evidenced", "scope_of_delegated_power_evidenced", "revocation_trigger_evidenced", "accountability_rule_evidenced", "delegation_display_rule_evidenced", "delegation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["delegation_census", "delegation_tuple", "delegation_scope_rule", "revocation_accountability_boundary", "hazard_labelling", "delegation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("delegation census")
	if Owner.reachable("order_priority_totals", "accountability_rule"): fails.append("impossible 1")
	if Owner.reachable("cancellation_completion_lists", "scope_of_delegated_power"): fails.append("impossible 2")
	if not Owner.reachable("scheduled_job_lists", "delegation_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "delegation_kind") or Owner.reachable("scheduled_job_lists", "sideways"): fails.append("unknown reachable")
	if Owner.delegate(true, true, true, true) != "delegated_rowed_delegator_delegate_kind_scope_stated_never_direct": fails.append("delegate")
	if Owner.delegate(false, true, true, true) != "delegation_refused_no_rowed_delegator_nothing_delegated_stated": fails.append("delegate unrowed delegator")
	if Owner.delegate(true, false, true, true) != "delegation_refused_no_rowed_delegate_or_proxy_nothing_delegated_stated": fails.append("delegate unrowed delegate")
	if Owner.delegate(true, true, false, true) != "delegation_refused_no_rowed_kind_nothing_delegated_stated": fails.append("delegate unrowed kind")
	if Owner.delegate(true, true, true, false) != "refused_beyond_rowed_scope_of_delegated_power_stated_never_delegated": fails.append("refused beyond scope")
	if Owner.present("delegated", true, false) != "proxied_rowed_delegate_or_proxy_stated_never_direct": fails.append("proxied")
	if Owner.present("delegated", true, true) != "shared_rowed_sharing_stated_never_proxied_or_direct": fails.append("shared")
	if Owner.present("delegated", false, false) != "presentation_refused_no_rowed_proxy_case_held_delegated_stated_never_direct": fails.append("present unrowed")
	if Owner.present("direct", true, false) != "presentation_refused_state_direct_stated_never_proxied": fails.append("present direct")
	if Owner.present("sideways", true, false) != "refused": fails.append("present refused")
	if Owner.revoke("delegated", true, false) != "revoking_rowed_trigger_stated_never_revoked": fails.append("revoke")
	if Owner.revoke("revoking", true, true) != "revoked_rowed_revocation_complete_stated_never_no_delegation_or_direct": fails.append("revoked")
	if Owner.revoke("proxied", false, false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking": fails.append("revoke unrowed")
	if Owner.revoke("direct", true, true) != "revocation_refused_state_direct_stated_never_revoked": fails.append("revoke direct")
	if Owner.expire("delegated", true) != "expired_rowed_expiry_stated_never_revoked_or_no_delegation": fails.append("expire")
	if Owner.expire("delegated", false) != "expiry_refused_no_rowed_expiry_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("revoked", true) != "expiry_refused_state_revoked_stated_never_expired": fails.append("expire revoked")
	if Owner.boundary("no_subject") != "no_delegated_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_delegator") != "no_delegator_absence_stated_nothing_delegated": fails.append("b delegator")
	if Owner.boundary("no_delegate") != "no_delegate_or_proxy_absence_stated_nothing_delegated": fails.append("b delegate")
	if Owner.boundary("no_kind") != "no_delegation_kind_absence_stated_nothing_delegated": fails.append("b kind")
	if Owner.boundary("no_scope") != "no_scope_of_delegated_power_absence_stated_never_delegated": fails.append("b scope")
	if Owner.boundary("no_revocation_trigger") != "no_revocation_trigger_absence_stated_never_revoked": fails.append("b revocation")
	if Owner.boundary("no_accountability") != "no_accountability_rule_absence_stated_never_invented": fails.append("b accountability")
	if Owner.boundary("no_display_rule") != "no_delegation_display_rule_absence_stated_never_shown": fails.append("b display")
	if Owner.boundary("no_delegation") != "no_delegation_surface_row_stated_never_direct": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("delegated") == Owner.variant_state("direct"): fails.append("distinct delegated")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "delegation_census")["ok"]: fails.append("unknown surface")
	if Owner.row("scheduled_job_lists", "delegation")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_89_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-262-01-F18-14-89-delegation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
