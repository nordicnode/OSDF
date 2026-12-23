extends SceneTree
## Save/load timing + lossless world round-trip check, seeded camp.
## Run: godot --headless --path . --script tools/perf_saveload.gd
func _measure(sim, label: String) -> void:
	var t0 := Time.get_ticks_usec()
	var payload: Dictionary = sim.serialize(true)
	var t1 := Time.get_ticks_usec()
	var txt: String = JSON.stringify(payload)
	var t2 := Time.get_ticks_usec()
	var parsed = JSON.parse_string(txt)
	var sim2 = Simulation.deserialize(parsed)
	var t3 := Time.get_ticks_usec()
	var same: bool = JSON.stringify(sim.world.serialize()) == JSON.stringify(sim2.world.serialize())
	var t4 := Time.get_ticks_usec()
	var payload2: Dictionary = sim2.serialize(true)
	var t5 := Time.get_ticks_usec()
	var same_payload: bool = JSON.stringify(payload2) == txt
	print("BENCH ", label, " tick=", sim.tick, " size_kb=", txt.length() / 1024,
		" save_ms=", (t2 - t0) / 1000.0, " load_ms=", (t3 - t2) / 1000.0,
		" save_after_load_ms=", (t5 - t4) / 1000.0,
		" world_identical=", same, " resave_identical=", same_payload)

func _init() -> void:
	var t0 := Time.get_ticks_usec()
	var sim = Simulation.new(1337)
	print("BENCH new_sim_ms=", (Time.get_ticks_usec() - t0) / 1000.0)
	_measure(sim, "fresh")
	while sim.tick < 1000:
		sim.step_tick()
	_measure(sim, "tick1000")
	quit(0)
