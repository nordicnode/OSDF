extends SceneTree
## Prompt 11.10 gate PASS PARTIAL.
const Owner := preload("res://scripts/fps_display_measurement.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 10: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["tuple"]).contains("70.28") \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["cap_reads"]).contains("internal") \
				or str(r["quantity"]) == "" \
				or str(r["error_bound"]) == "":
			fails.append("row " + str(r.get("rate", "?")))
	if not Owner.GENUINE["fps_counter_top_left_opt_in_default_off"] \
			or not Owner.GENUINE["fps_is_simulation_frames_cap_100"] \
			or not Owner.GENUINE["g_fps_is_graphical_refresh_cap_50"] \
			or Owner.GENUINE["averaging_window_evidenced"] \
			or Owner.GENUINE["rounding_direction_evidenced"]:
		fails.append("genuine pin")
	# steady integer: 100 ticks in window reads 100
	var ev := []
	for i in 100: ev.append(1000 - i * 10)
	var f := Owner.figure("fps", ev, 1000, false)
	if f["internal"] != 100.0 or f["display"] != 100:
		fails.append("steady " + str(f))
	# fractional boundary: 99.5 floors to 99, error bound [0,1)
	var frac := Owner.rate_from_count(199, 2000)
	if frac != 99.5 or Owner.display_int(frac) != 99:
		fails.append("fractional")
	if Owner.display_int(99.999) != 99 or Owner.display_int(100.0) != 100:
		fails.append("boundary step")
	# cap reads internal, not display: 100.4 displays 100, cap reached;
	# 99.5 displays 99 and cap not reached; display never feeds back
	if not Owner.cap_reached(100.4, 100) or Owner.cap_reached(99.5, 100):
		fails.append("cap internal")
	if Owner.cap_reached(500.0, 0): fails.append("uncapped")
	var again := Owner.display_int(frac)
	if again != 99 or frac != 99.5: fails.append("display feedback")
	# sudden change propagates only through the printed window
	var burst := []
	for i in 50: burst.append(500 + i)
	if Owner.internal_rate(burst, 1000) != 50.0: fails.append("burst in")
	if Owner.internal_rate(burst, 2000) != 0.0: fails.append("burst out")
	# paused sim: fps 0, g_fps continues; stalled render decays to 0
	if Owner.figure("fps", ev, 1000, true)["display"] != 0:
		fails.append("paused fps")
	if Owner.figure("g_fps", ev, 1000, true)["display"] != 100:
		fails.append("paused g_fps")
	if Owner.figure("g_fps", ev, 5000, false)["display"] != 0:
		fails.append("stalled g_fps")
	# fps and g_fps quantities never conflated
	if Owner.table_row("fps", "steady_integer")["quantity"] \
			== Owner.table_row("g_fps", "steady_integer")["quantity"]:
		fails.append("conflated")
	# refusals
	if Owner.table_row("bogus", "steady_integer")["ok"]:
		fails.append("unknown rate")
	if Owner.table_row("fps", "bogus")["ok"]:
		fails.append("unknown situation")
	if Owner.figure("bogus", ev, 1000, false)["ok"]:
		fails.append("unknown figure rate")
	if Owner.rate_from_count(10, 0) != -1.0: fails.append("bad span")
	if fails.is_empty():
		print("verify_prompt_11_10_gate PASS PARTIAL census 10")
		quit(0)
	else:
		push_error("verify_prompt_11_10_gate FAIL " + str(fails))
		quit(1)
