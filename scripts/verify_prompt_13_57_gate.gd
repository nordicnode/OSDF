extends SceneTree
## Prompt 13.57 gate PASS PARTIAL VERIFY-154-01-F18-13-57-naming
const Owner = preload("res://scripts/report_naming_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["labelled_subject_evidenced", "label_source_evidenced", "label_kind_evidenced", "label_assignment_rule_evidenced", "renaming_trigger_evidenced", "label_collision_handling_evidenced", "label_display_rule_evidenced", "label_recording_evidenced"]:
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
			for fld in ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording", "persistence", "unknown_naming", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 48 or reachable != 45 or Owner.census()["rows"] != 48 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("alert_labels", "renaming_trigger")["reachable"]: fails.append("rename impossible alert_labels")
	if Owner.row("historical_report_titles", "renaming_trigger")["reachable"]: fails.append("rename impossible historical_report_titles")
	if Owner.row("unread_markers", "label_collision_handling")["reachable"]: fails.append("collision impossible unread_markers")
	if Owner.row("announcement_headings", "label_source")["reachable"] != true: fails.append("headings source reachable")
	if Owner.row("announcement_headings", "labelled_subject")["behaviour"] == Owner.row("announcement_headings", "label_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("announcement_headings", "renaming_trigger")["behaviour"] == Owner.row("announcement_headings", "label_collision_handling")["behaviour"]: fails.append("rename distinct from collision")
	if Owner.row("announcement_headings", "label_display_rule")["behaviour"] == Owner.row("announcement_headings", "labelled_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "labelled_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_headings", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean naming")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_57_gate PASS PARTIAL census rows 48 reachable 45 VERIFY-154-01-F18-13-57-naming"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
