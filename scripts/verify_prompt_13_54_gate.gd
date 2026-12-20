extends SceneTree
## Prompt 13.54 gate PASS PARTIAL VERIFY-151-01-F18-13-54-aggregation
const Owner = preload("res://scripts/report_aggregation_composition_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["aggregated_subject_evidenced", "member_set_evidenced", "aggregation_kind_evidenced", "grouping_key_evidenced", "inclusion_rule_evidenced", "weighting_evidenced", "empty_group_handling_evidenced", "overflow_and_rounding_handling_evidenced", "disaggregation_rule_evidenced", "aggregation_recording_evidenced"]:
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
			for fld in ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording", "persistence", "unknown_aggregation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("repeated_report_collapsing", "empty_group_handling")["reachable"]: fails.append("empty-group impossible repeated_report_collapsing")
	if Owner.row("dated_event_groupings", "weighting")["reachable"]: fails.append("weighting impossible dated_event_groupings")
	if Owner.row("search_results", "disaggregation_rule")["reachable"]: fails.append("disaggregation impossible search_results")
	if Owner.row("announcement_combat_and_job_report_listings", "grouping_key")["reachable"] != true: fails.append("listings grouping key reachable")
	if Owner.row("announcement_combat_and_job_report_listings", "aggregated_subject")["behaviour"] == Owner.row("announcement_combat_and_job_report_listings", "aggregation_kind")["behaviour"]: fails.append("subject distinct from kind")
	if Owner.row("announcement_combat_and_job_report_listings", "empty_group_handling")["behaviour"] == Owner.row("announcement_combat_and_job_report_listings", "overflow_and_rounding_handling")["behaviour"]: fails.append("empty-group distinct from overflow")
	if Owner.row("announcement_combat_and_job_report_listings", "weighting")["behaviour"] == Owner.row("announcement_combat_and_job_report_listings", "aggregated_subject")["behaviour"]: fails.append("weighting distinct from subject")
	if Owner.row("siege_list", "aggregated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_combat_and_job_report_listings", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean aggregation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_54_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-151-01-F18-13-54-aggregation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
