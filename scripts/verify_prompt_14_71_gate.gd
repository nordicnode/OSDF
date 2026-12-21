extends SceneTree
## Prompt 14.71 gate PASS PARTIAL VERIFY-244-01-F18-14-71-feedback
const Owner = preload("res://scripts/scheduler_feedback_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["gain_evidenced", "delay_evidenced", "stability_evidenced", "saturation_evidenced", "deadband_evidenced", "feedback_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["manager_conditions_bind_evidenced", "work_order_condition_binds_evidenced", "condition_inequality_number_evidenced", "burrow_alert_binds_evidenced", "manager_validation_evidenced", "repeating_order_checks_evidenced", "auction_cadence_heap_evidenced", "stockpile_no_path_stop_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["feedback_census", "feedback_tuple", "sense_compare_decide", "respond_stability_saturation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 36: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 72 or c["reachable"] != 70 or c["impossible"] != 2: fails.append("feedback census")
	if Owner.reachable("burrow_alert_scheduling", "gain_response_strength") or Owner.reachable("burrow_alert_scheduling", "saturation"): fails.append("scoped impossible")
	if not Owner.reachable("manager_work_orders_conditions", "setpoint_target") or not Owner.reachable("seasonal_repeating_orders", "delay_lag"): fails.append("reachable forms")
	if Owner.reachable("lottery", "sensed_variable") or Owner.reachable("job_assignment_labour", "sideways"): fails.append("unknown refused reachable")
	if Owner.sense("stock_count", 40, 100, 1200) != "sensed_stock_count_40_age_100_stated": fails.append("sense interim")
	if Owner.sense("stock_count", 40, 1201, 1200) != "sensed_stock_count_40_stale_age_1201_refused_stated": fails.append("sense stale interim")
	if Owner.sense("stock_count", 40, 1200, 1200) != "sensed_stock_count_40_age_1200_stated": fails.append("sense bound interim")
	if Owner.sense("sideways", 1, 0, 10) != "sensing_refused_unrowed_variable_stated": fails.append("sense unrowed interim")
	if Owner.sense("stock_count", -1, 0, 10) != "refused" or Owner.sense("stock_count", 1, -1, 10) != "refused": fails.append("sense refused")
	if Owner.compare(50, 50, 5, "both") != "on_target_deviation_0_inside_deadband_5_stated": fails.append("compare on target interim")
	if Owner.compare(54, 50, 5, "both") != "on_target_deviation_4_inside_deadband_5_stated": fails.append("compare deadband interim")
	if Owner.compare(40, 50, 5, "below_only") != "below_setpoint_deviation_-10_fires_stated": fails.append("compare below interim")
	if Owner.compare(60, 50, 5, "below_only") != "above_setpoint_deviation_10_one_sided_no_fire_stated": fails.append("compare one-sided interim")
	if Owner.compare(60, 50, 5, "above_only") != "above_setpoint_deviation_10_fires_stated": fails.append("compare above interim")
	if Owner.compare(40, 50, 5, "above_only") != "below_setpoint_deviation_-10_one_sided_no_fire_stated": fails.append("compare above one-sided interim")
	if Owner.compare(60, 50, 5, "both") != "deviation_10_fires_stated": fails.append("compare both interim")
	if Owner.compare(60, 50, 5, "unrowed") != "comparison_refused_unrowed_setpoint_stated": fails.append("compare unrowed interim")
	if Owner.compare(60, 50, -1, "both") != "refused" or Owner.compare(60, 50, 5, "sideways") != "comparison_refused_unrowed_side_stated": fails.append("compare refused")
	if Owner.respond("negative_feedback", -10, 500, 100) != "negative_feedback_response_5_gain_500_permille_stated": fails.append("respond negative interim")
	if Owner.respond("positive_feedback", 10, 500, 100) != "positive_feedback_response_5_gain_500_permille_stated": fails.append("respond positive interim")
	if Owner.respond("feedforward", 10, 500, 100) != "feedforward_response_5_gain_500_permille_stated": fails.append("respond feedforward interim")
	if Owner.respond("negative_feedback", -100, 1000, 30) != "negative_feedback_response_30_saturated_excess_70_discarded_stated": fails.append("respond saturated interim")
	if Owner.respond("positive_feedback", -100, 1000, 30) != "positive_feedback_response_-30_saturated_excess_70_discarded_stated": fails.append("respond saturated negative interim")
	if Owner.respond("no_feedback", 10, 500, 100) != "no_feedback_no_response_stated_never_regulated": fails.append("respond none interim")
	if Owner.respond("unregulated", 10, 500, 100) != "unregulated_no_response_stated_never_regulated": fails.append("respond unregulated interim")
	if Owner.respond("sideways", 10, 500, 100) != "response_refused_unrowed_kind_stated": fails.append("respond unrowed interim")
	if Owner.respond("negative_feedback", 10, -1, 100) != "refused" or Owner.respond("negative_feedback", 10, 500, -1) != "refused": fails.append("respond refused")
	if Owner.delay(100, 1200) != "response_after_lag_100_deviations_inside_queued_stated": fails.append("delay interim")
	if Owner.delay(1200, 1200) != "response_after_lag_1200_deviations_inside_queued_stated": fails.append("delay bound interim")
	if Owner.delay(1201, 1200) != "response_dropped_lag_1201_past_bound_1200_stated": fails.append("delay dropped interim")
	if Owner.delay(-1, 10) != "refused": fails.append("delay refused")
	if Owner.stability(0, 2, 5, true) != "stable_settled_inside_deadband_stated": fails.append("stable interim")
	if Owner.stability(3, 2, 5, false) != "oscillating_crossings_3_stated_never_stable": fails.append("oscillating interim")
	if Owner.stability(1, 9, 5, false) != "overshooting_peak_9_past_bound_5_stated_never_stable": fails.append("overshooting interim")
	if Owner.stability(1, 5, 5, true) != "stable_settled_inside_deadband_stated": fails.append("overshoot bound interim")
	if Owner.stability(1, 2, 5, false) != "unsettled_stated_never_stable": fails.append("unsettled interim")
	if Owner.stability(-1, 0, 5, true) != "refused": fails.append("stability refused")
	if Owner.boundary("no_sensor") != "no_sensor_absence_stated_never_blank": fails.append("boundary sensor interim")
	if Owner.boundary("no_setpoint") != "no_setpoint_absence_stated_never_blank": fails.append("boundary setpoint interim")
	if Owner.boundary("no_comparator") != "no_comparator_absence_stated_never_blank": fails.append("boundary comparator interim")
	if Owner.boundary("no_controller") != "no_controller_absence_stated_never_blank": fails.append("boundary controller interim")
	if Owner.boundary("no_response") != "no_response_absence_stated_never_blank": fails.append("boundary response interim")
	if Owner.boundary("unregulated") != "unregulated_stated_never_regulated": fails.append("boundary unregulated interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("regulated") == Owner.variant_state("unregulated") or Owner.variant_state("feedback") == Owner.variant_state("feedforward"): fails.append("variants distinct")
	if Owner.variant_state("positive_feedback") == Owner.variant_state("negative_feedback") or Owner.variant_state("stable") == Owner.variant_state("oscillating"): fails.append("variants distinct 2")
	if Owner.variant_state("oscillating") == Owner.variant_state("overshooting") or Owner.variant_state("overshooting") == Owner.variant_state("saturated"): fails.append("variants distinct 3")
	if Owner.variant_state("saturated") == Owner.variant_state("stable") or Owner.variant_state("no_feedback") == Owner.variant_state("unregulated"): fails.append("variants distinct 4")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "feedback_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_assignment_labour", "feedback")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean feedback")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_71_gate PASS PARTIAL census combinations 72 reachable 70 VERIFY-244-01-F18-14-71-feedback"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
