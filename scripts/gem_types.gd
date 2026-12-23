extends RefCounted
## Gem type / gem material census owner (industry census).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario gem-types-census (base save
## region2-00125-04-01, 7 citizens, PASS 12/0, advance
## 7s, tick delta 354): material.flags.IS_GEM marks
## 127 of 307 inorganics (full sorted id list below;
## spaced ids like "LAPIS LAZULI" and "BLUE JADE", and
## no OPAL / GARNET_RED / JADE / AGATE / JASPER /
## MALACHITE / LAPIS_LAZULI ids); value buckets
## v<=2:38, v3-10:19, v11-30:58, v>30:12; top values
## DIAMOND_BLACK/BLUE/CLEAR/GREEN/RED/YELLOW and
## RUBY_STAR/SAPPHIRE_STAR=60, DIAMOND_FY/EMERALD/
## RUBY/SAPPHIRE=40 (full recorded top 25 below);
## samples RUBY and SAPPHIRE value=40 solid_density=
## 4005 melting=11500, EMERALD value=40 density=2770
## melting=11500, DIAMOND_CLEAR value=60 density=3520
## melting=60001; item_type ROUGH=3 SMALLGEM=1 GEM=43
## (item_types.gd); existing gem stock 0/0/0; staged
## rough rubies value=120 + sapphires value=200 at the
## first citizen both survive; verify gems 127->127,
## inorganics 307->307, citizens=7.
##
## PARTIAL, named: OSDF holds the exact recorded
## 127-id gem table, buckets, top values and 4 sample
## records, but only 4 of the 127 gems exist as held
## OSDF materials (RUBY=36, EMERALD=37, SAPPHIRE=38,
## DIAMOND_CLEAR=39 in sim_world.gd): spawn_item
## stages a gem item only for a held gem material
## whose material int matches, stamps its genuine
## material value, and stages nothing for an absent
## id (OPAL) or a recorded-but-unheld gem (AMETHYST).
## The census counts only held items and held tiles.
## The other 123 gem materials, the 307-entry
## inorganic table, gem item value computation
## (recorded rough rubies=120, sapphires=200),
## cutting, encrusting and trade value are not
## reproduced here.

# Recorded genuine IS_GEM inorganic ids, sorted, 127.
const GEM_IDS := [
	"ALEXANDRITE", "ALMANDINE", "AMBER OPAL",
	"AMETHYST", "AQUAMARINE", "AVENTURINE",
	"BANDED AGATE", "BLACK PYROPE", "BLACK ZIRCON",
	"BLOODSTONE", "BLUE GARNET", "BLUE JADE",
	"BONE OPAL", "BROWN JASPER", "BROWN ZIRCON",
	"CARNELIAN", "CAT'S EYE", "CHERRY OPAL",
	"CHRYSOBERYL", "CHRYSOCOLLA", "CHRYSOPRASE",
	"CINNAMON GROSSULAR", "CITRINE", "CLEAR GARNET",
	"CLEAR TOURMALINE", "CLEAR ZIRCON", "CRYSTAL_ROCK",
	"DEMANTOID", "DENDRITIC AGATE", "DIAMOND_BLACK",
	"DIAMOND_BLUE", "DIAMOND_CLEAR", "DIAMOND_FY",
	"DIAMOND_GREEN", "DIAMOND_LY", "DIAMOND_RED",
	"DIAMOND_YELLOW", "EMERALD", "FIRE AGATE",
	"FIRE OPAL", "FORTIFICATION AGATE", "GOLD OPAL",
	"GOLDEN BERYL", "GOSHENITE", "GRAY CHALCEDONY",
	"GREEN JADE", "GREEN TOURMALINE", "GREEN ZIRCON",
	"HELIODOR", "HONEY YELLOW BERYL", "INDIGO TOURMALINE",
	"JASPER OPAL", "JELLY OPAL", "KUNZITE",
	"LACE AGATE", "LAPIS LAZULI", "LAVENDER JADE",
	"MELANITE", "MILK OPAL", "MILK QUARTZ",
	"MOONSTONE", "MORGANITE", "MORION",
	"MOSS AGATE", "MOSS OPAL", "ONYX",
	"ONYX OPAL", "OPAL_BANDFIRE", "OPAL_BLACK",
	"OPAL_CLARO", "OPAL_CRYSTAL", "OPAL_HARLEQUIN",
	"OPAL_LEVIN", "OPAL_PFIRE", "OPAL_PINFIRE",
	"OPAL_REDFLASH", "OPAL_WHITE", "PERIDOT",
	"PICTURE JASPER", "PINEAPPLE OPAL", "PINK GARNET",
	"PINK JADE", "PINK TOURMALINE", "PIPE OPAL",
	"PLUME AGATE", "PRASE", "PRASE OPAL",
	"PYRITE", "QUARTZ_ROSE", "RED BERYL",
	"RED GROSSULAR", "RED PYROPE", "RED TOURMALINE",
	"RED ZIRCON", "RESIN OPAL", "RHODOLITE",
	"RUBICELLE", "RUBY", "RUBY_STAR",
	"SAPPHIRE", "SAPPHIRE_STAR", "SARD",
	"SARDONYX", "SCHORL", "SHELL OPAL",
	"SMOKY QUARTZ", "SPINEL_PURPLE", "SPINEL_RED",
	"SUNSTONE", "TANZANITE", "TIGER IRON",
	"TIGEREYE", "TOPAZ", "TOPAZOLITE",
	"TSAVORITE", "TUBE AGATE", "TURQUOISE",
	"VARISCITE", "VIOLET SPESSARTINE", "WAX OPAL",
	"WHITE CHALCEDONY", "WHITE JADE", "WOOD OPAL",
	"YELLOW GROSSULAR", "YELLOW JASPER", "YELLOW SPESSARTINE",
	"YELLOW ZIRCON",
]

# Recorded genuine absent ids (spaced forms exist).
const ABSENT_IDS := ["OPAL", "GARNET_RED", "JADE",
	"AGATE", "JASPER", "MALACHITE", "LAPIS_LAZULI"]

# Recorded genuine material_value buckets, sum 127.
const VALUE_BUCKETS := {
	"v<=2": 38, "v3-10": 19, "v11-30": 58, "v>30": 12,
}

# Recorded genuine top 25 by material_value, desc.
const TOP_VALUES := {
	"DIAMOND_BLACK": 60, "DIAMOND_BLUE": 60,
	"DIAMOND_CLEAR": 60, "DIAMOND_GREEN": 60,
	"DIAMOND_RED": 60, "DIAMOND_YELLOW": 60,
	"RUBY_STAR": 60, "SAPPHIRE_STAR": 60,
	"DIAMOND_FY": 40, "EMERALD": 40, "RUBY": 40,
	"SAPPHIRE": 40, "BLUE GARNET": 30,
	"DEMANTOID": 30, "DIAMOND_LY": 30,
	"OPAL_BLACK": 30, "TSAVORITE": 30,
	"CLEAR ZIRCON": 25, "INDIGO TOURMALINE": 25,
	"ALEXANDRITE": 20, "ALMANDINE": 20,
	"AMETHYST": 20, "AQUAMARINE": 20,
	"BLACK PYROPE": 20, "BLACK ZIRCON": 20,
}

# Recorded genuine sample records, exact.
const SAMPLES := {
	"RUBY": {"state_solid": "ruby", "value": 40,
		"solid_density": 4005, "melting": 11500},
	"SAPPHIRE": {"state_solid": "sapphire",
		"value": 40, "solid_density": 4005,
		"melting": 11500},
	"EMERALD": {"state_solid": "emerald", "value": 40,
		"solid_density": 2770, "melting": 11500},
	"DIAMOND_CLEAR": {"state_solid": "clear diamond",
		"value": 60, "solid_density": 3520,
		"melting": 60001},
}

# Recorded genuine census, labelled recorded only.
const GENUINE_CENSUS := {
	"citizens": 7, "gems": 127, "inorganics": 307,
	"stock_rough": 0, "stock_smallgem": 0,
	"stock_gem": 0, "controls": 2, "tick_delta": 354,
	"rough_rubies_value": 120, "sapphires_value": 200,
}

# Genuine gem item_types (item_types.gd enum values).
const GEM_ITEM_TYPES := {
	"ROUGH": 3, "SMALLGEM": 1, "GEM": 43,
}

# The 4 recorded gems OSDF actually holds as tile/item
# materials (sim_world.gd M_RUBY..M_DIAMOND). The other
# 123 recorded gems have no held material yet.
const HELD_MATERIALS := {
	"RUBY": 36, "EMERALD": 37, "SAPPHIRE": 38,
	"DIAMOND_CLEAR": 39,
}

# Unambiguous OSDF held kind -> genuine gem item_type.
const KIND_TO_TYPE := {
	"rough_gem": "ROUGH", "cut_gem": "SMALLGEM",
	"gem": "GEM",
}


static func is_gem(gem_id: String) -> bool:
	return GEM_IDS.has(gem_id)


static func is_held_gem(gem_id: String) -> bool:
	return HELD_MATERIALS.has(gem_id)


static func held_material(gem_id: String) -> int:
	return int(HELD_MATERIALS.get(gem_id, -1))


static func material_value(gem_id: String) -> int:
	if SAMPLES.has(gem_id):
		return int(SAMPLES[gem_id]["value"])
	return int(TOP_VALUES.get(gem_id, -1))


## Genuine gem id for a held item: held gem_id field
## first, else a gem kind on a held gem material.
## Returns "" rather than inventing a gem.
static func gem_id_for_item(item: Dictionary) -> String:
	var held := str(item.get("gem_id", ""))
	if held != "":
		return held if is_gem(held) else ""
	if not KIND_TO_TYPE.has(str(item.get("kind", ""))):
		return ""
	var mat := int(item.get("material", -1))
	for gem_id in HELD_MATERIALS:
		if int(HELD_MATERIALS[gem_id]) == mat:
			return str(gem_id)
	return ""


## Genuine gem item_type for a held item: held
## item_type field first, then unambiguous held kind.
static func type_for_item(item: Dictionary) -> String:
	var held := str(item.get("item_type", ""))
	if held != "":
		return held if GEM_ITEM_TYPES.has(held) else ""
	return str(KIND_TO_TYPE.get(
		str(item.get("kind", "")), ""))


## Live census over OSDF held items only: gem items by
## genuine type and gem id, bad (held gem_id outside
## the recorded 127), distinct gems/types.
static func held_census(items: Array) -> Dictionary:
	var by_type := {"ROUGH": 0, "SMALLGEM": 0, "GEM": 0}
	var by_gem := {}
	var total := 0
	var bad := 0
	for it in items:
		var held_id := str(it.get("gem_id", ""))
		if held_id != "" and not is_gem(held_id):
			bad += 1
		var t := type_for_item(it)
		var g := gem_id_for_item(it)
		if t == "" and g == "":
			continue
		total += 1
		if t != "":
			by_type[t] = int(by_type[t]) + 1
		if g != "":
			by_gem[g] = int(by_gem.get(g, 0)) + 1
	return {
		"total": total, "by_type": by_type,
		"by_gem": by_gem, "bad": bad,
		"distinct_gems": by_gem.size(),
		"distinct_types": by_type.size(),
	}


## Live census over held world tiles only: tiles whose
## material is one of the 4 held gem materials.
static func tile_census(material: PackedByteArray) \
		-> Dictionary:
	var by_gem := {}
	for gem_id in HELD_MATERIALS:
		by_gem[gem_id] = 0
	var total := 0
	for mat in material:
		for gem_id in HELD_MATERIALS:
			if int(HELD_MATERIALS[gem_id]) == int(mat):
				by_gem[gem_id] = int(by_gem[gem_id]) + 1
				total += 1
	return {"tiles": total, "tiles_by_gem": by_gem}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if GEM_IDS.size() != 127:
		errors.append("gem ids %d want 127"
			% GEM_IDS.size())
	var seen := {}
	for gem_id in GEM_IDS:
		if seen.has(gem_id):
			errors.append("duplicate gem %s" % gem_id)
		seen[gem_id] = true
	var sorted_ids := GEM_IDS.duplicate()
	sorted_ids.sort()
	if sorted_ids != GEM_IDS:
		errors.append("gem ids not in recorded order")
	for absent in ABSENT_IDS:
		if is_gem(str(absent)):
			errors.append("absent id %s present" % absent)
	var bucket_total := 0
	for b in VALUE_BUCKETS:
		bucket_total += int(VALUE_BUCKETS[b])
	if bucket_total != 127 \
			or int(VALUE_BUCKETS["v<=2"]) != 38 \
			or int(VALUE_BUCKETS["v3-10"]) != 19 \
			or int(VALUE_BUCKETS["v11-30"]) != 58 \
			or int(VALUE_BUCKETS["v>30"]) != 12:
		errors.append("value buckets drifted")
	if TOP_VALUES.size() != 25:
		errors.append("top values %d want 25"
			% TOP_VALUES.size())
	for gem_id in TOP_VALUES:
		if not is_gem(str(gem_id)):
			errors.append("top gem %s unknown" % gem_id)
	if int(TOP_VALUES["DIAMOND_CLEAR"]) != 60 \
			or int(TOP_VALUES["RUBY_STAR"]) != 60 \
			or int(TOP_VALUES["RUBY"]) != 40 \
			or int(TOP_VALUES["SAPPHIRE"]) != 40 \
			or int(TOP_VALUES["EMERALD"]) != 40:
		errors.append("pinned top values drifted")
	for gem_id in SAMPLES:
		if not is_gem(str(gem_id)) \
				or material_value(str(gem_id)) \
					!= int(SAMPLES[gem_id]["value"]):
			errors.append("sample %s drifted" % gem_id)
	if int(SAMPLES["RUBY"]["solid_density"]) != 4005 \
			or int(SAMPLES["EMERALD"]["solid_density"]) \
				!= 2770 \
			or int(SAMPLES["DIAMOND_CLEAR"]["melting"]) \
				!= 60001:
		errors.append("sample density/melting drifted")
	if GEM_ITEM_TYPES != {"ROUGH": 3, "SMALLGEM": 1,
			"GEM": 43}:
		errors.append("gem item types drifted")
	if HELD_MATERIALS.size() != 4:
		errors.append("held gems %d want 4"
			% HELD_MATERIALS.size())
	for gem_id in HELD_MATERIALS:
		if not is_gem(str(gem_id)):
			errors.append("held gem %s unknown" % gem_id)
	if held_material("RUBY") != 36 \
			or held_material("EMERALD") != 37 \
			or held_material("SAPPHIRE") != 38 \
			or held_material("DIAMOND_CLEAR") != 39 \
			or held_material("AMETHYST") != -1:
		errors.append("held material ints drifted")
	return errors
