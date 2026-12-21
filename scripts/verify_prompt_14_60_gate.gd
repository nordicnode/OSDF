extends SceneTree
## Prompt 14.60 gate PASS PARTIAL VERIFY-233-01-F18-14-60-risk
const Owner = preload("res://scripts/scheduler_risk_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exposure_record_assignment_evidenced", "warning_delayed_critical_job_evidenced", "mitigation_residual_acceptance_evidenced", "risk_transfer_sharing_evidenced", "realised_harm_attribution_evidenced", "probability_severity_numbers_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["traffic_path_cost_1_2_5_25_evidenced", "restricted_cost_not_prohibition_evidenced", "traffic_weights_path_not_job_choice_evidenced", "burrows_confine_work_evidenced", "civilian_alert_native_evidenced", "dig_cancel_warm_damp_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["risk_census", "risk_tuple", "creation_and_assignment", "hauling_workshop_cancellation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 44 or c["reachable"] != 42 or c["impossible"] != 2: fails.append("risk census")
	if Owner.reachable("cancellations", "transfer_sharing") or Owner.reachable("cancellations", "acceptance_tolerance"): fails.append("scoped impossible")
	if not Owner.reachable("hauling", "exposure_window_pathway") or not Owner.reachable("workshop_jobs", "hazard_source") or not Owner.reachable("cancellations", "realised_harm_recording"): fails.append("reachable forms")
	if Owner.reachable("lottery", "hazard_source") or Owner.reachable("hauling", "sideways"): fails.append("unknown refused reachable")
	if Owner.exposure_state("none", true, false, 0, 0, "pending") != "no_risk": fails.append("no risk interim")
	if Owner.exposure_state("known", false, false, 500, 100, "pending") != "unexposed": fails.append("unexposed interim")
	if Owner.exposure_state("known", true, false, 500, 100, "pending") != "exposed": fails.append("exposed interim")
	if Owner.exposure_state("known", true, true, 200, 100, "pending") != "residual": fails.append("residual interim")
	if Owner.exposure_state("known", true, true, 100, 100, "pending") != "accepted": fails.append("accepted boundary interim")
	if Owner.exposure_state("known", true, true, 101, 100, "pending") != "residual": fails.append("above tolerance not accepted interim")
	if Owner.exposure_state("known", true, false, 500, 100, "harmed") != "realised": fails.append("realised interim")
	if Owner.exposure_state("known", true, true, 0, 100, "prevented") != "averted": fails.append("averted interim")
	if Owner.exposure_state("known", true, false, 0, 100, "prevented") != "refused_no_mitigation_row": fails.append("averted needs mitigation interim")
	if Owner.exposure_state("unknown", true, false, 0, 100, "pending") != "unknown_not_safe": fails.append("unknown not safe interim")
	if Owner.exposure_state("sideways", true, false, 0, 100, "pending") != "refused" or Owner.exposure_state("known", true, false, -1, 100, "pending") != "refused": fails.append("exposure refused interim")
	if Owner.traffic_cost("high") != 1 or Owner.traffic_cost("normal") != 2 or Owner.traffic_cost("low") != 5 or Owner.traffic_cost("restricted") != 25 or Owner.traffic_cost("sideways") != -1: fails.append("traffic cost genuine")
	if Owner.route_exposure("restricted", true, false) != "exposed_rowed_job_requires": fails.append("restricted entered rowed interim")
	if Owner.route_exposure("restricted", false, true) != "mitigated" or Owner.route_exposure("restricted", true, true) != "exposed_rowed_job_requires": fails.append("safer route interim")
	if Owner.route_exposure("normal", false, false) != "unexposed" or Owner.route_exposure("low", false, false) != "exposed" or Owner.route_exposure("unknown", false, false) != "unknown_not_safe" or Owner.route_exposure("sideways", false, false) != "refused": fails.append("route states interim")
	if Owner.residual_permille(1000, 0) != 1000 or Owner.residual_permille(1000, 1000) != 0 or Owner.residual_permille(500, 500) != 250 or Owner.residual_permille(333, 500) != 166: fails.append("residual arithmetic interim")
	if Owner.residual_permille(-1, 0) != -1 or Owner.residual_permille(500, 1001) != -1: fails.append("residual refused interim")
	if Owner.acceptance(100, 100, true) != "accepted" or Owner.acceptance(101, 100, true) != "refused_above_tolerance" or Owner.acceptance(50, 100, false) != "refused_no_named_acceptor": fails.append("acceptance interim")
	if Owner.delay_warning("critical", 8799, 10000) != "pending_no_warning_yet" or Owner.delay_warning("critical", 8800, 10000) != "warning_issued": fails.append("warning window boundary interim")
	if Owner.delay_warning("critical", 9999, 10000) != "warning_issued" or Owner.delay_warning("critical", 10000, 10000) != "realised_harm_against_schedule": fails.append("harm tick interim")
	if Owner.delay_warning("non_critical", 20000, 10000) != "no_warning" or Owner.delay_warning("unknown", 0, 10000) != "unknown_criticality_surfaced" or Owner.delay_warning("sideways", 0, 1) != "refused": fails.append("delay refused interim")
	for k in ["safer_route", "escort", "delay", "burrow", "civilian_alert", "reassignment", "refusal"]:
		if Owner.mitigation(k, true) != "mitigation_applied_" + k: fails.append("mitigation " + k)
		if Owner.mitigation(k, false) != "mitigation_unavailable_residual_stated": fails.append("mitigation unavailable " + k)
	if Owner.mitigation("sideways", true) != "refused": fails.append("mitigation refused interim")
	if Owner.cancellation_effect(true, false) != "mitigation_kept_or_removal_surfaced": fails.append("cancel keeps mitigation interim")
	if Owner.cancellation_effect(false, true) != "exposure_ends_delay_harm_against_schedule" or Owner.cancellation_effect(false, false) != "exposure_ends": fails.append("cancel exposure interim")
	if Owner.transfer(true, false) != "transferred_to_named_bearer" or Owner.transfer(true, true) != "shared_with_named_bearer" or Owner.transfer(false, true) != "refused_unnamed_bearer": fails.append("transfer interim")
	if Owner.realised_harm(true, "assignment") != "recorded_against_assignment" or Owner.realised_harm(true, "schedule") != "recorded_against_schedule": fails.append("harm attribution interim")
	if Owner.realised_harm(true, "worker") != "refused_blamed_on_worker_corrected_to_assignment": fails.append("harm not worker interim")
	if Owner.realised_harm(false, "assignment") != "refused_no_prior_exposure_row_surfaced" or Owner.realised_harm(true, "unknown") != "unknown_attribution_surfaced" or Owner.realised_harm(true, "sideways") != "refused": fails.append("harm refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "risk_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling", "risk")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean risk")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_60_gate PASS PARTIAL census combinations 44 reachable 42 VERIFY-233-01-F18-14-60-risk"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
