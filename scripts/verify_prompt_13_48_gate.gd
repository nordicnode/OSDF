extends SceneTree
## Prompt 13.48 gate PASS PARTIAL VERIFY-145-01-F18-13-48-feedback
const Owner = preload("res://scripts/report_feedback_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["regulated_subject_evidenced", "sensed_variable_evidenced", "sensor_source_evidenced", "setpoint_target_evidenced", "comparator_threshold_evidenced", "controller_decision_rule_evidenced", "response_actuator_evidenced", "gain_response_strength_evidenced", "delay_lag_evidenced", "stability_oscillation_overshoot_evidenced", "saturation_evidenced", "feedback_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["regulated_subject", "sensed_variable", "sensor_source", "setpoint_or_target", "comparator_threshold", "controller_decision_rule", "response_actuator", "gain_response_strength", "delay_lag", "stability_oscillation_overshoot", "saturation", "feedback_recording", "persistence", "unknown_feedback", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 72 or reachable != 69 or Owner.census()["rows"] != 72 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_generation", "saturation")["reachable"]: fails.append("saturation impossible announcement_generation")
	if Owner.row("report_zoom_to_location", "gain_response_strength")["reachable"]: fails.append("gain impossible report_zoom_to_location")
	if Owner.row("combat_and_sparring_report_streams", "setpoint_or_target")["reachable"]: fails.append("setpoint impossible combat_and_sparring_report_streams")
	if Owner.row("alert_and_pause_on_report_handling", "saturation")["reachable"] != true: fails.append("alert saturation reachable")
	if Owner.row("report_filtering_and_categories", "sensed_variable")["behaviour"] == Owner.row("report_filtering_and_categories", "setpoint_or_target")["behaviour"]: fails.append("sensed distinct from setpoint")
	if Owner.row("report_filtering_and_categories", "gain_response_strength")["behaviour"] == Owner.row("report_filtering_and_categories", "delay_lag")["behaviour"]: fails.append("gain distinct from delay")
	if Owner.row("report_filtering_and_categories", "stability_oscillation_overshoot")["behaviour"] == Owner.row("report_filtering_and_categories", "saturation")["behaviour"]: fails.append("stability distinct from saturation")
	if Owner.row("siege_list", "regulated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_generation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean feedback")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_48_gate PASS PARTIAL census rows 72 reachable 69 VERIFY-145-01-F18-13-48-feedback"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
