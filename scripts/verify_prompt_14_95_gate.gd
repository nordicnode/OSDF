extends SceneTree
## Prompt 14.95 gate PASS PARTIAL VERIFY-268-01-F18-14-95-reward
const Owner = preload("res://scripts/scheduler_reward_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["rewarded_subject_evidenced", "rewarding_authority_evidenced", "reward_kind_evidenced", "reward_trigger_evidenced", "amount_or_value_evidenced", "reward_timing_evidenced", "forfeiture_rule_evidenced", "reward_display_rule_evidenced", "reward_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mandate_announcements_evidenced", "joblist_manager_binds_evidenced", "mandate_sentencing_justice_gated_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["reward_census", "reward_tuple", "reward_grant_rule", "forfeiture_deferral_boundary", "hazard_labelling", "reward_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 36 or c["reachable"] != 34 or c["impossible"] != 2: fails.append("reward census")
	if Owner.reachable("workshop_profile_queue_entries", "reward_timing"): fails.append("impossible 1")
	if Owner.reachable("scheduled_task_priority_lists", "forfeiture_rule"): fails.append("impossible 2")
	if not Owner.reachable("job_scheduler_manager_orders", "reward_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "reward_kind") or Owner.reachable("job_scheduler_manager_orders", "sideways"): fails.append("unknown reachable")
	if Owner.grant(true, true, true, true, true) != "rewarded_rowed_authority_trigger_kind_amount_stated_never_nominated_or_unrewarded": fails.append("grant")
	if Owner.grant(false, true, true, true, true) != "reward_refused_no_rowed_authority_nothing_rewarded_stated": fails.append("grant unrowed authority")
	if Owner.grant(true, false, true, true, true) != "reward_refused_no_rowed_trigger_nothing_rewarded_stated": fails.append("grant unrowed trigger")
	if Owner.grant(true, true, false, true, true) != "reward_refused_no_rowed_kind_nothing_rewarded_stated": fails.append("grant unrowed kind")
	if Owner.grant(true, true, true, false, true) != "reward_refused_no_rowed_amount_nothing_rewarded_stated": fails.append("grant unrowed amount")
	if Owner.grant(true, true, true, true, false) != "declined_beyond_rowed_trigger_stated_never_rewarded_or_no_reward": fails.append("declined beyond trigger")
	if Owner.present("nominated", true, "rewarded") != "rewarded_rowed_timing_stated_never_paid_or_nominated": fails.append("rewarded")
	if Owner.present("nominated", true, "paid") != "paid_rowed_timing_stated_never_merely_rewarded": fails.append("paid")
	if Owner.present("nominated", true, "deferred") != "deferred_rowed_timing_stated_never_forfeited_or_paid": fails.append("deferred")
	if Owner.present("nominated", true, "declined") != "declined_rowed_timing_stated_never_no_reward_or_unrewarded": fails.append("declined")
	if Owner.present("nominated", true, "") != "nominated_rowed_timing_stated_never_rewarded_or_declined": fails.append("nominated")
	if Owner.present("nominated", false, "rewarded") != "presentation_refused_no_rowed_timing_case_held_nominated_stated_never_rewarded": fails.append("present unrowed")
	if Owner.present("unrewarded", true, "rewarded") != "presentation_refused_state_unrewarded_stated_never_rewarded": fails.append("present unrewarded")
	if Owner.present("sideways", true, "rewarded") != "refused": fails.append("present refused")
	if Owner.forfeit("rewarded", true, false) != "forfeiting_rowed_rule_stated_never_forfeited": fails.append("forfeit")
	if Owner.forfeit("deferred", true, true) != "forfeited_rowed_forfeiture_complete_stated_never_deferred_or_no_reward": fails.append("forfeited")
	if Owner.forfeit("rewarded", false, false) != "forfeiture_refused_no_rowed_rule_case_held_stated_never_forfeited": fails.append("forfeit unrowed")
	if Owner.forfeit("unrewarded", true, true) != "forfeiture_refused_state_unrewarded_stated_never_forfeited": fails.append("forfeit unrewarded")
	if Owner.revoke("nominated", true) != "revoked_rowed_trigger_stated_never_declined_or_no_reward": fails.append("revoke")
	if Owner.revoke("nominated", false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked": fails.append("revoke unrowed")
	if Owner.revoke("forfeited", true) != "revocation_refused_state_forfeited_stated_never_revoked": fails.append("revoke forfeited")
	for ev in ["no_subject", "no_authority", "no_trigger", "no_kind", "no_amount", "no_timing", "no_forfeiture", "no_display_rule", "no_reward"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "reward_census")["ok"]: fails.append("unknown surface")
	if Owner.row("job_scheduler_manager_orders", "reward")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_95_gate PASS PARTIAL census combinations 36 reachable 34 VERIFY-268-01-F18-14-95-reward"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
