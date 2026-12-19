extends SceneTree
## Prompt 14.20 gate: inventory/exclusions complete, negative controls
## (rng/deferral-order/id-counter move hash; retained logs/caps/camera do
## not), 4 cap combos early-leg twin with save/load, fixture-copy isolation.
## Full-year leg PARTIAL-until 32.3; PARTIAL while VRF row open, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var G = load("res://scripts/determinism_gate.gd")
	if not G.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(G.validate()))
	var rec: Dictionary = G.gate_record()
	lines.append("record seed=%d span=%d combos=%d inventory=%d excluded=%d" % [
		G.SEED, G.SPAN_TICKS, G.CAP_COMBOS.size(), G.HASH_INVENTORY.size(), G.HASH_EXCLUDED.size()])
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(G.SEED)
	for i in 240:
		sim.step_tick()
	var deferral := {"entries": [
		{"work_id": 1, "class": "routine", "enqueue_tick": 10, "progress": 3},
		{"work_id": 2, "class": "pathing", "enqueue_tick": 12, "progress": 0}],
		"counters": {"executed": 5}}
	var h0: int = G.world_hash(sim, deferral)
	# Negative controls on fixture copies only (deserialize of serialize)
	var copy1 = Simulation.deserialize(sim.serialize(true))
	copy1.rng_events.next_u32()
	if G.world_hash(copy1, deferral) == h0:
		fails += 1; lines.append("rng perturb no hash change")
	var swapped := deferral.duplicate(true)
	swapped["entries"] = [deferral["entries"][1], deferral["entries"][0]]
	if G.world_hash(sim, swapped) == h0:
		fails += 1; lines.append("deferral order perturb no hash change")
	var copy2 = Simulation.deserialize(sim.serialize(true))
	copy2.next_job_id += 1
	if G.world_hash(copy2, deferral) == h0:
		fails += 1; lines.append("id counter perturb no hash change")
	var copy3 = Simulation.deserialize(sim.serialize(true))
	copy3.announcements.append({"text": "retained control", "tick": 1})
	copy3.reports.append({"id": 9999, "text": "retained control"})
	copy3.time_controls_state = {"gfx_cap": 20, "fps_cap": 50}
	if G.world_hash(copy3, deferral) != h0:
		fails += 1; lines.append("retained-log/cap exclusion leaked into hash")
	if G.world_hash(sim, deferral) != h0:
		fails += 1; lines.append("fixture perturbation leaked into original")
	lines.append("controls: rng/deferral-order/id-counter move hash; retained logs+caps do not; original untouched")
	# Early leg (NOT sufficient): 4 cap combos, 2400 ticks, save/load midway.
	# Caps are excluded presentation; tick stepping identical by construction.
	var hashes: Array = []
	for combo in G.CAP_COMBOS:
		var s = Simulation.new(G.SEED)
		s.time_controls_state = {"gfx_cap": combo["gfx_cap"], "fps_cap": combo["fps_cap"]}
		for i in 1200:
			s.step_tick()
		s = Simulation.deserialize(s.serialize(true))
		s.time_controls_state = {"gfx_cap": combo["gfx_cap"], "fps_cap": combo["fps_cap"]}
		for i in 1200:
			s.step_tick()
		hashes.append(G.world_hash(s, deferral))
		lines.append("combo gfx%d fps%d tick=%d hash=%d" % [combo["gfx_cap"], combo["fps_cap"], s.tick, hashes[-1]])
	for h in hashes:
		if h != hashes[0]:
			fails += 1; lines.append("cap combo hash diverge")
	lines.append("early leg 2400 ticks x4 combos identical (labelled NOT sufficient for full year)")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in G.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register once-each " + id)
	lines.append("PARTIAL-until 32.3: full-year 403200x4 run; deferral live producer wiring (14.6 consumers); VRF-14.20-hash-inventory open (deadline before 14.5 missed, carried)")
	for l in lines:
		print(l)
	print("PROMPT14.20 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
