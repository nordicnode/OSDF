extends SceneTree
## Prompt 13.70 gate PASS PARTIAL VERIFY-167-01-F18-13-70-exemption
const Owner = preload("res://scripts/report_exemption_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exempted_subject_evidenced", "exemption_grantor_evidenced", "exemption_kind_evidenced", "eligibility_condition_evidenced", "exemption_scope_evidenced", "duration_or_expiry_rule_evidenced", "revocation_trigger_evidenced", "exemption_display_rule_evidenced", "exemption_recording_evidenced"]:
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
			for fld in ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording", "persistence", "unknown_exemption", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_reports", "revocation_trigger")["reachable"]: fails.append("revocation impossible combat")
	if Owner.row("job_cancellation_reports", "exemption_kind")["reachable"]: fails.append("kind impossible cancellation")
	if Owner.row("report_filter_states", "exemption_recording")["reachable"]: fails.append("recording impossible filter")
	if Owner.row("announcement_entries", "exemption_grantor")["reachable"] != true: fails.append("entries grantor reachable")
	if Owner.row("announcement_entries", "exempted_subject")["behaviour"] == Owner.row("announcement_entries", "exemption_grantor")["behaviour"]: fails.append("subject distinct from grantor")
	if Owner.row("announcement_entries", "eligibility_condition")["behaviour"] == Owner.row("announcement_entries", "exemption_scope")["behaviour"]: fails.append("eligibility distinct from scope")
	if Owner.row("announcement_entries", "exemption_display_rule")["behaviour"] == Owner.row("announcement_entries", "exempted_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "exempted_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_entries", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean exemption")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_70_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-167-01-F18-13-70-exemption"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
