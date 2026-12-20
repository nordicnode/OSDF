extends SceneTree
## Prompt 13.50 gate PASS PARTIAL VERIFY-147-01-F18-13-50-redundancy
const Owner = preload("res://scripts/report_redundancy_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["primary_subject_evidenced", "backup_substitute_subject_evidenced", "redundancy_kind_evidenced", "equivalence_requirement_evidenced", "activation_trigger_evidenced", "switchover_rule_cost_evidenced", "degraded_capability_evidenced", "restoration_rule_evidenced", "redundancy_recording_evidenced"]:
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
			for fld in ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording", "persistence", "unknown_redundancy", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("job_cancellation_reports", "degraded_capability")["reachable"]: fails.append("degraded impossible job_cancellation_reports")
	if Owner.row("stock_and_wealth_reports", "activation_trigger")["reachable"]: fails.append("activation impossible stock_and_wealth_reports")
	if Owner.row("noble_and_justice_reports", "restoration_rule")["reachable"]: fails.append("restoration impossible noble_and_justice_reports")
	if Owner.row("announcement_reports", "activation_trigger")["reachable"] != true: fails.append("announcement activation reachable")
	if Owner.row("announcement_reports", "primary_subject")["behaviour"] == Owner.row("announcement_reports", "backup_substitute_subject")["behaviour"]: fails.append("primary distinct from backup")
	if Owner.row("announcement_reports", "switchover_rule_cost")["behaviour"] == Owner.row("announcement_reports", "restoration_rule")["behaviour"]: fails.append("switchover distinct from restoration")
	if Owner.row("announcement_reports", "degraded_capability")["behaviour"] == Owner.row("announcement_reports", "primary_subject")["behaviour"]: fails.append("degraded distinct from primary")
	if Owner.row("siege_list", "primary_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean redundancy")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_50_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-147-01-F18-13-50-redundancy"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
