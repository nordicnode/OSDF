extends SceneTree
## Prompt 14.13 gate PARTIAL.
const P = preload("res://scripts/performance_budgets.gd")
const IC = preload("res://scripts/init_config.gd")
func _init() -> void:
	var fails := [0]
	var check := func(c: bool, m: String) -> void:
		if not c:
			fails[0] += 1
			print("FAIL ", m)
	# frozen scenes/budgets
	check.call(P.SCENES.A.citizens == 7 and P.SCENES.A.mean_ms == 2.0 and P.SCENES.A.worst_ms == 5.0, "scene A")
	check.call(P.SCENES.B.citizens == 120 and P.SCENES.B.item_stacks == 20000 and P.SCENES.B.mean_ms == 8.0 and P.SCENES.B.worst_ms == 16.0, "scene B")
	check.call(P.SCENES.C.citizens == 200 and P.SCENES.C.mean_ms == 8.0 and P.SCENES.C.worst_ms == 25.0, "scene C mean8 not 10")
	check.call(P.SCENES.D.caverns_open and P.SCENES.D.quantified_at == "14.19", "scene D fields")
	for k in P.SCENES:
		check.call(str(P.SCENES[k].label).contains("project-chosen"), "label " + k)
	# statistics mean/p99/worst, spike lines in report
	var samples: Array = []
	for i in 10000:
		samples.append(1.0)
	samples[9999] = 50.0
	var st: Dictionary = P.statistics(samples)
	check.call(absf(st.mean - 1.0049) < 0.001 and st.p99 == 1.0 and st.worst == 50.0, "stats")
	var rep: String = P.report("B", samples, {"season_boundary": 9.0, "siege_spawn": 12.0, "migrant_arrival": 3.0, "autosave_hitch": 40.0}, false, "OS test flags test")
	for needle in ["mean", "p99", "worst", "spike season_boundary", "spike siege_spawn", "spike migrant_arrival", "spike autosave_hitch", "report-only", "profile"]:
		check.call(rep.contains(needle), "report " + needle)
	check.call(P.verdict("A", {"mean": 1.0, "worst": 4.0}, true) == "PASS", "gate pass ref")
	check.call(P.verdict("A", {"mean": 1.0, "worst": 4.0}, false) == "report-only", "report only off ref")
	check.call(P.verdict("A", {"mean": 9.0, "worst": 4.0}, true).contains("honest"), "honest failure")
	# counters reachable template, never steer (pure data)
	var c: Dictionary = P.counters_template()
	for f in P.COUNTER_FIELDS:
		check.call(c.has(f), "counter " + f)
	# classic levers pinned + measurable
	check.call(P.LEVERS.TEMPERATURE.default == "YES" and P.LEVERS.WEATHER.default == "YES", "temp/weather defaults")
	check.call(P.LEVERS.PRINT_MODE.default == "2D", "print default")
	check.call(P.LEVERS.POPULATION_CAP.default == 200 and P.LEVERS.STRICT_POPULATION_CAP.default == 220, "pop caps")
	check.call(P.lever_work("TEMPERATURE", true, 1000, 0, 0) == 1000 and P.lever_work("TEMPERATURE", false, 1000, 0, 0) == 0, "temp lever measurable")
	check.call(P.lever_work("PRINT_MODE_PARTIAL", true, 0, 10, 2000) < P.lever_work("PRINT_MODE_FULL", true, 0, 10, 2000), "partial measurable")
	# init parsing exact tokens
	var parsed: Dictionary = IC.parse_init_txt_string("[TEMPERATURE:NO]\n[WEATHER:NO]\n[PRINT_MODE:PARTIAL:0]\n")
	check.call(parsed.temperature_enabled == false and parsed.weather_enabled == false and parsed.print_mode == "PARTIAL:0", "init lever parse")
	var dflt: Dictionary = IC.parse_init_txt_string("")
	check.call(dflt.temperature_enabled == true and dflt.print_mode == "2D", "init lever defaults")
	# v50 token refused, no culling
	var banned := "[" + "CULL_" + "DEAD_UNITS_AT:50]"
	var r: Dictionary = P.refuse_banned_token(banned)
	check.call(not r.ok and str(r.error).contains("errorlog"), "banned refused")
	var dp: Dictionary = IC.parse_d_init_txt_string(banned + "\n[POPULATION_CAP:200]\n")
	check.call(not dp.ok and dp.population_cap == 200, "d_init banned refused pop kept")
	# scaling / sealed / diagnostics
	check.call(P.scaling_ok(4.0, 6.0, P.AREA_FACTOR) and not P.scaling_ok(4.0, 6.1, P.POPULATION_FACTOR), "scaling 1.5")
	check.call(P.sealed_ok(4.0, 4.19) and not P.sealed_ok(4.0, 4.21), "sealed region")
	check.call(P.diagnostics_sum_ok({"a": 3.0, "b": 1.0}, 4.1) and not P.diagnostics_sum_ok({"a": 3.0}, 4.0), "diag sum")
	# register once
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	check.call(reg.count("ID: VRF-14.13-perf-reference") == 1, "register once")
	check.call(not reg.contains("performance_overlay") and not reg.contains("budget_slider"), "negative census register")
	print("verify_prompt_14_13_gate ", "PASS PARTIAL" if fails[0] == 0 else "FAIL", " fails=", fails[0])
	quit(1 if fails[0] else 0)
