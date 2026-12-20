extends SceneTree
## Prompt 13.84 gate PASS PARTIAL VERIFY-181-01-F18-13-84-summons
const Owner = preload("res://scripts/report_summons_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["summoned_subject_evidenced", "summoner_evidenced", "summoned_party_evidenced", "summons_beneficiary_evidenced", "summons_trigger_evidenced", "summons_scope_evidenced", "summons_deadline_evidenced", "excuse_rule_evidenced", "summons_display_rule_evidenced", "summons_recording_evidenced"]:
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
			for fld in ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording", "persistence", "unknown_summons", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 50 or reachable != 47 or Owner.census()["rows"] != 50 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("job_cancellation_lists", "summons_recording")["reachable"]: fails.append("recording impossible cancellation")
	if Owner.row("unit_and_item_reports", "summons_recording")["reachable"]: fails.append("recording impossible unit")
	if Owner.row("message_and_alert_displays", "summons_deadline")["reachable"]: fails.append("deadline impossible alert")
	if Owner.row("announcement_and_combat_reports", "summoner")["reachable"] != true: fails.append("combat summoner reachable")
	if Owner.row("announcement_and_combat_reports", "summoned_subject")["behaviour"] == Owner.row("announcement_and_combat_reports", "summoner")["behaviour"]: fails.append("subject distinct from summoner")
	if Owner.row("announcement_and_combat_reports", "summoner")["behaviour"] == Owner.row("announcement_and_combat_reports", "summoned_party")["behaviour"]: fails.append("summoner distinct from party")
	if Owner.row("announcement_and_combat_reports", "summons_display_rule")["behaviour"] == Owner.row("announcement_and_combat_reports", "summoned_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "summoned_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_combat_reports", "summoned")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean summons")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_84_gate PASS PARTIAL census rows 50 reachable 47 VERIFY-181-01-F18-13-84-summons"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
