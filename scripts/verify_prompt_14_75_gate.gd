extends SceneTree
## Prompt 14.75 gate PASS PARTIAL VERIFY-248-01-F18-14-75-contention
const Owner = preload("res://scripts/scheduler_contention_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["fairness_ageing_evidenced", "starvation_bound_evidenced", "deadlock_detection_evidenced", "loser_compensation_evidenced", "shared_contention_kind_evidenced", "contention_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "military_bind_evidenced", "manager_binds_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "cancel_suspended_announcements_evidenced", "auction_highest_value_evidenced", "designation_priority_strict_evidenced", "do_it_now_preemption_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["contention_census", "contention_tuple", "arbitration_winner_loser", "fairness_starvation_deadlock_boundary", "hazard_labelling", "contention_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("contention census")
	if Owner.reachable("idle_dwarf_polling", "contested_resource_or_claim"): fails.append("scoped impossible 1")
	if Owner.reachable("military_schedule", "winner_loser_outcome"): fails.append("scoped impossible 2")
	if not Owner.reachable("job_assignment_tick", "arbitration_rule") or not Owner.reachable("hauling_assignment", "claim_strength_or_priority"): fails.append("reachable forms")
	if Owner.reachable("lottery", "arbitration_rule") or Owner.reachable("job_assignment_tick", "sideways"): fails.append("unknown refused reachable")
	if Owner.arbitrate("highest_strength", 9, 4) != "won_first_contender_strength_9_over_4_loser_queued_stated_never_lost": fails.append("arbitrate first interim")
	if Owner.arbitrate("strict_priority", 4, 9) != "won_second_contender_strength_9_over_4_loser_queued_stated_never_lost": fails.append("arbitrate second interim")
	if Owner.arbitrate("highest_strength", 7, 7) != "won_earliest_contender_tie_strength_7_loser_queued_stated_never_lost": fails.append("arbitrate tie interim")
	if Owner.arbitrate("earliest_arrival", 1, 99) != "won_first_contender_by_rowed_earliest_arrival_loser_queued_stated_never_lost": fails.append("arbitrate arrival rowed interim")
	if Owner.arbitrate("sideways", 9, 4) != "arbitration_refused_unrowed_rule_no_winner_stated": fails.append("arbitrate unrowed interim")
	if Owner.arbitrate("highest_strength", -1, 4) != "arbitration_refused_contender_without_claim_strength_stated": fails.append("arbitrate no strength interim")
	if Owner.loser_outcome("queue") != "loser_queued_retains_claim_stated_never_lost": fails.append("loser queue interim")
	if Owner.loser_outcome("retry") != "loser_retries_next_pass_stated_never_lost": fails.append("loser retry interim")
	if Owner.loser_outcome("abandon") != "loser_abandons_claim_stated_lost": fails.append("loser abandon interim")
	if Owner.loser_outcome("compensate") != "loser_compensated_claim_released_stated": fails.append("loser compensate interim")
	if Owner.loser_outcome("sideways") != "refused": fails.append("loser refused")
	if Owner.preempt(true, 100) != "preempted_cost_100_ticks_holder_restored_after_stated": fails.append("preempt rowed interim")
	if Owner.preempt(true, 0) != "preempted_cost_0_ticks_holder_restored_after_stated": fails.append("preempt zero cost interim")
	if Owner.preempt(false, 100) != "preemption_refused_none_rowed_holder_keeps_claim_stated": fails.append("preempt unrowed interim")
	if Owner.preempt(true, -1) != "refused": fails.append("preempt refused")
	if Owner.effective_strength(4, 0, 100, 12) != "effective_strength_4_from_4_waited_0_cap_12_stated": fails.append("ageing none interim")
	if Owner.effective_strength(4, 350, 100, 12) != "effective_strength_7_from_4_waited_350_cap_12_stated": fails.append("ageing interim")
	if Owner.effective_strength(4, 100000, 100, 12) != "effective_strength_12_from_4_waited_100000_cap_12_stated": fails.append("ageing cap interim")
	if Owner.effective_strength(-1, 0, 100, 12) != "refused" or Owner.effective_strength(4, 0, 0, 12) != "refused" or Owner.effective_strength(4, 0, 100, 3) != "refused": fails.append("ageing refused")
	if Owner.queue_state(0, 1000) != "queued_waited_0_inside_bound_1000_stated_never_lost": fails.append("queue fresh interim")
	if Owner.queue_state(999, 1000) != "queued_waited_999_inside_bound_1000_stated_never_lost": fails.append("queue inside interim")
	if Owner.queue_state(1000, 1000) != "starved_waited_1000_past_bound_1000_stated_never_deadlocked": fails.append("starved boundary interim")
	if Owner.queue_state(5000, 1000) != "starved_waited_5000_past_bound_1000_stated_never_deadlocked": fails.append("starved interim")
	if Owner.queue_state(-1, 1000) != "refused" or Owner.queue_state(0, 0) != "refused": fails.append("queue refused")
	if Owner.deadlock(0, true) != "no_deadlock_no_cycle_stated_never_starved": fails.append("deadlock none interim")
	if Owner.deadlock(1, true) != "no_deadlock_no_cycle_stated_never_starved": fails.append("deadlock single interim")
	if Owner.deadlock(2, true) != "deadlocked_cycle_2_weakest_claim_yields_stated_never_starved": fails.append("deadlock yields interim")
	if Owner.deadlock(3, false) != "deadlocked_cycle_3_unresolved_stated_never_starved": fails.append("deadlock unresolved interim")
	if Owner.deadlock(-1, true) != "refused": fails.append("deadlock refused")
	if Owner.boundary("no_contender") != "no_contender_absence_stated_never_blank": fails.append("boundary contender interim")
	if Owner.boundary("no_contested_claim") != "no_contested_claim_absence_stated_never_blank": fails.append("boundary claim interim")
	if Owner.boundary("no_priority") != "no_priority_absence_stated_never_blank": fails.append("boundary priority interim")
	if Owner.boundary("no_arbitration_rule") != "no_arbitration_rule_absence_stated_no_winner_declared": fails.append("boundary rule interim")
	if Owner.boundary("no_contention") != "no_contention_kind_none_stated_never_uncontested": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("uncontested") == Owner.variant_state("contested") or Owner.variant_state("contested") == Owner.variant_state("won"): fails.append("variants distinct")
	if Owner.variant_state("won") == Owner.variant_state("lost") or Owner.variant_state("lost") == Owner.variant_state("queued"): fails.append("variants distinct 2")
	if Owner.variant_state("queued") == Owner.variant_state("preempted") or Owner.variant_state("preempted") == Owner.variant_state("starved"): fails.append("variants distinct 3")
	if Owner.variant_state("starved") == Owner.variant_state("deadlocked") or Owner.variant_state("deadlocked") == Owner.variant_state("no_contention"): fails.append("variants distinct 4")
	if Owner.variant_state("queued") == Owner.variant_state("starved"): fails.append("variants distinct 5")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "contention_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment_tick", "contention")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean contention")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_75_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-248-01-F18-14-75-contention"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
