extends SceneTree
## Prompt 13.60 gate PASS PARTIAL VERIFY-157-01-F18-13-60-signalling
const Owner = preload("res://scripts/report_signalling_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["signalled_subject_evidenced", "sender_evidenced", "channel_medium_evidenced", "signal_encoding_evidenced", "intended_receiver_evidenced", "reception_rule_evidenced", "distortion_loss_handling_evidenced", "acknowledgement_rule_evidenced", "signal_display_rule_evidenced", "signal_recording_evidenced"]:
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
			for fld in ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording", "persistence", "unknown_signal", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("unread_and_read_report_states", "distortion_loss_handling")["reachable"]: fails.append("distortion impossible unread/read")
	if Owner.row("report_dismissal", "signal_encoding")["reachable"]: fails.append("encoding impossible dismissal")
	if Owner.row("report_dismissal", "acknowledgement_rule")["reachable"]: fails.append("acknowledgement impossible dismissal")
	if Owner.row("announcement_reports", "sender")["reachable"] != true: fails.append("announcement sender reachable")
	if Owner.row("announcement_reports", "signalled_subject")["behaviour"] == Owner.row("announcement_reports", "channel_medium")["behaviour"]: fails.append("subject distinct from channel")
	if Owner.row("announcement_reports", "distortion_loss_handling")["behaviour"] == Owner.row("announcement_reports", "acknowledgement_rule")["behaviour"]: fails.append("distortion distinct from acknowledgement")
	if Owner.row("announcement_reports", "signal_display_rule")["behaviour"] == Owner.row("announcement_reports", "signalled_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "signalled_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean signalling")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_60_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-157-01-F18-13-60-signalling"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
