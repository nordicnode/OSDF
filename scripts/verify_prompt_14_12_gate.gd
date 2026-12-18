extends SceneTree
## Prompt 14.12 gate PARTIAL.
const C = preload("res://scripts/cross_mode_time.gd")
func _init() -> void:
	var fails := 0
	var check := func(cond: bool, msg: String) -> void:
		if not cond:
			fails += 1
			print("FAIL ", msg)
	check.call(C.step_ticks("adventure", ",") == 1, "adv comma 1")
	check.call(C.step_ticks("adventure", ".") == 10, "adv period 10")
	check.call(C.step_ticks("fortress", ".") == 1, "fort period 1")
	check.call(C.FACTOR == 172800 / 1200, "factor derivation")
	# START:50 onset both modes; single vs tens identical
	check.call(C.syndrome_onset_adventure_tick(50) == 7200, "start50 adv")
	check.call(C.syndrome_onset_adventure_tick(1200) == 172800, "start1200 adv day")
	var s1 := {"elapsed_fortress": 0, "cross_mode_remainder": 0}
	for i in 7200:
		s1 = C.advance_adventure(s1, 1)
	var s10 := {"elapsed_fortress": 0, "cross_mode_remainder": 0}
	for i in 720:
		s10 = C.advance_adventure(s10, 10)
	check.call(s1 == s10 and s1.elapsed_fortress == 50 and s1.cross_mode_remainder == 0, "single vs tens")
	# mid-remainder round trip zero drift vs fortress twin
	var rt := {"elapsed_fortress": 10, "cross_mode_remainder": 100}
	rt = C.advance_adventure(rt, 44)  # completes 1 fortress tick
	check.call(rt.elapsed_fortress == 11 and rt.cross_mode_remainder == 0, "remainder carry")
	var twin := C.advance_fortress({"elapsed_fortress": 10, "cross_mode_remainder": 100}, 1)
	check.call(rt.elapsed_fortress == twin.elapsed_fortress, "round trip no drift")
	# syndrome table 3 rows transcription
	var rows: Array = C.syndrome_table(50, 500, 1500)
	check.call(rows.size() == 3 and rows[0].adventure_ticks == 7200 and rows[1].adventure_ticks == 72000 and rows[2].adventure_ticks == 216000, "syndrome table")
	# GROWDUR crop same calendar across transition
	check.call(C.crop_mature_fortress_tick(0, 300) == 30000, "growdur300")
	check.call(C.transition(12345, "fortress", "adventure") == 12345, "transition preserves tick")
	check.call(C.transition(12345, "fortress", "fortress", 16800) == 29145, "activation skip arithmetic")
	# timer classes all have owner+remainder ruling
	for k in C.TIMER_CLASSES:
		check.call(C.TIMER_CLASSES[k].has("owner") and C.TIMER_CLASSES[k].has("remainder"), "timer ruling " + k)
	check.call(C.display_duration("adventure", 50).contains("fortress-equivalent"), "display honesty")
	# register rows once each
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-14.12-syndrome-conversion","VRF-14.12-remainder-owner","VRF-14.12-growth-rate","VRF-14.12-needs-rate","VRF-14.12-deadline-self-1"]:
		check.call(reg.count("ID: " + id) == 1, "register " + id)
	# negative census
	check.call(not reg.contains("status_line") and not owner_has_toolbar(), "negative census")
	print("PROMPT14.12 GATE ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
func owner_has_toolbar() -> bool:
	return FileAccess.get_file_as_string("res://scripts/cross_mode_time.gd").contains("toolbar")
