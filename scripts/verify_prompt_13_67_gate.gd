extends SceneTree
## Prompt 13.67 gate PASS PARTIAL VERIFY-164-01-F18-13-67-attestation
const Owner = preload("res://scripts/report_attestation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["attested_subject_evidenced", "attestor_evidenced", "attestation_kind_evidenced", "evidence_basis_evidenced", "verification_method_evidenced", "attestation_expiry_or_revocation_trigger_evidenced", "dispute_handling_evidenced", "attestation_display_rule_evidenced", "attestation_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording", "persistence", "unknown_attestation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_entries", "dispute_handling")["reachable"]: fails.append("dispute impossible announcement")
	if Owner.row("report_filters", "attestation_expiry_or_revocation_trigger")["reachable"]: fails.append("expiry impossible filters")
	if Owner.row("unread_markers", "attestation_kind")["reachable"]: fails.append("kind impossible unread")
	if Owner.row("report_lists", "attestor")["reachable"] != true: fails.append("report lists attestor reachable")
	if Owner.row("report_lists", "attested_subject")["behaviour"] == Owner.row("report_lists", "attestor")["behaviour"]: fails.append("subject distinct from attestor")
	if Owner.row("report_lists", "attestation_expiry_or_revocation_trigger")["behaviour"] == Owner.row("report_lists", "dispute_handling")["behaviour"]: fails.append("expiry distinct from dispute")
	if Owner.row("report_lists", "attestation_display_rule")["behaviour"] == Owner.row("report_lists", "attested_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "attested_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean attestation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_67_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-164-01-F18-13-67-attestation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
