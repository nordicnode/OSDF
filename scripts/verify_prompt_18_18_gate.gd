extends SceneTree
## Prompt 18.18 gate PARTIAL: job input and worker
## identity through transformation, substitution and
## possession. 5 participant classes crossed with 9
## transitions gives 45 rows, 19 impossible printed,
## with the full Prompt 70.29 tuple cited and host
## Prompt 18.8 cited, never restated. Genuine anchors:
## job item lost or destroyed and misplaced cancel
## with a reason, forbidding clears hauling jobs, a
## mood stops work, claims a workshop and kicks out
## its user, a possessed mood grants no experience,
## ghosts return and ghost job continuation is a bug.
## Engine legs bind, follow heirs, fork, re-point,
## refuse forbidden and namesake substitution, suspend
## against tombstones, cancel, go live unassigned,
## refuse ghost and mood credit, resolve same-tick
## order, and save and reload. Heir and fate rulings
## are interim behind the 1 open verification row;
## PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_participant_identity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["participants"]) != 5 or int(c["transitions"]) != 9 \
			or int(c["rows"]) != 45 \
			or int(c["impossible_rows"]) != 19 \
			or int(c["hazards"]) != 3 or int(c["surfaces"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5 \
			or str(c["host_owner"]) != "18.8" \
			or str(c["template_owner"]) != "70.29" \
			or int(c["tombstone_hold_ticks"]) != 1200 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var participants := ["claimed_input", "worker",
		"bound_workshop", "bound_container", "bound_target"]
	var transitions := ["consumed", "transformed", "split",
		"substituted", "possessed", "killed", "ghosted",
		"player_control", "destroyed"]
	for p in participants:
		for t in transitions:
			var r: Dictionary = M.row(p, t)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-37.25-identity"] \
					or str(r["host_cited"]) != "18.8" \
					or str(r["template_cited"]) != "70.29":
				fails += 1; lines.append("row " + p + "/" + t)
	if str(M.row("claimed_input", "transformed")["job_fate"]) != "follow_heir" \
			or str(M.row("claimed_input", "split")["fate"]) != "fork" \
			or str(M.row("claimed_input", "substituted")["job_fate"]) != "re_point_same_job" \
			or str(M.row("claimed_input", "consumed")["job_fate"]) != "suspend_against_tombstone" \
			or str(M.row("worker", "possessed")["job_fate"]) != "job_cancelled_with_notice" \
			or str(M.row("worker", "killed")["job_fate"]) != "job_live_unassigned" \
			or str(M.row("worker", "ghosted")["job_fate"]) != "job_live_unassigned" \
			or str(M.row("worker", "player_control")["fate"]) != "follow" \
			or str(M.row("bound_workshop", "substituted")["job_fate"]) != "cancel_and_re_mint" \
			or str(M.row("claimed_input", "ghosted")["fate"]) != "impossible":
		fails += 1; lines.append("row fates")
	if not M.row("unknown", "consumed").is_empty() \
			or not M.row("worker", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Engine: bind by stable id; namesake never inherits.
	var o = M.new()
	var j1 := int(o.bind({"claimed_input": "item-1",
		"worker": "worker-1",
		"bound_workshop": "shop-1"})["job_id"])
	if str(o.consume_input(j1, "item-1-namesake").get(
			"standing", "")) != "rejected_unclaimed_substitute":
		fails += 1; lines.append("namesake consume")
	# Transformed input: job follows the 1 named heir,
	# shown as successor; heir transforms again and the
	# chain follows with predecessor pointers.
	var followed: Dictionary = o.apply_transition(
		j1, "claimed_input", "transformed", "item-2")
	if str(followed.get("standing", "")) != "follow_heir" \
			or str(followed.get("shown_as", "")) != "successor":
		fails += 1; lines.append("follow heir %s" % str(followed))
	o.apply_transition(j1, "claimed_input", "transformed", "item-3")
	if str(o.job_state(j1)["bindings"]["claimed_input"]) != "item-3" \
			or str(o.job_state(j1)["predecessors"]["item-3"]) != "item-2":
		fails += 1; lines.append("heir chain")
	if str(o.consume_input(j1, "item-2").get(
			"standing", "")) != "rejected_unclaimed_substitute" \
			or str(o.consume_input(j1, "item-3").get(
			"standing", "")) != "consumed_claimed_input":
		fails += 1; lines.append("consume heir only")
	# Substitution re-points the same job; a forbidden
	# substitute is refused, so no laundering.
	if str(o.apply_transition(j1, "claimed_input",
			"substituted", "item-4", true).get(
			"standing", "")) != "rejected_forbidden_substitute":
		fails += 1; lines.append("forbidden substitute")
	var repointed: Dictionary = o.apply_transition(
		j1, "claimed_input", "substituted", "item-4")
	if str(repointed.get("standing", "")) != "re_point_same_job" \
			or int(repointed.get("job_id", -1)) != j1:
		fails += 1; lines.append("re-point same job")
	# Retired identity never reissued as an heir.
	if str(o.apply_transition(j1, "claimed_input",
			"substituted", "item-1").get(
			"standing", "")) != "rejected_retired_heir":
		fails += 1; lines.append("retired heir")
	# Completion credits the named worker only.
	if str(o.complete(j1, "worker-1-ghost").get(
			"standing", "")) != "rejected_credit_form" \
			or str(o.complete(j1, "worker-1").get(
			"standing", "")) != "completed_credited":
		fails += 1; lines.append("credit named worker")
	# Possessed worker: job cancels with notice, mood
	# gets no credit, claim released.
	var j2 := int(o.bind({"claimed_input": "item-9",
		"worker": "worker-2"})["job_id"])
	var possessed: Dictionary = o.apply_transition(
		j2, "worker", "possessed")
	if str(possessed.get("standing", "")) != "job_cancelled_with_notice" \
			or not bool(possessed.get("claim_released", false)) \
			or str(o.complete(j2, "worker-2").get(
			"standing", "")) != "rejected_credit_form":
		fails += 1; lines.append("possessed worker")
	# Killed then ghosted worker: job live unassigned,
	# ghost never credited or continuing it.
	var j3 := int(o.bind({"claimed_input": "item-10",
		"worker": "worker-3"})["job_id"])
	if str(o.apply_transition(j3, "worker", "killed").get(
			"standing", "")) != "job_live_unassigned" \
			or str(o.job_state(j3)["state"]) != "live_unassigned":
		fails += 1; lines.append("killed worker")
	var j4 := int(o.bind({"claimed_input": "item-11",
		"worker": "worker-4"})["job_id"])
	o.apply_transition(j4, "worker", "ghosted")
	if str(o.complete(j4, "worker-4").get(
			"standing", "")) != "rejected_credit_form":
		fails += 1; lines.append("ghost credit")
	# Transformed worker suspends against tombstone;
	# bound expiry cancels with notice, never silently.
	var j5 := int(o.bind({"claimed_input": "item-12",
		"worker": "worker-5"})["job_id"])
	var suspended: Dictionary = o.apply_transition(
		j5, "worker", "transformed")
	if str(suspended.get("standing", "")) != "suspend_against_tombstone" \
			or int(suspended.get("suspended_until", -1)) != 1200 \
			or str(suspended.get("marker", "")) != "suspended_tombstone":
		fails += 1; lines.append("transformed worker")
	var obs: Dictionary = o.observe(j5)
	if str(obs["state"]) != "suspended_tombstone":
		fails += 1; lines.append("observe side effect")
	var adv: Dictionary = o.advance(1200)
	if not (adv["cancelled"] as Array).has(j5) \
			or str(o.job_state(j5)["state"]) != "cancelled":
		fails += 1; lines.append("tombstone bound %s" % str(adv))
	# Same tick: worker killed resolves before input
	# substitution, so the job ends unassigned and the
	# substitution still names its heir exactly once.
	var j6 := int(o.bind({"claimed_input": "item-13",
		"worker": "worker-6"})["job_id"])
	var batch: Dictionary = o.apply_same_tick(j6, [
		{"participant": "claimed_input",
			"transition": "substituted", "heir_id": "item-14"},
		{"participant": "worker", "transition": "killed"},
	])
	var results: Array = batch["results"]
	if str(results[0].get("standing", "")) != "job_live_unassigned" \
			or str(results[1].get("standing", "")) != "re_point_same_job":
		fails += 1; lines.append("same tick order %s" % str(results))
	# Impossible combinations print, never omitted.
	if str(o.apply_transition(j6, "claimed_input",
			"possessed").get("standing", "")) != "impossible_printed":
		fails += 1; lines.append("impossible printed")
	# Save and reload preserve jobs, retired ids, tick
	# and the id counter with no reuse.
	var restored = M.new()
	restored.load_state(o.save_state())
	if int(restored.tick) != 1200 \
			or str(restored.job_state(j6)["bindings"]["claimed_input"]) != "item-14":
		fails += 1; lines.append("save reload")
	var j7 := int(restored.bind({"worker": "worker-7"})["job_id"])
	if j7 <= j6:
		fails += 1; lines.append("id reuse after reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/job_participant_identity.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-37.25-identity"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: host 18.8, previous 18.17.
	if not load("res://scripts/job_identity.gd").validate().is_empty():
		fails += 1; lines.append("host 18.8 validate")
	if not load("res://scripts/blocked_job_override_precedence.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.17 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-37.25-identity") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-37.25-identity"))
	if fails == 0:
		print("Prompt 18.18 gate PASS PARTIAL fails=0 participants=5 transitions=9 rows=45 impossible=19 hazards=3 surfaces=4")
	else:
		print("Prompt 18.18 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
