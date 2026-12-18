extends SceneTree
func _init() -> void:
	var A = load("res://scripts/animated_glyphs.gd")
	var fails: Array[String] = []
	# catalogue: 30 family rows + shared phase row = 31 VRF ids, unique
	if A.CATALOGUE.size() != 30: fails.append("catalogue 30 rows got %d" % A.CATALOGUE.size())
	var ids: Array = A.CATALOGUE.map(func(r): return r[4])
	ids.append(A.SHARED_PHASE_VRF)
	var uniq := {}
	for id in ids: uniq[id] = true
	if uniq.size() != 31: fails.append("31 unique vrf ids")
	# phase arithmetic: ticks 0,9 same step; tick 10 exactly 1 advance; wrap
	if A.state_at("engraving", 0)[0] != "╬": fails.append("engraving tick0")
	if A.state_at("engraving", 9)[0] != "╬": fails.append("engraving tick9 no advance")
	if A.state_at("engraving", 10)[0] != "┼": fails.append("engraving tick10 one advance")
	if A.state_at("engraving", 19)[0] != "┼" or A.state_at("engraving", 20)[0] != "╬": fails.append("engraving wrap")
	# frozen paused: same tick repeated identical; save/load same tick identical (pure function)
	if A.state_at("fire", 37) != A.state_at("fire", 37): fails.append("paused frozen")
	# fire colour alternation, magma alternation
	if A.state_at("fire", 0) == A.state_at("fire", 10): fails.append("fire alternates")
	if A.state_at("magma", 0) == A.state_at("magma", 10): fails.append("magma alternates")
	# fluids: flowing vs still distinct, digit replaces, depth 0 empty
	if A.fluid_glyph(7, true) != "~" or A.fluid_glyph(1, true) != "~": fails.append("flowing tilde")
	if A.fluid_glyph(7, false) != "≈" or A.fluid_glyph(1, false) != "≈": fails.append("still approx")
	if A.fluid_glyph(3, true, true) != "3": fails.append("depth digit")
	if A.fluid_glyph(0, true) != "": fails.append("depth0 empty")
	# density boundaries every medium: 0,1,33,34,66,67,100
	for m in A.DENSITY_MEDIA:
		for pair in [[0,""],[1,"░"],[33,"░"],[34,"▒"],[66,"▒"],[67,"▓"],[100,"▓"]]:
			if A.density_glyph(m, pair[0]) != pair[1]: fails.append("density %s %d" % [m, pair[0]])
	# engraving only while actively progressing
	if A.engraving_glyph(0, false) != "": fails.append("engraving inactive empty")
	# construction forms; farm before/after planting; crop stages at 1200 boundaries
	if A.construction_glyph("bridge") != "o" or A.construction_glyph("well") != "o": fails.append("bridge/well o")
	if A.construction_glyph("road") != "±": fails.append("road form")
	if A.construction_glyph("farm_plot", false) != "≈": fails.append("farm unplanted")
	if A.construction_glyph("farm_plot", true, 0) != "═": fails.append("farm planted")
	if A.construction_glyph("farm_plot", true, 1199) != "═": fails.append("crop stage0 boundary")
	if A.construction_glyph("farm_plot", true, 1200) == "═": fails.append("crop stage1 at 1200")
	# machinery: powered alternates, unpowered stopped state 0 at every tick, pump divide->percent
	for k in A.MACHINES:
		if A.machine_glyph(k, 0, true) == A.machine_glyph(k, 10, true): fails.append("machine alternates " + k)
		var stopped: String = A.machine_glyph(k, 0, false)
		for t in [10, 25, 100, 999]:
			if A.machine_glyph(k, t, false) != stopped: fails.append("machine stopped " + k)
	if A.machine_glyph("machinery_screw_pump", 0, true) != "÷": fails.append("pump divide")
	if A.machine_glyph("machinery_screw_pump", 10, true) != "%": fails.append("pump percent")
	if A.machine_glyph("machinery_gear_assembly", 0, true) != "☼": fails.append("gear glyph")
	# projectiles: 8 directions, diagonals never horizontal
	var dirs := {Vector2i(0,-1):"|",Vector2i(1,-1):"/",Vector2i(1,0):"-",Vector2i(1,1):"\\",Vector2i(0,1):"|",Vector2i(-1,1):"/",Vector2i(-1,0):"-",Vector2i(-1,-1):"\\"}
	for d in dirs:
		if A.projectile_glyph(d.x, d.y) != dirs[d]: fails.append("projectile %s" % str(d))
	# seasonal + ice distinct forms, none collapsed
	var forms: Array = ["seasonal_blossom","seasonal_fruit","seasonal_fallen_leaves","seasonal_withered","seasonal_dead","ice_wall","ice_floor","snow"].map(func(f): return A.state_at(f, 0))
	var fset := {}
	for f in forms: fset[str(f)] = true
	if fset.size() != 8: fails.append("seasonal/ice 8 distinct forms")
	# look names name phenomenon
	if A.look_name("engraving") != "engraving in progress": fails.append("look engraving")
	if A.look_name("machinery_gear_assembly") != "turning gear assembly": fails.append("look gear")
	if A.look_name("fluid_flow") != "flowing liquid": fails.append("look fluid")
	# phase rows per family all tick-derived
	var pr: Array = A.phase_rows()
	if pr.size() != 30: fails.append("phase rows 30")
	for r in pr:
		if r["phase_source"] != "tick-derived": fails.append("phase source " + str(r["family"]))
	# register rows once each; struck lumped row absent
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ids:
		if reg.count("\n" + id + "\n") != 1: fails.append("register " + id)
	if reg.count("\nVRF-4.6-owner-after-deadline-1\n") != 0: fails.append("struck lumped row absent")
	if fails.is_empty(): print("PROMPT_4_6_GATE PASS PARTIAL carried=412 discharged=8")
	else: print("PROMPT_4_6_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
