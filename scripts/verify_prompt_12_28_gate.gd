extends SceneTree
## Prompt 12.28 gate. PASS PARTIAL only: VRF-12.28-hazard-matrix open.
const Owner := preload("res://scripts/dig_hazard_matrix.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 24, "census 21 cells + 3 redesignation")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	check(Owner.GENUINE["dig_cancel_warm_token"] and Owner.GENUINE["dig_cancel_damp_token"], "genuine tokens")
	check(not Owner.GENUINE["aquifer_cancel_token"], "no aquifer token invented")
	check(not Owner.GENUINE["dig_cancel_box"], "no BOX")
	# silent cells staged: up-stair + remove, all hazards
	for d in ["up_stair", "remove_up_stairs_ramps"]:
		for h in Owner.HAZARDS:
			var c := Owner.cell(d, h)
			check(c["verdict"] == "silent" and c["announce"] == "silence", "silent " + d + " " + h)
	# warn-and-cancel cells per hazard
	for d in ["mine", "channel", "down_stair", "updown_stair", "up_ramp"]:
		check(Owner.cell(d, "damp")["announce"] == "DIG_CANCEL_DAMP", "damp " + d)
		check(Owner.cell(d, "warm")["announce"] == "DIG_CANCEL_WARM", "warm " + d)
		var a := Owner.cell(d, "aquifer")
		check(a["verdict"] == "warn_and_cancel" and a["aquifer_mediated"], "aquifer damp-mediated " + d)
	# redesignation deliberate breach + new body + queued routes
	for h in Owner.HAZARDS:
		check(Owner.redesignate("mine", h, true, "direct")["fate"] == "proceeds_deliberate_breach", "breach " + h)
		check(Owner.redesignate("mine", h, false, "macro")["fate"] == "warn_and_cancel_again", "new body " + h)
		check(Owner.redesignate("mine", h, true, "paused")["fate"] == "proceeds_deliberate_breach", "paused same cell " + h)
	check(Owner.redesignate("up_stair", "damp", true, "queued")["fate"] == "proceeds_silent", "silent redesignation")
	check(not Owner.cell("bogus", "damp")["ok"], "unknown designation refused")
	check(not Owner.cell("mine", "bogus")["ok"], "unknown hazard refused")
	check(not Owner.redesignate("mine", "damp", true, "bogus")["ok"], "unknown route refused")
	if fails == 0:
		print("verify_prompt_12_28_gate PASS PARTIAL census=24 VRF-12.28-hazard-matrix open")
		quit(0)
	else:
		print("verify_prompt_12_28_gate FAIL count=", fails)
		quit(1)
