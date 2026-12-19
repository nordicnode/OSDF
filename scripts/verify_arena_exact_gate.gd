extends SceneTree
## Arena exact-audit gate: 144x144x9 layout census measured live from
## DF 0.47.05 (2026-12-18), build counts, side/conflict cycles.
const Arena = preload("res://scripts/arena_layout.gd")

func _init() -> void:
	var fails := 0
	var expected := {
		-4: {"P": 19854, ".": 711, "R": 128, "C": 43},
		-3: {"P": 18442, ".": 1042, "#": 979, "R": 150, "W": 108, "L": 9, "l": 3, "w": 3},
		-2: {"P": 17439, ".": 1702, "#": 1078, "R": 193, "L": 162, "W": 144, "l": 9, "w": 9},
		-1: {"L": 5726, "W": 5017, "#": 4672, "P": 4508, ".": 708, "R": 56, "l": 20, "w": 20, "+": 9},
		0: {"#": 14742, ".": 3570, "g": 833, "P": 640, ",": 448, "~": 420, "R": 79, "T": 4},
		1: {"#": 19571, ".": 785, "P": 223, "F": 98, "R": 59},
		2: {"#": 20404, "P": 176, ".": 113, "R": 43},
		3: {"#": 20478, "P": 107, ".": 107, "R": 28, "F": 16},
		4: {"#": 20527, ".": 209},
	}
	var census: Dictionary = Arena.census()
	for rel_z in range(-4, 5):
		var rows: Array[String] = Arena.level_rows(rel_z)
		if rows.size() != 144:
			fails += 1
			print("rows ", rel_z, " ", rows.size())
		for row in rows:
			if row.length() != 144:
				fails += 1
				print("rowlen ", rel_z, " ", row.length())
				break
		var got: Dictionary = census[rel_z]
		var want: Dictionary = expected[rel_z]
		if got.size() != want.size():
			fails += 1
			print("census keys ", rel_z, " ", got)
		for k in want:
			if int(got.get(k, 0)) != int(want[k]):
				fails += 1
				print("census ", rel_z, " ", k, " got ", got.get(k, 0), " want ", want[k])
	if Arena.side_label(0) != "Independent" or Arena.side_label(99) != "#99":
		fails += 1
	if Arena.cycle_side(0, -1) != 99 or Arena.cycle_side(99, 1) != 0 or Arena.cycle_side(0, 1) != 1:
		fails += 1
	if Arena.CONFLICT_LEVELS != ["No Quarter", "Lethal", "Non-lethal", "Brawl", "Training", "Horseplay", "Encounter"]:
		fails += 1
	if Arena.cycle_conflict(0, -1) != 6 or Arena.cycle_conflict(6, 1) != 0:
		fails += 1
	# Build into a real Simulation and census the world arrays.
	var sim := Simulation.new(4705, {"embark_blocks_x": 3, "embark_blocks_y": 3, "sky_levels": 4, "soil_levels": 1, "stone_levels": 2, "cavern_levels": 2, "magma_levels": 1, "underworld_levels": 1})
	var stats: Dictionary = Arena.build(sim)
	var w: SimWorld = sim.world
	if w.width != 144 or w.height != 144:
		fails += 1
	if sim.creatures.size() != 0 or sim.items.size() != 0 or sim.buildings.size() != 0:
		fails += 1
		print("occupants ", sim.creatures.size(), " ", sim.items.size(), " ", sim.buildings.size())
	var water := 0
	var magma := 0
	var trees := 0
	for rel_z in range(-4, 5):
		var z: int = w.surface_z + rel_z
		for y in range(144):
			for x in range(144):
				var ti: int = w.idx(x, y, z)
				if w.fluid_depth[ti] == 7 and w.fluid_type[ti] == SimWorld.F_WATER:
					water += 1
				if w.fluid_depth[ti] == 7 and w.fluid_type[ti] == SimWorld.F_MAGMA:
					magma += 1
				if w.flora[ti] != SimWorld.FLORA_NONE:
					trees += 1
	# W+w+plus across levels: 108+3 + 144+9 + 5017+20+9 = 5310
	if water != 5310:
		fails += 1
		print("water ", water)
	# L+l: 9+3 + 162+9 + 5726+20 = 5929
	if magma != 5929:
		fails += 1
		print("magma ", magma)
	if trees != 4:
		fails += 1
		print("trees ", trees)
	print("verify_arena_exact_gate ", "PASS" if fails == 0 else "FAIL", " fails=", fails, " stats=", stats, " water=", water, " magma=", magma)
	quit(1 if fails else 0)
