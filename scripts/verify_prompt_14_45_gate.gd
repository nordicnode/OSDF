extends SceneTree
## Prompt 14.45 gate PASS PARTIAL VERIFY-215-01-F18-14-45-tiebreak
const Owner = preload("res://scripts/tie_break_distribution.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["uniform_distribution_evidenced", "positional_bias_bound_evidenced", "starvation_bound_evidenced", "pity_correction_evidenced", "draw_count_per_tie_evidenced", "reroll_surface_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["job_auction_evidenced", "job_heap_cap_2000_evidenced", "job_highest_value_wins_evidenced", "job_equal_tie_heap_mechanics_evidenced", "assignment_application_100_tick_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for c in Owner.CLASSES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(c, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + f)
			if row["reachable"]: reachable += 1
			if row["random"] != Owner.RANDOM_CLASSES.has(c): fails.append("random flag " + c)
			for fld in ["randomness_census", "distribution_tuple", "continuity_reroll", "streak_starvation", "hazard_labelling", "feedback_surface", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + c + " " + f + " " + fld)
	if n != 49 or reachable != 42 or Owner.census()["rows"] != 49 or Owner.census()["impossible"] != 7: fails.append("census heap corrected")
	if Owner.POSITIONS.size() != 4 or Owner.RANDOM_CLASSES.size() != 0 or Owner.HEAP_CLASSES.size() != 2: fails.append("no random classes, two heap classes")
	if Owner.JOB_HEAP_CAP != 2000 or Owner.JOB_LOOP_TICKS != 100: fails.append("job pins")
	# Root correction: no uniform odds, no positional-zero, no draw.
	if Owner.win_probability(2) != -1.0 or Owner.win_probability(4) != -1.0: fails.append("uniform odds refused")
	if Owner.positional_advantage_bound() != -1.0: fails.append("positional bound not zero")
	if Owner.acceptance_limit(3, 256) != -1: fails.append("no rejection draw")
	if Owner.pick_winner([10, 20], 0, 256)["ok"]: fails.append("draw pick refused")
	if Owner.lose_streak_probability(2, 10) != -1.0 or Owner.win_all_probability(2, 10) != -1.0: fails.append("no streak odds")
	# Heap exact: highest value wins regardless of insertion position.
	var h1: Dictionary = Owner.heap_winner([{"id": 10, "value": 5}, {"id": 20, "value": 9}, {"id": 30, "value": 7}])
	if not h1["ok"] or h1["winner_id"] != 20 or h1["draws_consumed"] != 0: fails.append("heap highest wins")
	var h2: Dictionary = Owner.heap_winner([{"id": 30, "value": 7}, {"id": 20, "value": 9}, {"id": 10, "value": 5}])
	if h2["winner_id"] != 20: fails.append("heap highest wins permuted")
	# Equal values: deterministic given insertion, position-dependent.
	var e1: Dictionary = Owner.heap_winner([{"id": 10, "value": 5}, {"id": 20, "value": 5}, {"id": 30, "value": 5}])
	var e2: Dictionary = Owner.heap_winner([{"id": 30, "value": 5}, {"id": 20, "value": 5}, {"id": 10, "value": 5}])
	if e1["winner_id"] != 10 or e2["winner_id"] != 30: fails.append("equal heap insertion order interim variant")
	var e3: Dictionary = Owner.heap_winner([{"id": 10, "value": 5}, {"id": 20, "value": 5}, {"id": 30, "value": 5}])
	if e3["winner_id"] != e1["winner_id"]: fails.append("heap deterministic repeat")
	if Owner.heap_winner([])["ok"] or Owner.heap_winner([{"id": -1, "value": 5}])["ok"]: fails.append("heap bad refused")
	var big: Array = []
	for i in 2001: big.append({"id": i, "value": 1})
	if Owner.heap_winner(big)["ok"]: fails.append("heap cap 2000 overflow refused interim")
	big.resize(2000)
	if not Owner.heap_winner(big)["ok"]: fails.append("heap cap 2000 boundary ok")
	if not Owner.starvation_bound().begins_with("unbounded"): fails.append("starvation unbounded")
	if Owner.row("job_vs_job", "streak_starvation")["reachable"]: fails.append("deterministic streak impossible")
	if Owner.row("worker_vs_worker", "streak_starvation")["reachable"]: fails.append("heap streak row impossible")
	if Owner.row("blocked_job_steal", "streak_starvation")["reachable"]: fails.append("steal streak impossible")
	if Owner.row("lottery", "randomness_census")["ok"]: fails.append("unknown class refused")
	if Owner.row("worker_vs_worker", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean distribution")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_45_gate PASS PARTIAL census rows 49 reachable 42 heap-corrected VERIFY-215-01-F18-14-45-tiebreak"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
