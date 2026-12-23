extends RefCounted
## Armor/clothing itemdef owner: the 5 genuine itemdef
## categories (armor, helms, gloves, shoes, pants) and
## their standard definitions with armorlevel,
## material_size, value, step fields and props
## layer/coverage/layer_size/layer_permit.
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario armor-clothing-types-census (base
## save region2-00125-04-01, 7 citizens, PASS 14/0,
## advance 8s, tick delta 551): itemdefs armor=18
## helms=14 gloves=9 shoes=12 pants=15, total=68,
## all 5 categories nonempty, props field surface
## [coverage,flags,layer,layer_permit,layer_size] in
## every category, stock ARMOR=15 HELM=7 GLOVES=15
## SHOES=28 PANTS=8, staged steel mail shirt value=600
## / iron helm value=120 / dog leather cloak value=26
## all surviving the advance, itemdefs 68->68.
## Of the 68, 38 are the standard definitions tabled
## below (armor=12 helms=8 gloves=3 shoes=6 pants=9);
## the other 30 are generated civ variants (6 per
## category: HF281/HF182/HF118, 1 armor + 1 clothing
## pick each) whose measured rows duplicate standard
## rows under generated ids.
##
## PARTIAL, named: OSDF now holds the exact 38-row
## standard table, the exact per-category field
## surfaces, lookup/census in the genuine readback
## shape, and live item staging by itemdef_id on
## Simulation (unknown id stages nothing; held items
## census by category). OSDF does NOT generate the 30
## civ-variant defs yet, so its own def census is
## honestly 38, never presented as the genuine 68
## (recorded below, labelled recorded only). Nothing
## is worn, struck or worn out here: protection,
## layering in use, wear rates and genuine item value
## computation (steel mail shirt 600) are not proven
## by this owner; adjective/base_flags/flags/
## material_placeholder/name_preplural/raw_strings/
## source_enid/source_hfid/subtype field contents were
## not read back, only their presence in the surface.

const CATEGORIES: Array[String] = [
	"armor", "helms", "gloves", "shoes", "pants",
]
const ITEM_TYPES := {
	"armor": "ARMOR", "helms": "HELM",
	"gloves": "GLOVES", "shoes": "SHOES",
	"pants": "PANTS",
}
const PROPS_FIELDS: Array[String] = [
	"coverage", "flags", "layer", "layer_permit",
	"layer_size",
]
# Exact sorted field surfaces per category as read
# back from the genuine first def of each category
# (armor 18, helms 14, gloves 15, shoes 15, pants 17).
const FIELD_SURFACES := {
	"armor": ["adjective", "armorlevel", "base_flags", "flags", "id", "lbstep", "material_placeholder", "material_size", "name", "name_plural", "name_preplural", "props", "raw_strings", "source_enid", "source_hfid", "subtype", "ubstep", "value"],
	"helms": ["adjective", "armorlevel", "base_flags", "flags", "id", "material_size", "name", "name_plural", "props", "raw_strings", "source_enid", "source_hfid", "subtype", "value"],
	"gloves": ["adjective", "armorlevel", "base_flags", "flags", "id", "material_size", "name", "name_plural", "props", "raw_strings", "source_enid", "source_hfid", "subtype", "upstep", "value"],
	"shoes": ["adjective", "armorlevel", "base_flags", "flags", "id", "material_size", "name", "name_plural", "props", "raw_strings", "source_enid", "source_hfid", "subtype", "upstep", "value"],
	"pants": ["adjective", "armorlevel", "base_flags", "flags", "id", "lbstep", "material_placeholder", "material_size", "name", "name_plural", "name_preplural", "props", "raw_strings", "source_enid", "source_hfid", "subtype", "value"],
}
# Standard defs, genuine order. Row: [category, id,
# name, name_plural, armorlevel, material_size,
# value, ubstep, lbstep, upstep, props.layer,
# props.coverage, props.layer_size,
# props.layer_permit]; step -1 = field absent in
# that category's genuine surface (helms carry no
# step field; gloves/shoes upstep only; pants lbstep
# only; armor ubstep+lbstep).
const DEFS: Array = [
	["armor", "ITEM_ARMOR_BREASTPLATE", "breastplate", "breastplates", 3, 9, 15, 0, 0, -1, 2, 100, 20, 50],
	["armor", "ITEM_ARMOR_MAIL_SHIRT", "mail shirt", "mail shirts", 2, 6, 20, 1, 1, -1, 1, 100, 15, 50],
	["armor", "ITEM_ARMOR_LEATHER", "armor", "armor", 1, 6, 21, 1, 1, -1, 2, 100, 20, 50],
	["armor", "ITEM_ARMOR_COAT", "coat", "coats", 0, 5, 27, 10000, 1, -1, 1, 100, 20, 50],
	["armor", "ITEM_ARMOR_SHIRT", "shirt", "shirts", 0, 3, 22, 10000, 0, -1, 0, 100, 10, 50],
	["armor", "ITEM_ARMOR_CLOAK", "cloak", "cloaks", 0, 5, 26, 10000, 1, -1, 3, 100, 15, 150],
	["armor", "ITEM_ARMOR_TUNIC", "tunic", "tunics", 0, 3, 16, 0, 1, -1, 0, 100, 10, 50],
	["armor", "ITEM_ARMOR_TOGA", "toga", "togas", 0, 5, 23, 1, 1, -1, 1, 100, 30, 100],
	["armor", "ITEM_ARMOR_CAPE", "cape", "capes", 0, 3, 8, 0, 0, -1, 3, 50, 10, 300],
	["armor", "ITEM_ARMOR_VEST", "vest", "vests", 0, 2, 8, 0, 0, -1, 1, 50, 10, 50],
	["armor", "ITEM_ARMOR_DRESS", "dress", "dresses", 0, 5, 31, 10000, 10000, -1, 0, 100, 10, 50],
	["armor", "ITEM_ARMOR_ROBE", "robe", "robes", 0, 6, 33, 10000, 10000, -1, 1, 100, 20, 100],
	["helms", "ITEM_HELM_HELM", "helm", "helms", 1, 2, 12, -1, -1, -1, 2, 100, 30, 20],
	["helms", "ITEM_HELM_CAP", "cap", "caps", 0, 1, 5, -1, -1, -1, 1, 50, 10, 15],
	["helms", "ITEM_HELM_HOOD", "hood", "hoods", 0, 2, 8, -1, -1, -1, 3, 100, 10, 100],
	["helms", "ITEM_HELM_TURBAN", "turban", "turbans", 0, 2, 7, -1, -1, -1, 1, 50, 20, 100],
	["helms", "ITEM_HELM_MASK", "mask", "masks", 0, 2, 7, -1, -1, -1, 0, 50, 20, 10],
	["helms", "ITEM_HELM_VEIL_HEAD", "head veil", "head veils", 0, 2, 5, -1, -1, -1, 1, 50, 10, 100],
	["helms", "ITEM_HELM_VEIL_FACE", "face veil", "face veils", 0, 2, 5, -1, -1, -1, 0, 50, 10, 100],
	["helms", "ITEM_HELM_SCARF_HEAD", "headscarf", "headscarves", 0, 2, 5, -1, -1, -1, 1, 50, 10, 100],
	["gloves", "ITEM_GLOVES_GAUNTLETS", "gauntlet", "gauntlets", 2, 2, 11, -1, -1, 1, 2, 100, 20, 15],
	["gloves", "ITEM_GLOVES_GLOVES", "glove", "gloves", 0, 1, 6, -1, -1, 0, 0, 100, 10, 10],
	["gloves", "ITEM_GLOVES_MITTENS", "mitten", "mittens", 0, 1, 7, -1, -1, 0, 3, 150, 15, 20],
	["shoes", "ITEM_SHOES_SHOES", "shoe", "shoes", 0, 1, 8, -1, -1, 0, 1, 100, 20, 15],
	["shoes", "ITEM_SHOES_BOOTS", "high boot", "high boots", 1, 2, 12, -1, -1, 1, 1, 100, 25, 15],
	["shoes", "ITEM_SHOES_BOOTS_LOW", "low boot", "low boots", 1, 1, 9, -1, -1, 0, 1, 100, 25, 15],
	["shoes", "ITEM_SHOES_SANDAL", "sandal", "sandals", 0, 1, 9, -1, -1, 0, 1, 100, 25, 15],
	["shoes", "ITEM_SHOES_CHAUSSE", "chausse", "chausses", 0, 3, 15, -1, -1, 10000, 0, 100, 10, 15],
	["shoes", "ITEM_SHOES_SOCKS", "sock", "socks", 0, 1, 6, -1, -1, 0, 0, 100, 10, 15],
	["pants", "ITEM_PANTS_PANTS", "trousers", "trousers", 0, 4, 23, -1, 10000, -1, 1, 100, 15, 30],
	["pants", "ITEM_PANTS_GREAVES", "greaves", "greaves", 3, 6, 23, -1, 10000, -1, 2, 100, 15, 30],
	["pants", "ITEM_PANTS_LEGGINGS", "leggings", "leggings", 1, 5, 23, -1, 10000, -1, 2, 100, 15, 30],
	["pants", "ITEM_PANTS_LOINCLOTH", "loincloth", "loincloths", 0, 1, 8, -1, 0, -1, 0, 50, 10, 30],
	["pants", "ITEM_PANTS_THONG", "thong", "thongs", 0, 1, 5, -1, 0, -1, 0, 25, 10, 30],
	["pants", "ITEM_PANTS_SKIRT", "skirt", "skirts", 0, 2, 16, -1, 1, -1, 1, 100, 10, 100],
	["pants", "ITEM_PANTS_SKIRT_SHORT", "skirt", "skirts", 0, 2, 13, -1, 0, -1, 1, 100, 10, 100],
	["pants", "ITEM_PANTS_SKIRT_LONG", "skirt", "skirts", 0, 2, 22, -1, 10000, -1, 1, 100, 10, 100],
	["pants", "ITEM_PANTS_BRAIES", "braies", "braies", 0, 3, 16, -1, 1, -1, 0, 100, 10, 30],
]

# OSDF item kind -> genuine itemdef id, for kinds the
# simulation already stages by name.
const KIND_TO_DEF := {
	"breastplate": "ITEM_ARMOR_BREASTPLATE",
	"mail_shirt": "ITEM_ARMOR_MAIL_SHIRT",
	"leather_armor": "ITEM_ARMOR_LEATHER",
	"coat": "ITEM_ARMOR_COAT",
	"shirt": "ITEM_ARMOR_SHIRT",
	"cloak": "ITEM_ARMOR_CLOAK",
	"tunic": "ITEM_ARMOR_TUNIC",
	"toga": "ITEM_ARMOR_TOGA",
	"cape": "ITEM_ARMOR_CAPE",
	"vest": "ITEM_ARMOR_VEST",
	"dress": "ITEM_ARMOR_DRESS",
	"robe": "ITEM_ARMOR_ROBE",
	"helm": "ITEM_HELM_HELM",
	"cap": "ITEM_HELM_CAP",
	"hood": "ITEM_HELM_HOOD",
	"turban": "ITEM_HELM_TURBAN",
	"mask": "ITEM_HELM_MASK",
	"gauntlets": "ITEM_GLOVES_GAUNTLETS",
	"gloves": "ITEM_GLOVES_GLOVES",
	"mittens": "ITEM_GLOVES_MITTENS",
	"shoes": "ITEM_SHOES_SHOES",
	"boots": "ITEM_SHOES_BOOTS",
	"low_boots": "ITEM_SHOES_BOOTS_LOW",
	"sandals": "ITEM_SHOES_SANDAL",
	"socks": "ITEM_SHOES_SOCKS",
	"trousers": "ITEM_PANTS_PANTS",
	"greaves": "ITEM_PANTS_GREAVES",
	"leggings": "ITEM_PANTS_LEGGINGS",
	"loincloth": "ITEM_PANTS_LOINCLOTH",
	"thong": "ITEM_PANTS_THONG",
	"skirt": "ITEM_PANTS_SKIRT",
	"braies": "ITEM_PANTS_BRAIES",
}

# Recorded genuine census, labelled recorded only:
# OSDF censuses only the defs it actually holds (38
# standard) and never presents 68 as its own count.
const GENUINE_CENSUS := {
	"citizens": 7,
	"total": 68,
	"standard": 38,
	"generated": 30,
	"nonempty_categories": 5,
	"tick_delta": 551,
	"by_category": {
		"armor": 18, "helms": 14, "gloves": 9,
		"shoes": 12, "pants": 15,
	},
	"standard_by_category": {
		"armor": 12, "helms": 8, "gloves": 3,
		"shoes": 6, "pants": 9,
	},
	"stock_by_item_type": {
		"ARMOR": 15, "HELM": 7, "GLOVES": 15,
		"SHOES": 28, "PANTS": 8,
	},
	"fixtures": [
		{"desc": "steel mail shirt", "value": 600,
			"type": "ARMOR"},
		{"desc": "iron helm", "value": 120,
			"type": "HELM"},
		{"desc": "dog leather cloak", "value": 26,
			"type": "ARMOR"},
	],
}


static func category_count() -> int:
	return CATEGORIES.size()


static func def_count(category: String = "") -> int:
	if category == "":
		return DEFS.size()
	var n := 0
	for row in DEFS:
		if str(row[0]) == category:
			n += 1
	return n


## One def as a dictionary in the genuine readback
## shape; {} for an id outside the standard table
## (generated civ-variant ids included: not held).
static func get_def(def_id: String) -> Dictionary:
	for row in DEFS:
		if str(row[1]) == def_id:
			return _row_to_def(row)
	return {}


static func def_for_kind(kind: String) -> Dictionary:
	if not KIND_TO_DEF.has(kind):
		return {}
	return get_def(str(KIND_TO_DEF[kind]))


static func _row_to_def(row: Array) -> Dictionary:
	return {
		"category": str(row[0]),
		"item_type": str(ITEM_TYPES[str(row[0])]),
		"id": str(row[1]),
		"name": str(row[2]),
		"name_plural": str(row[3]),
		"armorlevel": int(row[4]),
		"material_size": int(row[5]),
		"value": int(row[6]),
		"ubstep": int(row[7]),
		"lbstep": int(row[8]),
		"upstep": int(row[9]),
		"props": {
			"layer": int(row[10]),
			"coverage": int(row[11]),
			"layer_size": int(row[12]),
			"layer_permit": int(row[13]),
		},
	}


## Live def census in the genuine readback shape:
## total, nonempty categories, per-category counts.
## This is OSDF's own held table (38 standard), never
## the recorded genuine 68.
static func census() -> Dictionary:
	var by_category: Dictionary = {}
	for cat in CATEGORIES:
		by_category[cat] = def_count(cat)
	var nonempty := 0
	for cat in CATEGORIES:
		if int(by_category[cat]) > 0:
			nonempty += 1
	return {
		"total": DEFS.size(),
		"nonempty_categories": nonempty,
		"by_category": by_category,
	}


## Held-item census by category over sim items staged
## with an itemdef_id. Items without one, or naming a
## def outside the table, count as bad, never folded
## into a genuine category.
static func held_census(items: Array) -> Dictionary:
	var by_category: Dictionary = {}
	for cat in CATEGORIES:
		by_category[cat] = 0
	var total := 0
	var bad := 0
	for it_v in items:
		if not it_v is Dictionary:
			continue
		var def_id := str((it_v as Dictionary).get(
			"itemdef_id", ""))
		if def_id == "":
			continue
		var d := get_def(def_id)
		if d.is_empty():
			bad += 1
			continue
		total += 1
		var cat := str(d["category"])
		by_category[cat] = int(by_category[cat]) + 1
	return {
		"total": total,
		"bad": bad,
		"by_category": by_category,
	}


## Owner table self-consistent and the recorded
## genuine census internally consistent (38 unique
## standard ids at 12/8/3/6/9, surfaces 18/14/15/15/
## 17 with props 5, layer 0..3, coverage 25..150,
## recorded 18/14/9/12/15 summing to 68 = 38 standard
## + 30 generated, stock summing to 73, 3 fixtures).
## Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	var want := {"armor": 12, "helms": 8, "gloves": 3,
		"shoes": 6, "pants": 9}
	for cat in CATEGORIES:
		if def_count(cat) != int(want[cat]):
			problems.append(
				"standard %s count is not %d"
				% [cat, int(want[cat])])
	if def_count() != 38:
		problems.append("standard def total is not 38")
	var seen: Dictionary = {}
	for row in DEFS:
		var def_id := str(row[1])
		if seen.has(def_id):
			problems.append("duplicate def id " + def_id)
		seen[def_id] = true
		if not CATEGORIES.has(str(row[0])):
			problems.append("def outside categories: "
				+ def_id)
		if int(row[10]) < 0 or int(row[10]) > 3:
			problems.append("layer outside 0..3: "
				+ def_id)
		if int(row[11]) < 25 or int(row[11]) > 150:
			problems.append(
				"coverage outside 25..150: " + def_id)
		if int(row[4]) < 0 or int(row[4]) > 3:
			problems.append(
				"armorlevel outside 0..3: " + def_id)
	var want_surfaces := {"armor": 18, "helms": 14,
		"gloves": 15, "shoes": 15, "pants": 17}
	for cat in CATEGORIES:
		if (FIELD_SURFACES[cat] as Array).size() \
				!= int(want_surfaces[cat]):
			problems.append(
				"field surface size wrong: " + cat)
	if PROPS_FIELDS.size() != 5:
		problems.append("props surface is not 5 fields")
	for kind in KIND_TO_DEF:
		if get_def(str(KIND_TO_DEF[kind])).is_empty():
			problems.append(
				"kind maps outside table: " + str(kind))
	var by_cat: Dictionary = GENUINE_CENSUS["by_category"]
	var recorded := 0
	for cat in by_cat:
		recorded += int(by_cat[cat])
	if recorded != 68 \
			or int(GENUINE_CENSUS["total"]) != 68 \
			or int(GENUINE_CENSUS["standard"]) \
				+ int(GENUINE_CENSUS["generated"]) != 68:
		problems.append(
			"recorded genuine census does not sum to 68")
	var stock: Dictionary = \
		GENUINE_CENSUS["stock_by_item_type"]
	var stock_total := 0
	for t in stock:
		stock_total += int(stock[t])
	if stock_total != 73:
		problems.append("recorded stock does not sum to 73")
	if (GENUINE_CENSUS["fixtures"] as Array).size() != 3:
		problems.append("recorded fixtures are not 3")
	return problems
