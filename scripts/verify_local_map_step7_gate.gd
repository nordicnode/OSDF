extends SceneTree
## Vertical slice Step 7 gate PASS PARTIAL (local map from fields)
const WorldGen = preload("res://scripts/world_generation.gd")
const Owner = preload("res://scripts/local_map_fields.gd")
const SiteSel = preload("res://scripts/site_selection.gd")

func _count(w, mat: int, z0: int, z1: int) -> int:
	var n := 0
	for z in range(z0, z1 + 1):
		for y in range(w.height):
			for x in range(w.width):
				if w.material[w.idx(x, y, z)] == mat: n += 1
	return n

func _init() -> void:
	var fails: Array = []
	for k in ["temp_scale_evidenced", "hill_fraction_evidenced",
			"vein_counts_evidenced", "fauna_pools_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)
	var params: Dictionary = WorldGen.basic_params(
		{"size_idx": 2, "history_idx": 0, "civs_idx": 2,
		"sites_idx": 2, "beasts_idx": 2, "savagery_idx": 2,
		"minerals_idx": 2})
	var section: Dictionary = WorldGen.record_section(
		WorldGen.generate(params, 4242))
	var b: Dictionary = SiteSel.bundle(section)
	var cur: Vector2i = SiteSel.initial_cursor(b)
	var prof: Dictionary = Owner.profile(section, cur.x, cur.y)
	if prof.is_empty(): fails.append("profile empty")
	if prof != Owner.profile(section, cur.x, cur.y):
		fails.append("profile deterministic")
	# Rect position is a relief input (staged controls: same
	# tile, rect moved, range 2->9; same rect repeat identical).
	var rect_ranges := {}
	for rx in range(0, 13, 3):
		for ry in range(0, 13, 3):
			var rp: Dictionary = Owner.profile(section, cur.x, cur.y,
				{"rect_x": rx, "rect_y": ry, "rect_w": 4, "rect_h": 4})
			if int(rp.get("rect_x", -1)) != rx or int(rp.get("rect_y", -1)) != ry:
				fails.append("profile rect fields returned")
			if rp != Owner.profile(section, cur.x, cur.y,
					{"rect_x": rx, "rect_y": ry, "rect_w": 4, "rect_h": 4}):
				fails.append("profile rect deterministic")
			rect_ranges[int(rp["relief_range"])] = true
	print("CENSUS rect relief ranges=", rect_ranges.keys())
	if rect_ranges.size() < 2:
		fails.append("rect position must vary relief range: " + str(rect_ranges))
	# Profile agrees with Step 3 readout exactly.
	var r: Dictionary = SiteSel.readout(b, cur.x, cur.y)
	var g: Dictionary = r["geology"]
	for pair in [["soil", "soil"], ["flux", "flux"],
			["shallow_metals", "shallow_metals"],
			["deep_metals", "deep_metals"], ["aquifer", "aquifer"],
			["clay", "clay"]]:
		if prof[pair[0]] != g[pair[1]]:
			fails.append("profile/readout " + pair[0])
	if (str(prof["river_kind"]) != "none") != bool(g["river"]):
		fails.append("river fact honoured")
	for sp in prof["fauna_pool"]:
		if not CreatureTable.has_species(str(sp)):
			fails.append("fauna species exists " + str(sp))

	# Field -> map: two opposed synthetic profiles, same seed.
	var base := {"embark_blocks_x": 2, "embark_blocks_y": 2,
		"world_seed": 99, "primary_biome": "temperate_grassland"}
	var wet: Dictionary = prof.duplicate(true)
	wet.merge({"river_kind": "river", "aquifer": 2, "flux": true,
		"clay": true, "shallow_metals": 2, "deep_metals": 2,
		"soil": 3, "hill_fraction": 0.0, "temp_c": 30.0,
		"alignment": "evil", "flora_scale": 1.2}, true)
	var dry: Dictionary = prof.duplicate(true)
	dry.merge({"river_kind": "none", "aquifer": 0, "flux": false,
		"clay": false, "shallow_metals": 0, "deep_metals": 0,
		"soil": 0, "hill_fraction": 0.0, "temp_c": -10.0,
		"alignment": "neutral", "flora_scale": 1.2}, true)
	var pw: Dictionary = base.duplicate(true)
	pw["local_map"] = wet; pw["soil_levels"] = 3
	var pd: Dictionary = base.duplicate(true)
	pd["local_map"] = dry; pd["soil_levels"] = 0
	var ww = SimWorld.new(pw); ww.generate(SeededRng.new(99, 1))
	var wd = SimWorld.new(pd); wd.generate(SeededRng.new(99, 1))
	# Determinism: regenerate wet, identical surface materials.
	var ww2 = SimWorld.new(pw); ww2.generate(SeededRng.new(99, 1))
	var same := true
	for i in range(ww.width * ww.height):
		var j: int = ww.surface_z * ww.width * ww.height + i
		if ww.material[j] != ww2.material[j] \
				or ww.fluid_type[j] != ww2.fluid_type[j]:
			same = false
	if not same: fails.append("map deterministic per seed+profile")
	# River present only when reported.
	var river_w := 0; var river_d := 0
	for y in range(ww.height):
		for x in range(ww.width):
			if ww.fluid_type[ww.idx(x, y, ww.surface_z)] == SimWorld.F_WATER:
				river_w += 1
			if wd.fluid_type[wd.idx(x, y, wd.surface_z)] == SimWorld.F_WATER:
				river_d += 1
	if river_w == 0: fails.append("river generated")
	if river_d != 0: fails.append("no river when none reported")
	if ww.river_inflow_tiles.is_empty(): fails.append("river inflow")
	# Aquifer flagged only when reported; heavy = 2 layers.
	var aq_layers := {}
	for z in range(ww.depth):
		for y in range(ww.height):
			for x in range(ww.width):
				if ww.tile_flags[ww.idx(x, y, z)] & SimWorld.FLAG_AQUIFER:
					aq_layers[z] = true
	for z in range(wd.depth):
		for y in range(wd.height):
			for x in range(wd.width):
				if wd.tile_flags[wd.idx(x, y, z)] & SimWorld.FLAG_AQUIFER:
					fails.append("aquifer when none reported")
	# M1 Lane2 VRF-5.3: aquifer only genuine materials (soil/sandstone);
	# wet profile boundary second layer is clay, so heavy may be 1 layer.
	if aq_layers.is_empty() or aq_layers.size() > 2: fails.append("heavy aquifer 1-2 genuine layers")
	for z in range(ww.depth):
		for y in range(ww.height):
			for x in range(ww.width):
				var ai: int = ww.idx(x, y, z)
				if (ww.tile_flags[ai] & SimWorld.FLAG_AQUIFER) and ww.material[ai] not in [SimWorld.M_SOIL, SimWorld.M_SANDSTONE]:
					fails.append("aquifer on non-aquifer material")
	# Flux limestone + clay only when reported.
	if _count(ww, SimWorld.M_LIMESTONE, ww.z_stone_min, ww.z_stone_max) == 0:
		fails.append("flux limestone present")
	if _count(wd, SimWorld.M_LIMESTONE, wd.z_stone_min, wd.z_stone_max) != 0:
		fails.append("no limestone without flux")
	if _count(ww, SimWorld.M_CLAY, ww.z_soil_min, ww.z_soil_max) == 0:
		fails.append("clay present")
	if wd.soil_levels != 0 or wd.surface_z != wd.z_stone_max + 1:
		fails.append("zero soil honoured")
	# Metals: veins only in reported zones.
	var ore_mats := [SimWorld.M_IRON_ORE, SimWorld.M_GOLD_ORE,
		SimWorld.M_NATIVE_COPPER, SimWorld.M_MALACHITE,
		SimWorld.M_GALENA, SimWorld.M_COBALTITE, SimWorld.M_GARNIERITE]
	var ore_w := 0; var ore_d := 0
	for m in ore_mats:
		ore_w += _count(ww, m, ww.z_cavern_min, ww.z_stone_max)
		ore_d += _count(wd, m, wd.z_cavern_min, wd.z_stone_max)
	if ore_w == 0: fails.append("metal veins present")
	if ore_d != 0: fails.append("no metal veins when none reported")
	# Temperature from field.
	var tw: int = ww.temperature[ww.idx(ww.camp_x, ww.camp_y, ww.surface_z)]
	var td: int = wd.temperature[wd.idx(wd.camp_x, wd.camp_y, wd.surface_z)]
	if tw <= td: fails.append("surface temp follows field")
	# Evil flora substitution present only on evil profile.
	var evil_flora := 0
	for y in range(ww.height):
		for x in range(ww.width):
			var f: int = ww.flora[ww.idx(x, y, ww.surface_z)]
			if f == SimWorld.FLORA_BLOOD_THORN \
					or f == SimWorld.FLORA_GLUMPRONG:
				evil_flora += 1
	if evil_flora == 0: fails.append("evil flora present")
	# Depth zeros honoured: no caverns/magma/underworld strata.
	var pz: Dictionary = base.duplicate(true)
	pz["local_map"] = dry
	pz.merge({"cavern_levels": 0, "magma_levels": 0,
		"underworld_levels": 0, "soil_levels": 1}, true)
	var wz = SimWorld.new(pz); wz.generate(SeededRng.new(99, 1))
	if wz.cavern_levels != 0 or wz.magma_levels != 0 \
			or wz.underworld_levels != 0:
		fails.append("depth zeros honoured")
	if _count(wz, SimWorld.M_SLADE, 0, wz.surface_z - 1) != 0:
		fails.append("no underworld when bottom off")
	if _count(wz, SimWorld.M_OBSIDIAN, 0, wz.surface_z - 1) != 0:
		fails.append("no magma sea when bottom off")

	if fails.is_empty():
		print("verify_local_map_step7_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		print("verify_local_map_step7_gate FAIL PARTIAL")
		quit(1)
