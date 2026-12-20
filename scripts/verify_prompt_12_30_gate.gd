extends SceneTree
## Prompt 12.30 gate. PASS PARTIAL only: VRF-12.30 open.
const Owner := preload("res://scripts/cancellation_backoff.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 10, "census 5 reason + 3 recovery + 2 filter")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	check(Owner.GENUINE["cancel_job_token"] and Owner.GENUINE["cancel_job_dd"], "CANCEL_JOB pin")
	check(not Owner.GENUINE["cancel_job_pause"] and not Owner.GENUINE["cancel_job_box"], "no pause no BOX")
	check(not Owner.GENUINE["backoff_token"] and not Owner.GENUINE["cadence_evidenced"], "cadence interim")
	# no per-tick retry any class, exact cadences
	var expect := {"unreachable_target": [100, 1200], "forbidden_or_unavailable_item": [50, 600],
		"dangerous_terrain": [200, 2400], "interrupted_by_threat": [25, 300],
		"worker_unavailable": [50, 600]}
	for cls in expect:
		var r := Owner.row(cls)
		check(r["initial_delay"] == expect[cls][0] and r["cap"] == expect[cls][1], "cadence " + cls)
		check(r["initial_delay"] > 1 and not r["per_tick_retry"], "no per-tick " + cls)
		check(r["reset"] != "" and not r["season_reset"], "reset tabled " + cls)
		check(Owner.retry_delay(cls, 0)["delay"] == expect[cls][0], "attempt0 " + cls)
		check(Owner.retry_delay(cls, 99)["delay"] == expect[cls][1], "cap held " + cls)
	check(Owner.retry_delay("unreachable_target", 1)["delay"] == 200, "x2 growth")
	check(Owner.retry_delay("interrupted_by_threat", 2)["delay"] == 100, "x2 growth threat")
	# recovery latency bound named individually + flood order
	for jc in ["burial", "memorial", "food_hauling"]:
		var l := Owner.latency(jc, 0)
		check(l["bound_ticks"] == 100 and l["flood_worst_ticks"] == 100, "bound " + jc)
	var flood := Owner.latency("burial", 500)
	check(flood["flood_worst_ticks"] == 600, "flood worst printed")
	check(flood["flood_order"].contains("job_id"), "flood order determinism")
	# filter-none ruling discharged: gamelog keeps signal
	var fn := Owner.filter_ruling("none")
	check(fn["gamelog"] == "records_all_reason_classes", "filter none gamelog")
	check(not fn["agree"] and fn["blindness"].contains("printed"), "blindness printed")
	check(Owner.filter_ruling("all")["agree"], "filter all agrees")
	check(not Owner.row("bogus")["ok"], "unknown class refused")
	check(not Owner.latency("bogus", 0)["ok"], "unknown recovery refused")
	check(not Owner.filter_ruling("bogus")["ok"], "unknown filter refused")
	check(not Owner.retry_delay("unreachable_target", -1)["ok"], "negative refused")
	check(not Owner.latency("burial", -1)["ok"], "negative clearing refused")
	if fails == 0:
		print("verify_prompt_12_30_gate PASS PARTIAL census=10 VRF-12.30-cancellation-backoff open")
		quit(0)
	else:
		print("verify_prompt_12_30_gate FAIL count=", fails)
		quit(1)
