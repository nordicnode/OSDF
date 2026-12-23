extends RefCounted
## World site type surface and store owner (world map,
## embark, legends, holdings/offsite site identity).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario site-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 14/0, advance 7s,
## tick delta 467): df.world_site_type has exactly 11 keys,
## dense 0..10 in the order tabled below (PlayerFortress=0 ..
## Monument=10), and df.abstract_building_type has exactly
## 13 keys, dense 0..12 (MEAD_HALL=0 .. TOWER=12). The base
## world held 436 sites across 10 distinct types, all 436
## named, ImportantLocation the only absent type, 215
## abstract buildings and 2262 entity links in total; the
## per-type counts, named/buildings/entity_links aggregates,
## created_year spans and one sample per present type are
## recorded below. The embark site was id=436, type
## PlayerFortress, name "Erushtathtat", pos 51,48, civ_id=-1,
## cur_owner_id=-1, buildings=0, entity_links=2, created
## year 125. A site record's field surface was exactly the
## 84 fields tabled below. Granite boulder (id 1378) and
## steel bars (id 1379) controls at the first citizen both
## survived the advance, and total and distinct counts
## stayed 436->436 and 10->10.
##
## PARTIAL, named: OSDF now holds the exact 11-key site-type
## table, the exact 13-key abstract-building-type table,
## the 84-field record shape, a live world-site store on
## Simulation (record_world_site / world_site_census /
## embark_world_site, persisted in saves, seeded at reset
## with the embark PlayerFortress) and a census in the
## genuine readback shape. No worldgen/history generator
## produces the genuine 436-site population yet (the
## recorded census below is labelled recorded only and is
## never presented as OSDF's own count; a fresh OSDF fort
## honestly censuses 1 site / 1 type), no site is visited,
## founded, grown, conquered or generated live, and
## unloaded-site populations are not modelled. A record's
## name is an interim plain string (genuine holds a language
## name structure), buildings are interim abstract-building
## type values only (no location entity store yet, so
## location-types-census stays BLOCKED), entity_links are
## interim entity ids only (no link record shape measured),
## the embark site carries 0 entity links against the
## genuine 2, and pos is -1,-1 unless embark region
## coordinates were supplied. Fresh-record defaults were
## not measured by the genuine scene, so created_tick,
## index, next_* counters, realization, resident_count,
## seeds, subtype_info and every unk_* field carry interim
## -1/0/empty values, bounds default to pos, and
## is_fortress/is_mountain_halls are interim derivations
## from type. The type surface above is exact; the world
## population and behaviour behind it are not.

# Genuine df.world_site_type, dense 0..10 in measured order.
const SITE_TYPES: Array[String] = [
	"PlayerFortress", "DarkFortress", "Cave",
	"MountainHalls", "ForestRetreat", "Town",
	"ImportantLocation", "LairShrine", "Fortress", "Camp",
	"Monument",
]

# Genuine df.abstract_building_type, dense 0..12 in
# measured order.
const ABSTRACT_BUILDING_TYPES: Array[String] = [
	"MEAD_HALL", "KEEP", "TEMPLE", "DARK_TOWER", "MARKET",
	"TOMB", "DUNGEON", "UNDERWORLD_SPIRE", "INN_TAVERN",
	"LIBRARY", "COUNTING_HOUSE", "GUILDHALL", "TOWER",
]

# Genuine world_site field surface, sorted as read back (84).
const FIELD_SURFACE: Array[String] = [
	"buildings", "civ_id", "created_tick", "created_year",
	"cultural_identities", "cur_owner_id", "deaths",
	"entity_links", "flags", "global_max_x", "global_max_y",
	"global_min_x", "global_min_y", "id", "index",
	"is_fortress", "is_mountain_halls", "name",
	"next_building_id", "next_property_ownership_id", "pos",
	"property_ownership", "realization", "resident_count",
	"rgn_max_x", "rgn_max_y", "rgn_max_z", "rgn_min_x",
	"rgn_min_y", "rgn_min_z", "seed1", "seed2",
	"subtype_info", "type", "unk_1", "unk_10", "unk_11",
	"unk_110", "unk_114", "unk_118", "unk_11c", "unk_12",
	"unk_120", "unk_124", "unk_128", "unk_13", "unk_13c",
	"unk_14", "unk_15", "unk_16", "unk_17", "unk_170",
	"unk_174", "unk_178", "unk_18", "unk_188", "unk_18c",
	"unk_19", "unk_19c", "unk_2", "unk_20", "unk_21",
	"unk_21c", "unk_22", "unk_23", "unk_24", "unk_25",
	"unk_3", "unk_3a8", "unk_3b0", "unk_9", "unk_v40_2",
	"unk_v40_4a", "unk_v40_4b", "unk_v40_4c", "unk_v40_4d",
	"unk_v40_4d_next_id", "unk_v40_5", "unk_v42_1",
	"unk_v43_2", "unk_v43_3", "unk_v43_4", "unk_v47_1",
	"unk_v47_2",
]

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the world sites it actually holds, and
# never presents these counts as its own. Sample names are
# omitted where the genuine log's encoding corrupted them;
# the embark sample name read back clean.
const GENUINE_CENSUS := {
	"citizens": 7,
	"type_keys": 11,
	"abstract_building_type_keys": 13,
	"total": 436,
	"distinct_types": 10,
	"named": 436,
	"buildings": 215,
	"entity_links": 2262,
	"tick_delta": 467,
	"absent_types": ["ImportantLocation"],
	"embark": {
		"id": 436, "type": "PlayerFortress",
		"name": "Erushtathtat", "pos_x": 51, "pos_y": 48,
		"civ_id": -1, "cur_owner_id": -1, "buildings": 0,
		"entity_links": 2, "created_year": 125,
	},
	"by_type": {
		"Camp": {"count": 55, "named": 55, "buildings": 0,
			"entity_links": 55, "created_min": -1,
			"created_max": -1, "sample_id": 269,
			"sample_pos_x": 19, "sample_pos_y": 23,
			"sample_civ_id": 585, "sample_cur_owner_id": -1},
		"Cave": {"count": 5, "named": 5, "buildings": 2,
			"entity_links": 4, "created_min": -1,
			"created_max": -1, "sample_id": 1,
			"sample_pos_x": 23, "sample_pos_y": 46,
			"sample_civ_id": -1, "sample_cur_owner_id": -1},
		"DarkFortress": {"count": 77, "named": 77,
			"buildings": 27, "entity_links": 179,
			"created_min": 1, "created_max": 115,
			"sample_id": 9, "sample_pos_x": 3,
			"sample_pos_y": 50, "sample_civ_id": 75,
			"sample_cur_owner_id": 76},
		"ForestRetreat": {"count": 30, "named": 30,
			"buildings": 18, "entity_links": 127,
			"created_min": 1, "created_max": 96,
			"sample_id": 8, "sample_pos_x": 36,
			"sample_pos_y": 11, "sample_civ_id": 71,
			"sample_cur_owner_id": 72},
		"Fortress": {"count": 27, "named": 27,
			"buildings": 13, "entity_links": 37,
			"created_min": 31, "created_max": 124,
			"sample_id": 68, "sample_pos_x": 38,
			"sample_pos_y": 24, "sample_civ_id": 174,
			"sample_cur_owner_id": 174},
		"LairShrine": {"count": 112, "named": 112,
			"buildings": 0, "entity_links": 0,
			"created_min": -10000, "created_max": 123,
			"sample_id": 270, "sample_pos_x": 26,
			"sample_pos_y": 41, "sample_civ_id": -1,
			"sample_cur_owner_id": -1},
		"Monument": {"count": 7, "named": 7,
			"buildings": 13, "entity_links": 11,
			"created_min": -1, "created_max": 50,
			"sample_id": 18, "sample_pos_x": 20,
			"sample_pos_y": 50, "sample_civ_id": -1,
			"sample_cur_owner_id": 95},
		"MountainHalls": {"count": 35, "named": 35,
			"buildings": 28, "entity_links": 324,
			"created_min": 1, "created_max": 113,
			"sample_id": 6, "sample_pos_x": 44,
			"sample_pos_y": 43, "sample_civ_id": 67,
			"sample_cur_owner_id": 68},
		"PlayerFortress": {"count": 1, "named": 1,
			"buildings": 0, "entity_links": 2,
			"created_min": 125, "created_max": 125,
			"sample_id": 436, "sample_pos_x": 51,
			"sample_pos_y": 48, "sample_civ_id": -1,
			"sample_cur_owner_id": -1},
		"Town": {"count": 87, "named": 87, "buildings": 114,
			"entity_links": 1523, "created_min": 1,
			"created_max": 114, "sample_id": 7,
			"sample_pos_x": 11, "sample_pos_y": 42,
			"sample_civ_id": 69, "sample_cur_owner_id": 70},
	},
	"controls": ["granite", "steel bars"],
}


static func site_type_count() -> int:
	return SITE_TYPES.size()


static func site_type_name(value: int) -> String:
	if value < 0 or value >= SITE_TYPES.size():
		return ""
	return SITE_TYPES[value]


## Genuine name -> measured world_site_type value; -1 for
## anything else.
static func site_type_value(type_name: String) -> int:
	return SITE_TYPES.find(type_name)


static func is_site_type(value: int) -> bool:
	return value >= 0 and value < SITE_TYPES.size()


static func abstract_building_type_count() -> int:
	return ABSTRACT_BUILDING_TYPES.size()


static func abstract_building_type_name(value: int) -> String:
	if value < 0 or value >= ABSTRACT_BUILDING_TYPES.size():
		return ""
	return ABSTRACT_BUILDING_TYPES[value]


## Genuine name -> measured abstract_building_type value;
## -1 for anything else.
static func abstract_building_type_value(
		type_name: String) -> int:
	return ABSTRACT_BUILDING_TYPES.find(type_name)


static func is_abstract_building_type(value: int) -> bool:
	return value >= 0 \
		and value < ABSTRACT_BUILDING_TYPES.size()


## One record in the genuine 84-field shape. Returns {}
## (staging nothing) for a type or abstract-building type
## outside the measured tables or an id below 1 (genuine
## sample ids ran 1..436). name is an interim plain string,
## buildings are interim abstract-building type values and
## entity_links interim entity ids (named in the header).
static func make_record(record_id: int, type_value: int,
		site_name: String, pos_x: int, pos_y: int,
		civ_id: int, cur_owner_id: int, created_year: int,
		building_types: Array = [],
		entity_link_ids: Array = []) -> Dictionary:
	if record_id < 1 or not is_site_type(type_value):
		return {}
	var buildings: Array = []
	for building_v in building_types:
		var building_value := int(building_v) \
			if building_v is int or building_v is float \
			else abstract_building_type_value(str(building_v))
		if not is_abstract_building_type(building_value):
			return {}
		buildings.append(building_value)
	var entity_links: Array = []
	for link_v in entity_link_ids:
		entity_links.append(int(link_v))
	return {
		"buildings": buildings,
		"civ_id": civ_id,
		"created_tick": -1,
		"created_year": created_year,
		"cultural_identities": [],
		"cur_owner_id": cur_owner_id,
		"deaths": [],
		"entity_links": entity_links,
		"flags": [],
		"global_max_x": pos_x,
		"global_max_y": pos_y,
		"global_min_x": pos_x,
		"global_min_y": pos_y,
		"id": record_id,
		"index": -1,
		"is_fortress": type_value in [0, 8],
		"is_mountain_halls": type_value == 3,
		"name": site_name,
		"next_building_id": 0,
		"next_property_ownership_id": 0,
		"pos": {"x": pos_x, "y": pos_y},
		"property_ownership": [],
		"realization": -1,
		"resident_count": 0,
		"rgn_max_x": pos_x,
		"rgn_max_y": pos_y,
		"rgn_max_z": 0,
		"rgn_min_x": pos_x,
		"rgn_min_y": pos_y,
		"rgn_min_z": 0,
		"seed1": 0,
		"seed2": 0,
		"subtype_info": -1,
		"type": type_value,
		"unk_1": 0, "unk_10": 0, "unk_11": 0, "unk_110": 0,
		"unk_114": 0, "unk_118": 0, "unk_11c": 0,
		"unk_12": 0, "unk_120": 0, "unk_124": 0,
		"unk_128": 0, "unk_13": 0, "unk_13c": 0,
		"unk_14": 0, "unk_15": 0, "unk_16": 0, "unk_17": 0,
		"unk_170": 0, "unk_174": 0, "unk_178": 0,
		"unk_18": 0, "unk_188": 0, "unk_18c": 0,
		"unk_19": 0, "unk_19c": 0, "unk_2": 0, "unk_20": 0,
		"unk_21": 0, "unk_21c": 0, "unk_22": 0, "unk_23": 0,
		"unk_24": 0, "unk_25": 0, "unk_3": 0,
		"unk_3a8": 0, "unk_3b0": 0, "unk_9": 0,
		"unk_v40_2": 0, "unk_v40_4a": 0, "unk_v40_4b": 0,
		"unk_v40_4c": 0, "unk_v40_4d": 0,
		"unk_v40_4d_next_id": 0, "unk_v40_5": 0,
		"unk_v42_1": 0, "unk_v43_2": 0, "unk_v43_3": 0,
		"unk_v43_4": 0, "unk_v47_1": 0, "unk_v47_2": 0,
	}


## A held record is valid when it carries exactly the
## 84 genuine fields, a measured type, measured
## abstract-building types and a pos with x/y.
static func is_valid_record(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != Array(FIELD_SURFACE):
		return false
	if int(rec.get("id", 0)) < 1:
		return false
	if not is_site_type(int(rec.get("type", -1))):
		return false
	if not rec.get("name") is String \
			or not rec.get("pos") is Dictionary \
			or not rec.get("buildings") is Array \
			or not rec.get("entity_links") is Array:
		return false
	var pos: Dictionary = rec["pos"]
	if not pos.has("x") or not pos.has("y"):
		return false
	for building_v in rec["buildings"]:
		if not is_abstract_building_type(int(building_v)):
			return false
	return true


## Live census in the genuine readback shape: total,
## distinct types present, named total, buildings and
## entity_links totals, per-type count/named/buildings/
## entity_links/created_year span, absent types and one
## sample per type present. Records that fail validation
## count as bad, never silently folded into a genuine type.
static func census(records: Array) -> Dictionary:
	var by_type: Dictionary = {}
	var samples: Dictionary = {}
	var bad := 0
	var named := 0
	var buildings_total := 0
	var entity_links_total := 0
	for rec_v in records:
		if not is_valid_record(rec_v):
			bad += 1
			continue
		var rec: Dictionary = rec_v
		var type_name := site_type_name(int(rec["type"]))
		var agg: Dictionary = by_type.get(type_name, {
			"count": 0, "named": 0, "buildings": 0,
			"entity_links": 0, "created_min": 99999,
			"created_max": -99999})
		agg["count"] = int(agg["count"]) + 1
		if str(rec["name"]) != "":
			agg["named"] = int(agg["named"]) + 1
			named += 1
		var n_buildings: int = (rec["buildings"] as Array).size()
		var n_links: int = \
			(rec["entity_links"] as Array).size()
		agg["buildings"] = int(agg["buildings"]) + n_buildings
		agg["entity_links"] = \
			int(agg["entity_links"]) + n_links
		buildings_total += n_buildings
		entity_links_total += n_links
		var created_year := int(rec["created_year"])
		agg["created_min"] = mini(
			int(agg["created_min"]), created_year)
		agg["created_max"] = maxi(
			int(agg["created_max"]), created_year)
		by_type[type_name] = agg
		if not samples.has(type_name):
			var pos: Dictionary = rec["pos"]
			samples[type_name] = \
				"%s id=%d name=\"%s\" pos=%d,%d civ_id=%d cur_owner_id=%d" % [
					type_name, int(rec["id"]),
					str(rec["name"]), int(pos["x"]),
					int(pos["y"]), int(rec["civ_id"]),
					int(rec["cur_owner_id"])]
	var absent: Array[String] = []
	for type_name in SITE_TYPES:
		if not by_type.has(type_name):
			absent.append(type_name)
	return {
		"total": records.size(),
		"bad": bad,
		"distinct_types": by_type.size(),
		"named": named,
		"buildings": buildings_total,
		"entity_links": entity_links_total,
		"by_type": by_type,
		"absent_types": absent,
		"samples": samples,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (11 dense site types,
## 13 dense abstract-building types, fresh record has
## exactly the 84 genuine fields, recorded by-type counts
## sum to 436 across 10 present types with 1 absent,
## recorded named/buildings/entity_links sum to
## 436/215/2262). Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if SITE_TYPES.size() != 11:
		problems.append("world_site_type table is not 11 keys")
	for i in SITE_TYPES.size():
		if site_type_value(SITE_TYPES[i]) != i:
			problems.append(
				"site type %s is not dense at %d"
				% [SITE_TYPES[i], i])
	if ABSTRACT_BUILDING_TYPES.size() != 13:
		problems.append(
			"abstract_building_type table is not 13 keys")
	for i in ABSTRACT_BUILDING_TYPES.size():
		if abstract_building_type_value(
				ABSTRACT_BUILDING_TYPES[i]) != i:
			problems.append(
				"abstract building type %s is not dense at %d"
				% [ABSTRACT_BUILDING_TYPES[i], i])
	if FIELD_SURFACE.size() != 84:
		problems.append("field surface is not 84 fields")
	var sorted_surface: Array = Array(FIELD_SURFACE)
	sorted_surface.sort()
	if sorted_surface != Array(FIELD_SURFACE):
		problems.append("field surface is not sorted")
	var fresh := make_record(1, 0, "", -1, -1, -1, -1, 1)
	var keys: Array = fresh.keys()
	keys.sort()
	if keys != Array(FIELD_SURFACE) or not is_valid_record(fresh):
		problems.append("fresh record is not the 84-field shape")
	var by_type: Dictionary = GENUINE_CENSUS["by_type"]
	var recorded_total := 0
	var recorded_named := 0
	var recorded_buildings := 0
	var recorded_links := 0
	for type_name in by_type:
		var agg: Dictionary = by_type[type_name]
		recorded_total += int(agg["count"])
		recorded_named += int(agg["named"])
		recorded_buildings += int(agg["buildings"])
		recorded_links += int(agg["entity_links"])
		if site_type_value(str(type_name)) < 0:
			problems.append(
				"recorded type %s not in table" % type_name)
	if recorded_total != int(GENUINE_CENSUS["total"]):
		problems.append("recorded by-type counts do not sum to 436")
	if recorded_named != int(GENUINE_CENSUS["named"]):
		problems.append("recorded named does not sum to 436")
	if recorded_buildings != int(GENUINE_CENSUS["buildings"]):
		problems.append("recorded buildings do not sum to 215")
	if recorded_links != int(GENUINE_CENSUS["entity_links"]):
		problems.append(
			"recorded entity_links do not sum to 2262")
	if by_type.size() != int(GENUINE_CENSUS["distinct_types"]):
		problems.append("recorded distinct types are not 10")
	var absent: Array = GENUINE_CENSUS["absent_types"]
	if absent.size() != 1 \
			or by_type.size() + absent.size() != 11:
		problems.append("recorded present + absent types are not 11")
	for type_name in absent:
		if by_type.has(type_name) \
				or site_type_value(str(type_name)) < 0:
			problems.append(
				"recorded absent type %s inconsistent" % type_name)
	return problems
