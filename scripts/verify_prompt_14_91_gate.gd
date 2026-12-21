extends SceneTree
## Prompt 14.91 gate PASS PARTIAL VERIFY-264-01-F18-14-91-inheritance
const Owner = preload("res://scripts/scheduler_inheritance_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["inherited_subject_evidenced", "predecessor_evidenced", "successor_evidenced", "inheritance_kind_evidenced", "succession_trigger_evidenced", "share_division_rule_evidenced", "contest_handling_evidenced", "succession_display_rule_evidenced", "succession_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced", "standing_order_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["inheritance_census", "inheritance_tuple", "inheritance_trigger_rule", "contest_revocation_boundary", "hazard_labelling", "inheritance_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("inheritance census")
	if Owner.reachable("season_condition_triggers", "contest_handling"): fails.append("impossible 1")
	if Owner.reachable("order_completion_cancellation_lists", "share_division_rule"): fails.append("impossible 2")
	if not Owner.reachable("manager_work_order_lists", "inheritance_kind"): fails.append("reachable")
	if Owner.reachable("lottery", "inheritance_kind") or Owner.reachable("manager_work_order_lists", "sideways"): fails.append("unknown reachable")
	if Owner.inherit(true, true, true, true, true) != "inherited_rowed_predecessor_successor_kind_trigger_share_stated_never_succeeded_or_unclaimed": fails.append("inherit")
	if Owner.inherit(false, true, true, true, true) != "inheritance_refused_no_rowed_predecessor_nothing_inherited_stated": fails.append("inherit unrowed predecessor")
	if Owner.inherit(true, false, true, true, true) != "inheritance_refused_no_rowed_successor_nothing_inherited_stated": fails.append("inherit unrowed successor")
	if Owner.inherit(true, true, false, true, true) != "inheritance_refused_no_rowed_kind_nothing_inherited_stated": fails.append("inherit unrowed kind")
	if Owner.inherit(true, true, true, false, true) != "inheritance_refused_no_rowed_trigger_nothing_inherited_stated": fails.append("inherit unrowed trigger")
	if Owner.inherit(true, true, true, true, false) != "refused_beyond_rowed_share_division_stated_never_inherited": fails.append("refused beyond share")
	if Owner.present("inherited", true, false) != "succeeded_rowed_succession_stated_never_merely_inherited": fails.append("succeeded")
	if Owner.present("inherited", true, true) != "contested_rowed_contest_stated_never_succeeded_or_inherited": fails.append("contested")
	if Owner.present("inherited", false, false) != "presentation_refused_no_rowed_succession_case_held_inherited_stated_never_succeeded": fails.append("present unrowed")
	if Owner.present("unclaimed", true, false) != "presentation_refused_state_unclaimed_stated_never_succeeded": fails.append("present unclaimed")
	if Owner.present("sideways", true, false) != "refused": fails.append("present refused")
	if Owner.revoke("inherited", true, false) != "revoking_rowed_trigger_stated_never_revoked": fails.append("revoke")
	if Owner.revoke("revoking", true, true) != "revoked_rowed_revocation_complete_stated_never_no_succession_or_unclaimed": fails.append("revoked")
	if Owner.revoke("succeeded", false, false) != "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking": fails.append("revoke unrowed")
	if Owner.revoke("unclaimed", true, true) != "revocation_refused_state_unclaimed_stated_never_revoked": fails.append("revoke unclaimed")
	if Owner.lapse("inherited", true) != "lapsed_rowed_lapse_stated_never_revoked_or_no_succession": fails.append("lapse")
	if Owner.lapse("inherited", false) != "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed": fails.append("lapse unrowed")
	if Owner.lapse("revoked", true) != "lapse_refused_state_revoked_stated_never_lapsed": fails.append("lapse revoked")
	if Owner.boundary("no_subject") != "no_inherited_subject_absence_stated_never_blank": fails.append("b subject")
	if Owner.boundary("no_predecessor") != "no_predecessor_absence_stated_nothing_inherited": fails.append("b predecessor")
	if Owner.boundary("no_successor") != "no_successor_absence_stated_nothing_inherited": fails.append("b successor")
	if Owner.boundary("no_kind") != "no_inheritance_kind_absence_stated_nothing_inherited": fails.append("b kind")
	if Owner.boundary("no_trigger") != "no_succession_trigger_absence_stated_never_inherited": fails.append("b trigger")
	if Owner.boundary("no_share") != "no_share_division_rule_absence_stated_never_divided": fails.append("b share")
	if Owner.boundary("no_contest") != "no_contest_handling_absence_stated_never_invented": fails.append("b contest")
	if Owner.boundary("no_display_rule") != "no_succession_display_rule_absence_stated_never_shown": fails.append("b display")
	if Owner.boundary("no_succession") != "no_succession_surface_row_stated_never_unclaimed": fails.append("b none")
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("inherited") == Owner.variant_state("unclaimed"): fails.append("distinct inherited")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "inheritance_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_work_order_lists", "inheritance")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_91_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-264-01-F18-14-91-inheritance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
