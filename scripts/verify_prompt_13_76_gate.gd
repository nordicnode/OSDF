extends SceneTree
## Prompt 13.76 gate PASS PARTIAL VERIFY-173-01-F18-13-76-guarantee
const Owner = preload("res://scripts/report_guarantee_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["guaranteed_subject_evidenced", "guarantor_evidenced", "guarantee_trigger_evidenced", "guarantee_scope_evidenced", "guarantee_coverage_evidenced", "guarantee_duration_evidenced", "claim_rule_evidenced", "guarantee_display_rule_evidenced", "guarantee_recording_evidenced"]:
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
			for fld in ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording", "persistence", "unknown_guarantee", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("artifact_and_mood_entries", "guarantee_coverage")["reachable"]: fails.append("coverage impossible artifact")
	if Owner.row("timestamp_and_category_rows", "guarantor")["reachable"]: fails.append("guarantor impossible timestamp")
	if Owner.row("unread_and_archived_totals", "guarantee_recording")["reachable"]: fails.append("recording impossible totals")
	if Owner.row("announcement_and_report_listings", "guarantor")["reachable"] != true: fails.append("listings guarantor reachable")
	if Owner.row("announcement_and_report_listings", "guaranteed_subject")["behaviour"] == Owner.row("announcement_and_report_listings", "guarantor")["behaviour"]: fails.append("subject distinct from guarantor")
	if Owner.row("announcement_and_report_listings", "guarantee_trigger")["behaviour"] == Owner.row("announcement_and_report_listings", "guarantee_duration")["behaviour"]: fails.append("trigger distinct from duration")
	if Owner.row("announcement_and_report_listings", "guarantee_display_rule")["behaviour"] == Owner.row("announcement_and_report_listings", "guaranteed_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "guaranteed_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_listings", "warranted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean guarantee")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_76_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-173-01-F18-13-76-guarantee"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
