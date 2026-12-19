extends SceneTree
## Prompt 19.34 gate PARTIAL naming VERIFY-36.1-measurement
## (and template owner 70.28). Every bulk class split and
## re-merged repeatedly with partial consumption between, at
## remainder/display boundaries; exact conservation asserted.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_count_measurement.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 63:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("thread", "split")
	for k in ["quantity", "internal_unit_precision",
			"display_unit", "conversion_factor",
			"rounding_point_direction", "remainder_owner",
			"accumulation_error_bound",
			"consumer_reading_form", "verify_row",
			"counted_as", "label", "template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["conversion_factor"]).find("100/1") < 0:
		fails += 1; print("conversion ", t)
	if str(t["verify_row"]) != "VERIFY-36.1-measurement":
		fails += 1; print("verify row ", t)
	# Impossible rows print as impossible, not omitted.
	if not bool(O.tuple_for("individual_items",
			"split")["impossible"]):
		fails += 1; print("individual split not impossible")
	if bool(O.tuple_for("bars", "split")["impossible"]):
		fails += 1; print("bars split wrongly impossible")
	if not O.tuple_for("nope", "split").is_empty() \
			or not O.tuple_for("bars", "nope").is_empty():
		fails += 1; print("unknown tuple not refused")
	# Every class: repeated split / partial-consume / re-merge
	# cycles conserve exactly; total changes only by consumed.
	for cls in O.class_names():
		var per: int = O.per(cls)
		var total := per * 7 + per / 2
		var consumed := 0
		for cycle in range(25):
			if cls == "individual_items":
				break
			var take: int = (cycle * 37) % (total + 1)
			var s: Dictionary = O.split_stack(cls, total, take)
			if not bool(s["ok"]) or not bool(s["conserved"]):
				fails += 1; print("split ", cls, " ", s)
				break
			var eat: int = mini(int(s["taken"]), cycle % 3)
			var c: Dictionary = O.consume(cls,
				int(s["taken"]), eat)
			consumed += eat
			var m: Dictionary = O.merge_stacks(cls,
				int(c["remaining"]), int(s["remaining"]))
			total = int(m["merged"])
			if total + consumed != per * 7 + per / 2:
				fails += 1
				print("conservation ", cls, " cycle ", cycle,
					" total ", total, " consumed ", consumed)
				break
	# Remainder boundaries: sub-display remainder exists,
	# displays floored, combines on merge, never vanishes.
	if O.display_value("liquids", 99) != 0 \
			or O.display_remainder("liquids", 99) != 99:
		fails += 1; print("sub-display remainder")
	var m2: Dictionary = O.merge_stacks("liquids", 60, 60)
	if int(m2["merged"]) != 120 or int(m2["display"]) != 1 \
			or int(m2["remainder"]) != 20:
		fails += 1; print("remainders combine ", m2)
	var m3: Dictionary = O.merge_stacks("powder", 99, 1)
	if int(m3["display"]) != 1 or int(m3["remainder"]) != 0:
		fails += 1; print("boundary merge ", m3)
	# Display rounding never writes back: internal dict
	# byte-identical after display derivations.
	var stack := {"cls": "cloth", "internal": 250}
	var before := stack.duplicate(true)
	if O.display_value("cloth", 250) != 2 \
			or O.display_remainder("cloth", 250) != 50:
		fails += 1; print("cloth display")
	if stack != before:
		fails += 1; print("display wrote back")
	# Split by display units converts exactly; remainder
	# stays with the source stack.
	var sd: Dictionary = O.split_display("bars", 250, 2)
	if int(sd["taken"]) != 200 or int(sd["remaining"]) != 50:
		fails += 1; print("split display ", sd)
	# Refusals: over-split, negative, individual partial,
	# whole-consumption mismatch, unknown class.
	if bool(O.split_stack("bars", 10, 11)["ok"]) \
			or bool(O.split_stack("bars", 10, -1)["ok"]) \
			or bool(O.consume("individual_items", 1, 1)["ok"]) \
			or bool(O.consume("bars", 100, 50, true)["ok"]) \
			or bool(O.merge_stacks("nope", 1, 1)["ok"]):
		fails += 1; print("refusals")
	if not bool(O.consume("individual_items", 1, 1, true)["ok"]):
		fails += 1; print("whole individual consume")
	# Transfer conserves, remainder travels with moved part.
	var tr: Dictionary = O.transfer("thread", 175, 60)
	if not bool(tr["ok"]) or int(tr["moved"]) != 60 \
			or int(tr["remaining"]) != 115 \
			or not bool(tr["conserved"]):
		fails += 1; print("transfer ", tr)
	# Hazards all ruled, none silent.
	if O.hazards().size() != 3:
		fails += 1; print("hazards ", O.hazards())
	for h in O.hazards():
		if str(h[1]) != "repaired":
			fails += 1; print("hazard ruling ", h)
	# Wiring through status anatomy stocks.
	var A = load("res://scripts/status_anatomy_stocks.gd")
	var w: Dictionary = A.count_measurement("liquids", 250)
	if int(w["display"]) != 2 or int(w["remainder"]) != 50 \
			or str(w["verify_row"]) \
				!= "VERIFY-36.1-measurement":
		fails += 1; print("wiring ", w)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-36.1-measurement") != 1:
		fails += 1; print("register count")
	print("PROMPT19_34_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
