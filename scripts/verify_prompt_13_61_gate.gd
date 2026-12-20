extends SceneTree
## Prompt 13.61 gate PASS PARTIAL VERIFY-158-01-F18-13-61-retention
const Owner = preload("res://scripts/report_retention_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["retained_subject_evidenced", "retention_source_evidenced", "retention_kind_evidenced", "retention_duration_rule_evidenced", "refresh_trigger_evidenced", "forgetting_trigger_evidenced", "stale_handling_evidenced", "retention_display_rule_evidenced", "retention_recording_evidenced"]:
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
			for fld in ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording", "persistence", "unknown_retention", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filter_settings", "stale_handling")["reachable"]: fails.append("stale impossible filter")
	if Owner.row("unread_and_read_markers", "retention_duration_rule")["reachable"]: fails.append("duration impossible markers")
	if Owner.row("report_archive_and_scrollback_displays", "refresh_trigger")["reachable"]: fails.append("refresh impossible archive")
	if Owner.row("announcement_and_report_lists", "retention_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_and_report_lists", "retained_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "retention_source")["behaviour"]: fails.append("subject distinct from source")
	if Owner.row("announcement_and_report_lists", "stale_handling")["behaviour"] == Owner.row("announcement_and_report_lists", "forgetting_trigger")["behaviour"]: fails.append("stale distinct from forgetting")
	if Owner.row("announcement_and_report_lists", "retention_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "retained_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "retained_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "signalled")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean retention")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_61_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-158-01-F18-13-61-retention"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
