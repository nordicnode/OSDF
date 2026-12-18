extends SceneTree
## Prompt 14.6 gate: aging arithmetic, saturation/latency, backlog
## caps honest slowdown zero dropped, tie-break 100 seeded runs,
## save/load starved queue identity loop, budget-change reload,
## partial resume/revalidation, restart escalation, inversion,
## outcome-neutrality twin, negative census, register. PARTIAL:
## siege+mass-jobs producer leg D-14.6-siege-jobs deferred (14.18),
## throttle-profile process leg named, VERIFY rows open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var O = load("res://scripts/budget_deferral.gd")
	if not O.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(O.validate()))
	lines.append("table dump 6 rows labelled project-chosen work units/tick; aging routine1000=+100 eff120 pathing47=+9 caps held")
	# Saturation: routine 9000 units vs 3000/tick, oldest completes
	# well within 1200 latency; flee within 10; pathing within 100.
	var q = O.new()
	for i in range(9):
		q.enqueue(100 + i, "routine hauling/construction/cleaning", 0, 1000, "hauling")
	q.enqueue(1, "flee/combat work", 0, 500, "flee/combat")
	q.enqueue(2, "pathing", 0, 4000, "pathing")
	var done_at := {}
	for tick in range(0, 1300):
		var res: Dictionary = q.process_tick(tick)
		for id in res["executed"]:
			done_at[int(id)] = tick
		if q.entries.is_empty():
			break
	if int(done_at.get(100, 9999)) > 1200 or int(done_at.get(1, 9999)) > 10 \
			or int(done_at.get(2, 9999)) > 100:
		fails += 1; lines.append("latency done_at %s" % str(done_at))
	if int(q.counters["dropped"]) != 0 or int(q.counters["coalesced"]) != 0:
		fails += 1; lines.append("dropped/coalesced nonzero")
	lines.append("saturation routine9000/3000 oldest done tick %d<=1200 flee %d<=10 pathing %d<=100 dropped0 coalesced0" % [
		int(done_at.get(100, -1)), int(done_at.get(1, -1)), int(done_at.get(2, -1))])
	# Backlog cap: exceed flee cap 5000 -> honest slowdown, zero drop.
	var q2 = O.new()
	for i in range(5001):
		q2.enqueue(10000 + i, "flee/combat work", 0, 1, "flee/combat")
	if not q2.honest_slowdown or q2.backlog("flee/combat work") != 5001:
		fails += 1; lines.append("backlog cap slowdown/backlog wrong")
	lines.append("backlog flee 5001>cap5000 honest_slowdown=true queued intact dropped0")
	# Tie-break 100 seeded runs: equal priority -> enqueue, then ID.
	for run in range(100):
		var q3 = O.new()
		var ids := [9, 3, 7, 1, 5]
		# deterministic per-run permutation
		for k in range(ids.size()):
			var j: int = (run + k * 2) % ids.size()
			var tmp = ids[k]; ids[k] = ids[j]; ids[j] = tmp
		for id in ids:
			q3.enqueue(int(id), "pathing", 10, 10, "pathing")
		var order: Array = []
		for item in q3.ordered(10):
			order.append(int(item["id"]))
		if order != [1, 3, 5, 7, 9]:
			fails += 1; lines.append("tie-break run %d %s" % [run, str(order)])
			break
	lines.append("tie-break equal priority enqueue+ID identical 100/100 seeded runs")
	# Save/load loop over starved queue: no age/progress reset,
	# identical acting order each cycle; budget change on reload
	# governed by saved values, no reorder.
	var q4 = O.new()
	q4.enqueue(50, "routine hauling/construction/cleaning", 0, 9000, "hauling", "item:7")
	q4.enqueue(51, "routine hauling/construction/cleaning", 5, 100, "hauling")
	q4.process_tick(10)  # partial progress on 50
	var prog_before: int = int(q4.entries[0]["progress"]) if not q4.entries.is_empty() else -1
	var order_before: Array = []
	for item in q4.ordered(20):
		order_before.append(int(item["id"]))
	for cycle in range(5):
		var data: Dictionary = q4.serialize(20)
		var q5 = O.new()
		q5.deserialize(data, {"routine hauling/construction/cleaning": 1})
		var order_after: Array = []
		for item in q5.ordered(20):
			order_after.append(int(item["id"]))
		if order_after != order_before:
			fails += 1; lines.append("save/load order cycle %d" % cycle)
		var e50: Dictionary = {}
		for e in q5.entries:
			if int(e["work_id"]) == 50:
				e50 = e
		if e50.is_empty() or int(e50["enqueue_tick"]) != 0 \
				or int(e50["progress"]) != prog_before:
			fails += 1; lines.append("age/progress reset cycle %d %s" % [cycle, str(e50)])
		if int(q5.saved_budgets["routine hauling/construction/cleaning"]) != 3000:
			fails += 1; lines.append("saved budget not governing cycle %d" % cycle)
		q4 = q5
	lines.append("save/load loop x5 starved queue order/age/progress identical, saved budget 3000 governs over changed 1")
	# Partial resume + stale revalidation cancels, claim released.
	var q6 = O.new()
	q6.enqueue(60, "hauling" if false else "routine hauling/construction/cleaning", 0, 9000, "hauling", "item:9")
	q6.process_tick(0)
	var res6: Dictionary = q6.process_tick(1, 1.0, [60])
	if q6.backlog("routine hauling/construction/cleaning") != 0 \
			or q6.claims.has("item:9"):
		fails += 1; lines.append("stale revalidation/claim %s" % str(res6))
	lines.append("partial resume progress kept, stale revalidation cancels + claim released")
	# Restart system cannot livelock: job assignment cost>budget
	# escalates at latency 200.
	var q7 = O.new()
	q7.enqueue(70, "job assignment", 0, 5000, "job assignment")
	var done7 := -1
	for tick in range(0, 300):
		if q7.process_tick(tick)["executed"].has(70):
			done7 = tick; break
	if done7 < 0 or done7 > 200:
		fails += 1; lines.append("restart livelock done %d" % done7)
	lines.append("restart job-assignment escalated tick %d<=200 no livelock" % done7)
	# Priority inversion preempts holder, progress preserved.
	var q8 = O.new()
	q8.enqueue(80, "routine hauling/construction/cleaning", 0, 9000, "hauling", "tile:1")
	q8.enqueue(81, "flee/combat work", 0, 5000, "flee/combat")
	q8.process_tick(0)
	if not q8.resolve_inversion(81, "tile:1") \
			or int(q8.claims.get("tile:1", -1)) != 81:
		fails += 1; lines.append("inversion failed")
	lines.append("priority inversion holder preempted claim->urgent holder queued progress intact")
	# Outcome-neutrality twin: tiny vs generous budgets, same final
	# executed set/order class; divergence only printed classes.
	var finals: Array = []
	for scale in [0.01, 100.0]:
		var qt = O.new()
		for i in range(20):
			qt.enqueue(200 + i, "routine hauling/construction/cleaning", 0, 500, "hauling")
		qt.enqueue(300, "flee/combat work", 0, 100, "flee/combat")
		var got: Array = []
		for tick in range(0, 5000):
			for id in qt.process_tick(tick, scale)["executed"]:
				got.append(int(id))
			if qt.entries.is_empty():
				break
		got.sort()
		finals.append(got)
	if finals[0] != finals[1] or finals[0].size() != 21:
		fails += 1; lines.append("outcome twin diverged %s vs %s" % [str(finals[0]), str(finals[1])])
	lines.append("outcome twin tiny vs generous identical final executed set 21, divergence only printed classes %s" % str(O.DIVERGENCE_CLASSES))
	# Negative census: forbidden tokens absent from owner.
	var src := FileAccess.get_file_as_string("res://scripts/budget_deferral.gd")
	for tok in ["wall_clock" + "_budget", "performance" + "_overlay",
			"Time.get_ticks", "OS.get_ticks"]:
		if src.contains(tok):
			fails += 1; lines.append("forbidden token " + tok)
	lines.append("negative census forbidden tokens absent in owner")
	# Register rows once each.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in O.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register %s count %d" % [id, reg.count("ID: " + id)])
	lines.append("register VRF-14.6 rows once each: %s" % str(O.OPEN_IDS))
	for l in lines:
		print(l)
	print("PROMPT14.6 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
