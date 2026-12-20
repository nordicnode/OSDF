extends SceneTree
## Prompt 13.40 gate PASS PARTIAL VERIFY-137-01-F18-13-40-reversibility
const Owner = preload("res://scripts/report_reversibility_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["reversible_subject_action_evidenced", "reversal_mode_evidenced", "point_of_no_return_evidenced", "reversal_window_deadline_evidenced", "who_may_reverse_evidenced", "exact_vs_approximate_restoration_evidenced", "side_effects_retained_undone_evidenced", "partial_reversal_evidenced", "reversal_of_reversal_evidenced", "reversal_recording_evidenced"]:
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
			for fld in ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_vs_approximate_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 40 or reachable != 37 or Owner.census()["rows"] != 40 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_announcement_issuance", "partial_reversal")["reachable"]: fails.append("impossible combination")
	if Owner.row("announcement_settings", "partial_reversal")["reachable"]: fails.append("settings partial impossible")
	if Owner.row("report_truncation_expiry", "reversal_window_deadline")["reachable"]: fails.append("expiry window impossible")
	if Owner.row("report_dismissal_retention", "reversal_window_deadline")["reachable"] != true: fails.append("dismissal window reachable")
	if Owner.row("report_dismissal_retention", "reversal_mode")["behaviour"] == Owner.row("report_dismissal_retention", "exact_vs_approximate_restoration")["behaviour"]: fails.append("compensated distinct from exactly restored")
	if Owner.row("report_dismissal_retention", "reversal_window_deadline")["behaviour"] == Owner.row("report_dismissal_retention", "point_of_no_return")["behaviour"]: fails.append("expired-window distinct from irreversible")
	if Owner.row("siege_list", "reversal_mode")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_dismissal_retention", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean reversibility")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_40_gate PASS PARTIAL census rows 40 reachable 37 VERIFY-137-01-F18-13-40-reversibility"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
