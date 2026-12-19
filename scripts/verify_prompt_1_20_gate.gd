extends SceneTree

## Prompt 1.20 gate: core capacity record. PARTIAL
## naming VERIFY-56.15-1-20-capacity, template 70.51.

const Owner := preload("res://scripts/core_capacity_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _create(reg, cid: String, surface: String = "items",
		quota: int = 3, policy: String = "reject",
		pool_id: String = "", spill: String = ""):
	return reg.create_container(cid, surface, "fortress",
		"interim places on a named basis citing round 36, no classic capacity",
		quota, policy,
		"queue in arrival order when rowed",
		"common pool contention first rowed allocation holds",
		"expansion/contraction only by rowed event",
		"fortress capacity record", "player",
		["fortress"],
		["save", "load", "transform", "transfer",
			"mode_transfer"],
		pool_id, spill)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 616, "census 7x11x8=616 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["capacity_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof",
				"capacity_holder_container",
				"capacity_basis_unit", "quota_limit",
				"current_use_occupancy",
				"headroom_remaining",
				"allocation_reservation",
				"overflow_full_behaviour",
				"queueing_waiting_when_full",
				"sharing_contention",
				"expansion_contraction",
				"capacity_recording",
				"crossing_persistence", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 16, "impossible printed %d" % impossible)

	# Undisturbed under-capacity control, every surface;
	# no row is unknown, never unlimited.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		var st = _create(reg, "d", surface)
		check(st["ok"] and st["state"] == "under_capacity"
			and st["quota"] == 3 and st["occupancy"] == 0
			and st["headroom"] == 3,
			"created under " + surface)
		check(reg.state_of("missing")["state"]
			== "unknown_unmapped",
			"no row is unknown, never unlimited " + surface)

	# Definition refusals and hazards.
	var reg = Owner.new()
	reg.register_unknown("mystery")
	check(not _create(reg, "b1", "items", -1)["ok"],
		"negative quota refused")
	check(not reg.create_container("b2", "items",
		"fortress", "42", 3, "reject", "queue words",
		"sharing words", "expansion words", "record",
		"player", ["o"], [])["ok"],
		"invented classic capacity basis refused")
	check(not _create(reg, "b3", "items", 3,
		"silent_drop")["ok"],
		"silent-drop overflow policy refused")
	check(not reg.create_container("b4", "items",
		"mystery", "basis words", 3, "reject",
		"queue words", "sharing words",
		"expansion words", "record", "player",
		["o"], [])["ok"], "unknown holder refused")
	check(not _create(reg, "b5", "nowhere")["ok"],
		"unrowed surface refused")
	check(not _create(reg, "b6", "items", 3, "spill")["ok"],
		"spill without target refused")
	_create(reg, "dup")
	check(not _create(reg, "dup")["ok"],
		"duplicate container refused")

	# No-capacity distinct from zero quota, never
	# unlimited; zero quota admits nothing but is rowed.
	var nc = reg.create_no_capacity("void", "entities",
		"fortress", "examined: holds nothing",
		"capacity record", "player", ["fortress"])
	check(nc["state"] == "no_capacity"
		and nc["no_capacity"],
		"explicit no-capacity recorded")
	check(not reg.admit("void", "dwarf", 1, "player")["ok"],
		"no-capacity admits nothing, not unlimited")
	var zero = _create(reg, "zero", "items", 0)
	check(zero["state"] == "at_capacity"
		and not zero["no_capacity"],
		"zero quota distinct from no-capacity")
	check(not reg.admit("zero", "gem", 1, "player")["ok"],
		"zero quota admits nothing")

	# Under, at, overflow reject: explicit, recorded,
	# member never silently dropped.
	_create(reg, "bin", "items", 2)
	check(reg.admit("bin", "a", 1, "player")["state"]
		== "under_capacity", "one of two under")
	check(reg.admit("bin", "b", 1, "player")["state"]
		== "at_capacity", "two of two at capacity")
	var refused = reg.admit("bin", "c", 1, "player")
	check(not refused["ok"]
		and refused["state"] == "refused",
		"overflow refused explicitly")
	check(not reg.state_of("bin")["members"].has("c"),
		"refused member not silently inside")
	var saw_refusal := false
	for e in reg.events():
		if e["kind"] == "overflow_refused" \
				and e["member"] == "c":
			saw_refusal = true
	check(saw_refusal, "overflow refusal recorded")

	# Reservation: reserved places are not headroom;
	# inbound reservation converts on admission.
	_create(reg, "dock", "entities", 2)
	var rsv = reg.reserve("dock", "migrant", 1,
		"inbound", "player")
	check(rsv["state"] == "reserved"
		and rsv["headroom"] == 1,
		"reserved distinct, headroom reduced")
	check(reg.admit("dock", "resident", 1, "player")["state"]
		== "at_capacity",
		"reserved place not available to another")
	check(not reg.admit("dock", "other", 1, "player")["ok"],
		"full with reservation refuses third")
	check(not reg.admit("dock", "migrant", 2, "player")["ok"],
		"admission must equal reserved amount")
	var conv = reg.admit("dock", "migrant", 1, "player")
	check(conv["ok"] and conv["occupancy"] == 2
		and conv["reserved_amount"] == 0,
		"reservation converts to occupancy")

	# Double allocation: inbound reserve in one container
	# blocks transformed admission in another.
	_create(reg, "src", "transformation_transfer", 5)
	_create(reg, "dst", "transformation_transfer", 5)
	reg.reserve("dst", "beast", 1, "transformed", "player")
	check(not reg.admit("src", "beast", 1, "player")["ok"],
		"same place double-allocated refused")
	check(not reg.reserve("src", "beast", 1,
		"inbound", "player")["ok"],
		"double reservation refused")

	# Queue: waitlisted is not admitted, promotes only
	# with rowed headroom on release and on expansion.
	_create(reg, "queue_bin", "items", 1, "queue")
	reg.admit("queue_bin", "first", 1, "player")
	var waited = reg.admit("queue_bin", "second", 1,
		"player")
	check(waited["state"] == "at_capacity"
		and waited["waitlist"] == ["second"]
		and not waited["admitted"],
		"waitlisted distinct from admitted")
	check(not reg.state_of("queue_bin")["members"].has("second"),
		"waitlisted member not inside")
	reg.release_member("queue_bin", "first", "player")
	check(reg.state_of("queue_bin")["members"].has("second")
		and reg.state_of("queue_bin")["waitlist"].is_empty(),
		"waitlist promotes with headroom")
	var waited2 = reg.admit("queue_bin", "third", 1,
		"player")
	check(waited2["waitlist"] == ["third"],
		"second waiter queued")
	var grown = reg.expand("queue_bin", 2, "player",
		"rowed expansion event")
	check(grown["expanded"]
		and grown["members"].has("third")
		and grown["quota"] == 2,
		"expansion promotes waitlist, expanded flagged")

	# Spill to named target; spill target full refuses
	# explicitly.
	_create(reg, "spill_dst", "items", 1)
	_create(reg, "spill_src", "items", 1, "spill", "",
		"spill_dst")
	reg.admit("spill_src", "x", 1, "player")
	var spilled = reg.admit("spill_src", "y", 1, "player")
	check(spilled["ok"]
		and spilled["container_id"] == "spill_dst"
		and spilled["members"].has("y"),
		"overflow spills to named target")
	check(not reg.admit("spill_src", "z", 1, "player")["ok"],
		"spill target full refuses explicitly")

	# Contract below occupancy: over-capacity, no member
	# dropped, contracted distinct from emptied.
	_create(reg, "shrink", "items", 3)
	reg.admit("shrink", "p", 1, "player")
	reg.admit("shrink", "q", 1, "player")
	var shrunk = reg.contract("shrink", 1, "player",
		"rowed contraction event")
	check(shrunk["state"] == "over_capacity"
		and shrunk["contracted"]
		and shrunk["occupancy"] == 2
		and shrunk["headroom"] == -1
		and shrunk["members"].size() == 2,
		"contracted below occupancy over, none dropped")
	check(not reg.admit("shrink", "r", 1, "player")["ok"],
		"over-capacity admits nothing")
	check(not reg.expand("shrink", 1, "player",
		"not an expansion")["ok"],
		"expansion must raise quota")

	# Transfer allocates receiving capacity first;
	# failure leaves the member in its source.
	_create(reg, "from_bin", "transformation_transfer", 2)
	_create(reg, "to_bin", "transformation_transfer", 1)
	reg.admit("from_bin", "cargo", 1, "player")
	reg.admit("to_bin", "blocker", 1, "player")
	var failed = reg.transfer_member("from_bin", "to_bin",
		"cargo", "player")
	check(not failed["ok"]
		and reg.state_of("from_bin")["members"].has("cargo"),
		"failed transfer leaves member in source")
	reg.release_member("to_bin", "blocker", "player")
	var moved = reg.transfer_member("from_bin", "to_bin",
		"cargo", "player")
	check(moved["ok"]
		and moved["members"].has("cargo")
		and not reg.state_of("from_bin")["members"].has("cargo"),
		"transfer moves with receiving capacity first")

	# Common pool contention: first allocation holds the
	# pool place, second container refused despite its
	# own headroom.
	reg.create_pool("pool", 2,
		"interim pool places on named basis",
		"player", ["fortress"])
	_create(reg, "pool_a", "items", 5, "reject", "pool")
	_create(reg, "pool_b", "items", 5, "reject", "pool")
	reg.admit("pool_a", "pa", 2, "player")
	check(reg.state_of("pool_a")["pool_used"] == 2,
		"pool occupancy counted")
	check(not reg.admit("pool_b", "pb", 1, "player")["ok"],
		"pool contention refuses second holder")
	reg.release_member("pool_a", "pa", "player")
	check(reg.admit("pool_b", "pb", 1, "player")["ok"],
		"released pool place reallocates")

	# Destruction: occupied refuses; empty releases
	# reservations and waitlist, id reusable by a new
	# holder unblocked.
	_create(reg, "doomed", "container_creation_destruction",
		1, "queue")
	reg.reserve("doomed", "inbound_one", 1, "inbound",
		"player")
	reg.admit("doomed", "waiter", 1, "player")
	var destroyed = reg.destroy_container("doomed",
		"player")
	check(destroyed["ok"]
		and destroyed["released_reservations"] \
			== ["inbound_one"]
		and destroyed["released_waitlist"] == ["waiter"],
		"destruction releases reservation and waitlist")
	var recreated = reg.create_container("doomed",
		"container_creation_destruction", "new_holder",
		"interim places on named basis", 2, "reject",
		"queue words", "sharing words",
		"expansion words", "capacity record", "player",
		["fortress"], ["save", "load"])
	check(recreated["ok"]
		and recreated["holder"] == "new_holder"
		and recreated["headroom"] == 2,
		"recreated container unblocked by old reservation")
	check(reg.admit("doomed", "inbound_one", 1,
		"player")["ok"],
		"released member place reusable")
	check(not reg.destroy_container("doomed",
		"player")["ok"],
		"occupied container destruction refused")

	# Crossing persistence versus invalidation:
	# occupancy preserved, unknown/unmapped, never
	# unlimited.
	_create(reg, "crossed", "mode_transitions", 2)
	reg.admit("crossed", "keeper", 1, "player")
	var crossed = reg.cross_point("crossed",
		"mode_transfer")
	check(crossed["persisted"]
		and crossed["occupancy"] == 1,
		"rowed crossing preserves occupancy")
	_create(reg, "fragile", "mode_transitions", 2)
	reg.admit("fragile", "keeper2", 1, "player")
	var dropped = reg.cross_point("fragile", "retire")
	check(not dropped["persisted"]
		and dropped["invalidation_point"] == "retire"
		and dropped["state"] == "unknown_unmapped"
		and dropped["occupancy"] == 1,
		"unrowed crossing invalidates printed, occupancy kept")
	check(not reg.admit("fragile", "late", 1,
		"player")["ok"],
		"unknown/unmapped capacity never unlimited")

	# Save/load roundtrip and forged-save refusal,
	# recomputed occupancy first.
	var reg2 = Owner.new()
	check(reg2.deserialize(reg.serialize())["ok"],
		"roundtrip loads")
	check(reg2.state_of("bin")["state"] == "at_capacity"
		and reg2.state_of("void")["state"] == "no_capacity"
		and reg2.state_of("shrink")["state"] \
			== "over_capacity"
		and reg2.state_of("shrink")["headroom"] == -1
		and reg2.state_of("to_bin")["members"].has("cargo")
		and reg2.state_of("fragile")["occupancy"] == 1,
		"roundtrip states, occupancy and headroom kept")
	var bad1 = reg.serialize()
	bad1["records"]["shrink"]["occupancy"] = 1
	bad1["records"]["shrink"]["headroom"] = 0
	check(not Owner.new().deserialize(bad1)["ok"],
		"occupancy recomputed on load refused")
	var bad2 = reg.serialize()
	bad2["records"]["bin"]["headroom"] = 5
	check(not Owner.new().deserialize(bad2)["ok"],
		"invented headroom refused")
	var bad3 = reg.serialize()
	bad3["records"]["dst"]["members"]["cargo"] = 1
	bad3["records"]["dst"]["occupancy"] += 1
	bad3["records"]["dst"]["headroom"] -= 1
	check(not Owner.new().deserialize(bad3)["ok"],
		"double-allocated member in save refused")
	var bad4 = reg.serialize()
	bad4["records"]["void"]["quota"] = 5
	check(not Owner.new().deserialize(bad4)["ok"],
		"no-capacity carrying quota refused")
	var bad5 = reg.serialize()
	bad5["orphan_reservations"] = ["inbound_one"]
	check(not Owner.new().deserialize(bad5)["ok"],
		"reservation surviving destruction refused")
	var bad6 = reg.serialize()
	bad6["records"]["bin"]["overflow_policy"] \
		= "silent_drop"
	check(not Owner.new().deserialize(bad6)["ok"],
		"silent-drop policy in save refused")
	var bad7 = reg.serialize()
	bad7["records"]["bin"]["holder"] = "mystery"
	check(not Owner.new().deserialize(bad7)["ok"],
		"unknown holder in save refused")
	var bad8 = reg.serialize()
	bad8["records"]["bin"]["basis"] = ""
	check(not Owner.new().deserialize(bad8)["ok"],
		"dropped basis refused")
	var bad9 = reg.serialize()
	bad9.erase("events")
	check(not Owner.new().deserialize(bad9)["ok"],
		"truncated record refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_20_gate census=616 impossible=16")
	else:
		print("FAIL verify_prompt_1_20_gate fails=", fails)
	quit(1 if fails > 0 else 0)
