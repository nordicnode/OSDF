extends SceneTree
## Prompt 13.68 gate PASS PARTIAL VERIFY-165-01-F18-13-68-inheritance
const Owner = preload("res://scripts/report_inheritance_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["inherited_subject_evidenced", "predecessor_evidenced", "successor_evidenced", "inheritance_kind_evidenced", "succession_trigger_evidenced", "share_or_division_rule_evidenced", "contest_handling_evidenced", "succession_display_rule_evidenced", "succession_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "cancel_job_announcement_evidenced", "fort_position_succession_announcement_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording", "persistence", "unknown_inheritance", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_categories_and_filters", "contest_handling")["reachable"]: fails.append("contest impossible categories")
	if Owner.row("read_and_unread_report_entries", "inheritance_kind")["reachable"]: fails.append("kind impossible read/unread")
	if Owner.row("exported_report_entries", "share_or_division_rule")["reachable"]: fails.append("share impossible exported")
	if Owner.row("announcement_and_report_lists", "successor")["reachable"] != true: fails.append("lists successor reachable")
	if Owner.row("announcement_and_report_lists", "inherited_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "successor")["behaviour"]: fails.append("subject distinct from successor")
	if Owner.row("announcement_and_report_lists", "succession_trigger")["behaviour"] == Owner.row("announcement_and_report_lists", "contest_handling")["behaviour"]: fails.append("trigger distinct from contest")
	if Owner.row("announcement_and_report_lists", "succession_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "inherited_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "inherited_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean inheritance")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_68_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-165-01-F18-13-68-inheritance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
