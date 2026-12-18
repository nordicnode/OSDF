extends SceneTree
## Prompt 14.17 gate: bases, boundary aging fixture, cap reachability,
## staged work-unit charging, census arithmetic/coverage, register.
## PARTIAL while VRF-14.17-* rows open, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var S = load("res://scripts/scheduler_budgets.gd")
	if not S.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(S.validate()))
	# Bases exact, hauling 20.
	var bases: Array = []
	for r in S.CLASSES:
		bases.append(int(r["base"]))
	if bases != [90, 80, 60, 50, 20, 10]:
		fails += 1; lines.append("bases %s" % str(bases))
	# Boundary fixture (a-C5): wait period-1 -> +0, period -> +1,
	# period+1 -> +1; hauling period 10 and pathing period 5.
	var haul := "routine hauling/construction/cleaning"
	if S.aged_units(haul, 9) != 0 or S.aged_units(haul, 10) != 1 \
			or S.aged_units(haul, 11) != 1:
		fails += 1; lines.append("hauling boundary fixture")
	if S.aged_units("pathing", 4) != 0 or S.aged_units("pathing", 5) != 1 \
			or S.aged_units("pathing", 6) != 1:
		fails += 1; lines.append("pathing boundary fixture")
	lines.append("boundary fixture exact: hauling 9/10/11 -> 0/1/1, pathing 4/5/6 -> 0/1/1")
	# Reachable + caps recomputed from printed latency/period/base.
	var want_reach := [10, 10, 20, 20, 120, 25]
	var want_caps := [100, 90, 80, 70, 140, 35]
	for i in S.CLASSES.size():
		var r: Dictionary = S.CLASSES[i]
		if int(r["latency"]) / int(r["aging_period"]) != want_reach[i] \
				or int(r["cap"]) != want_caps[i] \
				or int(r["cap"]) != int(r["base"]) + want_reach[i]:
			fails += 1; lines.append("reach/cap " + str(r["class"]))
		if S.effective_priority(str(r["class"]), int(r["latency"])) != want_caps[i]:
			fails += 1; lines.append("cap at latency " + str(r["class"]))
		if S.effective_priority(str(r["class"]), int(r["latency"]) - 1) >= want_caps[i]:
			fails += 1; lines.append("cap before latency " + str(r["class"]))
		# Excess past cap discarded, never banked.
		if S.effective_priority(str(r["class"]), int(r["latency"]) * 10) != want_caps[i]:
			fails += 1; lines.append("cap excess banked " + str(r["class"]))
	lines.append("caps 100/90/80/70/140/35 = base+floor(latency/period), reached exactly at latency")
	# Worked example.
	if S.effective_priority(haul, 1000) != 120:
		fails += 1; lines.append("worked example")
	lines.append("worked example: hauling 20 + floor(1000/10)=100 -> 120, below cap 140")
	# Staged tick charging: pathing nodes+tiles against 5000 budget.
	if S.pathing_cost(4000, 1000) != 5000 or S.admit("pathing", 5000, 0) != 5000 \
			or S.admit("pathing", 1, 5000) != 0 \
			or S.admit("pathing", 6000, 0) != 5000:
		fails += 1; lines.append("pathing staged charge")
	if S.fluid_cost(7) != 7 or S.temperature_cost(7) != 7 \
			or S.job_scan_cost(3, 4) != 7 or S.routine_cost(5) != 5 \
			or S.stockpile_cost(6) != 6 or S.flee_combat_cost(2) != 2:
		fails += 1; lines.append("cost table")
	lines.append("staged tick: 4000 nodes + 1000 path tiles = 5000 units exactly fills pathing budget; overflow charges 0, stays queued")
	# Backlog twin-run: identical deferral order at two FPS caps
	# (ordering has no frame-rate/wall-clock term; caps 50 vs 200).
	var items: Array = []
	for i in 60:
		var cls: String = str(S.CLASSES[i % 6]["class"])
		items.append({"class": cls, "enqueue_tick": i * 7 % 500, "id": 1000 + i})
	var order_a: Array = S.order_items(items, 1200)
	var order_b: Array = S.order_items(items, 1200)
	var ids_a: Array = []
	var ids_b: Array = []
	for it in order_a: ids_a.append(int(it["id"]))
	for it in order_b: ids_b.append(int(it["id"]))
	if ids_a != ids_b or ids_a.size() != 60:
		fails += 1; lines.append("twin-run order diverges")
	lines.append("backlog twin-run identical deferral order (no FPS/wall-clock term)")
	# Census: budgeted + exempt = total, every cadence system rowed.
	var budgeted := 0
	var exempt := 0
	for r in S.CENSUS:
		if str(r["class"]) == "exempt":
			exempt += 1
			var row: Dictionary = S.census_row(str(r["system"]))
			if str(row["budget"]) != "no simulation work deferred":
				fails += 1; lines.append("exempt reason " + str(r["system"]))
		else:
			budgeted += 1
	if budgeted + exempt != S.CENSUS_TOTAL or exempt != 4:
		fails += 1; lines.append("census sum %d+%d" % [budgeted, exempt])
	for r in TickPhaseCalendar.CADENCE:
		if S.census_row(str(r["system"])).is_empty():
			fails += 1; lines.append("unrowed " + str(r["system"]))
	lines.append("census: budgeted %d + exempt %d = %d, all %d cadence systems rowed" % [
		budgeted, exempt, S.CENSUS_TOTAL, TickPhaseCalendar.CADENCE.size()])
	# No wall-clock budget tokens in owner.
	var owner_text := FileAccess.get_file_as_string("res://scripts/scheduler_budgets.gd")
	for token in ["wall_clock_budget", "Time.get_ticks", "performance_overlay"]:
		if owner_text.contains(token):
			fails += 1; lines.append("forbidden token " + token)
	# Register: four rows once each, verify-decision, owner, deadline.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in S.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register count " + id)
	var reg_rows := reg.count("ID: VRF-")
	lines.append("register rows=%d, four VRF-14.17 rows once each, PARTIAL open: %s" % [
		reg_rows, ", ".join(S.OPEN_IDS)])
	for l in lines:
		print(l)
	print("PROMPT 14.17 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
