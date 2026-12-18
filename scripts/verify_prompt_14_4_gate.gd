extends SceneTree
## Prompt 14.4 gate: 10000-tick trace counts/congruence, boundary
## save/load exactly-once vs twin, stored next-fire migration,
## deletion guard, collision budget, register. PARTIAL, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var C = load("res://scripts/cadence_table.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(C.validate()))
	# 10,000-tick profiler trace via stored next-fire state.
	var st: Dictionary = C.make_state(0)
	var counts := {}
	for t in range(10000):
		var fired: Array = C.fire_tick(st, t)
		if t == 0 and (fired[0] != "announcements" or fired[1] != "autosave"):
			fails += 1; lines.append("tick-start order %s" % str(fired.slice(0, 3)))
		if "camera-follow" in fired and fired[fired.size() - 1] != "camera-follow":
			fails += 1; lines.append("camera not last t=%d" % t)
		for s in fired:
			counts[s] = int(counts.get(s, 0)) + 1
			var r: Dictionary = C.row(s)
			if t % int(r["period"]) != int(r["offset"]):
				fails += 1; lines.append("congruence %s t=%d" % [s, t])
	for r in C.table():
		var want: int = 10000 / int(r["period"])
		if int(counts.get(str(r["system"]), 0)) != want:
			fails += 1; lines.append("count %s got %d want %d" % [
				r["system"], int(counts.get(str(r["system"]), 0)), want])
	lines.append("10000-tick trace: %d rows, every system 10000/period, congruence exact, tick-start first, camera last" % C.table().size())
	# Boundary save/load exactly-once: 10/50/100/1000 boundaries,
	# twin uninterrupted vs save+load on boundary tick.
	for boundary in [10, 50, 100, 1000]:
		var twin: Dictionary = C.make_state(0)
		var twin_counts := {}
		for t in range(boundary + 1):
			for s in C.fire_tick(twin, t):
				twin_counts[s] = int(twin_counts.get(s, 0)) + 1
		var cut: Dictionary = C.make_state(0)
		var cut_counts := {}
		for t in range(boundary):
			for s in C.fire_tick(cut, t):
				cut_counts[s] = int(cut_counts.get(s, 0)) + 1
		cut = C.deserialize_state(C.serialize_state(cut))
		for s in C.fire_tick(cut, boundary):
			cut_counts[s] = int(cut_counts.get(s, 0)) + 1
		if twin_counts != cut_counts or twin != cut:
			fails += 1; lines.append("boundary %d twin mismatch" % boundary)
	lines.append("boundary save/load 10/50/100/1000: exactly-once, identical to uninterrupted twin (counts+state)")
	# Period migration preserves stored next-fire.
	var mig: Dictionary = C.make_state(0)
	var before: int = int(mig["weather"])
	mig = C.migrate_period(mig, "weather", 20)
	if int(mig["weather"]) != before:
		fails += 1; lines.append("migration moved next-fire")
	lines.append("period-change migration preserves stored next-fire %d" % before)
	# Deletion guard + collision budget + army row.
	if C.may_delete(true) or not C.may_delete(false):
		fails += 1; lines.append("deletion guard")
	var wc: Dictionary = C.worst_collision()
	lines.append("worst collision tick mod1000=%d staggered=%d %s" % [
		int(wc["tick_mod_1000"]), int(wc["budget_staggered_systems"]),
		str(wc["systems"])])
	var army: Dictionary = C.row("army movement")
	if int(army["period"]) != 100 or int(army["offset"]) != 12:
		fails += 1; lines.append("army row %s" % str(army))
	lines.append("army movement row present period100 offset12 VERIFY (never analogy); deletion never removes referenced entity")
	# Negative census: no performance_overlay field in owner.
	var src := FileAccess.get_file_as_string("res://scripts/cadence_table.gd")
	if src.contains("var performance_overlay"):
		fails += 1; lines.append("performance_overlay present")
	lines.append("negative census: no performance_overlay field in owner (screen census in screenshot)")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in C.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register count " + id)
	lines.append("register %d VRF-14.4 rows once each, all open PARTIAL" % C.OPEN_IDS.size())
	for l in lines:
		print(l)
	print("PROMPT14.4 GATE %s fails=%d rows=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails, C.table().size()])
	quit(1 if fails else 0)
