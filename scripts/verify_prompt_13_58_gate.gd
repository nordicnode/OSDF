extends SceneTree
## Prompt 13.58 gate PASS PARTIAL VERIFY-155-01-F18-13-58-classification
const Owner = preload("res://scripts/report_classification_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["classified_subject_evidenced", "class_source_evidenced", "class_kind_evidenced", "class_assignment_rule_evidenced", "reclassification_trigger_evidenced", "overlapping_class_handling_evidenced", "class_display_rule_evidenced", "class_recording_evidenced"]:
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
			for fld in ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording", "persistence", "unknown_classification", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 48 or reachable != 45 or Owner.census()["rows"] != 48 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_detail", "reclassification_trigger")["reachable"]: fails.append("reclassify impossible report_detail")
	if Owner.row("filtered_report_entry", "reclassification_trigger")["reachable"]: fails.append("reclassify impossible filtered_report_entry")
	if Owner.row("saved_report_entry", "overlapping_class_handling")["reachable"]: fails.append("overlap impossible saved_report_entry")
	if Owner.row("announcement_report", "class_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_report", "classified_subject")["behaviour"] == Owner.row("announcement_report", "class_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("announcement_report", "reclassification_trigger")["behaviour"] == Owner.row("announcement_report", "overlapping_class_handling")["behaviour"]: fails.append("reclassify distinct from overlap")
	if Owner.row("announcement_report", "class_display_rule")["behaviour"] == Owner.row("announcement_report", "classified_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "classified_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_report", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean classification")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_58_gate PASS PARTIAL census rows 48 reachable 45 VERIFY-155-01-F18-13-58-classification"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
