extends SceneTree
## Trade Phase 1 gate, 12 checks, PARTIAL.
## Tier A ungated only: depot record container keyed by
## building_id, contents as live item references, fixture
## add/remove/duplicate/second-depot mechanics, container
## identity by reference, forbidden/claim non-mutation,
## save/reload idempotence, old-save empty container,
## corrupt normalization, accounting duplication/loss 0,
## 0 behaviour effect (0 jobs/selections/announcements).
## BLOCKED, not faked: TR1 contents display, TR2 move-to
## flow, TR3 move-from/destination, TR4 eligibility 0/20
## cells, TR5 hauling/cancel/unreachable, R6 removal fate/
## wagon pathing, captures 0/8+9. Evidence TR1-TR5 0/5.

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func _init() -> void:
	var sim := Simulation.new(1337)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var sz: int = sim.world.surface_z
	var base: Dictionary = sim.trade_depot_counts()
	# 01 fresh container shape / depot record on build
	var d1: Dictionary = sim.spawn_building("trade_depot", "Trade Depot", 1, cx + 3, cy, sz)
	var d2: Dictionary = sim.spawn_building("trade_depot", "Trade Depot", 1, cx + 10, cy, sz)
	var bed: Dictionary = sim.spawn_building("bed", "Bed", 1, cx + 17, cy, sz)
	var d1id: int = int(d1.get("id", -1))
	var d2id: int = int(d2.get("id", -1))
	var c1: Dictionary = sim.trade_depot_counts()
	check("01-record-per-depot", int(base["contents"]) == 0 and int(c1["depots"]) == int(base["depots"]) + 2 and int(c1["contents"]) == 0 and int(c1["pending"]) == 0 and not sim.trade_depot_record(d1id).is_empty() and sim.trade_depot_record(int(bed.get("id", -2))).is_empty() and not sim.ensure_trade_depot_record(int(bed.get("id", -2))), "depots=%d contents=0 pending=0 display=BLOCKED-TR1" % int(c1["depots"]))
	# fixture items: plain, container with contents reference, forbidden/claimed flags set on item only
	var i1: Dictionary = sim.spawn_item("fixture_goods", "Fixture Goods", 1, cx, cy, sz)
	var cont: Dictionary = sim.spawn_item("fixture_container", "Fixture Container", 1, cx + 1, cy, sz, {"contents_item_ids": [int(i1["id"])]})
	var i2: Dictionary = sim.spawn_item("fixture_goods", "Fixture Goods 2", 1, cx + 2, cy, sz, {"forbidden": 1, "claimed_by_job_id": 777})
	var jobs0: int = sim.jobs.size()
	var ann0: int = sim.announcements.size() if sim.get("announcements") is Array else -1
	# 02 add/remove mechanics 0->1->0, no jobs/announcements
	var add1: bool = sim.add_trade_depot_item_ref(d1id, int(i1["id"]))
	var mid: int = int(sim.trade_depot_counts()["contents"])
	var rem1: bool = sim.remove_trade_depot_item_ref(d1id, int(i1["id"]))
	check("02-add-remove", add1 and mid == 1 and rem1 and int(sim.trade_depot_counts()["contents"]) == 0 and sim.jobs.size() == jobs0, "contents=0-1-0 jobs_delta=0 move_flow=BLOCKED-TR2-TR3")
	# 03 duplicate + second-depot rejected, never double-counted
	var a1: bool = sim.add_trade_depot_item_ref(d1id, int(i1["id"]))
	var dup: bool = not sim.add_trade_depot_item_ref(d1id, int(i1["id"]))
	var second: bool = not sim.add_trade_depot_item_ref(d2id, int(i1["id"]))
	var acct3: Dictionary = sim.trade_depot_accounting()
	check("03-duplicate-second-rejected", a1 and dup and second and int(acct3["contents"]) == 1 and int(acct3["duplication"]) == 0 and int(acct3["loss"]) == 0, "contents=1 duplication=0 loss=0")
	# 04 container identity by reference, contents not flattened
	var acont: bool = sim.add_trade_depot_item_ref(d1id, int(cont["id"]))
	var rec4: Dictionary = sim.trade_depot_record(d1id)
	var live_cont: Dictionary = sim.get_item_by_id(int(cont["id"]))
	check("04-container-identity", acont and (rec4.get("item_ids", []) as Array).has(int(cont["id"])) and (live_cont.get("contents_item_ids", []) as Array) == [int(i1["id"])] and int(sim.trade_depot_counts()["contents"]) == 2, "contents=2 flattened=0 container_display=BLOCKED-TR1-TR4")
	# 05 forbidden/claim non-mutation, no copied state in record
	var ai2: bool = sim.add_trade_depot_item_ref(d1id, int(i2["id"]))
	var live_i2: Dictionary = sim.get_item_by_id(int(i2["id"]))
	var rec5: String = JSON.stringify(sim.trade_depot_record(d1id))
	check("05-forbid-claim-nonmutation", ai2 and int(live_i2.get("forbidden", 0)) == 1 and int(live_i2.get("claimed_by_job_id", 0)) == 777 and not rec5.contains("forbidden") and not rec5.contains("claimed"), "forbidden_mutated=0 claim_mutated=0 eligibility=BLOCKED-TR4-0/20")
	# 06 missing depot/item rejected, nothing invented
	var miss: bool = not sim.add_trade_depot_item_ref(999999, int(i1["id"])) and not sim.add_trade_depot_item_ref(d1id, 999999) and not sim.remove_trade_depot_item_ref(d1id, 999999)
	check("06-missing-rejected", miss and int(sim.trade_depot_counts()["contents"]) == 3, "contents=3 invented=0")
	# 07 save/reload field-for-field, block exactly once
	var state1: String = JSON.stringify(sim.trade_depot_goods)
	var ser1: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(ser1)
	check("07-save-reload", JSON.stringify(sim2.trade_depot_goods) == state1 and JSON.stringify(ser1).count("\"trade_depot_goods\":") == 1 and int(sim2.trade_depot_counts()["contents"]) == 3, "contents=3 blocks=1 pending_shape=0")
	# 08 idempotent second cycle, container contents preserved
	var sim2b := Simulation.deserialize(sim2.serialize(true))
	var cont2: Dictionary = sim2b.get_item_by_id(int(cont["id"]))
	check("08-idempotent", JSON.stringify(sim2b.trade_depot_goods) == state1 and (cont2.get("contents_item_ids", []) as Array).size() == 1, "growth=0 container_contents=1")
	# 09 old save: empty container, depot/caravan fields preserved, 0 invented
	var old: Dictionary = sim.serialize(true)
	old.erase("trade_depot_goods")
	var sim3 := Simulation.deserialize(old)
	check("09-old-save", int(sim3.trade_depot_counts()["depots"]) == 0 and int(sim3.trade_depot_counts()["contents"]) == 0 and sim3._has_trade_depot() and sim3.caravan_arrivals_count == sim.caravan_arrivals_count, "depots_record=0 contents=0 invented=0 default_display=BLOCKED-TR1-R6")
	# 10 corrupt shapes normalized, valid preserved, no double count
	var corrupt := Simulation.new(1337)
	var cd: Dictionary = corrupt.spawn_building("trade_depot", "Trade Depot", 1, corrupt.world.camp_x + 3, corrupt.world.camp_y, corrupt.world.surface_z)
	var ci: Dictionary = corrupt.spawn_item("fixture_goods", "Fixture Goods", 1, corrupt.world.camp_x, corrupt.world.camp_y, corrupt.world.surface_z)
	corrupt.trade_depot_goods = [
		{"building_id": int(cd["id"]), "item_ids": [int(ci["id"]), int(ci["id"]), 999999, "bad", -1], "pending_count": 5},
		{"building_id": int(cd["id"]), "item_ids": [], "pending_count": 0},
		{"building_id": 999999, "item_ids": [int(ci["id"])], "pending_count": 0},
		{"building_id": "bad", "item_ids": "bad"},
	]
	corrupt.normalize_trade_depot_goods()
	var cc: Dictionary = corrupt.trade_depot_counts()
	check("10-corrupt-normalized", int(cc["depots"]) == 1 and int(cc["contents"]) == 1 and int(cc["pending"]) == 0, "valid_depots=1 valid_contents=1 duplicate_dropped=1 stale_dropped=1 crash=0")
	# 11 behaviour honesty: 0 jobs/announcements/stockpile change from mechanics
	var jobs1: int = sim.jobs.size()
	var ann1: int = sim.announcements.size() if sim.get("announcements") is Array else -1
	var sp0: int = sim.stockpile_defs.size()
	sim.remove_trade_depot_item_ref(d1id, int(i2["id"]))
	sim.add_trade_depot_item_ref(d1id, int(i2["id"]))
	check("11-behaviour-zero-effect", sim.jobs.size() == jobs1 and ann1 == ann0 and sim.stockpile_defs.size() == sp0 and int(sim.trade_depot_counts()["pending"]) == 0, "jobs_delta=0 announcements_delta=0 stockpile_delta=0 hauling=BLOCKED-TR5")
	# 12 read-only copy + adjacent preservation (standing/offsite untouched)
	var before: String = JSON.stringify([sim.trade_depot_goods, sim.standing_orders, sim.offsite_origin])
	var copy_rec: Dictionary = sim.trade_depot_record(d1id)
	(copy_rec["item_ids"] as Array).clear()
	copy_rec["pending_count"] = 99
	check("12-readonly-adjacent", JSON.stringify([sim.trade_depot_goods, sim.standing_orders, sim.offsite_origin]) == before and int(sim.trade_depot_counts()["contents"]) == 3, "mutated_fields=0 contents=3 removal_fate=BLOCKED-R6")
	print("BLOCKED TR1-display TR2-move-to TR3-move-from-destination TR4-eligibility-0/20 TR5-hauling R6-removal-wagon captures=0/8+9 evidence=0/5")
	if fails.is_empty() and checks == 12:
		print("verify_trade_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_trade_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
