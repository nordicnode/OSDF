extends SceneTree
## Prompt 14.97 gate PASS PARTIAL VERIFY-270-01-F18-14-97-consent
const Owner = preload("res://scripts/scheduler_consent_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["consented_subject_evidenced", "consenting_party_evidenced", "consent_trigger_evidenced", "consent_scope_evidenced", "consent_duration_evidenced", "revocation_rule_evidenced", "refusal_consequence_evidenced", "consent_display_rule_evidenced", "consent_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "manager_conditions_confirm_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["consent_census", "consent_tuple", "consent_grant_rule", "expiry_revocation_boundary", "hazard_labelling", "consent_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 36 or c["reachable"] != 34 or c["impossible"] != 2: fails.append("consent census")
	if Owner.reachable("cancellation_confirmations", "consent_duration"): fails.append("impossible 1")
	if Owner.reachable("condition_quantity_entries", "refusal_consequence"): fails.append("impossible 2")
	if not Owner.reachable("work_order_manager_entries", "consent_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "consent_scope") or Owner.reachable("work_order_manager_entries", "sideways"): fails.append("unknown reachable")
	if Owner.consent(true, true, true, true) != "consented_rowed_party_trigger_scope_stated_never_asked_or_unasked": fails.append("consent")
	if Owner.consent(false, true, true, true) != "consent_refused_no_rowed_party_nothing_consented_stated": fails.append("unrowed party")
	if Owner.consent(true, false, true, true) != "consent_refused_no_rowed_trigger_nothing_consented_stated": fails.append("unrowed trigger")
	if Owner.consent(true, true, false, true) != "consent_refused_no_rowed_scope_nothing_consented_stated": fails.append("unrowed scope")
	if Owner.consent(true, true, true, false) != "refused_beyond_rowed_scope_stated_never_consented_or_no_consent": fails.append("refused beyond")
	if Owner.present("asked", true, "consented") != "consented_rowed_duration_stated_never_merely_asked": fails.append("consented")
	if Owner.present("asked", true, "refused") != "refused_rowed_duration_stated_never_conditional_or_no_consent": fails.append("refused")
	if Owner.present("asked", true, "conditional") != "conditional_rowed_duration_stated_never_consented_or_refused": fails.append("conditional")
	if Owner.present("asked", true, "expired") != "expired_rowed_duration_stated_never_revoked_or_no_consent": fails.append("expired")
	if Owner.present("asked", true, "revoked") != "revoked_rowed_duration_stated_never_withdrawn_or_no_consent": fails.append("revoked")
	if Owner.present("asked", true, "withdrawn") != "withdrawn_rowed_duration_stated_never_revoked_or_no_consent": fails.append("withdrawn")
	if Owner.present("asked", true, "") != "asked_rowed_duration_stated_never_consented_or_refused": fails.append("asked")
	if Owner.present("asked", false, "consented") != "presentation_refused_no_rowed_duration_case_held_asked_stated_never_consented": fails.append("present unrowed")
	if Owner.present("unasked", true, "consented") != "presentation_refused_state_unasked_stated_never_consented": fails.append("present unasked")
	if Owner.present("sideways", true, "consented") != "refused": fails.append("present refused")
	if Owner.revoke("consented", true) != "revoked_rowed_rule_stated_never_expired_withdrawn_or_no_consent": fails.append("revoke")
	if Owner.revoke("consented", false) != "revocation_refused_no_rowed_rule_case_held_stated_never_revoked": fails.append("revoke unrowed")
	if Owner.revoke("refused", true) != "revocation_refused_state_refused_stated_never_revoked": fails.append("revoke refused")
	if Owner.expire("consented", true, false) != "standing_rowed_duration_stated_never_expired": fails.append("standing")
	if Owner.expire("conditional", true, true) != "expired_rowed_duration_elapsed_stated_never_revoked_or_no_consent": fails.append("expired elapsed")
	if Owner.expire("consented", false, true) != "expiry_refused_no_rowed_duration_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("unasked", true, true) != "expiry_refused_state_unasked_stated_never_expired": fails.append("expire unasked")
	for ev in ["no_subject", "no_party", "no_trigger", "no_scope", "no_duration", "no_revocation_rule", "no_refusal_consequence", "no_display_rule", "no_consent"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "consent_census")["ok"]: fails.append("unknown surface")
	if Owner.row("work_order_manager_entries", "consent")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_97_gate PASS PARTIAL census combinations 36 reachable 34 VERIFY-270-01-F18-14-97-consent"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
