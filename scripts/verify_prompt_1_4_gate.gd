extends SceneTree

## Prompt 1.4 gate: operation atomicity. PASS PARTIAL naming
## VERIFY-39.15-1-4-concurrency and Prompt 70.31.

const Owner := preload("res://scripts/operation_atomicity.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 160, "census 8 families x 4 boundaries x 5 observers = 160")
	var impossible := 0
	for r in rows:
		for key in ["operation", "host", "boundary", "observer",
				"actors_systems", "order_key", "read_basis", "atomic_unit",
				"observable_intermediates", "claim_winner", "loser_fate",
				"queue", "exactly_once_scope", "permutation",
				"pause_permitted", "save_permitted", "visible_surface",
				"verify_row", "template_owner", "label"]:
			check(r.has(key), "tuple key %s" % key)
		check(r["verify_row"] == "VERIFY-39.15-1-4-concurrency", "verify named")
		check(r["template_owner"] == "Prompt 70.31", "template cited")
		if r["impossible"]:
			impossible += 1
			check(not r["pause_permitted"] and not r["save_permitted"],
				"impossible boundary refuses pause/save")
	check(impossible == 40, "40 impossible: 4 indivisible x 2 internal x 5 observers")

	# Indivisible: one advance applies every step; no intermediate
	# is observable, pausable or savable; effects exactly once.
	for fam in ["consume_produce", "damage_death_drop", "trade_exchange", "fluid_transfer"]:
		var world := {}
		var s := Owner.begin(fam, 1)
		var r := Owner.advance(s, world)
		check(r.get("status", "") == "complete", fam + " indivisible completes in one call")
		check(s["completed"].size() == 3, fam + " all steps applied")
		for step in s["completed"]:
			check(world[fam + ":" + step] == 1, fam + ":" + step + " exactly once")
		check(Owner.advance(s, world).has("error"), fam + " re-advance refused")

	# Forged mid-indivisible state: observe/snapshot/restore refuse.
	var forged := Owner.begin("consume_produce", 2)
	forged["next_step"] = 1
	forged["completed"] = ["consume_input"]
	forged["effects"] = {"consume_input": 1}
	check(not Owner.observe(forged, "simulation")["observable"],
		"mid-indivisible intermediate unobservable")
	check(Owner.snapshot(forged).has("error"), "save inside indivisible refused")
	check(Owner.restore({"snapshot": forged}).has("error"),
		"restore inside indivisible refused")

	# Observable: pause/save at every printed boundary, reload,
	# resume exactly once; consume cannot repeat, drop cannot skip.
	for fam in ["move_claim", "pickup_carry_drop", "build_place", "assign_job"]:
		var world := {}
		var s := Owner.begin(fam, 3)
		for boundary in 3:
			var snap := Owner.snapshot(s)
			check(snap.has("snapshot"), fam + " snapshot lawful at boundary %d" % boundary)
			var restored := Owner.restore(snap)
			check(restored.has("state"), fam + " restore lawful")
			s = restored["state"]
			var obs := Owner.observe(s, "screen_announcement")
			check(obs["observable"], fam + " intermediate observable where rowed")
			Owner.advance(s, world)
		check(s["status"] == "complete", fam + " completes after pause/save cycles")
		for step in s["completed"]:
			check(world[fam + ":" + step] == 1, fam + ":" + step + " exactly once across reloads")

	# Corrupt snapshots fail closed: repeated, skipped, reordered.
	var base := Owner.begin("move_claim", 4)
	var w2 := {}
	Owner.advance(base, w2)
	var good: Dictionary = Owner.snapshot(base)["snapshot"]
	var repeated: Dictionary = good.duplicate(true)
	repeated["completed"] = ["claim_target", "claim_target"]
	repeated["next_step"] = 2
	check(Owner.restore({"snapshot": repeated}).has("error"), "repeated step refused")
	var skipped: Dictionary = good.duplicate(true)
	skipped["completed"] = ["move_to_target"]
	check(Owner.restore({"snapshot": skipped}).has("error"), "skipped step refused")
	var inflated: Dictionary = good.duplicate(true)
	inflated["next_step"] = 99
	check(Owner.restore({"snapshot": inflated}).has("error"), "out-of-range refused")

	# Same-tick competition: winner permutation-invariant.
	var perms := [[5, 2, 9], [9, 5, 2], [2, 9, 5], [9, 2, 5]]
	for p in perms:
		var res := Owner.resolve_claims(p)
		check(res["winner"] == 2, "lowest id wins under permutation %s" % str(p))
		check(res["losers"].size() == 2, "losers refused whole")

	# Deferred queue: FIFO, chain bound, exactly-once, re-entrancy.
	var q := Owner.queue_new()
	for i in Owner.QUEUE_CHAIN_BOUND:
		check(Owner.queue_enqueue(q, i).has("queued"), "enqueue %d" % i)
	check(Owner.queue_enqueue(q, 99).has("error"), "chain bound refuses re-entrant enqueue")
	check(Owner.queue_enqueue(q, 0).has("error"), "duplicate enqueue refused")
	for i in Owner.QUEUE_CHAIN_BOUND:
		check(Owner.queue_execute_next(q)["executed"] == i, "FIFO order %d" % i)
	check(Owner.queue_enqueue(q, 0).has("error"), "executed entry cannot re-queue")
	check(Owner.queue_execute_next(q).has("error"), "empty queue refused")

	# Unnotated concurrency prose unlawful; rowed reference lawful.
	check(not Owner.audit_phrase("these happen simultaneously")["lawful"],
		"unnotated simultaneous unlawful")
	check(not Owner.audit_phrase("the transfer is atomic")["lawful"],
		"unnotated atomic unlawful")
	check(Owner.audit_phrase("indivisible per Prompt 1.4 row")["lawful"],
		"rowed reference lawful")
	check(Owner.begin("no_such_family", 1).has("error"), "unknown family refused")

	if fails == 0:
		print("verify_prompt_1_4_gate PASS PARTIAL fails=0 (VERIFY-39.15-1-4-concurrency, Prompt 70.31 not landed)")
	else:
		print("verify_prompt_1_4_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
