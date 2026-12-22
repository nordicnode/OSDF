extends SceneTree
## Prompt 17.14 gate PARTIAL: unit-list state indicator
## suppresses secondary states with no recovery rule. 8 states
## x 7 opponents = 56 ordered rows (46 possible, 10 impossible
## printed), cleared winner recovers same tick with 0 latency,
## transient distress/threat interrupt a persistent winner
## inside dwell, other challengers wait out the 10-tick dwell,
## equal-rank tie-break by earliest onset then source id, sort
## by displayed state only, filter by any held state,
## suppression never alters the underlying held set. Interim
## behind the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_indicator_suppression.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["states"]) != 8 or int(c["rows"]) != 56 \
			or int(c["possible_rows"]) != 46 \
			or int(c["impossible_rows"]) != 10 \
			or int(c["hazards"]) != 4 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for claimant in M.STATES:
		for opponent in M.STATES:
			if claimant == opponent:
				continue
			var r: Dictionary = M.row(claimant, opponent)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-35.10-precedence"] \
					or str(r["template_cited"]) != "70.27" \
					or str(r["host_cited"]) != "17.10" \
					or str(r["tie_break_cited"]) != "14.5" \
					or str(r["suppression_scope"]) != "indicator_only":
				fails += 1
				lines.append("row " + claimant + "|" + opponent)
	if not M.row("idle", "idle").is_empty() \
			or not M.row("nope", "idle").is_empty():
		fails += 1; lines.append("self/unknown row")
	# Winners follow the cited order; impossible pairs printed.
	if str(M.row("distress", "strange_mood")["winner"]) != "strange_mood" \
			or str(M.row("idle", "unmet_need")["winner"]) != "unmet_need" \
			or bool(M.row("idle", "working")["possible"]) \
			or bool(M.row("blocked_intent", "idle")["possible"]):
		fails += 1; lines.append("winner/impossible rows")
	# Recovery: winner clears, next state surfaces same tick,
	# never a stale indicator.
	var owner = M.new()
	var r1: Dictionary = owner.update(["strange_mood", "unmet_need"], 100)
	if str(r1["displayed"]) != "strange_mood" \
			or (r1["suppressed"] as Array) != ["unmet_need"]:
		fails += 1; lines.append("initial winner %s" % str(r1))
	var r2: Dictionary = owner.update(["unmet_need"], 101)
	if str(r2["displayed"]) != "unmet_need" \
			or str(r2["how"]) != "recovered_immediately":
		fails += 1; lines.append("recovery %s" % str(r2))
	# Winner returns after the dwell: it surfaces again; inside
	# the dwell the recovered state holds, so no flicker.
	var r3a: Dictionary = owner.update(["strange_mood", "unmet_need"], 102)
	if str(r3a["displayed"]) != "unmet_need" \
			or str(r3a["how"]) != "dwell_holding":
		fails += 1; lines.append("return inside dwell %s" % str(r3a))
	var r3: Dictionary = owner.update(["strange_mood", "unmet_need"], 112)
	if str(r3["displayed"]) != "strange_mood":
		fails += 1; lines.append("winner returns %s" % str(r3))
	# Transient exemption: distress interrupts a persistent mood
	# inside dwell even though the cited order ranks mood
	# higher, so it is never hidden for its whole duration;
	# the mood is the named loser with a printed fate, and
	# surfaces again after the dwell (rotation).
	var r4: Dictionary = owner.update(
		["strange_mood", "distress", "unmet_need"], 113)
	if str(r4["displayed"]) != "distress" \
			or str(r4["how"]) != "transient_exemption":
		fails += 1; lines.append("mood vs distress %s" % str(r4))
	if "strange_mood" not in (r4["suppressed"] as Array) \
			or str(r4["loser_fate"]).is_empty():
		fails += 1; lines.append("mood loser fate %s" % str(r4))
	var r4b: Dictionary = owner.update(
		["strange_mood", "distress", "unmet_need"], 124)
	if str(r4b["displayed"]) != "strange_mood":
		fails += 1; lines.append("rotation back %s" % str(r4b))
	var owner2 = M.new()
	owner2.update(["military_duty", "blocked_intent"], 200)
	var r5: Dictionary = owner2.update(
		["military_duty", "blocked_intent", "distress"], 201)
	if str(r5["displayed"]) != "distress" \
			or str(r5["how"]) != "transient_exemption":
		fails += 1; lines.append("transient interrupt %s" % str(r5))
	var r6: Dictionary = owner2.update(
		["military_duty", "blocked_intent", "threat_response"], 202)
	if str(r6["displayed"]) != "threat_response":
		fails += 1; lines.append("threat interrupt %s" % str(r6))
	# Dwell: a non-transient challenger waits out 10 ticks.
	var owner3 = M.new()
	owner3.update(["blocked_intent", "unmet_need"], 300)
	var r7: Dictionary = owner3.update(
		["military_duty", "blocked_intent", "unmet_need"], 305)
	if str(r7["displayed"]) != "blocked_intent" \
			or str(r7["how"]) != "dwell_holding":
		fails += 1; lines.append("dwell holding %s" % str(r7))
	var r8: Dictionary = owner3.update(
		["military_duty", "blocked_intent", "unmet_need"], 310)
	if str(r8["displayed"]) != "military_duty" \
			or str(r8["how"]) != "dwell_satisfied":
		fails += 1; lines.append("dwell satisfied %s" % str(r8))
	# Sort follows displayed only; filter sees every held state;
	# underlying held set unchanged by suppression.
	if int(r8["sort_key_rank"]) != M.rank("military_duty") \
			or (r8["filter_membership"] as Array).size() != 3 \
			or not bool(r8["underlying_unchanged"]) \
			or (r8["held"] as Array).size() != 3:
		fails += 1; lines.append("sort/filter/underlying %s" % str(r8))
	# Empty held set shows nothing; unknown and impossible
	# combinations are refused, never silently resolved.
	var r9: Dictionary = owner3.update([], 311)
	if str(r9["displayed"]) != "" or str(r9["how"]) != "none_held":
		fails += 1; lines.append("none held %s" % str(r9))
	if str(owner3.update(["idle", "working"], 312)
			.get("standing", "")) != "rejected_impossible_pair" \
			or str(owner3.update(["nope"], 312)
			.get("standing", "")) != "rejected_unknown_state":
		fails += 1; lines.append("refusals")
	# Equal-rank tie-break: earliest onset, then source id,
	# independent of iteration order.
	var claimants := [
		{"state": "distress", "onset": 50, "source": "b"},
		{"state": "distress", "onset": 40, "source": "z"},
		{"state": "distress", "onset": 40, "source": "a"},
	]
	if str(M.resolve_claimants(claimants).get("source", "")) != "a" \
			or str(M.resolve_claimants(
				[claimants[2], claimants[0], claimants[1]])
				.get("source", "")) != "a" \
			or not M.resolve_claimants([]).is_empty():
		fails += 1; lines.append("tie-break")
	# Save/reload preserves displayed state and held set.
	var restored = M.new()
	restored.load_state(owner2.save_state())
	if restored.displayed != owner2.displayed \
			or restored.held != owner2.held:
		fails += 1; lines.append("save/reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/unit_list_indicator_suppression.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("flash in succession") \
			or not src.contains("No Job"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.13 owner still validates.
	var neighbour = load("res://scripts/dead_missing_scale.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.13 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-35.10-precedence") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-35.10-precedence"))
	if fails == 0:
		print("Prompt 17.14 gate PASS PARTIAL fails=0 rows=56 possible=46 impossible=10 recovery=0-latency")
	else:
		print("Prompt 17.14 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
