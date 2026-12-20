extends SceneTree
## Prompt 14.24 gate PASS PARTIAL VERIFY-190-01-F18-14-24-saturation
const Owner = preload("res://scripts/saturation_log_rate.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["numeric_widths_evidenced", "per_quantity_saturation_evidenced", "coalescing_classic_evidenced", "interval_logging_classic_evidenced", "rotation_classic_evidenced", "id_exhaustion_behaviour_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["errorlog_file_ships_evidenced", "gamelog_file_ships_evidenced", "uncoalesced_append_per_call_evidenced", "uncapped_logging_evidenced", "no_classic_rotation_evidenced", "no_classic_flood_bound_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation", "persistence", "unknown_quantity", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("id_exhaustion_rows", "coalescing_identity")["reachable"]: fails.append("coalescing impossible id")
	if Owner.row("id_exhaustion_rows", "suppressed_count_fate")["reachable"]: fails.append("suppressed impossible id")
	if Owner.row("id_exhaustion_rows", "first_event_preservation")["reachable"]: fails.append("first impossible id")
	if Owner.row("errorlog_hold_rows", "logging_rate_tuple")["reachable"] != true: fails.append("errorlog tuple reachable")
	if Owner.classic_lines(1000) != 1000: fails.append("classic per tick lines")
	if Owner.classic_lines(0) != 0: fails.append("classic zero")
	if Owner.coalesced_lines(1000, 100) != 10: fails.append("coalesced interval lines")
	if Owner.coalesced_lines(1, 100) != 1: fails.append("first event preserved")
	if Owner.coalesced_lines(0, 100) != 0: fails.append("coalesced zero")
	if Owner.suppressed_count(1000, 100) != 990: fails.append("suppressed count")
	if Owner.suppressed_count(1000, 100) + Owner.coalesced_lines(1000, 100) != 1000: fails.append("count reconciles")
	if Owner.row("errorlog_hold_rows", "logging_rate_tuple")["behaviour"] == Owner.row("errorlog_hold_rows", "completeness_gate")["behaviour"]: fails.append("tuple distinct from gate")
	if Owner.row("siege_list", "logging_rate_tuple")["ok"]: fails.append("unknown surface refused")
	if Owner.row("errorlog_hold_rows", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean saturation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_24_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-190-01-F18-14-24-saturation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
