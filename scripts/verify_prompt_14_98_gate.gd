extends SceneTree
## Prompt 14.98 gate PASS PARTIAL VERIFY-271-01-F18-14-98-commitment
const Owner = preload("res://scripts/scheduler_commitment_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["committed_subject_evidenced", "committing_party_evidenced", "commitment_trigger_evidenced", "commitment_scope_evidenced", "commitment_duration_evidenced", "release_rule_evidenced", "breach_consequence_evidenced", "commitment_display_rule_evidenced", "commitment_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "manager_conditions_confirm_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["commitment_census", "commitment_tuple", "commitment_grant_rule", "expiry_release_boundary", "hazard_labelling", "commitment_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("commitment census")
	if Owner.reachable("scheduled_task_displays", "breach_consequence"): fails.append("impossible 1")
	if Owner.reachable("order_queue_rows", "commitment_duration"): fails.append("impossible 2")
	if not Owner.reachable("manager_order_entries", "commitment_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "commitment_scope") or Owner.reachable("manager_order_entries", "sideways"): fails.append("unknown reachable")
	if Owner.commit(true, true, true, true) != "committed_rowed_party_trigger_scope_stated_never_offered_or_uncommitted": fails.append("commit")
	if Owner.commit(false, true, true, true) != "commitment_refused_no_rowed_party_nothing_committed_stated": fails.append("unrowed party")
	if Owner.commit(true, false, true, true) != "commitment_refused_no_rowed_trigger_nothing_committed_stated": fails.append("unrowed trigger")
	if Owner.commit(true, true, false, true) != "commitment_refused_no_rowed_scope_nothing_committed_stated": fails.append("unrowed scope")
	if Owner.commit(true, true, true, false) != "refused_beyond_rowed_scope_stated_never_committed_or_no_commitment": fails.append("refused beyond")
	if Owner.present("offered", true, "committed") != "committed_rowed_duration_stated_never_merely_offered": fails.append("committed")
	if Owner.present("offered", true, "conditional") != "conditional_rowed_duration_stated_never_committed_or_breached": fails.append("conditional")
	if Owner.present("offered", true, "active") != "active_rowed_duration_stated_never_fulfilled_or_committed": fails.append("active")
	if Owner.present("offered", true, "fulfilled") != "fulfilled_rowed_duration_stated_never_merely_active_or_breached": fails.append("fulfilled")
	if Owner.present("offered", true, "expired") != "expired_rowed_duration_stated_never_released_or_no_commitment": fails.append("expired")
	if Owner.present("offered", true, "released") != "released_rowed_duration_stated_never_expired_or_no_commitment": fails.append("released")
	if Owner.present("offered", true, "breached") != "breached_rowed_duration_stated_never_conditional_or_no_commitment": fails.append("breached")
	if Owner.present("offered", true, "") != "offered_rowed_duration_stated_never_committed_or_uncommitted": fails.append("offered")
	if Owner.present("offered", false, "committed") != "presentation_refused_no_rowed_duration_case_held_offered_stated_never_committed": fails.append("present unrowed")
	if Owner.present("uncommitted", true, "committed") != "presentation_refused_state_uncommitted_stated_never_committed": fails.append("present uncommitted")
	if Owner.present("sideways", true, "committed") != "refused": fails.append("present refused")
	if Owner.release("committed", true) != "released_rowed_rule_stated_never_expired_breached_or_no_commitment": fails.append("release")
	if Owner.release("active", false) != "release_refused_no_rowed_rule_case_held_stated_never_released": fails.append("release unrowed")
	if Owner.release("breached", true) != "release_refused_state_breached_stated_never_released": fails.append("release breached")
	if Owner.breach("active", true) != "breached_rowed_consequence_stated_never_conditional_fulfilled_or_no_commitment": fails.append("breach")
	if Owner.breach("committed", false) != "breach_refused_no_rowed_consequence_case_held_stated_never_breached": fails.append("breach unrowed")
	if Owner.breach("fulfilled", true) != "breach_refused_state_fulfilled_stated_never_breached": fails.append("breach fulfilled")
	if Owner.expire("committed", true, false) != "standing_rowed_duration_stated_never_expired": fails.append("standing")
	if Owner.expire("active", true, true) != "expired_rowed_duration_elapsed_stated_never_released_or_no_commitment": fails.append("expired elapsed")
	if Owner.expire("committed", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("uncommitted", true, true) != "expiry_refused_state_uncommitted_stated_never_expired": fails.append("expire uncommitted")
	for ev in ["no_subject", "no_party", "no_trigger", "no_scope", "no_duration", "no_release_rule", "no_breach_consequence", "no_display_rule", "no_commitment"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "commitment_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_order_entries", "commitment")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_98_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-271-01-F18-14-98-commitment"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
