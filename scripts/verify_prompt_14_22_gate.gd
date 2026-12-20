extends SceneTree
## Prompt 14.22 gate PASS PARTIAL VERIFY-188-01-F18-14-22-missed-periods
const Owner = preload("res://scripts/missed_cadence_periods.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["internal_cadence_classes_evidenced", "cadence_periods_evidenced", "skip_classic_evidenced", "coalesce_classic_evidenced", "identical_hash_across_caps_classic_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "fps_up_down_binds_evidenced", "burst_in_order_evidenced", "debt_cap_fps_times_3_evidenced", "interval_clamp_1000ms_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["missed_period_rule", "debt_cap", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling", "persistence", "unknown_cadence", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("graphical_refresh", "debt_cap")["reachable"]: fails.append("debt cap impossible graphical")
	if Owner.row("graphical_refresh", "deferral_fate")["reachable"]: fails.append("deferral impossible graphical")
	if Owner.row("deferred_cadence_work", "interval_clamp")["reachable"]: fails.append("clamp impossible deferred")
	if Owner.row("simulation_frame_debt", "missed_period_rule")["reachable"] != true: fails.append("sim missed reachable")
	if Owner.debt_cap(100) != 300: fails.append("debt cap fps*3")
	if Owner.debt_cap(50) != 150: fails.append("debt cap 50")
	if Owner.clamp_interval_ms(2500) != 1000: fails.append("interval clamp")
	if Owner.clamp_interval_ms(40) != 40: fails.append("interval under clamp")
	if Owner.burst_fired(500, 100) != 300: fails.append("burst capped")
	if Owner.burst_fired(12, 100) != 12: fails.append("burst under cap")
	if Owner.row("simulation_frame_debt", "missed_period_rule")["behaviour"] == Owner.row("simulation_frame_debt", "debt_cap")["behaviour"]: fails.append("rule distinct from cap")
	if Owner.row("siege_list", "missed_period_rule")["ok"]: fails.append("unknown surface refused")
	if Owner.row("simulation_frame_debt", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean missed cadence")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_22_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-188-01-F18-14-22-missed-periods"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
