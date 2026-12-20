extends SceneTree
## Prompt 14.55 gate PASS PARTIAL VERIFY-228-01-F18-14-55-equivalence
const Owner = preload("res://scripts/scheduler_equivalence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["equivalence_class_record_evidenced", "fungibility_distinction_evidenced", "substitution_cost_evidenced", "near_equivalence_fields_evidenced", "breaking_event_record_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["auction_value_differs_evidenced", "labour_hard_gate_evidenced", "skill_speed_quality_evidenced", "workshop_profile_skill_range_evidenced", "cancel_job_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["equivalence_census", "equivalence_tuple", "assignment_and_jobs", "cancellation_recurring_loss", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 30 or c["reachable"] != 26 or c["impossible"] != 4: fails.append("equivalence census")
	if Owner.reachable("job_cancellation", "class_fungibility") or Owner.reachable("worker_loss", "counts_as") or Owner.reachable("queue_recovery", "near_vs_exact") or Owner.reachable("job_cancellation", "equivalence_persistence"): fails.append("scoped impossible")
	if not Owner.reachable("job_assignment", "substitution_cost_loss") or not Owner.reachable("recurring_jobs", "breaking_event") or not Owner.reachable("worker_loss", "substitution_cost_loss"): fails.append("reachable forms")
	if Owner.reachable("lottery", "counts_as") or Owner.reachable("job_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.worker_equivalence(true, true, 5, 5, true) != "exact": fails.append("worker exact interim")
	if Owner.worker_equivalence(true, true, 5, 3, true) != "near_equivalent": fails.append("worker near skill interim")
	if Owner.worker_equivalence(true, true, 5, 5, false) != "near_equivalent": fails.append("worker near equipment interim")
	if Owner.worker_equivalence(false, true, 5, 5, true) != "non_equivalent": fails.append("labour gate non-equivalent")
	if Owner.worker_equivalence(true, false, 5, 5, true) != "non_equivalent": fails.append("unreachable non-equivalent")
	if Owner.worker_equivalence(true, true, -1, 5, true) != "refused": fails.append("worker refused interim")
	if Owner.substitution_loss_permille(5, 5) != 0 or Owner.substitution_loss_permille(5, 3) != 200 or Owner.substitution_loss_permille(3, 5) != 0 or Owner.substitution_loss_permille(20, 0) != 900 or Owner.substitution_loss_permille(-1, 0) != -1: fails.append("substitution loss interim")
	if Owner.job_equivalence(true, true, true, true, true) != "exact": fails.append("job exact interim")
	if Owner.job_equivalence(true, true, true, false, true) != "near_equivalent": fails.append("job near priority interim")
	if Owner.job_equivalence(true, false, true, true, true) != "non_equivalent": fails.append("job material non-equivalent")
	if Owner.job_equivalence(true, true, false, true, true) != "non_equivalent": fails.append("job workshop non-equivalent")
	if Owner.job_equivalence(true, true, true, true, false) != "non_equivalent": fails.append("job reservation non-equivalent")
	if Owner.job_equivalence(false, true, true, true, true) != "non_equivalent": fails.append("job type non-equivalent")
	if Owner.requeue_progress_permille(0) != 0 or Owner.requeue_progress_permille(640) != 0 or Owner.requeue_progress_permille(1000) != 0 or Owner.requeue_progress_permille(1001) != -1 or Owner.requeue_progress_permille(-1) != -1: fails.append("requeue progress interim")
	if Owner.requeue_keeps() != "priority_only_progress_lost_reservation_released": fails.append("requeue keeps interim")
	if Owner.recurrence_equivalence(false, false, false) != "exact" or Owner.recurrence_equivalence(false, true, false) != "near_equivalent" or Owner.recurrence_equivalence(true, false, false) != "broken" or Owner.recurrence_equivalence(false, false, true) != "broken": fails.append("recurrence interim")
	if Owner.orphan_outcome(true, false) != "broken_reassign_at_stated_loss" or Owner.orphan_outcome(false, true) != "broken_reassign_at_stated_loss" or Owner.orphan_outcome(false, false) != "persists": fails.append("orphan interim")
	if Owner.equivalence_extends(true) != "extends_rowed" or Owner.equivalence_extends(false) != "refused_no_row": fails.append("transitivity interim")
	if Owner.unknown_form(true) != "broken" or Owner.unknown_form(false) != "unknown": fails.append("unknown vs broken interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "equivalence_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment", "equivalence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean equivalence")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_55_gate PASS PARTIAL census combinations 30 reachable 26 VERIFY-228-01-F18-14-55-equivalence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
