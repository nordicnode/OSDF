extends SceneTree
## Prompt 12.34 gate. PASS PARTIAL only:
## VERIFY-29.2-discovery-propagation open.
const Owner := preload("res://scripts/discovery_propagation.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 20, "census 5 observers x 4 combos")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	# genuine pins: labels/flags only, propagation unevidenced
	check(Owner.GENUINE["ambush_family_pause_recenter"], "ambush family P:R")
	check(Owner.GENUINE["ambush_hero_box"], "ambush hero BOX")
	check(Owner.GENUINE["creature_steals_object_display_only"], "steals display only")
	check(not Owner.GENUINE["propagation_act_evidenced"], "act interim")
	check(not Owner.GENUINE["who_learns_evidenced"], "who-learns interim")
	check(not Owner.GENUINE["alert_consequence_evidenced"], "alert interim")
	# full tuple, ranges cited never redefined
	for obs in Owner.OBSERVERS:
		var r := Owner.row(obs)
		check(r["ok"], "row " + obs)
		for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
			check(r.has(k), "tuple " + obs + " " + k)
		check(r["range"].contains("12.33 cited"), "range cited " + obs)
	# merchant-only reveal, no citizen: silent, no alert (Check leg)
	var m := Owner.propagate("merchant", false, true, false)
	check(m["fortress_tick"] == -1 and m["player_announcement"] == "none" and not m["alert_allowed"], "merchant-only silent")
	# merchant reports at depot: fortress learns after delay
	var mr := Owner.propagate("merchant", false, true, true)
	check(mr["fortress_tick"] == 50 and mr["alert_allowed"], "merchant report propagates")
	# merchant killed before report: silent even though spotted
	var mk := Owner.propagate("merchant", false, false, true)
	check(mk["fortress_tick"] == -1 and not mk["alert_allowed"], "merchant killed silent")
	# trap-only reveal unwatched: nobody learns (Check leg)
	var t := Owner.propagate("trap", false, true, true)
	check(t["who_knows"] == "nobody" and t["fortress_tick"] == -1 and not t["alert_allowed"], "trap-only silent")
	var tw := Owner.propagate("trap", true, true, false)
	check(tw["fortress_tick"] == 50 and tw["alert_allowed"], "trap witnessed propagates")
	# sole citizen spotter killed before shout (Check leg)
	var ck := Owner.propagate("citizen", false, false, false)
	check(ck["fortress_tick"] == -1 and ck["player_announcement"] == "none", "spotter killed silent")
	var cs := Owner.propagate("citizen", false, true, false)
	check(cs["fortress_tick"] == 50 and cs["alert_allowed"], "citizen shout propagates")
	# pet cannot report; relay only when citizen observes
	check(Owner.propagate("pet", false, true, true)["fortress_tick"] == -1, "pet alone silent")
	check(Owner.propagate("pet", true, true, false)["fortress_tick"] == 50, "pet relay propagates")
	# ambusher death undiscovered: no line; corpse found propagates
	check(Owner.propagate("ambusher_death", false, false, false)["player_announcement"] == "none", "undiscovered death silent")
	check(Owner.propagate("ambusher_death", true, false, false)["fortress_tick"] == 50, "corpse found propagates")
	# alert never precedes fortress knowledge; omniscient labelled
	check(cs["alert_note"].contains("omniscient ruling"), "alert ruling labelled")
	check(m["alert_note"].contains("require fortress knowledge"), "alert gate printed")
	# refusals
	check(not Owner.row("bogus")["ok"], "unknown observer row refused")
	check(not Owner.propagate("bogus", true, true, true)["ok"], "unknown observer refused")
	if fails == 0:
		print("verify_prompt_12_34_gate PASS PARTIAL census=20 VERIFY-29.2-discovery-propagation open")
		quit(0)
	else:
		print("verify_prompt_12_34_gate FAIL count=", fails)
		quit(1)
