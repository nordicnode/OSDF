extends SceneTree
## Prompt 13.55 gate PASS PARTIAL VERIFY-152-01-F18-13-55-partitioning
const Owner = preload("res://scripts/report_partitioning_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["partitioned_subject_evidenced", "partition_set_evidenced", "partition_kind_evidenced", "boundary_rule_evidenced", "segment_assignment_rule_evidenced", "remainder_segment_handling_evidenced", "merge_rule_evidenced", "split_trigger_evidenced", "partition_recording_evidenced"]:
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
			for fld in ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording", "persistence", "unknown_partitioning", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_categories", "merge_rule")["reachable"]: fails.append("merge impossible announcement_categories")
	if Owner.row("unread_and_read_segments", "split_trigger")["reachable"]: fails.append("split impossible unread_and_read_segments")
	if Owner.row("unread_and_read_segments", "merge_rule")["reachable"]: fails.append("merge impossible unread_and_read_segments")
	if Owner.row("report_lists", "boundary_rule")["reachable"] != true: fails.append("report lists boundary reachable")
	if Owner.row("report_lists", "partitioned_subject")["behaviour"] == Owner.row("report_lists", "partition_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("report_lists", "remainder_segment_handling")["behaviour"] == Owner.row("report_lists", "merge_rule")["behaviour"]: fails.append("remainder distinct from merge")
	if Owner.row("report_lists", "split_trigger")["behaviour"] == Owner.row("report_lists", "partitioned_subject")["behaviour"]: fails.append("split distinct from subject")
	if Owner.row("siege_list", "partitioned_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean partitioning")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_55_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-152-01-F18-13-55-partitioning"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
