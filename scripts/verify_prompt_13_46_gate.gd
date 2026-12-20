extends SceneTree
## Prompt 13.46 gate PASS PARTIAL VERIFY-143-01-F18-13-46-granularity
const Owner = preload("res://scripts/report_granularity_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["granular_subject_evidenced", "granularity_level_evidenced", "unit_of_account_evidenced", "quantisation_rounding_evidenced", "aggregation_threshold_evidenced", "promotion_demotion_evidenced", "detail_loss_evidenced", "detail_invention_evidenced", "cross_scale_consistency_evidenced", "granularity_recording_evidenced"]:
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
			for fld in ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording", "persistence", "unknown_granularity", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 60 or reachable != 57 or Owner.census()["rows"] != 60 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_and_report_lists", "detail_invention_on_refinement")["reachable"]: fails.append("invention impossible announcement_and_report_lists")
	if Owner.row("report_filtering_and_scrolling", "detail_invention_on_refinement")["reachable"]: fails.append("invention impossible report_filtering_and_scrolling")
	if Owner.row("report_export", "detail_promotion_demotion_trigger")["reachable"]: fails.append("promotion impossible report_export")
	if Owner.row("historical_event_summaries", "aggregation_threshold")["reachable"] != true: fails.append("historical threshold reachable")
	if Owner.row("combat_and_sparring_reports", "quantisation_rounding_rule")["behaviour"] == Owner.row("combat_and_sparring_reports", "aggregation_threshold")["behaviour"]: fails.append("quantisation distinct from threshold")
	if Owner.row("combat_and_sparring_reports", "detail_loss_on_coarsening")["behaviour"] == Owner.row("combat_and_sparring_reports", "detail_invention_on_refinement")["behaviour"]: fails.append("loss distinct from invention")
	if Owner.row("siege_list", "granular_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean granularity")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_46_gate PASS PARTIAL census rows 60 reachable 57 VERIFY-143-01-F18-13-46-granularity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
