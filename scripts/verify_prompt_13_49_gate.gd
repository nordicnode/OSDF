extends SceneTree
## Prompt 13.49 gate PASS PARTIAL VERIFY-146-01-F18-13-49-propagation
const Owner = preload("res://scripts/report_propagation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["propagating_subject_evidenced", "source_origin_evidenced", "medium_carrier_evidenced", "spread_rule_evidenced", "direction_reach_evidenced", "speed_rate_evidenced", "attenuation_decay_evidenced", "barrier_blocking_evidenced", "amplification_evidenced", "extinction_end_condition_evidenced", "propagation_recording_evidenced"]:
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
			for fld in ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording", "persistence", "unknown_propagation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 55 or reachable != 52 or Owner.census()["rows"] != 55 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_display", "attenuation_decay")["reachable"]: fails.append("attenuation impossible announcement_display")
	if Owner.row("report_filtering", "amplification")["reachable"]: fails.append("amplification impossible report_filtering")
	if Owner.row("report_persistence", "speed_rate")["reachable"]: fails.append("speed impossible report_persistence")
	if Owner.row("report_generation", "amplification")["reachable"] != true: fails.append("generation amplification reachable")
	if Owner.row("report_generation", "source_origin")["behaviour"] == Owner.row("report_generation", "medium_carrier")["behaviour"]: fails.append("source distinct from medium")
	if Owner.row("report_generation", "attenuation_decay")["behaviour"] == Owner.row("report_generation", "amplification")["behaviour"]: fails.append("attenuation distinct from amplification")
	if Owner.row("report_generation", "barrier_blocking")["behaviour"] == Owner.row("report_generation", "extinction_end_condition")["behaviour"]: fails.append("barrier distinct from extinction")
	if Owner.row("siege_list", "propagating_subject")["ok"]: fails.append("unknown surface refused")
	if Owner.row("report_generation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean propagation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_49_gate PASS PARTIAL census rows 55 reachable 52 VERIFY-146-01-F18-13-49-propagation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
