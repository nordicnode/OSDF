extends SceneTree
const NL = preload("res://scripts/numeric_limits.gd")
func _init() -> void:
	var fails := 0
	# Arithmetic legs
	if NL.INT32_FORTRESS_YEARS != 5326 or NL.INT32_ADVENTURE_YEARS != 36: fails += 1
	if NL.FORTRESS_TICKS_PER_YEAR != 403200 or NL.ADVENTURE_TICKS_PER_YEAR != 58060800: fails += 1
	if NL.TICK_WIDTH_BITS != 64: fails += 1
	# Table: every named quantity exactly one row
	var want := ["fortress_wealth","fortress_value","trade_balance","coin_stack_count","item_stack_count","experience","skill_rust_timer","attributes","temperature_accumulator","fluid_amount","growth_accumulator","syndrome_severity","stress","needs_counter"]
	if NL.TYPE_TABLE.size() != want.size(): fails += 1
	for q in want:
		var n := 0
		for r in NL.TYPE_TABLE: if str(r[0]) == q: n += 1
		if n != 1: fails += 1; print("row count ", q, " ", n)
	var o = NL.new()
	# Saturation legs per printed table
	var r: Dictionary = o.add("fortress_wealth", NL.INT64_MAX - 1, 100)
	if int(r["value"]) != NL.INT64_MAX or not bool(r["errorlog"]): fails += 1
	r = o.add("fortress_wealth", 5, -100)
	if int(r["value"]) != 0: fails += 1 # never negative
	r = o.add("experience", NL.INT64_MAX, 1)
	if int(r["value"]) != NL.INT64_MAX or not bool(r["errorlog"]): fails += 1
	for q in ["trade_balance", "stress"]:
		r = o.add(q, NL.INT64_MAX - 1, 100)
		if int(r["value"]) != NL.INT64_MAX: fails += 1
		r = o.add(q, -NL.INT64_MAX + 1, -100)
		if int(r["value"]) != -NL.INT64_MAX: fails += 1 # no sign flip
	for q in ["coin_stack_count", "item_stack_count"]:
		r = o.add(q, NL.UINT32_MAX - 1, 100)
		if int(r["value"]) != NL.UINT32_MAX or not bool(r["refused"]): fails += 1
		r = o.add(q, 3, -10)
		if int(r["value"]) != 0: fails += 1
	r = o.add("temperature_accumulator", NL.INT32_MAX - 1, 100)
	if int(r["value"]) != NL.INT32_MAX: fails += 1
	r = o.add("temperature_accumulator", -NL.INT32_MAX + 1, -100)
	if int(r["value"]) != -NL.INT32_MAX: fails += 1
	r = o.add("fluid_amount", 2, -10)
	if int(r["value"]) != 0: fails += 1
	r = o.add("fluid_amount", NL.INT32_MAX - 1, 100)
	if int(r["value"]) != NL.INT32_MAX: fails += 1
	for q in ["skill_rust_timer", "needs_counter", "syndrome_severity", "growth_accumulator"]:
		r = o.add(q, 1, -100)
		if int(r["value"]) != 0: fails += 1
	r = o.add("attributes", 90, 100, 100)
	if int(r["value"]) != 100: fails += 1 # attribute cap clamp
	r = o.add("not_a_quantity", 1, 1)
	if not bool(r["refused"]): fails += 1
	if o.errorlog_rows.is_empty(): fails += 1
	# Tick monotonic + saturation, ID fail-closed never reuse
	if o.advance_tick(100) != 101: fails += 1
	if o.advance_tick(NL.INT64_MAX - 1, 5) != NL.INT64_MAX: fails += 1
	if o.advance_tick(NL.INT64_MAX, 1) != NL.INT64_MAX: fails += 1
	var a: Dictionary = o.next_id(NL.MAX_ID)
	if int(a["id"]) != NL.MAX_ID: fails += 1
	var b: Dictionary = o.next_id(int(a["next_counter"]))
	if int(b["id"]) != -1 or not bool(b["errorlog"]): fails += 1
	# Dates/ages: no truncation, pre-year-1 birth honest
	if NL.format_year(1053) != "1053" or NL.format_year(10000) != "10000": fails += 1
	if NL.age_years(-403200, 403200, 403200) != 2: fails += 1
	if NL.age_years(0, 403200 * 500, 403200) != 500: fails += 1
	# Timers exactly once across save/load (string i64 exact via JSON)
	var fx: Dictionary = NL.aged_fixture()
	if not bool(fx["fixture_forced"]): fails += 1
	var o2 = NL.new()
	o2.set_timer("pregnancy", NL.decode_i64(str(fx["timers"]["pregnancy"])))
	o2.set_timer("mood", NL.decode_i64(str(fx["timers"]["mood"])))
	var tick := NL.decode_i64(str(fx["tick"]))
	var fired1: Array = o2.advance_timers(tick + 1)
	if fired1 != ["pregnancy"]: fails += 1; print("fired1 ", fired1)
	var blob := JSON.stringify(o2.serialize())
	var o3 = NL.deserialize(JSON.parse_string(blob))
	if int(o3.timers["mood"]["fire_tick"]) != NL.INT64_MAX: fails += 1 # exact, no float drift
	var fired2: Array = o3.advance_timers(NL.INT64_MAX)
	if fired2 != ["mood"]: fails += 1; print("fired2 ", fired2)
	if not o3.advance_timers(NL.INT64_MAX).is_empty(): fails += 1 # never twice
	# Wealth staged near saturation via fixture, save/reload unchanged
	var w := NL.decode_i64(str(fx["wealth"]))
	r = o.add("fortress_wealth", w, 1000)
	if int(r["value"]) != NL.INT64_MAX: fails += 1
	# Register rows once each + negative census
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in NL.OPEN_IDS:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id, " ", reg.count("ID: " + id))
	var src := FileAccess.get_file_as_string("res://scripts/numeric_limits.gd")
	if src.contains("performance_overlay"): fails += 1
	print("verify_prompt_14_10_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails, " rows=", NL.TYPE_TABLE.size(), " timers=", NL.TIMER_TABLE.size(), " open=", NL.OPEN_IDS.size(), " errorlog=", o.errorlog_rows.size())
	quit(1 if fails else 0)
