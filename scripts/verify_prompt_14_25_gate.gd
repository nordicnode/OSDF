extends SceneTree
## Prompt 14.25 gate PASS PARTIAL VERIFY-191-01-F18-14-25-feedback
const Owner = preload("res://scripts/feedback_lifetime.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["minimum_lifetime_evidenced", "mint_resolve_composition_evidenced", "speed_interaction_evidenced", "dismissal_guarantee_evidenced", "staleness_floor_evidenced", "perceivability_measure_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["box_pauses_game_evidenced", "pause_flag_evidenced", "recenter_flag_evidenced", "bottom_display_flag_evidenced", "fps_cap_100_evidenced", "g_fps_cap_50_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("alert_letter", "dismissal_fate")["reachable"]: fails.append("dismissal impossible alert")
	if Owner.row("box_announcement", "speed_pause_interaction")["reachable"]: fails.append("speed impossible box")
	if Owner.row("transient_marker", "log_record_preservation")["reachable"]: fails.append("log impossible marker")
	if Owner.row("announcement_ticker_line", "lifetime_table")["reachable"] != true: fails.append("ticker table reachable")
	if Owner.minimum_frames("announcement_ticker_line") != 50: fails.append("ticker minimum")
	if Owner.minimum_frames("alert_letter") != 50: fails.append("alert minimum")
	if Owner.minimum_frames("transient_marker") != 25: fails.append("marker minimum")
	if Owner.minimum_frames("box_announcement") != 1: fails.append("box floor")
	if Owner.minimum_frames("siege_banner") != -1: fails.append("unknown class refused")
	if Owner.held_until_frame("alert_letter", 100, 100) != 149: fails.append("mint resolve same tick held")
	if Owner.held_until_frame("alert_letter", 100, 200) != 200: fails.append("long condition resolve wins")
	if Owner.held_until_frame("siege_banner", 0, 0) != -1: fails.append("unknown held refused")
	if not Owner.perceivable("announcement_ticker_line", 0, 49): fails.append("ticker perceivable at minimum")
	if Owner.perceivable("announcement_ticker_line", 0, 48): fails.append("ticker cleared inside minimum")
	if Owner.perceivable("siege_banner", 0, 999): fails.append("unknown never perceivable")
	if Owner.row("announcement_ticker_line", "lifetime_table")["behaviour"] == Owner.row("announcement_ticker_line", "staleness_boundary")["behaviour"]: fails.append("table distinct from staleness")
	if Owner.row("siege_list", "lifetime_table")["ok"]: fails.append("unknown surface refused")
	if Owner.row("alert_letter", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean feedback")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_25_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-191-01-F18-14-25-feedback"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
