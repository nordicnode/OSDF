extends SceneTree

## Prompt 2.18 gate: tile aggregation forms. Self-test
## plus staged in-memory one/shared/no-whole legs,
## compose/decompose/recompose, PARTIAL naming
## VERIFY-46.16-2-18-aggregation and Prompt 70.41.
## No fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_aggregation_forms.gd")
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
	check(int(v["rows"]) == 40, "40 census rows")
	check(int(v["impossible"]) == 10, "10 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")

	# Member classes distinct: one / shared / none.
	var one := Owner.classify_member(["zone_b"])
	check(one["class"] == "in_one_whole"
		and one["owner"] == "zone_b", "in one whole")
	var shared := Owner.classify_member(["zone_b", "zone_a"])
	check(shared["class"] == "shared_across_wholes"
		and shared["owner"] == "zone_a"
		and shared["counted_once"],
		"shared, lowest owner, counted once")
	var none := Owner.classify_member([])
	check(none["class"] == "in_no_whole"
		and none["owner"] == "none", "in no whole explicit")

	# Overlapping wholes: summed vs deduplicated, excess named.
	var wholes := {"a": ["t1", "t2", "t3"],
		"b": ["t3", "t4"]}
	var area := Owner.area_totals(wholes)
	check(area["per_whole"]["a"] == 3
		and area["per_whole"]["b"] == 2, "per-whole area")
	check(area["summed_area"] == 5
		and area["deduplicated_area"] == 4
		and area["overlap_excess"] == 1
		and area["excess_stated"],
		"overlap excess stated, union is map truth")
	check(not Owner.validate_zone_area(5,
		["t1", "t2", "t3"])["ok"],
		"zone area exceeding members refused")
	check(Owner.validate_zone_area(3,
		["t1", "t2", "t3"])["ok"], "zone area at members ok")

	# Fluid: total vs average vs max separate, denominator named.
	var fluid := Owner.fluid_aggregate(
		{"t1": 7, "t2": 0, "t3": 3, "t4": 2}, ["t3"])
	check(fluid["total_volume"] == 12, "fluid total sum")
	check(fluid["average_depth"] == 3.0
		and fluid["average_denominator"] ==
		"all tiles including dry",
		"average with named denominator, dry included")
	check(fluid["wet_count"] == 3 and fluid["dry_count"] == 1
		and fluid["frozen_count"] == 1,
		"wet/dry/frozen treatment stated")
	check(fluid["max_depth"] == 7 and fluid["min_depth"] == 0,
		"max/min separate from average")
	check(fluid["wet_average_depth"] == 4.0,
		"wet-only average separate figure")
	check(not Owner.fluid_aggregate({"t1": 8}, [])["ok"],
		"out-of-range depth refused")
	check(not Owner.fluid_aggregate({}, [])["ok"],
		"empty fluid set refused")

	# Temperature: average/weighted/max/min, sum refused.
	var temp := Owner.temperature_aggregate(
		{"t1": 10000, "t2": 10100, "t3": 10200},
		{"t1": 1, "t2": 1, "t3": 2})
	check(temp["average"] == 10100.0, "temperature average")
	check(temp["weighted_average"] == 10125.0,
		"weighted average distinct")
	check(temp["max"] == 10200 and temp["min"] == 10000,
		"extremes separate")
	check(not Owner.temperature_sum({"t1": 10000})["ok"],
		"temperature sum refused")

	# Contents: multi-tile object counted once.
	var contents := Owner.contents_rollup({
		"wagon": {"tiles": ["t1", "t2", "t3"], "stack": 1},
		"stones": {"tiles": ["t2"], "stack": 12},
		"dwarf": {"tiles": ["t4"], "stack": 1}})
	check(contents["object_count"] == 3,
		"multi-tile object counted once, not per tile")
	check(contents["stack_total"] == 14, "stack total separate")
	check(contents["per_tile_occupancy"]["t2"] == 2
		and contents["occupied_tiles"] == 4,
		"per-tile occupancy multiplicity separate")
	check(not Owner.contents_rollup(
		{"ghost": {"tiles": [], "stack": 1}})["ok"],
		"object on no tile refused")

	# Hazards refused, rowed forms accepted.
	for hazard in ["boundary_double_count_without_row",
			"average_presented_as_total",
			"object_counted_per_tile_in_object_total",
			"zone_area_exceeding_members",
			"hottest_tile_as_regional_figure",
			"emergent_total_diverging_from_parts",
			"invented_total"]:
		check(not Owner.resolve_claim(hazard)["ok"],
			"hazard refused " + hazard)
	check(Owner.resolve_claim("single_owner_boundary")["ok"]
		and Owner.resolve_claim("deduplicated_union")["ok"],
		"rowed forms accepted")

	# Transfer moves exactly once; redraw delta local.
	var moved := Owner.transfer_tile(wholes, "t3", "a", "b")
	check(not moved["wholes"]["a"].has("t3")
		and moved["wholes"]["b"].count("t3") == 1,
		"transfer exactly once")
	var left := Owner.transfer_tile(wholes, "t1", "a", "")
	check(Owner.classify_member(
		["b"] if left["wholes"]["b"].has("t1") else [])
		["class"] == "in_no_whole",
		"exit to no whole")

	# Decompose/recompose restores totals, loss named.
	var dr := Owner.decompose_recompose(
		["t1", "t2", "t3"],
		{"t1": 7, "t2": 0, "t3": 3},
		{"wagon": {"tiles": ["t1", "t2", "t3"], "stack": 1},
			"outside": {"tiles": ["t9"], "stack": 1}})
	check(dr["area_restored"] and dr["volume_restored"]
		and dr["contents_restored"]
		and dr["loss_named"] == "grouping identity only",
		"decompose/recompose restores, loss named")

	# Roundtrip verbatim, forged attribution refused.
	var state := {"wholes": wholes,
		"owners": {"t3": "a", "t1": "a", "t4": "b"}}
	var back := Owner.deserialize(Owner.serialize(state))
	check(back["ok"] and back["owners"]["t3"] == "a",
		"roundtrip preserves boundary attribution")
	var forged := Owner.serialize(state)
	forged["owners"] = {"t3": "b"}
	check(not Owner.deserialize(forged)["ok"],
		"forged boundary attribution refused")
	check(not Owner.deserialize({"wholes": {}})["ok"],
		"missing fields refused")

	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-46.16-2-18-aggregation") >= 1,
		"register row present")

	if fails == 0:
		print("verify_prompt_2_18_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_18_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
