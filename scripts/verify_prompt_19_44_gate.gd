extends SceneTree
## Prompt 19.44 gate PARTIAL naming
## VERIFY-39.01-19-44-concurrency (and template owner
## 70.31). Simultaneous production, consumption and
## hauling in one tick; Stocks opened at each phase
## boundary in permuted list orders; snapshot point,
## single-counting and sum invariant asserted, with
## same-tick competition, permuted iteration, pause and
## save at step boundaries and queue re-entrancy as
## negative controls.
func _sum_ok(p: Dictionary) -> bool:
	var s := 0
	for cat in (p["categories"] as Dictionary).keys():
		s += int(p["categories"][cat])
	return s == int(p["total"])
func _scenario(O, writers: Array) -> Dictionary:
	# Tick-start: 2 bars, 1 drink. One tick produces a
	# bar, consumes the drink, two haulers claim bar 1.
	var state: Dictionary = O.new_state([
		{"id": 1, "category": "Bars", "qty": 1},
		{"id": 2, "category": "Bars", "qty": 1},
		{"id": 3, "category": "Drinks", "qty": 1}], 10)
	var opened: Dictionary = O.open_stocks(state)
	state = opened["state"]
	var before: Dictionary = opened["presentation"]
	state = O.begin_writers(state)["state"]
	# Opened during writers: tick-start committed, both
	# production and consumption outside.
	var mid: Dictionary = O.open_stocks(state)
	var mid_pres: Dictionary = mid["presentation"]
	var applied: Dictionary = O.apply_tick(state, writers)
	state = applied["state"]
	# Refresh during writers queues once, coalesces.
	var r1: Dictionary = O.request_refresh(state)
	state = r1["state"]
	var r2: Dictionary = O.request_refresh(state)
	state = r2["state"]
	var save_mid: Dictionary = O.save_at(state)
	var ended: Dictionary = O.end_tick(state)
	state = ended["state"]
	return {"before": before, "mid": mid_pres,
		"results": applied["results"],
		"queued": bool(r1["queued"]),
		"coalesced": bool(r2["coalesced"]),
		"save_mid_ok": bool(save_mid["ok"]),
		"refreshed": bool(ended["refreshed"]),
		"after": state["presentation"],
		"state": state}
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_count_snapshot.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 24:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("category",
		"hauling_pickup")
	for k in ["operation_reader", "host", "actors",
			"processing_order_key", "read_basis",
			"atomic_unit", "observable_intermediates",
			"claim_winner", "loser_fate", "queue_timing",
			"chain_bound", "exactly_once_scope",
			"permutation", "snapshot_point",
			"in_transit_owner", "sum_invariant",
			"refresh_moment", "refresh_marker",
			"visible_surface", "internal_state",
			"verify_row", "label", "template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) \
			!= "VERIFY-39.01-19-44-concurrency" \
			or str(t["refresh_marker"]).find("none") < 0:
		fails += 1; print("row ", t)
	var imp: Dictionary = O.tuple_for("total",
		"half_applied_read")
	if str(imp["impossible"]).find("impossible") < 0:
		fails += 1; print("impossible row ", imp)
	var writers := [
		{"kind": "production", "item_id": 4,
			"category": "Bars", "actor_id": 7},
		{"kind": "consumption", "item_id": 3,
			"actor_id": 8},
		{"kind": "hauling_pickup", "item_id": 1,
			"actor_id": 5},
		{"kind": "hauling_pickup", "item_id": 1,
			"actor_id": 9},
	]
	var a: Dictionary = _scenario(O, writers)
	var permuted := [writers[3], writers[1], writers[2],
		writers[0]]
	var b: Dictionary = _scenario(O, permuted)
	# Permutation invariance: identical presentations and
	# winner (lowest actor_id 5) either list order.
	if str(a["after"]) != str(b["after"]) \
			or str(a["results"]) != str(b["results"]):
		fails += 1; print("permutation drift")
	if int(a["before"]["total"]) != 3 \
			or not _sum_ok(a["before"]):
		fails += 1; print("before ", a["before"])
	# Mid-writers open reads tick-start: production and
	# consumption both outside, total still 3.
	if int(a["mid"]["total"]) != 3 \
			or str(a["mid"]["as_of_phase"]) \
				!= "tick_start_committed" \
			or not _sum_ok(a["mid"]):
		fails += 1; print("mid ", a["mid"])
	# After tick-boundary refresh both inside: 3 bars,
	# drink gone, total 3, sum invariant holds.
	var after: Dictionary = a["after"]
	if int(after["total"]) != 3 \
			or int(after["categories"].get("Bars", 0)) != 3 \
			or int(after["categories"].get("Drinks", 0)) != 0 \
			or not _sum_ok(after):
		fails += 1; print("after ", after)
	# In-transit bar counted once, owner is winning
	# hauler 5; loser 9 refused with notice.
	if str(after["owners"]["1"]) != "hauler:5":
		fails += 1; print("owner ", after["owners"])
	var expanded_bars: Array = after["expanded"]["Bars"]
	if expanded_bars != [1, 2, 4]:
		fails += 1; print("expanded ", expanded_bars)
	var loser_ok := true
	for r in a["results"]:
		if str(r["kind"]) == "hauling_pickup" \
				and int(r["actor_id"]) == 9:
			loser_ok = not bool(r["ok"]) \
				and str(r["reason"]).find("claim_lost") >= 0
	if not loser_ok:
		fails += 1; print("loser ", a["results"])
	# Queue re-entrancy: queued once, coalesced, one
	# refresh at boundary; half-applied save refused.
	if not bool(a["queued"]) or not bool(a["coalesced"]) \
			or not bool(a["refreshed"]) \
			or bool(a["save_mid_ok"]) \
			or int(a["state"]["refresh_count"]) != 1:
		fails += 1; print("queue/save ", a["queued"],
			a["coalesced"], a["refreshed"],
			a["save_mid_ok"], a["state"]["refresh_count"])
	# Delivery transfers owner once, count unchanged.
	var state: Dictionary = a["state"]
	state = O.begin_writers(state)["state"]
	var delivered: Dictionary = O.apply_tick(state, [
		{"kind": "hauling_delivery", "item_id": 1,
			"actor_id": 5}])
	state = O.end_tick(delivered["state"])["state"]
	var reopened: Dictionary = O.open_stocks(state)
	var pres: Dictionary = reopened["presentation"]
	if int(pres["total"]) != 3 or not _sum_ok(pres) \
			or str(pres["owners"]["1"]) \
				!= "stockpile:destination":
		fails += 1; print("delivery ", pres)
	# Save at boundary round-trips exactly (pause/save
	# negative control); unknown writer refused.
	var saved: Dictionary = O.save_at(state)
	var loaded: Dictionary = O.load_saved(
		str(saved.get("saved", "")))
	var lp: Dictionary = loaded.get("state", {}).get(
		"presentation", {})
	var sp: Dictionary = state["presentation"]
	if not bool(saved["ok"]) or not bool(loaded["ok"]) \
			or int(lp.get("total", -1)) != int(sp["total"]) \
			or str(lp.get("categories", {})) \
				!= str(sp["categories"]) \
			or str(lp.get("owners", {})) \
				!= str(sp["owners"]):
		fails += 1; print("save/load drift")
	var bad_state: Dictionary = O.begin_writers(state)["state"]
	var bad: Dictionary = O.apply_tick(bad_state, [
		{"kind": "teleport", "item_id": 1, "actor_id": 1},
		{"kind": "consumption", "item_id": 99,
			"actor_id": 1}])
	for r in bad["results"]:
		if bool(r["ok"]):
			fails += 1; print("bad writer accepted ", r)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-39.01-19-44-concurrency") != 1:
		fails += 1; print("register row count")
	# Stocks host delegates to this owner (19.16 cited).
	var HS = load("res://scripts/status_anatomy_stocks.gd")
	var info: Dictionary = HS.count_snapshot_census()
	if int(info.get("rows", 0)) != 24 \
			or str(info.get("verify_row", "")) \
				!= "VERIFY-39.01-19-44-concurrency":
		fails += 1; print("host delegation ", info)
	var status: Dictionary = O.consumer_status()
	if str(status["status"]) != "PARTIAL" \
			or not (status["open_ids"] as Array).has(
				"VERIFY-39.01-19-44-concurrency"):
		fails += 1; print("status ", status)
	print("verify_prompt_19_44_gate ",
		"PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" census=", O.census().size())
	quit(0 if fails == 0 else 1)
