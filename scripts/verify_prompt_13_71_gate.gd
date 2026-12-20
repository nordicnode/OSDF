extends SceneTree
## Prompt 13.71 gate PASS PARTIAL VERIFY-168-01-F18-13-71-sanction
const Owner = preload("res://scripts/report_sanction_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["sanctioned_subject_evidenced", "sanctioning_authority_evidenced", "sanction_trigger_evidenced", "sanction_kind_evidenced", "severity_or_amount_evidenced", "sanction_duration_evidenced", "remission_rule_evidenced", "sanction_display_rule_evidenced", "sanction_recording_evidenced"]:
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
			for fld in ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording", "persistence", "unknown_sanction", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_reports", "remission_rule")["reachable"]: fails.append("remission impossible combat")
	if Owner.row("report_detail_entries", "sanction_kind")["reachable"]: fails.append("kind impossible detail")
	if Owner.row("unread_report_markers", "sanction_recording")["reachable"]: fails.append("recording impossible markers")
	if Owner.row("announcement_reports", "sanctioning_authority")["reachable"] != true: fails.append("announcements authority reachable")
	if Owner.row("announcement_reports", "sanctioned_subject")["behaviour"] == Owner.row("announcement_reports", "sanctioning_authority")["behaviour"]: fails.append("subject distinct from authority")
	if Owner.row("announcement_reports", "sanction_trigger")["behaviour"] == Owner.row("announcement_reports", "severity_or_amount")["behaviour"]: fails.append("trigger distinct from severity")
	if Owner.row("announcement_reports", "sanction_display_rule")["behaviour"] == Owner.row("announcement_reports", "sanctioned_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "sanctioned_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_reports", "penalised")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean sanction")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_71_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-168-01-F18-13-71-sanction"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
