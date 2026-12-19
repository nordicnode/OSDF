extends SceneTree

## Prompt 1.2 gate: RNG conversion measurement. PASS PARTIAL naming
## VERIFY-36.15-measurement and Prompt 70.28 (template not landed).

const Owner := preload("res://scripts/rng_conversion_measurement.gd")
const Identity := preload("res://scripts/rng_generator_identity.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	# Census completeness: 5 forms x 6 situations, full tuple, labels.
	var rows: Array = Owner.census()
	check(rows.size() == 30, "census 5x6=30 rows")
	var tuple_keys := ["quantity", "internal_unit", "precision", "display_unit",
		"conversion_factor", "rounding_point", "rounding_direction",
		"remainder_owner", "accumulation_error_bound", "consumer_reading",
		"verify_row", "bits_consumed", "rejected_draw_consumes_state",
		"granularity", "endpoint_low_reachable", "endpoint_high_reachable",
		"mapping", "smallest_nonzero_probability", "label"]
	var impossible := 0
	for r in rows:
		for key in tuple_keys:
			check(r.has(key), "tuple key %s" % key)
		check(r["verify_row"] == "VERIFY-36.15-measurement", "verify row named")
		check(r["template_owner"] == "Prompt 70.28", "template owner cited")
		if r["impossible"]:
			impossible += 1
			check(str(r["note"]) != "", "impossible row explained, not omitted")
	check(impossible == 6, "impossible combos printed (float 3 + percent 3)")

	# Exact counts conserve the word space for every bounded form.
	for form in ["bounded_trandom", "loadtrandom_modulo", "basic_random"]:
		for max_val in [2, 3, 7, 10, 100, 256, 997, 1000]:
			var total := 0
			for k in max_val:
				var c: int = Owner.outcome_count(form, max_val, k)
				check(c >= 0, "count lawful %s/%d/%d" % [form, max_val, k])
				total += c
			check(total == Owner.outcome_space(form),
				"counts conserve space %s max=%d" % [form, max_val])
	# Percent counts conserve too; unlawful inputs are defects, not 0.
	var ptotal := 0
	for k in 100:
		ptotal += Owner.outcome_count("percent", 100, k)
	check(ptotal == Owner.WORD_SPACE, "percent counts conserve")
	check(Owner.outcome_count("bounded_trandom", 0, 0) == -1, "max 0 defect")
	check(Owner.outcome_count("bounded_trandom", 10, 10) == -1, "k out of range defect")

	# Endpoint reachability / compression, exact.
	check(Owner.max_reachable("bounded_trandom", 100) == 99, "bounded 100 top reachable")
	check(Owner.max_reachable("bounded_trandom", 2147483647) == 1073741823,
		"largest bound compresses to 1073741823, printed")
	check(Owner.outcome_count("bounded_trandom", 2147483647, 2147483646) == 0,
		"compressed-away outcome count exactly 0")
	check(Owner.max_reachable("loadtrandom_modulo", 1000) == 999, "modulo top reachable")
	check(Owner.max_reachable("percent", 100) == 99, "percent top 99")

	# Bias bounds: exact, small at game bounds, grows near domain top.
	for max_val in [3, 7, 100, 256]:
		var bias: float = Owner.max_relative_bias("bounded_trandom", max_val)
		print("bounded max=", max_val, " max_relative_bias=", bias)
		check(bias >= 0.0 and bias < 0.001, "bounded bias bound max=%d" % max_val)
	check(Owner.max_relative_bias("loadtrandom_modulo", 256) == 0.0,
		"power-of-two modulo bias exactly 0")
	check(Owner.max_relative_bias("bounded_trandom", 2147483647) > 0.4,
		"domain-top bias large and admitted, not averaged away")
	check(Owner.max_relative_bias("percent", 100) < 0.001, "percent bias bound")

	# Float granularity/endpoints/tiny probability ruling.
	check(Owner.effective_float_probability(0.0) == 0.0, "p=0 stays 0")
	check(absf(Owner.effective_float_probability(Owner.FLOAT_STEP * 0.5) - Owner.FLOAT_STEP) < 1e-12,
		"below one step becomes exactly one step, printed")
	check(absf(Owner.effective_float_probability(Owner.FLOAT_STEP) - Owner.FLOAT_STEP) < 1e-12,
		"exactly one step stays one step")
	check(absf(Owner.effective_float_probability(Owner.FLOAT_STEP * 1.5) - Owner.FLOAT_STEP * 2.0) < 1e-12,
		"one-and-half steps ceil to two")
	check(Owner.effective_float_probability(1.0) == 1.0, "p=1 certain via comparison")
	check(Owner.is_representable_float(0.0), "0 representable")
	check(Owner.is_representable_float(1.0 - Owner.FLOAT_STEP), "top step representable")
	check(not Owner.is_representable_float(1.0), "1.0 unreachable, defect if seen")
	check(not Owner.is_representable_float(Owner.FLOAT_STEP * 0.5),
		"value between steps is a defect")

	# Live draws: granularity, range, residue frequencies, endpoints.
	var o = Identity.new(1337)
	var counts: Array[int] = []
	counts.resize(7)
	var n := 210000
	for i in n:
		counts[o.bounded(7)] += 1
	var expected := float(n) / 7.0
	var chi2 := 0.0
	for c in counts:
		chi2 += pow(float(c) - expected, 2.0) / expected
	print("bound 7 chi2=", snappedf(chi2, 0.01), " counts=", counts)
	check(chi2 < 30.0, "residue frequencies within bias+noise bound")
	var f = Identity.new(7)
	for i in 20000:
		var v: float = f.float_draw()
		check(Owner.is_representable_float(v), "live float on step grid")
		if fails > 5:
			break

	# Save/restore mid-sequence: converted sequence continues identical
	# across mixed forms (conversion consumes at draw time only).
	var a = Identity.new(2026)
	for i in 50:
		a.bounded(100)
		a.float_draw()
	var saved: Dictionary = a.serialise()
	var b = Identity.restore_checked(saved)
	check(b != null, "restore ok")
	for i in 500:
		check(a.bounded(997) == b.bounded(997), "bounded continuation identical")
		check(a.float_draw() == b.float_draw(), "float continuation identical")
		if fails > 5:
			break

	print("verify_prompt_1_2_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " VERIFY-36.15-measurement open, 70.28 pending")
	quit(1 if fails > 0 else 0)
