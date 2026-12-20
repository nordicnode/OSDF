extends SceneTree
## Prompt 13.73 gate PASS PARTIAL VERIFY-170-01-F18-13-73-reciprocity
const Owner = preload("res://scripts/report_reciprocity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["reciprocated_subject_evidenced", "counterpart_evidenced", "reciprocal_trigger_evidenced", "return_kind_evidenced", "return_amount_or_value_evidenced", "return_timing_evidenced", "imbalance_tolerance_evidenced", "reciprocity_display_rule_evidenced", "reciprocity_recording_evidenced"]:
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
			for fld in ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording", "persistence", "unknown_reciprocity", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_and_hunting_report_rows", "imbalance_tolerance")["reachable"]: fails.append("tolerance impossible combat")
	if Owner.row("report_detail_and_zoom_views", "return_kind")["reachable"]: fails.append("kind impossible detail")
	if Owner.row("report_filtering_rows", "reciprocity_recording")["reachable"]: fails.append("recording impossible filtering")
	if Owner.row("announcement_and_report_lists", "counterpart")["reachable"] != true: fails.append("lists counterpart reachable")
	if Owner.row("announcement_and_report_lists", "reciprocated_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "counterpart")["behaviour"]: fails.append("subject distinct from counterpart")
	if Owner.row("announcement_and_report_lists", "reciprocal_trigger")["behaviour"] == Owner.row("announcement_and_report_lists", "return_amount_or_value")["behaviour"]: fails.append("trigger distinct from amount")
	if Owner.row("announcement_and_report_lists", "reciprocity_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "reciprocated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "reciprocated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "mutualised")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean reciprocity")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_73_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-170-01-F18-13-73-reciprocity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
