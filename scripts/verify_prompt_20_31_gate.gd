extends SceneTree
## Prompt 20.31 gate PARTIAL: save-branch
## random-future correlation. 6 branch types,
## 6 stream classes, 36 cells, 4 impossible,
## 10 identical-inheritance cells, 3 hazards
## repaired, identical inputs replay identical
## simulation outcomes on every whole-folder
## branch, folder name, timing and load order
## change nothing, branching consumes zero
## draws, fork salt refused by name. Cited
## owners never re-owned. Interim rows behind
## the 1 open verification row; PARTIAL, no
## FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/save_branch_correlation.gd")
	if not M.validate().is_empty():
		fails += 1
		lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["branches"]) != 6 \
			or int(c["classes"]) != 6 \
			or int(c["cells"]) != 36 \
			or int(c["impossible"]) != 4 \
			or int(c["identical_cells"]) != 10 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or not bool(
				c["foreknowledge_faithful_hazard"]) \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for branch in ["autosave_rotation",
			"auto_backup", "backup_restore",
			"manual_copy", "shared_import",
			"seed_regeneration"]:
		for stream_class in ["worldgen", "history",
				"simulation_subsystem",
				"per_entity", "presentation",
				"interface"]:
			var r: Dictionary = M.row(branch,
				stream_class)
			if r.is_empty() \
					or not bool(r["interim"]) \
					or r["verify"] != [
						"VRF-20.31-save-branch-correlation"] \
					or str(r["distribution"]).is_empty() \
					or str(r["inheritance"]).is_empty() \
					or str(r["derivation_inputs"]).is_empty() \
					or str(r["foreknowledge"]).is_empty() \
					or str(r["feedback"]).is_empty() \
					or str(r["marker"]).is_empty() \
					or int(r["branch_draws"]) != 0:
				fails += 1
				lines.append("row %s %s"
					% [branch, stream_class])
	# Correlation rowed per branch type, uniform
	# for whole-folder branches, never unrowed
	# difference: simulation identical, generation
	# seed identical, presentation session
	# successor; seed regeneration impossible for
	# every played class.
	for branch in ["autosave_rotation",
			"auto_backup", "backup_restore",
			"manual_copy", "shared_import"]:
		if M.inheritance_of(branch,
					"simulation_subsystem") \
					!= "identical" \
				or M.inheritance_of(branch,
					"per_entity") != "identical" \
				or M.inheritance_of(branch,
					"worldgen") != \
					"seed identical, position discarded" \
				or M.inheritance_of(branch,
					"presentation") != \
					"no position inherited, session successor":
			fails += 1
			lines.append("inheritance " + branch)
	for stream_class in ["simulation_subsystem",
			"per_entity", "presentation",
			"interface"]:
		if M.inheritance_of("seed_regeneration",
				stream_class) != "impossible" \
				or bool(M.row("seed_regeneration",
					stream_class)["possible"]):
			fails += 1
			lines.append("seed regeneration "
				+ stream_class)
	if not M.row("shadow_branch",
				"worldgen").is_empty() \
			or not M.row("manual_copy",
				"shadow_class").is_empty():
		fails += 1; lines.append("shadow row exists")
	# Actions ruled per actor, never 1 blanket
	# flag. Fork-salting simulation or generation
	# streams is granted to nobody; presentation
	# decorrelation is the game alone.
	if bool(M.action_allowed("simulation_subsystem",
				"fork_salt", "game")["granted"]) \
			or bool(M.action_allowed("per_entity",
				"fork_salt", "player")["granted"]) \
			or bool(M.action_allowed("worldgen",
				"fork_salt", "game")["granted"]) \
			or not bool(M.action_allowed(
				"presentation", "fork_salt",
				"game")["granted"]) \
			or bool(M.action_allowed("presentation",
				"fork_salt", "player")["granted"]) \
			or not bool(M.action_allowed(
				"simulation_subsystem", "branch",
				"player")["granted"]) \
			or bool(M.action_allowed(
				"simulation_subsystem", "branch",
				"observer")["granted"]) \
			or bool(M.action_allowed(
				"simulation_subsystem",
				"regenerate_seed",
				"player")["granted"]) \
			or not bool(M.action_allowed("worldgen",
				"regenerate_seed",
				"player")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture save: stage 1 stream per class with
	# Prompt 20.30, draw mid-sequence, snapshot.
	# Every whole-folder branch of that snapshot,
	# loaded through Prompt 20.30 fate, must
	# replay the identical next 16 simulation and
	# per-entity draws under identical inputs.
	var Fate = load("res://scripts/rng_stream_fate.gd")
	var origin = Fate.new()
	var staged := [
		["world", "worldgen", 111],
		["hist", "history", 222],
		["sim", "simulation_subsystem", 333],
		["entity7", "per_entity", 444],
		["glyph", "presentation", 555],
		["menu", "interface", 666],
	]
	for entry in staged:
		origin.create_stream(entry[0], entry[1],
			entry[2])
	origin.draw_sequence("world", 100, 5)
	origin.draw_sequence("hist", 100, 5)
	origin.draw_sequence("sim", 100, 10)
	origin.draw_sequence("entity7", 50, 7)
	origin.draw_sequence("glyph", 8, 3)
	origin.draw_sequence("menu", 8, 3)
	var snapshot: Dictionary = \
		origin.snapshot_save()["snapshot"]
	var twin_sim: Array = origin.draw_sequence(
		"sim", 100, 16)["values"]
	var twin_entity: Array = origin.draw_sequence(
		"entity7", 50, 16)["values"]
	var owner = M.new()
	var branch_ids: Dictionary = {}
	for branch in ["autosave_rotation",
			"auto_backup", "backup_restore",
			"manual_copy", "shared_import"]:
		var made: Dictionary = owner.branch_snapshot(
			snapshot, branch, "region1", 1000, 1)
		if str(made["standing"]) != "branch_created" \
				or int(made["branch_draws"]) != 0 \
				or bool(made["salt_applied"]) \
				or not (made["dropped"] as Array) \
					.is_empty():
			fails += 1
			lines.append("branch " + branch)
		branch_ids[branch] = int(made["branch_id"])
		var loaded: Dictionary = owner.load_branch(
			int(made["branch_id"]), 999)
		var fate = loaded["fate_owner"]
		if not bool(loaded[
					"simulation_positions_unmoved"]) \
				or int(loaded[
					"load_draws_from_simulation"]) != 0 \
				or fate.position_of("sim") != 10 \
				or fate.position_of("entity7") != 7:
			fails += 1
			lines.append("branch load " + branch)
		if fate.draw_sequence("sim", 100, 16)["values"] \
					!= twin_sim \
				or fate.draw_sequence(
					"entity7", 50, 16)["values"] \
					!= twin_entity:
			fails += 1
			lines.append("branch replay " + branch)
	# Folder name, timing and load order are
	# excluded inputs: 2 manual copies differing
	# in all 3 replay identical sequences, and
	# renaming changes no position.
	var copy_a: Dictionary = owner.branch_snapshot(
		snapshot, "manual_copy", "region1", 1000, 1)
	var copy_b: Dictionary = owner.branch_snapshot(
		snapshot, "manual_copy",
		"renamed-later", 999999, 7)
	var fate_a = owner.load_branch(
		int(copy_a["branch_id"]), 42)["fate_owner"]
	var fate_b = owner.load_branch(
		int(copy_b["branch_id"]), 4242)["fate_owner"]
	var compared: Dictionary = owner.compare_branches(
		fate_a, fate_b, "sim", 100, 16)
	if not bool(compared["identical"]) \
			or compared["left_values"] != twin_sim:
		fails += 1
		lines.append("folder timing order %s"
			% str(compared))
	# Backup restore twice: neither silent replay
	# beyond the row nor silent reroll; both
	# restores replay the rowed identical future.
	for attempt in 2:
		var restored: Dictionary = \
			owner.branch_snapshot(snapshot,
				"backup_restore",
				"region1-00125-01-01", attempt, attempt)
		var fate_r = owner.load_branch(
			int(restored["branch_id"]),
			100 + attempt)["fate_owner"]
		if fate_r.draw_sequence("sim", 100, 16)[
				"values"] != twin_sim:
			fails += 1
			lines.append("backup restore %d"
				% attempt)
	# Divergent play diverges only through inputs:
	# 1 extra draw on 1 branch shifts that branch
	# alone; the sibling still replays the twin.
	var div_a = owner.load_branch(
		int(copy_a["branch_id"]), 42)["fate_owner"]
	var div_b = owner.load_branch(
		int(copy_b["branch_id"]), 42)["fate_owner"]
	div_a.draw("sim", 100)
	if div_a.draw_sequence("sim", 100, 15)["values"] \
				!= twin_sim.slice(1) \
			or div_b.draw_sequence(
				"sim", 100, 16)["values"] \
				!= twin_sim:
		fails += 1; lines.append("divergent play")
	# Branching consumes zero draws: the origin
	# snapshot positions are untouched by every
	# branch made above.
	if int(snapshot["sim"]["position"]) != 10 \
			or int(snapshot["entity7"]["position"]) != 7:
		fails += 1; lines.append("branching drew")
	# Seed regeneration: generation seeds retained,
	# every played stream dropped as impossible,
	# no simulation future inherited.
	var regen: Dictionary = owner.branch_snapshot(
		snapshot, "seed_regeneration", "", 0, 0)
	var regen_snapshot: Dictionary = regen["snapshot"]
	if (regen["dropped"] as Array).size() != 4 \
			or regen_snapshot.has("sim") \
			or regen_snapshot.has("entity7") \
			or not regen_snapshot.has("world") \
			or not regen_snapshot.has("hist") \
			or int(regen_snapshot["world"]["seed"]) \
				!= 111:
		fails += 1
		lines.append("seed regeneration %s"
			% str(regen))
	# Refusals by name: fork salt on simulation,
	# per-entity and generation streams on every
	# branch type; unknown branch and class.
	for branch in ["autosave_rotation",
			"backup_restore", "manual_copy",
			"shared_import", "seed_regeneration"]:
		for stream_class in [
				"simulation_subsystem",
				"per_entity", "worldgen",
				"history"]:
			if str(owner.attempt_fork_salt(
					stream_class, branch, 7)[
					"standing"]) \
					!= "rejected_fork_salt":
				fails += 1
				lines.append("salt %s %s"
					% [branch, stream_class])
	if str(owner.attempt_fork_salt("presentation",
				"manual_copy", 7)["standing"]) \
				!= "session_successor_only" \
			or str(owner.branch_snapshot(snapshot,
				"shadow_branch")["standing"]) \
				!= "rejected_unknown_branch" \
			or str(owner.load_branch(99999, 1)[
				"standing"]) \
				!= "rejected_unknown_branch_id" \
			or str(owner.attempt_fork_salt(
				"shadow_class", "manual_copy", 7)[
				"standing"]) \
				!= "rejected_unknown_class":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change
	# nothing.
	var seen: Dictionary = owner.observe()
	var hidden: Dictionary = owner.observe(true)
	var seen2: Dictionary = owner.observe()
	if int(seen["branch_count"]) != 10 \
			or not (hidden["rows"] as Array).is_empty() \
			or str(seen2["rows"]) != str(seen["rows"]):
		fails += 1
		lines.append("observe suppression %s"
			% str(seen))
	# Clone carries branches, source untouched.
	var cloned: Dictionary = owner.clone_correlation()
	cloned["copy"].branch_snapshot(snapshot,
		"manual_copy", "clone-only", 0, 0)
	if str(cloned["standing"]) \
				!= "cloned_correlation_carried" \
			or int(cloned["copy"].observe()[
				"branch_count"]) \
				!= int(owner.observe()[
					"branch_count"]) + 1:
		fails += 1; lines.append("clone correlation")
	# Later branch row: full tuple accepted,
	# incomplete and rival-vocabulary rows
	# refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed branch row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["inheritance"] = "rival inheritance"
	if str(owner.add_branch_row("later_branch",
				tuple).get("standing", "")) \
				!= "row_added" \
			or str(owner.add_branch_row(
				"later_branch", tuple).get(
				"standing", "")) \
				!= "rejected_duplicate_branch" \
			or str(owner.add_branch_row("thin_branch",
				{}).get("standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(owner.add_branch_row(
				"rival_branch", rival).get(
				"standing", "")) \
				!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later branch rows")
	# Neighbour preserved: RNG stream fate 20.30.
	if not load("res://scripts/rng_stream_fate.gd") \
			.validate().is_empty():
		fails += 1
		lines.append("neighbour 20.30 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.31-save-branch-correlation") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count(
			"ID: VRF-20.31-save-branch-correlation"))
	if reg.count("ID: VRF-20.30-rng-stream-fate") != 1:
		fails += 1
		lines.append("neighbour register row count %d"
			% reg.count(
			"ID: VRF-20.30-rng-stream-fate"))
	if fails == 0:
		print("Prompt 20.31 gate PASS PARTIAL fails=0 branches=6 classes=6 cells=36 impossible=4 identical=10 hazards_repaired=3 replay=identical branch_draws=0")
	else:
		print("Prompt 20.31 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
