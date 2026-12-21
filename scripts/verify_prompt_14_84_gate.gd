extends SceneTree
## Prompt 14.84 gate PASS PARTIAL VERIFY-257-01-F18-14-84-retention
const Owner = preload("res://scripts/scheduler_retention_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["retained_subject_evidenced", "retention_source_evidenced", "retention_kind_evidenced", "retention_duration_rule_evidenced", "refresh_trigger_evidenced", "forgetting_trigger_evidenced", "stale_handling_evidenced", "display_rule_evidenced", "retention_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "burrows_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_quantity_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["retention_census", "retention_tuple", "retain_refresh_rule", "stale_forget_boundary", "hazard_labelling", "retention_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("retention census")
	if Owner.reachable("manager_order_totals", "forgetting_trigger"): fails.append("retention impossible 1")
	if Owner.reachable("hauling_labour_assignments", "stale_handling"): fails.append("retention impossible 2")
	if not Owner.reachable("job_task_queues", "retention_kind") or not Owner.reachable("workshop_order_lists", "refresh_trigger"): fails.append("reachable forms")
	if Owner.reachable("lottery", "retention_kind") or Owner.reachable("job_task_queues", "sideways"): fails.append("unknown refused reachable")
	if Owner.retain(true, true, true) != "retained_rowed_source_kind_duration_stated_never_refreshed": fails.append("retain interim")
	if Owner.retain(false, true, true) != "retain_refused_no_rowed_source_nothing_retained_stated": fails.append("retain unrowed source interim")
	if Owner.retain(true, false, true) != "retain_refused_no_rowed_kind_nothing_retained_stated": fails.append("retain unrowed kind interim")
	if Owner.retain(true, true, false) != "retain_refused_no_rowed_duration_nothing_retained_stated": fails.append("retain unrowed duration interim")
	if Owner.refresh("retained", true) != "refreshed_rowed_trigger_stated_never_merely_retained": fails.append("refresh interim")
	if Owner.refresh("stale", true) != "refreshed_rowed_trigger_stated_never_merely_retained": fails.append("refresh stale interim")
	if Owner.refresh("forgotten", true) != "refresh_refused_state_forgotten_stated_never_refreshed": fails.append("refresh forgotten interim")
	if Owner.refresh("expired", true) != "refresh_refused_state_expired_stated_never_refreshed": fails.append("refresh expired interim")
	if Owner.refresh("retained", false) != "refresh_refused_no_rowed_trigger_record_held_stated_never_refreshed": fails.append("refresh unrowed interim")
	if Owner.refresh("sideways", true) != "refused": fails.append("refresh refused")
	if Owner.forget("stale", true) != "forgotten_rowed_trigger_stated_never_archived": fails.append("forget interim")
	if Owner.forget("archived", true) != "forget_refused_state_archived_stated_never_forgotten": fails.append("forget archived interim")
	if Owner.forget("retained", false) != "forget_refused_no_rowed_trigger_record_held_stated_never_forgotten": fails.append("forget unrowed interim")
	if Owner.expire("retained", true) != "expired_rowed_rule_stated_never_refreshed": fails.append("expire interim")
	if Owner.expire("retained", false) != "expiry_refused_no_rowed_rule_record_held_stated_never_expired": fails.append("expire unrowed interim")
	if Owner.expire("sideways", true) != "refused": fails.append("expire refused")
	if Owner.staleness(11, 10, true) != "stale_past_stated_bound_stated_never_current": fails.append("stale past bound interim")
	if Owner.staleness(10, 10, true) != "retained_within_stated_bound_stated_never_stale": fails.append("stale at bound interim")
	if Owner.staleness(11, 10, false) != "staleness_refused_no_rowed_bound_record_held_stated_never_stale": fails.append("stale unrowed interim")
	if Owner.staleness(-1, 10, true) != "refused": fails.append("stale refused")
	if Owner.boundary("no_subject") != "no_retained_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_retention_source_absence_stated_nothing_retained": fails.append("boundary source interim")
	if Owner.boundary("no_kind") != "no_retention_kind_absence_stated_nothing_retained": fails.append("boundary kind interim")
	if Owner.boundary("no_duration") != "no_duration_rule_absence_stated_nothing_retained": fails.append("boundary duration interim")
	if Owner.boundary("no_refresh_trigger") != "no_refresh_trigger_absence_stated_never_refreshed": fails.append("boundary refresh interim")
	if Owner.boundary("no_forgetting_trigger") != "no_forgetting_trigger_absence_stated_never_forgotten": fails.append("boundary forgetting interim")
	if Owner.boundary("no_stale_handling") != "no_stale_handling_absence_stated_record_held": fails.append("boundary stale interim")
	if Owner.boundary("no_retention") != "no_retention_surface_row_stated_never_unretained": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("stale") == Owner.variant_state("unretained"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "retention_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_task_queues", "retention")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean retention")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_84_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-257-01-F18-14-84-retention"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
