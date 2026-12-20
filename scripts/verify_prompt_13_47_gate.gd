extends SceneTree
## Prompt 13.47 gate PASS PARTIAL VERIFY-144-01-F18-13-47-interruption
const Owner = preload("res://scripts/report_interruption_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["interruptible_subject_evidenced", "interruption_source_evidenced", "preemption_priority_evidenced", "suspension_point_evidenced", "saved_state_evidenced", "resumption_trigger_evidenced", "resumption_point_evidenced", "interruption_cost_evidenced", "nested_interruption_evidenced", "interruption_recording_evidenced"]:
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
			for fld in ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording", "persistence", "unknown_interruption", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_generation", "nested_interruption_handling")["reachable"]: fails.append("nesting impossible announcement_generation")
	if Owner.row("report_scrolling", "interruption_cost")["reachable"]: fails.append("cost impossible report_scrolling")
	if Owner.row("report_dismissal", "resumption_point")["reachable"]: fails.append("resumption point impossible report_dismissal")
	if Owner.row("combat_and_sparring_reports", "nested_interruption_handling")["reachable"] != true: fails.append("combat nesting reachable")
	if Owner.row("combat_and_sparring_reports", "interruption_source")["behaviour"] == Owner.row("combat_and_sparring_reports", "preemption_priority")["behaviour"]: fails.append("source distinct from priority")
	if Owner.row("combat_and_sparring_reports", "suspension_point")["behaviour"] == Owner.row("combat_and_sparring_reports", "resumption_point")["behaviour"]: fails.append("suspension distinct from resumption")
	if Owner.row("siege_list", "interruptible_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_generation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean interruption")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_47_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-144-01-F18-13-47-interruption"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
