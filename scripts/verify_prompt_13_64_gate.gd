extends SceneTree
## Prompt 13.64 gate PASS PARTIAL VERIFY-161-01-F18-13-64-saturation
const Owner = preload("res://scripts/report_saturation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["saturated_subject_evidenced", "saturation_source_evidenced", "saturation_kind_evidenced", "onset_threshold_evidenced", "marginal_effect_rule_evidenced", "hard_cap_evidenced", "overflow_handling_evidenced", "relief_trigger_evidenced", "saturation_display_rule_evidenced", "saturation_recording_evidenced"]:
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
			for fld in ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording", "persistence", "unknown_saturation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filters_and_categories", "overflow_handling")["reachable"]: fails.append("overflow impossible filters/categories")
	if Owner.row("unread_report_totals", "relief_trigger")["reachable"]: fails.append("relief impossible unread totals")
	if Owner.row("exported_report_entries", "marginal_effect_rule")["reachable"]: fails.append("marginal impossible exported")
	if Owner.row("announcement_and_report_entries", "saturation_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_and_report_entries", "saturated_subject")["behaviour"] == Owner.row("announcement_and_report_entries", "saturation_source")["behaviour"]: fails.append("subject distinct from source")
	if Owner.row("announcement_and_report_entries", "relief_trigger")["behaviour"] == Owner.row("announcement_and_report_entries", "hard_cap")["behaviour"]: fails.append("relief distinct from cap")
	if Owner.row("announcement_and_report_entries", "saturation_display_rule")["behaviour"] == Owner.row("announcement_and_report_entries", "saturated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "saturated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_entries", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean saturation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_64_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-161-01-F18-13-64-saturation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
