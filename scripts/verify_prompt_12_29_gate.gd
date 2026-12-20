extends SceneTree
## Prompt 12.29 gate. PASS PARTIAL only: VRF-12.29 open.
const Owner := preload("res://scripts/environmental_cascade_lines.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 14, "census 12 labels + 2 chains")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	check(Owner.GENUINE["cave_collapse_token"] and Owner.GENUINE["cave_collapse_pause_recenter"], "collapse pin")
	check(not Owner.GENUINE["cave_collapse_box"], "no BOX")
	for k in ["dust", "drowning", "stranding", "burning_item", "smoke", "fire_out", "water_drained"]:
		check(Owner.row(k)["announce"] == "silence", "silent no invented token " + k)
		check(Owner.repeat_count(k, 1000, 50)["announcements"] == 0, "silent count zero " + k)
	check(Owner.row("caught_in_flames")["surface"] == "combat_report_only", "flames report only")
	check(Owner.row("cave_collapse")["displacement"] == "12.25 cited", "D_D displacement")
	check(Owner.row("caught_in_web")["displacement"] == "exempt_letterless", "non-D_D exempt")
	# burning many ticks: once per ignition, counts reconcile
	var b := Owner.repeat_count("caught_in_flames", 500, 1)
	check(b["announcements"] == 1 and b["counts_reconcile_12_8"], "flames repeat once")
	check(Owner.repeat_count("cave_collapse", 0, 3)["announcements"] == 3, "collapse per event")
	var c1 := Owner.chain("cave_in_into_water")
	check(c1["order"][0] == "CAVE_COLLAPSE" and c1["order"][3] == "stranding:silence", "cave chain order")
	var c2 := Owner.chain("stockpile_fire")
	check(c2["order"][2] == "CAUGHT_IN_FLAMES" and c2["order"][3] == "fire_out:silence", "fire chain all-clear silence")
	check(not Owner.row("bogus")["ok"], "unknown label refused")
	check(not Owner.chain("bogus")["ok"], "unknown chain refused")
	check(not Owner.repeat_count("cave_collapse", -1, 1)["ok"], "negative refused")
	if fails == 0:
		print("verify_prompt_12_29_gate PASS PARTIAL census=14 VRF-12.29-environmental-lines open")
		quit(0)
	else:
		print("verify_prompt_12_29_gate FAIL count=", fails)
		quit(1)
