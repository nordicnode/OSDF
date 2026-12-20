extends SceneTree
## Prompt 13.51 gate PASS PARTIAL VERIFY-148-01-F18-13-51-synchronisation
const Owner = preload("res://scripts/report_synchronisation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["coordinating_subjects_evidenced", "synchronisation_kind_evidenced", "rendezvous_phase_point_evidenced", "readiness_condition_evidenced", "wait_hold_rule_evidenced", "release_trigger_evidenced", "skew_tolerance_window_evidenced", "late_early_missing_handling_evidenced", "synchronisation_recording_evidenced"]:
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
			for fld in ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording", "persistence", "unknown_synchronisation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filtering", "skew_tolerance_window")["reachable"]: fails.append("skew impossible report_filtering")
	if Owner.row("dwarf_thought_and_memory_entries", "release_trigger")["reachable"]: fails.append("release impossible dwarf_thought_and_memory_entries")
	if Owner.row("historical_event_recording", "wait_hold_rule")["reachable"]: fails.append("wait impossible historical_event_recording")
	if Owner.row("combat_and_announcement_reports", "release_trigger")["reachable"] != true: fails.append("combat release reachable")
	if Owner.row("combat_and_announcement_reports", "coordinating_subjects")["behaviour"] == Owner.row("combat_and_announcement_reports", "synchronisation_kind")["behaviour"]: fails.append("subjects distinct from kind")
	if Owner.row("combat_and_announcement_reports", "wait_hold_rule")["behaviour"] == Owner.row("combat_and_announcement_reports", "release_trigger")["behaviour"]: fails.append("wait distinct from release")
	if Owner.row("combat_and_announcement_reports", "skew_tolerance_window")["behaviour"] == Owner.row("combat_and_announcement_reports", "coordinating_subjects")["behaviour"]: fails.append("skew distinct from subjects")
	if Owner.row("siege_list", "coordinating_subjects")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_and_announcement_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean synchronisation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_51_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-148-01-F18-13-51-synchronisation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
