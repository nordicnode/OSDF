extends SceneTree
## Audit19 PARTIAL debt gate PASS PARTIAL.
## Welcome wrap exact g08 breaks; fruit/berry growth prints exact
## shipped raws; relief multi-level hill + ponds/soil rims census;
## autumn canopy colours present. Remaining PARTIAL: exact relief
## heightfield/flora rates vs genuine same-biome staged census.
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
