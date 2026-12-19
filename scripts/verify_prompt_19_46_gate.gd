extends SceneTree
## Prompt 19.46 gate PARTIAL naming
## VERIFY-39.11-19-46-concurrency (and template owner
## 70.31). Two treaters and one supply stack on one
## patient in permuted orders, target changed
## mid-treatment; single consumption and the rowed
## winner asserted, with same-tick competition,
## permuted iteration, pause/save at step boundaries
## and queue re-entrancy as negative controls.
func _jobs() -> Array:
	return [
		{"job_id": 31, "treatment": "dressing",
			"part": "left_arm", "actor_id": 7,
			"tick": 10, "ready_tick": 10},
		{"job_id": 32, "treatment": "dressing",
			"part": "left_arm", "actor_id": 9,
			"tick": 10, "ready_tick": 10},
		{"job_id": 33, "treatment": "suturing",
			"part": "right_leg", "actor_id": 9,
			"tick": 10, "ready_tick": 10},
	]
func _fresh(O) -> Dictionary:
	return O.new_state(7, {"left_arm": "open",
		"right_leg": "open"}, 1)
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/treatment_atomicity.gd")
	var rows: Array = O.census()
	if rows.size() != 120:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	for r in rows:
		for k in ["operation_reader", "host",
				"actors", "processing_order_key",
				"read_basis", "atomic_unit",
				"observable_intermediates",
				"claim_unit", "claim_winner",
				"loser_fate", "queue_timing",
				"exactly_once", "stale_target_fate",
				"permutation_invariance",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	if O.HAZARDS.size() != 3:
		fails += 1
		print("FAIL hazards")
	# Same tick, one supply: job 31 wins the dressing
	# double dose by tie key; 32 queues double_dose;
	# 33 different part but supply reserved, queues
	# supply_shortage. Permuted order identical.
	var outcomes: Array = []
	for order in [_jobs(), [_jobs()[2], _jobs()[1],
			_jobs()[0]]]:
		var s := _fresh(O)
		var res: Dictionary = O.submit(s, order)
		outcomes.append([res, s["claims"].keys(),
			s["queue"].duplicate(), s["reserved"]])
		if not bool(res["31"].get("claimed", false)):
			fails += 1
			print("FAIL winner ", res)
		if str(res["32"].get("reason", "")) \
				!= "double_dose:left_arm":
			fails += 1
			print("FAIL loser ", res["32"])
		if str(res["33"].get("reason", "")) \
				!= "supply_shortage":
			fails += 1
			print("FAIL supply loser ", res["33"])
	if str(outcomes[0]) != str(outcomes[1]):
		fails += 1
		print("FAIL permutation ", outcomes)
	# Apply winner: exactly one consumption; second
	# apply refused; queued resubmit coalesces.
	var s := _fresh(O)
	O.submit(s, _jobs())
	var again: Dictionary = O.submit(s, [_jobs()[1]])
	if not bool(again["32"].get("coalesced", false)) \
			or s["queue"].count("32") != 1:
		fails += 1
		print("FAIL coalesce ", again, s["queue"])
	var applied: Dictionary = O.apply_claim(s, 31)
	if not bool(applied.get("ok", false)) \
			or int(s["consumed"]) != 1 \
			or int(s["supply_qty"]) != 0 \
			or s["applications"].size() != 1:
		fails += 1
		print("FAIL apply ", applied, s)
	if bool(O.apply_claim(s, 31).get("ok", true)):
		fails += 1
		print("FAIL double apply")
	# Both-apply different parts with supplies for
	# both: two applications, one consumption each.
	var s2: Dictionary = O.new_state(7,
		{"left_arm": "open", "right_leg": "open"}, 2)
	O.submit(s2, [_jobs()[0], _jobs()[2]])
	O.apply_claim(s2, 31)
	O.apply_claim(s2, 33)
	if s2["applications"].size() != 2 \
			or int(s2["consumed"]) != 2:
		fails += 1
		print("FAIL both apply ", s2)
	# Surgery claims whole part against dressing.
	var s3 := _fresh(O)
	var surg := {"job_id": 40,
		"treatment": "surgery", "part": "left_arm",
		"actor_id": 7, "tick": 10, "ready_tick": 10}
	var res3: Dictionary = O.submit(s3,
		[_jobs()[0], surg])
	if str(res3["40"].get("reason", "")) \
			!= "part_claimed:left_arm":
		fails += 1
		print("FAIL surgery exclusion ", res3)
	# Mid-treatment change: amputate claimed part,
	# claim cancelled, supply returned unconsumed,
	# release exactly once, apply refused.
	for change in ["amputated", "closed", "healed",
			"dead"]:
		var s4 := _fresh(O)
		O.submit(s4, [_jobs()[0]])
		var ch: Dictionary = O.change_target(s4,
			"left_arm", change)
		if ch["cancelled"] != ["31"] \
				or int(s4["reserved"]) != 0 \
				or int(s4["consumed"]) != 0 \
				or int(s4["supply_qty"]) != 1 \
				or s4["applications"].size() != 0:
			fails += 1
			print("FAIL stale ", change, s4)
		if bool(O.apply_claim(s4, 31) \
				.get("ok", true)) \
				or bool(O.cancel(s4, 31) \
					.get("ok", true)):
			fails += 1
			print("FAIL stale reapply ", change)
	# Save/load between claim and application
	# preserves claim exactly once.
	var s5 := _fresh(O)
	O.submit(s5, [_jobs()[0]])
	var loaded: Dictionary = O.load_state(
		O.save_state(s5))
	if loaded["claims"].size() != 1 \
			or int(loaded["reserved"]) != 1:
		fails += 1
		print("FAIL save/load claim ", loaded)
	O.apply_claim(loaded, 31)
	if int(loaded["consumed"]) != 1 \
			or loaded["applications"].size() != 1:
		fails += 1
		print("FAIL save/load apply ", loaded)
	# Cancel releases exactly once; unknown refused.
	var s6 := _fresh(O)
	O.submit(s6, [_jobs()[0]])
	if not bool(O.cancel(s6, 31).get("ok", false)) \
			or int(s6["reserved"]) != 0 \
			or bool(O.cancel(s6, 31) \
				.get("ok", true)):
		fails += 1
		print("FAIL cancel once ", s6)
	var bad: Dictionary = O.submit(s6, [
		{"job_id": 99, "treatment": "magic",
			"part": "left_arm", "actor_id": 1,
			"tick": 1, "ready_tick": 1}])
	if bool(bad["99"].get("ok", true)):
		fails += 1
		print("FAIL unknown treatment")
	# Wiring through health screen.
	var H = load("res://scripts/health_screen.gd")
	var wiring: Dictionary = \
		H.treatment_atomicity_census()
	if int(wiring.get("rows", 0)) != 120 \
			or str(wiring.get("verify_row", "")) \
				!= "VERIFY-39.11-19-46-concurrency":
		fails += 1
		print("FAIL wiring ", wiring)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-39.11-19-46-concurrency") \
			!= 1:
		fails += 1
		print("FAIL register row")
	print("verify_prompt_19_46_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size())
	quit(1 if fails > 0 else 0)
