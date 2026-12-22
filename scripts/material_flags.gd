extends RefCounted
## Material flag surface owner (industry material census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario material-flags-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 14/0, advance 7s,
## tick delta 907): df.material_flags has exactly 74 keys,
## BONE=0 through IS_CERAMIC=74 with bit 73 carrying no name
## (full table in FLAGS below). Across all 307 inorganic
## materials, 25 distinct flags were present and 286
## materials carried at least 1 flag: ITEMS_HARD=251,
## ITEMS_QUERN=210, IS_GEM=127, IS_STONE=89, IS_METAL=36,
## ITEMS_BARRED=34, ITEMS_METAL=34, ITEMS_SCALED=34,
## ENTERS_BLOOD=22, ITEMS_AMMO=17, ITEMS_WEAPON=17,
## ITEMS_ARMOR=16, ITEMS_DIGGER=16, ITEMS_WEAPON_RANGED=16,
## ITEMS_ANVIL=13, ITEMS_SOFT=11, SILK=10,
## NO_STONE_STOCKPILE=6, IS_CERAMIC=3, CRYSTAL_GLASSABLE=1,
## DISPLAY_UNGLAZED=1, LIQUID_MISC=1, LIQUID_MISC_OTHER=1,
## STOCKPILE_THREAD_METAL=1, UNDIGGABLE=1. Genuine negative:
## MAGMA_SAFE, FLUX, SAND and SOIL are not material_flags at
## all (the IS_METAL x MAGMA_SAFE cross-tab read 271
## false/false and 36 true/false, so magma safety lives
## elsewhere, in heat points); IS_GLASS is a real flag
## (bit 49) but 0 of the 307 inorganics carried it. Named
## samples with material_value: IRON=10 and STEEL=30 with
## the same 11 true flags, GOLD=30 with 5, ADAMANTINE=300
## with 13 (the 11 plus ITEMS_SOFT and
## STOCKPILE_THREAD_METAL), GRANITE=1 and OBSIDIAN=3 with
## IS_STONE, ITEMS_HARD, ITEMS_QUERN. The inorganic record
## carries 13 fields and its material record 36 fields
## (INORGANIC_FIELDS / MATERIAL_FIELDS below).
## creature_raws=922 holding 22834 materials and
## plant_raws=224 holding 928 were sized only. Granite
## boulder and steel bars controls staged at the first
## citizen both survived; materials 307->307 and distinct
## flags 25->25 across the advance, citizens=7.
##
## PARTIAL, named: OSDF now holds the exact 74-key flag
## surface, the 6 measured sample material records with
## exact true flags and values, the recorded genuine census
## aggregates above, and a live census over the material
## records it actually holds; spawn_item stamps the genuine
## material-flags record on an item staged with a held
## material_id (granite boulder, steel bars). OSDF does not
## hold the full 307-entry inorganic raws table (6 of 307
## records held), nor the 22834 creature or 928 plant
## materials, and no behaviour behind the flags is
## simulated from them yet: nothing is created, reacted,
## melted, embarked with, stockpiled or forged by reading
## these flags, and magma safety is not derived from this
## surface. The flag surface and samples are exact; the
## full raw table and the behaviour behind it are not here
## yet.

# Genuine df.material_flags: name -> measured bit. Bit 73
# carries no name.
const FLAGS := {
	"BONE": 0, "MEAT": 1, "EDIBLE_VERMIN": 2, "EDIBLE_RAW": 3,
	"EDIBLE_COOKED": 4, "ALCOHOL": 5, "ITEMS_METAL": 6,
	"ITEMS_BARRED": 7, "ITEMS_SCALED": 8, "ITEMS_LEATHER": 9,
	"ITEMS_SOFT": 10, "ITEMS_HARD": 11,
	"IMPLIES_ANIMAL_KILL": 12, "ALCOHOL_PLANT": 13,
	"ALCOHOL_CREATURE": 14, "CHEESE_PLANT": 15,
	"CHEESE_CREATURE": 16, "POWDER_MISC_PLANT": 17,
	"POWDER_MISC_CREATURE": 18, "STOCKPILE_GLOB": 19,
	"LIQUID_MISC_PLANT": 20, "LIQUID_MISC_CREATURE": 21,
	"LIQUID_MISC_OTHER": 22, "WOOD": 23, "THREAD_PLANT": 24,
	"TOOTH": 25, "HORN": 26, "PEARL": 27, "SHELL": 28,
	"LEATHER": 29, "SILK": 30, "SOAP": 31, "ROTS": 32,
	"IS_DYE": 33, "POWDER_MISC": 34, "LIQUID_MISC": 35,
	"STRUCTURAL_PLANT_MAT": 36, "SEED_MAT": 37, "LEAF_MAT": 38,
	"CHEESE": 39, "ENTERS_BLOOD": 40,
	"BLOOD_MAP_DESCRIPTOR": 41, "ICHOR_MAP_DESCRIPTOR": 42,
	"GOO_MAP_DESCRIPTOR": 43, "SLIME_MAP_DESCRIPTOR": 44,
	"PUS_MAP_DESCRIPTOR": 45, "GENERATES_MIASMA": 46,
	"IS_METAL": 47, "IS_GEM": 48, "IS_GLASS": 49,
	"CRYSTAL_GLASSABLE": 50, "ITEMS_WEAPON": 51,
	"ITEMS_WEAPON_RANGED": 52, "ITEMS_ANVIL": 53,
	"ITEMS_AMMO": 54, "ITEMS_DIGGER": 55, "ITEMS_ARMOR": 56,
	"ITEMS_DELICATE": 57, "ITEMS_SIEGE_ENGINE": 58,
	"ITEMS_QUERN": 59, "IS_STONE": 60, "UNDIGGABLE": 61,
	"YARN": 62, "STOCKPILE_GLOB_PASTE": 63,
	"STOCKPILE_GLOB_PRESSED": 64, "DISPLAY_UNGLAZED": 65,
	"DO_NOT_CLEAN_GLOB": 66, "NO_STONE_STOCKPILE": 67,
	"STOCKPILE_THREAD_METAL": 68, "SWEAT_MAP_DESCRIPTOR": 69,
	"TEARS_MAP_DESCRIPTOR": 70, "SPIT_MAP_DESCRIPTOR": 71,
	"EVAPORATES": 72, "IS_CERAMIC": 74,
}

# Names the genuine census probed that are NOT material
# flags. IS_GLASS is deliberately absent here: it is bit 49,
# carried by 0 of the 307 genuine inorganics.
const NOT_FLAGS: Array[String] = [
	"MAGMA_SAFE", "FLUX", "SAND", "SOIL",
]

# The 6 named genuine samples OSDF holds as material
# records: exact true flags and material_value, measured.
const SAMPLES := {
	"IRON": {"material_value": 10, "true_flags": [
		"IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL", "ITEMS_ARMOR",
		"ITEMS_BARRED", "ITEMS_DIGGER", "ITEMS_HARD",
		"ITEMS_METAL", "ITEMS_SCALED", "ITEMS_WEAPON",
		"ITEMS_WEAPON_RANGED"]},
	"STEEL": {"material_value": 30, "true_flags": [
		"IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL", "ITEMS_ARMOR",
		"ITEMS_BARRED", "ITEMS_DIGGER", "ITEMS_HARD",
		"ITEMS_METAL", "ITEMS_SCALED", "ITEMS_WEAPON",
		"ITEMS_WEAPON_RANGED"]},
	"GOLD": {"material_value": 30, "true_flags": [
		"IS_METAL", "ITEMS_BARRED", "ITEMS_HARD", "ITEMS_METAL",
		"ITEMS_SCALED"]},
	"ADAMANTINE": {"material_value": 300, "true_flags": [
		"IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL", "ITEMS_ARMOR",
		"ITEMS_BARRED", "ITEMS_DIGGER", "ITEMS_HARD",
		"ITEMS_METAL", "ITEMS_SCALED", "ITEMS_SOFT",
		"ITEMS_WEAPON", "ITEMS_WEAPON_RANGED",
		"STOCKPILE_THREAD_METAL"]},
	"GRANITE": {"material_value": 1, "true_flags": [
		"IS_STONE", "ITEMS_HARD", "ITEMS_QUERN"]},
	"OBSIDIAN": {"material_value": 3, "true_flags": [
		"IS_STONE", "ITEMS_HARD", "ITEMS_QUERN"]},
}

# Recorded genuine census aggregates over all 307 inorganic
# materials. Recorded only: OSDF holds 6 of the 307 records,
# so these counts are never presented as an OSDF census.
const GENUINE_CENSUS := {
	"total": 307,
	"distinct_flags_present": 25,
	"materials_with_any_flag": 286,
	"by_flag": {
		"CRYSTAL_GLASSABLE": 1, "DISPLAY_UNGLAZED": 1,
		"ENTERS_BLOOD": 22, "IS_CERAMIC": 3, "IS_GEM": 127,
		"IS_METAL": 36, "IS_STONE": 89, "ITEMS_AMMO": 17,
		"ITEMS_ANVIL": 13, "ITEMS_ARMOR": 16,
		"ITEMS_BARRED": 34, "ITEMS_DIGGER": 16,
		"ITEMS_HARD": 251, "ITEMS_METAL": 34, "ITEMS_QUERN": 210,
		"ITEMS_SCALED": 34, "ITEMS_SOFT": 11,
		"ITEMS_WEAPON": 17, "ITEMS_WEAPON_RANGED": 16,
		"LIQUID_MISC": 1, "LIQUID_MISC_OTHER": 1,
		"NO_STONE_STOCKPILE": 6, "SILK": 10,
		"STOCKPILE_THREAD_METAL": 1, "UNDIGGABLE": 1,
	},
	# IS_METAL x MAGMA_SAFE cross-tab, recorded: magma safety
	# is not a material flag, so the true column read 0.
	"metal_magma_safe": {
		"metal=false,magma_safe=false": 271,
		"metal=true,magma_safe=false": 36,
	},
	"creature_raws": 922,
	"creature_materials": 22834,
	"plant_raws": 224,
	"plant_materials": 928,
}

# Genuine record field surfaces, measured.
const INORGANIC_FIELDS: Array[String] = [
	"economic_uses", "environment", "environment_spec", "flags",
	"id", "material", "metal_ore", "source_hfid", "str",
	"thread_metal", "times_used_land", "times_used_ocean",
	"unk_v4201_1",
]
const MATERIAL_FIELDS: Array[String] = [
	"basic_color", "block_name", "build_color",
	"butcher_special_subtype", "butcher_special_type",
	"extract_storage", "flags", "food_mat_index", "gem_name1",
	"gem_name2", "hardens_with_water", "heat", "id",
	"item_symbol", "liquid_density", "material_value",
	"meat_name", "molar_mass", "powder_dye", "powder_dye_str",
	"prefix", "reaction_class", "reaction_product", "soap_level",
	"solid_density", "state_adj", "state_color",
	"state_color_str", "state_name", "stone_name", "strength",
	"syndrome", "temp_diet_info", "tile", "tile_color", "unk_41c",
]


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


## A flags record in the genuine shape: all 74 named fields,
## true only for the named true flags. Returns {} when a
## name is not a genuine material flag, so a bad staging
## stages nothing instead of half a record.
static func make_flags(true_names: Array = []) -> Dictionary:
	for n in true_names:
		if not FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in FLAGS:
		out[str(n)] = str(n) in true_names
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


## One held material record in the genuine readback shape,
## or {} for a material OSDF does not hold yet.
static func sample_record(material_id: String) -> Dictionary:
	if not SAMPLES.has(material_id):
		return {}
	var sample: Dictionary = SAMPLES[material_id]
	return {
		"id": material_id,
		"material_value": int(sample["material_value"]),
		"flags": make_flags(sample["true_flags"]),
	}


static func sample_records() -> Array:
	var out: Array = []
	var ids: Array = SAMPLES.keys()
	ids.sort()
	for material_id in ids:
		out.append(sample_record(str(material_id)))
	return out


## Live census over material records OSDF actually holds, in
## the genuine readback shape: total, distinct flags
## present, materials with any flag, per-flag true counts.
## Records without a valid flags record are counted in
## missing_flags so the gap is visible rather than silently
## repaired. This never claims the recorded 307-material
## genuine census; that stays in GENUINE_CENSUS, labelled.
static func census(records: Array) -> Dictionary:
	var by_flag := {}
	var any_flag := 0
	var missing := 0
	for r in records:
		var record: Variant = r.get("flags")
		if not is_valid_flags(record):
			missing += 1
			continue
		var has := false
		for n in FLAGS:
			if bool((record as Dictionary).get(str(n), false)):
				by_flag[str(n)] = int(by_flag.get(str(n), 0)) + 1
				has = true
		if has:
			any_flag += 1
	return {
		"total": records.size(),
		"distinct_flags_present": by_flag.size(),
		"materials_with_any_flag": any_flag,
		"by_flag": by_flag,
		"missing_flags": missing,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if FLAGS.size() != 74:
		errors.append("flags %d want 74" % FLAGS.size())
	var bits := {}
	for n in FLAGS:
		var bit := int(FLAGS[n])
		if bits.has(bit):
			errors.append("duplicate flag bit %d" % bit)
		bits[bit] = true
	for bit in range(0, 73):
		if not bits.has(bit):
			errors.append("flag bit %d missing" % bit)
	if bits.has(73):
		errors.append("flag bit 73 named, genuine gap")
	if not bits.has(74):
		errors.append("flag bit 74 missing")
	for n in NOT_FLAGS:
		if FLAGS.has(n):
			errors.append("%s named, genuine not a flag" % n)
	if flag_bit("IS_GLASS") != 49:
		errors.append("IS_GLASS bit %d want 49" % flag_bit("IS_GLASS"))
	if SAMPLES.size() != 6:
		errors.append("samples %d want 6" % SAMPLES.size())
	for material_id in SAMPLES:
		var sample: Dictionary = SAMPLES[material_id]
		for n in sample["true_flags"]:
			if not FLAGS.has(str(n)):
				errors.append("%s true flag %s unknown"
					% [material_id, n])
		if int(sample["material_value"]) <= 0:
			errors.append("%s material_value not positive"
				% material_id)
	var genuine_by: Dictionary = GENUINE_CENSUS["by_flag"]
	if genuine_by.size() != int(
			GENUINE_CENSUS["distinct_flags_present"]):
		errors.append("genuine distinct %d want by_flag %d" % [
			int(GENUINE_CENSUS["distinct_flags_present"]),
			genuine_by.size()])
	for n in genuine_by:
		if not FLAGS.has(str(n)):
			errors.append("genuine by_flag %s unknown" % n)
		if int(genuine_by[n]) > int(GENUINE_CENSUS["total"]):
			errors.append("genuine by_flag %s over total" % n)
	if int(GENUINE_CENSUS["materials_with_any_flag"]) \
			> int(GENUINE_CENSUS["total"]):
		errors.append("genuine any-flag over total")
	var cross: Dictionary = GENUINE_CENSUS["metal_magma_safe"]
	var cross_total := 0
	for k in cross:
		cross_total += int(cross[k])
	if cross_total != int(GENUINE_CENSUS["total"]):
		errors.append("genuine cross-tab %d want total %d" % [
			cross_total, int(GENUINE_CENSUS["total"])])
	if int(cross.get("metal=true,magma_safe=false", 0)) \
			!= int(genuine_by.get("IS_METAL", 0)):
		errors.append("genuine cross-tab metal != IS_METAL")
	if INORGANIC_FIELDS.size() != 13:
		errors.append("inorganic fields %d want 13"
			% INORGANIC_FIELDS.size())
	if MATERIAL_FIELDS.size() != 36:
		errors.append("material fields %d want 36"
			% MATERIAL_FIELDS.size())
	return errors
