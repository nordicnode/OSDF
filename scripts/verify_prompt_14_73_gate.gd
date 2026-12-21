extends SceneTree
## Prompt 14.73 gate PASS PARTIAL VERIFY-246-01-F18-14-73-redundancy
const Owner = preload("res://scripts/scheduler_redundancy_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["primary_backup_pair_evidenced", "equivalence_requirement_evidenced", "activation_trigger_evidenced", "switchover_cost_evidenced", "degraded_capability_evidenced", "restoration_rule_evidenced", "redundancy_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_buildjob_binds_evidenced", "manager_binds_evidenced", "cancel_suspended_announcements_evidenced", "auction_cadence_heap_evidenced", "one_holder_evidenced", "labour_burrow_gates_evidenced", "do_it_now_displacement_evidenced", "manual_unsuspend_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["redundancy_census", "redundancy_tuple", "activate_switchover_degrade", "restore_contest_boundary", "hazard_labelling", "redundancy_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 45 or c["reachable"] != 43 or c["impossible"] != 2: fails.append("redundancy census")
	if Owner.reachable("manager_work_orders", "degraded_capability"): fails.append("scoped impossible 1")
	if Owner.reachable("burrow_alert_scheduling", "equivalence_requirement"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_assignment_ticks", "primary_subject") or not Owner.reachable("hauling_workshop_queues", "backup_subject"): fails.append("reachable forms")
	if Owner.reachable("lottery", "primary_subject") or Owner.reachable("job_assignment_ticks", "sideways"): fails.append("unknown refused reachable")
	if Owner.activate("primary_unavailable", true, true, true) != "backup_active_on_primary_unavailable_stated_one_holder": fails.append("activate interim")
	if Owner.activate("sideways", true, true, true) != "activation_refused_unrowed_trigger_stated": fails.append("activate unrowed interim")
	if Owner.activate("primary_unavailable", false, false, true) != "no_backup_absence_stated_never_backup_unavailable": fails.append("activate no backup interim")
	if Owner.activate("primary_unavailable", true, false, true) != "backup_unavailable_stated_never_no_backup": fails.append("activate unavailable interim")
	if Owner.activate("primary_unavailable", true, true, false) != "activation_refused_ineligible_substitute_stated": fails.append("activate ineligible interim")
	if Owner.switchover(500, 100, false) != "failed_over_progress_500_permille_preserved_cost_100_ticks_stated": fails.append("switchover interim")
	if Owner.switchover(0, 0, false) != "failed_over_progress_0_permille_preserved_cost_0_ticks_stated": fails.append("switchover zero interim")
	if Owner.switchover(1000, 10, false) != "failed_over_progress_1000_permille_preserved_cost_10_ticks_stated": fails.append("switchover full interim")
	if Owner.switchover(500, 100, true) != "switchover_refused_primary_and_substitute_both_execute_stated": fails.append("switchover both interim")
	if Owner.switchover(1001, 0, false) != "refused" or Owner.switchover(0, -1, false) != "refused": fails.append("switchover refused")
	if Owner.degraded(1000, 500) != "degraded_rate_500_of_primary_1000_stated_never_on_time_primary": fails.append("degraded interim")
	if Owner.degraded(999, 333) != "degraded_rate_332_of_primary_999_stated_never_on_time_primary": fails.append("degraded floor interim")
	if Owner.degraded(1000, 1000) != "substituted_full_capability_rate_1000_stated_never_degraded": fails.append("degraded unity interim")
	if Owner.degraded(1000, 0) != "degraded_rate_0_of_primary_1000_stated_never_on_time_primary": fails.append("degraded zero interim")
	if Owner.degraded(-1, 500) != "refused" or Owner.degraded(100, 1001) != "refused": fails.append("degraded refused")
	if Owner.restore(true, 100, 100) != "restored_to_primary_stated_own_transition_never_switchover": fails.append("restore interim")
	if Owner.restore(true, 99, 100) != "backup_active_restoration_delay_99_of_100_stated": fails.append("restore delay interim")
	if Owner.restore(false, 100, 100) != "backup_active_primary_not_ready_stated_never_restored": fails.append("restore not ready interim")
	if Owner.restore(true, 0, 0) != "restored_to_primary_stated_own_transition_never_switchover": fails.append("restore zero delay interim")
	if Owner.restore(true, -1, 0) != "refused": fails.append("restore refused")
	if Owner.contested([10, 30, 20], [true, true, true]) != "substitute_1_selected_value_30_stated": fails.append("contested interim")
	if Owner.contested([30, 30], [true, true]) != "substitute_0_selected_value_30_stated": fails.append("contested tie interim")
	if Owner.contested([10, 30], [true, false]) != "substitute_0_selected_value_10_stated": fails.append("contested ineligible interim")
	if Owner.contested([10, 30], [false, false]) != "contested_substitute_no_eligible_stated_never_settled": fails.append("contested none interim")
	if Owner.contested([], []) != "refused" or Owner.contested([1], [true, false]) != "refused": fails.append("contested refused")
	if Owner.boundary("no_backup") != "no_backup_absence_stated_never_blank": fails.append("boundary no backup interim")
	if Owner.boundary("backup_unavailable") != "backup_unavailable_stated_never_no_backup": fails.append("boundary unavailable interim")
	if Owner.boundary("no_equivalence_path") != "no_equivalence_path_absence_stated_never_blank": fails.append("boundary equivalence interim")
	if Owner.boundary("no_restoration_path") != "no_restoration_path_absence_stated_never_blank": fails.append("boundary restoration interim")
	if Owner.boundary("no_redundancy") != "no_redundancy_kind_none_stated_never_backup_active": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("primary_active") == Owner.variant_state("backup_active") or Owner.variant_state("backup_active") == Owner.variant_state("substituted"): fails.append("variants distinct")
	if Owner.variant_state("substituted") == Owner.variant_state("degraded") or Owner.variant_state("degraded") == Owner.variant_state("failed_over"): fails.append("variants distinct 2")
	if Owner.variant_state("failed_over") == Owner.variant_state("restored") or Owner.variant_state("restored") == Owner.variant_state("no_backup"): fails.append("variants distinct 3")
	if Owner.variant_state("no_backup") == Owner.variant_state("backup_unavailable") or Owner.variant_state("backup_unavailable") == Owner.variant_state("contested_substitute"): fails.append("variants distinct 4")
	if Owner.variant_state("degraded") == Owner.variant_state("primary_active"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "redundancy_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment_ticks", "redundancy")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean redundancy")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_73_gate PASS PARTIAL census combinations 45 reachable 43 VERIFY-246-01-F18-14-73-redundancy"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
