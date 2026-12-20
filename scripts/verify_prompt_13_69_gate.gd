extends SceneTree
## Prompt 13.69 gate PASS PARTIAL VERIFY-166-01-F18-13-69-appeal
const Owner = preload("res://scripts/report_appeal_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["appealed_subject_evidenced", "appellant_evidenced", "reviewer_evidenced", "appeal_kind_evidenced", "appeal_grounds_evidenced", "review_method_evidenced", "stay_or_suspension_rule_evidenced", "appeal_outcome_evidenced", "appeal_display_rule_evidenced", "appeal_recording_evidenced"]:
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
			for fld in ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording", "persistence", "unknown_appeal", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_conversation_reports", "stay_or_suspension_rule")["reachable"]: fails.append("stay impossible combat/conversation")
	if Owner.row("report_detail_entries", "appeal_kind")["reachable"]: fails.append("kind impossible detail")
	if Owner.row("report_archive_entries", "appeal_outcome")["reachable"]: fails.append("outcome impossible archive")
	if Owner.row("announcement_and_report_lists", "appellant")["reachable"] != true: fails.append("lists appellant reachable")
	if Owner.row("announcement_and_report_lists", "appealed_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "appellant")["behaviour"]: fails.append("subject distinct from appellant")
	if Owner.row("announcement_and_report_lists", "appeal_grounds")["behaviour"] == Owner.row("announcement_and_report_lists", "review_method")["behaviour"]: fails.append("grounds distinct from review")
	if Owner.row("announcement_and_report_lists", "appeal_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "appealed_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "appealed_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean appeal")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_69_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-166-01-F18-13-69-appeal"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
