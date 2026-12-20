extends SceneTree
## Prompt 12.60 gate. PASS PARTIAL naming
## VERIFY-39.20-12-60-concurrency.
const Owner = preload("res://scripts/announcement_ordering_key.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["box_pauses_header",
			"d_d_log_and_bottom_header",
			"token_count_339", "box_count_26",
			"ambush_hero_box_token",
			"strange_mood_pause_recenter_token",
			"megabeast_arrival_box_token",
			"cancel_job_plain_token",
			"citizen_death_token"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["tick_order_evidenced",
			"phase_order_evidenced",
			"sequence_counter_evidenced",
			"modal_versus_line_place_evidenced",
			"coalescing_point_evidenced",
			"save_queue_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 25 or c["hazards"] != 2:
		fails.append("census 25/2")
	for a in Owner.CLASSES:
		for b in Owner.CLASSES:
			var r: Dictionary = Owner.row(a, b)
			if not r["ok"]:
				fails.append("row ok " + a + " " + b)
				continue
			for f in ["operation", "host",
					"actors_systems", "order_key",
					"causal_guarantee", "read_basis",
					"atomic_unit", "claim_winner_loser",
					"deferred_queue", "exactly_once",
					"permutation_invariance",
					"coalescing_point", "feedback"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			if r["template"].find("70.31") < 0:
				fails.append("template cited")
			if r["order_key"].find("stable") < 0:
				fails.append("stable key")
			if r["permutation_invariance"].find("identical") < 0:
				fails.append("permutation printed")
	# Check legs: causal pair + modal vs line,
	# permuted iteration identical order.
	var burst := [
		{"id": "effect1", "class": "causal_effect", "phase": 1},
		{"id": "plain1", "class": "plain_line", "phase": 0},
		{"id": "modal1", "class": "modal_box", "phase": 0},
		{"id": "cause1", "class": "causal_cause", "phase": 0},
		{"id": "pause1", "class": "pause_recenter_line", "phase": 0}]
	var s1: Dictionary = Owner.sort_burst(burst)
	var rev := burst.duplicate()
	rev.reverse()
	var s2: Dictionary = Owner.sort_burst(rev)
	if s1["ids"] != s2["ids"]:
		fails.append("permutation invariance")
	if s1["ids"] != ["cause1", "modal1", "pause1", "plain1", "effect1"]:
		fails.append("order key " + str(s1["ids"]))
	# stable id tie-break, subsystem-free
	var tie: Dictionary = Owner.sort_burst([
		{"id": "b2", "class": "plain_line", "phase": 0},
		{"id": "a1", "class": "plain_line", "phase": 0}])
	if tie["ids"] != ["a1", "b2"]:
		fails.append("stable tie")
	if s1["causal_inverted"] or s1["permutation_dependent"] \
			or not s1["coalescing_after_ordering"] \
			or s1["sequence_disclosed"]:
		fails.append("hazard fired")
	for h in ["causal_announcements_inverted",
			"order_changes_under_permutation"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "plain_line")["ok"]:
		fails.append("unknown class")
	if Owner.sort_burst([{"id": "x", "class": "bogus"}])["ok"]:
		fails.append("unknown burst class")
	if Owner.sort_burst([{"id": "", "class": "plain_line"}])["ok"]:
		fails.append("empty id refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_60_gate PASS PARTIAL census 25 VERIFY-39.20-12-60-concurrency")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
