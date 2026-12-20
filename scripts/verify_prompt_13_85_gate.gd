extends SceneTree
## Prompt 13.85 gate PASS PARTIAL VERIFY-182-01-F18-13-85-adjournment
const Owner = preload("res://scripts/report_adjournment_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["adjourned_subject_evidenced", "adjourner_evidenced", "adjournment_beneficiary_evidenced", "adjournment_trigger_evidenced", "adjournment_scope_evidenced", "resumption_condition_evidenced", "adjournment_duration_evidenced", "adjournment_display_rule_evidenced", "adjournment_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "election_results_announcement_evidenced", "petition_ignored_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording", "persistence", "unknown_adjournment", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_filters_and_pauses", "adjournment_recording")["reachable"]: fails.append("recording impossible filters")
	if Owner.row("unit_and_place_report_links", "adjournment_recording")["reachable"]: fails.append("recording impossible links")
	if Owner.row("report_totals_by_category", "adjournment_duration")["reachable"]: fails.append("duration impossible totals")
	if Owner.row("announcement_and_report_lists", "adjourner")["reachable"] != true: fails.append("lists adjourner reachable")
	if Owner.row("announcement_and_report_lists", "adjourned_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "adjourner")["behaviour"]: fails.append("subject distinct from adjourner")
	if Owner.row("announcement_and_report_lists", "adjourner")["behaviour"] == Owner.row("announcement_and_report_lists", "adjournment_beneficiary")["behaviour"]: fails.append("adjourner distinct from beneficiary")
	if Owner.row("announcement_and_report_lists", "adjournment_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "adjourned_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "adjourned_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "adjourned")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean adjournment")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_85_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-182-01-F18-13-85-adjournment"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
