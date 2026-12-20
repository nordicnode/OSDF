extends SceneTree
## Prompt 13.65 gate PASS PARTIAL VERIFY-162-01-F18-13-65-substitution
const Owner = preload("res://scripts/report_substitution_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["substituted_subject_evidenced", "substitution_source_evidenced", "substitution_kind_evidenced", "eligibility_condition_evidenced", "equivalence_basis_evidenced", "loss_or_penalty_rule_evidenced", "reversion_trigger_evidenced", "substitution_display_rule_evidenced", "substitution_recording_evidenced"]:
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
			for fld in ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording", "persistence", "unknown_substitution", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("production_and_mandate_reports", "loss_or_penalty_rule")["reachable"]: fails.append("loss impossible production/mandate")
	if Owner.row("alert_and_warning_entries", "equivalence_basis")["reachable"]: fails.append("equivalence impossible alert/warning")
	if Owner.row("history_and_chronicle_entries", "reversion_trigger")["reachable"]: fails.append("reversion impossible history/chronicle")
	if Owner.row("announcement_and_report_entries", "substitution_source")["reachable"] != true: fails.append("announcement source reachable")
	if Owner.row("announcement_and_report_entries", "substituted_subject")["behaviour"] == Owner.row("announcement_and_report_entries", "substitution_source")["behaviour"]: fails.append("subject distinct from source")
	if Owner.row("announcement_and_report_entries", "reversion_trigger")["behaviour"] == Owner.row("announcement_and_report_entries", "loss_or_penalty_rule")["behaviour"]: fails.append("reversion distinct from loss")
	if Owner.row("announcement_and_report_entries", "substitution_display_rule")["behaviour"] == Owner.row("announcement_and_report_entries", "substituted_subject")["behaviour"]: fails.append("display distinct from subject")
	if Owner.row("siege_list", "substituted_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_and_report_entries", "excepted")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean substitution")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_65_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-162-01-F18-13-65-substitution"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
