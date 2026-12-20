extends SceneTree
## Prompt 14.56 gate PASS PARTIAL VERIFY-229-01-F18-14-56-selection
const Owner = preload("res://scripts/scheduler_selection_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["pool_definition_record_evidenced", "filter_order_evidenced", "ranking_weights_evidenced", "tie_break_secondary_key_evidenced", "exclusion_kinds_record_evidenced", "sticky_reselect_rule_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["auction_100_tick_staggered_evidenced", "heap_cap_2000_highest_value_evidenced", "labour_hard_gate_evidenced", "workshop_profile_evidenced", "burrow_filter_evidenced", "designation_priority_strict_evidenced", "job_cooldown_exists_evidenced", "cancel_job_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["selection_census", "selection_tuple", "creation_and_assignment", "cancellation_prioritisation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 24 or c["reachable"] != 21 or c["impossible"] != 3: fails.append("selection census")
	if Owner.reachable("job_creation", "tie_breaking") or Owner.reachable("job_cancellation", "ranking") or Owner.reachable("job_cancellation", "tie_breaking"): fails.append("scoped impossible")
	if not Owner.reachable("worker_assignment", "ranking") or not Owner.reachable("work_prioritisation", "persistence_reselection") or not Owner.reachable("job_cancellation", "exclusion"): fails.append("reachable forms")
	if Owner.reachable("lottery", "ranking") or Owner.reachable("worker_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.eligibility(true, true, true, true, false) != "eligible": fails.append("eligible interim")
	if Owner.eligibility(false, false, false, false, true) != "ineligible_labour": fails.append("filter order labour first")
	if Owner.eligibility(true, false, false, false, true) != "ineligible_burrow": fails.append("filter order burrow second")
	if Owner.eligibility(true, true, false, false, true) != "ineligible_profile": fails.append("filter order profile third")
	if Owner.eligibility(true, true, true, false, true) != "ineligible_unreachable": fails.append("filter order reachable fourth")
	if Owner.eligibility(true, true, true, true, true) != "ineligible_busy": fails.append("filter order busy last")
	if Owner.pool_outcome(0) != "empty_no_assignment" or Owner.pool_outcome(1) != "single" or Owner.pool_outcome(2) != "ranked" or Owner.pool_outcome(-1) != "refused": fails.append("pool outcome interim")
	if Owner.ranking_value(4, 5, 10) != 40490: fails.append("ranking value interim")
	if Owner.ranking_value(1, 0, 999) != 69001 or Owner.ranking_value(2, 20, 0) != 62000: fails.append("priority strict outweighs skill distance")
	if Owner.ranking_value(7, 0, 5000) != 9001: fails.append("distance cap interim")
	if Owner.ranking_value(0, 5, 0) != -1 or Owner.ranking_value(8, 5, 0) != -1 or Owner.ranking_value(4, 21, 0) != -1 or Owner.ranking_value(4, 5, -1) != -1: fails.append("ranking refused interim")
	if Owner.tie_break(100, 90, 7, 3) != 7 or Owner.tie_break(90, 100, 7, 3) != 3: fails.append("higher value wins interim")
	if Owner.tie_break(100, 100, 7, 3) != 3 or Owner.tie_break(100, 100, 3, 7) != 3: fails.append("exact tie lower id interim")
	if Owner.tie_break(100, 100, 3, 3) != -1 or Owner.tie_break(-1, 100, 3, 7) != -1: fails.append("tie refused interim")
	if Owner.exclusion_release("claimed") != "released_on_completion_interruption_cancellation": fails.append("claimed release interim")
	if Owner.exclusion_release("reserved") != "released_on_assignment_or_cancellation": fails.append("reserved release interim")
	if Owner.exclusion_release("deferred") != "released_at_stated_tick": fails.append("deferred release interim")
	if Owner.exclusion_release("permanent") != "never_released": fails.append("permanent exclusion interim")
	if Owner.exclusion_release("sideways") != "refused": fails.append("exclusion refused interim")
	if Owner.claim_admits_second_worker(true) != "excluded_claimed" or Owner.claim_admits_second_worker(false) != "available": fails.append("claim exclusion interim")
	if Owner.reselection(1000, 1500, false) != "sticky": fails.append("exact margin sticky interim")
	if Owner.reselection(1000, 1501, false) != "reselect_better_by_margin": fails.append("margin exceeded reselect interim")
	if Owner.reselection(1000, 1000, true) != "reselect_invalidated": fails.append("invalidation reselect interim")
	if Owner.reselection(1000, 900, false) != "sticky" or Owner.reselection(-1, 900, false) != "refused": fails.append("sticky refused interim")
	if Owner.rankable(true, true) != "rankable" or Owner.rankable(false, true) != "unrankable_unknown" or Owner.rankable(true, false) != "unrankable_unknown": fails.append("unknown unrankable interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "selection_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("worker_assignment", "selection")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean selection")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_56_gate PASS PARTIAL census combinations 24 reachable 21 VERIFY-229-01-F18-14-56-selection"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
