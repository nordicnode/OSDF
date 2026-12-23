extends RefCounted
## Item type / itemdef census owner (industry census).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario item-types-census (base save
## region2-00125-04-01, 7 citizens, PASS 17/0, advance
## 7s, tick delta 412): df.item_type 92 keys NONE=-1,
## BAR=0 .. BRANCH=90 dense (BARREL=17 BOX=30 BIN=31,
## no LEATHER type), attrs[0] fields [caption,
## classname, is_caste_mat, is_rawable, is_stackable];
## raws.itemdefs 16 categories [all, ammo, armor, food,
## gloves, helms, instruments, pants, shields, shoes,
## siege_ammo, tools, tools_by_type, toys, trapcomps,
## weapons], 522 definitions in all (= itemdefs.all;
## per category ammo=8 armor=18 food=3 gloves=9
## helms=14 instruments=121 pants=15 shields=5
## shoes=12 siege_ammo=1 tools=267 toys=5
## trapcomps=5 weapons=39; tools_by_type=26 index
## entries, excluded from the total with all); base
## stock 1285 items / 35 distinct types (BOOK=313
## THREAD=275 TOOL=274 WOOD=124 REMAINS=82 SEEDS=35
## SHOES=28 WEAPON=24 ARMOR=15 BARREL=15 GLOVES=15
## BOX=11 DRINK=10, full table below); staged granite
## table id=1378 value=10 volume=3000 + oaken barrel
## id=1379 value=10 volume=2000 both survive; verify
## items=1288 distinct=36 citizens=7.
##
## PARTIAL, named: OSDF now holds the exact 92-type
## enum, validates an explicit item_type on
## spawn_item (unknown type stages nothing), and
## censuses held items by genuine type, classifying a
## held item only from its held item_type field, its
## exact held name, or an unambiguous held kind --
## anything else stays untyped, never invented. The
## 522 definitions and the 1285-item stock are
## recorded genuine counts only, labelled recorded:
## OSDF does not generate the 522 itemdefs (267 tools
## and 121 instruments are mostly world-generated
## rows) or the post-embark stock population here,
## and item behaviour (wear, containment, quality,
## value/volume computation) is not proven by this
## owner. Armor/clothing defs live in
## armor_clothing_types.gd, cited not duplicated.

const ATTRS_FIELDS := ["caption", "classname",
	"is_caste_mat", "is_rawable", "is_stackable"]

# Genuine item_type enum, name -> value, dense -1..90.
const ITEM_TYPES := {
	"NONE": -1, "BAR": 0, "SMALLGEM": 1, "BLOCKS": 2,
	"ROUGH": 3, "BOULDER": 4, "WOOD": 5, "DOOR": 6,
	"FLOODGATE": 7, "BED": 8, "CHAIR": 9, "CHAIN": 10,
	"FLASK": 11, "GOBLET": 12, "INSTRUMENT": 13, "TOY": 14,
	"WINDOW": 15, "CAGE": 16, "BARREL": 17, "BUCKET": 18,
	"ANIMALTRAP": 19, "TABLE": 20, "COFFIN": 21, "STATUE": 22,
	"CORPSE": 23, "WEAPON": 24, "ARMOR": 25, "SHOES": 26,
	"SHIELD": 27, "HELM": 28, "GLOVES": 29, "BOX": 30,
	"BIN": 31, "ARMORSTAND": 32, "WEAPONRACK": 33, "CABINET": 34,
	"FIGURINE": 35, "AMULET": 36, "SCEPTER": 37, "AMMO": 38,
	"CROWN": 39, "RING": 40, "EARRING": 41, "BRACELET": 42,
	"GEM": 43, "ANVIL": 44, "CORPSEPIECE": 45, "REMAINS": 46,
	"MEAT": 47, "FISH": 48, "FISH_RAW": 49, "VERMIN": 50,
	"PET": 51, "SEEDS": 52, "PLANT": 53, "SKIN_TANNED": 54,
	"PLANT_GROWTH": 55, "THREAD": 56, "CLOTH": 57, "TOTEM": 58,
	"PANTS": 59, "BACKPACK": 60, "QUIVER": 61, "CATAPULTPARTS": 62,
	"BALLISTAPARTS": 63, "SIEGEAMMO": 64, "BALLISTAARROWHEAD": 65, "TRAPPARTS": 66,
	"TRAPCOMP": 67, "DRINK": 68, "POWDER_MISC": 69, "CHEESE": 70,
	"FOOD": 71, "LIQUID_MISC": 72, "COIN": 73, "GLOB": 74,
	"ROCK": 75, "PIPE_SECTION": 76, "HATCH_COVER": 77, "GRATE": 78,
	"QUERN": 79, "MILLSTONE": 80, "SPLINT": 81, "CRUTCH": 82,
	"TRACTION_BENCH": 83, "ORTHOPEDIC_CAST": 84, "TOOL": 85, "SLAB": 86,
	"EGG": 87, "BOOK": 88, "SHEET": 89, "BRANCH": 90,
}

# Genuine raws.itemdefs category surface, measured order.
const ITEMDEF_CATEGORIES := ["all", "ammo", "armor",
	"food", "gloves", "helms", "instruments", "pants",
	"shields", "shoes", "siege_ammo", "tools",
	"tools_by_type", "toys", "trapcomps", "weapons"]

# Recorded genuine definition counts, labelled recorded
# only: never presented as OSDF-generated definitions.
# all=522 duplicates the 14 categories below;
# tools_by_type=26 indexes tools; neither is added in.
const RECORDED_DEF_COUNTS := {
	"ammo": 8, "armor": 18, "food": 3, "gloves": 9,
	"helms": 14, "instruments": 121, "pants": 15,
	"shields": 5, "shoes": 12, "siege_ammo": 1,
	"tools": 267, "toys": 5, "trapcomps": 5,
	"weapons": 39,
}
const RECORDED_DEF_TOTAL := 522
const RECORDED_TOOLS_BY_TYPE := 26

# Recorded genuine census + stock, labelled recorded
# only: never presented as OSDF's own held counts.
const GENUINE_CENSUS := {
	"citizens": 7, "item_types": 92,
	"itemdef_categories": 16, "definitions": 522,
	"tools_by_type": 26, "items_baseline": 1285,
	"distinct_types_baseline": 35, "items_after": 1288,
	"distinct_types_after": 36, "tick_delta": 412,
	"controls": 2,
}
const GENUINE_STOCK_BY_TYPE := {
	"BOOK": 313, "THREAD": 275, "TOOL": 274, "WOOD": 124,
	"REMAINS": 82, "SEEDS": 35, "SHOES": 28, "WEAPON": 24,
	"ARMOR": 15, "BARREL": 15, "GLOVES": 15, "BOX": 11,
	"DRINK": 10, "SLAB": 9, "PANTS": 8, "HELM": 7,
	"CLOTH": 5, "CHAIN": 4, "BUCKET": 3, "CRUTCH": 3,
	"PLANT": 3, "QUIVER": 3, "SPLINT": 3, "TRAPCOMP": 3,
	"FISH": 2, "MEAT": 2, "ANVIL": 1, "BED": 1,
	"COFFIN": 1, "CROWN": 1, "DOOR": 1, "EARRING": 1,
	"INSTRUMENT": 1, "SCEPTER": 1, "TOY": 1,
}

# Unambiguous OSDF held kind -> genuine item_type.
# Ambiguous kinds (item, furniture, food, cloth) are
# deliberately absent: those held items classify by
# exact held name below or stay untyped.
const KIND_TO_TYPE := {
	"weapon": "WEAPON", "armor": "ARMOR",
	"mail_shirt": "ARMOR", "breastplate": "ARMOR",
	"cloak": "ARMOR", "shirt": "ARMOR",
	"helm": "HELM", "shield": "SHIELD",
	"buckler": "SHIELD", "trousers": "PANTS",
	"drink": "DRINK", "ale": "DRINK", "wine": "DRINK",
	"beer": "DRINK", "rum": "DRINK", "seeds": "SEEDS",
	"seed": "SEEDS", "bag": "BOX", "chest": "BOX",
	"box": "BOX", "bin": "BIN", "barrel": "BARREL",
	"bucket": "BUCKET", "cage": "CAGE",
	"quiver": "QUIVER", "backpack": "BACKPACK",
	"rope": "TOOL", "wheelbarrow": "TOOL",
	"stepladder": "TOOL", "table": "TABLE",
	"chair": "CHAIR", "bed": "BED", "cabinet": "CABINET",
	"coffin": "COFFIN", "statue": "STATUE",
	"door": "DOOR", "floodgate": "FLOODGATE",
	"hatch": "HATCH_COVER", "grate": "GRATE",
	"chain": "CHAIN", "flask": "FLASK",
	"goblet": "GOBLET", "mug": "GOBLET",
	"instrument": "INSTRUMENT", "toy": "TOY",
	"amulet": "AMULET", "crown": "CROWN",
	"anvil": "ANVIL", "corpse": "CORPSE",
	"remains": "REMAINS", "meat": "MEAT", "fish": "FISH",
	"egg": "EGG", "cheese": "CHEESE", "book": "BOOK",
	"scroll": "SHEET", "paper": "SHEET",
	"thread": "THREAD", "cloth": "CLOTH",
	"leather": "SKIN_TANNED", "log": "WOOD",
	"wood": "WOOD", "boulder": "BOULDER",
	"stone": "BOULDER", "block": "BLOCKS",
	"bar": "BAR", "coin": "COIN", "gem": "GEM",
	"cut_gem": "SMALLGEM", "rough_gem": "ROUGH",
	"slab": "SLAB", "splint": "SPLINT",
	"crutch": "CRUTCH", "traction_bench": "TRACTION_BENCH",
	"quern": "QUERN", "millstone": "MILLSTONE",
	"bolt": "AMMO", "arrow": "AMMO", "dart": "AMMO",
	"trap_component": "TRAPCOMP", "animal_trap": "ANIMALTRAP",
	"armour_stand": "ARMORSTAND",
	"weapon_rack": "WEAPONRACK", "plant": "PLANT",
	"prepared_meal": "FOOD", "meal": "FOOD",
}

# Exact held embark-loadout names whose OSDF kind is
# ambiguous, name (lowercase) -> genuine item_type.
const NAME_TO_TYPE := {
	"iron anvil": "ANVIL",
	"prepared reindeer spleen": "FOOD",
	"cave fish, ♀": "FISH",
	"plump helmets": "PLANT",
	"pig tail thread": "THREAD",
	"pig tail cloth": "CLOTH",
	"pig tail bags": "BOX", "pig tail ropes": "TOOL",
	"large rat leather quivers": "QUIVER",
	"wheelbarrow": "TOOL", "stepladder": "TOOL",
	"wooden buckets": "BUCKET",
	"wooden splints": "SPLINT",
	"wooden crutches": "CRUTCH",
	"granite table": "TABLE", "oaken barrel": "BARREL",
}


static func type_value(type_name: String) -> int:
	return int(ITEM_TYPES.get(type_name, -999))


static func type_name(value: int) -> String:
	for n in ITEM_TYPES:
		if int(ITEM_TYPES[n]) == value:
			return str(n)
	return ""


static func is_valid_type(type_name: String) -> bool:
	return ITEM_TYPES.has(type_name)


## Classify one held item: held item_type field first,
## then exact held name, then unambiguous held kind.
## Returns "" (untyped) rather than inventing a type.
static func type_for_item(item: Dictionary) -> String:
	var held := str(item.get("item_type", ""))
	if held != "":
		return held if is_valid_type(held) else ""
	var by_name := str(NAME_TO_TYPE.get(
		str(item.get("name", "")).to_lower(), ""))
	if by_name != "":
		return by_name
	return str(KIND_TO_TYPE.get(
		str(item.get("kind", "")), ""))


## Live census over OSDF held items only: total, typed,
## untyped, bad (held item_type outside the enum),
## distinct genuine types, by-type, distinct kinds.
static func held_census(items: Array) -> Dictionary:
	var by_type := {}
	var by_kind := {}
	var typed := 0
	var bad := 0
	for it in items:
		var kind := str(it.get("kind", ""))
		by_kind[kind] = int(by_kind.get(kind, 0)) + 1
		var held := str(it.get("item_type", ""))
		if held != "" and not is_valid_type(held):
			bad += 1
		var t := type_for_item(it)
		if t != "":
			typed += 1
			by_type[t] = int(by_type.get(t, 0)) + 1
	return {
		"total": items.size(), "typed": typed,
		"untyped": items.size() - typed, "bad": bad,
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"distinct_kinds": by_kind.size(),
		"by_kind": by_kind,
	}


## Recorded genuine itemdef census, labelled recorded:
## 16 categories, 14 with definitions, 522 in all.
static func recorded_def_census() -> Dictionary:
	var total := 0
	for c in RECORDED_DEF_COUNTS:
		total += int(RECORDED_DEF_COUNTS[c])
	return {
		"categories": ITEMDEF_CATEGORIES.size(),
		"nonempty_categories": RECORDED_DEF_COUNTS.size(),
		"definitions": total,
		"by_category": RECORDED_DEF_COUNTS.duplicate(),
		"tools_by_type": RECORDED_TOOLS_BY_TYPE,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if ITEM_TYPES.size() != 92:
		errors.append("item types %d want 92"
			% ITEM_TYPES.size())
	var seen := {}
	for n in ITEM_TYPES:
		var v := int(ITEM_TYPES[n])
		if seen.has(v):
			errors.append("duplicate value %d" % v)
		seen[v] = true
	for v in range(-1, 91):
		if not seen.has(v):
			errors.append("missing value %d" % v)
	if type_value("NONE") != -1 or type_value("BAR") != 0 \
			or type_value("BARREL") != 17 \
			or type_value("BOX") != 30 \
			or type_value("BIN") != 31 \
			or type_value("BRANCH") != 90:
		errors.append("pinned type ids drifted")
	if ITEM_TYPES.has("LEATHER"):
		errors.append("LEATHER type invented")
	if ATTRS_FIELDS != ["caption", "classname",
			"is_caste_mat", "is_rawable", "is_stackable"]:
		errors.append("attrs fields drifted")
	var defs := recorded_def_census()
	if int(defs["categories"]) != 16 \
			or int(defs["nonempty_categories"]) != 14 \
			or int(defs["definitions"]) != RECORDED_DEF_TOTAL \
			or RECORDED_DEF_TOTAL != 522 \
			or RECORDED_TOOLS_BY_TYPE != 26:
		errors.append("recorded def census drifted")
	var stock_total := 0
	for t in GENUINE_STOCK_BY_TYPE:
		stock_total += int(GENUINE_STOCK_BY_TYPE[t])
		if not is_valid_type(str(t)):
			errors.append("stock type %s unknown" % str(t))
	if stock_total != 1285 \
			or GENUINE_STOCK_BY_TYPE.size() != 35:
		errors.append("recorded stock %d/%d want 1285/35"
			% [stock_total, GENUINE_STOCK_BY_TYPE.size()])
	for k in KIND_TO_TYPE:
		if not is_valid_type(str(KIND_TO_TYPE[k])):
			errors.append("kind %s maps unknown" % str(k))
	for k in NAME_TO_TYPE:
		if not is_valid_type(str(NAME_TO_TYPE[k])):
			errors.append("name %s maps unknown" % str(k))
	return errors
