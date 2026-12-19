extends SceneTree

## Prompt 2.17 gate: tile boundary forms. Self-test
## plus staged in-memory threshold-1/threshold/+1
## legs both approaches, PARTIAL naming
## VERIFY-45.16-2-17-boundary and Prompt 70.40. No
## fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_boundary_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 32, "32 census rows")
	check(int(v["impossible"]) == 14, "14 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")

	# Fluid thresholds -1/at/+1, filling and draining
	# same state, no hysteresis.
	check(Owner.fluid_state(0)["state"] == "dry", "0 dry")
	check(Owner.fluid_state(3)["state"] == "wading",
		"3 wading below swim")
	check(Owner.fluid_state(4)["state"] == "swimming",
		"4 swimming at threshold, upper owns")
	check(Owner.fluid_state(6)["state"] == "swimming",
		"6 swimming below drown")
	check(Owner.fluid_state(7)["state"] == "drowning",
		"7 drowning at max, upper owns")
	check(not Owner.fluid_state(8)["ok"],
		"8 refused never wraps dry")
	check(not Owner.fluid_state(-1)["ok"], "-1 refused")
	var fill := Owner.add_fluid(6, 3)
	check(fill["depth"] == 7 and fill["spilled"] == 2
		and fill["saturated"], "inflow saturates, spill named")
	var drain := Owner.add_fluid(1, -3)
	check(drain["depth"] == 0 and drain["deficit"] == 2,
		"drain floors at 0, deficit named")
	check(Owner.add_fluid(3, 1)["depth"] == 4
		and Owner.add_fluid(5, -1)["depth"] == 4
		and Owner.fluid_state(4)["state"] == "swimming",
		"fill/drain to 4 same state")

	# Temperature freeze latch hysteresis pair and
	# burning cliff, heated and cooled both ways.
	check(Owner.temp_state(10001, "cooling", false)["frozen"]
		== false, "10001 cooling not yet frozen")
	check(Owner.temp_state(10000, "cooling", false)["frozen"],
		"10000 cooling freezes at threshold")
	check(Owner.temp_state(9999, "cooling", false)["frozen"],
		"9999 frozen")
	check(Owner.temp_state(10049, "heating", true)["frozen"],
		"dead band heating stays frozen")
	check(not Owner.temp_state(10050, "heating", true)["frozen"],
		"10050 heating thaws at release")
	check(not Owner.temp_state(10025, "heating", false)["frozen"]
		and Owner.temp_state(10025, "heating", true)["frozen"],
		"dead band state by approach latch")
	check(not Owner.temp_state(11499, "heating", false)["burning"]
		and Owner.temp_state(11500, "heating", false)["burning"]
		and Owner.temp_state(11501, "cooling", false)["burning"],
		"burning cliff at 11500 inclusive")
	check(not Owner.temp_state(10000, "sideways", false)["ok"],
		"unrowed approach refused")

	# Path cost cap saturation, floor, rounding,
	# wraparound exclusion.
	check(Owner.route_traversable(9999)["traversable"],
		"9999 traversable")
	check(Owner.route_traversable(10000)["traversable"]
		and Owner.route_traversable(10000)["at_cap"],
		"at cap traversable")
	check(not Owner.route_traversable(10001)["traversable"],
		"over cap refused")
	check(not Owner.route_traversable(-5)["ok"],
		"negative cost wraparound refused")
	var sat := Owner.apply_cost(20000, 100)
	check(sat["cost"] == 10000 and sat["discarded"] == 10000
		and sat["saturated"] and sat["traversable"],
		"excess saturates, discarded named")
	check(Owner.apply_cost(101, 50)["cost"] == 50,
		"percent truncates toward zero")
	check(Owner.apply_cost(0, 100)["cost"] == 1,
		"floor 1")
	check(not Owner.apply_cost(-1, 100)["ok"],
		"negative base refused")

	# Boundary tile ownership: exactly one, lowest id,
	# counted once; none explicit.
	var own := Owner.zone_owner([9, 3, 3, 7])
	check(own["owner"] == 3 and own["counted"] == 1,
		"lowest zone owns, counted once")
	check(Owner.zone_owner([])["owner_text"] == "none",
		"no claimant explicit none")
	check(not Owner.zone_owner([0])["ok"],
		"unrowed zone refused")

	# Identical rows identical surfaces.
	check(Owner.surface_text("fluid", 4)["look"]
		== "fluid depth 4: swimming", "fluid surface")
	check(Owner.surface_text("cost", 10000)["look"]
		== "path cost 10000: traversable", "cost surface")
	check(not Owner.surface_text("zone", 1)["ok"],
		"unrowed surface refused")

	# Roundtrip verbatim incl dead-band latch; forged
	# wraparound/cost/owner refused, no re-flip on load.
	var state := {"depth": 7, "temp": 10025,
		"frozen": true, "cost": 10000, "owner": 3}
	var back := Owner.deserialize(Owner.serialize(state))
	check(bool(back["ok"]) and back["state"] == state,
		"roundtrip verbatim latch preserved")
	var forged := Owner.serialize(state)
	forged["depth"] = 8
	check(not Owner.deserialize(forged)["ok"],
		"forged wrapped depth refused")
	forged = Owner.serialize(state)
	forged["cost"] = 10001
	check(not Owner.deserialize(forged)["ok"],
		"forged over-cap cost refused")
	forged = Owner.serialize(state)
	forged["cost"] = 0
	check(not Owner.deserialize(forged)["ok"],
		"forged below-floor cost refused")
	forged = Owner.serialize(state)
	forged["owner"] = -1
	check(not Owner.deserialize(forged)["ok"],
		"forged owner refused")

	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(Owner.VERIFY_ROW) >= 1,
		"register row present")

	print("verify_prompt_2_17_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails else 0)
