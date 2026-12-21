extends SceneTree
## Prompt 14.90 gate PASS PARTIAL VERIFY-263-01-F18-14-90-attestation
const Owner = preload("res://scripts/scheduler_attestation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["attested_subject_evidenced", "attestor_evidenced", "attestation_kind_evidenced", "evidence_basis_evidenced", "verification_method_evidenced", "expiry_revocation_trigger_evidenced", "dispute_handling_evidenced", "attestation_display_rule_evidenced", "attestation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["attestation_census", "attestation_tuple", "attestation_evidence_rule", "expiry_dispute_boundary", "hazard_labelling", "attestation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("attestation census")
	if Owner.reachable("order_priority_totals", "dispute_handling"): fails.append("impossible 1")
	if Owner.reachable("cancellation_completion_lists", "verification_method"): fails.append("impossible 2")
	if not Owner.reachable("scheduled_job_lists", "attestation_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "attestation_kind") or Owner.reachable("scheduled_job_lists", "sideways"): fails.append("unknown reachable")
	if Owner.attest(true, true, true, true) != "attested_rowed_attestor_kind_evidence_stated_never_verified_or_unattested": fails.append("attest")
	if Owner.attest(false, true, true, true) != "attestation_refused_no_rowed_attestor_nothing_attested_stated": fails.append("attest unrowed attestor")
	if Owner.attest(true, false, true, true) != "attestation_refused_no_rowed_kind_nothing_attested_stated": fails.append("attest unrowed kind")
	if Owner.attest(true, true, false, true) != "attestation_refused_no_rowed_evidence_basis_nothing_attested_stated": fails.append("attest unrowed evidence")
	if Owner.attest(true, true, true, false) != "refused_beyond_rowed_evidence_basis_stated_never_attested": fails.append("refused beyond evidence")
	if Owner.present("attested", true, false) != "verified_rowed_verification_method_stated_never_merely_attested": fails.append("verified")
	if Owner.present("attested", true, true) != "disputed_rowed_dispute_stated_never_verified_or_attested": fails.append("disputed")
	if Owner.present("attested", false, false) != "presentation_refused_no_rowed_verification_method_case_held_attested_stated_never_verified": fails.append("present unrowed")
	if Owner.present("unattested", true, false) != "presentation_refused_state_unattested_stated_never_verified": fails.append("present unattested")
	if Owner.present("sideways", true, false) != "refused": fails.append("present refused")
	if Owner.revoke("attested", true, false) != "revoking_rowed_trigger_stated_never_revoked": fails.append("revoke")
	if Owner.revoke("revoking", true, true) != "revoked_rowed_revocation_complete_stated_never_no_attestation_or_unattested": fails.append("revoked")
	if Owner.revoke("verified", false, false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking": fails.append("revoke unrowed")
	if Owner.revoke("unattested", true, true) != "revocation_refused_state_unattested_stated_never_revoked": fails.append("revoke unattested")
	if Owner.expire("attested", true) != "expired_rowed_expiry_stated_never_revoked_or_no_attestation": fails.append("expire")
	if Owner.expire("attested", false) != "expiry_refused_no_rowed_expiry_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("revoked", true) != "expiry_refused_state_revoked_stated_never_expired": fails.append("expire revoked")
	if Owner.boundary("no_subject") != "no_attested_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_attestor") != "no_attestor_absence_stated_nothing_attested": fails.append("b attestor")
	if Owner.boundary("no_kind") != "no_attestation_kind_absence_stated_nothing_attested": fails.append("b kind")
	if Owner.boundary("no_evidence") != "no_evidence_basis_absence_stated_nothing_attested": fails.append("b evidence")
	if Owner.boundary("no_verification") != "no_verification_method_absence_stated_never_verified": fails.append("b verification")
	if Owner.boundary("no_expiry_trigger") != "no_expiry_revocation_trigger_absence_stated_never_revoked_or_expired": fails.append("b expiry")
	if Owner.boundary("no_dispute") != "no_dispute_handling_absence_stated_never_invented": fails.append("b dispute")
	if Owner.boundary("no_display_rule") != "no_attestation_display_rule_absence_stated_never_shown": fails.append("b display")
	if Owner.boundary("no_attestation") != "no_attestation_surface_row_stated_never_unattested": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("attested") == Owner.variant_state("unattested"): fails.append("distinct attested")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "attestation_census")["ok"]: fails.append("unknown surface")
	if Owner.row("scheduled_job_lists", "attestation")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_90_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-263-01-F18-14-90-attestation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
