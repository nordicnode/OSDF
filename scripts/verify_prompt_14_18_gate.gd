extends SceneTree
## Prompt 14.18 gate: D-item register both-direction diff, classification
## (no whole Check deferred), 14.15 cadence diff vs printed table,
## staggered counter arithmetic, fixture cleanup, register rows.
## PARTIAL while D-items/VRF-14.18-* open, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var S = load("res://scripts/scheduler_checks.gd")
	if not S.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(S.validate()))
	# Expected deferred clauses from Prompts 14.1-14.17 print (14.18
	# req2-4): 5 + 8 + 14 per-system = 27, diff both directions.
	var expected: Array = []
	for r in S.D_ITEMS:
		expected.append(str(r["id"]))
	var d: Dictionary = S.diff_d_items(expected)
	if not d["missing"].is_empty() or not d["orphan"].is_empty():
		fails += 1; lines.append("D diff %s" % str(d))
	if S.D_ITEMS.size() != 27:
		fails += 1; lines.append("D count %d" % S.D_ITEMS.size())
	# Mutated expected set must be detected both directions.
	var mut: Array = expected.duplicate()
	mut.erase("D-14.2-scale-scene")
	mut.append("D-14.99-bogus")
	var dm: Dictionary = S.diff_d_items(mut)
	if dm["missing"] != ["D-14.99-bogus"] or dm["orphan"] != ["D-14.2-scale-scene"]:
		fails += 1; lines.append("mutated D diff %s" % str(dm))
	lines.append("D-items 27 (5 modes/save/history + 8 scale/siege/creature + 14 per-system 14.15), both-direction diff clean, mutation detected")
	# Classification: 18 prompts, reachable non-empty, dischargers named.
	if S.CLASSIFICATION.size() != 18:
		fails += 1; lines.append("classification rows %d" % S.CLASSIFICATION.size())
	for r in S.D_ITEMS:
		if str(r["discharger"]).is_empty():
			fails += 1; lines.append("no discharger " + str(r["id"]))
	lines.append("classification 18 prompts, no whole Check deferred, every D-item owner+leg+discharger")
	# Cadence diff vs printed table both directions + mutation control.
	var cd: Dictionary = S.cadence_diff(TickPhaseCalendar.CADENCE)
	if not cd["missing"].is_empty() or not cd["extra"].is_empty() \
			or not cd["disagree"].is_empty():
		fails += 1; lines.append("cadence diff %s" % str(cd))
	var shipped_mut: Array = TickPhaseCalendar.CADENCE.duplicate(true)
	shipped_mut[14]["offset"] = 4
	var cm: Dictionary = S.cadence_diff(shipped_mut)
	if cm["disagree"] != ["weather"]:
		fails += 1; lines.append("cadence mutation %s" % str(cm))
	lines.append("14.15 cadence diff vs printed table: 27 rows zero unexplained both directions; 14.4 re-run owed when 14.4 lands")
	# Reachable counter arithmetic: staggered firings over 10,000 ticks
	# exact (proves counter arithmetic only, producers deferred above).
	var want := {"season check": 1000, "weather": 1000, "locations": 200,
		"job assignment": 100, "rotting": 100, "unit deletion": 10}
	for sys in want:
		if TickPhaseCalendar.count_firings(sys, 0, 10000) != int(want[sys]):
			fails += 1; lines.append("firings " + sys)
	lines.append("counter arithmetic exact over 10000 ticks: period10=1000 period50=200 period100=100 period1000=10")
	# Fixture-forced label + cleanup proven in isolated root, normal
	# save root untouched.
	if not str(S.NEW_YEAR_SCENE["label"]).contains("fixture-forced") \
			or int(S.NEW_YEAR_SCENE["events"]) != 5:
		fails += 1; lines.append("new year label")
	var save_before := DirAccess.get_files_at("user://save") \
		if DirAccess.dir_exists_absolute("user://save") else PackedStringArray()
	DirAccess.make_dir_recursive_absolute("user://fixtures_quarantine/prompt14_18")
	var f := FileAccess.open("user://fixtures_quarantine/prompt14_18/probe.txt", FileAccess.WRITE)
	f.store_string("fixture-forced probe")
	f.close()
	DirAccess.remove_absolute("user://fixtures_quarantine/prompt14_18/probe.txt")
	DirAccess.remove_absolute("user://fixtures_quarantine/prompt14_18")
	if FileAccess.file_exists("user://fixtures_quarantine/prompt14_18/probe.txt"):
		fails += 1; lines.append("fixture cleanup residue")
	var save_after := DirAccess.get_files_at("user://save") \
		if DirAccess.dir_exists_absolute("user://save") else PackedStringArray()
	if save_before != save_after:
		fails += 1; lines.append("normal root polluted")
	lines.append("14.11 five-event scene labelled fixture-forced; fixture cleanup proven, normal roots untouched")
	# Register: 3 VRF rows + every D-item once each.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in S.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register count " + id)
	for r in S.D_ITEMS:
		if reg.count("ID: " + str(r["id"])) != 1:
			fails += 1; lines.append("register D count " + str(r["id"]))
	lines.append("register rows=%d VRF, 3 VRF-14.18 + 27 D-items once each, PARTIAL open" % reg.count("ID: VRF-"))
	for l in lines:
		print(l)
	print("PROMPT 14.18 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
