extends SceneTree
## Prompt 14.66 gate PASS PARTIAL VERIFY-239-01-F18-14-66-dependency
const Owner = preload("res://scripts/scheduler_dependency_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["dependency_kind_evidenced", "satisfaction_judging_evidenced", "blocking_unblocking_trigger_evidenced", "cascade_on_loss_evidenced", "cycle_detection_breaking_evidenced", "waiver_substitution_authority_evidenced", "dependency_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["work_order_condition_binds_evidenced", "order_condition_dependency_evidenced", "reagents_products_condition_evidenced", "cancel_job_announcements_evidenced", "manager_validation_labour_gate_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["dependency_census", "dependency_tuple", "creation_assignment", "queueing_completion_cascade", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("dependency census")
	if Owner.reachable("job_order_creation", "cascade_on_prerequisite_loss") or Owner.reachable("priority_queueing_waiting", "dependency_cycle"): fails.append("scoped impossible")
	if not Owner.reachable("completion_cancellation_dependent_orders", "cascade_on_prerequisite_loss") or not Owner.reachable("scheduler_persistence_transfer", "dependency_cycle"): fails.append("reachable forms")
	if Owner.reachable("lottery", "dependency_kind") or Owner.reachable("job_order_creation", "sideways"): fails.append("unknown refused reachable")
	if Owner.can_start("hard", 2, 2) != "start_satisfied" or Owner.can_start("hard", 1, 2) != "blocked_unsatisfied_hard": fails.append("hard interim")
	if Owner.can_start("soft", 0, 2) != "start_soft_unsatisfied_stated" or Owner.can_start("soft", 2, 2) != "start_satisfied": fails.append("soft interim")
	if Owner.can_start("partial", 1, 3) != "start_partially_satisfied_stated" or Owner.can_start("partial", 0, 3) != "blocked_none_satisfied": fails.append("partial interim")
	if Owner.can_start("alternative", 1, 3) != "start_alternative_satisfied" or Owner.can_start("alternative", 0, 3) != "blocked_no_alternative_satisfied": fails.append("alternative interim")
	if Owner.can_start("hard", 3, 2) != "refused" or Owner.can_start("sideways", 1, 1) != "refused": fails.append("can_start refused")
	if Owner.waiver(true, false) != "waived_stated_never_satisfied" or Owner.waiver(false, false) != "waiver_refused_ungranted_actor": fails.append("waiver interim")
	if Owner.waiver(true, true) != "satisfied_not_waived": fails.append("waiver satisfied interim")
	if Owner.substitution(true, false) != "substituted_stated_never_originally_satisfied" or Owner.substitution(false, false) != "substitution_refused_not_equivalent": fails.append("substitution interim")
	if Owner.substitution(true, true) != "satisfied_not_substituted": fails.append("substitution satisfied interim")
	if Owner.waiting_state(4, true, true) != "unblocked_on_trigger" or Owner.waiting_state(4, false, true) != "satisfied_awaiting_trigger_stated": fails.append("unblock interim")
	if Owner.waiting_state(4, true, false) != "blocked_waiting_holds_4_reserved_stated" or Owner.waiting_state(-1, true, true) != "refused": fails.append("waiting holds interim")
	if Owner.cascade("completed", 3) != "dependents_unblocked_3" or Owner.cascade("cancelled", 3) != "dependents_requeued_stated_3": fails.append("cascade interim")
	if Owner.cascade("partially_completed", 2) != "dependents_partially_satisfied_stated_2" or Owner.cascade("prerequisite_destroyed", 2) != "dependents_broken_stated_2": fails.append("cascade partial interim")
	if Owner.cascade("sideways", 1) != "refused" or Owner.cascade("cancelled", -1) != "refused": fails.append("cascade refused")
	if Owner.cycle_check([["a", "b"], ["b", "c"]]) != "acyclic_stated": fails.append("acyclic interim")
	if Owner.cycle_check([["a", "b"], ["b", "a"]]) != "cyclic_mutual_dependency_refused_stated": fails.append("mutual cycle interim")
	if Owner.cycle_check([["a", "a"]]) != "cyclic_self_dependency_refused_stated" or Owner.cycle_check([["a"]]) != "refused": fails.append("self cycle interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("waived") == Owner.variant_state("satisfied") or Owner.variant_state("cyclic") == Owner.variant_state("blocked"): fails.append("variants distinct")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "dependency_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_order_creation", "dependency")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean dependency")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_66_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-239-01-F18-14-66-dependency"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
