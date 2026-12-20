extends SceneTree
## Prompt 13.77 gate PASS PARTIAL VERIFY-174-01-F18-13-77-delegation
const Owner = preload("res://scripts/report_delegation_proxy_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["delegated_subject_evidenced", "delegator_evidenced", "delegate_evidenced", "delegation_trigger_evidenced", "delegation_scope_evidenced", "delegation_duration_evidenced", "revocation_rule_evidenced", "delegation_display_rule_evidenced", "delegation_recording_evidenced"]:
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
			for fld in ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording", "persistence", "unknown_delegation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("unit_and_item_reports", "delegation_duration")["reachable"]: fails.append("duration impossible unit/item")
	if Owner.row("report_categories_and_filters", "delegate")["reachable"]: fails.append("delegate impossible categories")
	if Owner.row("zoom_and_follow_entries", "delegation_recording")["reachable"]: fails.append("recording impossible zoom")
	if Owner.row("announcement_and_report_lists", "delegate")["reachable"] != true: fails.append("lists delegate reachable")
	if Owner.row("announcement_and_report_lists", "delegated_subject")["behaviour"] == Owner.row("announcement_and_report_lists", "delegator")["behaviour"]: fails.append("subject distinct from delegator")
	if Owner.row("announcement_and_report_lists", "delegation_trigger")["behaviour"] == Owner.row("announcement_and_report_lists", "delegation_duration")["behaviour"]: fails.append("trigger distinct from duration")
	if Owner.row("announcement_and_report_lists", "delegation_display_rule")["behaviour"] == Owner.row("announcement_and_report_lists", "delegated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "delegated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_lists", "proxied")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean delegation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_77_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-174-01-F18-13-77-delegation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
