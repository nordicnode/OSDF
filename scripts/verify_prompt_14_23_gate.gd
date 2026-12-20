extends SceneTree
## Prompt 14.23 gate PASS PARTIAL VERIFY-189-01-F18-14-23-repeat
const Owner = preload("res://scripts/held_key_repeat_quantisation.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["quantisation_boundary_evidenced", "excess_fate_evidenced", "pause_consumption_order_evidenced", "per_tick_normalisation_classic_evidenced", "identical_stream_across_caps_classic_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["key_hold_250_evidenced", "key_repeat_150_evidenced", "accel_limit_8_start_10_evidenced", "macro_ms_15_evidenced", "repeat_classes_evidenced", "cursor_fast_pause_not_string_slow_evidenced", "wall_clock_repeat_evidenced", "first_repeat_guard_evidenced", "fresh_press_no_cancel_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling", "persistence", "unknown_key", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("pause_and_step_keys", "excess_fate")["reachable"]: fails.append("excess impossible pause")
	if Owner.row("pause_and_step_keys", "held_through_pause")["reachable"]: fails.append("held impossible pause")
	if Owner.row("pause_and_step_keys", "divergence_labelling")["reachable"]: fails.append("divergence impossible pause")
	if Owner.row("movement_keys", "repeat_rule")["reachable"] != true: fails.append("movement repeat reachable")
	if Owner.KEY_HOLD_MS != 250 or Owner.KEY_REPEAT_MS != 150: fails.append("hold repeat pins")
	if Owner.KEY_REPEAT_ACCEL_LIMIT != 8 or Owner.KEY_REPEAT_ACCEL_START != 10: fails.append("accel pins")
	if Owner.MACRO_MS != 15: fails.append("macro pin")
	if Owner.repeats_due(249) != 0: fails.append("no repeat before hold")
	if Owner.repeats_due(250) != 1: fails.append("first repeat at hold")
	if Owner.repeats_due(400) != 2: fails.append("second repeat period")
	if Owner.repeats_due(1000) < 6: fails.append("repeats accumulate")
	if Owner.repeats_due(3000) <= Owner.repeats_due(2000): fails.append("accel monotonic")
	if Owner.first_repeat_allowed(2): fails.append("guard blocks early")
	if not Owner.first_repeat_allowed(3): fails.append("guard allows three")
	if Owner.row("movement_keys", "repeat_rule")["behaviour"] == Owner.row("movement_keys", "pause_preemption")["behaviour"]: fails.append("rule distinct from pause")
	if Owner.row("siege_list", "repeat_rule")["ok"]: fails.append("unknown surface refused")
	if Owner.row("movement_keys", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean repeat")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_23_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-189-01-F18-14-23-repeat"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
