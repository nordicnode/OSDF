extends SceneTree
## Prompt 19.45 gate PARTIAL naming
## VERIFY-39.02-19-45-concurrency (and template owner
## 70.31). Two kitchen jobs competing for one scarce
## ingredient plus a missing final ingredient, in
## permuted job orders, with pause/save at each step
## boundary; atomicity, rollback fate and the
## deterministic winner asserted, with same-tick
## competition, permuted iteration, steal attempt,
## double commit and queue re-entrancy as negative
## controls.
func _jobs() -> Array:
	# Job 20 needs meat + egg (egg missing: final
	# ingredient absent). Jobs 21 and 22 both need
	# the one scarce meat + cheese, same tick.
	return [
		{"job_id": 20, "recipe": "cook_fine",
			"actor_id": 3, "ready_tick": 10,
			"needs": [{"kind": "meat", "qty": 1},
				{"kind": "egg", "qty": 1}]},
		{"job_id": 21, "recipe": "cook_easy",
			"actor_id": 4, "ready_tick": 10,
			"needs": [{"kind": "meat", "qty": 1},
				{"kind": "cheese", "qty": 1}]},
		{"job_id": 22, "recipe": "cook_easy",
			"actor_id": 5, "ready_tick": 10,
			"needs": [{"kind": "meat", "qty": 1},
				{"kind": "cheese", "qty": 1}]},
	]
func _scenario(O, jobs: Array) -> Dictionary:
	var state: Dictionary = O.new_state([
		{"id": 1, "kind": "meat", "qty": 1},
		{"id": 2, "kind": "cheese", "qty": 2}], 10)
	var submitted: Dictionary = O.submit_jobs(state, jobs)
	return {"state": submitted["state"],
		"results": submitted["results"]}
func _init() -> void:
	var fails := 0
	var O = load(
		"res://scripts/kitchen_consumption_atomicity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 64:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("claim",
		"cook_fine", "same_tick_scarce_ingredient")
	for k in ["operation_reader", "host", "actors",
			"processing_order_key", "read_basis",
			"atomic_unit", "observable_intermediates",
			"claim_winner", "loser_fate", "queue_timing",
			"chain_bound", "exactly_once_scope",
			"permutation", "partial_failure_fate",
			"pause_save", "visible_surface",
			"internal_state", "verify_row", "label",
			"template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) \
			!= "VERIFY-39.02-19-45-concurrency" \
			or str(t["atomic_unit"]).find(
				"whole recipe") < 0 \
			or str(t["partial_failure_fate"]).find(
				"rollback") < 0:
		fails += 1; print("row ", t)
	for step in ["consume", "produce"]:
		var imp: Dictionary = O.tuple_for(step,
			"cook_fine", "missing_final_ingredient")
		if str(imp["impossible"]).find("impossible") < 0:
			fails += 1; print("impossible row ", imp)
	var jobs := _jobs()
	var a: Dictionary = _scenario(O, jobs)
	var b: Dictionary = _scenario(O,
		[jobs[2], jobs[0], jobs[1]])
	# Permutation invariance: identical results and
	# state either list order; winner is job 21 by
	# the printed tie key, never list order.
	if str(a["results"]) != str(b["results"]) \
			or str(a["state"]) != str(b["state"]):
		fails += 1; print("permutation drift")
	var state: Dictionary = a["state"]
	# Missing final ingredient: job 20 rolled back,
	# claimed nothing, meat stayed claimable for 21.
	var j20: Dictionary = state["jobs"]["20"]
	if str(j20["stage"]) != "waiting" \
			or str(j20["waiting_for"]) != "egg" \
			or not (j20["claims"] as Array).is_empty():
		fails += 1; print("rollback ", j20)
	# Winner 21 claimed meat + one cheese; loser 22
	# waits for meat and claimed no cheese either
	# (whole-recipe rollback, no partial claim).
	var j21: Dictionary = state["jobs"]["21"]
	var j22: Dictionary = state["jobs"]["22"]
	if str(j21["stage"]) != "claimed" \
			or (j21["claims"] as Array).size() != 2 \
			or str(j22["stage"]) != "waiting" \
			or str(j22["waiting_for"]) != "meat" \
			or not (j22["claims"] as Array).is_empty():
		fails += 1; print("winner/loser ", j21, j22)
	var cheese: Dictionary = state["items"]["2"]
	if int(cheese["qty"]) != 2 \
			or int(cheese["claimed_qty"]) != 1:
		fails += 1; print("cheese claim ", cheese)
	# Steal attempt between claim and consumption
	# refused; claimed meat unchanged.
	var steal: Dictionary = O.steal_attempt(state, 22, 1)
	if bool(steal["ok"]) \
			or str(steal["state"]) != str(state):
		fails += 1; print("steal ", steal)
	# Queue re-entrancy: resubmitting known jobs
	# coalesces, no second claim attempt.
	var again: Dictionary = O.submit_jobs(state, jobs)
	for r in again["results"]:
		if bool(r["ok"]) \
				or not bool(r.get("coalesced", false)):
			fails += 1; print("re-entrancy ", r)
	if str(again["state"]) != str(state):
		fails += 1; print("re-entrancy mutated state")
	# Pause/save at the claimed boundary: reload
	# preserves claims exactly once.
	var saved: Dictionary = O.save_at(state)
	var loaded: Dictionary = O.load_saved(
		str(saved.get("saved", "")))
	if not bool(saved["ok"]) or not bool(loaded["ok"]) \
			or JSON.stringify(loaded["state"]) \
				!= JSON.stringify(state):
		fails += 1; print("claimed save/load drift")
	state = loaded["state"]
	# Commit before haul refused, nothing consumed.
	var early: Dictionary = O.commit(state, 21)
	if bool(early["ok"]) \
			or str(early["state"]) != str(state):
		fails += 1; print("early commit ", early)
	# Haul, save at hauled boundary, reload, commit:
	# meat gone, cheese 2 -> 1, one product.
	state = O.haul(state, 21)["state"]
	saved = O.save_at(state)
	loaded = O.load_saved(str(saved.get("saved", "")))
	if JSON.stringify(loaded["state"]) \
			!= JSON.stringify(state):
		fails += 1; print("hauled save/load drift")
	state = loaded["state"]
	var committed: Dictionary = O.commit(state, 21)
	state = committed["state"]
	if not bool(committed["ok"]) \
			or (state["items"] as Dictionary).has("1") \
			or int(state["items"]["2"]["qty"]) != 1 \
			or int(state["items"]["2"]["claimed_qty"]) != 0 \
			or (state["products"] as Array).size() != 1:
		fails += 1; print("commit ", committed, state)
	# Exactly once: second commit and post-commit
	# cancel refused, state unchanged.
	var twice: Dictionary = O.commit(state, 21)
	var late_cancel: Dictionary = O.cancel(state, 21)
	if bool(twice["ok"]) or bool(late_cancel["ok"]) \
			or (state["products"] as Array).size() != 1:
		fails += 1; print("double commit ", twice)
	# Cancel before commit releases claims exactly
	# once and returns ingredients unconsumed.
	var split_state: Dictionary = O.new_state([
		{"id": 1, "kind": "plump_helmet", "qty": 2},
		{"id": 2, "kind": "barrel", "qty": 2}], 10)
	var brew_jobs := [
		{"job_id": 30, "recipe": "brew",
			"actor_id": 3, "ready_tick": 10,
			"needs": [{"kind": "plump_helmet",
				"qty": 1},
				{"kind": "barrel", "qty": 1}]},
		{"job_id": 31, "recipe": "brew",
			"actor_id": 4, "ready_tick": 10,
			"needs": [{"kind": "plump_helmet",
				"qty": 1},
				{"kind": "barrel", "qty": 1}]},
	]
	# Stack split from the unclaimed remainder: both
	# brew jobs claim one unit each of both stacks.
	var split: Dictionary = O.submit_jobs(
		split_state, brew_jobs)
	split_state = split["state"]
	for r in split["results"]:
		if not bool(r["ok"]):
			fails += 1; print("stack split ", r)
	if int(split_state["items"]["1"]["claimed_qty"]) != 2:
		fails += 1; print("split claims ", split_state)
	var cancelled: Dictionary = O.cancel(split_state, 30)
	split_state = cancelled["state"]
	if not bool(cancelled["ok"]) \
			or int(split_state["items"]["1"]["qty"]) != 2 \
			or int(split_state["items"]["1"][
				"claimed_qty"]) != 1:
		fails += 1; print("cancel release ", split_state)
	var recancel: Dictionary = O.cancel(split_state, 30)
	if bool(recancel["ok"]):
		fails += 1; print("double release ", recancel)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-39.02-19-45-concurrency") != 1:
		fails += 1; print("register row count")
	# Kitchen host delegates to this owner (19.1 cited).
	var KH = load("res://scripts/kitchen_permissions.gd")
	var info: Dictionary = KH.consumption_atomicity_census()
	if int(info.get("rows", 0)) != 64 \
			or str(info.get("verify_row", "")) \
				!= "VERIFY-39.02-19-45-concurrency":
		fails += 1; print("host delegation ", info)
	var status: Dictionary = O.consumer_status()
	if str(status["status"]) != "PARTIAL" \
			or not (status["open_ids"] as Array).has(
				"VERIFY-39.02-19-45-concurrency"):
		fails += 1; print("status ", status)
	print("verify_prompt_19_45_gate ",
		"PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" census=", O.census().size())
	quit(0 if fails == 0 else 1)
