extends SceneTree
## M1 Lane2 chains folded in (no new verify files): stairs/z-link in
## _init, priority/marker/automining + yield/aquifer chains below.
var _pfails := 0
func _pchk(c: bool, m: String) -> void:
	if not c:
		_pfails += 1
		print("FAIL ", m)
func _pprep(sim, x: int, y: int, z: int, shape: int) -> void:
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			sim.world.set_fluid(x + dx, y + dy, z, SimWorld.F_NONE, 0)
	sim.world.set_fluid(x, y, z + 1, SimWorld.F_NONE, 0)
	sim.world.set_shape(x, y, z, shape)
	sim.world.set_material(x, y, z, SimWorld.M_GRANITE)
	sim.world.set_revealed(x, y, z, true)
func _pjob_at(sim, jtype: String, x: int, y: int) -> Dictionary:
	for j in sim.jobs:
		if str(j["type"]) == jtype and int(j["x"]) == x and int(j["y"]) == y and not bool(j["done"]):
			return j
	return {}
func _yield_mine(sim, actor: Dictionary, x: int, y: int, z: int, mat: int, jid: int) -> void:
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			sim.world.set_fluid(x + dx, y + dy, z, SimWorld.F_NONE, 0)
			var ni: int = sim.world.idx(x + dx, y + dy, z)
			sim.world.tile_flags[ni] = sim.world.tile_flags[ni] & ~SimWorld.FLAG_AQUIFER
	sim.world.set_fluid(x, y, z + 1, SimWorld.F_NONE, 0)
	var ai: int = sim.world.idx(x, y, z + 1)
	sim.world.tile_flags[ai] = sim.world.tile_flags[ai] & ~SimWorld.FLAG_AQUIFER
	sim.world.set_shape(x, y, z, SimWorld.SHAPE_WALL)
	sim.world.set_material(x, y, z, mat)
	sim.world.set_revealed(x, y, z, true)
	sim._complete_job(actor, {"type": "mine", "x": x, "y": y, "z": z, "id": jid, "done": false})

func _m1_priority_chain() -> int:

	CP437.init_palette(); InitConfig.init_config()
	# Source carry legs: main commands + sim storage for smooth/engrave/fortify.
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	for t in ["mine", "channel", "up_stair", "down_stair", "ud_stair", "up_ramp", "remove_stairs", "remove_construction", "chop", "smooth", "engrave", "fortify"]:
		_pchk(main_src.contains('"designate_%s"' % t) and main_src.contains('"priority": prio'), "main carry " + t)
	var sim = Simulation.new(8405)
	var gz: int = sim.world.surface_z
	sim.jobs.clear()
	var miner: Dictionary = {"id": 999, "name": "Gate Miner", "profession": "Miner", "x": 50, "y": 50, "z": gz}
	# Near p7 mine (dist2) vs far p1 mine (dist40): p1 must win.
	_pprep(sim, 52, 50, gz, SimWorld.SHAPE_WALL)
	_pprep(sim, 90, 50, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_mine", "x": 52, "y": 50, "z": gz, "priority": 7})
	sim._apply_input_command({"type": "designate_mine", "x": 90, "y": 50, "z": gz, "priority": 1})
	_pchk(int(_pjob_at(sim, "mine", 52, 50).get("priority", 0)) == 7, "near job tier7 stamped")
	_pchk(int(_pjob_at(sim, "mine", 90, 50).get("priority", 0)) == 1, "far job tier1 stamped")
	var pick: Dictionary = sim._pick_job_for_creature(miner)
	_pchk(int(pick.get("x", -1)) == 90, "p1 far beats p7 near, picked x=%d" % int(pick.get("x", -1)))
	# Re-designate far tile to p7: job tier updates, near wins within tier.
	sim._apply_input_command({"type": "designate_mine", "x": 90, "y": 50, "z": gz, "priority": 7})
	_pchk(int(_pjob_at(sim, "mine", 90, 50).get("priority", 0)) == 7, "re-designation updates tier")
	pick = sim._pick_job_for_creature(miner)
	_pchk(int(pick.get("x", -1)) == 52, "same tier nearest wins, picked x=%d" % int(pick.get("x", -1)))
	# Carry legs live: smooth/engrave/fortify/stair store + stamp priority.
	_pprep(sim, 60, 60, gz, SimWorld.SHAPE_FLOOR)
	sim._apply_input_command({"type": "designate_smooth", "x": 60, "y": 60, "z": gz, "priority": 2})
	_pchk(sim.world.get_designation_priority(60, 60, gz) == 2, "smooth tile priority stored")
	_pchk(int(_pjob_at(sim, "smooth", 60, 60).get("priority", 0)) == 2, "smooth job tier2")
	_pprep(sim, 62, 60, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_fortify", "x": 62, "y": 60, "z": gz, "priority": 3})
	_pchk(int(_pjob_at(sim, "fortify", 62, 60).get("priority", 0)) == 3, "fortify job tier3")
	_pprep(sim, 64, 60, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_up_stair", "x": 64, "y": 60, "z": gz, "priority": 1})
	_pchk(int(_pjob_at(sim, "dig_up_stair", 64, 60).get("priority", 0)) == 1, "stair job tier1")
	# Engrave needs smoothed tile.
	_pprep(sim, 66, 60, gz, SimWorld.SHAPE_FLOOR)
	var ei: int = sim.world.idx(66, 60, gz)
	sim.world.smoothing[ei] = SimWorld.SMOOTH_SMOOTHED
	sim._apply_input_command({"type": "designate_engrave", "x": 66, "y": 60, "z": gz, "priority": 2})
	_pchk(int(_pjob_at(sim, "engrave", 66, 60).get("priority", 0)) == 2, "engrave job tier2")
	# Cross-type strict: p1 stair far beats p2 smooth near for miner.
	pick = sim._pick_job_for_creature(miner)
	_pchk(str(pick.get("type", "")) == "dig_up_stair", "p1 stair beats lower tiers, picked %s" % str(pick.get("type", "")))
	# Marker/automining live legs (fix-marker-v1).
	_pchk(main_src.contains('"marker_only": marker_only') and main_src.contains('"automining": automining') and main_src.contains('designate_toggle_marking'), "main carries marker/automining/toggle")
	var menu_src := FileAccess.get_file_as_string("res://scripts/menu_system.gd")
	_pchk(menu_src.contains('tool_toggle_marking'), "menu M toggle marking entry")
	var rend_src := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	_pchk(rend_src.contains("DF_MARKER") and rend_src.contains("DF_AUTOMINE"), "renderer marker/automine colours")
	_pprep(sim, 70, 70, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_mine", "x": 70, "y": 70, "z": gz, "priority": 2, "marker_only": true})
	_pchk(sim.world.has_designation_flag(70, 70, gz, SimWorld.DF_DIG | SimWorld.DF_MARKER), "marker mine flag placed")
	_pchk(_pjob_at(sim, "mine", 70, 70).is_empty(), "marker mine creates no job")
	sim._apply_input_command({"type": "designate_toggle_marking", "x": 70, "y": 70, "z": gz})
	_pchk(not sim.world.has_designation_flag(70, 70, gz, SimWorld.DF_MARKER), "M toggle marker->standard")
	_pchk(not _pjob_at(sim, "mine", 70, 70).is_empty(), "M toggle creates job")
	sim._apply_input_command({"type": "designate_toggle_marking", "x": 70, "y": 70, "z": gz})
	_pchk(sim.world.has_designation_flag(70, 70, gz, SimWorld.DF_MARKER), "M toggle standard->marker")
	_pchk(_pjob_at(sim, "mine", 70, 70).is_empty(), "M toggle back cancels job")
	_pprep(sim, 72, 70, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_mine", "x": 72, "y": 70, "z": gz, "automining": true})
	_pchk(not sim.world.has_designation_flag(72, 70, gz, SimWorld.DF_DIG), "automining rejects non-ore granite")
	_pprep(sim, 73, 70, gz, SimWorld.SHAPE_WALL)
	sim.world.set_material(73, 70, gz, SimWorld.M_IRON_ORE)
	sim.world.tile_flags[sim.world.idx(73, 70, gz)] &= ~SimWorld.FLAG_REVEALED # fixture direct write, setter never un-reveals
	sim._apply_input_command({"type": "designate_mine", "x": 73, "y": 70, "z": gz, "automining": true})
	_pchk(not sim.world.has_designation_flag(73, 70, gz, SimWorld.DF_DIG), "automining rejects unrevealed ore")
	_pprep(sim, 74, 70, gz, SimWorld.SHAPE_WALL)
	sim.world.set_material(74, 70, gz, SimWorld.M_IRON_ORE)
	_pprep(sim, 75, 70, gz, SimWorld.SHAPE_WALL)
	sim.world.set_material(75, 70, gz, SimWorld.M_IRON_ORE)
	_pprep(sim, 74, 71, gz, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_mine", "x": 74, "y": 70, "z": gz, "priority": 3, "automining": true})
	_pchk(sim.world.has_designation_flag(74, 70, gz, SimWorld.DF_DIG | SimWorld.DF_AUTOMINE), "automining revealed ore placed")
	var ajob: Dictionary = _pjob_at(sim, "mine", 74, 70)
	_pchk(not ajob.is_empty(), "automining job created")
	sim._complete_job(miner, ajob)
	_pchk(sim.world.has_designation_flag(75, 70, gz, SimWorld.DF_DIG | SimWorld.DF_AUTOMINE), "automining neighbour same ore marked")
	_pchk(not _pjob_at(sim, "mine", 75, 70).is_empty(), "automining neighbour job created")
	_pchk(not sim.world.has_designation_flag(74, 71, gz, SimWorld.DF_DIG), "automining granite neighbour not marked")
	print("M1_PRIORITY_GATE ", "PASS" if _pfails == 0 else "FAIL", " PARTIAL fails=", _pfails)
	return _pfails
func _m1_yield_chain() -> int:

	var fails := 0
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(8505)
	var gz: int = sim.world.surface_z - 1
	var actor: Dictionary = sim.creatures[0] if not sim.creatures.is_empty() else {"id": 0, "name": "Gate"}
	# Soil/clay/sand/cave-moss: 20 tiles -> 0 items/resources/haul/announce.
	var soil_mats := [SimWorld.M_SOIL, SimWorld.M_CLAY, SimWorld.M_YELLOW_SAND, SimWorld.M_RED_SAND, SimWorld.M_WHITE_SAND, SimWorld.M_CAVE_MOSS]
	var items0: int = sim.items.size()
	var stone0: int = int(sim.resources["stone"])
	var jobs0: int = sim.jobs.size()
	var ann0: int = sim.announcements.size()
	for n in range(20):
		_yield_mine(sim, actor, 10 + (n % 10) * 2, 10 + (n / 10) * 2, gz, soil_mats[n % soil_mats.size()], 9000 + n)
	if sim.items.size() != items0: fails += 1; print("FAIL soil items ", sim.items.size() - items0)
	if int(sim.resources["stone"]) != stone0: fails += 1; print("FAIL soil resources")
	if sim.jobs.size() != jobs0: fails += 1; print("FAIL soil haul jobs ", sim.jobs.size() - jobs0)
	if sim.announcements.size() != ann0: fails += 1; print("FAIL soil announcements ", sim.announcements.size() - ann0)
	# Layer stone granite: 400 seeded -> bounded band around interim 25%.
	var items1: int = sim.items.size()
	var stone1: int = int(sim.resources["stone"])
	for n in range(400):
		_yield_mine(sim, actor, 10 + (n % 40) * 2, 30 + (n / 40) * 2, gz, SimWorld.M_GRANITE, 10000 + n)
	var spawns: int = sim.items.size() - items1
	if spawns < 60 or spawns > 140: fails += 1; print("FAIL stone rate spawns=", spawns)
	if int(sim.resources["stone"]) - stone1 != spawns: fails += 1; print("FAIL stone resources != spawns")
	# Aquifer damp: adjacent FLAG_AQUIFER -> damp, no fluid needed.
	var ax := 100; var ay := 100
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			sim.world.set_fluid(ax + dx, ay + dy, gz, SimWorld.F_NONE, 0)
			var ni: int = sim.world.idx(ax + dx, ay + dy, gz)
			sim.world.tile_flags[ni] = sim.world.tile_flags[ni] & ~SimWorld.FLAG_AQUIFER
	sim.world.set_fluid(ax, ay, gz + 1, SimWorld.F_NONE, 0)
	if bool(sim.world.check_warm_damp_stone(ax, ay, gz)["damp"]): fails += 1; print("FAIL damp without aquifer/fluid")
	var fi: int = sim.world.idx(ax + 1, ay, gz)
	sim.world.tile_flags[fi] = sim.world.tile_flags[fi] | SimWorld.FLAG_AQUIFER
	if not bool(sim.world.check_warm_damp_stone(ax, ay, gz)["damp"]): fails += 1; print("FAIL aquifer adjacent not damp")
	print("M1_YIELD_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails, " soil20_spawns=", sim.items.size() - items0 - spawns, " stone400_spawns=", spawns)
	return fails
func _init() -> void:
	var fails:=0
	var chk:=func(c:bool,m:String)->void:
		if not c: fails+=1; print("FAIL ",m)
	var cat:=TypedSearchNumeric.catalogue()
	chk.call(cat.size()==8,"seed rows 8")
	chk.call(TypedSearchNumeric.has_search("legends"),"legends search")
	chk.call(not TypedSearchNumeric.has_search("manager_order"),"manager disabled no evidence")
	for s in ["units","stocks","military","nobles","health","justice","locations","trade","rooms","assignment"]:
		chk.call(TypedSearchNumeric.route_letter(s,"a")=="hotkey_or_nothing","no search "+s)
	# accented: unaccented must not match accented interim byte_exact
	chk.call(not TypedSearchNumeric.matches("legends","as","Ás"),"accented no magic match")
	chk.call(TypedSearchNumeric.matches("legends","ás","Ás"),"accented exact match")
	chk.call(TypedSearchNumeric.matches("legends","URIST","Urist"),"case insensitive")
	chk.call(TypedSearchNumeric.filter_rows("legends","ur",["Urist","Bomrek"]).size()==1,"filter")
	chk.call(TypedSearchNumeric.filter_rows("units","ur",["Urist","Bomrek"]).size()==2,"units unfiltered")
	# numeric bounds clamp/reject/esc/empty/plusminus
	var s:=TypedSearchNumeric.numeric_open("manager_quantity",5)
	s["text"]="99999"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==9999,"manager clamp max")
	s=TypedSearchNumeric.numeric_open("manager_quantity",5); s["text"]="0"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==1,"manager clamp min")
	s=TypedSearchNumeric.numeric_open("profile_bound",50); s["text"]="101"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==50,"profile reject above")
	s=TypedSearchNumeric.numeric_open("worldgen_seed",42); s["text"]="2147483648"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==42,"seed reject above")
	s=TypedSearchNumeric.numeric_open("stockpile_maximum",7); s["text"]="123"; s=TypedSearchNumeric.numeric_key(s,"esc")
	chk.call(int(s["value"])==7 and bool(s["cancelled"]),"esc restore")
	s=TypedSearchNumeric.numeric_open("export_width",80); s["text"]=""; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==80,"empty restore")
	s=TypedSearchNumeric.numeric_open("manager_quantity",9999); s=TypedSearchNumeric.numeric_key(s,"+")
	chk.call(str(s["text"])=="9999","plus no wrap")
	s=TypedSearchNumeric.numeric_open("worldgen_seed",42); s=TypedSearchNumeric.numeric_key(s,"+")
	chk.call(str(s["text"])=="42","seed plus inactive")
	s=TypedSearchNumeric.numeric_open("manager_quantity",5); s["text"]="007"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(str(s["text"])=="7","leading zeroes normalised")
	var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-8.4-typed-search-seed-1","VRF-8.4-typed-search-seed-2","VRF-8.4-typed-search-seed-3","VRF-8.4-typed-search-seed-4","VRF-8.4-numeric-bounds","VRF-8.4-numeric-plus-minus","VRF-8.4-numeric-seed","VRF-8.4-numeric-empty-esc"]:
		chk.call(reg.count("ID: "+id)==1,"register once "+id)
	# M1 Lane2 VRF-8.4-channel-ramp-stair-carving chain d/h/u/j/i/r/z:
	# menu entry -> main command -> sim flag+job -> execution shape.
	var sfails := 0
	var menu_src := FileAccess.get_file_as_string("res://scripts/menu_system.gd")
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	var rend_src := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for pair in [["u","up_stair"],["j","down_stair"],["i","ud_stair"],["r","up_ramp"],["z","remove_stairs"]]:
		if not menu_src.contains('"%s"' % pair[0]) or not menu_src.contains('"tool_%s"' % pair[1]):
			sfails += 1; print("FAIL stair menu ", pair)
		if not main_src.contains('"designate_%s"' % pair[1]):
			sfails += 1; print("FAIL stair command ", pair)
	if not rend_src.contains('sub_tool in ["mine", "up_stair", "down_stair", "ud_stair", "up_ramp"]'):
		sfails += 1; print("FAIL channel a-line guard")
	if not main_src.contains('sub_tool", "")) in ["mine", "up_stair", "down_stair", "ud_stair", "up_ramp"]'):
		sfails += 1; print("FAIL channel a-key guard")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(8404)
	var gz: int = sim.world.surface_z
	var actor: Dictionary = sim.creatures[0] if not sim.creatures.is_empty() else {"id": 0, "name": "Gate"}
	# [cmd, start_shape, flag, job_type, end_shape]
	var cases: Array = [
		["designate_mine", SimWorld.SHAPE_WALL, SimWorld.DF_DIG, "mine", SimWorld.SHAPE_FLOOR],
		["designate_channel", SimWorld.SHAPE_FLOOR, SimWorld.DF_CHANNEL, "channel", SimWorld.SHAPE_OPEN_SPACE],
		["designate_up_stair", SimWorld.SHAPE_WALL, SimWorld.DF_UP_STAIR, "dig_up_stair", SimWorld.SHAPE_STAIRS_UP],
		["designate_down_stair", SimWorld.SHAPE_FLOOR, SimWorld.DF_DOWN_STAIR, "dig_down_stair", SimWorld.SHAPE_STAIRS_DOWN],
		["designate_ud_stair", SimWorld.SHAPE_WALL, SimWorld.DF_UD_STAIR, "dig_ud_stair", SimWorld.SHAPE_STAIRS_UPDOWN],
		["designate_up_ramp", SimWorld.SHAPE_WALL, SimWorld.DF_UP_RAMP, "dig_up_ramp", SimWorld.SHAPE_RAMP],
		["designate_remove_stairs", SimWorld.SHAPE_STAIRS_UP, SimWorld.DF_REMOVE_STAIRS, "remove_stairs", SimWorld.SHAPE_FLOOR],
	]
	for ci in cases.size():
		var cs: Array = cases[ci]
		var gx: int = 88 + ci * 2
		var gy: int = 88
		for dx in range(-1, 2):
			for dy in range(-1, 2):
				sim.world.set_fluid(gx + dx, gy + dy, gz, SimWorld.F_NONE, 0)
		sim.world.set_fluid(gx, gy, gz + 1, SimWorld.F_NONE, 0)
		sim.world.set_shape(gx, gy, gz, int(cs[1]))
		sim.world.set_material(gx, gy, gz, SimWorld.M_GRANITE)
		sim.world.set_revealed(gx, gy, gz, true)
		sim._apply_input_command({"type": str(cs[0]), "x": gx, "y": gy, "z": gz, "priority": 4})
		var gi: int = sim.world.idx(gx, gy, gz)
		if (sim.world.designation[gi] & int(cs[2])) == 0:
			sfails += 1; print("FAIL stair flag ", cs[0])
		var job: Dictionary = {}
		for j in sim.jobs:
			if str(j["type"]) == str(cs[3]) and int(j["x"]) == gx and int(j["y"]) == gy and not bool(j["done"]):
				job = j
		if job.is_empty():
			sfails += 1; print("FAIL stair job ", cs[0]); continue
		sim._complete_job(actor, job)
		if sim.world.shape[gi] != int(cs[4]):
			sfails += 1; print("FAIL stair shape ", cs[0], " got ", sim.world.shape[gi], " want ", cs[4])
		if (sim.world.designation[gi] & int(cs[2])) != 0:
			sfails += 1; print("FAIL stair flag not cleared ", cs[0])
	# M1 Lane2 VRF-8.4 z-link: completion creates/converts paired tile and
	# find_path crosses carved stair/channel/ramp links both directions.
	var zfails := 0
	var zsetup := func(cx: int, cy: int) -> void:
		for zz in [gz - 1, gz, gz + 1]:
			for dx in range(-2, 3):
				for dy in range(-2, 3):
					sim.world.set_shape(cx + dx, cy + dy, zz, SimWorld.SHAPE_FLOOR)
					sim.world.set_material(cx + dx, cy + dy, zz, SimWorld.M_GRANITE)
					sim.world.set_fluid(cx + dx, cy + dy, zz, SimWorld.F_NONE, 0)
					sim.world.set_flora(cx + dx, cy + dy, zz, SimWorld.FLORA_NONE)
					sim.world.set_revealed(cx + dx, cy + dy, zz, true)
					var ti: int = sim.world.idx(cx + dx, cy + dy, zz)
					sim.world.tile_flags[ti] = sim.world.tile_flags[ti] & ~SimWorld.FLAG_AQUIFER
	var zjob := func(jtype: String, jx: int, jy: int, jz: int) -> Dictionary:
		for j in sim.jobs:
			if str(j["type"]) == jtype and int(j["x"]) == jx and int(j["y"]) == jy and int(j["z"]) == jz and not bool(j["done"]):
				return j
		return {}
	var zpath := func(ax: int, ay: int, az: int, bx: int, by: int, bz: int) -> bool:
		var path: Array = sim.find_path(ax, ay, az, bx, by, bz)
		if path.is_empty():
			return false
		var last: Array = path[path.size() - 1]
		return int(last[0]) == bx and int(last[1]) == by and int(last[2]) == bz
	# down stair: floor gz, wall below -> up leg below, path both ways
	zsetup.call(60, 60)
	sim.world.set_shape(60, 60, gz - 1, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_down_stair", "x": 60, "y": 60, "z": gz, "priority": 4})
	var dj: Dictionary = zjob.call("dig_down_stair", 60, 60, gz)
	if dj.is_empty(): zfails += 1; print("FAIL zlink down job")
	else: sim._complete_job(actor, dj)
	if sim.world.shape[sim.world.idx(60, 60, gz - 1)] != SimWorld.SHAPE_STAIRS_UP: zfails += 1; print("FAIL zlink down paired up")
	if not sim.world.can_move_between_z(60, 60, gz, gz - 1): zfails += 1; print("FAIL zlink down can_move")
	if not zpath.call(59, 60, gz, 59, 60, gz - 1): zfails += 1; print("FAIL zlink down path down")
	if not zpath.call(59, 60, gz - 1, 59, 60, gz): zfails += 1; print("FAIL zlink down path up")
	# up stair: wall gz-1, floor above -> down leg above
	zsetup.call(70, 60)
	sim.world.set_shape(70, 60, gz - 1, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_up_stair", "x": 70, "y": 60, "z": gz - 1, "priority": 4})
	var uj: Dictionary = zjob.call("dig_up_stair", 70, 60, gz - 1)
	if uj.is_empty(): zfails += 1; print("FAIL zlink up job")
	else: sim._complete_job(actor, uj)
	if sim.world.shape[sim.world.idx(70, 60, gz)] != SimWorld.SHAPE_STAIRS_DOWN: zfails += 1; print("FAIL zlink up paired down")
	if not zpath.call(69, 60, gz - 1, 69, 60, gz): zfails += 1; print("FAIL zlink up path up")
	if not zpath.call(69, 60, gz, 69, 60, gz - 1): zfails += 1; print("FAIL zlink up path down")
	# UD stair: wall gz, wall below, floor above -> both legs, 2-level path
	zsetup.call(80, 60)
	sim.world.set_shape(80, 60, gz, SimWorld.SHAPE_WALL)
	sim.world.set_shape(80, 60, gz - 1, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_ud_stair", "x": 80, "y": 60, "z": gz, "priority": 4})
	var ij: Dictionary = zjob.call("dig_ud_stair", 80, 60, gz)
	if ij.is_empty(): zfails += 1; print("FAIL zlink ud job")
	else: sim._complete_job(actor, ij)
	if sim.world.shape[sim.world.idx(80, 60, gz - 1)] != SimWorld.SHAPE_STAIRS_UP: zfails += 1; print("FAIL zlink ud paired up")
	if sim.world.shape[sim.world.idx(80, 60, gz + 1)] != SimWorld.SHAPE_STAIRS_DOWN: zfails += 1; print("FAIL zlink ud paired down")
	if not zpath.call(79, 60, gz - 1, 79, 60, gz + 1): zfails += 1; print("FAIL zlink ud path up2")
	if not zpath.call(79, 60, gz + 1, 79, 60, gz - 1): zfails += 1; print("FAIL zlink ud path down2")
	# channel: floor gz, wall below -> ramp below, adjacent-upper edge
	zsetup.call(90, 60)
	sim.world.set_shape(90, 60, gz - 1, SimWorld.SHAPE_WALL)
	sim._apply_input_command({"type": "designate_channel", "x": 90, "y": 60, "z": gz, "priority": 4})
	var hj: Dictionary = zjob.call("channel", 90, 60, gz)
	if hj.is_empty(): zfails += 1; print("FAIL zlink channel job")
	else: sim._complete_job(actor, hj)
	if sim.world.shape[sim.world.idx(90, 60, gz - 1)] != SimWorld.SHAPE_RAMP: zfails += 1; print("FAIL zlink channel ramp")
	if not sim.world.can_move_ramp_edge(89, 60, gz, 90, 60, gz - 1): zfails += 1; print("FAIL zlink channel edge down")
	if not sim.world.can_move_ramp_edge(90, 60, gz - 1, 89, 60, gz): zfails += 1; print("FAIL zlink channel edge up")
	if not zpath.call(89, 60, gz, 89, 60, gz - 1): zfails += 1; print("FAIL zlink channel path down")
	if not zpath.call(89, 60, gz - 1, 89, 60, gz): zfails += 1; print("FAIL zlink channel path up")
	# up ramp carve: wall gz-1, open above -> adjacent-upper edge
	zsetup.call(100, 60)
	sim.world.set_shape(100, 60, gz - 1, SimWorld.SHAPE_WALL)
	sim.world.set_shape(100, 60, gz, SimWorld.SHAPE_OPEN_SPACE)
	sim.world.set_material(100, 60, gz, SimWorld.M_AIR)
	sim._apply_input_command({"type": "designate_up_ramp", "x": 100, "y": 60, "z": gz - 1, "priority": 4})
	var rj: Dictionary = zjob.call("dig_up_ramp", 100, 60, gz - 1)
	if rj.is_empty(): zfails += 1; print("FAIL zlink ramp job")
	else: sim._complete_job(actor, rj)
	if sim.world.shape[sim.world.idx(100, 60, gz - 1)] != SimWorld.SHAPE_RAMP: zfails += 1; print("FAIL zlink ramp shape")
	if not zpath.call(99, 60, gz - 1, 99, 60, gz): zfails += 1; print("FAIL zlink ramp path up")
	if not zpath.call(99, 60, gz, 99, 60, gz - 1): zfails += 1; print("FAIL zlink ramp path down")
	sfails += zfails
	sfails += _m1_priority_chain()
	sfails += _m1_yield_chain()
	print("ZLINK_CHAIN ", "PASS" if zfails == 0 else "FAIL", " PARTIAL zlink_fails=", zfails, " cases=5")
	print("STAIR_CHAIN ", "PASS" if sfails == 0 else "FAIL", " PARTIAL stair_fails=", sfails, " cases=", cases.size())
	print("PROMPT_8_4_GATE ","PASS" if sfails==0 else "FAIL"," PARTIAL fails=",fails," stair_fails=",sfails," seed_rows=",cat.size())
	quit(1 if sfails else 0)
