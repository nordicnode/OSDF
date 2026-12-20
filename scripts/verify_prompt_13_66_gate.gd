extends SceneTree
## Prompt 13.66 gate PASS PARTIAL VERIFY-163-01-F18-13-66-delegation
const Owner = preload("res://scripts/report_delegation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["delegated_subject_evidenced", "delegator_evidenced", "delegate_or_proxy_evidenced", "delegation_kind_evidenced", "scope_of_delegated_power_evidenced", "revocation_trigger_evidenced", "accountability_rule_evidenced", "delegation_display_rule_evidenced", "delegation_recording_evidenced"]:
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
			for fld in ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording", "persistence", "unknown_delegation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_entries", "accountability_rule")["reachable"]: fails.append("accountability impossible announcement")
	if Owner.row("report_filters", "revocation_trigger")["reachable"]: fails.append("revocation impossible filters")
	if Owner.row("unread_markers", "delegation_kind")["reachable"]: fails.append("kind impossible unread")
	if Owner.row("report_lists", "delegator")["reachable"] != true: fails.append("report lists delegator reachable")
	if Owner.row("report_lists", "delegated_subject")["behaviour"] == Owner.row("report_lists", "delegator")["behaviour"]: fails.append("subject distinct from delegator")
	if Owner.row("report_lists", "revocation_trigger")["behaviour"] == Owner.row("report_lists", "accountability_rule")["behaviour"]: fails.append("revocation distinct from accountability")
	if Owner.row("report_lists", "delegation_display_rule")["behaviour"] == Owner.row("report_lists", "delegated_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "delegated_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_lists", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean delegation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_66_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-163-01-F18-13-66-delegation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
