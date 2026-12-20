extends SceneTree
## Prompt 13.79 gate PASS PARTIAL VERIFY-176-01-F18-13-79-waiver
const Owner = preload("res://scripts/report_waiver_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["waived_subject_evidenced", "waiving_party_evidenced", "waiver_trigger_evidenced", "waiver_scope_evidenced", "waiver_duration_evidenced", "reinstatement_rule_evidenced", "waiver_consequence_evidenced", "waiver_display_rule_evidenced", "waiver_recording_evidenced"]:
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
			for fld in ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording", "persistence", "unknown_waiver", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_report_entries", "waiver_duration")["reachable"]: fails.append("duration impossible combat")
	if Owner.row("hunting_entries", "waiver_recording")["reachable"]: fails.append("recording impossible hunting")
	if Owner.row("report_detail_panels", "waiver_recording")["reachable"]: fails.append("recording impossible detail")
	if Owner.row("report_lists", "waiving_party")["reachable"] != true: fails.append("lists waiving party reachable")
	if Owner.row("report_lists", "waived_subject")["behaviour"] == Owner.row("report_lists", "waiving_party")["behaviour"]: fails.append("subject distinct from party")
	if Owner.row("report_lists", "waiver_trigger")["behaviour"] == Owner.row("report_lists", "waiver_duration")["behaviour"]: fails.append("trigger distinct from duration")
	if Owner.row("report_lists", "waiver_display_rule")["behaviour"] == Owner.row("report_lists", "waived_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "waived_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "waived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean waiver")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_79_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-176-01-F18-13-79-waiver"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
