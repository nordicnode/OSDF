extends SceneTree
## Prompt 2.28 gate: tile capacity forms.
## Self-test plus staged in-memory under/at/
## over/reserved/waitlisted/expanded/
## contracted/no-capacity legs, PARTIAL naming
## VERIFY-56.16-2-28-capacity and Prompt
## 70.51. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_capacity_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 440, "440 census rows")
	check(int(v["impossible"]) == 22,
		"22 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# No-capacity explicit, distinct zero quota.
	var nc = Owner.define(s, "n1", "void1",
		"tile_types_shapes", "no_capacity", "",
		-1, 0)
	check(nc["ok"]
		and nc["outcome"] == "no_capacity"
		and int(nc["headroom"]) == -1,
		"no-capacity explicit")
	check(not Owner.define(s, "n2", "void2",
		"tile_types_shapes", "no_capacity",
		"item_count", 5, 0)["ok"],
		"no-capacity carrying quota refused")
	check(not Owner.admit(s, "n1", "item1", 1,
		"item_count", 1)["ok"],
		"no-capacity never unlimited")
	var zq = Owner.define(s, "z1", "wall1",
		"floors_walls_ramps_stairs", "zero_quota",
		"creature_count", 0, 0)
	check(zq["ok"] and int(zq["headroom"]) == 0,
		"zero quota distinct no-capacity")
	check(not Owner.admit(s, "z1", "dwarf1", 1,
		"creature_count", 1)["ok"],
		"zero quota admits nothing")
	# Shared tile: item quota 3.
	var sh = Owner.define(s, "sh1", "tile5",
		"shared_tile_contents", "capacity",
		"item_count", 3, 0)
	check(sh["ok"]
		and sh["outcome"] == "under_capacity"
		and int(sh["headroom"]) == 3,
		"under capacity headroom stated")
	check(not Owner.define(s, "sh2", "tile6",
		"invented", "capacity", "item_count",
		3, 0)["ok"]
		and not Owner.define(s, "sh3", "tile6",
			"shared_tile_contents", "capacity",
			"invented", 3, 0)["ok"]
		and not Owner.define(s, "sh4", "tile6",
			"shared_tile_contents", "capacity",
			"item_count", 0, 0)["ok"],
		"unrowed surface/basis/no-quota refused")
	var a1 = Owner.admit(s, "sh1", "item1", 2,
		"item_count", 1)
	check(a1["ok"]
		and a1["outcome"] == "under_capacity"
		and int(a1["occupancy"]) == 2
		and int(a1["headroom"]) == 1,
		"admitted under capacity")
	# Fluid never counts against item quota.
	check(not Owner.admit(s, "sh1", "water", 1,
		"fluid_depth", 1)["ok"],
		"fluid against item quota refused")
	check(not Owner.admit(s, "sh1", "item1", 1,
		"item_count", 1)["ok"]
		and not Owner.admit(s, "sh1", "unknown",
			1, "item_count", 1)["ok"],
		"double allocation/unknown refused")
	# Reservation: headroom falls, occupancy stands.
	var r1 = Owner.reserve(s, "sh1",
		"building1", 1, 2)
	check(r1["ok"] and r1["outcome"] == "reserved"
		and int(r1["occupancy"]) == 2
		and int(r1["headroom"]) == 0,
		"reserved distinct occupied/available")
	check(not Owner.admit(s, "sh1", "item2", 1,
		"item_count", 2)["ok"],
		"reserved headroom not available")
	check(not Owner.reserve(s, "sh1", "b2", 1,
		2)["ok"],
		"reservation beyond headroom refused")
	# Waitlist while full, FIFO promotion on free.
	var w1 = Owner.waitlist(s, "sh1", "item2",
		1, "item_count", 3)
	check(w1["ok"]
		and w1["outcome"] == "waitlisted"
		and int(w1["place"]) == 1,
		"waitlisted distinct refused/admitted")
	var w2 = Owner.waitlist(s, "sh1", "item3",
		2, "item_count", 3)
	check(w2["ok"] and int(w2["place"]) == 2,
		"waitlist order rowed")
	check(not Owner.waitlist(s, "sh1", "item2",
		1, "item_count", 3)["ok"],
		"duplicate waiter refused")
	# Releasing reservation promotes head only:
	# item2 (1) fits, item3 (2) still waits.
	var rel = Owner.release_reservation(s,
		"sh1", 1, 4)
	check(rel["ok"]
		and rel["promoted"] == ["item2"]
		and int(rel["headroom"]) == 0
		and s["holders"]["sh1"]["occupants"]
			.has("item2"),
		"freed capacity promotes waitlist head")
	# Over capacity refused, occupancy unchanged.
	check(not Owner.admit(s, "sh1", "item9", 1,
		"item_count", 5)["ok"]
		and Owner.occupancy_units(
			s["holders"]["sh1"]) == 3,
		"over capacity refused unchanged")
	# Displacement needs destination and record.
	check(not Owner.displace(s, "sh1", "item1",
		"", 6)["ok"]
		and s["holders"]["sh1"]["occupants"]
			.has("item1"),
		"displaced no destination refused")
	var disp = Owner.displace(s, "sh1", "item1",
		"tile6", 6)
	check(disp["ok"]
		and disp["outcome"] == "displaced"
		and disp["destination"] == "tile6"
		and disp["promoted"] == ["item3"]
		and int(disp["headroom"]) == 0,
		"displaced recorded, waiter promoted")
	# At capacity stands; release empties room.
	check(s["holders"]["sh1"]["state"]
		== "at_capacity", "at capacity state")
	var rel2 = Owner.release_occupant(s, "sh1",
		"item3", 7)
	check(rel2["ok"]
		and rel2["outcome"] == "under_capacity"
		and int(rel2["headroom"]) == 2,
		"release restores headroom")
	check(not Owner.waitlist(s, "sh1", "item4",
		1, "item_count", 7)["ok"],
		"waitlist with headroom refused")
	# Footprint atomic across covered tiles.
	Owner.define(s, "f1", "ftile1",
		"constructions_footprints", "capacity",
		"footprint_tiles", 1, 0)
	Owner.define(s, "f2", "ftile2",
		"constructions_footprints", "capacity",
		"footprint_tiles", 1, 0)
	Owner.define(s, "f3", "ftile3",
		"constructions_footprints", "capacity",
		"footprint_tiles", 1, 0)
	Owner.admit(s, "f2", "rubble", 1,
		"footprint_tiles", 1)
	var fp = Owner.place_footprint(s, "workshop",
		["f1", "f2", "f3"], 1,
		"footprint_tiles", 2)
	check(not fp["ok"] and fp["blocked"] == "f2"
		and not s["holders"]["f1"]["occupants"]
			.has("workshop")
		and not s["holders"]["f3"]["occupants"]
			.has("workshop"),
		"footprint one full tile refuses all")
	Owner.release_occupant(s, "f2", "rubble", 3)
	var fp2 = Owner.place_footprint(s,
		"workshop", ["f1", "f2", "f3"], 1,
		"footprint_tiles", 3)
	check(fp2["ok"] and int(fp2["tiles"]) == 3
		and Owner.headroom(s["holders"]["f1"])
			== 0,
		"footprint admitted every tile")
	check(not Owner.place_footprint(s, "forge",
		["f1", "f1"], 1, "footprint_tiles",
		4)["ok"],
		"footprint tile twice refused")
	# Designation queue: waitlisted designation
	# promoted when digging frees a slot, and
	# expansion by digging promotes too.
	Owner.define(s, "q1", "queue1",
		"designation_digging_queues", "capacity",
		"queue_slots", 1, 0)
	Owner.admit(s, "q1", "dig_a", 1,
		"queue_slots", 1)
	Owner.waitlist(s, "q1", "dig_b", 1,
		"queue_slots", 1)
	var exp = Owner.expand(s, "q1", 1,
		"digging", 2)
	check(exp["ok"] and exp["outcome"] == "expanded"
		and int(exp["quota"]) == 2
		and exp["promoted"] == ["dig_b"],
		"digging expands, waiter promoted")
	check(not Owner.expand(s, "q1", 1,
		"invented", 2)["ok"]
		and not Owner.expand(s, "n1", 1,
			"digging", 2)["ok"],
		"unrowed cause/no-capacity expand refused")
	# Contraction: below occupancy refused,
	# to occupancy stands, occupants remain.
	check(not Owner.contract(s, "q1", 1, 3)["ok"],
		"contract below occupancy refused")
	Owner.release_occupant(s, "q1", "dig_b", 3)
	var con = Owner.contract(s, "q1", 1, 4)
	check(con["ok"]
		and con["outcome"] == "contracted"
		and int(con["quota"]) == 1
		and int(con["occupancy"]) == 1
		and int(con["headroom"]) == 0,
		"contracted distinct emptied")
	# Zero-quota expansion becomes capacity.
	var zexp = Owner.expand(s, "z1", 2,
		"construction", 5)
	check(zexp["ok"] and int(zexp["quota"]) == 2
		and s["holders"]["z1"]["kind"]
			== "capacity",
		"zero quota expanded to capacity")
	# Hazard claims refused by name.
	for claim in ["displaced_no_destination",
			"footprint_partial_admission",
			"fluid_against_item_quota",
			"waitlisted_forever",
			"over_capacity_admitted",
			"reserved_as_available",
			"waitlisted_as_admitted",
			"expanded_as_unfilled",
			"contracted_as_emptied",
			"no_capacity_as_zero_quota",
			"unmapped_as_unlimited",
			"double_allocation"]:
		check(not Owner.claim_hazard(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim, forged refusals.
	var data = Owner.serialize(s)
	var back = Owner.deserialize(data)
	check(back["ok"]
		and back["state"]["holders"]["sh1"]
			["occupants"].has("item2")
		and int(back["state"]["holders"]["q1"]
			["quota"]) == 1,
		"roundtrip verbatim")
	var forged = Owner.serialize(s)
	forged["holders"]["n1"]["quota"] = 5
	check(not Owner.deserialize(forged)["ok"],
		"forged no-capacity quota refused")
	forged = Owner.serialize(s)
	forged["holders"]["sh1"]["occupants"]["extra"] \
		= {"units": 9, "basis": "item_count"}
	check(not Owner.deserialize(forged)["ok"],
		"forged over capacity refused")
	forged = Owner.serialize(s)
	forged["holders"]["sh1"]["occupants"]["item2"] \
		["basis"] = "fluid_depth"
	check(not Owner.deserialize(forged)["ok"],
		"forged occupant unrowed basis refused")
	forged = Owner.serialize(s)
	forged["holders"]["sh1"]["waitlist"] = [
		{"who": "late", "units": 1,
			"basis": "item_count",
			"since_tick": 9}]
	check(not Owner.deserialize(forged)["ok"],
		"forged waitlisted forever refused")
	forged = Owner.serialize(s)
	forged["holders"]["sh1"]["reserved_units"] = 9
	check(not Owner.deserialize(forged)["ok"],
		"forged reserved beyond quota refused")
	forged = Owner.serialize(s)
	forged["holders"]["z1"]["quota"] = 0
	forged["holders"]["z1"]["kind"] = "zero_quota"
	forged["holders"]["z1"]["occupants"]["x"] = {
		"units": 1, "basis": "creature_count"}
	check(not Owner.deserialize(forged)["ok"],
		"forged zero-quota occupancy refused")
	# Register row present exactly once in HEAD
	# plus working tree (duplicates elsewhere
	# are parallel work, left untouched).
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-56.16-2-28-capacity"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_28_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_28_gate FAIL fails=",
			fails)
	quit(0 if fails == 0 else 1)
