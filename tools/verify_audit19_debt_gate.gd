extends SceneTree
## Audit19 PARTIAL debt gate PASS PARTIAL.
## Welcome wrap exact; fruit prints exact shipped raws; relief
## biome-dependent span (forest/grassland 3 levels, desert/
## badlands/savanna 4, staged audit19b), slope dz only 0/+-1,
## hilltop flora planted, dense-forest flora % vs staged
## broadleaf tree 3.04 sapling 4.63 shrub 8.54. PARTIAL: one
## staged site per biome, heightfield shape interim.
const Intro = preload("res://scripts/fortress_intro.gd")
const Glyph = preload("res://scripts/glyph_table.gd")

func _init() -> void:
	var fails: Array = []
	var lines := Intro.body_lines("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled", 190, 196)
	if lines.size() != 5: fails.append("welcome 5 lines")
	if lines.size() > 0 and not lines[0].ends_with("glory of"): fails.append("welcome para1 break")
	if lines.size() > 2 and not lines[2].ends_with("before winter"): fails.append("welcome para2 break")
	if lines.size() > 3 and not lines[3].begins_with("entombs"): fails.append("welcome para2 line2")
	# Fruit prints: plum magenta % 120k-200k, apple bright red,
	# flowers 60k-119999, leaves yellow 210k / bright red 240k.
	var plum: Dictionary = Glyph.tree_print(31, 150000)
	if int(plum["glyph"]) != 37 or int(plum["fg"]) != CP437.MAGENTA: fails.append("plum fruit magenta %")
	var apple: Dictionary = Glyph.tree_print(32, 150000)
	if int(apple["glyph"]) != 37 or int(apple["fg"]) != CP437.LIGHT_RED: fails.append("apple fruit bright red %")
	var flower: Dictionary = Glyph.tree_print(31, 90000)
	if int(flower["glyph"]) != 5 or int(flower["fg"]) != CP437.WHITE: fails.append("plum flower white")
	if int(Glyph.tree_print(31, 220000)["fg"]) != CP437.YELLOW: fails.append("fruit leaves yellow autumn")
	if int(Glyph.tree_print(31, 250000)["fg"]) != CP437.LIGHT_RED: fails.append("fruit leaves bright red autumn")
	var straw: Dictionary = Glyph.tree_print(2, 150000)
	if int(straw["glyph"]) != 37 or int(straw["fg"]) != CP437.LIGHT_RED: fails.append("strawberry fruit")
	# Relief + ponds census on default embark world.
	var sim = Simulation.new(1337, {"primary_biome": "temperate_grassland", "embark_blocks_x": 4, "embark_blocks_y": 4})
	var w = sim.world
	var hill_top := 0
	var hill_wall2 := 0
	var pond := 0
	var rim := 0
	var fruit_trees := 0
	for y in range(w.height):
		for x in range(w.width):
			var i2: int = w.idx(x, y, w.surface_z + 2)
			if w.shape[i2] == SimWorld.SHAPE_FLOOR or w.shape[i2] == SimWorld.SHAPE_RAMP: hill_top += 1
			if w.shape[i2] == SimWorld.SHAPE_WALL: hill_wall2 += 1
			var i0: int = w.idx(x, y, w.surface_z)
			if w.fluid_type[i0] == SimWorld.F_WATER and w.biome_id[i0] != SimWorld.BIOME_RIVERBANK: pond += 1
			if w.material[i0] == SimWorld.M_SOIL or w.material[i0] == SimWorld.M_YELLOW_SAND: rim += 1
			if w.flora[i0] >= 31 and w.flora[i0] <= 36: fruit_trees += 1
	# Relief: genuine staged range 3 levels total, mostly one step.
	var max_ground := 0
	var trees_n := 0
	var species_n := {}
	for y2 in range(w.height):
		for x2 in range(w.width):
			for z2 in range(w.depth - 1, w.surface_z - 1, -1):
				var ii: int = w.idx(x2, y2, z2)
				if w.shape[ii] == SimWorld.SHAPE_FLOOR or w.shape[ii] == SimWorld.SHAPE_RAMP:
					max_ground = maxi(max_ground, z2 - w.surface_z); break
			var fl2: int = w.flora[w.idx(x2, y2, w.surface_z)]
			if GlyphTable.is_flora_tree(fl2):
				trees_n += 1; species_n[fl2] = int(species_n.get(fl2, 0)) + 1
	print("CENSUS max_ground=", max_ground, " trees=", trees_n, " species=", species_n)
	if max_ground > 2: fails.append("relief exceeds 3 levels")
	# Species shares near-equal (staged 117-141 of 982, willow 59).
	for sp in species_n:
		if int(sp) != 8 and trees_n > 0 and float(species_n[sp]) / float(trees_n) > 0.22:
			fails.append("species share too high " + str(sp))
	# Native surnames, no English compounds.
	for sn in Simulation.SURNAMES:
		for eng in ["Iron", "Stone", "Deep", "Copper", "Granite", "Oak", "Amber", "Slate", "Gold", "Coal", "pick", "beard", "delve", "vein", "helm", "hall", "cask", "hammer", "forge", "hearth"]:
			if str(sn).contains(eng): fails.append("english surname " + str(sn))
	# Dense-forest flora + desert relief vs staged genuine.
	for biome in ["dense_forest", "desert", "temperate_grassland", "tundra"]:
		var sim2 = Simulation.new(1337, {"primary_biome": biome, "embark_blocks_x": 4, "embark_blocks_y": 4})
		var w2 = sim2.world
		var cols2: float = float(w2.width * w2.height)
		var tr2 := 0; var sap2 := 0; var sh2 := 0; var maxg2 := 0; var hill_flora := 0
		var grounds2 := {}
		for y3 in range(w2.height):
			for x3 in range(w2.width):
				var gz3: int = w2.surface_z
				for z3 in range(w2.depth - 1, w2.surface_z - 1, -1):
					var ii3: int = w2.idx(x3, y3, z3)
					if w2.shape[ii3] == SimWorld.SHAPE_FLOOR or w2.shape[ii3] == SimWorld.SHAPE_RAMP:
						gz3 = z3; break
				grounds2[y3 * w2.width + x3] = gz3
				maxg2 = maxi(maxg2, gz3 - w2.surface_z)
				var fl3: int = w2.flora[w2.idx(x3, y3, gz3)]
				if GlyphTable.is_flora_tree(fl3): tr2 += 1
				elif fl3 == SimWorld.FLORA_SAPLING: sap2 += 1
				elif fl3 != SimWorld.FLORA_NONE: sh2 += 1
				if gz3 > w2.surface_z and fl3 != SimWorld.FLORA_NONE: hill_flora += 1
		var slope2 := 0
		for y4 in range(w2.height):
			for x4 in range(w2.width):
				if x4 + 1 < w2.width and absi(int(grounds2[y4 * w2.width + x4 + 1]) - int(grounds2[y4 * w2.width + x4])) >= 2: slope2 += 1
				if y4 + 1 < w2.height and absi(int(grounds2[(y4 + 1) * w2.width + x4]) - int(grounds2[y4 * w2.width + x4])) >= 2: slope2 += 1
		print("CENSUS ", biome, " tree%=", snappedf(100.0 * tr2 / cols2, 0.01), " sap%=", snappedf(100.0 * sap2 / cols2, 0.01),
			" shrub%=", snappedf(100.0 * sh2 / cols2, 0.01), " max_ground=", maxg2, " hill_flora=", hill_flora, " slope2=", slope2)
		if slope2 > 0: fails.append(biome + " slope dz>=2 (genuine none)")
		if biome == "dense_forest":
			if maxg2 > 2: fails.append("forest relief exceeds 3 levels")
			if hill_flora <= 0: fails.append("hilltop flora planted")
			var tp: float = 100.0 * tr2 / cols2; var sp: float = 100.0 * sap2 / cols2; var shp: float = 100.0 * sh2 / cols2
			if tp < 2.2 or tp > 4.0: fails.append("forest tree% vs staged 3.04: " + str(tp))
			if sp < 3.4 or sp > 6.0: fails.append("forest sapling% vs staged 4.63: " + str(sp))
			if shp < 6.8 or shp > 10.5: fails.append("forest shrub% vs staged 8.54: " + str(shp))
		elif biome == "desert":
			if maxg2 != 3: fails.append("desert/badlands relief must span 4 levels, max_ground=" + str(maxg2))
		elif biome == "temperate_grassland":
			var tp2: float = 100.0 * tr2 / cols2; var shp2: float = 100.0 * sh2 / cols2
			if tp2 < 0.3 or tp2 > 1.1: fails.append("grassland tree% vs staged 0.54: " + str(tp2))
			if shp2 < 0.7 or shp2 > 2.0: fails.append("grassland shrub% vs staged 1.15: " + str(shp2))
		else: # tundra staged flat, zero trees
			if maxg2 != 0: fails.append("tundra relief must be flat 1 level, max_ground=" + str(maxg2))
			if tr2 != 0: fails.append("tundra trees must be zero, staged")
	print("CENSUS hill_top2=", hill_top, " hill_wall2=", hill_wall2, " pond=", pond, " soil_sand=", rim, " fruit_trees=", fruit_trees)
	if hill_top + hill_wall2 <= 0: fails.append("relief reaches +2")
	if pond <= 0: fails.append("murky ponds present")
	if rim <= 0: fails.append("soil/sand rims present")
	if fails.is_empty():
		print("PASS PARTIAL audit19 debt gate")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
