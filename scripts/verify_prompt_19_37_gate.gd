extends SceneTree
## Prompt 19.37 gate PARTIAL naming VERIFY-36.4-measurement
## (and template owner 70.28). Many low-value items at
## appraisal rounding boundaries, reordered and save/load
## round-tripped; every wealth figure and subtotal
## reconciliation asserted, never a happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/status_wealth_measurement.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 28:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("created", "item_creation")
	for k in ["quantity", "internal_unit_precision",
			"display_unit", "conversion_factor",
			"rounding_point_direction", "remainder_owner",
			"accumulation_error_bound", "consumer_reading_form",
			"verify_row", "stored_or_derived", "reconciliation",
			"label", "template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["conversion_factor"]).find("1000/1") < 0:
		fails += 1; print("factor ", t)
	if str(t["verify_row"]) != "VERIFY-36.4-measurement":
		fails += 1; print("verify row ", t)
	# Save/load and reorder can never change a figure:
	# impossible combinations print as impossible.
	for f in O.FIGURES:
		for ev in ["save_load", "reorder"]:
			if not bool(O.tuple_for(f, ev)["impossible"]):
				fails += 1; print("not impossible ", f, ev)
	if not O.tuple_for("nope", "import").is_empty() \
			or not O.tuple_for("created", "nope").is_empty():
		fails += 1; print("unknown not refused")
	# Appraisal rounding boundary: half milliunit rounds up
	# once per unit value; below it rounds to zero, bounded.
	if O.unit_milli(0.0005) != 1 or O.unit_milli(0.0004) != 0 \
			or O.unit_milli(0.5) != 500 \
			or O.unit_milli(2.25) != 2250:
		fails += 1; print("unit_milli boundaries")
	if O.display_of(1999) != 1 or O.display_of(2000) != 2 \
			or O.display_of(0) != 0:
		fails += 1; print("display floor")
	# Many low-value items: 2000 at value 0.5 must total
	# exactly 1000, never truncated per item to 0.
	var items := []
	for i in 2000:
		items.append({"id": i + 1, "value": 0.5,
			"origin": "created", "category": "crafts"})
	var a: Dictionary = O.appraise(items)
	if not bool(a["ok"]) or int(a["created_milli"]) != 1000000 \
			or int(a["created"]) != 1000 \
			or int(a["total_display"]) != 1000 \
			or int(a["rounding_residue"]) != 0:
		fails += 1; print("low-value mass ", a)
	# Reorder (reverse + rotate) and save/load invariance.
	var rev := items.duplicate()
	rev.reverse()
	var rot := items.slice(777) + items.slice(0, 777)
	for variant in [rev, rot, O.save_load(items)]:
		var b: Dictionary = O.appraise(variant)
		if int(b["created_milli"]) != 1000000 \
				or int(b["total_display"]) != 1000:
			fails += 1; print("invariance ", b)
	# Subtotal reconciliation: two categories at 1500 milli
	# display 1+1, total 3000 displays 3, residue exactly 1
	# owned by the total figure, inside the printed bound.
	var mixed := [
		{"id": 1, "value": 1.5, "origin": "created",
			"category": "bars"},
		{"id": 2, "value": 1.5, "origin": "imported",
			"category": "gems"},
		{"id": 3, "value": 10, "origin": "exported",
			"category": "bars", "stack_count": 3}]
	var m: Dictionary = O.appraise(mixed)
	if int(m["created"]) != 1 or int(m["imported"]) != 1 \
			or int(m["exported"]) != 30 \
			or int(m["total_milli"]) != 33000 \
			or int(m["total_display"]) != 33 \
			or int(m["subtotal_display_sum"]) != 32 \
			or int(m["rounding_residue"]) != 1 \
			or str(m["residue_owner"]) != "total figure":
		fails += 1; print("reconciliation ", m)
	var m2: Dictionary = O.appraise(O.save_load(mixed))
	if int(m2["total_milli"]) != 33000 \
			or int(m2["rounding_residue"]) != 1:
		fails += 1; print("mixed save/load ", m2)
	# Negative value refused, nothing minted.
	if bool(O.appraise([{"id": 9, "value": -1}])["ok"]):
		fails += 1; print("negative accepted")
	# Empty inventory is exact zero, no residue invented.
	var z: Dictionary = O.appraise([])
	if int(z["total_milli"]) != 0 \
			or int(z["rounding_residue"]) != 0:
		fails += 1; print("empty ", z)
	# Display never abbreviated, never feeds back (19.6/19.13).
	var Lines = load("res://scripts/status_main_lines.gd")
	if Lines.wealth_lines(1234567.9, true) != ["1234567"]:
		fails += 1; print("abbreviation/feedback")
	# Wiring: shell wealth delegates to this owner; broker
	# gate toggles known only, amount unchanged.
	var Shell = load("res://scripts/status_stocks_shell.gd")
	var broker := [{"profession": "Broker"}]
	var w: Dictionary = Shell.wealth(mixed, broker)
	if not bool(w["known"]) or int(w["created"]) != 1 \
			or int(w["imported"]) != 1 \
			or int(w["exported"]) != 30 \
			or int(w["rounding_residue"]) != 1:
		fails += 1; print("shell wiring ", w)
	var w2: Dictionary = Shell.wealth(mixed, [])
	if bool(w2["known"]) \
			or str(w2["message"]).find("broker") < 0:
		fails += 1; print("broker gate ", w2)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-36.4-measurement") != 1:
		fails += 1; print("register count")
	print("PROMPT19_37_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
