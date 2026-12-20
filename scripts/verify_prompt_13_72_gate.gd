extends SceneTree
## Prompt 13.72 gate PASS PARTIAL VERIFY-169-01-F18-13-72-reward
const Owner = preload("res://scripts/report_reward_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["rewarded_subject_evidenced", "rewarding_authority_evidenced", "reward_trigger_evidenced", "reward_kind_evidenced", "amount_or_value_evidenced", "reward_timing_evidenced", "forfeiture_rule_evidenced", "reward_display_rule_evidenced", "reward_recording_evidenced"]:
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
			for fld in ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording", "persistence", "unknown_reward", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 36 or reachable != 33 or Owner.census()["rows"] != 36 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_hunting_sparring_report_lists", "forfeiture_rule")["reachable"]: fails.append("forfeiture impossible combat")
	if Owner.row("report_detail_and_zoom_entries", "reward_kind")["reachable"]: fails.append("kind impossible detail")
	if Owner.row("report_filters_and_categories", "reward_recording")["reachable"]: fails.append("recording impossible filters")
	if Owner.row("report_and_announcement_entries", "rewarding_authority")["reachable"] != true: fails.append("entries authority reachable")
	if Owner.row("report_and_announcement_entries", "rewarded_subject")["behaviour"] == Owner.row("report_and_announcement_entries", "rewarding_authority")["behaviour"]: fails.append("subject distinct from authority")
	if Owner.row("report_and_announcement_entries", "reward_trigger")["behaviour"] == Owner.row("report_and_announcement_entries", "amount_or_value")["behaviour"]: fails.append("trigger distinct from amount")
	if Owner.row("report_and_announcement_entries", "reward_display_rule")["behaviour"] == Owner.row("report_and_announcement_entries", "rewarded_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "rewarded_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_and_announcement_entries", "prized")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean reward")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_72_gate PASS PARTIAL census rows 36 reachable 33 VERIFY-169-01-F18-13-72-reward"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
