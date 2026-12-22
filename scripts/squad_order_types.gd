extends RefCounted
## Squad order type surface owner (conflict squad-order census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario squad-order-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 18/0, advance 7s,
## tick delta 206): df.squad_order_type has exactly 12 keys,
## MOVE=0, KILL_LIST=1, DEFEND_BURROWS=2, PATROL_ROUTE=3,
## TRAIN=4, DRIVE_ENTITY_OFF_SITE=5,
## CAUSE_TROUBLE_FOR_ENTITY=6, KILL_HF=7,
## DRIVE_ARMIES_FROM_SITE=8, RETRIEVE_ARTIFACT=9,
## RAID_SITE=10, RESCUE_HF=11. The nested df.squad_order.T_type
## surface is empty. All 15 probed order/schedule types exist
## with the field surfaces in SUBCLASSES below: base
## squad_order carries unk_1, unk_v40_1..3, year, year_tick;
## movest adds point_id and pos, kill_listst adds histfigs,
## title and units, defend_burrowsst adds burrows,
## patrol_routest adds route_id, cause_trouble adds entity_id
## and override_name, kill_hfst adds histfig_id and title,
## retrieve_artifactst adds artifact_id and unk_2, the
## drive/raid/rescue subclasses add unk_2..4 or unk_2..3, and
## trainst adds nothing over the base. squad_schedule_order
## carries min_count, order, positions; squad_schedule_entry
## carries name, order_assignments, orders, sleep_mode,
## uniform_mode. The world held 63 squads before staging, 0 of
## them fort squads, with 0 orders, 0 schedule entries, 1260
## positions and 286 occupied. The staged fort squad (id 63,
## 10 positions, first citizen in position 0) carried 1 MOVE
## order to citizen+5x (102,95,175), year 125,
## year_tick 101323; after staging squads 64, orders 1,
## orders-by-type MOVE=1, distinct types 1, all stable across
## the advance, citizens 7, granite boulder and steel bars
## controls survived.
##
## PARTIAL, named: OSDF now holds the exact 12-key type
## surface, the 15 subclass field surfaces, the recorded
## genuine census aggregates above, and live order records
## staged on OSDF squads (simulation.gd add_squad_order /
## squad_order_census) with a census over what it holds.
## Only the MOVE order is staged live, exactly as genuine
## staged it; the other 11 order types are surface evidence
## only. No order is executed: a MOVE order does not move its
## squad yet, and kill/patrol/train/raid/rescue behaviour,
## schedules and alerts (squad-schedule-alerts stays BLOCKED)
## and the squad selector/active UI (S1-S18 gated) are not
## simulated. OSDF holds no world squads: genuine 63 world
## squads / 1260 positions / 286 occupied are recorded only,
## never presented as an OSDF census. Field defaults for
## staged orders are OSDF staging defaults, not measured
## genuine defaults, except pos/year/year_tick which the
## genuine staging set explicitly.

# Genuine df.squad_order_type: name -> measured id.
const TYPES := {
	"MOVE": 0, "KILL_LIST": 1, "DEFEND_BURROWS": 2,
	"PATROL_ROUTE": 3, "TRAIN": 4,
	"DRIVE_ENTITY_OFF_SITE": 5,
	"CAUSE_TROUBLE_FOR_ENTITY": 6, "KILL_HF": 7,
	"DRIVE_ARMIES_FROM_SITE": 8, "RETRIEVE_ARTIFACT": 9,
	"RAID_SITE": 10, "RESCUE_HF": 11,
}

# Order type -> genuine subclass carrying it. TRAIN is the
# only type whose subclass adds no fields over the base.
const ORDER_SUBCLASS := {
	"MOVE": "squad_order_movest",
	"KILL_LIST": "squad_order_kill_listst",
	"DEFEND_BURROWS": "squad_order_defend_burrowsst",
	"PATROL_ROUTE": "squad_order_patrol_routest",
	"TRAIN": "squad_order_trainst",
	"DRIVE_ENTITY_OFF_SITE":
		"squad_order_drive_entity_off_sitest",
	"CAUSE_TROUBLE_FOR_ENTITY":
		"squad_order_cause_trouble_for_entityst",
	"KILL_HF": "squad_order_kill_hfst",
	"DRIVE_ARMIES_FROM_SITE":
		"squad_order_drive_armies_from_sitest",
	"RETRIEVE_ARTIFACT":
		"squad_order_retrieve_artifactst",
	"RAID_SITE": "squad_order_raid_sitest",
	"RESCUE_HF": "squad_order_rescue_hfst",
}

# Genuine field surfaces of all 15 probed types, measured,
# sorted as read back.
const SUBCLASSES := {
	"squad_order": ["unk_1", "unk_v40_1", "unk_v40_2",
		"unk_v40_3", "year", "year_tick"],
	"squad_order_movest": ["point_id", "pos", "unk_1",
		"unk_v40_1", "unk_v40_2", "unk_v40_3", "year",
		"year_tick"],
	"squad_order_kill_listst": ["histfigs", "title",
		"units", "unk_1", "unk_v40_1", "unk_v40_2",
		"unk_v40_3", "year", "year_tick"],
	"squad_order_defend_burrowsst": ["burrows", "unk_1",
		"unk_v40_1", "unk_v40_2", "unk_v40_3", "year",
		"year_tick"],
	"squad_order_patrol_routest": ["route_id", "unk_1",
		"unk_v40_1", "unk_v40_2", "unk_v40_3", "year",
		"year_tick"],
	"squad_order_trainst": ["unk_1", "unk_v40_1",
		"unk_v40_2", "unk_v40_3", "year", "year_tick"],
	"squad_order_drive_entity_off_sitest": ["unk_1",
		"unk_2", "unk_3", "unk_4", "unk_v40_1",
		"unk_v40_2", "unk_v40_3", "year", "year_tick"],
	"squad_order_cause_trouble_for_entityst": ["entity_id",
		"override_name", "unk_1", "unk_v40_1", "unk_v40_2",
		"unk_v40_3", "year", "year_tick"],
	"squad_order_kill_hfst": ["histfig_id", "title",
		"unk_1", "unk_v40_1", "unk_v40_2", "unk_v40_3",
		"year", "year_tick"],
	"squad_order_drive_armies_from_sitest": ["unk_1",
		"unk_2", "unk_3", "unk_4", "unk_v40_1",
		"unk_v40_2", "unk_v40_3", "year", "year_tick"],
	"squad_order_retrieve_artifactst": ["artifact_id",
		"unk_1", "unk_2", "unk_v40_1", "unk_v40_2",
		"unk_v40_3", "year", "year_tick"],
	"squad_order_raid_sitest": ["unk_1", "unk_2", "unk_3",
		"unk_v40_1", "unk_v40_2", "unk_v40_3", "year",
		"year_tick"],
	"squad_order_rescue_hfst": ["unk_1", "unk_2", "unk_3",
		"unk_v40_1", "unk_v40_2", "unk_v40_3", "year",
		"year_tick"],
	"squad_schedule_order": ["min_count", "order",
		"positions"],
	"squad_schedule_entry": ["name", "order_assignments",
		"orders", "sleep_mode", "uniform_mode"],
}

const BASE_FIELDS: Array[String] = [
	"unk_1", "unk_v40_1", "unk_v40_2", "unk_v40_3",
	"year", "year_tick",
]

# Recorded genuine census aggregates. Recorded only: OSDF
# holds no world squads, so these counts are never presented
# as an OSDF census.
const GENUINE_CENSUS := {
	"citizens": 7,
	"world_squads_before": 63,
	"fort_squads_before": 0,
	"orders_before": 0,
	"schedule_entries_before": 0,
	"positions_before": 1260,
	"occupied_before": 286,
	"staged_squad_id": 63,
	"staged_positions": 10,
	"staged_order_type": "MOVE",
	"staged_target": [102, 95, 175],
	"staged_year": 125,
	"staged_year_tick": 101323,
	"squads_after": 64,
	"orders_after": 1,
	"distinct_order_types_after": 1,
	"by_type_after": {"MOVE": 1},
	"tick_delta": 206,
}


static func type_count() -> int:
	return TYPES.size()


static func type_id(type_name: String) -> int:
	return int(TYPES.get(type_name, -1))


static func type_name(id: int) -> String:
	for n in TYPES:
		if int(TYPES[n]) == id:
			return str(n)
	return ""


static func subclass_count() -> int:
	return SUBCLASSES.size()


static func subclass_fields(subclass: String) -> Array:
	return (SUBCLASSES.get(subclass, []) as Array).duplicate()


## An order record in the genuine subclass field shape plus
## the type id genuine exposes through getType(). fields
## overrides individual subclass fields (pos as [x, y, z] or
## {x, y, z}); an unknown type or a field outside the
## subclass surface returns {}, so a bad staging stages
## nothing instead of half an order.
static func make_order(type_name_: String, fields: Dictionary,
		year: int, year_tick: int) -> Dictionary:
	if not TYPES.has(type_name_):
		return {}
	var subclass := str(ORDER_SUBCLASS[type_name_])
	var surface: Array = SUBCLASSES[subclass]
	for f in fields:
		if not str(f) in surface:
			return {}
	var out := {"type": int(TYPES[type_name_]),
		"subclass": subclass}
	for f in surface:
		out[f] = _default_for(str(f))
	out["year"] = year
	out["year_tick"] = year_tick
	for f in fields:
		out[f] = _normalise_field(str(f), fields[f])
	return out


static func _default_for(field: String) -> Variant:
	# OSDF staging defaults, not measured genuine defaults.
	match field:
		"pos":
			return {"x": 0, "y": 0, "z": 0}
		"histfigs", "units", "burrows":
			return []
		"title", "override_name":
			return ""
		"point_id", "route_id", "entity_id", "histfig_id", "artifact_id":
			return -1
		_:
			return 0


static func _normalise_field(field: String,
		value: Variant) -> Variant:
	if field == "pos":
		if value is Array and (value as Array).size() == 3:
			return {"x": int(value[0]), "y": int(value[1]),
				"z": int(value[2])}
		if value is Dictionary:
			return {"x": int((value as Dictionary)
					.get("x", 0)),
				"y": int((value as Dictionary).get("y", 0)),
				"z": int((value as Dictionary).get("z", 0))}
		if value is Vector3i:
			return {"x": value.x, "y": value.y, "z": value.z}
	return value


static func is_valid_order(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var tn := type_name(int((record as Dictionary)
		.get("type", -1)))
	if tn == "":
		return false
	if str((record as Dictionary).get("subclass", "")) \
			!= str(ORDER_SUBCLASS[tn]):
		return false
	var want: Array = ["type", "subclass"]
	want.append_array(SUBCLASSES[ORDER_SUBCLASS[tn]])
	want.sort()
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == want


## Live census over squads OSDF actually holds, in the
## genuine readback shape: squads, orders, orders-by-type,
## distinct types present, schedule entries, positions,
## occupied. Orders without the genuine shape are counted in
## invalid_orders so the gap is visible rather than silently
## repaired. This never claims the recorded 63-squad genuine
## world census; that stays in GENUINE_CENSUS, labelled.
static func census(squads: Array) -> Dictionary:
	var by_type := {}
	var orders := 0
	var invalid := 0
	var schedule_entries := 0
	var positions := 0
	var occupied := 0
	for sq in squads:
		if not (sq is Dictionary):
			continue
		var squad: Dictionary = sq
		if squad.get("schedule") is Array:
			schedule_entries += (squad["schedule"]
				as Array).size()
		if squad.get("positions") is Array:
			for pos in squad["positions"]:
				positions += 1
				if pos is Dictionary and int(
						(pos as Dictionary).get(
							"creature_id", 0)) > 0:
					occupied += 1
		if squad.get("orders") is Array:
			for o in squad["orders"]:
				orders += 1
				if not is_valid_order(o):
					invalid += 1
					continue
				var tn := type_name(int(o["type"]))
				by_type[tn] = int(by_type.get(tn, 0)) + 1
	return {
		"squads": squads.size(),
		"orders": orders,
		"distinct_order_types": by_type.size(),
		"by_type": by_type,
		"schedule_entries": schedule_entries,
		"positions": positions,
		"occupied": occupied,
		"invalid_orders": invalid,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if TYPES.size() != 12:
		errors.append("types %d want 12" % TYPES.size())
	var ids := {}
	for n in TYPES:
		var id := int(TYPES[n])
		if ids.has(id):
			errors.append("duplicate type id %d" % id)
		ids[id] = true
	for id in range(0, 12):
		if not ids.has(id):
			errors.append("type id %d missing" % id)
	if ORDER_SUBCLASS.size() != 12:
		errors.append("order subclasses %d want 12"
			% ORDER_SUBCLASS.size())
	for n in ORDER_SUBCLASS:
		if not TYPES.has(str(n)):
			errors.append("subclass for unknown type %s" % n)
		if not SUBCLASSES.has(str(ORDER_SUBCLASS[n])):
			errors.append("subclass %s not in surface"
				% str(ORDER_SUBCLASS[n]))
	if SUBCLASSES.size() != 15:
		errors.append("subclasses %d want 15"
			% SUBCLASSES.size())
	# Every order subclass carries the full base surface.
	for n in ORDER_SUBCLASS:
		var surface: Array = SUBCLASSES[ORDER_SUBCLASS[n]]
		for f in BASE_FIELDS:
			if not f in surface:
				errors.append("%s missing base field %s"
					% [str(ORDER_SUBCLASS[n]), f])
	if subclass_fields("squad_order") != Array(BASE_FIELDS):
		errors.append("base surface != BASE_FIELDS")
	if subclass_fields("squad_order_trainst") \
			!= Array(BASE_FIELDS):
		errors.append("trainst adds fields, genuine none")
	var genuine_by: Dictionary = GENUINE_CENSUS["by_type_after"]
	var by_sum := 0
	for n in genuine_by:
		if not TYPES.has(str(n)):
			errors.append("genuine by_type %s unknown" % n)
		by_sum += int(genuine_by[n])
	if by_sum != int(GENUINE_CENSUS["orders_after"]):
		errors.append("genuine by_type sum %d want orders %d"
			% [by_sum, int(GENUINE_CENSUS["orders_after"])])
	if genuine_by.size() != int(
			GENUINE_CENSUS["distinct_order_types_after"]):
		errors.append("genuine distinct != by_type size")
	if int(GENUINE_CENSUS["squads_after"]) \
			!= int(GENUINE_CENSUS["world_squads_before"]) + 1:
		errors.append("genuine squads after != before + 1")
	if int(GENUINE_CENSUS["positions_before"]) \
			!= int(GENUINE_CENSUS["world_squads_before"]) * 20:
		errors.append("genuine positions != squads x 20")
	if int(GENUINE_CENSUS["occupied_before"]) \
			> int(GENUINE_CENSUS["positions_before"]):
		errors.append("genuine occupied over positions")
	if not is_valid_order(make_order("MOVE",
			{"pos": [102, 95, 175]}, 125, 101323)):
		errors.append("staged MOVE sample invalid")
	if not make_order("MOVE", {"bogus": 1}, 0, 0).is_empty():
		errors.append("bogus field staged an order")
	if not make_order("BOGUS", {}, 0, 0).is_empty():
		errors.append("bogus type staged an order")
	return errors
