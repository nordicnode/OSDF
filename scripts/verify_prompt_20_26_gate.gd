extends SceneTree
## Prompt 20.26 gate PARTIAL: save size and time budget
## measurement. 8 budgets, 5 situations, 40 cells,
## 8 impossible, 3 hazards repaired, exact bytes,
## median of 5 milliseconds, borderline band printed,
## no excluded phase budgeted nowhere. Cited owners
## never re-owned. Interim rows behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/save_budget_measurement.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 8 or int(c["situations"]) != 5 \
			or int(c["cells"]) != 40 \
			or int(c["impossible"]) != 8 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["sample_count"]) != 5 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var budgets := ["save_size_b", "load_size_b",
		"save_time_b", "load_time_b", "save_size_c",
		"load_size_c", "save_time_c", "load_time_c"]
	for budget in budgets:
		var r: Dictionary = M.row(budget)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.26-save-budget-measurement"] \
				or str(r["quantity"]).is_empty() \
				or str(r["conversion"]).is_empty() \
				or str(r["remainder_owner"]).is_empty() \
				or str(r["accumulation"]).is_empty() \
				or str(r["consumer_form"]).is_empty() \
				or str(r["feedback"]).is_empty():
			fails += 1; lines.append("row " + budget)
		for situation in ["cold_cache", "warm_cache",
				"first_save", "rotation_save",
				"repeated_runs"]:
			var cell: Dictionary = M.cell(budget,
				situation)
			if cell.is_empty() \
					or str(cell["reason"]).is_empty() \
					or int(cell["sample_count"]) != 5:
				fails += 1
				lines.append("cell %s %s"
					% [budget, situation])
	if bool(M.cell("load_time_b", "rotation_save")["possible"]) \
			or bool(M.cell("load_size_c", "first_save")["possible"]) \
			or not bool(M.cell("save_time_b", "rotation_save")["possible"]) \
			or not bool(M.cell("load_time_c", "cold_cache")["possible"]):
		fails += 1; lines.append("impossible cells")
	if not M.row("shadow_budget").is_empty() \
			or not M.cell("save_size_b",
				"shadow_situation").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	if not bool(M.action_allowed("save_time_b",
			"measure", "measurer")["granted"]) \
			or bool(M.action_allowed("save_size_b",
				"measure", "observer")["granted"]) \
			or bool(M.action_allowed("load_time_c",
				"report", "consumer")["granted"]) \
			or not bool(M.action_allowed("load_size_b",
				"observe_figure", "observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Exact byte conversion: display never decides.
	if M.bytes_to_kib(1024) != 1.0 \
			or M.bytes_to_mib(1048576) != 1.0 \
			or M.bytes_to_kib(2048) != 2.0:
		fails += 1; lines.append("byte conversion")
	# Fixture: scenes B and C, cold and warm, repeated,
	# permuted sample order gives identical verdicts.
	var o = M.new()
	var time_samples := [900.0, 1000.0, 1100.0, 950.0,
		5000.0]
	var t: Dictionary = o.measure("save_time_b",
		"cold_cache", time_samples, 2000.0)
	if str(t["verdict"]) != "pass" \
			or float(t["median"]) != 1000.0 \
			or float(t["maximum"]) != 5000.0 \
			or str(t["statistic_name"]) != "median" \
			or "milliseconds" not in str(t["report"]) \
			or "samples 5" not in str(t["report"]):
		fails += 1; lines.append("save time b %s" % str(t))
	var permuted: Array = time_samples.duplicate()
	permuted.reverse()
	var o2 = M.new()
	var t2: Dictionary = o2.measure("save_time_b",
		"cold_cache", permuted, 2000.0)
	if str(t2["verdict"]) != str(t["verdict"]) \
			or float(t2["median"]) != float(t["median"]):
		fails += 1; lines.append("permutation invariance")
	# Outlier retained: mean and maximum printed, median
	# decides, so 1 slow run neither hides nor flips.
	if float(t["mean"]) <= float(t["median"]):
		fails += 1; lines.append("outlier retained")
	# Borderline band: median within 5 percent prints
	# borderline, never a bare verdict repetition flips.
	var b: Dictionary = o.measure("load_time_c",
		"warm_cache",
		[1900.0, 1950.0, 1960.0, 1970.0, 2100.0],
		2000.0)
	if str(b["verdict"]) != "borderline_pass" \
			or not bool(b["borderline"]):
		fails += 1; lines.append("borderline %s" % str(b))
	var f: Dictionary = o.measure("load_time_b",
		"repeated_runs",
		[3000.0, 3100.0, 3200.0, 3300.0, 3400.0],
		2000.0)
	if str(f["verdict"]) != "fail":
		fails += 1; lines.append("fail verdict %s" % str(f))
	# Size: exact bytes, maximum decides, 1 byte over
	# budget fails and rounding cannot hide it.
	var s: Dictionary = o.measure("save_size_c",
		"rotation_save",
		[1048576, 1048576, 1048577, 1048576, 1048576],
		1048576.0)
	if str(s["verdict"]) != "borderline_fail" \
			or int(s["statistic"]) != 1048577 \
			or str(s["unit"]) != "bytes" \
			or "statistic maximum" not in str(s["report"]):
		fails += 1; lines.append("size exact %s" % str(s))
	var s2: Dictionary = o.measure("load_size_b",
		"cold_cache",
		[100, 100, 100, 100, 100], 1000.0)
	if str(s2["verdict"]) != "pass":
		fails += 1; lines.append("load size pass")
	# Refusals by name: wrong sample count, impossible
	# cell, unknown budget, situation and negative.
	if str(o.measure("save_time_b", "cold_cache",
			[1.0, 2.0], 10.0)["standing"]) \
			!= "rejected_sample_count" \
			or str(o.measure("load_time_b",
				"rotation_save",
				[1.0, 1.0, 1.0, 1.0, 1.0],
				10.0)["standing"]) \
			!= "rejected_impossible_cell" \
			or str(o.measure("shadow", "cold_cache",
				[1.0, 1.0, 1.0, 1.0, 1.0],
				10.0)["standing"]) \
			!= "rejected_unknown_budget" \
			or str(o.measure("save_time_b", "shadow",
				[1.0, 1.0, 1.0, 1.0, 1.0],
				10.0)["standing"]) \
			!= "rejected_unknown_situation" \
			or str(o.measure("save_time_b", "cold_cache",
				[-1.0, 1.0, 1.0, 1.0, 1.0],
				10.0)["standing"]) \
			!= "rejected_negative_sample":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change nothing.
	var seen: Dictionary = o.observe("save_time_b",
		"cold_cache")
	var hidden: Dictionary = o.observe("save_time_b",
		"cold_cache", true)
	var seen2: Dictionary = o.observe("save_time_b",
		"cold_cache")
	if "milliseconds" not in str(seen["report"]) \
			or str(hidden["report"]) != "" \
			or str(seen2["report"]) != str(seen["report"]) \
			or str(o.observe("save_time_b",
				"warm_cache")["standing"]) != "absent":
		fails += 1; lines.append("observe suppression")
	# Clone carries figures, source untouched.
	var cloned: Dictionary = o.clone_measurement()
	cloned["copy"].measure("save_time_b", "cold_cache",
		[9.0, 9.0, 9.0, 9.0, 9.0], 2000.0)
	if str(cloned["standing"]) \
			!= "cloned_measurement_carried" \
			or "median 1000.0" not in \
			str(o.observe("save_time_b",
				"cold_cache")["report"]):
		fails += 1; lines.append("clone measurement")
	# Later budget row: full tuple accepted, incomplete
	# and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed measurement row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["conversion"] = "rival conversion"
	if str(o.add_budget_row("later_budget", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_budget_row("later_budget",
				tuple).get("standing", "")) \
			!= "rejected_duplicate_budget" \
			or str(o.add_budget_row("thin_budget", {}).get(
				"standing", "")) \
			!= "rejected_incomplete_tuple" \
			or str(o.add_budget_row("rival_budget",
				rival).get("standing", "")) \
			!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later budget rows")
	# Neighbour preserved: config precedence 20.24.
	if not load(
			"res://scripts/config_save_precedence.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.24 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.26-save-budget-measurement") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.26-save-budget-measurement"))
	if reg.count("ID: VRF-20.24-config-save-precedence") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.24-config-save-precedence"))
	if fails == 0:
		print("Prompt 20.26 gate PASS PARTIAL fails=0 rows=8 situations=5 cells=40 impossible=8 hazards_repaired=3 bare_numbers=none")
	else:
		print("Prompt 20.26 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
