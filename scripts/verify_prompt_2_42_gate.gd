extends SceneTree
## Prompt 2.42 gate: tile allocation forms.
## Self-test plus staged in-memory unallocated/
## allocated/shared/rotated/reallocated/remainder/
## over-allocated/withdrawn/no-allocation legs,
## PARTIAL naming
## VERIFY-70-01-F16-2-42-allocation and Prompt
## 70.65. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_allocation_forms.gd")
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
	check(int(v["rows"]) == 225, "225 rows")
	check(int(v["impossible"]) == 35,
		"35 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unallocated then allocated.
	for surface in Owner.SURFACES:
		var aid: String = "surf_" + surface
		check(Owner.define(s, aid, surface,
			"exclusive", "tile subject", "tile",
			"occupant", 6, "first_recipient",
			"occupant_left", "pooled", "refused",
			0)["ok"], "define " + surface)
		check(s["allocations"][aid]["variant"]
			== "unallocated",
			"unallocated " + surface)
		Owner.add_recipient(s, aid, "first", 6)
		var r = Owner.allocate(s, aid,
			"first_recipient")
		check(r["ok"]
			and r["outcome"] == "allocated",
			"allocated " + surface)
	# Unrowed rule and quota-less share refused.
	check(not Owner.allocate(s,
		"surf_tile_occupancy_designation",
		"equal_split")["ok"],
		"recipient by unrowed rule refused")
	check(not Owner.add_recipient(s,
		"surf_tile_occupancy_designation",
		"quota_less", 0)["ok"],
		"share without quota refused")
	# Hazard 1: exclusive to two occupants refused.
	Owner.define(s, "excl2",
		"tile_occupancy_designation", "exclusive",
		"one tile", "tile", "occupant", 4,
		"first_recipient", "occupant_left",
		"pooled", "allowed_past_bound", 0)
	Owner.add_recipient(s, "excl2", "occ_a", 4)
	Owner.add_recipient(s, "excl2", "occ_b", 4)
	check(not Owner.allocate(s, "excl2",
		"first_recipient")["ok"],
		"exclusive to two occupants refused")
	# Shared equal split leaves a remainder.
	Owner.define(s, "shared1",
		"fluid_temperature_update", "shared",
		"update budget", "update_budget",
		"fluid_body", 10, "equal_split",
		"body_merged", "held", "refused", 0)
	for name in ["a", "b", "c"]:
		Owner.add_recipient(s, "shared1", name, 4)
	var r = Owner.allocate(s, "shared1",
		"equal_split")
	check(r["ok"] and r["outcome"] == "remainder"
		and int(r["remainder"]) == 1
		and int(r["allocated"]) == 9,
		"equal split remainder held")
	check(not Owner.present(s, "shared1",
		"unallocated")["ok"],
		"remainder never presented unallocated")
	# Proportional to quota, exact shared.
	Owner.define(s, "prop1",
		"pathing_cost_assignment", "proportional",
		"pathing-cost share", "pathing_cost_share",
		"pathing_region", 8,
		"proportional_to_quota", "region_split",
		"pooled", "refused", 0)
	Owner.add_recipient(s, "prop1", "small", 1)
	Owner.add_recipient(s, "prop1", "large", 3)
	r = Owner.allocate(s, "prop1",
		"proportional_to_quota")
	check(r["ok"] and r["outcome"] == "shared"
		and int(s["allocations"]["prop1"][
			"recipients"]["small"]["share"]) == 2
		and int(s["allocations"]["prop1"][
			"recipients"]["large"]["share"]) == 6,
		"proportional division as rowed")
	# Rotation only where rowed, at rowed period.
	Owner.define(s, "rot1",
		"tile_reveal_concealment", "rotating",
		"reveal slot", "occupancy_slot",
		"map_pool", 4, "rotating_turn",
		"viewer_changed", "carried_forward",
		"refused", 5)
	Owner.add_recipient(s, "rot1", "viewer_a", 4)
	Owner.add_recipient(s, "rot1", "viewer_b", 4)
	Owner.allocate(s, "rot1", "rotating_turn")
	check(int(s["allocations"]["rot1"][
		"recipients"]["viewer_a"]["share"]) == 4,
		"rotating first turn allocated")
	check(not Owner.rotate(s, "rot1", 3)["ok"],
		"early rotation refused")
	r = Owner.rotate(s, "rot1", 5)
	check(r["ok"] and r["outcome"] == "rotated"
		and int(s["allocations"]["rot1"][
			"recipients"]["viewer_b"]["share"])
			== 4,
		"rotated at rowed period")
	check(not Owner.rotate(s, "prop1", 5)["ok"],
		"rotation invented contrary to rows")
	# Reallocation only on rowed trigger, old first.
	check(not Owner.reallocate(s, "prop1",
		"large", "small", 2, "whim")["ok"],
		"unrowed reallocation trigger refused")
	r = Owner.reallocate(s, "prop1", "large",
		"small", 2, "region_split")
	check(r["ok"] and r["outcome"] == "reallocated"
		and int(s["allocations"]["prop1"][
			"recipients"]["small"]["share"]) == 4,
		"reallocated on rowed trigger")
	var events: Array = s["allocations"]["prop1"][
		"events"]
	check(events.find("old_quota_released:large:2")
		< events.find("new_quota_counted:small:2"),
		"old quota released before new counts")
	# Over-allocation handlings exact.
	Owner.define(s, "over1",
		"terrain_construction_placement", "shared",
		"construction share", "designation",
		"construction", 5, "equal_split",
		"site_cleared", "pooled",
		"allowed_past_bound", 0)
	Owner.add_recipient(s, "over1", "wall", 9)
	Owner.allocate(s, "over1", "equal_split")
	r = Owner.allocate_extra(s, "over1", "wall", 3)
	check(r["ok"]
		and r["outcome"] == "over_allocated"
		and int(r["allocated"]) == 8,
		"over-allocated past bound as rowed")
	check(not Owner.present(s, "over1",
		"shared")["ok"],
		"over-allocated never presented shared")
	Owner.define(s, "over2",
		"terrain_construction_placement", "shared",
		"floor share", "designation",
		"construction", 5, "equal_split",
		"site_cleared", "pooled", "scaled_back",
		0)
	Owner.add_recipient(s, "over2", "floor", 9)
	Owner.add_recipient(s, "over2", "roof", 9)
	Owner.allocate(s, "over2", "equal_split")
	r = Owner.allocate_extra(s, "over2", "floor", 4)
	check(r["ok"] and int(r["scaled_to"]) == 1,
		"over-allocation scaled back as rowed")
	check(not Owner.allocate_extra(s, "shared1",
		"a", 5)["ok"],
		"over-allocation refused as rowed")
	# Withdrawn releases to the rowed remainder pool.
	r = Owner.withdraw(s, "prop1", "small",
		"pathing region")
	check(r["ok"] and r["outcome"] == "withdrawn"
		and int(r["released"]) == 4
		and int(s["allocations"]["prop1"][
			"remainder"]) == 4,
		"withdrawn share pooled as rowed")
	check(not Owner.withdraw(s, "prop1", "small",
		"pathing region")["ok"],
		"withdrawn distinct from unallocated")
	# Hazard 2: remainder returns on subject removal.
	r = Owner.remove_subject(s, "shared1")
	check(r["ok"] and r["outcome"] == "unallocated"
		and int(r["pool_returned"]) == 10,
		"designation remainder returned to pool")
	# No-allocation explicit, distinct unallocated.
	Owner.define_no_allocation(s, "none1",
		"tile_occupancy_designation")
	check(not Owner.add_recipient(s, "none1", "x",
		1)["ok"], "no-allocation recipient refused")
	check(not Owner.allocate(s, "none1",
		"equal_split")["ok"],
		"no-allocation distribution refused")
	check(not Owner.present(s, "none1",
		"unallocated")["ok"],
		"no-allocation never unallocated")
	check(Owner.present(s, "none1",
		"no_allocation")["ok"],
		"no-allocation explicit")
	# Definition refusals.
	check(not Owner.define(s, "bad1", "nowhere",
		"exclusive", "tile", "tile", "occupant",
		4, "first_recipient", "left", "pooled",
		"refused", 0)["ok"],
		"unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"tile_occupancy_designation", "blended",
		"tile", "tile", "occupant", 4,
		"first_recipient", "left", "pooled",
		"refused", 0)["ok"],
		"blended kind refused")
	check(not Owner.define(s, "bad3",
		"tile_occupancy_designation", "shared",
		"tile", "tile", "occupant", 4,
		"coin_flip", "left", "pooled", "refused",
		0)["ok"], "unrowed rule refused")
	check(not Owner.define(s, "bad4",
		"tile_occupancy_designation", "shared",
		"tile", "tile", "occupant", 0,
		"equal_split", "left", "pooled",
		"refused", 0)["ok"],
		"zero total refused")
	# Roundtrip verbatim.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"], "roundtrip loads")
	check(loaded["state"]["allocations"]["over1"][
		"variant"] == "over_allocated",
		"roundtrip preserving over-allocated")
	check(loaded["state"]["allocations"]["rot1"][
		"variant"] == "rotated",
		"roundtrip preserving rotated")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["allocations"]["excl2"]["recipients"][
		"occ_a"]["share"] = 2
	forged["allocations"]["excl2"]["recipients"][
		"occ_b"]["share"] = 2
	forged["allocations"]["excl2"]["variant"] = \
		"shared"
	check(not Owner.load_state(forged)["ok"],
		"forged exclusive two occupants refused")
	forged = Owner.save_state(s)
	forged["allocations"]["prop1"]["variant"] = \
		"unallocated"
	check(not Owner.load_state(forged)["ok"],
		"forged remainder as unallocated refused")
	forged = Owner.save_state(s)
	forged["allocations"]["none1"]["recipients"] \
		= {"x": {"quota": 1, "share": 1,
			"state": "allocated"}}
	check(not Owner.load_state(forged)["ok"],
		"forged no-allocation recipients refused")
	forged = Owner.save_state(s)
	forged["allocations"]["over2"]["variant"] = \
		"over_allocated"
	check(not Owner.load_state(forged)["ok"],
		"forged over-allocated in bound refused")
	forged = Owner.save_state(s)
	forged["allocations"]["prop1"]["recipients"][
		"large"]["quota"] = 0
	check(not Owner.load_state(forged)["ok"],
		"forged share without quota refused")
	forged = Owner.save_state(s)
	forged["allocations"]["prop1"]["variant"] = \
		"rotated"
	check(not Owner.load_state(forged)["ok"],
		"forged invented rotation refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-70-01-F16-2-42-allocation")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_42_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_42_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
