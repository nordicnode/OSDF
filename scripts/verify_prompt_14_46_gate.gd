extends SceneTree
## Prompt 14.46 gate PASS PARTIAL VERIFY-216-01-F18-14-46-reentrancy
const Owner = preload("res://scripts/deferred_queue_reentrancy.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["enqueue_timing_evidenced", "chain_depth_bound_evidenced", "overflow_fate_evidenced", "aged_order_evidenced", "exactly_once_scope_evidenced", "backlog_surface_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["job_auction_evidenced", "job_heap_cap_2000_evidenced", "job_highest_value_wins_evidenced", "assignment_application_100_tick_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for c in Owner.CLASSES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(c, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["concurrency_census", "concurrency_tuple", "enqueue_timing", "chain_depth", "aged_order", "exactly_once", "hazard_labelling", "feedback_surface", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + c + " " + f + " " + fld)
	if n != 48 or reachable != 47 or Owner.census()["rows"] != 48 or Owner.census()["impossible"] != 1: fails.append("census")
	if Owner.MOMENTS.size() != 3 or Owner.CHAIN_LENGTHS.size() != 3 or Owner.CHAIN_CLASSES.size() != 5: fails.append("moments chains classes")
	# Genuine pins exact.
	if Owner.JOB_HEAP_CAP != 2000 or Owner.JOB_LOOP_TICKS != 100: fails.append("job pins")
	# Enqueue timing exact interim: before same tick, during/after next, no wrap.
	if Owner.execution_delay_ticks("before_phase") != 0: fails.append("before same tick interim")
	if Owner.execution_delay_ticks("during_phase") != 1: fails.append("during next tick interim")
	if Owner.execution_delay_ticks("after_phase") != 1: fails.append("after next tick interim")
	if Owner.execution_delay_ticks("whenever") != -1: fails.append("unknown moment refused")
	# Chain bound exact interim: 8 runs, 9 defers whole, never dropped.
	if Owner.CHAIN_DEPTH_BOUND != 8: fails.append("chain bound interim")
	if Owner.chain_verdict(0) != "run_same_tick" or Owner.chain_verdict(8) != "run_same_tick": fails.append("chain within bound interim")
	if Owner.chain_verdict(9) != "defer_next_tick" or Owner.chain_verdict(1000) != "defer_next_tick": fails.append("chain overflow defers interim")
	if Owner.chain_verdict(-1) != "refused": fails.append("negative depth refused")
	# Aged order exact interim: aged before fresh, permutation invariant.
	var items := [{"id": 3, "enqueued_tick": 10, "sequence": 0}, {"id": 1, "enqueued_tick": 5, "sequence": 7}, {"id": 2, "enqueued_tick": 5, "sequence": 2}, {"id": 4, "enqueued_tick": 10, "sequence": 0}]
	var ordered: Dictionary = Owner.order_items(items)
	if not ordered["ok"] or ordered["order"] != [2, 1, 3, 4]: fails.append("aged order interim " + str(ordered))
	var permuted: Dictionary = Owner.order_items([items[3], items[2], items[0], items[1]])
	if permuted["order"] != ordered["order"]: fails.append("permutation invariance interim")
	if Owner.order_items([{"id": 1}])["ok"]: fails.append("malformed item refused")
	if Owner.order_items([{"id": 1, "enqueued_tick": -1, "sequence": 0}])["ok"]: fails.append("negative tick refused")
	if not Owner.order_items([])["ok"] or Owner.order_items([])["order"] != []: fails.append("empty queue interim")
	# Exactly once exact interim: claim token lifecycle, second claim refused.
	var c1: Dictionary = Owner.claim_transition("pending", "claim")
	if not c1["ok"] or c1["state"] != "claimed" or not c1["executes"]: fails.append("first claim executes interim")
	var c2: Dictionary = Owner.claim_transition("claimed", "claim")
	if not c2["ok"] or c2["executes"] or not c2["refused"]: fails.append("second claim refused interim")
	var c3: Dictionary = Owner.claim_transition("claimed", "complete")
	if c3["state"] != "done" or c3["executes"]: fails.append("complete interim")
	var c4: Dictionary = Owner.claim_transition("done", "claim")
	if c4["executes"] or not c4["refused"]: fails.append("done never re-executes interim")
	if Owner.claim_transition("pending", "complete")["executes"]: fails.append("pending complete refused interim")
	if Owner.claim_transition("limbo", "claim")["ok"]: fails.append("unknown state refused")
	if Owner.claim_transition("pending", "explode")["ok"]: fails.append("unknown action refused")
	# Reachability shape.
	if Owner.row("announcement_dispatch", "chain_depth")["reachable"]: fails.append("announcement chain impossible")
	if not Owner.row("job_application", "chain_depth")["reachable"]: fails.append("job chain reachable")
	if Owner.row("lottery", "enqueue_timing")["ok"]: fails.append("unknown class refused")
	if Owner.row("job_application", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean reentrancy")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_46_gate PASS PARTIAL census rows 48 reachable 47 VERIFY-216-01-F18-14-46-reentrancy"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
