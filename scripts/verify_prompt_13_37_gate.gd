extends SceneTree
## Prompt 13.37 gate PASS PARTIAL VERIFY-134-01-F18-13-37-risk
const Owner = preload("res://scripts/report_risk_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["hazard_source_evidenced", "exposed_party_asset_evidenced", "exposure_window_pathway_evidenced", "probability_likelihood_basis_evidenced", "severity_consequence_evidenced", "detectability_warning_evidenced", "mitigation_prevention_evidenced", "residual_risk_evidenced", "risk_acceptance_tolerance_evidenced", "transfer_sharing_evidenced", "realised_harm_recording_evidenced"]:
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
			for fld in ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "risk_acceptance_tolerance", "transfer_sharing", "realised_harm_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 44 or reachable != 41 or Owner.census()["rows"] != 44 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_reports", "transfer_sharing")["reachable"]: fails.append("impossible combination")
	if Owner.row("job_cancellation_reports", "risk_acceptance_tolerance")["reachable"]: fails.append("cancellation acceptance impossible")
	if Owner.row("report_display_zoom", "realised_harm_recording")["reachable"]: fails.append("zoom realised impossible")
	if Owner.row("announcements", "transfer_sharing")["reachable"] != true: fails.append("announcement transfer reachable")
	if Owner.row("announcements", "mitigation_prevention")["behaviour"] == Owner.row("announcements", "residual_risk")["behaviour"]: fails.append("mitigation distinct from residual")
	if Owner.row("siege_list", "hazard_source")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean risk")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_37_gate PASS PARTIAL census rows 44 reachable 41 VERIFY-134-01-F18-13-37-risk"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
