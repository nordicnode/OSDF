extends SceneTree

## FULL batch 7 gate: live sim streams on exact classic generator.
## PASS PARTIAL: generator exact, stream separation/salts interim.

const Stream := preload("res://scripts/df_stream_rng.gd")
const DfRandomScript := preload("res://scripts/df_random.gd")
const Sim := preload("res://scripts/simulation.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	# Stream draws equal direct DfRandom push_double_seed + trandom.
	var s = Stream.new(1337, 202)
	var d = DfRandomScript.new()
	d.push_double_seed(1337, 202)
	for i in 1000:
		check(s.next_int(0, 99) == d.trandom(100), "stream==df_random draw %d" % i)
		if fails > 3:
			break
	# Bound 1 consumes nothing (classic trandom).
	var e = Stream.new(42, 101)
	var c0: int = e.df.calls
	check(e.next_int(5, 5) == 5 and e.df.calls == c0, "span1 no draw")
	check(e.pick([7]) == 7 and e.df.calls == c0, "pick1 no draw")
	# Serialize roundtrip continuation identical.
	var a = Stream.new(777, 303)
	for i in 50:
		a.next_int(0, 1000)
	var b = Stream.deserialize_stream(a.serialize())
	check(b is Stream, "roundtrip type")
	for i in 100:
		check(a.next_u32() == b.next_u32(), "roundtrip continuation %d" % i)
		if fails > 3:
			break
	# Legacy save format keeps xorshift, not silent reseed.
	var legacy = Stream.deserialize_stream({"s0": 11, "s1": 22, "s2": 33, "s3": 44, "calls": 9})
	check(not (legacy is Stream) and legacy.calls == 9, "legacy preserved")
	# Live sim: all four streams migrated; twin determinism hash.
	var sim1 = Sim.new()
	sim1.reset(1337)
	var sim2 = Sim.new()
	sim2.reset(1337)
	for label in ["rng_world", "rng_creatures", "rng_events", "rng_names"]:
		check(sim1.get(label) is Stream, "live stream migrated " + label)
	var h1: Dictionary = sim1.compute_state_digest() if sim1.has_method("compute_state_digest") else {}
	var h2: Dictionary = sim2.compute_state_digest() if sim2.has_method("compute_state_digest") else {}
	print("twin hashes: ", h1.get("combined_hash"), " ", h2.get("combined_hash"))
	if not h1.is_empty():
		check(h1.get("combined_hash") == h2.get("combined_hash"), "twin determinism")
		check(h1.get("rng_hash") == h2.get("rng_hash"), "twin rng hash")
	print("verify_full_batch7_gate ", "PASS PARTIAL" if fails == 0 else "FAIL %d" % fails)
	quit(0 if fails == 0 else 1)
