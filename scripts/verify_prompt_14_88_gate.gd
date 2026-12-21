extends SceneTree
## Prompt 14.88 gate PASS PARTIAL VERIFY-261-01-F18-14-88-substitution
const Owner = preload("res://scripts/scheduler_substitution_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["substituted_subject_evidenced", "substitution_source_evidenced", "substitution_kind_evidenced", "eligibility_condition_evidenced", "equivalence_basis_evidenced", "loss_or_penalty_rule_evidenced", "reversion_trigger_evidenced", "display_rule_evidenced", "substitution_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_quantity_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["substitution_census", "substitution_tuple", "eligibility_equivalence_rule", "loss_reversion_boundary", "hazard_labelling", "substitution_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("substitution census")
	if Owner.reachable("manager_order_entries", "reversion_trigger"): fails.append("impossible 1")
	if Owner.reachable("paused_resumed_entries", "loss_or_penalty_rule"): fails.append("impossible 2")
	if not Owner.reachable("job_schedule_queue_entries", "substitution_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "substitution_kind") or Owner.reachable("job_schedule_queue_entries", "sideways"): fails.append("unknown reachable")
	if Owner.eligible(true, true, true) != "eligible_rowed_source_kind_condition_stated_never_substituting": fails.append("eligible")
	if Owner.eligible(false, true, true) != "eligibility_refused_no_rowed_source_nothing_substituted_stated": fails.append("eligible unrowed source")
	if Owner.eligible(true, false, true) != "eligibility_refused_no_rowed_kind_nothing_substituted_stated": fails.append("eligible unrowed kind")
	if Owner.eligible(true, true, false) != "refused_eligibility_condition_unmet_stated_never_eligible": fails.append("refused unmet")
	if Owner.substitute("eligible", true, false) != "substituted_rowed_equivalence_basis_stated_never_degraded": fails.append("substitute")
	if Owner.substitute("substituting", true, true) != "degraded_rowed_loss_or_penalty_stated_never_substituted": fails.append("degraded")
	if Owner.substitute("eligible", false, false) != "substitute_refused_no_rowed_equivalence_case_held_stated_never_substituted": fails.append("substitute unrowed")
	if Owner.substitute("original", true, false) != "substitute_refused_state_original_stated_never_substituted": fails.append("substitute original")
	if Owner.substitute("sideways", true, false) != "refused": fails.append("substitute refused")
	if Owner.revert("substituted", true, false) != "reverting_rowed_trigger_stated_never_reverted": fails.append("revert")
	if Owner.revert("reverting", true, true) != "reverted_rowed_reversion_complete_stated_never_original": fails.append("reverted")
	if Owner.revert("degraded", false, false) != "reversion_refused_no_rowed_trigger_case_held_stated_never_reverting": fails.append("revert unrowed")
	if Owner.revert("original", true, true) != "reversion_refused_state_original_stated_never_reverted": fails.append("revert original")
	if Owner.boundary("no_subject") != "no_substituted_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_source") != "no_substitution_source_absence_stated_nothing_substituted": fails.append("b source")
	if Owner.boundary("no_kind") != "no_substitution_kind_absence_stated_nothing_substituted": fails.append("b kind")
	if Owner.boundary("no_eligibility") != "no_eligibility_condition_absence_stated_never_eligible": fails.append("b eligibility")
	if Owner.boundary("no_equivalence") != "no_equivalence_basis_absence_stated_never_substituted": fails.append("b equivalence")
	if Owner.boundary("no_loss_rule") != "no_loss_or_penalty_rule_absence_stated_never_degraded": fails.append("b loss")
	if Owner.boundary("no_reversion_trigger") != "no_reversion_trigger_absence_stated_never_reverted": fails.append("b reversion")
	if Owner.boundary("no_substitution") != "no_substitution_surface_row_stated_never_original": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("substituted") == Owner.variant_state("original"): fails.append("distinct substituted")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "substitution_census")["ok"]: fails.append("unknown surface")
	if Owner.row("job_schedule_queue_entries", "substitution")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_88_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-261-01-F18-14-88-substitution"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
