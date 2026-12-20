extends SceneTree
## Prompt 13.74 gate PASS PARTIAL VERIFY-171-01-F18-13-74-consent
const Owner = preload("res://scripts/report_consent_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["consented_subject_evidenced", "consenting_party_evidenced", "consent_trigger_evidenced", "consent_scope_evidenced", "consent_duration_evidenced", "revocation_rule_evidenced", "refusal_consequence_evidenced", "consent_display_rule_evidenced", "consent_recording_evidenced"]:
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
			for fld in ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording", "persistence", "unknown_consent", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 36 or reachable != 33 or Owner.census()["rows"] != 36 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_reports", "refusal_consequence")["reachable"]: fails.append("consequence impossible combat")
	if Owner.row("report_filters_and_detail_panels", "revocation_rule")["reachable"]: fails.append("revocation impossible filters")
	if Owner.row("unread_and_cleared_entries", "consent_recording")["reachable"]: fails.append("recording impossible cleared")
	if Owner.row("announcement_and_report_lists", "consenting_party")["reachable"] != true: fails.append("lists party reachable")
	if Owner.row("announcement_and_report_lists", "consented_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "consenting_party")["behaviour"]: fails.append("subject distinct from party")
	if Owner.row("announcement_and_report_lists", "consent_trigger")["behaviour"] == Owner.row("announcement_and_report_lists", "consent_duration")["behaviour"]: fails.append("trigger distinct from duration")
	if Owner.row("announcement_and_report_lists", "consent_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "consented_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "consented_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "assented")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean consent")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_74_gate PASS PARTIAL census rows 36 reachable 33 VERIFY-171-01-F18-13-74-consent"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
