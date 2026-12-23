extends SceneTree
## Prompt 20.30 gate PARTIAL: RNG stream fate at
## save/load. 6 stream classes, 4 boundary events,
## 24 cells, 4 impossible, 3 hazards repaired,
## simulation positions restore with zero load
## draws, reload outcome-neutral against the
## uninterrupted twin, interface perturbation
## during load moves no simulation position. Cited
## owners never re-owned. Interim rows behind the
## 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/rng_stream_fate.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 6 or int(c["boundaries"]) != 4 \
			or int(c["cells"]) != 24 \
			or int(c["impossible"]) != 4 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for stream_class in ["worldgen", "history",
			"simulation_subsystem", "per_entity",
			"presentation", "interface"]:
		var r: Dictionary = M.row(stream_class)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.30-rng-stream-fate"] \
				or str(r["distribution"]).is_empty() \
				or "zero" not in str(
					r["load_draw_count"]) \
				or str(r["reload_consequence"]).is_empty() \
				or str(r["reroll_reseed"]).is_empty() \
				or str(r["feedback"]).is_empty() \
				or str(r["marker"]).is_empty():
			fails += 1; lines.append("row " + stream_class)
		for boundary in ["save", "load",
				"autosave_rotation", "mode_transfer"]:
			var cell: Dictionary = M.cell(
				stream_class, boundary)
			if cell.is_empty() \
					or str(cell["reason"]).is_empty() \
					or str(cell["fate"]).is_empty() \
					or int(cell[
						"load_draws_from_simulation"]) != 0:
				fails += 1
				lines.append("cell %s %s"
					% [stream_class, boundary])
	if bool(M.cell("worldgen",
				"autosave_rotation")["possible"]) \
			or bool(M.cell("worldgen",
				"mode_transfer")["possible"]) \
			or bool(M.cell("history",
				"autosave_rotation")["possible"]) \
			or bool(M.cell("history",
				"mode_transfer")["possible"]) \
			or str(M.cell("simulation_subsystem",
				"load")["fate"]) \
				!= "position serialised" \
			or str(M.cell("per_entity",
				"autosave_rotation")["fate"]) \
				!= "position serialised" \
			or str(M.cell("presentation",
				"load")["fate"]) \
				!= "reseeded from named source" \
			or str(M.cell("worldgen",
				"save")["fate"]) \
				!= "seed serialised, position discarded":
		fails += 1; lines.append("impossible cells and fates")
	if not M.row("shadow_class").is_empty() \
			or not M.cell("worldgen",
				"shadow_boundary").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	# Simulation reseed and load perturbation are
	# granted to nobody; presentation reseed is the
	# game alone.
	if bool(M.action_allowed("simulation_subsystem",
				"reseed", "game")["granted"]) \
			or bool(M.action_allowed("per_entity",
				"perturb_during_load",
				"player")["granted"]) \
			or bool(M.action_allowed("worldgen",
				"serialise_position",
				"game")["granted"]) \
			or not bool(M.action_allowed("presentation",
				"reseed", "game")["granted"]) \
			or bool(M.action_allowed("presentation",
				"reseed", "player")["granted"]) \
			or not bool(M.action_allowed("interface",
				"perturb_during_load",
				"player")["granted"]) \
			or bool(M.action_allowed(
				"simulation_subsystem", "draw",
				"observer")["granted"]) \
			or not bool(M.action_allowed(
				"simulation_subsystem", "observe",
				"observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture twin: stage 1 stream per class, draw
	# mid-sequence, snapshot, then compare the next
	# 16 simulation and per-entity draws after load
	# against the uninterrupted twin.
	var twin = M.new()
	var staged := [
		["world", "worldgen", 111],
		["hist", "history", 222],
		["sim", "simulation_subsystem", 333],
		["entity7", "per_entity", 444],
		["glyph", "presentation", 555],
		["menu", "interface", 666],
	]
	for entry in staged:
		if str(twin.create_stream(entry[0], entry[1],
				entry[2])["standing"]) \
				!= "stream_staged":
			fails += 1
			lines.append("stage %s" % str(entry))
	twin.draw_sequence("world", 100, 5)
	twin.draw_sequence("hist", 100, 5)
	twin.draw_sequence("sim", 100, 10)
	twin.draw_sequence("entity7", 50, 7)
	twin.draw_sequence("glyph", 8, 3)
	twin.draw_sequence("menu", 8, 3)
	var saved: Dictionary = twin.snapshot_save()
	if str(saved["standing"]) != "snapshot_saved" \
			or int(saved["reseeded"]) != 0:
		fails += 1; lines.append("snapshot save")
	var snapshot: Dictionary = saved["snapshot"]
	# Snapshot fates printed per class.
	if str(snapshot["sim"]["fate"]) \
				!= "position serialised" \
			or int(snapshot["sim"]["position"]) != 10 \
			or str(snapshot["world"]["fate"]) \
				!= "seed serialised, position discarded" \
			or snapshot["world"].has("position") \
			or str(snapshot["glyph"]["fate"]) \
				!= "discarded, successor derived" \
			or snapshot["glyph"].has("state"):
		fails += 1; lines.append("snapshot fates %s"
			% str(snapshot))
	# Uninterrupted twin continuation.
	var twin_sim: Array = twin.draw_sequence(
		"sim", 100, 16)["values"]
	var twin_entity: Array = twin.draw_sequence(
		"entity7", 50, 16)["values"]
	# Loaded copy, interface perturbed hard during
	# load: simulation positions must not move and
	# the next draws must equal the twin exactly.
	var loaded = M.new()
	var load_result: Dictionary = loaded.load_snapshot(
		snapshot, 999, 25)
	if str(load_result["standing"]) \
				!= "snapshot_loaded" \
			or not bool(load_result[
				"simulation_positions_unmoved"]) \
			or int(load_result[
				"load_draws_from_simulation"]) != 0 \
			or int(load_result[
				"interface_perturbations_applied"]) != 50:
		fails += 1; lines.append("load result %s"
			% str(load_result))
	if loaded.position_of("sim") != 10 \
			or loaded.position_of("entity7") != 7 \
			or loaded.position_of("world") != 0:
		fails += 1; lines.append("restored positions")
	var loaded_sim: Array = loaded.draw_sequence(
		"sim", 100, 16)["values"]
	var loaded_entity: Array = loaded.draw_sequence(
		"entity7", 50, 16)["values"]
	if loaded_sim != twin_sim \
			or loaded_entity != twin_entity:
		fails += 1; lines.append("twin divergence sim %s vs %s"
			% [str(loaded_sim), str(twin_sim)])
	# Second load of the same snapshot with a
	# different session seed: simulation sequence
	# identical again, presentation successor
	# derived from the named source only.
	var loaded2 = M.new()
	loaded2.load_snapshot(snapshot, 4242, 0)
	if loaded2.draw_sequence("sim", 100, 16)["values"] \
			!= twin_sim:
		fails += 1; lines.append("second load divergence")
	# Autosave rotation is the same save boundary:
	# snapshot again mid-sequence, load, twin holds.
	var rotated: Dictionary = loaded.snapshot_save()
	var loaded3 = M.new()
	loaded3.load_snapshot(rotated["snapshot"], 7, 10)
	var twin_next: Array = loaded.draw_sequence(
		"sim", 100, 8)["values"]
	if loaded3.draw_sequence("sim", 100, 8)["values"] \
			!= twin_next:
		fails += 1; lines.append("autosave rotation divergence")
	# Mode transfer carries simulation positions.
	var before_transfer: int = loaded3.position_of("sim")
	var transfer: Dictionary = loaded3.mode_transfer(13)
	if str(transfer["standing"]) != "mode_transferred" \
			or not bool(transfer[
				"simulation_positions_unmoved"]) \
			or loaded3.position_of("sim") \
				!= before_transfer:
		fails += 1; lines.append("mode transfer")
	# Refusals by name: unrowed load draw, simulation
	# and generation reseed, unknown stream and
	# class, duplicate stream, bound at or below 0.
	var sim_pos: int = loaded3.position_of("sim")
	if str(loaded3.attempt_load_draw("sim")[
				"standing"]) \
				!= "rejected_unrowed_load_draw" \
			or loaded3.position_of("sim") != sim_pos \
			or str(loaded3.attempt_reseed("sim", 1)[
				"standing"]) != "rejected_reseed" \
			or str(loaded3.attempt_reseed("world", 1)[
				"standing"]) != "rejected_reseed" \
			or str(loaded3.attempt_reseed("glyph", 1)[
				"standing"]) \
				!= "reseeded_named_source" \
			or str(loaded3.draw("shadow", 10)[
				"standing"]) \
				!= "rejected_unknown_stream" \
			or str(loaded3.draw("sim", 0)[
				"standing"]) != "rejected_bound" \
			or str(loaded3.draw("sim", -5)[
				"standing"]) != "rejected_bound" \
			or str(loaded3.create_stream("sim",
				"simulation_subsystem", 1)[
				"standing"]) \
				!= "rejected_duplicate_stream" \
			or str(loaded3.create_stream("new",
				"shadow_class", 1)["standing"]) \
				!= "rejected_unknown_class":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change
	# nothing.
	var seen: Dictionary = loaded3.observe()
	var hidden: Dictionary = loaded3.observe(true)
	var seen2: Dictionary = loaded3.observe()
	if int(seen["stream_count"]) != 6 \
			or not (hidden["rows"] as Array).is_empty() \
			or str(seen2["rows"]) != str(seen["rows"]):
		fails += 1; lines.append("observe suppression")
	# Clone carries streams, source untouched.
	var cloned: Dictionary = loaded3.clone_fate()
	cloned["copy"].draw_sequence("sim", 100, 4)
	if str(cloned["standing"]) \
				!= "cloned_fate_carried" \
			or cloned["copy"].position_of("sim") \
				!= loaded3.position_of("sim") + 4:
		fails += 1; lines.append("clone fate")
	# Later stream row: full tuple accepted,
	# incomplete and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed stream row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["save_fate"] = "rival fate"
	if str(loaded3.add_stream_row("later_class",
				tuple).get("standing", "")) \
				!= "row_added" \
			or str(loaded3.add_stream_row("later_class",
				tuple).get("standing", "")) \
				!= "rejected_duplicate_class" \
			or str(loaded3.add_stream_row("thin_class",
				{}).get("standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(loaded3.add_stream_row("rival_class",
				rival).get("standing", "")) \
				!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later stream rows")
	# Neighbour preserved: loaded aid rebinding 20.28.
	if not load(
			"res://scripts/loaded_aid_rebinding.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.28 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.30-rng-stream-fate") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count("ID: VRF-20.30-rng-stream-fate"))
	if reg.count(
			"ID: VRF-20.28-loaded-aid-rebinding") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count(
			"ID: VRF-20.28-loaded-aid-rebinding"))
	if fails == 0:
		print("Prompt 20.30 gate PASS PARTIAL fails=0 classes=6 boundaries=4 cells=24 impossible=4 hazards_repaired=3 twin=identical load_draws=0")
	else:
		print("Prompt 20.30 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
