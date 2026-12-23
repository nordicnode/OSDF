extends SceneTree
## Prompt 20.24 gate PARTIAL: config-versus-save-versus-
## default precedence. 5 classes, 4 sources, 20 cells,
## 6 impossible, 4 hazards repaired, total order per
## class, file edits noticed never silent, load paths
## identical. Cited owners never re-owned. Interim rows
## behind the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/config_save_precedence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 5 or int(c["sources"]) != 4 \
			or int(c["cells"]) != 20 \
			or int(c["impossible"]) != 6 \
			or int(c["load_paths"]) != 4 \
			or int(c["hazards"]) != 4 \
			or int(c["hazards_repaired"]) != 4 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["presentation", "simulation",
		"save_behaviour", "input_binding",
		"world_parameters"]
	for setting_class in classes:
		var r: Dictionary = M.row(setting_class)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.24-config-save-precedence"] \
				or str(r["claimants"]).is_empty() \
				or str(r["rank_rule"]).is_empty() \
				or "1 exemption" not in str(
					r["stacking_ceiling"]) \
				or str(r["tie_break"]).is_empty() \
				or str(r["loser_fate"]).is_empty() \
				or str(r["feedback"]).is_empty():
			fails += 1; lines.append("row " + setting_class)
		for source in ["file", "save", "world_override",
				"compiled_default"]:
			var cell: Dictionary = M.cell(setting_class,
				source)
			if cell.is_empty() \
					or str(cell["reason"]).is_empty():
				fails += 1
				lines.append("cell %s %s"
					% [setting_class, source])
	if bool(M.cell("presentation", "save")["possible"]) \
			or bool(M.cell("input_binding",
				"world_override")["possible"]) \
			or not bool(M.cell("simulation",
				"world_override")["possible"]) \
			or int(M.cell("world_parameters",
				"save")["rank"]) != 1:
		fails += 1; lines.append("impossible cells")
	if not M.row("shadow_class").is_empty() \
			or not M.cell("presentation",
				"shadow_source").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	if not bool(M.action_allowed("simulation",
			"resolve_precedence", "loader")["granted"]) \
			or bool(M.action_allowed("presentation",
				"write_save_value", "loader")["granted"]) \
			or bool(M.action_allowed("simulation",
				"edit_file", "observer")["granted"]) \
			or not bool(M.action_allowed("world_parameters",
				"observe_effective", "observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture: every class, conflicting values in file,
	# save, world override and default, permuted orders.
	var o = M.new()
	var sim_claims := [
		{"source": "compiled_default", "value": "off",
			"sequence": 1},
		{"source": "save", "value": "save_on",
			"sequence": 1},
		{"source": "file", "value": "file_off",
			"sequence": 1},
		{"source": "world_override", "value": "world_on",
			"sequence": 1},
	]
	var sim: Dictionary = o.resolve("simulation",
		"temperature", sim_claims, "fortress_load")
	if str(sim["winner_source"]) != "world_override" \
			or str(sim["value"]) != "world_on" \
			or (sim["losers"] as Array).size() != 3 \
			or "world_override" not in str(sim["notice"]):
		fails += 1; lines.append("simulation resolve %s" % str(sim))
	# Permuted claim order resolves identically.
	var permuted: Array = sim_claims.duplicate(true)
	permuted.reverse()
	var o2 = M.new()
	var sim2: Dictionary = o2.resolve("simulation",
		"temperature", permuted, "fortress_load")
	if str(sim2["winner_source"]) != "world_override" \
			or str(sim2["value"]) != "world_on":
		fails += 1; lines.append("permutation invariance")
	# File edit between save and load: simulation file
	# beats save with notice; world parameter file edit
	# defers to next world, never silent either way.
	var edit: Dictionary = o.resolve("simulation",
		"weather", [
			{"source": "save", "value": "save_on",
				"sequence": 1},
			{"source": "file", "value": "edited_off",
				"sequence": 2},
			{"source": "compiled_default", "value": "on",
				"sequence": 1}], "fortress_load")
	if str(edit["winner_source"]) != "file" \
			or str(edit["value"]) != "edited_off" \
			or "save" not in str(edit["notice"]):
		fails += 1; lines.append("file edit simulation")
	var world: Dictionary = o.resolve("world_parameters",
		"embark_points", [
			{"source": "file", "value": 999,
				"sequence": 2},
			{"source": "save", "value": 1544,
				"sequence": 1},
			{"source": "compiled_default", "value": 1274,
				"sequence": 1}], "fortress_load")
	if str(world["winner_source"]) != "save" \
			or int(world["value"]) != 1544 \
			or (world["pending"] as Array).size() != 1 \
			or str(world["effective_moment"]) != "next world":
		fails += 1; lines.append("world parameters %s" % str(world))
	# Always-file classes: save claim impossible and
	# cancelled with reason, file wins over default.
	for setting_class in ["presentation",
			"save_behaviour", "input_binding"]:
		var r: Dictionary = o.resolve(setting_class,
			"setting_" + setting_class, [
				{"source": "save", "value": "save_value",
					"sequence": 1},
				{"source": "compiled_default",
					"value": "default_value",
					"sequence": 1},
				{"source": "file", "value": "file_value",
					"sequence": 1}], "fortress_load")
		if str(r["winner_source"]) != "file" \
				or (r["cancelled"] as Array).size() != 1:
			fails += 1; lines.append("always file " + setting_class)
	# All 4 load paths resolve identically.
	for path in ["fortress_load", "reclaim_load",
			"adventure_load", "legends_load"]:
		var op = M.new()
		var rp: Dictionary = op.resolve("simulation",
			"temperature", sim_claims, path)
		if str(rp["winner_source"]) != "world_override" \
				or str(rp["value"]) != "world_on":
			fails += 1; lines.append("load path " + path)
	# Duplicate claims from 1 source break by printed
	# sequence, never list order.
	var dup: Dictionary = o.resolve("presentation",
		"volume", [
			{"source": "file", "value": 200,
				"sequence": 2},
			{"source": "file", "value": 100,
				"sequence": 1}], "fortress_load")
	if int(dup["value"]) != 200:
		fails += 1; lines.append("duplicate tie break")
	# Exemption ceiling, unknown class, source and load
	# path refused by name.
	if str(o.resolve("simulation", "x", sim_claims,
			"fortress_load", 2)["standing"]) \
			!= "rejected_exemption_ceiling" \
			or str(o.resolve("shadow", "x", sim_claims,
				"fortress_load")["standing"]) \
			!= "rejected_unknown_class" \
			or str(o.resolve("simulation", "x",
				[{"source": "shadow", "value": 1,
					"sequence": 1}],
				"fortress_load")["standing"]) \
			!= "rejected_unknown_source" \
			or str(o.resolve("simulation", "x", sim_claims,
				"shadow_path")["standing"]) \
			!= "rejected_unknown_load_path":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change nothing.
	var seen: Dictionary = o.observe("simulation",
		"temperature")
	var hidden: Dictionary = o.observe("simulation",
		"temperature", true)
	var seen2: Dictionary = o.observe("simulation",
		"temperature")
	if str(seen["value"]) != "world_on" \
			or hidden["value"] != null \
			or str(seen2["value"]) != "world_on" \
			or str(o.observe("simulation",
				"never_resolved")["standing"]) != "absent":
		fails += 1; lines.append("observe suppression")
	# Clone carries resolved values, source untouched.
	var cloned: Dictionary = o.clone_precedence()
	cloned["copy"].resolve("simulation", "temperature", [
		{"source": "file", "value": "copy_only",
			"sequence": 1}], "fortress_load")
	if str(cloned["standing"]) \
			!= "cloned_precedence_carried" \
			or str(o.observe("simulation",
				"temperature")["value"]) != "world_on":
		fails += 1; lines.append("clone precedence")
	# Later class row: full tuple accepted, incomplete
	# and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = ["file", "compiled_default"] \
			if field == "order" else "printed precedence row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["rank_rule"] = "rival rank rule"
	if str(o.add_class_row("later_class", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_class_row("later_class",
				tuple).get("standing", "")) \
			!= "rejected_duplicate_class" \
			or str(o.add_class_row("thin_class", {}).get(
				"standing", "")) \
			!= "rejected_incomplete_tuple" \
			or str(o.add_class_row("rival_class",
				rival).get("standing", "")) \
			!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later class rows")
	# Neighbour preserved: save materialisation 20.23.
	if not load(
			"res://scripts/save_materialisation_partition.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.23 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.24-config-save-precedence") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.24-config-save-precedence"))
	if reg.count("ID: VRF-20.23-save-materialisation-partition") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.23-save-materialisation-partition"))
	if fails == 0:
		print("Prompt 20.24 gate PASS PARTIAL fails=0 rows=5 sources=4 cells=20 impossible=6 load_paths=4 hazards_repaired=4 silent=none")
	else:
		print("Prompt 20.24 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
