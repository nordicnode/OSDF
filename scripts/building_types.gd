extends RefCounted
## Building type/subtype surface owner (industry census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario building-types-census (base save
## region2-00125-04-01, 7 citizens, PASS 16/0, tick delta
## 291): df.building_type 56 keys NONE=-1, Chair=0 ..
## OfferingPlace=54 dense 0..54 (Workshop=13, Furnace=5;
## table owned by building_flags.gd, cited not duplicated),
## attrs[0] fields [classname, name]. Readable subtype enums:
## workshop_type 25 dense 0..24, furnace_type 8 dense 0..7,
## trap_type 6 dense 0..5, siegeengine_type 2 dense 0..1,
## civzone_type 59 sparse ids 0..68, construction_type 38
## NONE=-1 plus dense 0..36, screw_pump_direction 4 dense
## 0..3, shop_type 4 dense 0..3 -- 8 subtype enums, 146
## subtype keys in all. Custom building raws:
## raws.buildings.workshops 2 [SOAP_MAKER "Soap Maker's
## Workshop", SCREW_PRESS "Screw Press"], furnaces 0. The
## base fort held exactly 1 building, Workshop:Carpenters
## id=7 x=92-94 y=104-106 z=175, distinct types 1; staged
## granite door + granite table item controls survived.
##
## PARTIAL, named: OSDF now holds the exact subtype tables
## and custom-workshop raw ids, validates a staged
## subtype_enum/subtype pair (plus custom_building_id for
## Custom) in spawn_building so an unknown pair stages
## nothing, and censuses held buildings by genuine type and
## by subtype. No building is placed or operated by this
## surface: build-menu availability, placement rules,
## footprints per subtype, custom-workshop reactions/jobs,
## civzone/construction/shop behaviour and the genuine
## 1-building base population are not reproduced here --
## OSDF's held census counts only buildings OSDF actually
## holds, and the genuine counts stay labelled recorded.

const BuildingFlags = preload("res://scripts/building_flags.gd")

# Genuine building_type attrs[0] field surface.
const ATTRS_FIELDS := ["classname", "name"]

# Genuine subtype enums, name -> value, exactly as measured.
const SUBTYPE_ENUMS := {
	"workshop_type": {
		"Carpenters": 0, "Farmers": 1, "Masons": 2,
		"Craftsdwarfs": 3, "Jewelers": 4, "MetalsmithsForge": 5,
		"MagmaForge": 6, "Bowyers": 7, "Mechanics": 8,
		"Siege": 9, "Butchers": 10, "Leatherworks": 11,
		"Tanners": 12, "Clothiers": 13, "Fishery": 14,
		"Still": 15, "Loom": 16, "Quern": 17, "Kennels": 18,
		"Kitchen": 19, "Ashery": 20, "Dyers": 21,
		"Millstone": 22, "Custom": 23, "Tool": 24,
	},
	"furnace_type": {
		"WoodFurnace": 0, "Smelter": 1, "GlassFurnace": 2,
		"Kiln": 3, "MagmaSmelter": 4, "MagmaGlassFurnace": 5,
		"MagmaKiln": 6, "Custom": 7,
	},
	"trap_type": {
		"Lever": 0, "PressurePlate": 1, "CageTrap": 2,
		"StoneFallTrap": 3, "WeaponTrap": 4, "TrackStop": 5,
	},
	"siegeengine_type": {"Catapult": 0, "Ballista": 1},
	"civzone_type": {
		"Home": 0, "Depot": 1, "Stockpile": 2,
		"NobleQuarters": 3, "MeadHall": 7, "ThroneRoom": 8,
		"ActivityZone": 9, "Temple": 10, "Kitchen": 11,
		"CaptiveRoom": 12, "TowerTop": 13, "Courtyard": 14,
		"Treasury": 15, "GuardPost": 16, "Entrance": 17,
		"SecretLibrary": 18, "Library": 19, "Plot": 20,
		"MarketStall": 21, "Campground": 23, "CommandTent": 24,
		"Tent": 25, "CommandTentBld": 26, "TentBld": 27,
		"MechanismRoom": 28, "DungeonCell": 29, "AnimalPit": 30,
		"ClothPit": 31, "TanningPit": 32, "ClothClothingPit": 33,
		"LeatherClothingPit": 34, "BoneCarvingPit": 35,
		"GemCuttingPit": 36, "WeaponsmithingPit": 37,
		"BowmakingPit": 38, "BlacksmithingPit": 39,
		"ArmorsmithingPit": 40, "MetalCraftingPit": 41,
		"LeatherworkingPit": 42, "CarpentryPit": 43,
		"StoneworkingPit": 44, "ForgingPit": 45, "FightingPit": 46,
		"AnimalWorkshop": 53, "ClothWorkshop": 54,
		"TanningWorkshop": 55, "ClothClothingWorkshop": 56,
		"LeatherClothingWorkshop": 57, "BoneCarvingWorkshop": 58,
		"GemCuttingWorkshop": 59, "WeaponsmithingWorkshop": 60,
		"BowmakingWorkshop": 61, "BlacksmithingWorkshop": 62,
		"ArmorsmithingWorkshop": 63, "MetalCraftingWorkshop": 64,
		"LeatherworkingShop": 65, "CarpentryWorkshop": 66,
		"StoneworkingWorkshop": 67, "ForgingWorkshop": 68,
	},
	"construction_type": {
		"NONE": -1, "Fortification": 0, "Wall": 1, "Floor": 2,
		"UpStair": 3, "DownStair": 4, "UpDownStair": 5,
		"Ramp": 6, "TrackN": 7, "TrackS": 8, "TrackE": 9,
		"TrackW": 10, "TrackNS": 11, "TrackNE": 12,
		"TrackNW": 13, "TrackSE": 14, "TrackSW": 15,
		"TrackEW": 16, "TrackNSE": 17, "TrackNSW": 18,
		"TrackNEW": 19, "TrackSEW": 20, "TrackNSEW": 21,
		"TrackRampN": 22, "TrackRampS": 23, "TrackRampE": 24,
		"TrackRampW": 25, "TrackRampNS": 26, "TrackRampNE": 27,
		"TrackRampNW": 28, "TrackRampSE": 29, "TrackRampSW": 30,
		"TrackRampEW": 31, "TrackRampNSE": 32,
		"TrackRampNSW": 33, "TrackRampNEW": 34,
		"TrackRampSEW": 35, "TrackRampNSEW": 36,
	},
	"screw_pump_direction": {
		"FromNorth": 0, "FromEast": 1, "FromSouth": 2,
		"FromWest": 3,
	},
	"shop_type": {
		"GeneralStore": 0, "CraftsMarket": 1,
		"ClothingShop": 2, "ExoticClothingShop": 3,
	},
}

# Genuine raws.buildings custom raws, id -> display name.
const CUSTOM_WORKSHOPS := {
	"SOAP_MAKER": "Soap Maker's Workshop",
	"SCREW_PRESS": "Screw Press",
}
const CUSTOM_FURNACES := {}

# Which subtype enum belongs to which genuine building_type,
# where genuine pairs them. Civzone/construction/shop pair
# by name; screw_pump_direction is a direction, not a
# building subtype, and pairs with nothing here.
const TYPE_SUBTYPE_ENUM := {
	"Workshop": "workshop_type", "Furnace": "furnace_type",
	"Trap": "trap_type", "SiegeEngine": "siegeengine_type",
	"Civzone": "civzone_type",
	"Construction": "construction_type", "Shop": "shop_type",
}

# Recorded genuine census, labelled recorded only: never
# presented as OSDF's own held counts.
const GENUINE_CENSUS := {
	"citizens": 7, "building_types": 56, "workshop_id": 13,
	"furnace_id": 5, "subtype_enums": 8, "subtype_keys": 146,
	"custom_workshops": 2, "custom_furnaces": 0,
	"existing_buildings": 1, "distinct_types": 1,
	"existing_type": "Workshop", "existing_subtype": "Carpenters",
	"tick_delta": 291, "controls": 2,
}


static func enum_names() -> Array:
	var out: Array = SUBTYPE_ENUMS.keys()
	out.sort()
	return out


static func subtype_count(enum_name: String) -> int:
	return (SUBTYPE_ENUMS.get(enum_name, {}) as Dictionary).size()


static func subtype_keys_total() -> int:
	var total := 0
	for e in SUBTYPE_ENUMS:
		total += subtype_count(str(e))
	return total


static func subtype_value(enum_name: String,
		subtype_name: String) -> int:
	return int((SUBTYPE_ENUMS.get(enum_name, {}) as Dictionary)
		.get(subtype_name, -999))


static func subtype_name(enum_name: String, value: int) -> String:
	var table: Dictionary = SUBTYPE_ENUMS.get(enum_name, {})
	for n in table:
		if int(table[n]) == value:
			return str(n)
	return ""


static func is_valid_subtype(enum_name: String,
		subtype_name: String) -> bool:
	return subtype_value(enum_name, subtype_name) != -999


## A custom_building_id is only meaningful beside the Custom
## subtype of its own enum, and only for a measured raw id.
static func is_valid_custom(enum_name: String,
		subtype_name: String, custom_id: String) -> bool:
	if subtype_name != "Custom":
		return custom_id == ""
	if enum_name == "workshop_type":
		return CUSTOM_WORKSHOPS.has(custom_id)
	if enum_name == "furnace_type":
		return CUSTOM_FURNACES.has(custom_id)
	return false


## Live census over OSDF held buildings only: total, distinct
## genuine types, by-type, subtyped count, by-subtype
## ("enum:subtype"), and bad = held buildings whose kind
## maps to no genuine building_type. Unsubtyped held
## buildings are counted, never given an invented subtype.
static func held_census(buildings: Array) -> Dictionary:
	var by_type := {}
	var by_subtype := {}
	var subtyped := 0
	var bad := 0
	for b in buildings:
		var t := str(b.get("building_type", ""))
		if t == "":
			t = BuildingFlags.type_name_for_kind(
				str(b.get("kind", "")))
		if not BuildingFlags.BUILDING_TYPES.has(t):
			bad += 1
		by_type[t] = int(by_type.get(t, 0)) + 1
		var enum_name := str(b.get("subtype_enum", ""))
		var subtype := str(b.get("subtype", ""))
		if enum_name != "" and subtype != "":
			if is_valid_subtype(enum_name, subtype):
				subtyped += 1
				var key := enum_name + ":" + subtype
				by_subtype[key] = int(by_subtype.get(key, 0)) + 1
			else:
				bad += 1
	return {
		"total": buildings.size(),
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"subtyped": subtyped,
		"by_subtype": by_subtype,
		"bad": bad,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	var want := {
		"workshop_type": 25, "furnace_type": 8, "trap_type": 6,
		"siegeengine_type": 2, "civzone_type": 59,
		"construction_type": 38, "screw_pump_direction": 4,
		"shop_type": 4,
	}
	if SUBTYPE_ENUMS.size() != 8:
		errors.append("subtype enums %d want 8"
			% SUBTYPE_ENUMS.size())
	for e in want:
		if subtype_count(str(e)) != int(want[e]):
			errors.append("%s %d want %d"
				% [str(e), subtype_count(str(e)), int(want[e])])
	if subtype_keys_total() != 146:
		errors.append("subtype keys %d want 146"
			% subtype_keys_total())
	# Dense enums: values exactly the measured range.
	var dense := {
		"workshop_type": [0, 24], "furnace_type": [0, 7],
		"trap_type": [0, 5], "siegeengine_type": [0, 1],
		"construction_type": [-1, 36],
		"screw_pump_direction": [0, 3], "shop_type": [0, 3],
	}
	for e in dense:
		var seen := {}
		var table: Dictionary = SUBTYPE_ENUMS[e]
		for n in table:
			var v := int(table[n])
			if seen.has(v):
				errors.append("%s duplicate value %d" % [str(e), v])
			seen[v] = true
		for v in range(int(dense[e][0]), int(dense[e][1]) + 1):
			if not seen.has(v):
				errors.append("%s missing value %d" % [str(e), v])
	# Civzone is sparse: ids 0..68 with genuine gaps.
	var civ: Dictionary = SUBTYPE_ENUMS["civzone_type"]
	var civ_values := {}
	for n in civ:
		var v := int(civ[n])
		if civ_values.has(v):
			errors.append("civzone_type duplicate value %d" % v)
		civ_values[v] = true
	for gap in [4, 5, 6, 22, 47, 48, 49, 50, 51, 52]:
		if civ_values.has(gap):
			errors.append("civzone_type gap %d filled" % gap)
	if subtype_name("civzone_type", 68) != "ForgingWorkshop" \
			or subtype_name("civzone_type", 69) != "":
		errors.append("civzone_type top end wrong")
	if CUSTOM_WORKSHOPS.size() != 2 or not CUSTOM_FURNACES.is_empty():
		errors.append("custom raws workshops=%d furnaces=%d want 2/0"
			% [CUSTOM_WORKSHOPS.size(), CUSTOM_FURNACES.size()])
	for t in TYPE_SUBTYPE_ENUM:
		if not BuildingFlags.BUILDING_TYPES.has(str(t)):
			errors.append("type %s unknown" % str(t))
		if not SUBTYPE_ENUMS.has(str(TYPE_SUBTYPE_ENUM[t])):
			errors.append("enum %s unknown"
				% str(TYPE_SUBTYPE_ENUM[t]))
	if int(GENUINE_CENSUS["subtype_keys"]) != subtype_keys_total():
		errors.append("recorded subtype keys drifted")
	return errors
