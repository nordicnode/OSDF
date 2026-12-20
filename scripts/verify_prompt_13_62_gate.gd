extends SceneTree
## Prompt 13.62 gate PASS PARTIAL VERIFY-159-01-F18-13-62-exception
const Owner = preload("res://scripts/report_exception_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["excepted_subject_evidenced", "exception_source_evidenced", "exception_kind_evidenced", "applicability_condition_evidenced", "precedence_rule_evidenced", "expiry_or_revocation_trigger_evidenced", "conflict_handling_evidenced", "exception_display_rule_evidenced", "exception_recording_evidenced"]:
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
			for fld in ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording", "persistence", "unknown_exception", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_category_and_filter_entries", "conflict_handling")["reachable"]: fails.append("conflict impossible filter")
	if Owner.row("unread_and_read_markers", "precedence_over_general_rule")["reachable"]: fails.append("precedence impossible markers")
	if Owner.row("historical_and_saved_report_entries", "applicability_condition")["reachable"]: fails.append("condition impossible historical")
	if Owner.row("announcement_and_report_lists", "exception_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_and_report_lists", "excepted_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "exception_source")["behaviour"]: fails.append("subject distinct from source")
	if Owner.row("announcement_and_report_lists", "conflict_handling")["behaviour"] == Owner.row("announcement_and_report_lists", "expiry_or_revocation_trigger")["behaviour"]: fails.append("conflict distinct from expiry")
	if Owner.row("announcement_and_report_lists", "exception_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "excepted_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "excepted_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "retained")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean exception")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_62_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-159-01-F18-13-62-exception"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
