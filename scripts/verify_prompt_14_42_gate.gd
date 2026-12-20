extends SceneTree
## Prompt 14.42 gate PASS PARTIAL VERIFY-210-01-F18-14-42-accumulators
const Owner = preload("res://scripts/frame_accumulator_pacing.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["error_bound_evidenced", "measurement_window_evidenced", "cap_change_remainder_evidenced", "short_window_bound_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "fps_zero_uncapped_evidenced", "gfps_zero_becomes_50_evidenced", "float_accumulators_evidenced", "interval_clamp_1000ms_evidenced", "outstanding_gframes_clamp_3_evidenced", "queued_frames_clamp_fps_times_3_evidenced", "display_truncating_evidenced", "under_50_timings_cap_display_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["quantity_census", "measurement_tuple", "accumulator_arithmetic", "clamp_rows", "display_rounding", "evaluation_order", "cap_change_remainder", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 108 or reachable != 80 or Owner.census()["rows"] != 108 or Owner.census()["impossible"] != 28: fails.append("census")
	# Zero rules pinned: FPS 0 uncapped, GFPS 0 becomes 50.
	if Owner.effective_cap(0, false) != -1: fails.append("fps zero uncapped pinned")
	if Owner.effective_cap(0, true) != 50: fails.append("gfps zero 50 pinned")
	if Owner.effective_cap(100, false) != 100 or Owner.effective_cap(50, true) != 50: fails.append("default caps pinned")
	if Owner.effective_cap(-1, false) != -2: fails.append("negative cap refused")
	# Fractional remainder carried: 15ms at 100fps = 1.5 frames.
	var a: Dictionary = Owner.accumulate(0.0, 15.0, 100, false)
	if not a["ok"] or a["frames_due"] != 1 or absf(float(a["remainder"]) - 0.5) > 0.0001: fails.append("fractional remainder carried")
	var b: Dictionary = Owner.accumulate(0.5, 15.0, 100, false)
	if b["frames_due"] != 2 or absf(float(b["remainder"])) > 0.0001: fails.append("remainder completes whole frame")
	# Repeated cycles average to cap: 100 x 10ms at 60fps = 60 frames.
	var rem := 0.0
	var due_total := 0
	for i in 100:
		var r: Dictionary = Owner.accumulate(rem, 10.0, 60, false)
		rem = float(r["remainder"])
		due_total += int(r["frames_due"])
	if due_total != 60: fails.append("repeated cycles average to cap interim")
	# Clamps pinned: interval 1000ms, queued fps*3, gframes 3, signed loss.
	var c: Dictionary = Owner.accumulate(0.0, 5000.0, 100, false)
	if c["frames_due"] != 100 or float(c["clamp_loss"]) != -400.0 or float(c["interval_clamped_ms"]) != 4000.0: fails.append("sim clamps signed loss pinned")
	var g: Dictionary = Owner.accumulate(0.0, 1000.0, 50, true)
	if g["frames_due"] != 3 or float(g["clamp_loss"]) != -47.0: fails.append("gframes clamp 3 pinned")
	var u: Dictionary = Owner.accumulate(0.25, 5000.0, 0, false)
	if not u["uncapped"] or float(u["remainder"]) != 0.25: fails.append("uncapped no clamp pinned")
	if Owner.accumulate(1.0, 10.0, 100, false)["ok"]: fails.append("remainder out of range refused")
	if Owner.accumulate(0.0, -1.0, 100, false)["ok"]: fails.append("negative elapsed refused")
	# Display truncating, under 50 timings reports cap.
	if Owner.display_rate(49, 12.9, 100, false) != 100: fails.append("under 50 timings cap display pinned")
	if Owner.display_rate(50, 99.9, 100, false) != 99: fails.append("display truncates pinned")
	if Owner.display_rate(50, 49.9, 50, true) != 49: fails.append("gfx display truncates pinned")
	if Owner.display_rate(-1, 10.0, 100, false) != -1: fails.append("negative timings refused")
	if Owner.measured_rate(50, 501) != 99: fails.append("measured rate truncating division pinned")
	if Owner.measured_rate(50, 0) != 0: fails.append("measured rate zero sum pinned")
	var g2: Dictionary = Owner.accumulate(0.0, 90.0, 50, true)
	if g2["frames_due"] != 3 or float(g2["remainder"]) != 0.0 or float(g2["clamp_loss"]) != -1.5: fails.append("gframes outstanding clamp before remainder pinned")
	# Cap change remainder survives interim.
	if Owner.cap_change_remainder(0.75, 100, 50) != 0.75: fails.append("cap change remainder survives interim")
	if Owner.cap_change_remainder(1.0, 100, 50) != -1.0: fails.append("cap change bad remainder refused")
	for s in ["fps_cap_binding", "gfps_display_at_cap"]:
		if Owner.row(s, "clamp_rows")["reachable"]: fails.append("clamp impossible outside clamps " + s)
	if not Owner.row("fps_clamps_engaging", "clamp_rows")["reachable"]: fails.append("clamp reachable engaging")
	if Owner.row("fps_cap_not_binding", "display_rounding")["reachable"]: fails.append("display impossible not binding")
	if Owner.row("fps_cap_binding", "cap_change_remainder")["reachable"]: fails.append("cap change impossible binding")
	if Owner.row("retired_cap", "quantity_census")["ok"]: fails.append("unknown surface refused")
	if Owner.row("fps_cap_binding", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean accumulator pacing")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_42_gate PASS PARTIAL census rows 108 reachable 80 VERIFY-210-01-F18-14-42-accumulators"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
