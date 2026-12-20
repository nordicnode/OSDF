extends SceneTree
## Prompt 12.32 gate. PASS PARTIAL only:
## VRF-12.32-warning-acknowledgement open.
const Owner := preload("res://scripts/hazard_warning_acknowledgement.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 16, "census 3 keying + 9 triggers + 3 save + 1 display")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	check(Owner.GENUINE["dig_cancel_warm_token"] and Owner.GENUINE["dig_cancel_damp_token"], "genuine tokens")
	check(not Owner.GENUINE["dig_cancel_box"], "no BOX")
	check(not Owner.GENUINE["acknowledgement_surface_evidenced"], "no ack surface invented as classic")
	check(not Owner.GENUINE["cue_rendering_evidenced"], "cue unevidenced")
	# keying uniform per class, null model printed
	for h in Owner.HAZARDS:
		var k := Owner.keying(h)
		check(k["key"] == "connected hazard body + hazard class", "key " + h)
		check(k["null_model"].contains("no acknowledgement state"), "null model " + h)
	# silent triggers: scope exactly what confirm granted
	for t in ["same_tiles_same_body", "new_tiles_same_body",
			"different_designation_same_body", "time_expiry",
			"season_expiry"]:
		for h in Owner.HAZARDS:
			var r := Owner.rewarn(t, h)
			check(r["verdict"] == "silent" and r["announce"] == "silence", "silent " + t + " " + h)
	# warn triggers: scope never exceeds key
	for t in ["same_class_different_body", "different_class_same_body",
			"hazard_state_change", "new_level_same_body"]:
		check(Owner.rewarn(t, "damp")["announce"] == "DIG_CANCEL_DAMP", "warn damp " + t)
		check(Owner.rewarn(t, "warm")["announce"] == "DIG_CANCEL_WARM", "warn warm " + t)
		check(Owner.rewarn(t, "aquifer")["announce"] == "DIG_CANCEL_DAMP", "warn aquifer damp-mediated " + t)
	# save fate
	check(Owner.save_fate("save_and_reload_same_save")["fate"].contains("persist"), "persist")
	check(Owner.save_fate("load_older_save")["fate"].contains("never resurrect"), "no resurrection")
	check(Owner.save_fate("hazard_gone_on_load")["fate"].contains("inert"), "inert record")
	# scope display indistinguishable, cue VERIFY only
	var d := Owner.scope_display()
	check(d["rendering"].contains("indistinguishable"), "no invented marker")
	check(d["cue"].contains("unevidenced"), "cue not classic-evidenced")
	# refusals
	check(not Owner.keying("bogus")["ok"], "unknown hazard refused")
	check(not Owner.rewarn("bogus", "damp")["ok"], "unknown trigger refused")
	check(not Owner.rewarn("same_tiles_same_body", "bogus")["ok"], "unknown hazard trigger refused")
	check(not Owner.save_fate("bogus")["ok"], "unknown save event refused")
	if fails == 0:
		print("verify_prompt_12_32_gate PASS PARTIAL census=16 VRF-12.32-warning-acknowledgement open")
		quit(0)
	else:
		print("verify_prompt_12_32_gate FAIL count=", fails)
		quit(1)
