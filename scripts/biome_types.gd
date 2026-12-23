extends RefCounted
## Biome type surface owner (worldgen / embark geography).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario biome-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 17/0, advance 7s,
## tick delta 757): df.biome_type has exactly 51 keys, dense
## 0..50 in the order tabled below (MOUNTAIN=0 ..
## SUBTERRANEAN_LAVA=50), distinct from df.world_region_type
## with exactly 10 keys (Swamp=0 .. Hills=9). The base world
## held 223 regions across all 10 region types (Steppe=56,
## Desert=49, Hills=43 with 1 evil, Jungle=24 with 1 good,
## Swamp=20 with 1 good, Mountains=12, Glacier=6, Lake=6
## with 1 evil, Tundra=5, Ocean=2), 9 region_details records
## whose biome field is a 17x17 grid (2601 cells, 11 distinct
## values: 9 named biome_types plus unnamed 53=7 and 54=9
## beyond the named enum), and a local tile biome-index
## distribution over 36864 tiles at the first citizen's
## z-level (indices 0..8, citizen index 7). Region,
## region_details and world.map field surfaces are tabled
## below exactly as read back (33 / 18 / 14 fields). Granite
## boulder (id 1378) and steel bars (id 1379) controls at the
## first citizen both survived the advance, and region and
## distinct-type counts stayed 223->223 and 10->10.
##
## PARTIAL, named: OSDF now holds the exact 51-key
## biome_type table, the 10-key world_region_type table and
## the 3 genuine field surfaces, and worldgen stamps a
## genuine biome_type value on every generated world tile
## (WorldGeneration phase 4, persisted in the world record),
## so a generated world censuses in the genuine readback
## shape (census_field: total, distinct, by-type, region-type
## cross-tab). The classification thresholds that pick which
## biome_type a tile gets are interim (the same interim
## elevation/temperature/rainfall/drainage bands
## WorldGeneration already names unverified), there is no
## salinity field so no SALTWATER/BRACKISHWATER type is ever
## produced, no pool/lake/river worldgen so POOL_*/LAKE_*/
## RIVER_* are table-only, and subterranean types come only
## from the local-map mapping below. OSDF has no named
## region records (genuine 223) and no region_details
## records (genuine 9 with 17x17 biome grids): the cross-tab
## groups generated tiles by the interim region-type grouping
## below and evil/good use interim bands of the evil field,
## neither presented as genuine region semantics. Local tile
## biome indices are OSDF's own 0..14 SimWorld ids mapped to
## genuine types where a counterpart exists (sky/soil/stone/
## underworld strata map to -1 unnamed, never folded into a
## genuine type); which genuine biome_type each genuine
## local index denotes was not exposed by the staged scene
## either. The type surface above is exact; the geography
## behind it is not.

# Genuine df.biome_type, dense 0..50 in measured order.
const BIOME_TYPES: Array[String] = [
	"MOUNTAIN", "GLACIER", "TUNDRA",
	"SWAMP_TEMPERATE_FRESHWATER",
	"SWAMP_TEMPERATE_SALTWATER",
	"MARSH_TEMPERATE_FRESHWATER",
	"MARSH_TEMPERATE_SALTWATER",
	"SWAMP_TROPICAL_FRESHWATER",
	"SWAMP_TROPICAL_SALTWATER", "SWAMP_MANGROVE",
	"MARSH_TROPICAL_FRESHWATER",
	"MARSH_TROPICAL_SALTWATER", "FOREST_TAIGA",
	"FOREST_TEMPERATE_CONIFER",
	"FOREST_TEMPERATE_BROADLEAF",
	"FOREST_TROPICAL_CONIFER",
	"FOREST_TROPICAL_DRY_BROADLEAF",
	"FOREST_TROPICAL_MOIST_BROADLEAF",
	"GRASSLAND_TEMPERATE", "SAVANNA_TEMPERATE",
	"SHRUBLAND_TEMPERATE", "GRASSLAND_TROPICAL",
	"SAVANNA_TROPICAL", "SHRUBLAND_TROPICAL",
	"DESERT_BADLAND", "DESERT_ROCK", "DESERT_SAND",
	"OCEAN_TROPICAL", "OCEAN_TEMPERATE", "OCEAN_ARCTIC",
	"POOL_TEMPERATE_FRESHWATER",
	"POOL_TEMPERATE_BRACKISHWATER",
	"POOL_TEMPERATE_SALTWATER",
	"POOL_TROPICAL_FRESHWATER",
	"POOL_TROPICAL_BRACKISHWATER",
	"POOL_TROPICAL_SALTWATER",
	"LAKE_TEMPERATE_FRESHWATER",
	"LAKE_TEMPERATE_BRACKISHWATER",
	"LAKE_TEMPERATE_SALTWATER",
	"LAKE_TROPICAL_FRESHWATER",
	"LAKE_TROPICAL_BRACKISHWATER",
	"LAKE_TROPICAL_SALTWATER",
	"RIVER_TEMPERATE_FRESHWATER",
	"RIVER_TEMPERATE_BRACKISHWATER",
	"RIVER_TEMPERATE_SALTWATER",
	"RIVER_TROPICAL_FRESHWATER",
	"RIVER_TROPICAL_BRACKISHWATER",
	"RIVER_TROPICAL_SALTWATER", "SUBTERRANEAN_WATER",
	"SUBTERRANEAN_CHASM", "SUBTERRANEAN_LAVA",
]

# Genuine df.world_region_type, dense 0..9 in measured order.
const WORLD_REGION_TYPES: Array[String] = [
	"Swamp", "Desert", "Jungle", "Mountains", "Ocean",
	"Lake", "Glacier", "Tundra", "Steppe", "Hills",
]

# Genuine field surfaces, sorted as read back.
const REGION_FIELD_SURFACE: Array[String] = [
	"biome_tile_counts", "dead_percentage", "evil",
	"forces", "good", "index", "lake_surface", "max_x",
	"max_y", "mid_x", "mid_y", "min_x", "min_y", "name",
	"population", "reanimating", "region_coords", "size",
	"tree_biomes", "tree_tiles_1", "tree_tiles_2",
	"tree_tiles_evil", "tree_tiles_good",
	"tree_tiles_savage", "type", "unk_1e5", "unk_1e6",
	"unk_1e8", "unk_98", "unk_9c", "unk_a0", "unk_a4",
	"unk_v47_2",
]
const REGION_DETAILS_FIELD_SURFACE: Array[String] = [
	"biome", "edges", "elevation", "elevation2",
	"features", "lava_stone", "other_features", "pos",
	"rivers_horizontal", "rivers_vertical", "seed",
	"undef13", "unk12e8", "unk_1", "unk_12", "unk_2",
	"unk_3", "unk_4",
]
const MAP_FIELD_SURFACE: Array[String] = [
	"block_index", "column_index", "distance_lookup",
	"map_block_columns", "map_blocks", "region_x",
	"region_y", "region_z", "x_count", "x_count_block",
	"y_count", "y_count_block", "z_count",
	"z_count_block",
]

# Interim grouping of biome_type values under a
# world_region_type class for the generated-tile cross-tab.
# Not genuine-proven region semantics (named in the header);
# subterranean types group under no surface region (-1).
const REGION_TYPE_OF_BIOME_TYPE := {
	0: 3, # MOUNTAIN -> Mountains
	1: 6, # GLACIER -> Glacier
	2: 7, # TUNDRA -> Tundra
	3: 0, 4: 0, 5: 0, 6: 0, 7: 0, 8: 0, 9: 0, 10: 0,
	11: 0, # SWAMP_*/MARSH_* -> Swamp
	12: 2, 13: 2, 14: 2, 15: 2, 16: 2, 17: 2, # FOREST_* -> Jungle
	18: 8, 19: 8, 20: 8, 21: 8, 22: 8, 23: 8, # grass/savanna/shrub -> Steppe
	24: 1, 25: 1, 26: 1, # DESERT_* -> Desert
	27: 4, 28: 4, 29: 4, # OCEAN_* -> Ocean
	30: 5, 31: 5, 32: 5, 33: 5, 34: 5, 35: 5, # POOL_* -> Lake
	36: 5, 37: 5, 38: 5, 39: 5, 40: 5, 41: 5, # LAKE_* -> Lake
	42: 9, 43: 9, 44: 9, 45: 9, 46: 9, 47: 9, # RIVER_* -> Hills
	48: -1, 49: -1, 50: -1, # SUBTERRANEAN_* -> no surface region
}

# Interim mapping of OSDF local SimWorld biome ids (0..14)
# to genuine biome_type values; -1 where OSDF has a stratum
# with no genuine biome_type counterpart (sky, soil stratum,
# stone stratum, underworld), never folded into a type.
const LOCAL_BIOME_TYPE_OF := {
	0: -1, # BIOME_SKY
	1: 18, # BIOME_VALLEY -> GRASSLAND_TEMPERATE
	2: 42, # BIOME_RIVERBANK -> RIVER_TEMPERATE_FRESHWATER
	3: 0, # BIOME_HIGHLAND_RIDGE -> MOUNTAIN
	4: -1, # BIOME_SOIL_STRATUM
	5: -1, # BIOME_STONE_STRATUM
	6: 49, # BIOME_CAVERN -> SUBTERRANEAN_CHASM
	7: 50, # BIOME_MAGMA_SEA -> SUBTERRANEAN_LAVA
	8: -1, # BIOME_UNDERWORLD
	9: 14, # BIOME_DENSE_FOREST -> FOREST_TEMPERATE_BROADLEAF
	10: 19, # BIOME_SAVANNA -> SAVANNA_TEMPERATE
	11: 26, # BIOME_DESERT -> DESERT_SAND
	12: 24, # BIOME_BADLANDS -> DESERT_BADLAND
	13: 2, # BIOME_TUNDRA -> TUNDRA
	14: 1, # BIOME_GLACIER -> GLACIER
}

# Interim evil-field bands for the cross-tab (genuine
# evil/good are per-region booleans; OSDF's evil field is a
# 0..100 tile field with no measured genuine thresholds).
const EVIL_BAND_MIN := 75
const GOOD_BAND_MAX := 25

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the worlds and local maps it actually
# holds, and never presents these counts as its own.
const GENUINE_CENSUS := {
	"citizens": 7,
	"biome_type_keys": 51,
	"world_region_type_keys": 10,
	"regions": 223,
	"distinct_region_types": 10,
	"regions_by_type": {
		"Steppe": 56, "Desert": 49, "Hills": 43,
		"Jungle": 24, "Swamp": 20, "Mountains": 12,
		"Glacier": 6, "Lake": 6, "Tundra": 5, "Ocean": 2,
	},
	"evil_regions": 2,
	"good_regions": 2,
	"region_details": 9,
	"biome_grid_cells": 2601,
	"biome_grid_distinct": 11,
	"biome_grid_unnamed": {"53": 7, "54": 9},
	"local_tiles": 36864,
	"local_distinct_indices": 9,
	"citizen_biome_index": 7,
	"tick_delta": 757,
	"controls": ["granite", "steel bars"],
	# region-biomes-geography genuine scene (same base
	# world, PASS 16/0, tick delta 215): world_data
	# collections and embark region_details elevation
	# grid; structures and dim_x/dim_y read back nil and
	# the rainfall/temperature/drainage/savagery/
	# volcanism/vegetation/evilness grids held 0 cells
	# in the loaded records, so no count is recorded
	# for them here.
	"geography_tick_delta": 215,
	"sites": 436,
	"landmasses": 18,
	"mountain_peaks": 2,
	"rivers": 603,
	"embark_site_id": 436,
	"elevation_grid_cells": 2601,
	"elevation_min": 124,
	"elevation_max": 178,
	"elevation_mean": 149.64,
	"local_map": [192, 192, 197],
	"citizen_geolayer_index": 3,
	"geography_controls": ["granite", "oak logs"],
}


static func biome_type_count() -> int:
	return BIOME_TYPES.size()


static func biome_type_name(value: int) -> String:
	if value < 0 or value >= BIOME_TYPES.size():
		return ""
	return BIOME_TYPES[value]


static func biome_type_value(type_name: String) -> int:
	return BIOME_TYPES.find(type_name)


static func is_biome_type(value: int) -> bool:
	return value >= 0 and value < BIOME_TYPES.size()


static func world_region_type_count() -> int:
	return WORLD_REGION_TYPES.size()


static func world_region_type_name(value: int) -> String:
	if value < 0 or value >= WORLD_REGION_TYPES.size():
		return ""
	return WORLD_REGION_TYPES[value]


static func world_region_type_value(type_name: String) -> int:
	return WORLD_REGION_TYPES.find(type_name)


## Interim region-type grouping of a biome_type value;
## -1 for subterranean types and anything unnamed.
static func region_type_of_biome_type(value: int) -> int:
	return int(REGION_TYPE_OF_BIOME_TYPE.get(value, -1))


## Interim genuine biome_type of an OSDF local SimWorld
## biome id; -1 for strata with no counterpart.
static func local_biome_type(local_id: int) -> int:
	return int(LOCAL_BIOME_TYPE_OF.get(local_id, -1))


## Classify one generated world tile into a genuine
## biome_type value from the worldgen fields. Thresholds
## are interim (same bands WorldGeneration.classify_biome
## already names unverified, split temperate/tropical and
## marsh/swamp/forest/grassland by the same fields); no
## salinity, pool, lake or river field exists, so those
## genuine types are never produced here. Always returns
## a value in 0..50.
static func classify_biome_type(elev: int, temp: int,
		rain: int, drain: int) -> int:
	var tropical := temp >= 62
	if elev < 100: # ocean
		if temp <= 25:
			return 29 # OCEAN_ARCTIC
		return 27 if tropical else 28 # OCEAN_TROPICAL/TEMPERATE
	if elev >= 260:
		return 0 # MOUNTAIN
	if temp <= 18:
		return 1 if rain >= 35 else 2 # GLACIER / TUNDRA
	if temp <= 32:
		return 2 # TUNDRA
	if rain <= 18 and temp >= 55:
		return 26 # DESERT_SAND
	if rain <= 25:
		return 24 # DESERT_BADLAND
	if drain <= 25 and rain >= 60: # wetland, freshwater only
		if rain >= 80:
			return 7 if tropical else 3 # SWAMP_*_FRESHWATER
		return 10 if tropical else 5 # MARSH_*_FRESHWATER
	if rain >= 58: # forest
		if tropical:
			return 17 # FOREST_TROPICAL_MOIST_BROADLEAF
		if temp <= 36:
			return 12 # FOREST_TAIGA
		if temp <= 44:
			return 13 # FOREST_TEMPERATE_CONIFER
		return 14 # FOREST_TEMPERATE_BROADLEAF
	if temp >= 58 and rain <= 45:
		return 22 if tropical else 19 # SAVANNA_*
	if rain <= 35:
		return 23 if tropical else 20 # SHRUBLAND_*
	return 21 if tropical else 18 # GRASSLAND_*


## Live census of a generated world biome_type field in
## the genuine readback shape: total cells, distinct
## biome_types present, by-type counts, region-type
## cross-tab (count/evil/good per world_region_type, evil
## and good by the interim bands above), and bad cells
## whose value is outside the named 0..50 enum (genuine
## embark grids held unnamed 53/54; those count bad here,
## never folded into a named type). The evil field may be
## empty, in which case evil/good count 0.
static func census_field(biome_type: PackedByteArray,
		evil: PackedByteArray) -> Dictionary:
	var by_type: Dictionary = {}
	var by_region: Dictionary = {}
	var bad := 0
	for i in biome_type.size():
		var value := int(biome_type[i])
		if not is_biome_type(value):
			bad += 1
			continue
		var type_name := biome_type_name(value)
		by_type[type_name] = int(by_type.get(type_name, 0)) + 1
		var region := region_type_of_biome_type(value)
		if region < 0:
			continue
		var region_name := world_region_type_name(region)
		var agg: Dictionary = by_region.get(region_name,
			{"count": 0, "evil": 0, "good": 0})
		agg["count"] = int(agg["count"]) + 1
		if i < evil.size():
			if int(evil[i]) >= EVIL_BAND_MIN:
				agg["evil"] = int(agg["evil"]) + 1
			elif int(evil[i]) <= GOOD_BAND_MAX:
				agg["good"] = int(agg["good"]) + 1
		by_region[region_name] = agg
	return {
		"total": biome_type.size(),
		"bad": bad,
		"distinct": by_type.size(),
		"by_type": by_type,
		"distinct_region_types": by_region.size(),
		"by_region_type": by_region,
	}


## Live census of one local z-level's SimWorld biome ids:
## tiles scanned, distinct local indices, by-index counts,
## and the same tiles grouped by mapped genuine biome_type
## (unmapped strata counted separately, never folded in).
static func census_local(local_ids: PackedByteArray) -> Dictionary:
	var by_index: Dictionary = {}
	var by_type: Dictionary = {}
	var unmapped := 0
	for id_v in local_ids:
		var local_id := int(id_v)
		by_index[local_id] = int(by_index.get(local_id, 0)) + 1
		var value := local_biome_type(local_id)
		if value < 0:
			unmapped += 1
		else:
			var type_name := biome_type_name(value)
			by_type[type_name] = int(
				by_type.get(type_name, 0)) + 1
	return {
		"tiles": local_ids.size(),
		"distinct_indices": by_index.size(),
		"by_index": by_index,
		"distinct_biome_types": by_type.size(),
		"by_biome_type": by_type,
		"unmapped": unmapped,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (51 dense biome_types, 10
## dense region types, field surfaces 33/18/14, every
## biome_type grouped or subterranean, local mapping
## resolves inside the table, classifier only ever returns
## named values across a coarse field sweep, genuine
## region counts sum to 223). Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if BIOME_TYPES.size() != 51:
		problems.append("biome_type table is not 51 keys")
	for i in BIOME_TYPES.size():
		if biome_type_value(BIOME_TYPES[i]) != i:
			problems.append("biome_type %s is not dense at %d"
				% [BIOME_TYPES[i], i])
	if WORLD_REGION_TYPES.size() != 10:
		problems.append("world_region_type table is not 10 keys")
	for i in WORLD_REGION_TYPES.size():
		if world_region_type_value(WORLD_REGION_TYPES[i]) != i:
			problems.append(
				"world_region_type %s is not dense at %d"
				% [WORLD_REGION_TYPES[i], i])
	if REGION_FIELD_SURFACE.size() != 33 \
			or REGION_DETAILS_FIELD_SURFACE.size() != 18 \
			or MAP_FIELD_SURFACE.size() != 14:
		problems.append("field surfaces are not 33/18/14")
	for i in BIOME_TYPES.size():
		var region := region_type_of_biome_type(i)
		if i >= 48:
			if region != -1:
				problems.append(
					"subterranean type %d groups to a region" % i)
		elif region < 0 or region >= WORLD_REGION_TYPES.size():
			problems.append(
				"biome_type %d has no region grouping" % i)
	for local_id in LOCAL_BIOME_TYPE_OF:
		var value := local_biome_type(int(local_id))
		if value != -1 and not is_biome_type(value):
			problems.append(
				"local biome %d maps outside the table"
				% int(local_id))
	var reachable: Dictionary = {}
	for elev in range(0, 401, 20):
		for temp in range(0, 101, 5):
			for rain in range(0, 101, 5):
				for drain in [0, 25, 50, 100]:
					var value := classify_biome_type(
						elev, temp, rain, drain)
					if not is_biome_type(value):
						problems.append(
							"classifier returned unnamed %d"
							% value)
					reachable[value] = true
	if reachable.size() < 12:
		problems.append(
			"classifier reaches only %d biome_types"
			% reachable.size())
	var region_sum := 0
	for type_name in GENUINE_CENSUS["regions_by_type"]:
		region_sum += int(
			GENUINE_CENSUS["regions_by_type"][type_name])
	if region_sum != int(GENUINE_CENSUS["regions"]):
		problems.append("genuine region counts do not sum to 223")
	if int(GENUINE_CENSUS["elevation_grid_cells"]) \
			!= int(GENUINE_CENSUS["region_details"]) * 17 * 17:
		problems.append(
			"genuine elevation grid is not 9 details x 17x17")
	return problems
