extends SceneTree
const FpsMeasurement = preload("res://scripts/fps_measurement.gd")
const InitConfig = preload("res://scripts/init_config.gd")
func _init() -> void:
	var fails := 0
	var m = FpsMeasurement.new()
	for i in 30: m.record_tick(1000 + i * 33)
	for i in 50: m.record_frame(1000 + i * 20)
	if m.sim_fps(1999) != 30: fails += 1; print("sim rate ", m.sim_fps(1999))
	if m.gfx_fps(1999) != 50: fails += 1
	m.set_paused(true, 2000)
	if m.sim_fps(2000) != 0: fails += 1
	m.set_paused(false, 5000)
	if m.sim_fps(5000) != 0: fails += 1 # no spike/decay tail
	if FpsMeasurement.adjust_cap(100,1) != 110: fails += 1
	if FpsMeasurement.adjust_cap(110,-1) != 100: fails += 1
	var c := 100
	for i in 200: c = FpsMeasurement.adjust_cap(c,-1)
	if c != 1: fails += 1
	for i in 200: c = FpsMeasurement.adjust_cap(c,1)
	if c != 1000: fails += 1
	if int(FpsMeasurement.parse_cap("0",false)["value"]) != 0: fails += 1
	if int(FpsMeasurement.parse_cap("0",true)["value"]) != 50: fails += 1
	for bad in ["-5","abc","99999",""]:
		var r = FpsMeasurement.parse_cap(bad,false)
		if int(r["value"]) != 100 or str(r["error"]) == "": fails += 1
	var parsed: Dictionary = InitConfig.parse_init_txt_string("[FPS_CAP:abc]\n[G_FPS_CAP:0]\n")
	if int(parsed.get("sim_fps_cap",-1)) != 100: fails += 1
	if int(parsed.get("gfx_fps_cap",-1)) != 50: fails += 1
	if FpsMeasurement.recovery_levers().size() != 7: fails += 1
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-14.7-fps-averaging-window","VRF-14.7-g-fps-cap-zero","VRF-14.7-cap-step","VRF-14.7-fps-default-state"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("reg ",id)
	print("14.7 gate ", "PASS PARTIAL" if fails==0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
