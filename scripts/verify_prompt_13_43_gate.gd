extends SceneTree
## Prompt 13.43 gate PASS PARTIAL VERIFY-140-01-F18-13-43-dependency
const Owner = preload("res://scripts/report_dependency_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["dependent_subject_evidenced", "prerequisite_requirement_evidenced", "dependency_kind_evidenced", "satisfaction_state_evidenced", "blocking_waiting_evidenced", "unblocking_trigger_evidenced", "cascade_on_prerequisite_loss_evidenced", "dependency_cycle_evidenced", "waiver_substitution_evidenced", "dependency_recording_evidenced"]:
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
			for fld in ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording", "persistence", "unknown_dependency", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_creation", "dependency_cycle")["reachable"]: fails.append("cycle impossible report_creation")
	if Owner.row("announcement_and_display", "dependency_cycle")["reachable"]: fails.append("cycle impossible announcement_and_display")
	if Owner.row("report_reading_acknowledgement", "dependency_cycle")["reachable"]: fails.append("cycle impossible report_reading_acknowledgement")
	if Owner.row("legends_history_dependents", "dependency_cycle")["reachable"] != true: fails.append("legends cycle reachable")
	if Owner.row("report_creation", "satisfaction_state")["behaviour"] == Owner.row("report_creation", "waiver_substitution")["behaviour"]: fails.append("satisfied distinct from waived")
	if Owner.row("report_creation", "blocking_waiting")["behaviour"] == Owner.row("report_creation", "unblocking_trigger")["behaviour"]: fails.append("blocking distinct from unblocking")
	if Owner.row("siege_list", "dependent_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_creation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean dependency")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_43_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-140-01-F18-13-43-dependency"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
