extends SceneTree
## Prompt 13.63 gate PASS PARTIAL VERIFY-160-01-F18-13-63-escalation
const Owner = preload("res://scripts/report_escalation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["escalated_subject_evidenced", "escalation_source_evidenced", "escalation_kind_evidenced", "trigger_threshold_evidenced", "escalation_step_evidenced", "ceiling_or_cap_evidenced", "de_escalation_trigger_evidenced", "escalation_display_rule_evidenced", "escalation_recording_evidenced"]:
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
			for fld in ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording", "persistence", "unknown_escalation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("unit_and_item_reports", "de_escalation_trigger")["reachable"]: fails.append("de-escalation impossible unit/item")
	if Owner.row("repeat_and_filter_entries", "ceiling_or_cap")["reachable"]: fails.append("ceiling impossible repeat/filter")
	if Owner.row("report_detail_views", "escalation_step")["reachable"]: fails.append("step impossible detail")
	if Owner.row("announcement_and_report_lists", "escalation_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_and_report_lists", "escalated_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "escalation_source")["behaviour"]: fails.append("subject distinct from source")
	if Owner.row("announcement_and_report_lists", "de_escalation_trigger")["behaviour"] == Owner.row("announcement_and_report_lists", "ceiling_or_cap")["behaviour"]: fails.append("de-escalation distinct from ceiling")
	if Owner.row("announcement_and_report_lists", "escalation_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "escalated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "escalated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean escalation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_63_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-160-01-F18-13-63-escalation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
