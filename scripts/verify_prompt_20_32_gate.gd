extends SceneTree
## Prompt 20.32 gate PARTIAL: autosave snapshot
## boundary. 5 state classes, 6 save instants,
## 30 cells, 5 impossible at the mid-operation
## instant, 25 deferred to the tick-boundary
## twin, queued work saved pending exactly
## once for every class, claim and job saved
## as 1 pair, consumed item never beside its
## product, timers on the tick basis, frame
## rate, menu path and list order change
## nothing. Cited owners never re-owned.
## Interim rows behind the 1 open verification
## row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/autosave_snapshot_boundary.gd")
	if not M.validate().is_empty():
		fails += 1
		lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["classes"]) != 5 \
			or int(c["instants"]) != 6 \
			or int(c["cells"]) != 30 \
			or int(c["impossible"]) != 5 \
			or int(c["deferred"]) != 25 \
			or int(c["saved_pending_cells"]) != 30 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for state_class in ["entities", "jobs",
			"claims", "deferred_queues", "timers"]:
		for instant in ["tick_boundary",
				"phase_boundary_entities_done",
				"phase_boundary_jobs_done",
				"phase_boundary_queues_drained",
				"mid_multi_step_operation",
				"paused_between_steps"]:
			var r: Dictionary = M.row(state_class,
				instant)
			if r.is_empty() \
					or not bool(r["interim"]) \
					or r["verify"] != [
						"VRF-20.32-autosave-snapshot-boundary"] \
					or str(r["capture"]).is_empty() \
					or str(r["queued_fate"]).is_empty() \
					or str(r["load_exactly_once"]).is_empty() \
					or str(r["feedback"]).is_empty() \
					or str(r["marker"]).is_empty():
				fails += 1
				lines.append("row %s %s"
					% [state_class, instant])
	# Only the tick boundary captures at its
	# instant; mid-operation capture is
	# impossible for every class, every other
	# instant defers to the boundary twin.
	for state_class in ["entities", "jobs",
			"claims", "deferred_queues", "timers"]:
		if bool(M.row(state_class,
				"tick_boundary")["deferred"]) \
				or not bool(M.row(state_class,
					"tick_boundary")["possible"]) \
				or bool(M.row(state_class,
					"mid_multi_step_operation")[
					"possible"]) \
				or str(M.row(state_class,
					"mid_multi_step_operation")[
					"queued_fate"]) != "impossible" \
				or str(M.row(state_class,
					"mid_multi_step_operation")[
					"deferred_fate"]) \
					!= "saved pending":
			fails += 1
			lines.append("boundary " + state_class)
	if not M.row("shadow_class",
				"tick_boundary").is_empty() \
			or not M.row("entities",
				"shadow_instant").is_empty():
		fails += 1; lines.append("shadow row exists")
	# Actions ruled per actor, never 1 blanket
	# flag. Capturing mid-tick is granted to
	# nobody; dropping queued work is the game
	# alone through the marker surface.
	if bool(M.action_allowed("capture_mid_tick",
				"game")["granted"]) \
			or bool(M.action_allowed(
				"capture_mid_tick",
				"player")["granted"]) \
			or not bool(M.action_allowed(
				"request_autosave",
				"game")["granted"]) \
			or bool(M.action_allowed(
				"request_autosave",
				"observer")["granted"]) \
			or not bool(M.action_allowed(
				"drop_queued_operation",
				"game")["granted"]) \
			or bool(M.action_allowed(
				"drop_queued_operation",
				"player")["granted"]):
		fails += 1; lines.append("action matrix")
	# Busy tick: autosave requested at every
	# instant yields the identical tick-boundary
	# twin. The half-applied working state (log
	# consumed, plank half-created, claim
	# released, queue half-drained, timer
	# frame-decremented) never enters a save.
	var world: Dictionary = M.stage_busy_tick()
	var twin: Dictionary = world["boundary"]
	var owner = M.new()
	for instant in ["tick_boundary",
			"phase_boundary_entities_done",
			"phase_boundary_jobs_done",
			"phase_boundary_queues_drained",
			"mid_multi_step_operation",
			"paused_between_steps"]:
		var made: Dictionary = owner.request_autosave(
			world, instant, 60, "esc", ["jobs",
			"entities"])
		if str(made["standing"]) != "snapshot_taken" \
				or made["snapshot"] != twin \
				or int(made["basis_tick"]) != 100 \
				or bool(made["torn_state_saved"]):
			fails += 1
			lines.append("snapshot " + instant)
		if instant == "mid_multi_step_operation" \
				and not bool(made[
					"impossible_at_instant"]):
			fails += 1
			lines.append("mid-operation possible")
		if instant == "tick_boundary" \
				and bool(made["deferred"]):
			fails += 1
			lines.append("boundary deferred")
		owner.complete_autosave(
			int(made["snapshot_id"]))
	# Frame rate, menu path and presentation
	# order are excluded inputs: 2 requests
	# differing in all 3 yield identical twins.
	var fast: Dictionary = owner.request_autosave(
		world, "phase_boundary_jobs_done", 240,
		"esc-menu", ["timers", "jobs", "entities"])
	owner.complete_autosave(int(fast["snapshot_id"]))
	var slow: Dictionary = owner.request_autosave(
		world, "paused_between_steps", 12,
		"autosave-pause", ["entities", "timers"])
	owner.complete_autosave(int(slow["snapshot_id"]))
	if fast["snapshot"] != slow["snapshot"] \
			or fast["snapshot"] != twin:
		fails += 1
		lines.append("frame menu order invariance")
	# Queue re-entrancy: a second request while
	# 1 autosave is pending coalesces, no second
	# copy enqueued.
	var first: Dictionary = owner.request_autosave(
		world, "tick_boundary")
	var second: Dictionary = owner.request_autosave(
		world, "tick_boundary")
	if str(second["standing"]) \
				!= "coalesced_pending_autosave" \
			or bool(second["second_copy_enqueued"]) \
			or int(second["snapshot_id"]) \
				!= int(first["snapshot_id"]):
		fails += 1; lines.append("re-entrancy")
	owner.complete_autosave(int(first["snapshot_id"]))
	# Load: queued work pending exactly once,
	# claim paired with its job, consumed item
	# present without its product, timer on the
	# saved tick basis, nothing applied at load.
	var loaded: Dictionary = owner.load_snapshot(
		twin)
	var loaded_world: Dictionary = loaded["world"]
	var queue_ids: Array[String] = []
	for op in loaded_world["queue"]:
		queue_ids.append(str(op["id"]))
	if queue_ids != ["op1", "op2"] \
			or int(loaded_world[
				"applied_at_load"]) != 0 \
			or not (loaded_world["claims"]
				as Dictionary).has("claim1") \
			or str(loaded_world["jobs"]["job1"][
				"claim"]) != "claim1" \
			or str(loaded_world["claims"]["claim1"][
				"job"]) != "job1" \
			or "log1" not in loaded_world["items"] \
			or not (loaded_world["products"]
				as Array).is_empty() \
			or int(loaded_world["timers"]["timer1"][
				"remaining_ticks"]) != 5 \
			or int(loaded_world["timers"]["timer1"][
				"basis_tick"]) != 100:
		fails += 1
		lines.append("load state %s"
			% str(loaded_world))
	# Apply after load exactly once: log consumed,
	# 1 plank produced, claim released with its
	# job pairing cleared, queue empty. A second
	# drain duplicates nothing.
	var applied: Dictionary = owner.apply_queue(
		loaded_world)
	var again: Dictionary = owner.apply_queue(
		loaded_world)
	if applied["applied"] != ["op1", "op2"] \
			or not (again["applied"]
				as Array).is_empty() \
			or "log1" in loaded_world["items"] \
			or loaded_world["products"] != ["plank1"] \
			or (loaded_world["claims"]
				as Dictionary).has("claim1") \
			or str(loaded_world["jobs"]["job1"][
				"claim"]) != "" \
			or not (loaded_world["queue"]
				as Array).is_empty():
		fails += 1
		lines.append("apply exactly once %s"
			% str(loaded_world))
	# Same-tick competition: winner by processing
	# order key, losers released with no job and
	# no claim, presentation permutation changes
	# no winner.
	var candidates := [
		{"id": "dwarf9", "tick": 100, "sequence": 3},
		{"id": "dwarf7", "tick": 100, "sequence": 1},
		{"id": "dwarf8", "tick": 100, "sequence": 2},
	]
	var resolved: Dictionary = M.resolve_claims(
		candidates)
	var permuted: Dictionary = M.resolve_claims(
		[candidates[2], candidates[0],
		candidates[1]])
	if str(resolved["winner"]) != "dwarf7" \
			or resolved["losers"] \
				!= ["dwarf8", "dwarf9"] \
			or str(permuted["winner"]) != "dwarf7" \
			or str(M.resolve_claims([])[
				"standing"]) \
				!= "no_competing_claim":
		fails += 1
		lines.append("claim competition %s"
			% str(resolved))
	# Torn capture refused by name at every
	# non-boundary instant; boundary capture is
	# the twin alone.
	for instant in ["phase_boundary_entities_done",
			"mid_multi_step_operation",
			"paused_between_steps"]:
		if str(owner.attempt_torn_capture(world,
					instant)["standing"]) \
					!= "rejected_torn_capture":
			fails += 1
			lines.append("torn capture " + instant)
	if owner.attempt_torn_capture(world,
			"tick_boundary")["snapshot"] != twin \
			or str(owner.request_autosave(world,
				"shadow_instant")["standing"]) \
				!= "rejected_unknown_instant":
		fails += 1; lines.append("torn refusals")
	# Dropped operation only with its marker,
	# never silent; unknown operation refused.
	var drop_world: Dictionary = owner.load_snapshot(
		twin)["world"]
	if str(owner.drop_operation(drop_world,
				"op1")["standing"]) \
				!= "rejected_unmarked_drop" \
			or str(owner.drop_operation(drop_world,
				"op9", "player cancelled")[
				"standing"]) \
				!= "rejected_unknown_operation":
		fails += 1; lines.append("unmarked drop")
	var dropped: Dictionary = owner.drop_operation(
		drop_world, "op1", "player cancelled order")
	if str(dropped["standing"]) \
				!= "dropped_with_marker" \
			or (drop_world["queue"] as Array).size() \
				!= 1 \
			or str(drop_world["dropped"][0][
				"marker"]) \
				!= "player cancelled order":
		fails += 1; lines.append("marked drop")
	# Observation and display suppression change
	# nothing.
	var seen: Dictionary = owner.observe()
	var hidden: Dictionary = owner.observe(true)
	var seen2: Dictionary = owner.observe()
	if int(seen["snapshot_count"]) != 9 \
			or not (hidden["rows"] as Array).is_empty() \
			or str(seen2["rows"]) != str(seen["rows"]):
		fails += 1
		lines.append("observe suppression %s"
			% str(seen))
	# Clone carries snapshots, source untouched.
	var cloned: Dictionary = owner.clone_boundary()
	cloned["copy"].complete_autosave(
		cloned["copy"].pending_snapshot_id)
	cloned["copy"].request_autosave(world,
		"tick_boundary")
	if str(cloned["standing"]) \
				!= "cloned_boundary_carried" \
			or int(cloned["copy"].observe()[
				"snapshot_count"]) \
				!= int(owner.observe()[
					"snapshot_count"]) + 1:
		fails += 1; lines.append("clone boundary")
	# Later boundary row: full tuple accepted,
	# incomplete and rival-vocabulary rows
	# refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed boundary row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["capture"] = "rival capture"
	if str(owner.add_boundary_row("later_class",
				tuple).get("standing", "")) \
				!= "row_added" \
			or str(owner.add_boundary_row(
				"later_class", tuple).get(
				"standing", "")) \
				!= "rejected_duplicate_class" \
			or str(owner.add_boundary_row("thin_class",
				{}).get("standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(owner.add_boundary_row(
				"rival_class", rival).get(
				"standing", "")) \
				!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later boundary rows")
	# Neighbour preserved: save-branch
	# correlation 20.31.
	if not load(
			"res://scripts/save_branch_correlation.gd") \
			.validate().is_empty():
		fails += 1
		lines.append("neighbour 20.31 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.32-autosave-snapshot-boundary") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count(
			"ID: VRF-20.32-autosave-snapshot-boundary"))
	if reg.count(
			"ID: VRF-20.31-save-branch-correlation") != 1:
		fails += 1
		lines.append("neighbour register row count %d"
			% reg.count(
			"ID: VRF-20.31-save-branch-correlation"))
	if fails == 0:
		print("Prompt 20.32 gate PASS PARTIAL fails=0 classes=5 instants=6 cells=30 impossible=5 deferred=25 saved_pending=30 hazards_repaired=3 twin=identical exactly_once=1")
	else:
		print("Prompt 20.32 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
