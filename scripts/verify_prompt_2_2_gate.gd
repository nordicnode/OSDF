extends SceneTree
func _init() -> void:
	var P = load("res://scripts/path_cost_temperature.gd")
	var fails: Array[String] = []
	var d: Dictionary = P.constants_dump()
	if d != {"high":1,"normal":2,"low":5,"restricted":25,"diagonal_multiplier":1.0,"vertical_surcharge":0,"temp_min":0,"temp_max":60000,"temp_none":60001,"freeze_below":10000,"melt_at_or_above":10000,"boil_at_or_above":10180,"underground_ambient":10015,"surface_ambient_default":10015,"magma_adjacent":10075,"magma":12000,"body_reference":10067}: fails.append("constants dump diff")
	if P.parse_path_cost_token("[PATH_COST:1:2:5:25]")["costs"] != [1,2,5,25]: fails.append("token defaults")
	var bad: Dictionary = P.parse_path_cost_token("[PATH_COST:0:2:9999:x]")
	if bad["costs"] != [1,2,5,25] or bad["log"].size() != 3: fails.append("per-value fallback+log, no clamp")
	if P.parse_path_cost_token("garbage")["costs"] != [1,2,5,25]: fails.append("malformed fallback")
	if P.parse_path_cost_token("[PATH_COST:1000:2:5:25]")["costs"][0] != 1000: fails.append("range 1000")
	# corridor fixture: paint all four, route repricing entered sums, erase normal
	var w = SimWorld.new({"embark_blocks_x":1,"embark_blocks_y":1})
	var z: int = w.surface_z
	var names := ["high","normal","low","restricted"]
	for i in 4: w.paint_traffic(10+i, 10, z, names[i])
	var stored: Array = []
	for i in 4: stored.append(w.traffic_cost[w.idx(10+i,10,z)])
	if stored != [1,2,5,25]: fails.append("corridor stored %s" % str(stored))
	if P.route_cost(stored) != 33: fails.append("route sum 33")
	w.erase_traffic(13,10,z)
	if w.traffic_cost[w.idx(13,10,z)] != 2: fails.append("erase restores normal 2")
	w.set_traffic_cost(10,10,z,7)
	if w.traffic_cost[w.idx(10,10,z)] != 2: fails.append("free per-tile number stored")
	# diagonal vs orthogonal equal cost, vertical destination once
	if P.route_cost([2,2], 2, 0) != P.route_cost([2,2], 0, 0): fails.append("diagonal multiplier not 1.0")
	if P.route_cost([5], 0, 1) != 5: fails.append("vertical surcharge")
	# phase edges exact
	if P.water_phase(9999) != "frozen" or P.water_phase(10000) != "liquid" or P.water_phase(10179) != "liquid" or P.water_phase(10180) != "boiling": fails.append("phase edges 9999/10000/10179/10180")
	if P.store_temperature(10000.9) != 10000 or P.store_temperature(-1.9) != 0: fails.append("truncate toward zero")
	if P.celsius_to_urist(0.0) != 10000 or P.fahrenheit_to_urist(32.0) != 10000: fails.append("conversions")
	if P.is_real_temperature(60001): fails.append("NONE real")
	w.set_temperature(10,10,z,60001)
	if w.temperature[w.idx(10,10,z)] > 60000: fails.append("NONE stored on tile")
	# generated ambients/magma + save/load exact diff (serialize roundtrip)
	w.generate(SeededRng.new(12345))
	var seen_under := false
	var seen_magma := false
	for i in w.temperature.size():
		var t: int = w.temperature[i]
		if t < 0 or t > 60000: fails.append("generated temp out of scale"); break
		if t == 10015: seen_under = true
		if t == 12000: seen_magma = true
	if not seen_under: fails.append("underground ambient 10015 absent")
	if not seen_magma: fails.append("magma 12000 absent")
	w.paint_traffic(11,11,z,"restricted"); w.set_temperature(11,11,z,10180)
	var data: Dictionary = w.serialize()
	var w2 = SimWorld.deserialize(data)
	if w2 == null: fails.append("deserialize null")
	else:
		for i in w.temperature.size():
			if w2.temperature[i] != w.temperature[i] or w2.traffic_cost[i] != w.traffic_cost[i]:
				fails.append("save/load diff at %d" % i); break
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in P.IDS:
		if reg.count("\n" + id + "\n") + (1 if reg.begins_with(id + "\n") else 0) != 1: fails.append("register once " + id)
	if fails.is_empty(): print("PROMPT_2_2_GATE PASS PARTIAL carried=370 discharged=0")
	else: print("PROMPT_2_2_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
