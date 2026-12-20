extends SceneTree
## Prompt 13.44 gate PASS PARTIAL VERIFY-141-01-F18-13-44-custody
const Owner = preload("res://scripts/report_custody_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["held_subject_evidenced", "holder_custodian_evidenced", "custody_kind_evidenced", "acquisition_mode_evidenced", "transfer_handover_trigger_evidenced", "loss_seizure_theft_evidenced", "contested_claim_resolution_evidenced", "reclaim_return_evidenced", "custody_recording_evidenced"]:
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
			for fld in ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording", "persistence", "unknown_custody", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("new_report", "contested_claim_resolution")["reachable"]: fails.append("contest impossible new_report")
	if Owner.row("new_report", "reclaim_return")["reachable"]: fails.append("reclaim impossible new_report")
	if Owner.row("dismissed_report", "acquisition_mode")["reachable"]: fails.append("acquisition impossible dismissed_report")
	if Owner.row("retained_report_list", "contested_claim_resolution")["reachable"] != true: fails.append("retained contest reachable")
	if Owner.row("unread_report", "custody_kind")["behaviour"] == Owner.row("unread_report", "acquisition_mode")["behaviour"]: fails.append("kind distinct from acquisition")
	if Owner.row("unread_report", "loss_seizure_theft")["behaviour"] == Owner.row("unread_report", "reclaim_return")["behaviour"]: fails.append("loss distinct from reclaim")
	if Owner.row("siege_list", "held_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("new_report", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean custody")
	for i in 7:
		var a := [false, false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5], a[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_44_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-141-01-F18-13-44-custody"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
