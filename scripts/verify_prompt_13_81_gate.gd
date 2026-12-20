extends SceneTree
## Prompt 13.81 gate PASS PARTIAL VERIFY-178-01-F18-13-81-attestation
const Owner = preload("res://scripts/report_attestation_certification_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["attested_subject_evidenced", "attester_evidenced", "attestation_beneficiary_evidenced", "attestation_trigger_evidenced", "attestation_scope_evidenced", "attestation_validity_period_evidenced", "revocation_rule_evidenced", "attestation_display_rule_evidenced", "attestation_recording_evidenced"]:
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
			for fld in ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording", "persistence", "unknown_attestation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_reports", "attestation_validity_period")["reachable"]: fails.append("validity impossible combat")
	if Owner.row("dated_entries", "attestation_recording")["reachable"]: fails.append("recording impossible dated")
	if Owner.row("report_filters", "attestation_recording")["reachable"]: fails.append("recording impossible filters")
	if Owner.row("report_entries", "attester")["reachable"] != true: fails.append("entries attester reachable")
	if Owner.row("report_entries", "attested_subject")["behaviour"] == Owner.row("report_entries", "attester")["behaviour"]: fails.append("subject distinct from attester")
	if Owner.row("report_entries", "attester")["behaviour"] == Owner.row("report_entries", "attestation_beneficiary")["behaviour"]: fails.append("attester distinct from beneficiary")
	if Owner.row("report_entries", "attestation_display_rule")["behaviour"] == Owner.row("report_entries", "attested_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "attested_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_entries", "attested")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean attestation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_81_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-178-01-F18-13-81-attestation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
