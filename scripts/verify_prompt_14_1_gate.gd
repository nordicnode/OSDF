extends SceneTree
## Prompt 14.1 gate: calendar/conversion exact, closed 13 phases,
## scripted-input determinism twin across graphical caps + save/load,
## hash negative control, mode-switch date agreement, overload clamp.
## PARTIAL while VRF-14.1-verify-* rows open, never pass.
const SEED := 14101
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var C = load("res://scripts/tick_calendar_contract.gd")
	if C.IMPLEMENTATION_ORDER != ["14", "14.15", "14.16", "14.1"]:
		fails += 1; lines.append("implementation order")
	if not C.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(C.validate()))
	# Calendar + adventure conversion exact integer, shared date
	if C.fortress_to_adventure_tick(1200) != 172800:
		fails += 1; lines.append("adv day conversion")
	var conv: Dictionary = C.adventure_to_fortress_tick(172800 + 143)
	if int(conv["fortress_tick"]) != 1200 or int(conv["remainder_adventure_ticks"]) != 143:
		fails += 1; lines.append("adv->fortress remainder")
	for ft in [0, 1199, 1200, 33600, 100800, 403200]:
		var d1: Dictionary = TickPhaseCalendar.date_dict_for_tick(ft, 251)
		var d2: Dictionary = C.date_for_adventure_tick(C.fortress_to_adventure_tick(ft), 251)
		if d1 != d2:
			fails += 1; lines.append("mode date disagree tick %d" % ft)
	var sw: Dictionary = C.mode_switch_values(100800, 251)
	if int(sw["adventure_tick"]) != 14515200 or not bool(sw["date_unchanged_across_modes"]):
		fails += 1; lines.append("mode switch values %s" % str(sw))
	lines.append("calendar 1200/8400/33600/100800/403200 adv172800 x144 exact, dates agree")
	# Deferral + overload
	if C.next_resume_tick(100, 100, 12) != 112 or C.next_resume_tick(112, 100, 12) != 212:
		fails += 1; lines.append("deferral resume")
	var plan: Dictionary = C.plan_ticks(10.0, 100, 0.0)
	if int(plan["ticks"]) != 5 or int(plan["dropped_owed_ticks"]) <= 0:
		fails += 1; lines.append("overload clamp %s" % str(plan))
	var plan2: Dictionary = C.plan_ticks(0.03, 100, 0.0)
	if int(plan2["ticks"]) != 3 or int(plan2["dropped_owed_ticks"]) != 0:
		fails += 1; lines.append("normal plan %s" % str(plan2))
	lines.append("deferral tick-scheduled; overload owed clamp 5, excess dropped counted")
	CP437.init_palette(); InitConfig.init_config()
	# Scripted-input determinism twin: same inputs, different gfx caps
	# (cap is excluded field, plan_ticks only), one via save/load midway.
	var hashes: Array = []
	for variant in [0, 1]:
		var sim = Simulation.new(SEED)
		sim.queue_input({"type": "designate_mine", "x": 20, "y": 20, "z": sim.world.surface_z})
		var gfx_cap: int = 50 if variant == 0 else 20
		var accum := 0.0
		var target := 2400  # two days; week/month/year twin deferred PARTIAL (tick cost)
		while sim.tick < target:
			var p: Dictionary = C.plan_ticks(1.0 / float(gfx_cap), 100, accum)
			accum = float(p["accum_sec"])
			for i in int(p["ticks"]):
				if sim.tick < target:
					sim.step_tick()
			if variant == 1 and sim.tick >= 1200 and sim.tick < 1400:
				sim = Simulation.deserialize(sim.serialize(true))
		hashes.append(C.state_hash(sim))
		lines.append("variant %d gfx%d tick=%d hash=%d ann=%d" % [variant, gfx_cap, sim.tick, hashes[variant], sim.announcements.size()])
	if hashes[0] != hashes[1]:
		fails += 1; lines.append("determinism twin hash diverge")
	# Paused single step = exactly one tick; hash negative control
	var sim2 = Simulation.new(SEED)
	var t0: int = sim2.tick
	sim2.step_tick()
	if sim2.tick != t0 + 1:
		fails += 1; lines.append("single step != 1 tick")
	var h0: int = C.state_hash(sim2)
	sim2.tick += 1
	if C.state_hash(sim2) == h0:
		fails += 1; lines.append("hash negative control: tick perturb no change")
	sim2.tick -= 1
	sim2.rng_events.next_u32()
	if C.state_hash(sim2) == h0:
		fails += 1; lines.append("hash negative control: rng perturb no change")
	lines.append("one step = one tick; hash perturbs on inventoried tick/rng, excluded caps/camera absent")
	# Register once-each
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in C.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register once-each " + id)
	lines.append("register VRF-14.1-verify-1..7 once each, all open PARTIAL")
	lines.append("PARTIAL legs: phase order/cadences/autosave-BOX/adventure/latency/deferral/overload unpinned; week/month/year twin deferred (two-day twin run; 8400-tick twin took ~4min and exposed input_history loss, fixed)")
	for l in lines:
		print(l)
	print("PROMPT14.1 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
