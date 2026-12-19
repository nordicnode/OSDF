extends SceneTree
## Prompt 19.36 gate PARTIAL naming VERIFY-36.3-measurement
## (and template owner 70.28). Same total ingredient quantity
## cooked/brewed as one stack, many single-unit stacks and
## partly consumed stacks; output totals and remainder fates
## must match the printed rows, never a happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_yield_measurement.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 20:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("brew", "stacked_items")
	for k in ["quantity", "internal_unit_precision",
			"display_unit", "conversion_factor",
			"rounding_point_direction", "remainder_owner",
			"accumulation_error_bound", "consumer_reading_form",
			"verify_row", "measured_by", "label",
			"template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["conversion_factor"]).find("5/1") < 0:
		fails += 1; print("brew factor ", t)
	if str(t["verify_row"]) != "VERIFY-36.3-measurement":
		fails += 1; print("verify row ", t)
	# Impossible combinations print as impossible.
	for pair in [["render", "single_items"],
			["render", "stacked_items"],
			["cook", "bulk_volume"], ["mill", "bulk_volume"]]:
		if not bool(O.tuple_for(pair[0], pair[1])["impossible"]):
			fails += 1; print("not impossible ", pair)
		if bool(O.convert(pair[0], pair[1], [10])["ok"]):
			fails += 1; print("impossible converted ", pair)
	if not O.tuple_for("nope", "single_items").is_empty() \
			or bool(O.convert("brew", "nope", [1])["ok"]) \
			or bool(O.convert("brew", "stacked_items", [])["ok"]) \
			or bool(O.convert("brew", "stacked_items",
				[3], 4)["ok"]) \
			or bool(O.convert("brew", "stacked_items",
				[-1])["ok"]):
		fails += 1; print("unknown/empty/overdraw not refused")
	# Brew: one stack of 10, ten single-unit jobs, pooled
	# fragmented stacks -- same drink and seed totals.
	var big: Dictionary = O.convert("brew", "stacked_items", [10])
	var singles := 0
	var single_seeds := 0
	for i in 10:
		var r: Dictionary = O.convert("brew", "single_items", [1])
		singles += int(r["output"])
		single_seeds += int(r["seed_units"])
	var pooled: Dictionary = O.convert("brew",
		"stacked_items", [3, 3, 4])
	if int(big["output"]) != 50 or singles != 50 \
			or int(pooled["output"]) != 50 \
			or int(big["seed_units"]) != 10 \
			or single_seeds != 10 \
			or int(pooled["seed_units"]) != 10 \
			or int(big["remainder_returned"]) != 0:
		fails += 1; print("brew fragmentation ", big, " ",
			singles, " ", pooled)
	# Partly consumed stack: draw 7 of 10, remainder 3 stays
	# owned by the source stack; net loss sums to consumed.
	var part: Dictionary = O.convert("brew",
		"partly_consumed_stack", [10], 7)
	if int(part["output"]) != 35 or int(part["consumed"]) != 7 \
			or (part["net_loss_per_stack"] as Array) != [7]:
		fails += 1; print("partly consumed ", part)
	# Cook: ingredient units sum to meal units regardless of
	# fragmentation (interim factor, labelled).
	var meal_big: Dictionary = O.convert("cook",
		"stacked_items", [4, 4, 4])
	var meal_singles := 0
	for i in 12:
		meal_singles += int(O.convert("cook",
			"single_items", [1])["output"])
	if int(meal_big["output"]) != 12 or meal_singles != 12:
		fails += 1; print("cook fragmentation ", meal_big,
			" ", meal_singles)
	# Mill 5/1 + seed; press single 1/1, bulk paste 150->1.
	var mill: Dictionary = O.convert("mill", "stacked_items", [6])
	var press1: Dictionary = O.convert("press",
		"single_items", [1, 1, 1])
	var press_bulk: Dictionary = O.convert("press",
		"bulk_volume", [450])
	if int(mill["output"]) != 30 or int(mill["seed_units"]) != 6 \
			or int(press1["output"]) != 3 \
			or int(press_bulk["output"]) != 3:
		fails += 1; print("mill/press ", mill, " ", press1,
			" ", press_bulk)
	# Mead bulk: 300 honey -> 10 drink, no seed.
	var mead: Dictionary = O.convert("brew", "bulk_volume", [300])
	if int(mead["output"]) != 10 or int(mead["seed_units"]) != 0:
		fails += 1; print("mead ", mead)
	# Render bulk quanta: pooled fragmentation equals one
	# stack; sub-batch stack strands remainder in source
	# stack (returned, never destroyed), pooling resolves it.
	var rend_big: Dictionary = O.convert("render",
		"bulk_volume", [300])
	var rend_pool: Dictionary = O.convert("render",
		"bulk_volume", [100, 100, 100])
	var rend_strand: Dictionary = O.convert("render",
		"partly_consumed_stack", [100])
	var rend_part: Dictionary = O.convert("render",
		"partly_consumed_stack", [400], 320)
	if int(rend_big["output"]) != 2 \
			or int(rend_pool["output"]) != 2 \
			or int(rend_strand["output"]) != 0 \
			or int(rend_strand["remainder_returned"]) != 100 \
			or (rend_strand["net_loss_per_stack"] as Array) != [0] \
			or int(rend_part["output"]) != 2 \
			or int(rend_part["remainder_returned"]) != 20 \
			or (rend_part["net_loss_per_stack"] as Array) != [300]:
		fails += 1; print("render ", rend_big, " ", rend_pool,
			" ", rend_strand, " ", rend_part)
	# Long run: 100 brew jobs of 1 vs one job of 100, and
	# repeated render pooling -- accumulation bound 0.
	var long_singles := 0
	for i in 100:
		long_singles += int(O.convert("brew",
			"single_items", [1])["output"])
	if long_singles != int(O.convert("brew",
			"stacked_items", [100])["output"]):
		fails += 1; print("long run brew ", long_singles)
	# Input never mutated; display derivation repeats exactly.
	var stacks := [3, 3, 4]
	var a: Dictionary = O.convert("brew", "stacked_items", stacks)
	var b: Dictionary = O.convert("brew", "stacked_items", stacks)
	if stacks != [3, 3, 4] or int(a["output"]) != int(b["output"]):
		fails += 1; print("mutation/repeat ", stacks, " ", a)
	# Food total derivation names the 19.8 row.
	if str(big["food_total_derivation"]).find("Drink") < 0 \
			or str(meal_big["food_total_derivation"]) \
				.find("Other") < 0:
		fails += 1; print("food derivation ", big, " ", meal_big)
	# Wiring: kitchen shell delegates yield to this owner.
	var KP = load("res://scripts/kitchen_permissions.gd")
	var wired: Dictionary = KP.transform_yield("brew",
		"stacked_items", [10])
	if int(wired.get("output", -1)) != 50:
		fails += 1; print("wiring ", wired)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-36.3-measurement") != 1:
		fails += 1; print("register count")
	print("PROMPT19_36_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
