extends SceneTree
## Prompt 13.89 gate PASS PARTIAL VERIFY-186-01-F18-13-89-protest
const Owner = preload("res://scripts/report_protest_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["protest_subject_evidenced", "protester_evidenced", "protest_beneficiary_evidenced", "protest_trigger_evidenced", "protest_scope_evidenced", "sustaining_rule_evidenced", "protest_duration_evidenced", "protest_display_rule_evidenced", "protest_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "election_results_announcement_evidenced", "petition_ignored_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording", "persistence", "unknown_protest", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 36 or reachable != 34 or Owner.census()["rows"] != 36 or Owner.census()["impossible"] != 2: fails.append("census")
	if Owner.row("dwarf_thought_and_status_rows", "protest_recording")["reachable"]: fails.append("recording impossible thought")
	if Owner.row("justice_and_mandate_report_rows", "protest_duration")["reachable"]: fails.append("duration impossible justice")
	if Owner.row("dwarf_thought_and_status_rows", "protest_recording")["reachable"]: fails.append("recording impossible thought again")
	if Owner.row("announcement_report_rows", "protester")["reachable"] != true: fails.append("announcement protester reachable")
	if Owner.row("announcement_report_rows", "protest_subject")["behaviour"] == Owner.row("announcement_report_rows", "protester")["behaviour"]: fails.append("subject distinct from protester")
	if Owner.row("announcement_report_rows", "protester")["behaviour"] == Owner.row("announcement_report_rows", "protest_beneficiary")["behaviour"]: fails.append("protester distinct from beneficiary")
	if Owner.row("announcement_report_rows", "protest_display_rule")["behaviour"] == Owner.row("announcement_report_rows", "protest_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "protest_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_report_rows", "protested")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean protest")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_89_gate PASS PARTIAL census rows 36 reachable 34 VERIFY-186-01-F18-13-89-protest"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
