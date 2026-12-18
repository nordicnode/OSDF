extends SceneTree
const CB = preload("res://scripts/calendar_boundary.gd")
# Prompt 14.11 gate: PASS PARTIAL naming VRF-14.11-full-moon-window +
# VRF-14.11-boundary-consumer-order (interim project-chosen/non-classic).
# Five-event New Year scene is fixture-forced (Prompt 6.14, via 14.18
# SchedulerChecks.NEW_YEAR_SCENE), never reachable play.
func _names(fired: Array) -> Array:
	var out: Array = []
	for r in fired:
		out.append(str(r["consumer"]))
	return out

func _init() -> void:
	var fails := 0
	var fx: Dictionary = CB.new_year_fixture()
	var b: int = int(fx["boundary_tick"])
	var prev: int = int(fx["prev_tick"])
	if not bool(fx["fixture_forced"]):
		fails += 1
	if str(fx["prev_date"]["month"]) != "Obsidian" or int(fx["prev_date"]["day"]) != 28:
		fails += 1; print("prev date ", fx["prev_date"])
	if str(fx["boundary_date"]["month"]) != "Granite" or int(fx["boundary_date"]["day"]) != 1:
		fails += 1; print("boundary date ", fx["boundary_date"])
	if not CB.validate_table().is_empty():
		fails += 1; print("table ", CB.validate_table())
	# Consumer list covers every spec-named consumer exactly once.
	var want := ["season_weather_check", "month_growth", "full_moon_transformation",
		"caravan_window", "migrant_window", "diplomacy_window", "mandate_deadlines",
		"elections_appointments", "autosave", "ageing_birthdays", "pregnancy_completion",
		"memory_thought_decay", "report_degradation", "dead_unit_item_culling", "year_turn"]
	if CB.CONSUMERS.size() != want.size():
		fails += 1
	for w in want:
		if CB.consumer_row(w).is_empty():
			fails += 1; print("missing consumer ", w)
	# Full-moon window: exactly 3600, opening inclusive, closing exclusive.
	var w: Array = CB.full_moon_window(b)
	if int(w[1]) - int(w[0]) != 3600 or CB.FULL_MOON_WINDOW_TICKS != 3600:
		fails += 1
	if not CB.in_full_moon_window(int(w[0]), b):
		fails += 1 # staged at opening tick fires inside
	if CB.in_full_moon_window(int(w[1]), b):
		fails += 1 # staged at closing tick does not
	if CB.in_full_moon_window(int(w[0]) - 1, b) or not CB.in_full_moon_window(int(w[1]) - 1, b):
		fails += 1
	# Route 1: save/reload/frame-step across New Year.
	var o = CB.new()
	var fired: Array = o.process_transition(prev, b, fx["scheduled"])
	var names := _names(fired)
	# Published order: positions strictly ascending at one boundary tick.
	for i in range(1, fired.size()):
		if int(fired[i]["position"]) <= int(fired[i - 1]["position"]):
			fails += 1; print("order ", names)
	# Five fixture events exactly once each.
	for c in ["autosave", "mandate_deadlines", "pregnancy_completion",
			"full_moon_transformation", "elections_appointments"]:
		if names.count(c) != 1 or int(o.fire_counts.get(c, 0)) != 1:
			fails += 1; print("count ", c, " ", names)
	# Coincident group order year > season > month > day.
	if names.find("year_turn") > names.find("season_weather_check") \
			or names.find("season_weather_check") > names.find("month_growth") \
			or names.find("month_growth") > names.find("ageing_birthdays"):
		fails += 1; print("group order ", names)
	# Mandate judged after year/season/month turn (documented fact).
	if names.find("mandate_deadlines") < names.find("month_growth"):
		fails += 1
	# Diagnostics list = fired order + last-processed per consumer.
	var diag: Dictionary = o.diagnostics(b)
	if diag["fired_in_order"] != names:
		fails += 1; print("diag ", diag["fired_in_order"], " vs ", names)
	for c in want:
		if int(diag["last_processed"].get(c, -1)) != b and CB.AUTOMATIC.has(c):
			fails += 1; print("last_processed ", c)
	# Announcement pauses queue in consumer order, never mid-consumer.
	var q: Array = diag["announcement_queue"]
	var qpos: Array = []
	for e in q:
		qpos.append(CB.position_of(str(e["consumer"])))
		if str(e["pause_point"]) != CB.ANNOUNCE_PAUSE_POINT:
			fails += 1
	var qsorted := qpos.duplicate()
	qsorted.sort()
	if qpos != qsorted:
		fails += 1; print("announce queue ", qpos)
	# Idempotent re-entry: same transition again fires nothing.
	if not o.process_transition(prev, b, fx["scheduled"]).is_empty():
		fails += 1
	# Autosave snapshot: wholly-unprocessed boundary; reload completes
	# remaining consumers exactly once, autosave never re-fires.
	var snap: Dictionary = {}
	for r in fired:
		if str(r["consumer"]) == "autosave":
			snap = r["autosave_snapshot"]
	if snap.is_empty():
		fails += 1
	var o_snap = CB.deserialize(JSON.parse_string(JSON.stringify(snap)))
	if int(o_snap.fire_counts.get("autosave", 0)) != 1 \
			or int(o_snap.fire_counts.get("mandate_deadlines", 0)) != 0:
		fails += 1; print("snapshot counts ", o_snap.fire_counts)
	var fired_snap: Array = o_snap.process_transition(prev, b, fx["scheduled"])
	if _names(fired_snap).has("autosave") or _names(fired_snap).count("mandate_deadlines") != 1 \
			or _names(fired_snap).count("pregnancy_completion") != 1:
		fails += 1; print("snapshot resume ", _names(fired_snap))
	# Route 2: unpaused through the boundary (multi-tick, no save).
	var o2 = CB.new()
	var fired2: Array = o2.process_transition(b - 1200, b + 5, fx["scheduled"])
	var at_b2: Array = []
	for r in fired2:
		if int(r["boundary_tick"]) == b:
			at_b2.append(str(r["consumer"]))
	if at_b2 != names:
		fails += 1; print("unpaused set ", at_b2, " vs ", names)
	# Route 3: retire/unretire across it (serialise, 2-week activation
	# skip landing after the boundary): identical event set, once each.
	var o3 = CB.deserialize(JSON.parse_string(JSON.stringify(CB.new().serialize())))
	var fired3: Array = o3.process_transition(prev, b + 14 * 1200, fx["scheduled"])
	var set3: Array = []
	for r in fired3:
		if int(r["boundary_tick"]) == b:
			set3.append(str(r["consumer"]))
	if set3 != names:
		fails += 1; print("retire set ", set3, " vs ", names)
	for c in ["autosave", "mandate_deadlines", "pregnancy_completion",
			"full_moon_transformation", "elections_appointments"]:
		if int(o3.fire_counts.get(c, 0)) != 1:
			fails += 1; print("retire count ", c)
	# Skip rulings: window opening+closing inside a skip = ruled
	# outcome once, not a burst; pregnancy inside skip not dropped.
	var o4 = CB.new()
	var skip_sched := [
		{"consumer": "caravan_window", "due_tick": 1000, "instance": "caravan_a"},
		{"consumer": "caravan_window", "due_tick": 5000, "instance": "caravan_b"},
		{"consumer": "pregnancy_completion", "due_tick": 3000, "instance": "preg_skip"},
		{"consumer": "full_moon_transformation", "due_tick": 9000,
			"instance": "were_close", "full_moon_tick": 7200}, # due at closing tick
	]
	var fired4: Array = o4.process_transition(0, 16800, skip_sched)
	if _names(fired4).count("caravan_window") != 1:
		fails += 1; print("caravan burst ", _names(fired4))
	if _names(fired4).count("pregnancy_completion") != 1:
		fails += 1
	if _names(fired4).has("full_moon_transformation"):
		fails += 1 # closing-tick transformation must not fire
	if o4.ruled_outcomes.size() != 2:
		fails += 1; print("ruled ", o4.ruled_outcomes)
	if not o4.process_transition(0, 16800, skip_sched).is_empty():
		fails += 1 # resume again: nothing twice
	# Date-equality predicate: 1st of Hematite fires once across the
	# boundary tick, not zero or twice (frame-step straddle).
	var o5 = CB.new()
	var hematite1 := CB.boundary_tick_for_date(0, 3, 1)
	var pred := [{"consumer": "ageing_birthdays", "due_tick": hematite1, "instance": "birthday_hematite1"}]
	var f5a: Array = o5.process_transition(hematite1 - 1, hematite1, pred)
	var f5b: Array = o5.process_transition(hematite1 - 1, hematite1, pred)
	if _names(f5a).count("ageing_birthdays") < 1 or not f5b.is_empty():
		fails += 1; print("date-equality ", _names(f5a), " ", _names(f5b))
	# Persistence sweep: serialise -> JSON -> reload -> re-assert, then
	# advance one day: no duplicate/reset/re-application.
	var o6 = CB.deserialize(JSON.parse_string(JSON.stringify(o.serialize())))
	if o6.diagnostics(b)["fired_in_order"] != names:
		fails += 1
	if not o6.process_transition(prev, b, fx["scheduled"]).is_empty():
		fails += 1
	var counts_before: Dictionary = o6.fire_counts.duplicate()
	var fired6: Array = o6.process_transition(b, b + 1200, fx["scheduled"])
	for c in ["autosave", "mandate_deadlines", "pregnancy_completion",
			"full_moon_transformation", "elections_appointments", "year_turn"]:
		if int(o6.fire_counts.get(c, 0)) != int(counts_before.get(c, 0)):
			fails += 1; print("persistence duplicate ", c)
	if _names(fired6).count("ageing_birthdays") != 1:
		fails += 1; print("next day ", _names(fired6))
	# Register rows once each + negative census.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in CB.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", reg.count("ID: " + id))
	var src := FileAccess.get_file_as_string("res://scripts/calendar_boundary.gd")
	if src.contains("performance_overlay"):
		fails += 1
	print("verify_prompt_14_11_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " consumers=", CB.CONSUMERS.size(),
		" fired=", names.size(), " open=", CB.OPEN_IDS.size(),
		" order=", ",".join(names))
	quit(1 if fails else 0)
