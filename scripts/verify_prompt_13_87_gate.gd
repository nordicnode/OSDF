extends SceneTree
## Prompt 13.87 gate PASS PARTIAL VERIFY-184-01-F18-13-87-veto
const Owner = preload("res://scripts/report_veto_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["veto_subject_evidenced", "vetoer_evidenced", "veto_beneficiary_evidenced", "veto_trigger_evidenced", "veto_scope_evidenced", "override_rule_evidenced", "veto_duration_evidenced", "veto_display_rule_evidenced", "veto_recording_evidenced"]:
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
			for fld in ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording", "persistence", "unknown_veto", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filter", "veto_recording")["reachable"]: fails.append("recording impossible filter")
	if Owner.row("scroll_position", "veto_recording")["reachable"]: fails.append("recording impossible scroll")
	if Owner.row("report_totals", "veto_duration")["reachable"]: fails.append("duration impossible totals")
	if Owner.row("report_list", "vetoer")["reachable"] != true: fails.append("list vetoer reachable")
	if Owner.row("report_list", "veto_subject")["behaviour"] == Owner.row("report_list", "vetoer")["behaviour"]: fails.append("subject distinct from vetoer")
	if Owner.row("report_list", "vetoer")["behaviour"] == Owner.row("report_list", "veto_beneficiary")["behaviour"]: fails.append("vetoer distinct from beneficiary")
	if Owner.row("report_list", "veto_display_rule")["behaviour"] == Owner.row("report_list", "veto_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "veto_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_list", "vetoed")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean veto")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_87_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-184-01-F18-13-87-veto"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
