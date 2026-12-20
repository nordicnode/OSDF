extends SceneTree
## Prompt 13.75 gate PASS PARTIAL VERIFY-172-01-F18-13-75-commitment
const Owner = preload("res://scripts/report_commitment_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["committed_subject_evidenced", "committing_party_evidenced", "commitment_trigger_evidenced", "commitment_scope_evidenced", "commitment_duration_evidenced", "release_rule_evidenced", "breach_consequence_evidenced", "commitment_display_rule_evidenced", "commitment_recording_evidenced"]:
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
			for fld in ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording", "persistence", "unknown_commitment", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_entries", "breach_consequence")["reachable"]: fails.append("breach impossible announcement")
	if Owner.row("combat_and_hunting_report_rows", "release_rule")["reachable"]: fails.append("release impossible combat")
	if Owner.row("unread_and_cleared_report_rows", "commitment_recording")["reachable"]: fails.append("recording impossible cleared")
	if Owner.row("report_lists", "committing_party")["reachable"] != true: fails.append("lists party reachable")
	if Owner.row("report_lists", "committed_subject")["behaviour"] == Owner.row("report_lists", "committing_party")["behaviour"]: fails.append("subject distinct from party")
	if Owner.row("report_lists", "commitment_trigger")["behaviour"] == Owner.row("report_lists", "commitment_duration")["behaviour"]: fails.append("trigger distinct from duration")
	if Owner.row("report_lists", "commitment_display_rule")["behaviour"] == Owner.row("report_lists", "committed_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "committed_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "pledged")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean commitment")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_75_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-172-01-F18-13-75-commitment"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
