extends SceneTree
## Prompt 14.82 gate PASS PARTIAL VERIFY-255-01-F18-14-82-scope
const Owner = preload("res://scripts/scheduler_scope_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["scope_source_evidenced", "scope_kind_evidenced", "inclusion_rule_evidenced", "exclusion_rule_evidenced", "scope_change_trigger_evidenced", "nested_handling_evidenced", "display_rule_evidenced", "scope_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "burrows_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["scope_census", "scope_tuple", "assign_kind_source", "change_nest_boundary", "hazard_labelling", "scope_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("scope census")
	if Owner.reachable("timed_event_entry", "nested_scope_handling"): fails.append("scoped impossible 1")
	if Owner.reachable("recurring_order_entry", "scope_change_trigger"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_schedule_list", "scope_source") or not Owner.reachable("manager_order_list", "scope_kind"): fails.append("reachable forms")
	if Owner.reachable("lottery", "scope_source") or Owner.reachable("job_schedule_list", "sideways"): fails.append("unknown refused reachable")
	if Owner.assign("global", true, true) != "included_kind_global_stated_never_unscoped": fails.append("assign global interim")
	if Owner.assign("local", true, true) != "included_kind_local_stated_never_unscoped": fails.append("assign local interim")
	if Owner.assign("conditional", true, true) != "included_kind_conditional_stated_never_unscoped": fails.append("assign conditional interim")
	if Owner.assign("excluded", true, true) != "excluded_kind_excluded_stated_never_included": fails.append("assign excluded interim")
	if Owner.assign("none", true, true) != "no_scope_kind_none_stated_never_unscoped": fails.append("assign none interim")
	if Owner.assign("global", false, true) != "assign_refused_no_rowed_scope_source_nothing_scoped_stated": fails.append("assign unrowed source interim")
	if Owner.assign("global", true, false) != "assign_refused_no_rowed_inclusion_rule_nothing_scoped_stated": fails.append("assign unrowed rule interim")
	if Owner.assign("sideways", true, true) != "assign_refused_unrowed_kind_nothing_scoped_stated": fails.append("assign unrowed kind interim")
	if Owner.change_scope("local", true) != "scope_changed_kind_local_stated_never_earlier_kind": fails.append("change interim")
	if Owner.change_scope("local", false) != "change_refused_no_rowed_trigger_scope_unchanged_stated_never_changed_silently": fails.append("change unrowed interim")
	if Owner.change_scope("none", true) != "no_scope_nothing_to_change_stated_never_unscoped": fails.append("change none interim")
	if Owner.change_scope("sideways", true) != "refused": fails.append("change refused")
	if Owner.nest(1, true) != "no_nest_levels_1_stated_never_nested": fails.append("nest single interim")
	if Owner.nest(0, true) != "no_nest_levels_0_stated_never_nested": fails.append("nest zero interim")
	if Owner.nest(2, true) != "nested_levels_2_handled_rowed_handling_stated_never_unscoped": fails.append("nest interim")
	if Owner.nest(2, false) != "ambiguous_nested_levels_2_held_no_rowed_handling_stated_never_unscoped_never_global": fails.append("nest ambiguous interim")
	if Owner.nest(-1, true) != "refused": fails.append("nest refused")
	if Owner.boundary("no_subject") != "no_scoped_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_source") != "no_scope_source_absence_stated_nothing_scoped": fails.append("boundary source interim")
	if Owner.boundary("no_inclusion_rule") != "no_inclusion_rule_absence_stated_nothing_scoped": fails.append("boundary inclusion interim")
	if Owner.boundary("no_exclusion_rule") != "no_exclusion_rule_absence_stated_nothing_excluded": fails.append("boundary exclusion interim")
	if Owner.boundary("no_scope_change_trigger") != "no_scope_change_trigger_absence_stated_scope_unchanged": fails.append("boundary trigger interim")
	if Owner.boundary("no_nested_handling") != "no_nested_handling_absence_stated_nested_held_ambiguous": fails.append("boundary nested interim")
	if Owner.boundary("no_scope") != "no_scope_kind_none_stated_never_unscoped": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("nested") == Owner.variant_state("unscoped"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "scope_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_schedule_list", "scope")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean scope")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_82_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-255-01-F18-14-82-scope"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
