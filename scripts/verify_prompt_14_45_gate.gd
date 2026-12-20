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
	if n != 49 or reachable != 44 or Owner.census()["rows"] != 49 or Owner.census()["impossible"] != 5: fails.append("census")
	if Owner.POSITIONS.size() != 4 or Owner.RANDOM_CLASSES.size() != 2: fails.append("positions random classes")
	# Genuine pins exact.
	if Owner.JOB_HEAP_CAP != 2000 or Owner.JOB_LOOP_TICKS != 100: fails.append("job pins")
	# Uniform among equals exact, positional bound zero.
	if Owner.win_probability(1) != 1.0 or Owner.win_probability(2) != 0.5 or absf(Owner.win_probability(4) - 0.25) > 0.0000001: fails.append("uniform 1/n interim")
	if Owner.win_probability(0) != -1.0 or Owner.win_probability(-3) != -1.0: fails.append("empty support refused")
	if Owner.positional_advantage_bound() != 0.0: fails.append("positional bound zero interim")
	# Rejection sampling exact: no modulo bias.
	if Owner.acceptance_limit(3, 256) != 255: fails.append("acceptance limit 3/256 interim")
	if Owner.acceptance_limit(4, 256) != 256: fails.append("acceptance limit 4/256 interim")
	if Owner.acceptance_limit(0, 256) != -1 or Owner.acceptance_limit(300, 256) != -1: fails.append("acceptance refused")
	var r: Dictionary = Owner.pick_winner([30, 10, 20], 255, 256)
	if not r["ok"] or not r["reroll"]: fails.append("draw above limit rerolls interim")
	# Permutation invariance: position cannot advantage.
	for d in 12:
		var a: Dictionary = Owner.pick_winner([10, 20, 30], d, 256)
		var b: Dictionary = Owner.pick_winner([30, 10, 20], d, 256)
		if a["winner_id"] != b["winner_id"]: fails.append("permutation invariance interim " + str(d))
	# Every equal candidate can win; counts exactly even over accepted range.
	var counts := {10: 0, 20: 0, 30: 0}
	for d in 255:
		var w: Dictionary = Owner.pick_winner([10, 20, 30], d, 256)
		counts[w["winner_id"]] += 1
	if counts[10] != 85 or counts[20] != 85 or counts[30] != 85: fails.append("exact even support interim")
	if Owner.pick_winner([], 0, 256)["ok"] or Owner.pick_winner([5, 5], 0, 256)["ok"] or Owner.pick_winner([-1, 5], 0, 256)["ok"]: fails.append("bad candidates refused")
	if Owner.pick_winner([5, 6], 256, 256)["ok"] or Owner.pick_winner([5, 6], -1, 256)["ok"]: fails.append("bad draw refused")
	# Starvation unbounded, exact tails, no pity term.
	if absf(Owner.lose_streak_probability(2, 10) - pow(0.5, 10)) > 0.0000001: fails.append("lose streak tail interim")
	if absf(Owner.lose_streak_probability(4, 2) - 0.5625) > 0.0000001: fails.append("lose streak 4/2 interim")
	if Owner.lose_streak_probability(1, 1) != 0.0 or Owner.lose_streak_probability(1, 0) != 1.0: fails.append("sole candidate streak interim")
	if absf(Owner.win_all_probability(2, 10) - pow(0.5, 10)) > 0.0000001: fails.append("win all permitted interim")
	if Owner.lose_streak_probability(0, 1) != -1.0 or Owner.win_all_probability(2, -1) != -1.0: fails.append("streak refused")
	if not Owner.starvation_bound().begins_with("unbounded"): fails.append("starvation unbounded interim")
	if Owner.ACCEPTANCE_TRIALS != 10000 or Owner.ACCEPTANCE_TOLERANCE != 0.02: fails.append("acceptance sampling printed")
	# Reachability shape.
	if Owner.row("job_vs_job", "streak_starvation")["reachable"]: fails.append("deterministic streak impossible")
	if not Owner.row("worker_vs_worker", "streak_starvation")["reachable"]: fails.append("random streak reachable")
	if not Owner.row("blocked_job_steal", "streak_starvation")["reachable"]: fails.append("steal streak reachable")
	if Owner.row("lottery", "randomness_census")["ok"]: fails.append("unknown class refused")
	if Owner.row("worker_vs_worker", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean distribution")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_45_gate PASS PARTIAL census rows 49 reachable 44 VERIFY-215-01-F18-14-45-tiebreak"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
