extends SceneTree
## Standing Phase 1 gate, 12 checks, PARTIAL.
## Tier A ungated only: record container (0 shipped
## toggles), explicit fixture-key registration, set/get
## isolation, unknown-key rejection, job-cancel
## non-regression with 0 cross-mutation, save/reload
## idempotence, old-save empty container, corrupt
## normalization, 0 behaviour effect, read-only copies,
## adjacent-field preservation.
## BLOCKED, not faked: ST1 rows/labels/order, ST2
## defaults, ST3 cycles, ST4 forbid submenu, ST5
## refuse/workshop rows, R4 job-cancel placement,
## captures 0/8+9. Evidence ST1-ST5 0/5 discharged.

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
	# 01 fresh container, 0 shipped toggles
	var c1: Dictionary = sim.standing_order_counts()
	check("01-fresh-container", int(c1["keys"]) == 0 and int(c1["set"]) == 0 and sim.job_cancel_filter == "some", "keys=0 set=0 job_cancel=some rows=BLOCKED-ST1 defaults=BLOCKED-ST2")
	# 02 fixture registration + set/get isolation
	var reg: bool = sim.register_standing_order_key("fixture_a") and sim.register_standing_order_key("fixture_b") and not sim.register_standing_order_key("fixture_a")
	var set_ok: bool = sim.set_standing_order("fixture_a", true)
	check("02-set-get-isolation", reg and set_ok and sim.get_standing_order("fixture_a") == true and not sim.has_standing_order("fixture_b"), "fixture_keys=2 set=1 unset=1 cycles=BLOCKED-ST3")
	# 03 unknown key rejected, nothing invented
	check("03-unknown-rejected", not sim.set_standing_order("unknown_key", true) and int(sim.standing_order_counts()["keys"]) == 2, "unknown_rejected=1 keys=2 invented=0")
	# 04 job-cancel values/default/cycle preserved
	var seen: Array = []
	for v in ["none", "some", "most", "all"]:
		seen.append(sim.set_job_cancel_filter(v))
	var cycled: String = sim.cycle_job_cancel_filter()
	check("04-job-cancel-values", seen == ["none", "some", "most", "all"] and cycled == "none", "values=none,some,most,all cycle_to=none placement=BLOCKED-R4")
	# 05 no cross-mutation either direction
	sim.set_job_cancel_filter("most")
	var before_standing: String = JSON.stringify(sim.standing_orders)
	sim.cycle_job_cancel_filter()
	var standing_unchanged: bool = JSON.stringify(sim.standing_orders) == before_standing
	var jc_before: String = sim.job_cancel_filter
	sim.set_standing_order("fixture_b", "stored")
	check("05-no-cross-mutation", standing_unchanged and sim.job_cancel_filter == jc_before, "standing_mutated=0 job_cancel_mutated=0")
	# 06 save/reload field-for-field
	var state1: String = JSON.stringify(sim.standing_orders)
	var sim2 := Simulation.deserialize(sim.serialize(true))
	check("06-save-reload", JSON.stringify(sim2.standing_orders) == state1 and sim2.job_cancel_filter == sim.job_cancel_filter, "keys=2 set=2 job_cancel_preserved=1")
	# 07 idempotent second cycle, block exactly once
	var sim2b := Simulation.deserialize(sim2.serialize(true))
	var json2: String = JSON.stringify(sim2.serialize(true))
	check("07-idempotent", JSON.stringify(sim2b.standing_orders) == state1 and json2.count("\"standing_orders\":") == 1, "growth=0 blocks=1")
	# 08 old save: empty container, fields preserved
	var old: Dictionary = sim.serialize(true)
	old.erase("standing_orders")
	var sim3 := Simulation.deserialize(old)
	check("08-old-save", int(sim3.standing_order_counts()["keys"]) == 0 and sim3.job_cancel_filter == sim.job_cancel_filter and sim3.work_orders.size() == sim.work_orders.size(), "keys=0 invented=0 job_cancel_preserved=1 defaults=BLOCKED-ST2")
	# 09 corrupt shapes normalized, valid preserved
	var corrupt := Simulation.new(1337)
	corrupt.standing_orders = {"keys": ["valid_a", "valid_a", "", "valid_b", "bad_value"], "values": {"valid_a": true, "valid_b": "stored", "bad_value": {"nested": 1}, "ghost": true}}
	corrupt.normalize_standing_orders()
	var cc: Dictionary = corrupt.standing_order_counts()
	check("09-corrupt-normalized", int(cc["keys"]) == 3 and int(cc["set"]) == 2 and corrupt.get_standing_order("valid_a") == true and not corrupt.has_standing_order("bad_value"), "valid_keys=3 valid_set=2 duplicate_dropped=1 ghost_dropped=1")
	var wrong := Simulation.new(1337)
	wrong.standing_orders = {"keys": "nope", "values": [1, 2]}
	wrong.normalize_standing_orders()
	check("10-corrupt-wrong-type", int(wrong.standing_order_counts()["keys"]) == 0, "keys=0 crash=0 fallback=BLOCKED-ST2")
	# 11 behaviour honesty: 0 effect
	var items_before: int = sim.items.size()
	var jobs_before: int = sim.jobs.size()
	var orders_before: int = sim.work_orders.size()
	var forbidden_before: int = sim.forbidden_area_tiles.size()
	sim.set_standing_order("fixture_a", false)
	sim.set_standing_order("fixture_b", true)
	check("11-behaviour-zero-effect", sim.items.size() == items_before and sim.jobs.size() == jobs_before and sim.work_orders.size() == orders_before and sim.forbidden_area_tiles.size() == forbidden_before, "items_delta=0 jobs_delta=0 orders_delta=0 forbidden_delta=0 behaviour=not-live")
	# 12 read-only copy + adjacent preservation
	var before: String = JSON.stringify([sim.standing_orders, sim.offsite_origin, sim.work_orders])
	var copy_rec: Dictionary = sim.standing_orders_record()
	(copy_rec["values"] as Dictionary)["fixture_a"] = "mutated"
	(copy_rec["keys"] as Array).clear()
	check("12-readonly-adjacent", JSON.stringify([sim.standing_orders, sim.offsite_origin, sim.work_orders]) == before and int(sim.standing_order_counts()["keys"]) == 2, "mutated_fields=0 keys=2 submenus=BLOCKED-ST4-ST5")
	print("BLOCKED ST1-rows ST2-defaults ST3-cycles ST4-forbid-submenu ST5-refuse-workshop R4-placement captures=0/8+9 evidence=0/5")
	if fails.is_empty() and checks == 12:
		print("verify_standing_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_standing_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
