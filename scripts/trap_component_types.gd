extends RefCounted
## Trap component type surface owner (conflict trap census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario trap-component-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 17/0, advance 7s,
## tick delta 146): df.trap_type has exactly 6 keys, Lever=0,
## PressurePlate=1, CageTrap=2, StoneFallTrap=3, WeaponTrap=4,
## TrackStop=5. df.global.world.raws.itemdefs.trapcomps has
## exactly 5 itemdef_trapcomp definitions: subtype 0
## ITEM_TRAPCOMP_GIANTAXEBLADE (adjective giant, name axe
## blade, name_plural axe blades, size 160, hits 1,
## material_size 5), subtype 1
## ITEM_TRAPCOMP_ENORMOUSCORKSCREW (enormous corkscrew /
## corkscrews, 160/1/5), subtype 2 ITEM_TRAPCOMP_SPIKEDBALL
## (spiked ball / balls, 100/3/4), subtype 3
## ITEM_TRAPCOMP_LARGESERRATEDDISC (large, serrated disc /
## discs, 100/3/4), subtype 4 ITEM_TRAPCOMP_MENACINGSPIKE
## (menacing spike / spikes, 160/1/5). Each def carries 15
## fields (adjective, attacks, base_flags, flags, hits, id,
## material_size, name, name_plural, raw_strings, size,
## source_enid, source_hfid, subtype, value) and exactly 1
## attack with 10 fields (contact, edged, flags, noun,
## penetration, prepare, recover, velocity_mult, verb_2nd,
## verb_3rd). Cross-tabs: by size 100=2 and 160=3 (2 distinct
## sizes), by hits 1=3 and 3=2, by attack count 1=5. Live
## TRAPCOMP items before staging were 3 (spiked ball x1,
## menacing spike x2) with 0 trap buildings. One staged iron
## item of every subtype (ids 1378 to 1382) read back subtypes
## 0 to 4 with exact descriptions giant iron axe blade,
## enormous iron corkscrew, spiked iron ball, large, serrated
## iron disc and menacing iron spike, all 5 surviving the
## advance; live TRAPCOMP after was 8 (by subtype 0=1, 1=1,
## 2=2, 3=1, 4=3), defs 5 to 5, distinct sizes 2 to 2,
## citizens 7.
##
## PARTIAL, named: OSDF now holds the exact 6-key trap_type
## surface, the 5 measured trapcomp definitions with their
## field surfaces, the recorded genuine census aggregates
## above, and a live census over trap-component items and
## trap buildings OSDF actually holds (simulation.gd
## add_trap_component / trap_component_census). The genuine
## 3 pre-existing live components are recorded only, not
## held as OSDF embark stock, so OSDF stages the same 5 iron
## controls onto its own baseline. No weapon trap is built
## from the components and none is triggered (the genuine
## scene did not either), so attack execution, damage, the
## 50 percent jam, trap cleaning and component forging are
## not simulated here; the attack field values, def value,
## base_flags, flags, raw_strings and source ids were not
## read back by the genuine census, only their field names,
## so they are not invented here. The type surface, defs
## and iron descriptions are exact; behaviour is not here
## yet.

# Genuine df.trap_type: name -> measured id.
const TRAP_TYPES := {
	"Lever": 0, "PressurePlate": 1, "CageTrap": 2,
	"StoneFallTrap": 3, "WeaponTrap": 4, "TrackStop": 5,
}

# Genuine itemdef_trapcomp record fields, measured, sorted.
const DEF_FIELDS: Array[String] = [
	"adjective", "attacks", "base_flags", "flags", "hits",
	"id", "material_size", "name", "name_plural",
	"raw_strings", "size", "source_enid", "source_hfid",
	"subtype", "value",
]

# Genuine trapcomp attack record fields, measured, sorted.
# Field names only: the genuine census did not read the
# attack values back, so none are held here.
const ATTACK_FIELDS: Array[String] = [
	"contact", "edged", "flags", "noun", "penetration",
	"prepare", "recover", "velocity_mult", "verb_2nd",
	"verb_3rd",
]

# The 5 genuine itemdef_trapcomp definitions, exact measured
# values. attacks is the measured attack count (1 each);
# attack values, value, base_flags, flags, raw_strings and
# source ids were not read back and are not held.
const DEFS: Array[Dictionary] = [
	{"subtype": 0, "id": "ITEM_TRAPCOMP_GIANTAXEBLADE",
		"adjective": "giant", "name": "axe blade",
		"name_plural": "axe blades", "size": 160, "hits": 1,
		"material_size": 5, "attacks": 1},
	{"subtype": 1, "id": "ITEM_TRAPCOMP_ENORMOUSCORKSCREW",
		"adjective": "enormous", "name": "corkscrew",
		"name_plural": "corkscrews", "size": 160, "hits": 1,
		"material_size": 5, "attacks": 1},
	{"subtype": 2, "id": "ITEM_TRAPCOMP_SPIKEDBALL",
		"adjective": "spiked", "name": "ball",
		"name_plural": "balls", "size": 100, "hits": 3,
		"material_size": 4, "attacks": 1},
	{"subtype": 3, "id": "ITEM_TRAPCOMP_LARGESERRATEDDISC",
		"adjective": "large, serrated", "name": "disc",
		"name_plural": "discs", "size": 100, "hits": 3,
		"material_size": 4, "attacks": 1},
	{"subtype": 4, "id": "ITEM_TRAPCOMP_MENACINGSPIKE",
		"adjective": "menacing", "name": "spike",
		"name_plural": "spikes", "size": 160, "hits": 1,
		"material_size": 5, "attacks": 1},
]

# Exact genuine descriptions of the 5 staged iron controls,
# in subtype order.
const IRON_DESCRIPTIONS: Array[String] = [
	"giant iron axe blade",
	"enormous iron corkscrew",
	"spiked iron ball",
	"large, serrated iron disc",
	"menacing iron spike",
]

# Recorded genuine census aggregates. Recorded only: the 3
# pre-existing live components and 0 trap buildings are the
# genuine base save's, never presented as an OSDF census.
const GENUINE_CENSUS := {
	"citizens": 7,
	"trap_types": 6,
	"defs": 5,
	"distinct_sizes": 2,
	"by_size": {"100": 2, "160": 3},
	"by_hits": {"1": 3, "3": 2},
	"by_attack_count": {"1": 5},
	"live_before": 3,
	"live_before_by_subtype": {"2": 1, "4": 2},
	"trap_buildings_before": 0,
	"staged_iron": 5,
	"staged_ids": [1378, 1379, 1380, 1381, 1382],
	"live_after": 8,
	"live_after_by_subtype": {
		"0": 1, "1": 1, "2": 2, "3": 1, "4": 3},
	"tick_delta": 146,
}


static func trap_type_count() -> int:
	return TRAP_TYPES.size()


static func trap_type_id(type_name: String) -> int:
	return int(TRAP_TYPES.get(type_name, -1))


static func trap_type_name(id: int) -> String:
	for n in TRAP_TYPES:
		if int(TRAP_TYPES[n]) == id:
			return str(n)
	return ""


static func def_count() -> int:
	return DEFS.size()


## One held definition by subtype, or {} when the subtype is
## not a genuine trapcomp subtype.
static func def_by_subtype(subtype: int) -> Dictionary:
	for d in DEFS:
		if int(d["subtype"]) == subtype:
			return d.duplicate(true)
	return {}


static func def_by_id(def_id: String) -> Dictionary:
	for d in DEFS:
		if str(d["id"]) == def_id:
			return d.duplicate(true)
	return {}


## Genuine item description shape: adjective, material, name
## (giant iron axe blade). Returns "" for an unknown subtype
## or an empty material, so a bad staging stages nothing.
static func description(subtype: int,
		material_name: String) -> String:
	var d := def_by_subtype(subtype)
	var mat := material_name.strip_edges().to_lower()
	if d.is_empty() or mat == "":
		return ""
	return "%s %s %s" % [str(d["adjective"]), mat,
		str(d["name"])]


## Cross-tabs over the held definitions, in the genuine
## readback shape: total, distinct sizes, by size, by hits,
## by attack count.
static func census_defs() -> Dictionary:
	var by_size := {}
	var by_hits := {}
	var by_attacks := {}
	for d in DEFS:
		var sz := str(int(d["size"]))
		by_size[sz] = int(by_size.get(sz, 0)) + 1
		var hits := str(int(d["hits"]))
		by_hits[hits] = int(by_hits.get(hits, 0)) + 1
		var atk := str(int(d["attacks"]))
		by_attacks[atk] = int(by_attacks.get(atk, 0)) + 1
	return {
		"total": DEFS.size(),
		"distinct_sizes": by_size.size(),
		"by_size": by_size,
		"by_hits": by_hits,
		"by_attack_count": by_attacks,
	}


## Live census over trap-component items OSDF actually
## holds: item dictionaries carrying a trapcomp_subtype.
## Items whose subtype is unknown, or whose name is not the
## genuine description of their subtype and material, are
## counted in invalid_items so the gap is visible rather
## than silently repaired. This never claims the recorded
## genuine live counts; those stay in GENUINE_CENSUS.
static func census_items(items: Array) -> Dictionary:
	var by_subtype := {}
	var descriptions := {}
	var total := 0
	var invalid := 0
	for it in items:
		if not (it is Dictionary) \
				or not (it as Dictionary).has(
					"trapcomp_subtype"):
			continue
		total += 1
		var subtype := int((it as Dictionary).get(
			"trapcomp_subtype", -1))
		var want := description(subtype, str(
			(it as Dictionary).get("material_id", "")))
		if want == "" or str((it as Dictionary).get(
				"name", "")) != want:
			invalid += 1
			continue
		var key := str(subtype)
		by_subtype[key] = int(by_subtype.get(key, 0)) + 1
		descriptions[want] = true
	return {
		"total": total,
		"by_subtype": by_subtype,
		"distinct_subtypes": by_subtype.size(),
		"distinct_descriptions": descriptions.size(),
		"invalid_items": invalid,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if TRAP_TYPES.size() != 6:
		errors.append("trap types %d want 6"
			% TRAP_TYPES.size())
	var type_ids := {}
	for n in TRAP_TYPES:
		var id := int(TRAP_TYPES[n])
		if type_ids.has(id):
			errors.append("duplicate trap type id %d" % id)
		type_ids[id] = true
	for id in range(0, 6):
		if not type_ids.has(id):
			errors.append("trap type id %d missing" % id)
	if DEF_FIELDS.size() != 15:
		errors.append("def fields %d want 15"
			% DEF_FIELDS.size())
	if ATTACK_FIELDS.size() != 10:
		errors.append("attack fields %d want 10"
			% ATTACK_FIELDS.size())
	if DEFS.size() != 5:
		errors.append("defs %d want 5" % DEFS.size())
	var subtypes := {}
	var def_ids := {}
	for d in DEFS:
		var subtype := int(d["subtype"])
		if subtypes.has(subtype):
			errors.append("duplicate subtype %d" % subtype)
		subtypes[subtype] = true
		if def_ids.has(str(d["id"])):
			errors.append("duplicate def id %s" % str(d["id"]))
		def_ids[str(d["id"])] = true
		if int(d["attacks"]) != 1:
			errors.append("def %s attacks %d want 1"
				% [str(d["id"]), int(d["attacks"])])
	for subtype in range(0, 5):
		if not subtypes.has(subtype):
			errors.append("subtype %d missing" % subtype)
		if description(subtype, "iron") \
				!= IRON_DESCRIPTIONS[subtype]:
			errors.append("iron description %d mismatch"
				% subtype)
	var census := census_defs()
	if int(census["total"]) != int(GENUINE_CENSUS["defs"]):
		errors.append("census defs != genuine")
	if int(census["distinct_sizes"]) \
			!= int(GENUINE_CENSUS["distinct_sizes"]):
		errors.append("census distinct sizes != genuine")
	if census["by_size"] != GENUINE_CENSUS["by_size"]:
		errors.append("census by_size != genuine")
	if census["by_hits"] != GENUINE_CENSUS["by_hits"]:
		errors.append("census by_hits != genuine")
	if census["by_attack_count"] \
			!= GENUINE_CENSUS["by_attack_count"]:
		errors.append("census by_attack_count != genuine")
	var before_sum := 0
	for k in GENUINE_CENSUS["live_before_by_subtype"]:
		before_sum += int(
			GENUINE_CENSUS["live_before_by_subtype"][k])
		if def_by_subtype(int(k)).is_empty():
			errors.append("genuine live subtype %s unknown"
				% str(k))
	if before_sum != int(GENUINE_CENSUS["live_before"]):
		errors.append("genuine live_before sum mismatch")
	var after_sum := 0
	for k in GENUINE_CENSUS["live_after_by_subtype"]:
		after_sum += int(
			GENUINE_CENSUS["live_after_by_subtype"][k])
	if after_sum != int(GENUINE_CENSUS["live_after"]):
		errors.append("genuine live_after sum mismatch")
	if int(GENUINE_CENSUS["live_before"]) \
			+ int(GENUINE_CENSUS["staged_iron"]) \
			!= int(GENUINE_CENSUS["live_after"]):
		errors.append("genuine live before+staged != after")
	if (GENUINE_CENSUS["staged_ids"] as Array).size() \
			!= int(GENUINE_CENSUS["staged_iron"]):
		errors.append("genuine staged ids != staged count")
	return errors
