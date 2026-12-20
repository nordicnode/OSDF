extends SceneTree
## Prompt 13.83 gate PASS PARTIAL VERIFY-180-01-F18-13-83-nomination
const Owner = preload("res://scripts/report_nomination_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["nominated_subject_evidenced", "nominator_evidenced", "nominee_evidenced", "nomination_beneficiary_evidenced", "nomination_trigger_evidenced", "nomination_scope_evidenced", "nomination_term_evidenced", "withdrawal_rule_evidenced", "nomination_display_rule_evidenced", "nomination_recording_evidenced"]:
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
			for fld in ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording", "persistence", "unknown_nomination", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_event_reports", "nomination_recording")["reachable"]: fails.append("recording impossible combat")
	if Owner.row("stock_and_status_reports", "nomination_recording")["reachable"]: fails.append("recording impossible stock")
	if Owner.row("report_export_entries", "nomination_term")["reachable"]: fails.append("term impossible export")
	if Owner.row("announcement_and_report_lists", "nominator")["reachable"] != true: fails.append("lists nominator reachable")
	if Owner.row("announcement_and_report_lists", "nominated_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "nominator")["behaviour"]: fails.append("subject distinct from nominator")
	if Owner.row("announcement_and_report_lists", "nominator")["behaviour"] == Owner.row("announcement_and_report_lists", "nominee")["behaviour"]: fails.append("nominator distinct from nominee")
	if Owner.row("announcement_and_report_lists", "nomination_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "nominated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "nominated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "nominated")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean nomination")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_83_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-180-01-F18-13-83-nomination"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
