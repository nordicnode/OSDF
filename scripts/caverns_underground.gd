extends RefCounted
## Caverns / underground census surface owner
## (world-adventure census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario caverns-underground (base save
## region2-00125-04-01, paused, no advance, PASS 10/10):
## map 192x192x197, surface citizen z=175. Map features 13,
## none discovered: subterranean=7, layer=5, magma=0,
## water=0 (3x subterranean_from_layer "the cave",
## magma_core_from_layer, underworld_from_layer, cave, pit,
## 6x deep_special_tube "raw adamantine deposit"). Sampled
## tile census (stride 4, x16): water 73232, underground
## water 73152, magma liquid 0, magma-material 188736 with
## deepest magma z=5. Cavern z=4: open 35632, floor 1104,
## wall 0, water 0, magma 0 (open+floor 36736). Plants
## total 5412, underground 2393, min plant z=19; the 23
## underground species below sum exactly to 2393. Cavern
## flora z=23 with 218 plants on that z. Screen at cavern
## z: 80x25, 2000 cells, 88 distinct glyphs.
##
## PARTIAL, named: OSDF generates a compressed stack
## (192x192x29, surface z=13) with a real cavern stratum at
## z=4..6 by default: noise-carved open/floor caverns,
## underground water on the lowest cavern level, and fungi
## flora (fungi trees, cave-wheat/dimple-cup shrubs, plump
## helmets) on cavern floors, all unrevealed. This owner
## censuses only tiles and flora OSDF actually holds, per
## cavern z-level, and keeps every genuine count above
## labelled recorded. OSDF has no map-feature records (no
## subterranean/cave/pit feature entities, so no discovered
## flag or feature name is held), no magma-material tiles,
## only 3 compressed cavern levels against the genuine
## deep stack, no cavern creature population is staged or
## claimed by this surface, and breaching/discovery
## behaviour is not proven here. Nothing is staged or faked
## by this surface: the census reads the generated world
## as held.

# Genuine map features in readback order:
# [type, name, discovered, subterranean, layer].
const GENUINE_FEATURES := [
	["subterranean_from_layer", "the cave", false, true, true],
	["subterranean_from_layer", "the cave", false, true, true],
	["subterranean_from_layer", "the cave", false, true, true],
	["magma_core_from_layer", "the subterranean water",
		false, true, true],
	["underworld_from_layer", "the underworld",
		false, true, true],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["cave", "the cave", false, true, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["pit", "the pit", false, true, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
]

# Genuine underground plant species census (sums to the
# recorded underground total 2393).
const GENUINE_UNDERGROUND_SPECIES := {
	"BITTER_VETCH": 1,
	"BLACK_CAP": 178,
	"BLOOD_THORN": 83,
	"BROAD_BEAN": 1,
	"BUSH_QUARRY": 255,
	"FUNGIWOOD": 273,
	"GARDEN_CRESS": 1,
	"GOBLIN_CAP": 150,
	"GRASS_TAIL_PIG": 215,
	"GRASS_WHEAT_CAVE": 155,
	"KANIWA": 1,
	"MUSHROOM_CUP_DIMPLE": 182,
	"MUSHROOM_HELMET_PLUMP": 142,
	"MUSKMELON": 2,
	"NETHER_CAP": 71,
	"OAK": 1,
	"PECAN": 1,
	"POD_SWEET": 243,
	"SOYBEAN": 1,
	"SPORE_TREE": 151,
	"TOWER_CAP": 179,
	"TUBER_BLOATED": 1,
	"TUNNEL_TUBE": 105,
	"TURNIP": 1,
}

const GENUINE_CENSUS := {
	"map_width": 192,
	"map_height": 192,
	"map_depth": 197,
	"surface_z": 175,
	"features_total": 13,
	"features_subterranean": 7,
	"features_layer": 5,
	"features_magma": 0,
	"features_water": 0,
	"features_discovered": 0,
	"water_sampled": 73232,
	"underground_water_sampled": 73152,
	"magma_liquid_sampled": 0,
	"magma_material_sampled": 188736,
	"magma_deepest_z": 5,
	"cavern_z": 4,
	"cavern_open": 35632,
	"cavern_floor": 1104,
	"cavern_wall": 0,
	"cavern_water": 0,
	"cavern_magma": 0,
	"plants_total": 5412,
	"plants_underground": 2393,
	"plants_min_z": 19,
	"cavern_flora_z": 23,
	"cavern_flora_on_z": 218,
	"screen_width": 80,
	"screen_height": 25,
	"screen_cells": 2000,
	"screen_distinct_glyphs": 88,
}

static func genuine_feature_count(feature_type: String) -> int:
	var n := 0
	for f in GENUINE_FEATURES:
		if str(f[0]) == feature_type:
			n += 1
	return n

static func _empty_z() -> Dictionary:
	return {
		"tiles": 0, "open": 0, "floor": 0, "wall": 0,
		"other_shape": 0, "water": 0, "water_depth_total": 0,
		"magma_liquid": 0, "flora": 0, "fungi": 0,
		"revealed": 0, "biome_cavern": 0, "cave_moss": 0,
		"slate": 0, "limestone": 0, "granite": 0,
		"kimberlite": 0, "air": 0,
		"temp_min": 999999, "temp_max": -999999,
	}

## Census of cavern tiles and flora OSDF actually holds,
## per cavern z-level plus whole-map flora/water totals.
## Reads the generated world only; stages nothing.
static func held_census(world) -> Dictionary:
	var wh: int = world.width * world.height
	var by_z := {}
	for z in range(world.z_cavern_min, world.z_cavern_max + 1):
		by_z[z] = _empty_z()
	var flora_by_species := {}
	var flora_total := 0
	var flora_underground := 0
	var flora_min_z := -1
	var water_total := 0
	var water_underground := 0
	for z in range(world.depth):
		var z_off: int = z * wh
		var in_cavern: bool = z >= world.z_cavern_min \
			and z <= world.z_cavern_max
		var row: Dictionary = by_z.get(z, {})
		for k in range(wh):
			var i: int = z_off + k
			var fl: int = int(world.flora[i])
			if fl != SimWorld.FLORA_NONE:
				flora_total += 1
				if z < world.surface_z:
					flora_underground += 1
					if flora_min_z < 0 or z < flora_min_z:
						flora_min_z = z
			var ftype: int = int(world.fluid_type[i])
			var fdepth: int = int(world.fluid_depth[i])
			var is_water: bool = fdepth > 0 and ftype in [
				SimWorld.F_WATER, SimWorld.F_BROOK]
			if is_water:
				water_total += 1
				if z < world.surface_z:
					water_underground += 1
			if not in_cavern:
				continue
			row["tiles"] = int(row["tiles"]) + 1
			match int(world.shape[i]):
				SimWorld.SHAPE_OPEN_SPACE:
					row["open"] = int(row["open"]) + 1
				SimWorld.SHAPE_FLOOR:
					row["floor"] = int(row["floor"]) + 1
				SimWorld.SHAPE_WALL:
					row["wall"] = int(row["wall"]) + 1
				_:
					row["other_shape"] = \
						int(row["other_shape"]) + 1
			if is_water:
				row["water"] = int(row["water"]) + 1
				row["water_depth_total"] = \
					int(row["water_depth_total"]) + fdepth
			elif fdepth > 0 and ftype == SimWorld.F_MAGMA:
				row["magma_liquid"] = \
					int(row["magma_liquid"]) + 1
			if fl != SimWorld.FLORA_NONE:
				row["flora"] = int(row["flora"]) + 1
				if GlyphTable.is_flora_fungi(fl):
					row["fungi"] = int(row["fungi"]) + 1
				var sp_name: String = \
					GlyphTable.get_flora_name(fl)
				flora_by_species[sp_name] = int(
					flora_by_species.get(sp_name, 0)) + 1
			if int(world.tile_flags[i]) & SimWorld.FLAG_REVEALED:
				row["revealed"] = int(row["revealed"]) + 1
			if int(world.biome_id[i]) == SimWorld.BIOME_CAVERN:
				row["biome_cavern"] = \
					int(row["biome_cavern"]) + 1
			match int(world.material[i]):
				SimWorld.M_CAVE_MOSS:
					row["cave_moss"] = int(row["cave_moss"]) + 1
				SimWorld.M_SLATE:
					row["slate"] = int(row["slate"]) + 1
				SimWorld.M_LIMESTONE:
					row["limestone"] = int(row["limestone"]) + 1
				SimWorld.M_GRANITE:
					row["granite"] = int(row["granite"]) + 1
				SimWorld.M_KIMBERLITE:
					row["kimberlite"] = \
						int(row["kimberlite"]) + 1
				SimWorld.M_AIR:
					row["air"] = int(row["air"]) + 1
			row["temp_min"] = mini(int(row["temp_min"]),
				int(world.temperature[i]))
			row["temp_max"] = maxi(int(row["temp_max"]),
				int(world.temperature[i]))
	var totals := _empty_z()
	var consistent := true
	var flora_densest_z := -1
	var flora_densest_n := 0
	var open_floor_densest_z := -1
	var open_floor_densest_n := 0
	for z in by_z:
		var row: Dictionary = by_z[z]
		if int(row["open"]) + int(row["floor"]) \
				+ int(row["wall"]) + int(row["other_shape"]) \
				!= int(row["tiles"]):
			consistent = false
		for key in totals:
			if key == "temp_min":
				totals[key] = mini(int(totals[key]),
					int(row[key]))
			elif key == "temp_max":
				totals[key] = maxi(int(totals[key]),
					int(row[key]))
			else:
				totals[key] = int(totals[key]) + int(row[key])
		if int(row["flora"]) > flora_densest_n:
			flora_densest_n = int(row["flora"])
			flora_densest_z = int(z)
		var open_floor: int = int(row["open"]) + int(row["floor"])
		if open_floor > open_floor_densest_n:
			open_floor_densest_n = open_floor
			open_floor_densest_z = int(z)
	return {
		"width": world.width,
		"height": world.height,
		"depth": world.depth,
		"surface_z": world.surface_z,
		"cavern_levels": world.cavern_levels,
		"z_cavern_min": world.z_cavern_min,
		"z_cavern_max": world.z_cavern_max,
		"by_z": by_z,
		"totals": totals,
		"consistent": consistent,
		"cavern_open_floor": int(totals["open"])
			+ int(totals["floor"]),
		"open_floor_densest_z": open_floor_densest_z,
		"open_floor_densest_n": open_floor_densest_n,
		"flora_by_species": flora_by_species,
		"flora_species_distinct": flora_by_species.size(),
		"flora_cavern": int(totals["flora"]),
		"fungi_cavern": int(totals["fungi"]),
		"flora_densest_z": flora_densest_z,
		"flora_densest_n": flora_densest_n,
		"flora_total": flora_total,
		"flora_underground": flora_underground,
		"flora_min_z": flora_min_z,
		"water_cavern": int(totals["water"]),
		"water_depth_cavern": int(totals["water_depth_total"]),
		"water_total": water_total,
		"water_underground": water_underground,
		"magma_cavern": int(totals["magma_liquid"]),
		"revealed_cavern": int(totals["revealed"]),
		# No magma-material tile material exists in OSDF;
		# magma is fluid over obsidian. Held count is 0.
		"magma_material_tiles": 0,
		# No map-feature record store exists in OSDF.
		"map_feature_records": 0,
	}

## Recorded genuine census internal consistency; returns a
## list of problems, empty when the record is coherent.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if GENUINE_FEATURES.size() \
			!= int(GENUINE_CENSUS["features_total"]):
		problems.append("feature list size != recorded total")
	var sub := 0
	var layer := 0
	for f in GENUINE_FEATURES:
		if bool(f[2]):
			problems.append("recorded feature discovered")
		if bool(f[3]):
			sub += 1
		if bool(f[4]):
			layer += 1
	if sub != int(GENUINE_CENSUS["features_subterranean"]):
		problems.append("subterranean feature sum mismatch")
	if layer != int(GENUINE_CENSUS["features_layer"]):
		problems.append("layer feature sum mismatch")
	var species_sum := 0
	for sp in GENUINE_UNDERGROUND_SPECIES:
		species_sum += int(GENUINE_UNDERGROUND_SPECIES[sp])
	if species_sum != int(GENUINE_CENSUS["plants_underground"]):
		problems.append("underground species sum mismatch")
	if int(GENUINE_CENSUS["cavern_open"]) \
			+ int(GENUINE_CENSUS["cavern_floor"]) \
			+ int(GENUINE_CENSUS["cavern_wall"]) != 36736:
		problems.append("recorded cavern z shape sum mismatch")
	if int(GENUINE_CENSUS["screen_width"]) \
			* int(GENUINE_CENSUS["screen_height"]) \
			!= int(GENUINE_CENSUS["screen_cells"]):
		problems.append("recorded screen cells mismatch")
	if int(GENUINE_CENSUS["cavern_flora_z"]) \
			>= int(GENUINE_CENSUS["surface_z"]):
		problems.append("recorded cavern flora not underground")
	if int(GENUINE_CENSUS["underground_water_sampled"]) \
			> int(GENUINE_CENSUS["water_sampled"]):
		problems.append("recorded underground water > total")
	return problems
