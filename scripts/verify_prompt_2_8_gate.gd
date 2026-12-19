extends SceneTree

## Prompt 2.8 gate: distance-metric diagonal-cost
## measurement layer. Self-test plus staged in-memory
## long-route legs, PARTIAL naming
## VERIFY-36.17-measurement. No fixture files written;
## no player save touched.

const Owner := preload(
	"res://scripts/distance_metric_measurement.gd")
const Host := preload("res://scripts/admt_table.gd")
const Costs := preload(
	"res://scripts/path_cost_temperature.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _route(step_class: String, cost: int,
		n: int) -> Dictionary:
	var steps: Array = []
	for i in n:
		steps.append([step_class, cost])
	return Owner.route_cost(steps)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"], " impossible=",
		v["impossible"], " step_classes=",
		v["step_classes"], " uses=", v["uses"])
	var c: Dictionary = Owner.census()
	check(c["template"] == "70.28", "template cite 70.28")
	check(c["host_cite"] == "2.4", "host cite 2.4")
	check(c["registers_cite"] == "140.16/444.13",
		"registers cite")
	check(int(v["impossible"]) == 2,
		"2 impossible printed (footprint goal-adjacency, "
		+ "footprint ranged-threshold)")

	# Code-token diffs against Prompt 2.4 / 2.2 owners.
	var host_src := FileAccess.get_file_as_string(
		"res://scripts/admt_table.gd")
	for token in ["\"distance_metric\": \"path-cost sum\"",
			"diagonal 1.0, vertical 0",
			"sample single geometric centre tile"]:
		check(host_src.contains(token),
			"host token exists " + token)
	var cost_src := FileAccess.get_file_as_string(
		"res://scripts/path_cost_temperature.gd")
	for token in ["DEFAULT_COSTS: Array[int] = [1,2,5,25]",
			"DIAGONAL_MULTIPLIER := 1.0",
			"VERTICAL_SURCHARGE := 0"]:
		check(cost_src.contains(token),
			"cost token exists " + token)
	check(Costs.DEFAULT_COSTS == [1, 2, 5, 25],
		"cost anchor 1/2/5/25")
	check(Owner.DIAGONAL_RATIO_NUM == 1
		and Owner.DIAGONAL_RATIO_DEN == 1,
		"diagonal ratio 1/1 exact")

	# Single-step exactness and refusals.
	check(int(Owner.exact_step_cost("orthogonal", 2)["num"])
		== 2, "orthogonal step 2")
	check(int(Owner.exact_step_cost("diagonal", 2)["num"])
		== 2, "diagonal step 2 x 1/1")
	check(int(Owner.exact_step_cost(
		"footprint_sampled", 5)["num"]) == 5,
		"footprint centre step 5")
	check(not bool(Owner.exact_step_cost(
		"diagonal", 2, 3, 2)["ok"]),
		"diagonal ratio 3/2 refused")
	check(not bool(Owner.exact_step_cost(
		"diagonal", 2, 1414, 1000)["ok"]),
		"diagonal sqrt2 approximation refused")
	check(not bool(Owner.exact_step_cost("bogus", 2)["ok"]),
		"unknown step class refused")
	check(not bool(Owner.exact_step_cost(
		"orthogonal", 0)["ok"]),
		"non-positive entered cost refused")

	# Long routes: error bound identically zero, diagonal
	# route neither under- nor over-costed at length.
	for n in [10, 100, 1000, 10000]:
		var d := _route("diagonal", 2, n)
		var o := _route("orthogonal", 2, n)
		check(bool(d["ok"]) and int(d["num"]) == 2 * n,
			"diagonal route exact at n=" + str(n))
		check(int(d["num"]) == int(o["num"]),
			"diagonal equals orthogonal at n=" + str(n))
		check(int(d["error_bound"]) == 0,
			"error bound 0 at n=" + str(n))
		check(Owner.accumulated_error_bound(n) == 0,
			"bound(n)=0 at n=" + str(n))
	check(Owner.accumulated_error_bound(-1) == -1,
		"negative length refused")

	# Competing long routes, pairs outside and inside
	# the bound: ordering matches exact ordering beyond
	# the bound; equal exact costs are tie-or-either.
	var long_diag := _route("diagonal", 2, 10000)
	var long_orth := _route("orthogonal", 2, 9999)
	check(Owner.compare_routes(int(long_orth["num"]),
		int(long_diag["num"])) == "a_cheaper",
		"outside bound: 9999 orth beats 10000 diag")
	check(Owner.compare_routes(int(long_diag["num"]),
		int(long_orth["num"])) == "b_cheaper",
		"outside bound reversed order")
	var tie_a := _route("diagonal", 2, 5000)
	var tie_b := _route("orthogonal", 2, 5000)
	check(Owner.compare_routes(int(tie_a["num"]),
		int(tie_b["num"])) == "tie_or_either",
		"inside bound: equal exact costs tie-or-either")
	# Mixed route: diagonal steps add no fraction.
	var mixed: Array = []
	for i in 3333:
		mixed.append(["diagonal", 2])
		mixed.append(["orthogonal", 2])
		mixed.append(["footprint_sampled", 2])
	var m := Owner.route_cost(mixed)
	check(bool(m["ok"]) and int(m["num"]) == 19998
		and int(m["diagonal_steps"]) == 3333,
		"mixed 9999-step route exact 19998")
	check(not bool(Owner.route_cost(
		[["diagonal", 2], ["bogus", 2]])["ok"]),
		"route with unknown class refused")

	# Goal adjacency / ranged thresholds: exact integer
	# comparison, asserted below/at/above threshold.
	check(Owner.tile_distance(3, 3) == 3,
		"diagonal adjacency distance 3")
	check(Owner.tile_distance(3, 1) == 3,
		"Chebyshev distance 3")
	check(Owner.tile_distance(0, 0) == 0, "self distance 0")
	for d in [9, 10, 11]:
		var want := "within" if d <= 10 else "beyond"
		check(Owner.threshold_verdict(d, 10,
			"exact_integer") == want,
			"threshold verdict at distance " + str(d))
	check(Owner.threshold_verdict(10, 10,
		"pre_rounded") == "refused-pre-rounded-or-fractional",
		"pre-rounded threshold input refused")
	check(Owner.threshold_verdict(10, 10,
		"fractional") == "refused-pre-rounded-or-fractional",
		"fractional threshold input refused")
	check(Owner.threshold_verdict(10, 10,
		"displayed") == "refused-pre-rounded-or-fractional",
		"displayed threshold input refused")

	# Staged live leg: traffic costs save/load verbatim,
	# route cost over loaded tiles unchanged.
	var w = SimWorld.new({"embark_blocks_x": 1,
		"embark_blocks_y": 1})
	var z: int = w.surface_z
	w.paint_traffic(10, 10, z, "restricted")
	w.paint_traffic(11, 11, z, "high")
	var w2 = SimWorld.deserialize(w.serialize())
	check(w2 != null, "deserialize")
	if w2 != null:
		var steps: Array = [
			["orthogonal",
				w2.traffic_cost[w2.idx(10, 10, z)]],
			["diagonal",
				w2.traffic_cost[w2.idx(11, 11, z)]]]
		var r := Owner.route_cost(steps)
		check(bool(r["ok"]) and int(r["num"]) == 26,
			"loaded route exact 25+1 diagonal x1/1")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VERIFY-36.17-measurement\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_8_GATE PASS PARTIAL ",
			"VERIFY-36.17-measurement")
	else:
		print("PROMPT_2_8_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
