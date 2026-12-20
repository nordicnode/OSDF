extends SceneTree
## Prompt 7.11 gate PARTIAL.
const Owner = preload("res://scripts/follow_camera_order.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 30, "census 6x5")
	for r in rows:
		check(r["ok"], "row ok")
		check(r["verify"] == "VERIFY-39.18-7-11-concurrency", "verify row")
		check("interim" in r["label"], "interim label")
		for k in ["order_key", "read_basis", "atomic_unit",
				"claim_winner", "loser_fate", "queue",
				"exactly_once", "permutation",
				"centre_basis", "termination", "surface"]:
			check(String(r[k]).length() > 0, "tuple field " + k)
	check(Owner.GENUINE["look_follow_key"] == "F", "look follow F")
	check(Owner.GENUINE["unitview_follow_key"] == "f", "unitview follow f")
	check(not Owner.GENUINE["update_order_evidenced"], "order unevidenced")
	var st := {"following": true,
		"centre": Vector3i(5, 5, 1), "zoom": 0}
	# Move: post-event basis same tick, no lag.
	var m := Owner.resolve_tick(st, "move", "none",
		Vector3i(6, 5, 1), Vector3i.ZERO)
	check(m["centre"] == Vector3i(6, 5, 1), "move post-event")
	check(m["following"], "move keeps follow")
	# Teleport snaps post-event.
	var tp := Owner.resolve_tick(st, "teleport", "none",
		Vector3i(40, 40, 3), Vector3i.ZERO)
	check(tp["centre"] == Vector3i(40, 40, 3), "teleport snap")
	# Death/exit: last position, follow ends.
	for ev in ["death", "map_exit"]:
		var d := Owner.resolve_tick(st, ev, "none",
			Vector3i(6, 5, 1), Vector3i.ZERO)
		check(d["centre"] == Vector3i(6, 5, 1), ev + " last pos")
		check(not d["following"], ev + " ends follow")
	# Undiscovered: frozen, dormant, not ended.
	var u := Owner.resolve_tick(st, "undiscovered", "none",
		Vector3i(5, 5, 1), Vector3i.ZERO)
	check(u["following"] and u["dormant"], "undiscovered dormant")
	# Pan same tick wins and ends follow,
	# even on move/death ticks.
	for ev in Owner.EVENTS:
		var p := Owner.resolve_tick(st, ev, "pan",
			Vector3i(6, 5, 1), Vector3i(10, 0, 0))
		check(p["centre"] == Vector3i(16, 5, 1), ev + " pan wins")
		check(not p["following"], ev + " pan ends follow")
	# Zoom never ends follow; pan+zoom both apply.
	var z := Owner.resolve_tick(st, "move", "zoom",
		Vector3i(6, 5, 1), Vector3i.ZERO)
	check(z["following"] and z["zoom"] == 1, "zoom keeps follow")
	var pz := Owner.resolve_tick(st, "move", "pan_and_zoom",
		Vector3i(6, 5, 1), Vector3i(0, 3, 0))
	check(pz["centre"] == Vector3i(6, 8, 1) and pz["zoom"] == 1
		and not pz["following"], "pan and zoom")
	# Toggle ends at current centre basis.
	var tg := Owner.resolve_tick(st, "move", "follow_toggle",
		Vector3i(6, 5, 1), Vector3i.ZERO)
	check(not tg["following"], "toggle ends")
	# Not following: tick changes nothing.
	var nf := Owner.resolve_tick({"following": false,
		"centre": Vector3i(1, 1, 0), "zoom": 2},
		"move", "pan", Vector3i(9, 9, 9), Vector3i(5, 5, 0))
	check(nf["centre"] == Vector3i(1, 1, 0), "not following inert")
	# Save/load exactly once; dead never resurrects.
	var s := Owner.deserialize(Owner.serialize(
		{"following": true, "centre": Vector3i(6, 5, 1),
		"zoom": 1, "target_dead": false}))
	check(s["following"] and s["centre"] == Vector3i(6, 5, 1)
		and s["zoom"] == 1, "save/load roundtrip")
	var dead := Owner.deserialize(
		{"following": true, "centre": Vector3i(6, 5, 1),
		"zoom": 0, "target_dead": true})
	check(not dead["following"], "dead no resurrection")
	# Refusals.
	check(not Owner.row("bogus", "pan")["ok"], "unknown event refused")
	check(not Owner.row("move", "bogus")["ok"], "unknown input refused")
	check(Owner.hazards().size() == 4, "hazards ruled")
	if failures == 0:
		print("verify_prompt_7_11_gate PASS PARTIAL")
	quit(1 if failures else 0)
