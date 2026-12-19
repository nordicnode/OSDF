extends SceneTree
## Prompt 19.35 gate PARTIAL naming VERIFY-36.2-measurement
## (and template owner 70.28). Counts swept one unit at a
## time through every bucket across tier boundaries and
## small-count edges; containment, endpoint exactness and
## consumer readings asserted per row, never one happy path.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/bookkeeper_precision_ranges.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 25:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for(1, "large")
	for k in ["quantity", "internal_unit_precision",
			"display_unit", "conversion_factor",
			"rounding_point_direction", "remainder_owner",
			"accumulation_error_bound",
			"consumer_reading_form", "verify_row",
			"width_formula", "containment_guarantee",
			"small_count_form", "update_rule",
			"template_owner", "label"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) != "VERIFY-36.2-measurement":
		fails += 1; print("verify row ", t)
	# Impossible rows print as impossible, not omitted:
	# highest tier never rounds, so no rounded situation.
	if not bool(O.tuple_for(5, "large")["impossible"]) \
			or not bool(O.tuple_for(5,
				"drifting_within_bucket")["impossible"]):
		fails += 1; print("level5 impossible rows")
	if bool(O.tuple_for(5, "below_step")["impossible"]) \
			or bool(O.tuple_for(1, "large")["impossible"]):
		fails += 1; print("possible row marked impossible")
	if not O.tuple_for(0, "large").is_empty() \
			or not O.tuple_for(1, "nope").is_empty():
		fails += 1; print("unknown tuple not refused")
	# Zero and small counts: None at zero, exact below one
	# granularity step, never swallowed into a range.
	var z: Dictionary = O.range_for(0, 1)
	if str(z["display"]) != "None" or int(z["width"]) != 1 \
			or not bool(z["contains_true"]):
		fails += 1; print("zero ", z)
	for level in range(1, 6):
		var s: Dictionary = O.range_for(7, level)
		if str(s["display"]) != "7" or int(s["lo"]) != 7 \
				or int(s["hi"]) != 7:
			fails += 1; print("small exact ", level, " ", s)
	# Digit-boundary buckets take true preimage width.
	var b1: Dictionary = O.range_for(100, 1)
	if str(b1["display"]) != "100?" or int(b1["lo"]) != 95 \
			or int(b1["hi"]) != 149 \
			or int(b1["width"]) != 55:
		fails += 1; print("boundary 100? ", b1)
	var b2: Dictionary = O.range_for(12, 1)
	if str(b2["display"]) != "10?" or int(b2["lo"]) != 10 \
			or int(b2["hi"]) != 14 \
			or int(b2["width"]) != 5:
		fails += 1; print("boundary 10? ", b2)
	# Sweep one unit at a time through every bucket to
	# 12000 at every tier: containment always, endpoints
	# print the same figure, neighbours outside differ,
	# width equals hi-lo+1, form matches the ? signal.
	for level in range(1, 6):
		for n in range(0, 12001):
			var r: Dictionary = O.range_for(n, level)
			if not bool(r["contains_true"]) \
					or int(r["width"]) \
						!= int(r["hi"]) - int(r["lo"]) + 1:
				fails += 1
				print("containment ", level, " ", n, " ", r)
				break
			if O.display_of(int(r["lo"]), level) \
					!= str(r["display"]) \
					or O.display_of(int(r["hi"]), level) \
						!= str(r["display"]):
				fails += 1
				print("endpoint figure ", level, " ", n)
				break
			if int(r["lo"]) > 0 and O.display_of(
					int(r["lo"]) - 1, level) \
					== str(r["display"]):
				fails += 1
				print("lo not minimal ", level, " ", n)
				break
			if O.display_of(int(r["hi"]) + 1, level) \
					== str(r["display"]):
				fails += 1
				print("hi not maximal ", level, " ", n)
				break
	# Large counts and width never growing as precision
	# rises for the same true count.
	for n in [99999, 100000, 123456, 999999, 1000000]:
		var prev := 1 << 62
		for level in range(1, 6):
			var r2: Dictionary = O.range_for(n, level)
			if not bool(r2["contains_true"]) \
					or int(r2["width"]) > prev:
				fails += 1
				print("large/width ", n, " ", level, " ", r2)
			prev = int(r2["width"])
		if int(O.range_for(n, 5)["width"]) != 1:
			fails += 1; print("level5 exact ", n)
	# Pure function: same (count, tier) same range however
	# arrived; drifting inside a bucket changes nothing
	# until the figure changes.
	var d1: Dictionary = O.range_for(110, 1)
	var d2: Dictionary = O.range_for(149, 1)
	if int(d1["lo"]) != int(d2["lo"]) \
			or int(d1["hi"]) != int(d2["hi"]) \
			or str(d1["display"]) != str(d2["display"]):
		fails += 1; print("drift within bucket ", d1, " ", d2)
	# Consumer readings declared, never midpoint: manager
	# reads displayed figure, kitchen/trade/mandate true.
	var cm: Dictionary = O.consumer_reading(
		"manager_conditions", 149, 1)
	var ck: Dictionary = O.consumer_reading(
		"kitchen_permissions", 149, 1)
	var cd: Dictionary = O.consumer_reading("mandates", 149, 1)
	if int(cm["value"]) != 100 \
			or str(cm["form"]) != "displayed_figure" \
			or int(ck["value"]) != 149 \
			or int(cd["value"]) != 149:
		fails += 1; print("consumer readings ", cm, ck, cd)
	if not O.consumer_reading("nope", 10, 1).is_empty():
		fails += 1; print("unknown consumer not refused")
	# Hazards all ruled, none silent.
	if O.hazards().size() != 3:
		fails += 1; print("hazards ", O.hazards())
	for h in O.hazards():
		if str(h[1]) != "repaired":
			fails += 1; print("hazard ruling ", h)
	# Wiring through status anatomy stocks.
	var A = load("res://scripts/status_anatomy_stocks.gd")
	var w: Dictionary = A.precision_range(100, 1)
	if int(w["lo"]) != 95 or int(w["hi"]) != 149 \
			or str(w["verify_row"]) \
				!= "VERIFY-36.2-measurement":
		fails += 1; print("wiring ", w)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-36.2-measurement") != 1:
		fails += 1; print("register count")
	print("PROMPT19_35_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
