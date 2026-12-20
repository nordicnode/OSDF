extends SceneTree
## Prompt 13.45 gate PASS PARTIAL VERIFY-142-01-F18-13-45-correspondence
const Owner = preload("res://scripts/report_correspondence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["mapped_subject_pair_evidenced", "mapping_kind_evidenced", "mapping_key_evidenced", "totality_coverage_evidenced", "collision_ambiguity_evidenced", "inverse_lookup_evidenced", "drift_desync_evidenced", "reconciliation_repair_evidenced", "mapping_recording_evidenced"]:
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
			for fld in ["mapped_subject_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording", "persistence", "unknown_correspondence", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("announcement_generation", "drift_desync")["reachable"]: fails.append("drift impossible announcement_generation")
	if Owner.row("announcement_generation", "reconciliation_repair")["reachable"]: fails.append("repair impossible announcement_generation")
	if Owner.row("report_ageing_or_dismissal", "inverse_lookup")["reachable"]: fails.append("inverse impossible report_ageing_or_dismissal")
	if Owner.row("zoom_to_subject_or_location", "drift_desync")["reachable"] != true: fails.append("zoom drift reachable")
	if Owner.row("report_list_display", "mapping_kind")["behaviour"] == Owner.row("report_list_display", "mapping_key")["behaviour"]: fails.append("kind distinct from key")
	if Owner.row("report_list_display", "collision_ambiguity")["behaviour"] == Owner.row("report_list_display", "drift_desync")["behaviour"]: fails.append("collision distinct from drift")
	if Owner.row("siege_list", "mapped_subject_pair")["ok"]: fails.append("unknown surface refused")
	if Owner.row("announcement_generation", "archived")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean correspondence")
	for i in 7:
		var a := [false, false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5], a[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_13_45_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-142-01-F18-13-45-correspondence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
