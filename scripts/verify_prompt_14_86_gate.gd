extends SceneTree
## Prompt 14.86 gate PASS PARTIAL VERIFY-259-01-F18-14-86-escalation
const Owner = preload("res://scripts/scheduler_escalation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["escalated_subject_evidenced", "escalation_source_evidenced", "escalation_kind_evidenced", "trigger_threshold_evidenced", "escalation_step_evidenced", "ceiling_cap_evidenced", "de_escalation_trigger_evidenced", "display_rule_evidenced", "escalation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "pause_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_quantity_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["escalation_census", "escalation_tuple", "trigger_step_rule", "ceiling_de_escalation_boundary", "hazard_labelling", "escalation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("escalation census")
	if Owner.reachable("hauling_labour_lists", "ceiling_or_cap"): fails.append("escalation impossible 1")
	if Owner.reachable("pause_priority_entries", "de_escalation_trigger"): fails.append("escalation impossible 2")
	if not Owner.reachable("job_task_queues", "escalation_kind") or not Owner.reachable("workshop_construction_queues", "trigger_threshold"): fails.append("reachable forms")
	if Owner.reachable("lottery", "escalation_kind") or Owner.reachable("job_task_queues", "sideways"): fails.append("unknown refused reachable")
	if Owner.trigger(true, true, true) != "triggered_rowed_source_kind_threshold_stated_never_escalating": fails.append("trigger interim")
	if Owner.trigger(false, true, true) != "trigger_refused_no_rowed_source_nothing_escalated_stated": fails.append("trigger unrowed source interim")
	if Owner.trigger(true, false, true) != "trigger_refused_no_rowed_kind_nothing_escalated_stated": fails.append("trigger unrowed kind interim")
	if Owner.trigger(true, true, false) != "watching_threshold_uncrossed_stated_never_triggered": fails.append("trigger uncrossed interim")
	if Owner.step("triggered", true, false) != "escalating_rowed_step_stated_never_peak": fails.append("step interim")
	if Owner.step("escalating", true, true) != "peak_rowed_ceiling_reached_stated_never_escalating": fails.append("step ceiling interim")
	if Owner.step("triggered", false, false) != "step_refused_no_rowed_trigger_case_held_stated_never_escalating": fails.append("step unrowed interim")
	if Owner.step("resolved", true, false) != "step_refused_state_resolved_stated_never_escalating": fails.append("step resolved interim")
	if Owner.step("sideways", true, false) != "refused": fails.append("step refused")
	if Owner.de_escalate("peak", true, false) != "de_escalating_rowed_trigger_stated_never_resolved": fails.append("de-escalate interim")
	if Owner.de_escalate("de_escalating", true, true) != "resolved_rowed_floor_reached_stated_never_peak": fails.append("de-escalate floor interim")
	if Owner.de_escalate("peak", false, false) != "de_escalation_refused_no_rowed_trigger_case_held_stated_never_de_escalating": fails.append("de-escalate unrowed interim")
	if Owner.de_escalate("suppressed", true, true) != "de_escalation_refused_state_suppressed_stated_never_resolved": fails.append("de-escalate suppressed interim")
	if Owner.suppress("triggered", true) != "suppressed_rowed_stated_never_dormant": fails.append("suppress interim")
	if Owner.suppress("triggered", false) != "suppression_refused_not_rowed_case_held_stated_never_suppressed": fails.append("suppress unrowed interim")
	if Owner.suppress("resolved", true) != "suppression_refused_state_resolved_stated_never_suppressed": fails.append("suppress resolved interim")
	if Owner.suppress("sideways", true) != "refused": fails.append("suppress refused")
	if Owner.boundary("no_subject") != "no_escalated_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_escalation_source_absence_stated_nothing_escalated": fails.append("boundary source interim")
	if Owner.boundary("no_kind") != "no_escalation_kind_absence_stated_nothing_escalated": fails.append("boundary kind interim")
	if Owner.boundary("no_threshold") != "no_trigger_threshold_absence_stated_never_triggered": fails.append("boundary threshold interim")
	if Owner.boundary("no_step") != "no_escalation_step_absence_stated_never_escalating": fails.append("boundary step interim")
	if Owner.boundary("no_ceiling") != "no_ceiling_or_cap_absence_stated_never_peak": fails.append("boundary ceiling interim")
	if Owner.boundary("no_de_escalation_trigger") != "no_de_escalation_trigger_absence_stated_never_resolved": fails.append("boundary de-escalation interim")
	if Owner.boundary("no_escalation") != "no_escalation_surface_row_stated_never_dormant": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("triggered") == Owner.variant_state("dormant"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "escalation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_task_queues", "escalation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean escalation")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_86_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-259-01-F18-14-86-escalation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
