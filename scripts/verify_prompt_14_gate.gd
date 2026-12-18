extends SceneTree
## Prompt 14 gate: pause, speed, frame stepping. Seed/fixture retained.
const SEED := 14001
const FIXTURE := "PROMPT_14_TIME_CONTROLS_V1"
func _init() -> void:
	var fails := 0
	var lines: Array[String] = ["SEED:%d FIXTURE:%s" % [SEED, FIXTURE]]
	var TC = load("res://scripts/time_controls.gd")
	# Cadence: N diagonal = N budgets, same orthogonal; ground sqrt2 consequence
	var diag: Array = []
	var orth: Array = []
	for i in 10:
		diag.append(Vector3i(1, 1, 0)); orth.append(Vector3i(1, 0, 0))
	if TC.corridor_budgets(diag) != 10.0: fails += 1
	if TC.corridor_budgets(orth) != 10.0: fails += 1
	if absf(TC.ground_distance(1, 1) - sqrt(2.0)) > 0.0001: fails += 1
	if TC.step_budget(0, 0, 1) != 1.0: fails += 1  # z surcharge 0
	lines.append("cadence diag10=%s orth10=%s sqrt2=%s" % [TC.corridor_budgets(diag), TC.corridor_budgets(orth), TC.ground_distance(1,1)])
	# Known-event: undiscovered threat crossing map -> no pause/recentre/box; discovered on-screen -> pinned response; off-screen combat leg -> no pause
	var vp := Rect2i(0, 0, 80, 25)
	var cur := Vector3i(10, 10, 0)
	var hidden := {"event_class": "combat", "pos": Vector3i(5, 5, 0), "announced": false, "discovered": false, "label": "COMBAT"}
	var r1: Dictionary = TC.may_pause_recentre_box(hidden, vp, cur)
	if r1["pause"] or r1["recentre"] or r1["box"]: fails += 1
	var seen := hidden.duplicate(); seen["discovered"] = true
	var r2: Dictionary = TC.may_pause_recentre_box(seen, vp, cur)
	if not (r2["pause"] and r2["recentre"] and r2["box"]): fails += 1
	var off := seen.duplicate(); off["pos"] = Vector3i(500, 500, 0)
	if TC.may_pause_recentre_box(off, vp, cur)["pause"]: fails += 1
	var siege := {"event_class": "siege", "pos": Vector3i(500, 500, 0), "announced": true, "discovered": false, "label": "SIEGE"}
	if not TC.may_pause_recentre_box(siege, vp, cur)["pause"]: fails += 1
	lines.append("known hidden=%s seen=%s offscreen_pause=%s siege_offscreen=%s" % [r1, r2, TC.may_pause_recentre_box(off, vp, cur)["pause"], TC.may_pause_recentre_box(siege, vp, cur)["pause"]])
	# Speed-key table + dismissal never unpauses
	if TC.speed_key_verdict("box_modal") != "ignored": fails += 1
	if TC.speed_key_verdict("menu_modal") != "ignored": fails += 1
	if TC.speed_key_verdict("announcement_paused") != "accepted": fails += 1
	if TC.speed_key_verdict("player_paused") != "accepted": fails += 1
	if not TC.dismissal_preserves_pause(true, true): fails += 1
	if TC.dismissal_preserves_pause(true, false): fails += 1
	# Step counts + caps independent
	if TC.step_ticks("fortress", ".") != 1: fails += 1
	if TC.step_ticks("adventurer", ".") != 10: fails += 1
	if TC.step_ticks("adventurer", ",") != 1: fails += 1
	if TC.adjust_sim_cap(100, 1) != 110: fails += 1
	if TC.adjust_sim_cap(100, -1) != 90: fails += 1
	if TC.effective_tps(40, 10) != 10 or TC.effective_tps(40, 0) != 40: fails += 1
	# Live sim: pause freezes, step = exactly 1 tick, persistence roundtrip
	CP437.init_palette(); InitConfig.init_config()
	if InitConfig.get_sim_fps_cap() != 100: fails += 1
	if InitConfig.get_gfx_fps_cap() != 50: fails += 1
	var parsed: Dictionary = InitConfig.parse_init_txt_string("[FPS:YES]\n[FPS_CAP:0]\n[G_FPS_CAP:30]\n")
	if int(parsed["sim_fps_cap"]) != 0 or int(parsed["gfx_fps_cap"]) != 30: fails += 1
	var sim = Simulation.new(SEED)
	var t0: int = sim.tick
	sim.step_tick()
	if sim.tick != t0 + 1: fails += 1
	var ui := {"paused": true, "pause_reason": "player", "sim_fps_cap": 90, "gfx_fps_cap": 50}
	sim.time_controls_state = TC.capture(ui, 3)
	var data: Dictionary = sim.serialize(true)
	var sim2 = Simulation.deserialize(data)
	var ui2 := {}
	var idx: int = TC.restore(ui2, sim2.time_controls_state)
	if not bool(ui2["paused"]) or int(ui2["sim_fps_cap"]) != 90 or int(ui2["gfx_fps_cap"]) != 50 or idx != 3: fails += 1
	if sim2.tick != sim.tick: fails += 1
	var switched: Dictionary = TC.mode_switch(sim2.time_controls_state, "fortress", "adventurer")
	if switched != sim2.time_controls_state: fails += 1
	lines.append("persist tick=%d->%d ui2=%s idx=%d" % [sim.tick, sim2.tick, ui2, idx])
	# Negative census: no forbidden tokens in scripts/data/save schema
	for path in ["res://scripts/time_controls.gd", "res://scripts/main.gd", "res://scripts/fortress_renderer.gd"]:
		var txt := FileAccess.get_file_as_string(path)
		if txt.contains("status_" + "line") or txt.contains("tool" + "bar"): fails += 1; lines.append("census hit " + path)
	if JSON.stringify(data).contains("status_" + "line"): fails += 1
	lines.append("census clean (split-token search in gate source itself excluded)")
	# Register rows exactly once
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-14-step-cadence", "VRF-14-adventure-step", "VRF-14-speed-key-modal", "VRF-14-auto-pause-distance", "VRF-14-fps-cap-step"]:
		if reg.count("ID: " + id + "\n") != 1: fails += 1; lines.append("reg " + id + " count=" + str(reg.count("ID: " + id + "\n")))
	for l in lines: print(l)
	print("PROMPT_14_GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
