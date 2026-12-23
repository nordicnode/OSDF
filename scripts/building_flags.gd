extends RefCounted
## Building flag surfaces owner (industry building census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario building-flags-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 16/0, tick delta 320):
## building.flags carries exactly 7 named fields plus 25 numeric
## bits; df.building_flags has exactly 7 keys with a gap at bit
## 3: exists=0, site_blocked=1, room_collision=2, justice=4,
## almost_deleted=5, in_update=6, from_worldgen=7. The only
## flag-named field on the building record is flags itself, and
## building.design was absent on the sample (no design
## sub-record). The base fort held exactly 1 live building, a
## Workshop (subtype=0, id=7, x=92-94, y=104-106, z=175,
## jobs=0) whose only true flag was exists; per-flag true
## counts were exists=1 and 0 for the other 6, nonzero 1/7.
## df.building_type had 56 keys in the same scene (full list
## measured by building-types-census: NONE=-1, Chair=0 ..
## OfferingPlace=54, Workshop=13); that scene is still not run
## on OSDF, so the subtype enums and custom-building raws it
## measured are NOT owned here -- only the 56-key type surface
## this scene counts for stability. Granite boulder and steel
## bars controls staged at the first citizen survived the
## advance; buildings 1->1 and exists 1->1 across it.
##
## PARTIAL, named: OSDF buildings now carry a flags record in
## exactly this shape from spawn_building (exists=true for a
## placed building), set_building_flag writes named flags on
## live buildings, removal clears exists, and
## building_flag_census cross-tabs live buildings by genuine
## type name x exists with per-flag true counts. No behaviour
## behind the other flags is simulated yet: nothing sets
## site_blocked, room_collision, justice, almost_deleted,
## in_update or from_worldgen from play (no room assignment,
## justice use, deletion sweep, update pass or worldgen
## building provenance), the design sub-record and its flags
## are not modelled, planned-but-unbuilt buildings have no
## exists=false stage, and the 25 unnamed numeric bits carry
## no values. The flag and type surfaces above are exact; the
## behaviour behind them is not simulated yet.

# Genuine df.building_flags, sparse: name -> measured bit.
# Bit 3 is a genuine gap, not an omission here.
const FLAGS := {
	"exists": 0, "site_blocked": 1, "room_collision": 2,
	"justice": 4, "almost_deleted": 5, "in_update": 6,
	"from_worldgen": 7,
}

# Genuine building.flags numeric bits beside the 7 named fields.
const NUMERIC_BITS := 25

# Genuine df.building_type, 56 keys: NONE=-1 plus dense 0..54.
# Count asserted stable by building-flags-census; subtype
# surfaces belong to building-types-census (not run yet).
const BUILDING_TYPES := {
	"NONE": -1, "Chair": 0, "Bed": 1, "Table": 2, "Coffin": 3,
	"FarmPlot": 4, "Furnace": 5, "TradeDepot": 6, "Shop": 7,
	"Door": 8, "Floodgate": 9, "Box": 10, "Weaponrack": 11,
	"Armorstand": 12, "Workshop": 13, "Cabinet": 14,
	"Statue": 15, "WindowGlass": 16, "WindowGem": 17,
	"Well": 18, "Bridge": 19, "RoadDirt": 20, "RoadPaved": 21,
	"SiegeEngine": 22, "Trap": 23, "AnimalTrap": 24,
	"Support": 25, "ArcheryTarget": 26, "Chain": 27,
	"Cage": 28, "Stockpile": 29, "Civzone": 30, "Weapon": 31,
	"Wagon": 32, "ScrewPump": 33, "Construction": 34,
	"Hatch": 35, "GrateWall": 36, "GrateFloor": 37,
	"BarsVertical": 38, "BarsFloor": 39, "GearAssembly": 40,
	"AxleHorizontal": 41, "AxleVertical": 42, "WaterWheel": 43,
	"Windmill": 44, "TractionBench": 45, "Slab": 46,
	"Nest": 47, "NestBox": 48, "Hive": 49, "Rollers": 50,
	"Instrument": 51, "Bookcase": 52, "DisplayFurniture": 53,
	"OfferingPlace": 54,
}

# OSDF building kind -> genuine building_type name, for the
# kinds OSDF spawns. Unmapped kinds census under their own
# kind string so nothing is silently renamed.
const KIND_TYPES := {
	"workshop": "Workshop", "carpenter_workshop": "Workshop",
	"embark_wagon": "Wagon", "wagon": "Wagon", "bed": "Bed",
	"table": "Table", "chair": "Chair", "coffin": "Coffin",
	"door": "Door", "floodgate": "Floodgate", "box": "Box",
	"weaponrack": "Weaponrack", "armor_stand": "Armorstand",
	"cabinet": "Cabinet", "statue": "Statue", "well": "Well",
	"bridge": "Bridge", "trade_depot": "TradeDepot", "farm_plot": "FarmPlot",
	"nest_box": "NestBox", "nest": "Nest", "slab": "Slab",
	"traction_bench": "TractionBench", "screw_pump": "ScrewPump",
	"archery_target": "ArcheryTarget", "chain_restraint": "Chain",
	"cage": "Cage", "hatch": "Hatch", "support": "Support",
	"lever": "Trap", "pressure_plate": "Trap",
	"wall": "Construction", "floor": "Construction",
}


static func flag_count() -> int:
	return FLAGS.size()


static func flag_bit(flag_name: String) -> int:
	return int(FLAGS.get(flag_name, -1))


static func flag_name(bit: int) -> String:
	for n in FLAGS:
		if int(FLAGS[n]) == bit:
			return str(n)
	return ""


static func flag_names() -> Array:
	var out: Array = FLAGS.keys()
	out.sort()
	return out


static func building_type_count() -> int:
	return BUILDING_TYPES.size()


static func building_type_value(type_name: String) -> int:
	return int(BUILDING_TYPES.get(type_name, -999))


static func building_type_name(value: int) -> String:
	for n in BUILDING_TYPES:
		if int(BUILDING_TYPES[n]) == value:
			return str(n)
	return ""


static func type_name_for_kind(kind: String) -> String:
	return str(KIND_TYPES.get(kind, kind))


## A flags record in the genuine shape: all 7 named fields,
## exists=true for a placed building unless overridden.
## Returns {} when an override names an unknown flag, so a
## bad staging stages nothing instead of half a record.
static func make_flags(overrides: Dictionary = {}) -> Dictionary:
	for n in overrides:
		if not FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in FLAGS:
		out[str(n)] = bool(overrides.get(str(n), str(n) == "exists"))
	return out


static func is_valid_flags(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == flag_names()


static func true_flags(record: Dictionary) -> Array:
	var out: Array = []
	for n in flag_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## Live census over OSDF building records in the genuine
## readback shape: total, distinct genuine types, by-type,
## exists_true, per-flag true counts, nonzero flag count.
## Buildings staged before this owner existed (old saves) have
## no flags record; they census as exists=false with every
## other flag false, and are counted in missing_flags so the
## gap is visible rather than silently repaired.
static func census(buildings: Array) -> Dictionary:
	var by_type := {}
	var true_counts := {}
	for n in FLAGS:
		true_counts[str(n)] = 0
	var exists_true := 0
	var missing := 0
	for b in buildings:
		var t := type_name_for_kind(str(b.get("kind", "")))
		by_type[t] = int(by_type.get(t, 0)) + 1
		var record: Variant = b.get("flags")
		if not is_valid_flags(record):
			missing += 1
			continue
		for n in FLAGS:
			if bool((record as Dictionary).get(str(n), false)):
				true_counts[str(n)] = int(true_counts[str(n)]) + 1
		if bool((record as Dictionary).get("exists", false)):
			exists_true += 1
	var nonzero := 0
	for n in true_counts:
		if int(true_counts[n]) > 0:
			nonzero += 1
	return {
		"total": buildings.size(),
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"exists_true": exists_true,
		"true_counts": true_counts,
		"nonzero_flags": nonzero,
		"missing_flags": missing,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if FLAGS.size() != 7:
		errors.append("flags %d want 7" % FLAGS.size())
	var bits := {}
	for n in FLAGS:
		var bit := int(FLAGS[n])
		if bits.has(bit):
			errors.append("duplicate flag bit %d" % bit)
		bits[bit] = true
	if bits.has(3):
		errors.append("flag bit 3 must stay a genuine gap")
	if BUILDING_TYPES.size() != 56:
		errors.append("building types %d want 56"
			% BUILDING_TYPES.size())
	var values := {}
	for n in BUILDING_TYPES:
		var v := int(BUILDING_TYPES[n])
		if values.has(v):
			errors.append("duplicate building type value %d" % v)
		values[v] = true
	for kind in KIND_TYPES:
		if not BUILDING_TYPES.has(str(KIND_TYPES[kind])):
			errors.append("kind %s maps to unknown type %s"
				% [str(kind), str(KIND_TYPES[kind])])
	return errors
