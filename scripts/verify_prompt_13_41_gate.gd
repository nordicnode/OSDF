extends SceneTree
## Prompt 13.41 gate PASS PARTIAL VERIFY-138-01-F18-13-41-identity
const Owner = preload("res://scripts/report_identity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["identity_bearer_evidenced", "identifying_marks_evidenced", "continuity_through_change_evidenced", "duplicates_copies_evidenced", "mistaken_identity_evidenced", "recognition_evidenced", "identity_loss_transfer_evidenced", "identity_recording_evidenced"]:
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
			for fld in ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 32 or reachable != 29 or Owner.census()["rows"] != 32 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_announcement_issuance", "identity_loss_transfer")["reachable"]: fails.append("impossible combination")
	if Owner.row("announcement_settings", "identity_loss_transfer")["reachable"]: fails.append("settings loss impossible")
	if Owner.row("announcement_settings", "mistaken_identity")["reachable"]: fails.append("settings mistaken impossible")
	if Owner.row("report_dismissal_retention", "identity_loss_transfer")["reachable"] != true: fails.append("dismissal loss reachable")
	if Owner.row("report_dismissal_retention", "duplicates_copies")["behaviour"] == Owner.row("report_dismissal_retention", "identity_bearer")["behaviour"]: fails.append("duplicate distinct from same")
	if Owner.row("report_dismissal_retention", "mistaken_identity")["behaviour"] == Owner.row("report_dismissal_retention", "recognition")["behaviour"]: fails.append("mistaken distinct from recognised")
	if Owner.row("siege_list", "identity_bearer")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_dismissal_retention", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean identity")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_41_gate PASS PARTIAL census rows 32 reachable 29 VERIFY-138-01-F18-13-41-identity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
