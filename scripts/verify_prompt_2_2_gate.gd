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
	# M1 Lane2 VRF-2.2-diagonal-multiplier live A*: diagonal edges, no
	# corner cut (both orthogonals, VRF-12.21-diagonal-corner interim),
	# entered-tile cost x1.0, vertical surcharge +0 (owner constants).
	var pfails := 0
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(2202)
	var gz: int = sim.world.surface_z
	var psetup := func(cx: int, cy: int) -> void:
		for zz in [gz, gz + 1]:
			for dx in range(-2, 7):
				for dy in range(-2, 7):
					sim.world.set_shape(cx + dx, cy + dy, zz, SimWorld.SHAPE_FLOOR)
					sim.world.set_material(cx + dx, cy + dy, zz, SimWorld.M_GRANITE)
					sim.world.set_fluid(cx + dx, cy + dy, zz, SimWorld.F_NONE, 0)
					sim.world.set_flora(cx + dx, cy + dy, zz, SimWorld.FLORA_NONE)
					sim.world.set_revealed(cx + dx, cy + dy, zz, true)
					sim.world.paint_traffic(cx + dx, cy + dy, zz, "normal")
	# diagonal open: 3 diagonal steps, not 6 cardinal
	psetup.call(40, 40)
	var dpath: Array = sim.find_path(40, 40, gz, 43, 43, gz)
	if dpath.size() != 3: pfails += 1; print("FAIL pathcost diagonal size ", dpath.size(), " ", dpath)
	else:
		var px := 40; var py := 40
		for st in dpath:
			if abs(int(st[0]) - px) != 1 or abs(int(st[1]) - py) != 1: pfails += 1; print("FAIL pathcost diagonal step ", st)
			px = int(st[0]); py = int(st[1])
	# corner cut, one orthogonal wall: direct diagonal unlawful (both rule)
	psetup.call(50, 50)
	sim.world.set_shape(51, 50, gz, SimWorld.SHAPE_WALL)
	var cpath: Array = sim.find_path(50, 50, gz, 51, 51, gz)
	if cpath.size() < 2: pfails += 1; print("FAIL pathcost corner one-wall direct ", cpath)
	# corner cut, both orthogonal walls: no direct diagonal either
	psetup.call(55, 55)
	sim.world.set_shape(56, 55, gz, SimWorld.SHAPE_WALL)
	sim.world.set_shape(55, 56, gz, SimWorld.SHAPE_WALL)
	var cpath2: Array = sim.find_path(55, 55, gz, 56, 56, gz)
	if cpath2.size() < 2: pfails += 1; print("FAIL pathcost corner both-wall direct ", cpath2)
	# diagonal entered cost: restricted diagonal tile avoided for cardinal
	psetup.call(60, 60)
	sim.world.paint_traffic(61, 61, gz, "restricted")
	var tpath: Array = sim.find_path(60, 60, gz, 62, 62, gz)
	for st in tpath:
		if int(st[0]) == 61 and int(st[1]) == 61: pfails += 1; print("FAIL pathcost restricted diagonal taken ", tpath)
	if tpath.is_empty(): pfails += 1; print("FAIL pathcost restricted no path")
	# vertical surcharge +0: upper shortcut entered 6 (2 z-steps) beats
	# same-level detour entered 8; any surcharge >=1/step would flip it.
	for zz in [gz, gz + 1]:
		for xx in range(39, 46):
			for yy in range(70, 76):
				sim.world.set_shape(xx, yy, zz, SimWorld.SHAPE_WALL)
				sim.world.set_material(xx, yy, zz, SimWorld.M_GRANITE)
				sim.world.set_fluid(xx, yy, zz, SimWorld.F_NONE, 0)
				sim.world.set_flora(xx, yy, zz, SimWorld.FLORA_NONE)
				sim.world.set_revealed(xx, yy, zz, true)
				sim.world.paint_traffic(xx, yy, zz, "high")
	for xx in range(40, 45):
		sim.world.set_shape(xx, 72, gz + 1, SimWorld.SHAPE_FLOOR)
	for tile in [[40, 72], [40, 73], [40, 74], [41, 74], [42, 74], [43, 74], [44, 74], [44, 73], [44, 72]]:
		sim.world.set_shape(int(tile[0]), int(tile[1]), gz, SimWorld.SHAPE_FLOOR)
	sim.world.set_shape(40, 72, gz, SimWorld.SHAPE_STAIRS_UP)
	sim.world.set_shape(40, 72, gz + 1, SimWorld.SHAPE_STAIRS_DOWN)
	sim.world.set_shape(44, 72, gz + 1, SimWorld.SHAPE_STAIRS_DOWN)
	sim.world.set_shape(44, 72, gz, SimWorld.SHAPE_STAIRS_UP)
	var vpath: Array = sim.find_path(40, 72, gz, 44, 72, gz)
	var via_upper := false
	for st in vpath:
		if int(st[2]) == gz + 1: via_upper = true
	if not via_upper: pfails += 1; print("FAIL pathcost vertical surcharge route ", vpath)
	print("PATHCOST_CHAIN ", "PASS" if pfails == 0 else "FAIL", " PARTIAL pathcost_fails=", pfails, " cases=5")
	if pfails: fails.append("pathcost chain %d" % pfails)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in P.IDS:
		if reg.count("\n" + id + "\n") + (1 if reg.begins_with(id + "\n") else 0) != 1: fails.append("register once " + id)
	if fails.is_empty(): print("PROMPT_2_2_GATE PASS PARTIAL carried=370 discharged=0")
	else: print("PROMPT_2_2_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
