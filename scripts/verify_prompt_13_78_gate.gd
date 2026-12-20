extends SceneTree
## Prompt 13.78 gate PASS PARTIAL VERIFY-175-01-F18-13-78-ratification
const Owner = preload("res://scripts/report_ratification_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["ratified_subject_evidenced", "ratifier_evidenced", "original_actor_evidenced", "ratification_trigger_evidenced", "ratification_scope_evidenced", "effective_date_evidenced", "refusal_rule_evidenced", "ratification_display_rule_evidenced", "ratification_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "petition_ignored_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording", "persistence", "unknown_ratification", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_report_entries", "effective_date")["reachable"]: fails.append("effective date impossible combat")
	if Owner.row("hunting_entries", "original_actor")["reachable"]: fails.append("original actor impossible hunting")
	if Owner.row("report_detail_panels", "ratification_recording")["reachable"]: fails.append("recording impossible detail")
	if Owner.row("report_lists", "ratifier")["reachable"] != true: fails.append("lists ratifier reachable")
	if Owner.row("report_lists", "ratified_subject")["behaviour"] == Owner.row("report_lists", "ratifier")["behaviour"]: fails.append("subject distinct from ratifier")
	if Owner.row("report_lists", "ratification_trigger")["behaviour"] == Owner.row("report_lists", "effective_date")["behaviour"]: fails.append("trigger distinct from effective date")
	if Owner.row("report_lists", "ratification_display_rule")["behaviour"] == Owner.row("report_lists", "ratified_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "ratified_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "confirmed")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean ratification")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_78_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-175-01-F18-13-78-ratification"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
