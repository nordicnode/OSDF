extends SceneTree
## Prompt 14.52 gate PASS PARTIAL VERIFY-225-01-F18-14-52-aggregation
const Owner = preload("res://scripts/scheduler_aggregation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["aggregation_form_evidenced", "double_count_rule_evidenced", "workload_denominator_evidenced", "emergent_load_evidenced", "recurring_count_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "buildjob_binds_evidenced", "cancel_job_announcement_evidenced", "mandate_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["aggregation_census", "aggregation_tuple", "queue_and_groups", "workload_and_recurring", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 32 or c["reachable"] != 23 or c["impossible"] != 9: fails.append("aggregation census")
	if Owner.reachable("queue_lengths", "average") or Owner.reachable("queue_lengths", "emergent_total") or Owner.reachable("queue_lengths", "shared_member_attribution"): fails.append("queue scoped impossible")
	if Owner.reachable("recurring_job_counts", "average") or Owner.reachable("recurring_job_counts", "emergent_total") or Owner.reachable("job_group_totals", "average"): fails.append("scoped impossible")
	if not Owner.reachable("workload_per_worker", "emergent_total") or not Owner.reachable("job_group_totals", "shared_member_attribution") or not Owner.reachable("queue_lengths", "count"): fails.append("reachable forms")
	if Owner.reachable("lottery", "sum") or Owner.reachable("queue_lengths", "sideways"): fails.append("unknown refused reachable")
	# Queue deduplicates shared jobs interim.
	if Owner.queue_total([1, 2, 3]) != 3 or Owner.queue_total([1, 1, 2]) != 2 or Owner.queue_total([]) != 0: fails.append("queue dedup interim")
	# Group overlap stated interim.
	if Owner.group_overlap(3, [2, 2]) != 1 or Owner.group_overlap(3, [1, 2]) != 0 or Owner.group_overlap(-1, [1]) != -1 or Owner.group_overlap(3, [-1]) != -1: fails.append("group overlap interim")
	if Owner.weighted_rollup([2, 3, 5]) != 10 or Owner.weighted_rollup([]) != 0 or Owner.weighted_rollup([2, -1]) != -1: fails.append("weighted rollup interim")
	# Average denominator stated interim permille.
	if Owner.workload_average_permille(10, 4) != 2500 or Owner.workload_average_permille(0, 4) != 0 or Owner.workload_average_permille(10, 0) != -1 or Owner.workload_average_permille(-1, 4) != -1: fails.append("workload average interim")
	# Emergent derivation interim.
	if Owner.emergent_load(10, 3) != 7 or Owner.emergent_load(10, 0) != 10 or Owner.emergent_load(10, 10) != 0 or Owner.emergent_load(10, 11) != -1: fails.append("emergent load interim")
	# Recurring pending only interim.
	if Owner.recurring_queue_contribution(1, 5, 100) != 1 or Owner.recurring_queue_contribution(0, 5, 100) != 0 or Owner.recurring_queue_contribution(3, 0, 0) != 1 or Owner.recurring_queue_contribution(-1, 0, 0) != -1: fails.append("recurring contribution interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "aggregation_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("queue_lengths", "aggregation")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean aggregation")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_52_gate PASS PARTIAL census combinations 32 reachable 23 VERIFY-225-01-F18-14-52-aggregation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
