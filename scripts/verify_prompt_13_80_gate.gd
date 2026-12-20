extends SceneTree
## Prompt 13.80 gate PASS PARTIAL VERIFY-177-01-F18-13-80-custody
const Owner = preload("res://scripts/report_custody_escrow_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["held_subject_evidenced", "custodian_evidenced", "depositor_evidenced", "custody_trigger_evidenced", "custody_scope_evidenced", "release_condition_evidenced", "custody_duration_evidenced", "custody_display_rule_evidenced", "custody_recording_evidenced"]:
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
			for fld in ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording", "persistence", "unknown_custody", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_report_pages", "custody_duration")["reachable"]: fails.append("duration impossible combat")
	if Owner.row("report_filter_and_search_entries", "custody_recording")["reachable"]: fails.append("recording impossible filter")
	if Owner.row("report_display_and_pause_settings", "custody_recording")["reachable"]: fails.append("recording impossible display")
	if Owner.row("announcement_and_report_lists", "custodian")["reachable"] != true: fails.append("lists custodian reachable")
	if Owner.row("announcement_and_report_lists", "held_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "custodian")["behaviour"]: fails.append("subject distinct from custodian")
	if Owner.row("announcement_and_report_lists", "custodian")["behaviour"] == Owner.row("announcement_and_report_lists", "depositor")["behaviour"]: fails.append("custodian distinct from depositor")
	if Owner.row("announcement_and_report_lists", "custody_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "held_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "held_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "held")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean custody")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_80_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-177-01-F18-13-80-custody"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
