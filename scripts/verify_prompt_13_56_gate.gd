extends SceneTree
## Prompt 13.56 gate PASS PARTIAL VERIFY-153-01-F18-13-56-ordering
const Owner = preload("res://scripts/report_ordering_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["ordered_subject_evidenced", "ordering_key_evidenced", "order_kind_evidenced", "comparison_rule_evidenced", "tie_break_rule_evidenced", "insertion_position_rule_evidenced", "reordering_trigger_evidenced", "order_recording_evidenced"]:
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
			for fld in ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording", "persistence", "unknown_ordering", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 40 or reachable != 37 or Owner.census()["rows"] != 40 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("alert_and_cancellation_entries", "reordering_trigger")["reachable"]: fails.append("reorder impossible alert_and_cancellation_entries")
	if Owner.row("timestamped_event_rows", "insertion_position_rule")["reachable"]: fails.append("insertion impossible timestamped_event_rows")
	if Owner.row("timestamped_event_rows", "reordering_trigger")["reachable"]: fails.append("reorder impossible timestamped_event_rows")
	if Owner.row("announcement_and_combat_report_lines", "ordering_key")["reachable"] != true: fails.append("report lines key reachable")
	if Owner.row("announcement_and_combat_report_lines", "ordered_subject")["behaviour"] == Owner.row("announcement_and_combat_report_lines", "order_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("announcement_and_combat_report_lines", "tie_break_rule")["behaviour"] == Owner.row("announcement_and_combat_report_lines", "insertion_position_rule")["behaviour"]: fails.append("tie distinct from insertion")
	if Owner.row("announcement_and_combat_report_lines", "reordering_trigger")["behaviour"] == Owner.row("announcement_and_combat_report_lines", "ordered_subject")["behaviour"]: fails.append("reorder distinct from subject")
	if Owner.row("siege_list", "ordered_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_combat_report_lines", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean ordering")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_56_gate PASS PARTIAL census rows 40 reachable 37 VERIFY-153-01-F18-13-56-ordering"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
