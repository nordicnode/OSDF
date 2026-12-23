extends RefCounted
## Magma sea / hell (underworld) census surface owner
## (world-adventure census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario magma-sea-hell-census (base save
## region2-00125-04-01, 7 citizens, PASS 10/0, 7s advance):
## map 192x192x197, surface z=175. Map features 13, none
## discovered: subterranean_from_layer=3 ("the cave"),
## magma_core_from_layer=1 ("the subterranean water"),
## underworld_from_layer=1 ("the underworld"),
## deep_special_tube=6 ("raw adamantine deposit"), cave=1,
## pit=1. Materials INORGANIC:ADAMANTINE 0/25,
## INORGANIC:RAW_ADAMANTINE 0/242. Sampled tile census
## (stride 4, x16) in 7 depth bands: magma-material
## 188736 sampled, all in deep-magma-5-15, z-range 5..14,
## densest z=5 (36560 sampled), stable across the advance;
## magma-liquid 66848 in the same band; water 6384 total;
## deep (z<=30) open 169328. Raw-adamantine vein probe
## found 0 vein blocks (field unreadable/empty in r8), so
## genuine adamantine presence rests on the 6 deep tubes
## plus the material, not on vein tiles.
##
## PARTIAL, named: OSDF generates a compressed deep stack
## (192x192x29, surface z=13; underworld z=0..1, magma sea
## z=2..3, caverns z=4..6 by default) with real held tiles:
## magma fluid on an obsidian floor in the magma band,
## slade underworld with magma vents, all unrevealed. This
## owner censuses only tiles OSDF actually holds, by stratum
## band, and keeps every genuine count above labelled
## recorded. OSDF has no map-feature records (no
## subterranean/magma-core/underworld/deep-tube/cave/pit
## feature entities), no raw-adamantine tubes or vein tiles
## (the material ids exist, 0 held tiles), no magma-material
## tiles (magma is fluid over obsidian, not a tile material),
## no hell/underworld inhabitants, and its 29-level depth
## does not reproduce the genuine 197-level stack, the
## 10-level magma band, or any genuine band total. Nothing
## is staged or faked by this surface: the census reads the
## generated world as held.

# Genuine map features in readback order:
# [type, name, discovered, magma, subterranean].
const GENUINE_FEATURES := [
	["subterranean_from_layer", "the cave", false, false, true],
	["subterranean_from_layer", "the cave", false, false, true],
	["subterranean_from_layer", "the cave", false, false, true],
	["magma_core_from_layer", "the subterranean water",
		false, false, true],
	["underworld_from_layer", "the underworld",
		false, false, true],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["cave", "the cave", false, false, true],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["pit", "the pit", false, false, true],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
	["deep_special_tube", "raw adamantine deposit",
		false, false, false],
]

# Genuine sampled depth bands (stride 4, x16):
# band -> [blocks, open, floor, wall, water, magma_liquid,
# magma_material].
const GENUINE_BANDS := {
	"bottom-0-4": [720, 113264, 26800, 32080, 0, 0, 0],
	"deep-magma-5-15": [1584, 39088, 27856, 338560, 0,
		66848, 188736],
	"lower-16-30": [2160, 16976, 14960, 514832, 3856, 0, 0],
	"cavern-band-31-60": [4320, 81216, 9952, 1005040, 2448,
		0, 0],
	"mid-61-120": [8640, 574304, 9056, 1611184, 0, 0, 0],
	"upper-121-174": [7776, 34704, 16752, 1928288, 0, 0, 0],
	"surface-175+": [3168, 646048, 26736, 107296, 80, 0, 0],
}

const GENUINE_CENSUS := {
	"map_width": 192,
	"map_height": 192,
	"map_depth": 197,
	"surface_z": 175,
	"citizens": 7,
	"features_total": 13,
	"features_by_type": {
		"cave": 1,
		"deep_special_tube": 6,
		"magma_core_from_layer": 1,
		"pit": 1,
		"subterranean_from_layer": 3,
		"underworld_from_layer": 1,
	},
	"deep_tubes": 6,
	"underworld_features": 1,
	"magma_core_features": 1,
	"adamantine_mat": [0, 25],
	"raw_adamantine_mat": [0, 242],
	"magma_material_sampled": 188736,
	"magma_liquid_sampled": 66848,
	"water_sampled": 6384,
	"deep_open_sampled": 169328,
	"magma_material_z_min": 5,
	"magma_material_z_max": 14,
	"magma_material_densest_z": 5,
	"magma_material_densest_sampled": 36560,
	"vein_blocks": 0,
	"raw_adamantine_veins": 0,
	"advance_s": 7,
}

static func genuine_feature_count(feature_type: String) -> int:
	var n := 0
	for f in GENUINE_FEATURES:
		if str(f[0]) == feature_type:
			n += 1
	return n

static func _band_name(world, z: int) -> String:
	if world.underworld_levels > 0 \
			and z >= world.z_underworld_min \
			and z <= world.z_underworld_max:
		return "underworld"
	if world.magma_levels > 0 and z >= world.z_magma_min \
			and z <= world.z_magma_max:
		return "magma_sea"
	if world.cavern_levels > 0 and z >= world.z_cavern_min \
			and z <= world.z_cavern_max:
		return "cavern"
	if z >= world.z_stone_min and z <= world.z_stone_max:
		return "stone"
	if world.soil_levels > 0 and z >= world.z_soil_min \
			and z <= world.z_soil_max:
		return "soil"
	if z == world.surface_z:
		return "surface"
	return "sky"

static func _empty_band(z_min: int, z_max: int) -> Dictionary:
	return {
		"z_min": z_min, "z_max": z_max, "tiles": 0,
		"open": 0, "floor": 0, "wall": 0, "other_shape": 0,
		"water": 0, "magma_liquid": 0, "magma_depth_total": 0,
		"revealed": 0, "slade": 0, "obsidian": 0,
		"raw_adamantine": 0, "adamantine": 0,
		"max_temperature": -999999,
	}

## Census of tiles OSDF actually holds, by stratum band.
## Reads the generated world only; stages nothing.
static func held_census(world) -> Dictionary:
	var bands := {
		"underworld": _empty_band(world.z_underworld_min,
			world.z_underworld_max),
		"magma_sea": _empty_band(world.z_magma_min,
			world.z_magma_max),
		"cavern": _empty_band(world.z_cavern_min,
			world.z_cavern_max),
		"stone": _empty_band(world.z_stone_min,
			world.z_stone_max),
		"soil": _empty_band(world.z_soil_min, world.z_soil_max),
		"surface": _empty_band(world.surface_z, world.surface_z),
		"sky": _empty_band(world.z_sky_min, world.z_sky_max),
	}
	var wh: int = world.width * world.height
	var magma_by_z := {}
	var magma_above_band := 0
	var slade_outside_underworld := 0
	var obsidian_outside_magma_sea := 0
	var biome_magma_sea := 0
	var biome_underworld := 0
	var magma_temp_min := 999999
	var magma_temp_max := -999999
	for z in range(world.depth):
		var band: Dictionary = bands[_band_name(world, z)]
		var z_off: int = z * wh
		for k in range(wh):
			var i: int = z_off + k
			band["tiles"] = int(band["tiles"]) + 1
			match int(world.shape[i]):
				SimWorld.SHAPE_OPEN_SPACE:
					band["open"] = int(band["open"]) + 1
				SimWorld.SHAPE_FLOOR:
					band["floor"] = int(band["floor"]) + 1
				SimWorld.SHAPE_WALL:
					band["wall"] = int(band["wall"]) + 1
				_:
					band["other_shape"] = \
						int(band["other_shape"]) + 1
			var ftype: int = int(world.fluid_type[i])
			var fdepth: int = int(world.fluid_depth[i])
			if fdepth > 0 and ftype == SimWorld.F_MAGMA:
				band["magma_liquid"] = \
					int(band["magma_liquid"]) + 1
				band["magma_depth_total"] = \
					int(band["magma_depth_total"]) + fdepth
				magma_by_z[z] = int(magma_by_z.get(z, 0)) + 1
				if z > world.z_magma_max:
					magma_above_band += 1
				magma_temp_min = mini(magma_temp_min,
					int(world.temperature[i]))
				magma_temp_max = maxi(magma_temp_max,
					int(world.temperature[i]))
			elif fdepth > 0 and ftype in [SimWorld.F_WATER,
					SimWorld.F_BROOK]:
				band["water"] = int(band["water"]) + 1
			if int(world.tile_flags[i]) & SimWorld.FLAG_REVEALED:
				band["revealed"] = int(band["revealed"]) + 1
			match int(world.material[i]):
				SimWorld.M_SLADE:
					band["slade"] = int(band["slade"]) + 1
					if z > world.z_underworld_max:
						slade_outside_underworld += 1
				SimWorld.M_OBSIDIAN:
					band["obsidian"] = \
						int(band["obsidian"]) + 1
					if z < world.z_magma_min \
							or z > world.z_magma_max:
						obsidian_outside_magma_sea += 1
				SimWorld.M_RAW_ADAMANTINE:
					band["raw_adamantine"] = \
						int(band["raw_adamantine"]) + 1
				SimWorld.M_ADAMANTINE:
					band["adamantine"] = \
						int(band["adamantine"]) + 1
			if int(world.biome_id[i]) == SimWorld.BIOME_MAGMA_SEA:
				biome_magma_sea += 1
			elif int(world.biome_id[i]) \
					== SimWorld.BIOME_UNDERWORLD:
				biome_underworld += 1
			band["max_temperature"] = maxi(
				int(band["max_temperature"]),
				int(world.temperature[i]))
	var totals := _empty_band(0, world.depth - 1)
	var bands_consistent := true
	for name in bands:
		var b: Dictionary = bands[name]
		if int(b["open"]) + int(b["floor"]) + int(b["wall"]) \
				+ int(b["other_shape"]) != int(b["tiles"]):
			bands_consistent = false
		for key in totals:
			if key in ["z_min", "z_max"]:
				continue
			if key == "max_temperature":
				totals[key] = maxi(int(totals[key]),
					int(b[key]))
			else:
				totals[key] = int(totals[key]) + int(b[key])
	var densest_z := -1
	var densest_n := 0
	var magma_z_min := -1
	var magma_z_max := -1
	for z in magma_by_z:
		if magma_z_min < 0 or int(z) < magma_z_min:
			magma_z_min = int(z)
		magma_z_max = maxi(magma_z_max, int(z))
		if int(magma_by_z[z]) > densest_n:
			densest_n = int(magma_by_z[z])
			densest_z = int(z)
	var deep_open: int = int(bands["underworld"]["open"]) \
		+ int(bands["magma_sea"]["open"])
	var deep_revealed: int = int(bands["underworld"]["revealed"]) \
		+ int(bands["magma_sea"]["revealed"])
	return {
		"width": world.width,
		"height": world.height,
		"depth": world.depth,
		"surface_z": world.surface_z,
		"total_tiles": world.total_tiles,
		"underworld_levels": world.underworld_levels,
		"magma_levels": world.magma_levels,
		"cavern_levels": world.cavern_levels,
		"z_underworld_min": world.z_underworld_min,
		"z_underworld_max": world.z_underworld_max,
		"z_magma_min": world.z_magma_min,
		"z_magma_max": world.z_magma_max,
		"z_cavern_min": world.z_cavern_min,
		"z_cavern_max": world.z_cavern_max,
		"bands": bands,
		"bands_consistent": bands_consistent,
		"magma_liquid_tiles": int(totals["magma_liquid"]),
		"magma_depth_total": int(totals["magma_depth_total"]),
		"magma_by_z": magma_by_z,
		"magma_z_min": magma_z_min,
		"magma_z_max": magma_z_max,
		"magma_densest_z": densest_z,
		"magma_densest_tiles": densest_n,
		"magma_above_band": magma_above_band,
		"magma_temp_min": magma_temp_min,
		"magma_temp_max": magma_temp_max,
		"water_tiles": int(totals["water"]),
		"deep_open_tiles": deep_open,
		"deep_revealed_tiles": deep_revealed,
		"slade_tiles": int(totals["slade"]),
		"slade_outside_underworld": slade_outside_underworld,
		"obsidian_tiles": int(totals["obsidian"]),
		"obsidian_outside_magma_sea":
			obsidian_outside_magma_sea,
		"raw_adamantine_tiles": int(totals["raw_adamantine"]),
		"adamantine_tiles": int(totals["adamantine"]),
		# No magma-material tile material exists in OSDF;
		# magma is fluid over obsidian. Held count is 0.
		"magma_material_tiles": 0,
		# No map-feature record store exists in OSDF.
		"map_feature_records": 0,
		"biome_magma_sea_tiles": biome_magma_sea,
		"biome_underworld_tiles": biome_underworld,
	}

## Recorded genuine census internal consistency; returns a
## list of problems, empty when the record is coherent.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if GENUINE_FEATURES.size() \
			!= int(GENUINE_CENSUS["features_total"]):
		problems.append("feature list size != recorded total")
	var by_type: Dictionary = GENUINE_CENSUS["features_by_type"]
	var sum := 0
	for t in by_type:
		sum += int(by_type[t])
		if genuine_feature_count(str(t)) != int(by_type[t]):
			problems.append("feature count mismatch: " + str(t))
	if sum != int(GENUINE_CENSUS["features_total"]):
		problems.append("feature by-type sum != total")
	for f in GENUINE_FEATURES:
		if bool(f[2]):
			problems.append("recorded feature discovered")
	var magma_material := 0
	var magma_liquid := 0
	var water := 0
	var deep_open := 0
	for name in GENUINE_BANDS:
		var b: Array = GENUINE_BANDS[name]
		magma_material += int(b[6])
		magma_liquid += int(b[5])
		water += int(b[4])
		if name in ["bottom-0-4", "deep-magma-5-15",
				"lower-16-30"]:
			deep_open += int(b[1])
	if magma_material \
			!= int(GENUINE_CENSUS["magma_material_sampled"]):
		problems.append("band magma-material sum mismatch")
	if magma_liquid != int(GENUINE_CENSUS["magma_liquid_sampled"]):
		problems.append("band magma-liquid sum mismatch")
	if water != int(GENUINE_CENSUS["water_sampled"]):
		problems.append("band water sum mismatch")
	if deep_open != int(GENUINE_CENSUS["deep_open_sampled"]):
		problems.append("band deep-open sum mismatch")
	if int(GENUINE_CENSUS["magma_material_z_max"]) \
			>= int(GENUINE_CENSUS["surface_z"]) - 50:
		problems.append("recorded magma not confined deep")
	return problems
