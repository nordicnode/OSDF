extends SceneTree
## Prompt 14.74 gate PASS PARTIAL VERIFY-247-01-F18-14-74-synchronisation
const Owner = preload("res://scripts/scheduler_synchronisation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["barrier_rendezvous_evidenced", "readiness_condition_evidenced", "wait_hold_rule_evidenced", "release_trigger_evidenced", "skew_tolerance_evidenced", "late_early_missing_handling_evidenced", "synchronisation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "military_alerts_binds_evidenced", "manager_binds_evidenced", "stockpiles_bind_evidenced", "cancel_suspended_announcements_evidenced", "auction_staggered_cadence_evidenced", "military_monthly_schedule_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["synchronisation_census", "synchronisation_tuple", "barrier_wait_release", "skew_late_missing_boundary", "hazard_labelling", "synchronisation_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("synchronisation census")
	if Owner.reachable("periodic_cleanup_passes", "readiness_condition"): fails.append("scoped impossible 1")
	if Owner.reachable("hauling_route_planning", "rendezvous_phase_point"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_assignment_passes", "coordinating_subjects") or not Owner.reachable("military_schedule_rotation", "release_trigger"): fails.append("reachable forms")
	if Owner.reachable("lottery", "coordinating_subjects") or Owner.reachable("job_assignment_passes", "sideways"): fails.append("unknown refused reachable")
	if Owner.barrier(7, 7, 0) != "released_all_at_once_7_of_7_ready_stated": fails.append("barrier release interim")
	if Owner.barrier(7, 6, 0) != "waiting_at_barrier_6_of_7_ready_stated_never_released_early": fails.append("barrier waiting interim")
	if Owner.barrier(7, 0, 0) != "waiting_at_barrier_0_of_7_ready_stated_never_released_early": fails.append("barrier none ready interim")
	if Owner.barrier(7, 6, 1) != "missing_participant_1_of_7_stated_never_late_never_released": fails.append("barrier missing interim")
	if Owner.barrier(7, 5, 1) != "waiting_at_barrier_5_of_7_ready_stated_never_released_early": fails.append("barrier missing not yet settled interim")
	if Owner.barrier(0, 0, 0) != "refused" or Owner.barrier(7, 8, 0) != "refused" or Owner.barrier(7, 0, -1) != "refused": fails.append("barrier refused")
	if Owner.readiness(true, true) != "ready_condition_met_stated": fails.append("readiness interim")
	if Owner.readiness(false, true) != "readiness_refused_counted_ready_without_condition_stated": fails.append("readiness counted interim")
	if Owner.readiness(false, false) != "not_ready_condition_unmet_stated_never_counted": fails.append("readiness unmet interim")
	if Owner.release("all_participants_ready", true) != "released_on_all_participants_ready_all_at_once_stated": fails.append("release interim")
	if Owner.release("monthly_rotation", false) != "waiting_at_barrier_release_monthly_rotation_held_not_all_ready_stated": fails.append("release held interim")
	if Owner.release("sideways", true) != "release_refused_unrowed_trigger_stated": fails.append("release unrowed interim")
	if Owner.wait_hold(50, 0) != "waiting_at_barrier_no_timeout_waited_50_ticks_stated_never_desynchronised": fails.append("wait no timeout interim")
	if Owner.wait_hold(99, 100) != "waiting_at_barrier_99_of_100_ticks_stated": fails.append("wait inside timeout interim")
	if Owner.wait_hold(100, 100) != "hold_abandoned_timeout_100_ticks_stated_never_released_as_complete": fails.append("wait timeout interim")
	if Owner.wait_hold(-1, 0) != "refused" or Owner.wait_hold(0, -1) != "refused": fails.append("wait refused")
	if Owner.skew(0, 100) != "synchronised_offset_0_within_tolerance_100_stated": fails.append("skew zero interim")
	if Owner.skew(100, 100) != "synchronised_offset_100_within_tolerance_100_stated": fails.append("skew boundary interim")
	if Owner.skew(-100, 100) != "synchronised_offset_-100_within_tolerance_100_stated": fails.append("skew negative boundary interim")
	if Owner.skew(101, 100) != "skewed_late_offset_101_past_tolerance_100_stated_never_synchronised": fails.append("skew late interim")
	if Owner.skew(-101, 100) != "skewed_early_offset_-101_past_tolerance_100_stated_never_synchronised": fails.append("skew early interim")
	if Owner.skew(1, 0) != "skewed_late_offset_1_past_tolerance_0_stated_never_synchronised": fails.append("skew zero tolerance interim")
	if Owner.skew(0, -1) != "refused": fails.append("skew refused")
	if Owner.late_missing("late", "proceed") != "late_group_proceed_stated": fails.append("late proceed interim")
	if Owner.late_missing("early", "wait") != "early_group_wait_stated": fails.append("early wait interim")
	if Owner.late_missing("missing_participant", "wait") != "missing_participant_group_waits_stated_never_late": fails.append("missing wait interim")
	if Owner.late_missing("missing_participant", "substitute") != "missing_participant_group_substitute_stated": fails.append("missing substitute interim")
	if Owner.late_missing("missing_participant", "desynchronise") != "missing_participant_group_desynchronise_stated": fails.append("missing desync interim")
	if Owner.late_missing("sideways", "proceed") != "refused" or Owner.late_missing("late", "sideways") != "refused": fails.append("late missing refused")
	if Owner.join_during_release("join_current") != "joins_current_cycle_stated": fails.append("join current interim")
	if Owner.join_during_release("wait_next") != "waits_for_next_rendezvous_stated_never_current": fails.append("join next interim")
	if Owner.join_during_release("refused") != "joining_refused_during_release_stated": fails.append("join refused interim")
	if Owner.join_during_release("sideways") != "refused": fails.append("join unknown refused")
	if Owner.boundary("no_barrier") != "no_barrier_absence_stated_never_blank": fails.append("boundary barrier interim")
	if Owner.boundary("no_rendezvous") != "no_rendezvous_absence_stated_never_blank": fails.append("boundary rendezvous interim")
	if Owner.boundary("no_readiness_condition") != "no_readiness_condition_absence_stated_never_blank": fails.append("boundary readiness interim")
	if Owner.boundary("missing_participant") != "missing_participant_stated_never_late": fails.append("boundary missing interim")
	if Owner.boundary("no_synchronisation") != "no_synchronisation_kind_none_stated_never_desynchronised": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("synchronised") == Owner.variant_state("waiting_at_barrier") or Owner.variant_state("waiting_at_barrier") == Owner.variant_state("released"): fails.append("variants distinct")
	if Owner.variant_state("released") == Owner.variant_state("skewed") or Owner.variant_state("skewed") == Owner.variant_state("late"): fails.append("variants distinct 2")
	if Owner.variant_state("late") == Owner.variant_state("early") or Owner.variant_state("early") == Owner.variant_state("missing_participant"): fails.append("variants distinct 3")
	if Owner.variant_state("missing_participant") == Owner.variant_state("desynchronised") or Owner.variant_state("desynchronised") == Owner.variant_state("no_synchronisation"): fails.append("variants distinct 4")
	if Owner.variant_state("waiting_at_barrier") == Owner.variant_state("desynchronised"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "synchronisation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment_passes", "synchronisation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean synchronisation")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_74_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-247-01-F18-14-74-synchronisation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
