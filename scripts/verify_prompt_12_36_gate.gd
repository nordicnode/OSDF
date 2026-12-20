extends SceneTree
## Prompt 12.36 gate. PASS PARTIAL only:
## VERIFY-29.4-mood-utterance open.
const Owner := preload("res://scripts/mood_demand_conveyance.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 10, "census 5 moods + 5 perceivers")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["strange_mood_pause_recenter"], "mood P:R pin")
	check(Owner.GENUINE["made_artifact_box_pause_recenter"], "made artifact BOX pin")
	check(Owner.GENUINE["mood_building_claimed_pause_recenter"], "claimed P:R pin")
	check(not Owner.GENUINE["conveyance_form_evidenced"], "form interim")
	check(not Owner.GENUINE["demand_wording_evidenced"], "wording never baked")
	for mood in Owner.MOODS:
		var r := Owner.row(mood)
		check(r["ok"], "row " + mood)
		for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
			check(r.has(k), "tuple " + mood + " " + k)
		check(r["range"].contains("12.33 cited"), "range cited " + mood)
		check(r["player"].contains("player-omniscient ruling"), "omniscience labelled " + mood)
	# Check leg: isolated except non-speaking observer
	var iso := Owner.isolated("fey")
	check(iso["ok"] and not iso["communicated"], "isolated uncommunicated")
	check(iso["player"].contains("omniscient ruling"), "isolated player ruling labelled")
	check(Owner.convey("fey", "non_speaking")["received"] == "category", "non-speaking category only")
	check(Owner.convey("fey", "pet")["received"] == "behaviour_only", "pet behaviour only")
	check(Owner.relay("category", "non_speaking")["relayed"] == "category", "non-speaking relay category")
	check(Owner.relay("exact", "non_speaking")["relayed"] == "category", "relay degrades exact")
	check(Owner.relay("behaviour_only", "pet")["relayed"] == "none", "pet relays nothing")
	# then language-sharing citizen: relay exactness
	check(Owner.convey("fey", "citizen")["received"] == "exact", "citizen exact fey")
	check(Owner.relay("exact", "citizen")["relayed"] == "exact", "citizen relay preserves exact")
	check(Owner.convey("secretive", "citizen", 1)["received"] == "category", "secretive category first")
	check(Owner.convey("secretive", "citizen", 3)["received"] == "exact", "secretive grows exact after repeats")
	check(Owner.convey("secretive", "visitor", 9)["received"] == "category", "visitor never exact")
	check(Owner.convey("fell", "child")["received"] == "category", "child category only")
	check(Owner.convey("possessed", "citizen", 9)["received"] == "category", "possessed ceiling category")
	check(Owner.relay("exact", "child")["relayed"] == "category", "child relay degrades")
	check(Owner.relay("none", "citizen")["relayed"] == "none", "nothing received, nothing relayed")
	check(Owner.REPEAT_TICKS > 0 and Owner.RELAY_DELAY_TICKS > 0, "cadence/delay printed interim")
	check(not Owner.row("bogus")["ok"], "unknown mood refused")
	check(not Owner.convey("fey", "bogus")["ok"], "unknown perceiver refused")
	check(not Owner.convey("fey", "citizen", -1)["ok"], "negative repeats refused")
	check(not Owner.relay("bogus", "citizen")["ok"], "unknown received refused")
	if fails == 0:
		print("verify_prompt_12_36_gate PASS PARTIAL census=10 VERIFY-29.4-mood-utterance open")
		quit(0)
	else:
		print("verify_prompt_12_36_gate FAIL count=", fails)
		quit(1)
