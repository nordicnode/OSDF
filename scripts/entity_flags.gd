extends RefCounted
## Entity flag surfaces owner (world/adventure entity census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario entity-flags-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 14/0, tick delta
## 268): df.entity_flags and df.historical_entity_flags both
## expose 0 keys (genuine negatives, kept exact here);
## df.entity_raw_flags has 73 keys, sparse 0..73 with 46
## absent (CIV_CONTROLLABLE=0 .. NO_ARTIFACT_CLAIMS=73);
## df.historical_entity_type has 11 keys (Civilization=0 ..
## Guild=10). The loaded world held 634 entities across 9 of
## the 11 types (no VesselCrew or MilitaryUnit), 552 with any
## flag set, 19 distinct instance flags present, mostly
## unnamed (unk12=549, unk13=433, unk14=205, unk22=46,
## unspecific_race=42, unreliable_lost_last_site=21,
## unk24=16, unk6=15, unk11=15, neighbor=3, player_civ=1,
## player_government=1; full cross-tabs below). Per-type
## samples with true flags, the 57-field entity record
## surface, 9 entity raws with a 50-field surface and sample
## code MOUNTAIN were all measured in the same scene.
## Granite boulder and copper bars controls staged at the
## first citizen survived the advance; entities 634->634,
## distinct types 9->9, citizens 7 across it.
##
## PARTIAL, named: OSDF now holds a historical-entity store
## (Simulation.historical_entities) whose records carry the
## genuine type names and the 19 measured instance-flag
## names, an entity-raw store validated against the 73
## genuine raw flags, and census() cross-tabulating live
## records by type x flags in the genuine readback shape.
## Nothing populates the store from worldgen/history yet:
## the 634-entity population, founding, dissolution,
## alliance, war, player-civ/government assignment and every
## behaviour behind the flags (named or unk*) are not
## simulated, only the 9 measured per-type samples and the
## 1 measured raw code (MOUNTAIN, its own raw flags not
## measured in this scene) are staged by the scenario case,
## and the other 57 entity-record fields are a measured
## surface list, not per-record data. Surfaces and census
## shape exact; population and behaviour not simulated yet.

# Genuine negatives: both enum surfaces expose 0 keys.
const ENTITY_FLAGS_ENUM_KEYS := 0
const HISTORICAL_ENTITY_FLAGS_ENUM_KEYS := 0

# Genuine df.historical_entity_type, 11 keys dense 0..10.
const HISTORICAL_ENTITY_TYPES := {
	"Civilization": 0, "SiteGovernment": 1, "VesselCrew": 2,
	"MigratingGroup": 3, "NomadicGroup": 4, "Religion": 5,
	"MilitaryUnit": 6, "Outcast": 7, "PerformanceTroupe": 8,
	"MerchantCompany": 9, "Guild": 10,
}

# Genuine df.entity_raw_flags, 73 keys sparse 0..73.
# Bit 46 is a genuine gap, not an omission here.
const ENTITY_RAW_FLAGS := {
	"CIV_CONTROLLABLE": 0, "INDIV_CONTROLLABLE": 1,
	"LAYER_LINKED": 2, "INDOOR_WOOD": 3, "WOOD_ARMOR": 4,
	"SIEGER": 5, "AMBUSHER": 6, "BABYSNATCHER": 7,
	"ITEM_THIEF": 8, "CLOTHING": 9, "CURRENCY_BY_YEAR": 10,
	"METAL_PREF": 11, "GEM_PREF": 12, "STONE_PREF": 13,
	"WOOD_WEAPONS": 14, "BUILDS_OUTDOOR_FORTIFICATIONS": 15,
	"RIVER_PRODUCTS": 16, "OCEAN_PRODUCTS": 17,
	"INDOOR_FARMING": 18, "OUTDOOR_FARMING": 19,
	"USE_CAVE_ANIMALS": 20, "USE_EVIL_ANIMALS": 21,
	"USE_ANIMAL_PRODUCTS": 22, "COMMON_DOMESTIC_PACK": 23,
	"COMMON_DOMESTIC_PULL": 24, "COMMON_DOMESTIC_MOUNT": 25,
	"COMMON_DOMESTIC_PET": 26, "SUBTERRANEAN_CLOTHING": 27,
	"USE_EVIL_WOOD": 28, "USE_GOOD_WOOD": 29,
	"USE_EVIL_PLANTS": 30, "USE_GOOD_PLANTS": 31,
	"USE_GOOD_ANIMALS": 32, "USE_ANY_PET_RACE": 33,
	"USE_MISC_PROCESSED_WOOD_PRODUCTS": 34,
	"IMPROVED_BOWS": 35, "OUTDOOR_WOOD": 36,
	"LOCAL_BANDITRY": 37, "BUILDS_OUTDOOR_TOMBS": 38,
	"INVADERS_IGNORE_NEUTRALS": 39,
	"AT_PEACE_WITH_WILDLIFE": 40, "EQUIPMENT_IMPROVEMENTS": 41,
	"ABUSE_BODIES": 42, "UNDEAD_CANDIDATE": 43,
	"GENERATED": 44, "SKULKING": 45, "MERCHANT_NOBILITY": 47,
	"TREE_CAP_DIPLOMACY": 48, "DIPLOMAT_BODYGUARDS": 49,
	"MERCHANT_BODYGUARDS": 50, "INDOOR_ORCHARDS": 51,
	"OUTDOOR_ORCHARDS": 52, "WANDERER": 53,
	"BEAST_HUNTER": 54, "SCOUT": 55, "WILL_ACCEPT_TRIBUTE": 56,
	"INDOOR_GARDENS": 57, "OUTDOOR_GARDENS": 58,
	"MERCENARY": 59, "SITE_GUARDIAN": 60,
	"DIVINE_MAT_WEAPONS": 61, "DIVINE_MAT_ARMOR": 62,
	"DIVINE_MAT_CRAFTS": 63, "DIVINE_MAT_CLOTHING": 64,
	"GENERATE_KEYBOARD_INSTRUMENTS": 65,
	"GENERATE_STRINGED_INSTRUMENTS": 66,
	"GENERATE_WIND_INSTRUMENTS": 67,
	"GENERATE_PERCUSSION_INSTRUMENTS": 68,
	"GENERATE_POETIC_FORMS": 69, "GENERATE_MUSICAL_FORMS": 70,
	"GENERATE_DANCE_FORMS": 71,
	"SET_SCHOLARS_ON_VALUES_AND_JOBS": 72,
	"NO_ARTIFACT_CLAIMS": 73,
}

# The 19 instance-flag names present on genuine entities.
# 14 are unnamed (unk*) in the genuine surface; their bit
# positions were not measured in this scene, so names only
# are owned here, never invented bit values.
const INSTANCE_FLAGS: Array[String] = [
	"neighbor", "player_civ", "player_government", "unk6",
	"unk11", "unk12", "unk13", "unk14", "unk15", "unk16",
	"unk17", "unk18", "unk19", "unk20", "unk22", "unk24",
	"unk26", "unreliable_lost_last_site", "unspecific_race",
]

# Genuine prevalence reference, measured in the scene above.
const GENUINE_TOTAL := 634
const GENUINE_DISTINCT_TYPES := 9
const GENUINE_DISTINCT_FLAGS := 19
const GENUINE_WITH_ANY_FLAG := 552
const GENUINE_BY_TYPE := {
	"Civilization": 82, "Guild": 18, "MerchantCompany": 3,
	"MigratingGroup": 4, "NomadicGroup": 97, "Outcast": 13,
	"PerformanceTroupe": 18, "Religion": 139,
	"SiteGovernment": 260,
}
const GENUINE_WITH_FLAGS_BY_TYPE := {
	"Civilization": 13, "Guild": 18, "MerchantCompany": 3,
	"MigratingGroup": 4, "NomadicGroup": 86, "Outcast": 13,
	"PerformanceTroupe": 18, "Religion": 139,
	"SiteGovernment": 258,
}
const GENUINE_BY_FLAG := {
	"neighbor": 3, "player_civ": 1, "player_government": 1,
	"unk6": 15, "unk11": 15, "unk12": 549, "unk13": 433,
	"unk14": 205, "unk15": 6, "unk16": 1, "unk17": 7,
	"unk18": 7, "unk19": 6, "unk20": 5, "unk22": 46,
	"unk24": 16, "unk26": 1, "unreliable_lost_last_site": 21,
	"unspecific_race": 42,
}
const GENUINE_ENTITY_RAWS := 9

# The 9 measured per-type samples: first entity of each type
# present, with its true flags. Staged by the scenario case;
# never seeded into a fresh fort (genuine-world provenance).
const SAMPLES: Array = [
	{"id": 0, "type": "Civilization", "name": "",
		"true_flags": []},
	{"id": 168, "type": "Guild", "name": "Sosaddomas",
		"true_flags": ["unk12", "unk13", "unspecific_race"]},
	{"id": 341, "type": "MerchantCompany", "name": "Gisuettad",
		"true_flags": ["unk12", "unk13", "unspecific_race"]},
	{"id": 615, "type": "MigratingGroup", "name": "Isilaametha",
		"true_flags": ["unk12", "unk13", "unk14"]},
	{"id": 109, "type": "NomadicGroup", "name": "Spadngo Estrur",
		"true_flags": ["unk12", "unk13", "unk14"]},
	{"id": 128, "type": "Outcast", "name": "Osush An",
		"true_flags": ["unk12", "unk13"]},
	{"id": 230, "type": "PerformanceTroupe", "name": "Sat Snodub",
		"true_flags": ["unk12", "unk13", "unk14",
			"unspecific_race"]},
	{"id": 140, "type": "Religion", "name": "Dasar Somlis",
		"true_flags": ["unk12", "unk13", "unk22"]},
	{"id": 68, "type": "SiteGovernment", "name": "Libash Meban",
		"true_flags": ["unk12", "unk24"]},
]

# Measured record surfaces (field names only; per-record data
# for these fields is not modelled yet -- PARTIAL above).
const ENTITY_FIELDS: Array[String] = [
	"activity_stats", "armies", "army_controllers",
	"artifact_claims", "assignments_by_type", "attack",
	"children", "claims", "derived_resources",
	"divination_sets", "entity_links", "entity_raw",
	"equipment_purchases", "events", "flags",
	"founding_site_government", "guild_professions",
	"hist_figures", "histfig_ids", "honors", "id",
	"major_civ_number", "major_civ_number_2", "meeting_events",
	"name", "nemesis", "nemesis_ids", "next_honors_index",
	"next_member_idx", "next_uniform_id", "occasion_info",
	"performed_dance_forms", "performed_musical_forms",
	"performed_poetic_forms", "populations", "positions",
	"race", "relations", "resources", "save_file_id",
	"site_links", "squads", "tissue_styles", "total_battles",
	"training_knowledge", "type", "uniforms", "unk_1",
	"unk_v40_1a", "unk_v40_1b", "unk_v40_1c", "unk_v40_1d",
	"unk_v40_1e", "unk_v47_1", "unknown1d", "unknown1e",
	"unknown2",
]
const ENTITY_RAW_FIELDS: Array[String] = [
	"active_season", "animal", "art_facet_modifier",
	"art_image_element_modifier", "banditry", "biome_support",
	"code", "creature_ids", "creatures", "currency_str1",
	"currency_str2", "currency_value", "default_site_type",
	"equipment", "ethic", "flags", "friendly_color",
	"gem_shapes", "gem_shapes_str", "index",
	"item_improvement_modifier", "jobs", "land_holder_trigger",
	"likes_site", "max_pop_number", "max_site_pop_number",
	"max_starting_civ_number", "positions", "progress_trigger",
	"raws", "religion", "religion_sphere", "scholar",
	"settlement_biome", "site_variable_positions",
	"source_hfid", "sphere_alignment", "start_biome",
	"stone_shapes", "stone_shapes_str", "symbols",
	"tissue_styles", "tolerates_site", "translation",
	"unk_v4201_1", "values", "variable_positions",
	"variable_value_max", "variable_value_min", "workshops",
]


static func type_count() -> int:
	return HISTORICAL_ENTITY_TYPES.size()


static func type_value(type_name: String) -> int:
	return int(HISTORICAL_ENTITY_TYPES.get(type_name, -999))


static func type_name(value: int) -> String:
	for n in HISTORICAL_ENTITY_TYPES:
		if int(HISTORICAL_ENTITY_TYPES[n]) == value:
			return str(n)
	return ""


static func raw_flag_count() -> int:
	return ENTITY_RAW_FLAGS.size()


static func raw_flag_bit(flag_name: String) -> int:
	return int(ENTITY_RAW_FLAGS.get(flag_name, -1))


static func raw_flag_name(bit: int) -> String:
	for n in ENTITY_RAW_FLAGS:
		if int(ENTITY_RAW_FLAGS[n]) == bit:
			return str(n)
	return ""


static func instance_flag_names() -> Array:
	var out: Array = INSTANCE_FLAGS.duplicate()
	out.sort()
	return out


## A flags record in the genuine shape: all 19 measured
## instance-flag names, false unless named true. Returns {}
## when a name is unknown, so bad staging stages nothing.
static func make_flags(true_names: Array = []) -> Dictionary:
	for n in true_names:
		if not INSTANCE_FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in INSTANCE_FLAGS:
		out[str(n)] = true_names.has(str(n))
	return out


static func is_valid_flags(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == instance_flag_names()


static func true_flags(record: Dictionary) -> Array:
	var out: Array = []
	for n in instance_flag_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## One historical-entity record. Returns {} for an unknown
## type or flag name; the caller assigns/validates the id.
static func make_entity(entity_id: int, type_name_: String,
		entity_name: String, true_names: Array = []) -> Dictionary:
	if not HISTORICAL_ENTITY_TYPES.has(type_name_):
		return {}
	var flags := make_flags(true_names)
	if flags.is_empty():
		return {}
	return {"id": entity_id, "type": type_name_,
		"name": entity_name, "flags": flags}


static func is_valid_entity(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var r := record as Dictionary
	return HISTORICAL_ENTITY_TYPES.has(str(r.get("type", ""))) \
		and is_valid_flags(r.get("flags"))


## One entity-raw record validated against the 73 genuine
## raw flags. Returns {} for an empty code or unknown flag.
static func make_raw(code: String,
		true_names: Array = []) -> Dictionary:
	if code == "":
		return {}
	for n in true_names:
		if not ENTITY_RAW_FLAGS.has(str(n)):
			return {}
	var flags := {}
	for n in ENTITY_RAW_FLAGS:
		flags[str(n)] = true_names.has(str(n))
	return {"code": code, "flags": flags}


## Live census over OSDF historical-entity records in the
## genuine readback shape: total, distinct types, by-type,
## with-flags-by-type, distinct flags present, entities with
## any flag, per-flag true counts (nonzero only, as genuine
## reported), first sample per type, invalid record count.
static func census(entities: Array) -> Dictionary:
	var by_type := {}
	var with_flags := {}
	var by_flag := {}
	var samples := {}
	var any := 0
	var invalid := 0
	for e in entities:
		if not is_valid_entity(e):
			invalid += 1
			continue
		var t := str(e["type"])
		by_type[t] = int(by_type.get(t, 0)) + 1
		if not samples.has(t):
			samples[t] = e
		var tf := true_flags(e["flags"])
		if not tf.is_empty():
			with_flags[t] = int(with_flags.get(t, 0)) + 1
			any += 1
		for n in tf:
			by_flag[str(n)] = int(by_flag.get(str(n), 0)) + 1
	return {
		"total": entities.size() - invalid,
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"with_flags_by_type": with_flags,
		"distinct_flags_present": by_flag.size(),
		"entities_with_any_flag": any,
		"by_flag": by_flag,
		"samples": samples,
		"invalid": invalid,
	}


static func raw_census(raws: Array) -> Dictionary:
	var by_flag := {}
	var codes: Array = []
	for r in raws:
		if not (r is Dictionary) or str(r.get("code", "")) == "":
			continue
		codes.append(str(r["code"]))
		var flags: Variant = r.get("flags", {})
		if flags is Dictionary:
			for n in flags:
				if bool(flags[n]):
					by_flag[str(n)] = \
						int(by_flag.get(str(n), 0)) + 1
	return {"total": codes.size(), "codes": codes,
		"distinct_flags_present": by_flag.size(),
		"by_flag": by_flag}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if HISTORICAL_ENTITY_TYPES.size() != 11:
		errors.append("types %d want 11"
			% HISTORICAL_ENTITY_TYPES.size())
	var values := {}
	for n in HISTORICAL_ENTITY_TYPES:
		var v := int(HISTORICAL_ENTITY_TYPES[n])
		if values.has(v):
			errors.append("duplicate type value %d" % v)
		values[v] = true
	for i in 11:
		if not values.has(i):
			errors.append("type value %d missing" % i)
	if ENTITY_RAW_FLAGS.size() != 73:
		errors.append("raw flags %d want 73"
			% ENTITY_RAW_FLAGS.size())
	var bits := {}
	for n in ENTITY_RAW_FLAGS:
		var bit := int(ENTITY_RAW_FLAGS[n])
		if bits.has(bit):
			errors.append("duplicate raw flag bit %d" % bit)
		bits[bit] = true
	if bits.has(46):
		errors.append("raw flag bit 46 must stay a genuine gap")
	if INSTANCE_FLAGS.size() != 19:
		errors.append("instance flags %d want 19"
			% INSTANCE_FLAGS.size())
	# Genuine reference cross-tabs must reconcile.
	var type_sum := 0
	for n in GENUINE_BY_TYPE:
		type_sum += int(GENUINE_BY_TYPE[n])
	if type_sum != GENUINE_TOTAL:
		errors.append("genuine by-type sum %d want %d"
			% [type_sum, GENUINE_TOTAL])
	var with_sum := 0
	for n in GENUINE_WITH_FLAGS_BY_TYPE:
		with_sum += int(GENUINE_WITH_FLAGS_BY_TYPE[n])
		if int(GENUINE_WITH_FLAGS_BY_TYPE[n]) \
				> int(GENUINE_BY_TYPE.get(n, 0)):
			errors.append("genuine with-flags exceeds by-type "
				+ str(n))
	if with_sum != GENUINE_WITH_ANY_FLAG:
		errors.append("genuine with-flags sum %d want %d"
			% [with_sum, GENUINE_WITH_ANY_FLAG])
	if GENUINE_BY_FLAG.size() != GENUINE_DISTINCT_FLAGS:
		errors.append("genuine by-flag %d want %d"
			% [GENUINE_BY_FLAG.size(), GENUINE_DISTINCT_FLAGS])
	for n in GENUINE_BY_FLAG:
		if not INSTANCE_FLAGS.has(str(n)):
			errors.append("genuine flag %s not in instance "
				% str(n) + "surface")
	if SAMPLES.size() != GENUINE_DISTINCT_TYPES:
		errors.append("samples %d want %d"
			% [SAMPLES.size(), GENUINE_DISTINCT_TYPES])
	for s in SAMPLES:
		if make_entity(int(s["id"]), str(s["type"]),
				str(s["name"]), s["true_flags"]).is_empty():
			errors.append("sample %s invalid" % str(s["type"]))
	if ENTITY_FIELDS.size() != 57:
		errors.append("entity fields %d want 57"
			% ENTITY_FIELDS.size())
	if ENTITY_RAW_FIELDS.size() != 50:
		errors.append("entity raw fields %d want 50"
			% ENTITY_RAW_FIELDS.size())
	return errors
