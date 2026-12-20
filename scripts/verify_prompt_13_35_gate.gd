extends SceneTree
## Prompt 13.35 gate PASS PARTIAL VERIFY-132-01-F18-13-35-authority
const Owner = preload("res://scripts/report_authority_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["holder_source_scope_evidenced", "grant_delegation_revocation_evidenced", "contested_control_evidenced", "override_refusal_evidenced", "transfer_on_death_appointment_absence_evidenced", "player_simulation_boundary_evidenced", "forbidden_allowed_toggles_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "announcement_box_pause_recenter_evidenced", "announcement_repeat_collapse_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary", "forbidden_allowed_toggles", "persistence", "unknown_representation", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 28 or reachable != 25 or Owner.census()["rows"] != 28 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("combat_reports", "forbidden_allowed_toggles")["reachable"]: fails.append("impossible combination")
	if Owner.row("job_cancellation_reports", "transfer_death_appointment_absence")["reachable"]: fails.append("cancellation transfer impossible")
	if Owner.row("report_display_zoom", "forbidden_allowed_toggles")["reachable"]: fails.append("zoom toggles impossible")
	if Owner.row("announcements", "forbidden_allowed_toggles")["reachable"] != true: fails.append("announcement toggles reachable")
	if Owner.row("report_display_zoom", "player_simulation_boundary")["behaviour"] == Owner.row("report_display_zoom", "override_refusal")["behaviour"]: fails.append("boundary distinct from override")
	if Owner.row("siege_list", "holder_source_scope")["ok"]: fails.append("unknown surface refused")
	if Owner.row("combat_reports", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean authority")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_35_gate PASS PARTIAL census rows 28 reachable 25 VERIFY-132-01-F18-13-35-authority"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
