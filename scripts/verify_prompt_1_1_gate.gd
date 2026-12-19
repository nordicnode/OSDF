extends SceneTree

## Prompt 1.1 gate: RNG generator identity. PASS PARTIAL: exact classic
## generator mechanics self-tested; float rule interim; VRF rows open.

const Owner := preload("res://scripts/rng_generator_identity.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	var table: Dictionary = Owner.algorithm_table()
	check(table["state_words"] == 624 and table["period"] == "2^19937-1", "printed algorithm/state/period")
	check(table["bound_domain"] == [1, 2147483647], "bound domain printed")

	# Uniformity fixture: 250k draws x bounds 3,5,7,10 = 1M bounded draws.
	for bound in [3, 5, 7, 10]:
		var o = Owner.new(1337 + bound)
		var counts: Array[int] = []
		counts.resize(bound)
		var n := 250000
		for i in n:
			counts[o.bounded(bound)] += 1
		var expected := float(n) / float(bound)
		var chi2 := 0.0
		for c in counts:
			chi2 += pow(float(c) - expected, 2.0) / expected
		print("bound ", bound, " chi2=", snappedf(chi2, 0.01), " counts=", counts)
		check(chi2 < 3.0 * float(bound - 1) + 10.0, "chi-square bound %d" % bound)

	# Bound edges: 1 consumes nothing; 0/negative/over-domain defect, no draw.
	var e = Owner.new(42)
	var calls0: int = e.rng.calls
	check(e.bounded(1) == 0 and e.rng.calls == calls0, "bound 1 zero draws")
	check(e.bounded(0) == -1 and e.rng.calls == calls0, "bound 0 defect no silent 0")
	check(e.bounded(-5) == -1 and e.caller_defects.size() == 2, "negative bound defect recorded")
	check(e.bounded(2147483648) == -1, "over-domain bound defect")
	var big: int = e.bounded(2147483647)
	check(big >= 0 and big <= 1073741823, "largest bound classic compressed range")

	# Float rule: [0,1), granularity 2^-24.
	var f = Owner.new(7)
	for i in 10000:
		var v: float = f.float_draw()
		check(v >= 0.0 and v < 1.0, "float range")
		check(absf(v * 16777216.0 - roundf(v * 16777216.0)) < 0.001, "float granularity")
		if fails > 5:
			break

	# Serialise mid-sequence (mid-phase cursor), restore, twin identical.
	var a = Owner.new(2026)
	a.tick = 500
	a.phase_index = 3
	for i in 100:
		a.bounded(1000)
	var saved: Dictionary = a.serialise()
	check(saved["version"] == 1 and saved["phase_index"] == 3, "serialised form + phase cursor")
	var b = Owner.restore_checked(saved)
	check(b != null, "restore ok")
	for i in 1000:
		check(a.bounded(997) == b.bounded(997), "continuation bit-identical")
		if fails > 5:
			break

	# Fail-closed: corrupt field, degenerate, truncated, wrong version.
	var corrupt: Dictionary = saved.duplicate(true)
	corrupt["buffers"][0][0] = -1
	check(Owner.restore_checked(corrupt) == null, "corrupt word refused")
	var degen: Dictionary = saved.duplicate(true)
	for i in 624:
		degen["buffers"][1][i] = 0
	check(Owner.validate_serialised(degen) == "degenerate_all_zero_state", "all-zero refused")
	var trunc: Dictionary = saved.duplicate(true)
	trunc["buffers"][0] = [1, 2, 3]
	check(Owner.restore_checked(trunc) == null, "truncated refused")
	var wrongv: Dictionary = saved.duplicate(true)
	wrongv["version"] = 99
	check(Owner.restore_checked(wrongv) == null, "wrong version refused")

	# Stream cap: overflow clamps, never wraps to stream 1.
	var s = Owner.new(1)
	for i in 15:
		s.rng.push_uniform_seed(i)
	check(s.rng.cur_buffer == 9 and s.rng.overloads > 0, "buffer cap clamp + overload counted")

	# Paused UI stream never advances simulation position.
	var sim = Owner.new(99)
	var ui = Owner.new(12345)
	var sim_calls: int = sim.rng.calls
	for i in 100:
		ui.bounded(10)
	check(sim.rng.calls == sim_calls, "UI draws do not advance sim stream")

	print("verify_prompt_1_1_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
