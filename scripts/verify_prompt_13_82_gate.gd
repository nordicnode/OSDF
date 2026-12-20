extends SceneTree
## Prompt 13.82 gate PASS PARTIAL VERIFY-179-01-F18-13-82-registration
const Owner = preload("res://scripts/report_registration_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["registered_subject_evidenced", "registrar_evidenced", "registration_beneficiary_evidenced", "registration_trigger_evidenced", "registration_scope_evidenced", "registration_identifier_evidenced", "registration_duration_evidenced", "deregistration_rule_evidenced", "registration_display_rule_evidenced", "registration_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "petition_ignored_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording", "persistence", "unknown_registration", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_reports", "registration_duration")["reachable"]: fails.append("duration impossible combat")
	if Owner.row("event_categories_and_filters", "registration_recording")["reachable"]: fails.append("recording impossible categories")
	if Owner.row("timestamps_and_report_totals", "registration_recording")["reachable"]: fails.append("recording impossible timestamps")
	if Owner.row("announcement_and_report_lists", "registrar")["reachable"] != true: fails.append("lists registrar reachable")
	if Owner.row("announcement_and_report_lists", "registered_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "registrar")["behaviour"]: fails.append("subject distinct from registrar")
	if Owner.row("announcement_and_report_lists", "registrar")["behaviour"] == Owner.row("announcement_and_report_lists", "registration_beneficiary")["behaviour"]: fails.append("registrar distinct from beneficiary")
	if Owner.row("announcement_and_report_lists", "registration_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "registered_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "registered_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "registered")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean registration")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_82_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-179-01-F18-13-82-registration"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
