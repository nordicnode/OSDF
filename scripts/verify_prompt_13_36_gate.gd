extends SceneTree
## Prompt 13.36 gate PASS PARTIAL VERIFY-133-01-F18-13-36-obligation
const Owner = preload("res://scripts/report_obligation_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["duty_source_evidenced", "obligor_obligee_evidenced", "performance_standard_deadline_evidenced", "discharge_fulfilment_evidenced", "breach_default_evidenced", "excuse_impossibility_evidenced", "sanction_remedy_evidenced", "delegation_substitution_evidenced", "transfer_inheritance_evidenced", "conflicting_duties_evidenced", "player_simulation_boundary_evidenced"]:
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
			for fld in ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "transfer_inheritance", "conflicting_duties", "player_simulation_boundary", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 44 or reachable != 41 or Owner.census()["rows"] != 44 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_reports", "conflicting_duties")["reachable"]: fails.append("impossible combination")
	if Owner.row("job_cancellation_reports", "transfer_inheritance")["reachable"]: fails.append("cancellation transfer impossible")
	if Owner.row("report_display_zoom", "sanction_remedy")["reachable"]: fails.append("zoom sanction impossible")
	if Owner.row("announcements", "conflicting_duties")["reachable"] != true: fails.append("announcement conflicting reachable")
	if Owner.row("announcements", "discharge_fulfilment")["behaviour"] == Owner.row("announcements", "breach_default")["behaviour"]: fails.append("discharge distinct from breach")
	if Owner.row("siege_list", "duty_source")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean obligation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_36_gate PASS PARTIAL census rows 44 reachable 41 VERIFY-133-01-F18-13-36-obligation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
