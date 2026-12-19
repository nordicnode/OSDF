extends SceneTree

## Prompt 2.7 gate: PATH_COST / temperature measurement
## layer. Self-test plus staged in-memory boundary legs,
## PARTIAL naming VERIFY-36.16-measurement. No fixture
## files written; no player save touched.

const Owner := preload(
	"res://scripts/path_cost_temperature_measurement.gd")
const Host := preload(
	"res://scripts/path_cost_temperature.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"], " impossible=",
		v["impossible"], " quantities=", v["quantities"],
		" forms=", v["forms"])
	var c: Dictionary = Owner.census()
	check(c["template"] == "70.28", "template cite 70.28")
	check(c["host_cite"] == "2.2", "host cite 2.2")
	check(c["diagonal_cite"] == "2.4", "diagonal cite 2.4")
	check(c["registers_cite"] == "140.16/444.13",
		"registers cite")
	check(int(v["impossible"]) == 8,
		"8 impossible printed (6 displayed path-cost, " \
		+ "2 diagonal/vertical config)")

	# Code-token diffs against Prompt 2.2 owner.
	var host_src := FileAccess.get_file_as_string(
		"res://scripts/path_cost_temperature.gd")
	for token in ["DEFAULT_COSTS: Array[int] = [1,2,5,25]",
			"DIAGONAL_MULTIPLIER := 1.0",
			"VERTICAL_SURCHARGE := 0",
			"FREEZE_BELOW := 10000",
			"BOIL_AT_OR_ABOVE := 10180",
			"MAGMA := 12000"]:
		check(host_src.contains(token),
			"host token exists " + token)
	check(Host.DEFAULT_COSTS == [1, 2, 5, 25],
		"host costs anchor")
	check(Owner.TEMP_ZERO_CELSIUS_U == Host.FREEZE_BELOW,
		"celsius zero aligns freeze edge")

	var costs: Array = Host.DEFAULT_COSTS
	# Step classes and diagonal/orthogonal consistency.
	check(Owner.step_cost("high", costs) == 1, "high 1")
	check(Owner.step_cost("normal", costs) == 2, "normal 2")
	check(Owner.step_cost("low", costs) == 5, "low 5")
	check(Owner.step_cost("restricted", costs) == 25,
		"restricted 25")
	check(Owner.step_cost("normal", costs, true) == 2,
		"diagonal x1/1")
	check(Owner.step_cost("normal", costs, false, true) == 2,
		"vertical +0")
	check(Owner.step_cost("normal", costs, true, false,
		3, 2) == -1, "diagonal x3/2 refused")
	check(Owner.step_cost("bogus", costs) == -1,
		"unknown step class refused")
	# Route choice: diagonal shortcut equals orthogonal
	# sum in stored units; restricted detour avoided.
	check(Owner.route_cost(["normal", "normal"], costs,
		[true, true]) == 4, "diagonal route sum 4")
	check(Owner.route_cost(["normal", "normal"], costs)
		== 4, "orthogonal route sum 4")
	check(Owner.route_cost(["restricted"], costs) \
		> Owner.route_cost(
			["normal", "normal", "normal"], costs),
		"restricted avoided vs 3 normal")
	check(Owner.route_cost(["bogus"], costs) == -1,
		"route with unknown class refused")

	# Temperature boundaries, stored form only.
	check(Owner.threshold_verdict(9999, 10000, "stored")
		== "not-crossed", "9999 below melt")
	check(Owner.threshold_verdict(10000, 10000, "stored")
		== "crossed", "10000 at melt")
	check(Owner.threshold_verdict(10179, 10180, "stored")
		== "not-crossed", "10179 below boil")
	check(Owner.threshold_verdict(10180, 10180, "stored")
		== "crossed", "10180 at boil")
	check(Owner.threshold_verdict(12000, 12000, "stored")
		== "crossed", "magma threshold")
	# Wrong-scale hazard: Celsius 0 applied to stored.
	check(Owner.threshold_verdict(9999, 0, "celsius")
		== "refused-wrong-scale-form",
		"celsius threshold refused")
	check(Owner.threshold_verdict(10000, 32, "fahrenheit")
		== "refused-wrong-scale-form",
		"fahrenheit threshold refused")
	check(Owner.threshold_verdict(10000, 0, "displayed")
		== "refused-wrong-scale-form",
		"displayed threshold refused")

	# Exact conversions and display rounding bound.
	var r: Dictionary = Owner.celsius_rational(10000)
	check(int(r["num"]) == 0 and int(r["den"]) == 9,
		"10000 U = 0 C exact")
	r = Owner.celsius_rational(10180)
	check(int(r["num"]) == 900 and int(r["den"]) == 9,
		"10180 U = 100 C exact rational")
	check(Owner.fahrenheit_exact(10000) == 32,
		"10000 U = 32 F exact")
	check(Owner.fahrenheit_exact(9968) == 0,
		"9968 U = 0 F exact")
	# Display tenths never cross the melt threshold.
	check(Owner.display_celsius_tenths(9999) < 0,
		"9999 displays below zero")
	check(Owner.display_celsius_tenths(10000) == 0,
		"10000 displays zero")
	check(Owner.display_celsius_tenths(10001) > 0,
		"10001 displays above zero")
	for u in range(9900, 10201):
		var d := Owner.display_celsius_tenths(u)
		check((u < 10000 and d < 0) \
			or (u == 10000 and d == 0) \
			or (u > 10000 and d > 0),
			"display sign preserved at " + str(u))
	# Stored-back refusal: no ratchet cycle exists.
	check(Owner.store_converted_back(0.0, "celsius")
		== "refused-stored-back-with-loss",
		"celsius stored back refused")
	check(Owner.store_converted_back(32.0, "fahrenheit")
		== "refused-stored-back-with-loss",
		"fahrenheit stored back refused")

	# Staged live legs: traffic + temperature save/load
	# verbatim in stored units, no conversion on reload.
	var w = SimWorld.new({"embark_blocks_x": 1,
		"embark_blocks_y": 1})
	var z: int = w.surface_z
	w.paint_traffic(10, 10, z, "restricted")
	w.paint_traffic(11, 10, z, "high")
	w.set_temperature(10, 10, z, 9999)
	w.set_temperature(11, 10, z, 10180)
	var w2 = SimWorld.deserialize(w.serialize())
	check(w2 != null, "deserialize")
	if w2 != null:
		check(w2.traffic_cost[w2.idx(10, 10, z)] == 25,
			"restricted cost verbatim after load")
		check(w2.traffic_cost[w2.idx(11, 10, z)] == 1,
			"high cost verbatim after load")
		check(w2.temperature[w2.idx(10, 10, z)] == 9999,
			"9999 U verbatim, still below melt")
		check(w2.temperature[w2.idx(11, 10, z)] == 10180,
			"10180 U verbatim, still at boil")
		check(Owner.threshold_verdict(
			w2.temperature[w2.idx(10, 10, z)],
			10000, "stored") == "not-crossed",
			"verdict unchanged after reload")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VERIFY-36.16-measurement\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_7_GATE PASS PARTIAL ",
			"VERIFY-36.16-measurement")
	else:
		print("PROMPT_2_7_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
