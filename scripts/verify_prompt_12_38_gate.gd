extends SceneTree
## Prompt 12.38 gate. PASS PARTIAL only:
## VERIFY-29.6-cascade-audibility open.
const Owner := preload("res://scripts/cascade_signalling.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 27, "census 3 signals + 15 reactions + 9 repeats")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["cave_collapse_pause_recenter"], "collapse pin")
	check(not Owner.GENUINE["caught_in_flames_dwarf_log"], "flames no dwarf log")
	check(not Owner.GENUINE["flounder_dwarf_log"], "flounder adventure only")
	check(not Owner.GENUINE["dwarf_scream_class"], "no scream class")
	check(not Owner.GENUINE["dwarf_smoke_class"], "no smoke class")
	check(not Owner.GENUINE["dwarf_rumble_class"], "no rumble class")
	check(Owner.GENUINE["caveins_toggle"], "CAVEINS toggle")
	check(Owner.GENUINE["temperature_toggle"], "TEMPERATURE toggle")
	check(not Owner.GENUINE["signal_range_evidenced"], "range interim")
	for c in Owner.CLASSES:
		var s := Owner.signal_row(c)
		check(s["ok"], "signal " + c)
		for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
			check(s.has(k), "tuple " + c + " " + k)
		check(s["failure"].contains("still fires"), "pinned class ungated " + c)
		for p in Owner.PERCEIVERS:
			check(Owner.reaction(c, p, true)["verdict"] != "none_unperceived", "perceived reacts " + c + " " + p)
			check(Owner.reaction(c, p, false)["verdict"] == "none_unperceived", "unperceived silent " + c + " " + p)
	# Check legs: sealed vs witnessed collapse, drowning range
	check(Owner.reaction("collapse", "citizen", false)["verdict"] == "none_unperceived", "sealed collapse summons nobody")
	check(Owner.reaction("collapse", "citizen", true)["verdict"] == "flee", "witnessed collapse flees")
	check(Owner.repeat_gate("collapse", false, false)["verdict"] == "pinned_class_fires_regardless", "sealed collapse still pauses")
	check(Owner.repeat_gate("collapse", false, false)["announce"] == "CAVE_COLLAPSE", "pinned token")
	check(Owner.reaction("drowning", "citizen", true)["verdict"] == "rescue", "scream in range rescues")
	check(Owner.reaction("drowning", "citizen", false)["verdict"] == "none_unperceived", "beyond scream range nobody")
	check(Owner.reaction("fire", "citizen", true)["verdict"] == "fetch_water", "fire fetch water")
	check(Owner.repeat_gate("fire", true, false)["verdict"] == "repeat_for_new_perceiver", "repeat new perceiver")
	check(Owner.repeat_gate("fire", false, true)["verdict"] == "repeat_on_escalation", "repeat escalation")
	check(Owner.repeat_gate("drowning", false, false)["failure"].contains("never suppresses"), "gating never suppresses pinned")
	check(not Owner.signal_row("bogus")["ok"], "unknown class refused")
	check(not Owner.reaction("collapse", "bogus", true)["ok"], "unknown perceiver refused")
	check(not Owner.reaction("bogus", "citizen", true)["ok"], "unknown reaction class refused")
	check(not Owner.repeat_gate("bogus", false, false)["ok"], "unknown repeat class refused")
	if fails == 0:
		print("verify_prompt_12_38_gate PASS PARTIAL census=27 VERIFY-29.6-cascade-audibility open")
		quit(0)
	else:
		print("verify_prompt_12_38_gate FAIL count=", fails)
		quit(1)
