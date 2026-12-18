extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var check := func(name: String, cond: bool) -> void:
		if not cond: fails.append(name)
	# all-on frame cell-for-cell
	var alerts: Array = []
	for i in range(9):
		alerts.append({"letter":char(65+i),"class":"weather","seq":i})
	alerts[8] = {"letter":"S","class":"siege","seq":99}
	var r: Dictionary = IndicatorCluster.render({"paused":true,"rec":true,"mov":true,"fps_on":true,"sim_fps":100,"gfx_fps":50,"idlers":7,"z":-12,"alerts":alerts}, 80)
	check.call("row0 order/shift", str(r["row0"]) == "REC MOV 100(50) *PAUSED*")
	check.call("fps shift 8", str(r["row0"]).find("100(50)") == 8)
	check.call("lethal ninth visible + overflow", str(r["row1"]).begins_with("SABCDEF+"))
	check.call("row1 idlers/z", str(r["row1"]).substr(8) == "  7 Z:-12  ")
	var r2: Dictionary = IndicatorCluster.render({"paused":true,"play":true,"fps_on":true,"sim_fps":100,"gfx_fps":50,"idlers":0,"z":7}, 80)
	check.call("play variant", str(r2["row0"]) == "PLAY 100(50) *PAUSED*")
	var r3: Dictionary = IndicatorCluster.render({"fps_on":true,"sim_fps":100,"gfx_fps":50,"idlers":7,"z":0}, 80)
	check.call("fps alone origin", str(r3["row0"]) == "100(50)")
	# drop order at narrow width, PAUSED never
	var r4: Dictionary = IndicatorCluster.render({"paused":true,"rec":true,"mov":true,"fps_on":true,"sim_fps":100,"gfx_fps":50,"idlers":1234,"z":-123}, 20)
	check.call("drop fps first paused kept", r4["dropped"].has("fps") and str(r4["row0"]).contains("*PAUSED*"))
	check.call("idler saturate z width", str(r4["row1"]).contains("999") and IndicatorCluster.z_field(-123).length() == IndicatorCluster.z_field(7).length())
	# ties permuted identical, resolved clears, degenerate
	var a1 := [{"letter":"B","class":"mood","seq":2},{"letter":"A","class":"mood","seq":1}]
	var a2 := [{"letter":"A","class":"mood","seq":1},{"letter":"B","class":"mood","seq":2}]
	check.call("ties pure", IndicatorCluster.alert_field(a1) == IndicatorCluster.alert_field(a2))
	check.call("resolved clears", IndicatorCluster.alert_field([{"letter":"S","class":"siege","seq":1,"resolved":true}]).strip_edges() == "")
	check.call("pre-embark blank", str(IndicatorCluster.render({"phase":"pre-embark","paused":true},80)["row0"]) == "")
	check.call("fps frozen paused", IndicatorCluster.fps_display([10,20], true, "100(50)") == "100(50)")
	check.call("latch restore", IndicatorCluster.latch_load(IndicatorCluster.latch_save([{"id":1,"letter":"S","class":"siege","seq":1}])).size() == 1)
	check.call("table 8 vrf 15", IndicatorCluster.TABLE.size() == 8 and IndicatorCluster.VRF_IDS.size() == 15)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in IndicatorCluster.VRF_IDS:
		check.call("register "+id, reg.count("ID: "+id) == 1)
	if fails.is_empty():
		print("PROMPT_11_5_GATE PASS PARTIAL deferred=full-cluster-after-26.3/28.2,fps-caps-14.7 carried=232 discharged=0")
		quit(0)
	else:
		print("PROMPT_11_5_GATE FAIL ", fails)
		quit(1)
