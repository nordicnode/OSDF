extends SceneTree
## Prompt 13.52 gate PASS PARTIAL VERIFY-149-01-F18-13-52-contention
const Owner = preload("res://scripts/report_contention_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["contending_subjects_evidenced", "contested_resource_or_claim_evidenced", "contention_kind_evidenced", "claim_strength_or_priority_evidenced", "arbitration_rule_evidenced", "winner_loser_outcome_evidenced", "queueing_and_fairness_rule_evidenced", "starvation_or_deadlock_handling_evidenced", "contention_recording_evidenced"]:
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
			for fld in ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_and_fairness_rule", "starvation_or_deadlock_handling", "contention_recording", "persistence", "unknown_contention", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("report_zoom_and_follow", "queueing_and_fairness_rule")["reachable"]: fails.append("queueing impossible report_zoom_and_follow")
	if Owner.row("report_dismissal_and_clearing", "claim_strength_or_priority")["reachable"]: fails.append("claim impossible report_dismissal_and_clearing")
	if Owner.row("report_list_display", "arbitration_rule")["reachable"]: fails.append("arbitration impossible report_list_display")
	if Owner.row("combat_report_creation", "arbitration_rule")["reachable"] != true: fails.append("combat arbitration reachable")
	if Owner.row("combat_report_creation", "contending_subjects")["behaviour"] == Owner.row("combat_report_creation", "contention_kind")["behaviour"]: fails.append("subjects distinct from kind")
	if Owner.row("combat_report_creation", "queueing_and_fairness_rule")["behaviour"] == Owner.row("combat_report_creation", "starvation_or_deadlock_handling")["behaviour"]: fails.append("queueing distinct from starvation")
	if Owner.row("combat_report_creation", "winner_loser_outcome")["behaviour"] == Owner.row("combat_report_creation", "contending_subjects")["behaviour"]: fails.append("outcome distinct from subjects")
	if Owner.row("siege_list", "contending_subjects")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_report_creation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean contention")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_52_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-149-01-F18-13-52-contention"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
