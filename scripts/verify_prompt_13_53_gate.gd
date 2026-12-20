extends SceneTree
## Prompt 13.53 gate PASS PARTIAL VERIFY-150-01-F18-13-53-allocation
const Owner = preload("res://scripts/report_allocation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["allocated_subject_evidenced", "recipient_pool_evidenced", "allocation_kind_evidenced", "share_or_quota_evidenced", "allocation_rule_evidenced", "reallocation_trigger_evidenced", "unallocated_remainder_handling_evidenced", "over_allocation_handling_evidenced", "allocation_recording_evidenced"]:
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
			for fld in ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording", "persistence", "unknown_allocation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_retention_and_deletion", "reallocation_trigger")["reachable"]: fails.append("trigger impossible report_retention_and_deletion")
	if Owner.row("event_to_report_routing", "unallocated_remainder_handling")["reachable"]: fails.append("remainder impossible event_to_report_routing")
	if Owner.row("report_display_and_dismissal", "share_or_quota")["reachable"]: fails.append("share impossible report_display_and_dismissal")
	if Owner.row("combat_and_announcement_report_creation", "allocation_rule")["reachable"] != true: fails.append("creation rule reachable")
	if Owner.row("combat_and_announcement_report_creation", "allocated_subject")["behaviour"] == Owner.row("combat_and_announcement_report_creation", "allocation_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("combat_and_announcement_report_creation", "unallocated_remainder_handling")["behaviour"] == Owner.row("combat_and_announcement_report_creation", "over_allocation_handling")["behaviour"]: fails.append("remainder distinct from over-allocation")
	if Owner.row("combat_and_announcement_report_creation", "reallocation_trigger")["behaviour"] == Owner.row("combat_and_announcement_report_creation", "allocated_subject")["behaviour"]: fails.append("trigger distinct from subject")
	if Owner.row("siege_list", "allocated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_and_announcement_report_creation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean allocation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_53_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-150-01-F18-13-53-allocation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
