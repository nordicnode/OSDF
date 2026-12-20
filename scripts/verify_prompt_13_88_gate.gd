extends SceneTree
## Prompt 13.88 gate PASS PARTIAL VERIFY-185-01-F18-13-88-petition
const Owner = preload("res://scripts/report_petition_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["petition_subject_evidenced", "petitioner_evidenced", "petition_beneficiary_evidenced", "petition_trigger_evidenced", "petition_scope_evidenced", "grant_rule_evidenced", "petition_duration_evidenced", "petition_display_rule_evidenced", "petition_recording_evidenced"]:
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
			for fld in ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording", "persistence", "unknown_petition", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 36 or reachable != 34 or Owner.census()["rows"] != 36 or Owner.census()["impossible"] != 2: fails.append("census")
	if Owner.row("dwarf_thought_and_status_rows", "petition_recording")["reachable"]: fails.append("recording impossible thought")
	if Owner.row("justice_and_mandate_report_rows", "petition_duration")["reachable"]: fails.append("duration impossible justice")
	if Owner.row("dwarf_thought_and_status_rows", "petition_recording")["reachable"]: fails.append("recording impossible thought again")
	if Owner.row("announcement_report_rows", "petitioner")["reachable"] != true: fails.append("announcement petitioner reachable")
	if Owner.row("announcement_report_rows", "petition_subject")["behaviour"] == Owner.row("announcement_report_rows", "petitioner")["behaviour"]: fails.append("subject distinct from petitioner")
	if Owner.row("announcement_report_rows", "petitioner")["behaviour"] == Owner.row("announcement_report_rows", "petition_beneficiary")["behaviour"]: fails.append("petitioner distinct from beneficiary")
	if Owner.row("announcement_report_rows", "petition_display_rule")["behaviour"] == Owner.row("announcement_report_rows", "petition_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "petition_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_report_rows", "petitioned")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean petition")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_88_gate PASS PARTIAL census rows 36 reachable 34 VERIFY-185-01-F18-13-88-petition"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
