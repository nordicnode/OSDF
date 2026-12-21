extends SceneTree
## Prompt 14.69 gate PASS PARTIAL VERIFY-242-01-F18-14-69-granularity
const Owner = preload("res://scripts/scheduler_granularity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["granularity_level_evidenced", "unit_of_account_evidenced", "quantisation_rule_evidenced", "aggregation_threshold_evidenced", "promotion_demotion_evidenced", "detail_loss_evidenced", "detail_invention_evidenced", "cross_scale_evidenced", "granularity_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_conditions_binds_evidenced", "work_order_condition_binds_evidenced", "military_schedule_bind_evidenced", "manager_validation_outline_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["granularity_census", "granularity_tuple", "quantisation_threshold", "promotion_loss_invention", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 54 or c["reachable"] != 52 or c["impossible"] != 2: fails.append("granularity census")
	if Owner.reachable("burrow_alert_scheduling", "detail_invention") or Owner.reachable("seasonal_yearly_triggers", "promotion_demotion"): fails.append("scoped impossible")
	if not Owner.reachable("military_schedule_months", "quantisation_rounding") or not Owner.reachable("work_order_conditions", "detail_loss"): fails.append("reachable forms")
	if Owner.reachable("lottery", "granularity_level") or Owner.reachable("job_scheduling", "sideways"): fails.append("unknown refused reachable")
	if Owner.quantise(17, 5, "floor") != "quantised_floor_quotient_3_remainder_2_carried_stated": fails.append("quantise floor interim")
	if Owner.quantise(17, 5, "truncate") != "quantised_truncate_quotient_3_remainder_2_carried_stated": fails.append("quantise truncate interim")
	if Owner.quantise(17, 5, "ceil") != "quantised_ceil_quotient_4_remainder_3_overage_stated_never_exact": fails.append("quantise ceil interim")
	if Owner.quantise(15, 5, "ceil") != "quantised_ceil_quotient_3_remainder_0_exact_stated": fails.append("quantise ceil exact interim")
	if Owner.quantise(18, 5, "nearest") != "quantised_nearest_quotient_4_remainder_3_rounded_up_stated_never_exact": fails.append("quantise nearest up interim")
	if Owner.quantise(17, 5, "nearest") != "quantised_nearest_quotient_3_remainder_2_carried_stated": fails.append("quantise nearest down interim")
	if Owner.quantise(-1, 5, "floor") != "refused" or Owner.quantise(5, 0, "floor") != "refused" or Owner.quantise(5, 5, "sideways") != "refused": fails.append("quantise refused")
	if Owner.order_jobs(30, 10) != "order_generates_30_jobs_in_3_full_batches_exact_stated": fails.append("order exact interim")
	if Owner.order_jobs(25, 10) != "order_generates_25_jobs_in_2_full_batches_plus_partial_5_stated": fails.append("order partial interim")
	if Owner.order_jobs(0, 10) != "order_generates_no_jobs_zero_quantity_stated": fails.append("order zero interim")
	if Owner.order_jobs(-1, 10) != "refused" or Owner.order_jobs(5, 0) != "refused": fails.append("order refused")
	if Owner.resolve_month("train", "rest") != "daily_intention_rest_kept_month_train_does_not_override_stated": fails.append("month daily interim")
	if Owner.resolve_month("train", "") != "month_train_resolves_to_daily_activity_stated": fails.append("month resolve interim")
	if Owner.resolve_month("", "rest") != "refused": fails.append("month refused")
	if Owner.interval_check(true, 1200) != "crossing_between_checks_caught_at_next_check_interval_1200_stated": fails.append("interval crossing interim")
	if Owner.interval_check(false, 1200) != "no_crossing_interval_1200_check_holds_stated": fails.append("interval holds interim")
	if Owner.interval_check(true, 0) != "refused": fails.append("interval refused")
	if Owner.aggregate(10, 10, 8) != "collapsed_into_coarse_record_count_10_stated": fails.append("aggregate collapse interim")
	if Owner.aggregate(7, 10, 8) != "split_back_to_fine_subjects_count_7_stated": fails.append("aggregate split interim")
	if Owner.aggregate(9, 10, 8) != "held_at_current_level_hysteresis_count_9_stated": fails.append("aggregate hysteresis interim")
	if Owner.aggregate(-1, 10, 8) != "refused" or Owner.aggregate(5, 0, 0) != "refused" or Owner.aggregate(5, 8, 10) != "refused": fails.append("aggregate refused")
	if Owner.promote_demote("promote", "embark") != "promoted_on_embark_detail_returned_stated": fails.append("promote interim")
	if Owner.promote_demote("promote", "sideways") != "promotion_refused_unrowed_trigger_stated": fails.append("promote unrowed interim")
	if Owner.promote_demote("demote", "abandonment") != "demoted_on_abandonment_detail_surrendered_stated_lossy_never_lossless": fails.append("demote interim")
	if Owner.promote_demote("demote", "zoom") != "demotion_refused_unrowed_trigger_stated": fails.append("demote unrowed interim")
	if Owner.promote_demote("sideways", "zoom") != "refused": fails.append("promote refused")
	if Owner.loss_invention("loss", true, false) != "detail_lost_recoverable_from_stated_source": fails.append("loss recoverable interim")
	if Owner.loss_invention("loss", false, false) != "detail_lost_unrecoverable_stated_lossy_never_lossless": fails.append("loss unrecoverable interim")
	if Owner.loss_invention("invention", false, true) != "detail_invented_seeded_stable_consistent_with_coarse_stated": fails.append("invention seeded interim")
	if Owner.loss_invention("invention", false, false) != "invention_refused_unseeded_reroll_stated": fails.append("invention unseeded interim")
	if Owner.loss_invention("sideways", true, true) != "refused": fails.append("loss refused")
	if Owner.boundary("zero_quantity") != "generates_nothing_zero_quantity_stated": fails.append("boundary zero interim")
	if Owner.boundary("quantum_one") != "exact_quantum_one_no_remainder_stated": fails.append("boundary quantum interim")
	if Owner.boundary("no_finer_level") != "no_finer_level_absence_stated_never_blank": fails.append("boundary finer interim")
	if Owner.boundary("no_granularity") != "no_granularity_stated_never_coarse": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("fine") == Owner.variant_state("coarse") or Owner.variant_state("mixed") == Owner.variant_state("promoted"): fails.append("variants distinct")
	if Owner.variant_state("demoted") == Owner.variant_state("lossy") or Owner.variant_state("quantised") == Owner.variant_state("rounded"): fails.append("variants distinct 2")
	if Owner.variant_state("truncated") == Owner.variant_state("rounded") or Owner.variant_state("no_granularity") == Owner.variant_state("coarse"): fails.append("variants distinct 3")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "granularity_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_scheduling", "granularity")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean granularity")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_69_gate PASS PARTIAL census combinations 54 reachable 52 VERIFY-242-01-F18-14-69-granularity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
