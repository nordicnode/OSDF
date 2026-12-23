extends SceneTree
## Prompt 20.16 gate PARTIAL: seasonal autosave trigger
## phase and multi-season skip. 3 trigger rows, autosave
## consumer 1 of 15 capturing tick 0 of the firing date with
## the boundary wholly unprocessed, skip coalescing to
## exactly 1 autosave with no burst and no eviction, dated
## copy of the latest boundary only, interrupted writes
## never evicting a complete older backup, no private phase
## rules. Cited owners never re-owned. Interim rows behind
## the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/seasonal_autosave_trigger_phase.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 3 \
			or int(c["timed_triggers"]) != 2 \
			or int(c["seasonal_fires_per_year"]) != 4 \
			or int(c["yearly_fires_per_year"]) != 1 \
			or int(c["consumer_position"]) != 1 \
			or int(c["consumer_count"]) != 15 \
			or int(c["consumers_after"]) != 14 \
			or str(c["catch_up"]) != "coalesce_latest" \
			or bool(c["burst_allowed"]) \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for trigger in ["seasonal_autosave", "yearly_autosave",
			"initial_save"]:
		var r: Dictionary = M.row(trigger)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.16-autosave-trigger-phase"] \
				or int(r["phase_offset"]) != 0 \
				or int(r["consumer_position"]) != 1 \
				or int(r["consumers_before"]) != 0 \
				or str(r["clock"]).is_empty() \
				or str(r["inclusivity"]).is_empty() \
				or str(r["pause_fate"]).is_empty() \
				or str(r["speed_fate"]).is_empty() \
				or str(r["folder"]) \
					!= "active_save_in_place" \
				or str(r["eviction"]) \
					!= "none_copies_accumulate":
			fails += 1; lines.append("row " + trigger)
	if not M.row("semiannual_autosave").is_empty():
		fails += 1; lines.append("semiannual row exists")
	# Cited owners pinned, never re-owned.
	if str(M.row("seasonal_autosave")["cited_owner"]) != "20.1" \
			or str(M.row("seasonal_autosave")["naming_owner"]) \
				!= "20.2" \
			or str(M.row("seasonal_autosave")["ordering_owner"]) \
				!= "20.5" \
			or str(M.row("seasonal_autosave")["boundary_owner"]) \
				!= "14.11" \
			or M.row("seasonal_autosave")["firing_dates"] != [
				"1 Granite", "1 Hematite", "1 Limestone",
				"1 Moonstone"] \
			or int(M.row("seasonal_autosave")["period_ticks"]) \
				!= 100800 \
			or int(M.row("yearly_autosave")["period_ticks"]) \
				!= 403200:
		fails += 1; lines.append("cited owners")
	# Single boundary: exactly 1 autosave at tick 0 of the
	# firing date, 1 dated copy, nothing evicted.
	var o = M.new()
	var one: Dictionary = o.evaluate(100799, 100800, "SEASONAL")
	if str(one["standing"]) != "autosaved" \
			or int(one["autosaves"]) != 1 \
			or int(one["boundaries_crossed"]) != 1 \
			or int(one["boundary_tick"]) != 100800 \
			or one["copies"] != ["region1-01053-04-01"] \
			or not (one["evicted"] as Array).is_empty():
		fails += 1; lines.append("single boundary %s" % str(one))
	# Same boundary evaluated again: fired record stops a
	# second autosave; no boundary crossed inside a season.
	var again: Dictionary = o.evaluate(100800, 100900, "SEASONAL")
	if int(again["autosaves"]) != 0:
		fails += 1; lines.append("boundary refired")
	# Reload the boundary save: remaining 14 consumers fire
	# exactly once in total, autosave never re-fires.
	var reloaded: Dictionary = o.reload_boundary_save("region1")
	var reloaded2: Dictionary = o.reload_boundary_save("region1")
	if (reloaded["consumers_fired"] as Array).size() != 14 \
			or bool(reloaded["autosave_refired"]) \
			or not (reloaded2["consumers_fired"] as Array) \
				.is_empty():
		fails += 1; lines.append("reload exactly once")
	# Multi-season skip, every cause: 3 seasons crossed in
	# 1 gap coalesce to exactly 1 autosave and 1 dated copy
	# of the latest boundary, older copy survives by name.
	for cause in ["fast_forward", "load", "mode_return",
			"absence"]:
		var s = M.new()
		s.evaluate(0, 100800, "SEASONAL")
		var skip: Dictionary = s.evaluate(100800, 403200,
			"SEASONAL", cause)
		if int(skip["autosaves"]) != 1 \
				or int(skip["boundaries_crossed"]) != 3 \
				or int(skip["coalesced"]) != 2 \
				or int(skip["boundary_tick"]) != 403200 \
				or skip["copies"] != ["region1-01054-01-01"] \
				or s.surviving_saves() != ["region1",
					"region1-01053-04-01",
					"region1-01054-01-01"]:
			fails += 1
			lines.append("skip %s %s" % [cause, str(skip)])
	# Coincident season and year boundary: 1 autosave, not 2.
	var y = M.new()
	var year: Dictionary = y.evaluate(403199, 403200, "SEASONAL")
	if int(year["autosaves"]) != 1 \
			or int(year["boundaries_crossed"]) != 1:
		fails += 1; lines.append("coincident boundary")
	# Yearly mode crosses seasons silently, fires on Granite;
	# NONE never fires; pause consumes no boundary.
	var yy = M.new()
	if int(yy.evaluate(0, 302400, "YEARLY")["autosaves"]) != 0 \
			or int(yy.evaluate(302400, 403200, "YEARLY")[
				"autosaves"]) != 1 \
			or int(yy.evaluate(403200, 806400, "NONE")[
				"autosaves"]) != 0:
		fails += 1; lines.append("yearly and none modes")
	var p = M.new()
	var paused: Dictionary = p.evaluate(100799, 100800,
		"SEASONAL", "normal", true, true)
	var resumed: Dictionary = p.evaluate(100799, 100800,
		"SEASONAL")
	if int(paused["autosaves"]) != 0 \
			or int(resumed["autosaves"]) != 1:
		fails += 1; lines.append("pause fate")
	# Interrupted before commit at each pre-commit stage:
	# active save and older complete copy stay loadable,
	# nothing evicted, boundary can still autosave once.
	for stage in ["staging_write", "completeness_check",
			"commit_replace"]:
		var f = M.new()
		f.evaluate(0, 100800, "SEASONAL")
		var hit: Dictionary = f.interrupt_autosave(201600,
			stage)
		var retry: Dictionary = f.evaluate(100800, 201600,
			"SEASONAL")
		if str(hit["standing"]) != "interrupted_before_commit" \
				or not bool(hit["active_complete"]) \
				or int(hit["active_tick"]) != 100800 \
				or hit["older_copies_intact"] != [
					"region1-01053-04-01"] \
				or not (hit["evicted"] as Array).is_empty() \
				or int(retry["autosaves"]) != 1:
			fails += 1
			lines.append("interrupt %s %s" % [stage, str(hit)])
	# Interrupted during the dated copy: new active save is
	# complete, partial copy discarded and never listed,
	# older complete copy intact.
	var g = M.new()
	g.evaluate(0, 100800, "SEASONAL")
	var copy_hit: Dictionary = g.interrupt_autosave(201600,
		"dated_copy")
	if str(copy_hit["standing"]) \
			!= "copy_interrupted_partial_discarded" \
			or not bool(copy_hit["active_complete"]) \
			or bool(copy_hit["partial_listed"]) \
			or copy_hit["older_copies_intact"] != [
				"region1-01053-04-01"] \
			or g.surviving_saves() != ["region1",
				"region1-01053-04-01"]:
		fails += 1; lines.append("copy interrupt %s"
			% str(copy_hit))
	if str(g.interrupt_autosave(1, "sideways").get(
			"standing", "")) != "rejected_unknown_stage":
		fails += 1; lines.append("unknown stage")
	# No private rules: incomplete tuple, uncapped burst and
	# private phase rules are refused, named.
	var tuple := {
		"setting": "TEST:YES", "cited_owner": "20.1",
		"clock": "fortress_tick", "period_ticks": 33600,
		"firing_dates": ["1 Granite"], "phase_offset": 0,
		"captured_tick": "tick_0_of_firing_date",
		"boundary_state": "wholly_unprocessed",
		"consumer_position": 1,
		"inclusivity": "prev_tick < boundary <= new_tick",
		"pause_fate": "no_evaluation_while_paused",
		"speed_fate": "phase_independent_of_speed",
		"catch_up": "coalesce_latest",
		"folder": "active_save_in_place",
		"copy": "dated_copy_of_latest_boundary_only",
		"eviction": "none_copies_accumulate",
		"failure_order": ["staging_write",
			"completeness_check", "commit_replace",
			"dated_copy"],
	}
	var burst: Dictionary = tuple.duplicate(true)
	burst["catch_up"] = "burst"
	if str(o.add_trigger_row("later_trigger", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_trigger_row("later_trigger", tuple)
				.get("standing", "")) \
				!= "rejected_duplicate_trigger" \
			or str(o.add_trigger_row("thin_trigger", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_trigger_row("burst_trigger", burst)
				.get("standing", "")) \
				!= "rejected_uncapped_burst" \
			or str(o.private_phase_rule("seasonal_autosave")
				.get("standing", "")) \
				!= "rejected_private_phase_rule":
		fails += 1; lines.append("private rule refusals")
	# Neighbour preserved: commitment census 20.15 validates.
	if not load(
			"res://scripts/random_outcome_commitment_census.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.15 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.16-autosave-trigger-phase") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count("ID: VRF-20.16-autosave-trigger-phase"))
	if reg.count("ID: VRF-20.15-commitment") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.15-commitment"))
	if fails == 0:
		print("Prompt 20.16 gate PASS PARTIAL fails=0 rows=3 seasonal=4_per_year yearly=1_per_year consumer=1_of_15 captured=tick_0_unprocessed skip=coalesced_1 burst=refused eviction=none interrupt=older_backup_intact")
	else:
		print("Prompt 20.16 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
