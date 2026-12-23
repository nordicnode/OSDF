extends RefCounted
## Abstract-building / location entity store owner (world
## locations at world sites: mead halls, keeps, temples,
## markets, tombs, dungeons, spires, taverns, libraries,
## counting houses, guildhalls, towers, dark towers).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario location-types-census (base save
## region2-00125-04-01, 7 citizens, PASS 14/0, advance 8s,
## tick delta 893): df.abstract_building_type has exactly
## 13 keys, dense 0..12 in the order tabled in
## site_types.gd (MEAD_HALL=0 .. TOWER=12), and
## df.world_site_type has exactly 11 keys, dense 0..10
## (PlayerFortress=0 .. Monument=10). The base world held
## 436 sites, 121 of them with locations, and 215 abstract
## buildings across 12 distinct types, all 215 named,
## DARK_TOWER the only absent type; the per-type counts
## and one sample per present type (site id, building id,
## name where the log encoding kept it clean, and the
## exact sorted field surface) are recorded below. The
## embark site (genuine id 436) held no abstract
## locations. Granite boulder (id 1378) and steel bars
## (id 1379) controls at the first citizen both survived
## the advance, and location total and distinct types
## stayed 215->215 and 12->12. Building ids in the
## samples ran 0..4 within their site, so a location id
## is per-site, matching the site record's
## next_building_id counter.
##
## PARTIAL, named: OSDF now holds a live location store
## on Simulation (record_world_location /
## world_location_census / get_world_location, persisted
## in saves, tied to the world-site store: a location
## belongs to a held site, takes that site's next
## building id, and mirrors its type into the site's
## buildings list), the exact 13-key type table (owned
## by site_types.gd, delegated to here), the exact
## measured field surface for each of the 12 present
## types, and a census in the genuine readback shape.
## Fort locations are wired live: add_location's 4 kinds
## (Tavern/Temple/Library/Guildhall) record an
## INN_TAVERN/TEMPLE/LIBRARY/GUILDHALL abstract building
## at the embark site. No worldgen/history generator
## produces the genuine 215-location population yet (the
## recorded census below is labelled recorded only and
## is never presented as OSDF's own count; a fresh OSDF
## fort honestly censuses 0 locations / 0 types, matching
## the genuine embark site's empty breakdown), no
## location is founded, assigned, visited or used live
## beyond the fort-location wiring, and location
## behaviour (tavern, temple, library, guildhall use,
## inhabitants, occupations, reputation) is not
## simulated. DARK_TOWER was absent from the genuine
## world, so its subclass field surface is unmeasured
## and carries the 15-field common surface only. A
## record's name is an interim plain string (genuine
## holds a language name structure), pos is an interim
## {x, y} pair, and type is an interim discriminator
## field (genuine carries the type in the record's
## class, read via getType(), not as a field). Fresh
## defaults were not measured by the genuine scene, so
## child/parent links, flags, inhabitants, occupations,
## reputation_reports, scribeinfo, site_owner_id and
## every unk_* field carry interim -1/0/empty values.
## The type and field surfaces above are exact for the
## 12 present types; the world population and behaviour
## behind them are not.

const SiteTypes = preload("res://scripts/site_types.gd")

# Common surface shared by every measured sample (15),
# sorted as read back.
const BASE_FIELDS: Array[String] = [
	"child_building_ids", "flags", "id", "inhabitants",
	"name", "occupations", "parent_building_id", "pos",
	"reputation_reports", "scribeinfo", "site_id",
	"site_owner_id", "unk1", "unk2", "unk_v42_3",
]

# Exact sorted field surface per type, as read back from
# the genuine sample of each present type. DARK_TOWER
# was absent (0 of 215), so its surface is the common
# 15 only and its subclass fields are unmeasured.
const FIELD_SURFACES := {
	"MEAD_HALL": [
		"child_building_ids", "flags", "id", "inhabitants",
		"item1", "item2", "name", "occupations",
		"parent_building_id", "pos", "reputation_reports",
		"scribeinfo", "site_id", "site_owner_id", "unk1",
		"unk2", "unk_v42_3"],
	"KEEP": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"TEMPLE": [
		"child_building_ids", "contents", "deity_data",
		"deity_type", "flags", "id", "inhabitants", "name",
		"occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"DARK_TOWER": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"MARKET": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"TOMB": [
		"child_building_ids", "entombed", "flags", "id",
		"inhabitants", "name", "occupations",
		"parent_building_id", "pos", "precedence",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"DUNGEON": [
		"child_building_ids", "dungeon_type", "entombed",
		"flags", "id", "inhabitants", "name", "occupations",
		"parent_building_id", "pos", "reputation_reports",
		"scribeinfo", "site_id", "site_owner_id", "unk1",
		"unk2", "unk_1", "unk_2", "unk_3", "unk_4",
		"unk_v42_3"],
	"UNDERWORLD_SPIRE": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_bc",
		"unk_v42_3"],
	"INN_TAVERN": [
		"child_building_ids", "contents", "flags", "id",
		"inhabitants", "name", "next_room_info_id",
		"occupations", "parent_building_id", "pos",
		"reputation_reports", "room_info", "scribeinfo",
		"site_id", "site_owner_id", "unk1", "unk2",
		"unk_v42_3"],
	"LIBRARY": [
		"child_building_ids", "contents",
		"copied_artifacts", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_1", "unk_2",
		"unk_3", "unk_4", "unk_v42_3"],
	"COUNTING_HOUSE": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_v42_3"],
	"GUILDHALL": [
		"child_building_ids", "contents", "flags", "id",
		"inhabitants", "name", "occupations",
		"parent_building_id", "pos", "reputation_reports",
		"scribeinfo", "site_id", "site_owner_id", "unk1",
		"unk2", "unk_v42_3"],
	"TOWER": [
		"child_building_ids", "flags", "id", "inhabitants",
		"name", "occupations", "parent_building_id", "pos",
		"reputation_reports", "scribeinfo", "site_id",
		"site_owner_id", "unk1", "unk2", "unk_1",
		"unk_v42_3"],
}

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the locations it actually holds, and
# never presents these counts as its own. Sample names
# are omitted where the genuine log's encoding corrupted
# them (GUILDHALL, INN_TAVERN); the rest read back clean.
const GENUINE_CENSUS := {
	"citizens": 7,
	"type_keys": 13,
	"site_type_keys": 11,
	"sites": 436,
	"sites_with_locations": 121,
	"total": 215,
	"distinct_types": 12,
	"named": 215,
	"tick_delta": 893,
	"absent_types": ["DARK_TOWER"],
	"our_site_id": 436,
	"our_site": {},
	"by_site_type": {
		"Camp": 55, "Cave": 5, "DarkFortress": 77,
		"ForestRetreat": 30, "Fortress": 27,
		"LairShrine": 112, "Monument": 7,
		"MountainHalls": 35, "PlayerFortress": 1,
		"Town": 87,
	},
	"by_type": {
		"COUNTING_HOUSE": 5, "DUNGEON": 3,
		"GUILDHALL": 18, "INN_TAVERN": 46, "KEEP": 9,
		"LIBRARY": 2, "MARKET": 23, "MEAD_HALL": 76,
		"TEMPLE": 16, "TOMB": 13, "TOWER": 1,
		"UNDERWORLD_SPIRE": 3,
	},
	"samples": {
		"COUNTING_HOUSE": {"site_id": 13, "building_id": 3,
			"name": "Ponontet"},
		"DUNGEON": {"site_id": 10, "building_id": 3,
			"name": "Ramanasanene Liquenanemo"},
		"GUILDHALL": {"site_id": 6, "building_id": 0},
		"INN_TAVERN": {"site_id": 6, "building_id": 3},
		"KEEP": {"site_id": 11, "building_id": 1,
			"name": "Shodec Dunem"},
		"LIBRARY": {"site_id": 17, "building_id": 3,
			"name": "Ettad Sula"},
		"MARKET": {"site_id": 4, "building_id": 0,
			"name": "Chibijibis"},
		"MEAD_HALL": {"site_id": 7, "building_id": 0,
			"name": "Ador Kom"},
		"TEMPLE": {"site_id": 10, "building_id": 2,
			"name": "Rath Izkil"},
		"TOMB": {"site_id": 49, "building_id": 0,
			"name": "Piralgamo"},
		"TOWER": {"site_id": 17, "building_id": 4,
			"name": "Palathuthros"},
		"UNDERWORLD_SPIRE": {"site_id": 9,
			"building_id": 0, "name": "Thrathdad Xubkib"},
	},
	"controls": ["granite", "steel bars"],
}


static func type_count() -> int:
	return SiteTypes.abstract_building_type_count()


static func type_name(value: int) -> String:
	return SiteTypes.abstract_building_type_name(value)


## Genuine name -> measured abstract_building_type
## value; -1 for anything else.
static func type_value(p_type_name: String) -> int:
	return SiteTypes.abstract_building_type_value(
		p_type_name)


static func is_type(value: int) -> bool:
	return SiteTypes.is_abstract_building_type(value)


## Exact genuine field surface for a type, sorted;
## [] for a value outside the measured table.
static func field_surface(value: int) -> Array:
	var tname := type_name(value)
	if tname == "" or not FIELD_SURFACES.has(tname):
		return []
	return (FIELD_SURFACES[tname] as Array).duplicate()


## One record in the genuine field shape for its type,
## plus the interim type discriminator. Returns {}
## (staging nothing) for a type outside the measured
## table, a building id below 0 (genuine samples ran
## 0..4 within their site), a site id below 1, or a
## parent id below -1. name/pos/defaults are interim
## (named in the header).
static func make_record(type_v: int, building_id: int,
		site_id: int, loc_name: String,
		pos_x: int = -1, pos_y: int = -1,
		site_owner_id: int = -1,
		parent_building_id: int = -1) -> Dictionary:
	if not is_type(type_v) or building_id < 0 \
			or site_id < 1 or parent_building_id < -1:
		return {}
	var rec := {
		"child_building_ids": [],
		"flags": [],
		"id": building_id,
		"inhabitants": [],
		"name": loc_name,
		"occupations": [],
		"parent_building_id": parent_building_id,
		"pos": {"x": pos_x, "y": pos_y},
		"reputation_reports": [],
		"scribeinfo": -1,
		"site_id": site_id,
		"site_owner_id": site_owner_id,
		"type": type_v,
		"unk1": 0,
		"unk2": 0,
		"unk_v42_3": 0,
	}
	match type_name(type_v):
		"MEAD_HALL":
			rec["item1"] = -1
			rec["item2"] = -1
		"TEMPLE":
			rec["contents"] = []
			rec["deity_data"] = {}
			rec["deity_type"] = -1
		"TOMB":
			rec["entombed"] = []
			rec["precedence"] = -1
		"DUNGEON":
			rec["dungeon_type"] = -1
			rec["entombed"] = []
			rec["unk_1"] = 0
			rec["unk_2"] = 0
			rec["unk_3"] = 0
			rec["unk_4"] = 0
		"UNDERWORLD_SPIRE":
			rec["unk_bc"] = 0
		"INN_TAVERN":
			rec["contents"] = []
			rec["next_room_info_id"] = 0
			rec["room_info"] = []
		"LIBRARY":
			rec["contents"] = []
			rec["copied_artifacts"] = []
			rec["unk_1"] = 0
			rec["unk_2"] = 0
			rec["unk_3"] = 0
			rec["unk_4"] = 0
		"GUILDHALL":
			rec["contents"] = []
		"TOWER":
			rec["unk_1"] = 0
	return rec


## A held record is valid when it carries exactly its
## type's genuine fields plus the interim type
## discriminator, a measured type, a per-site id at or
## above 0, a site id at or above 1 and a pos with x/y.
static func is_valid_record(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	if not is_type(int(rec.get("type", -1))):
		return false
	var want: Array = field_surface(int(rec["type"]))
	want.append("type")
	want.sort()
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != want:
		return false
	if int(rec.get("id", -1)) < 0 \
			or int(rec.get("site_id", 0)) < 1 \
			or int(rec.get("parent_building_id", -2)) < -1:
		return false
	if not rec.get("name") is String \
			or not rec.get("pos") is Dictionary \
			or not rec.get("child_building_ids") is Array \
			or not rec.get("inhabitants") is Array \
			or not rec.get("occupations") is Array:
		return false
	var pos: Dictionary = rec["pos"]
	if not pos.has("x") or not pos.has("y"):
		return false
	return true


## Live census in the genuine readback shape: total,
## distinct types present, named total, sites holding
## locations, per-type count/named, absent types, one
## sample per type present and the embark site's own
## breakdown. Records that fail validation count as
## bad, never silently folded into a genuine type.
static func census(records: Array,
		our_site_id: int = -1) -> Dictionary:
	var by_type: Dictionary = {}
	var samples: Dictionary = {}
	var our_site: Dictionary = {}
	var sites_seen: Dictionary = {}
	var bad := 0
	var named := 0
	for rec_v in records:
		if not is_valid_record(rec_v):
			bad += 1
			continue
		var rec: Dictionary = rec_v
		var tname := type_name(int(rec["type"]))
		var agg: Dictionary = by_type.get(tname,
			{"count": 0, "named": 0})
		agg["count"] = int(agg["count"]) + 1
		if str(rec["name"]) != "":
			agg["named"] = int(agg["named"]) + 1
			named += 1
		by_type[tname] = agg
		sites_seen[int(rec["site_id"])] = true
		if int(rec["site_id"]) == our_site_id:
			our_site[tname] = int(
				our_site.get(tname, 0)) + 1
		if not samples.has(tname):
			samples[tname] = \
				"%s site_id=%d building_id=%d name=\"%s\"" \
				% [tname, int(rec["site_id"]),
					int(rec["id"]), str(rec["name"])]
	var absent: Array[String] = []
	for tname in SiteTypes.ABSTRACT_BUILDING_TYPES:
		if not by_type.has(tname):
			absent.append(tname)
	return {
		"total": records.size(),
		"bad": bad,
		"distinct_types": by_type.size(),
		"named": named,
		"sites_with_locations": sites_seen.size(),
		"by_type": by_type,
		"absent_types": absent,
		"samples": samples,
		"our_site": our_site,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (13 dense types, every
## surface sorted and carrying the 15 common fields,
## fresh records in the exact per-type shape, recorded
## by-type counts sum to 215 across 12 present types
## with 1 absent, recorded by-site-type counts sum to
## 436, 12 samples). Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if type_count() != 13:
		problems.append(
			"abstract_building_type table is not 13 keys")
	for i in type_count():
		if type_value(type_name(i)) != i:
			problems.append(
				"location type %s is not dense at %d"
				% [type_name(i), i])
	if BASE_FIELDS.size() != 15:
		problems.append("common surface is not 15 fields")
	if FIELD_SURFACES.size() != 13:
		problems.append("field surfaces are not 13 types")
	for i in type_count():
		var tname := type_name(i)
		var surface: Array = field_surface(i)
		var sorted_surface: Array = surface.duplicate()
		sorted_surface.sort()
		if surface != sorted_surface:
			problems.append(
				"field surface %s is not sorted" % tname)
		for base_field in BASE_FIELDS:
			if base_field not in surface:
				problems.append(
					"field surface %s lacks %s"
					% [tname, base_field])
		var fresh := make_record(i, 0, 1, "")
		if not is_valid_record(fresh):
			problems.append(
				"fresh %s record is not the genuine shape"
				% tname)
	var by_type: Dictionary = GENUINE_CENSUS["by_type"]
	var recorded_total := 0
	for tname in by_type:
		recorded_total += int(by_type[tname])
		if type_value(str(tname)) < 0:
			problems.append(
				"recorded type %s not in table" % tname)
	if recorded_total != int(GENUINE_CENSUS["total"]):
		problems.append(
			"recorded by-type counts do not sum to 215")
	if by_type.size() != int(
			GENUINE_CENSUS["distinct_types"]):
		problems.append("recorded distinct types are not 12")
	var absent: Array = GENUINE_CENSUS["absent_types"]
	if absent.size() != 1 \
			or by_type.size() + absent.size() != 13:
		problems.append(
			"recorded present + absent types are not 13")
	for tname in absent:
		if by_type.has(tname) \
				or type_value(str(tname)) < 0:
			problems.append(
				"recorded absent type %s inconsistent"
				% tname)
	var by_site_type: Dictionary = \
		GENUINE_CENSUS["by_site_type"]
	var recorded_sites := 0
	for sname in by_site_type:
		recorded_sites += int(by_site_type[sname])
		if SiteTypes.site_type_value(str(sname)) < 0:
			problems.append(
				"recorded site type %s not in table"
				% sname)
	if recorded_sites != int(GENUINE_CENSUS["sites"]):
		problems.append(
			"recorded by-site-type counts do not sum to 436")
	var samples: Dictionary = GENUINE_CENSUS["samples"]
	if samples.size() != 12:
		problems.append("recorded samples are not 12")
	for tname in samples:
		if not by_type.has(tname):
			problems.append(
				"recorded sample %s not present" % tname)
	return problems
