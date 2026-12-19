extends SceneTree
## Prompt 2.37 gate: tile feedback forms.
## Self-test plus staged in-memory regulated/
## unregulated/feedback/feedforward/positive/
## negative/stable/oscillating/overshooting/
## saturated/no-feedback legs, PARTIAL naming
## VERIFY-65-01-F16-2-37-feedback and Prompt
## 70.60. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_feedback_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 264, "264 rows")
	check(int(v["impossible"]) == 36,
		"36 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Negative feedback: fluid depth to setpoint.
	var d = Owner.define(s, "fluid1",
		"fluid_temperature_tile", "tile:12,40,13",
		"fluid_depth", "tile_state", 4, 0,
		"flow_rule", "player_order",
		"fluid_response", 1, 0, 10,
		"negative_feedback", 7)
	check(d["ok"]
		and d["outcome"] == "negative_feedback",
		"negative feedback loop defined")
	check(not Owner.sense(s, "fluid1",
		"temperature", 9000)["ok"],
		"unsensed variable refused")
	var r = Owner.sense(s, "fluid1",
		"fluid_depth", 7)
	check(r["ok"] and r["deviation"] == 3,
		"sensed deviation above setpoint")
	r = Owner.step(s, "fluid1", 0)
	check(r["ok"] and r["scheduled"] == -3
		and r["discarded"] == 0,
		"correcting response scheduled")
	r = Owner.advance_time(s, "fluid1", 0)
	check(r["ok"] and r["value"] == 4
		and r["outcome"] == "stable",
		"loop settles stable at setpoint")
	check(not Owner.present(s, "fluid1",
		"positive_feedback")["ok"],
		"negative never presented positive")
	# Deadband: inside threshold, no response.
	Owner.define(s, "temp1",
		"fluid_temperature_tile", "tile:3,3,12",
		"temperature", "tile_state", 10000, 50,
		"temp_rule", "player_order",
		"temp_response", 1, 0, 500,
		"negative_feedback", 10030)
	r = Owner.step(s, "temp1", 0)
	check(r["ok"] and r["outcome"] == "stable"
		and r["pending"] == 0,
		"deadband deviation stable, no response")
	# Positive feedback amplifies, never negative.
	Owner.define(s, "wear1",
		"tile_occupancy_wear_contamination",
		"tile:8,8,13", "occupancy", "tile_state",
		0, 0, "wear_rule", "player_order",
		"wear_response", 1, 0, 100,
		"positive_feedback", 2)
	r = Owner.step(s, "wear1", 0)
	check(r["ok"] and r["scheduled"] == 2,
		"positive response amplifies deviation")
	r = Owner.advance_time(s, "wear1", 0)
	check(r["value"] == 4,
		"positive feedback runs away from setpoint")
	check(not Owner.present(s, "wear1",
		"negative_feedback")["ok"],
		"positive never presented negative")
	# Feedforward acts before deviation.
	Owner.define(s, "dig1", "digging_channeling",
		"region:dig", "completion_progress",
		"job_state", 4, 0, "dig_rule",
		"player_order", "dig_response", 1, 0,
		10, "feedforward", 4)
	r = Owner.disturb(s, "dig1", 3)
	check(r["ok"] and r["scheduled"] == -3
		and r["deviation"] == 0,
		"feedforward responds before deviation")
	check(not Owner.step(s, "dig1", 0)["ok"],
		"feedforward feedback-step refused")
	check(not Owner.present(s, "dig1",
		"feedback")["ok"],
		"feedforward never presented feedback")
	check(not Owner.disturb(s, "fluid1", 1)["ok"],
		"feedback loop disturbance path refused")
	# Saturation caps and records the discard.
	Owner.define(s, "build1",
		"construction_placement", "site:wall",
		"completion_progress", "job_state", 0, 0,
		"build_rule", "player_order",
		"build_response", 10, 0, 20,
		"negative_feedback", 5)
	r = Owner.step(s, "build1", 0)
	check(r["ok"] and r["scheduled"] == -20
		and r["discarded"] == 30
		and r["outcome"] == "saturated",
		"saturated response clamped, discard rowed")
	check(not Owner.present(s, "build1",
		"stable")["ok"],
		"saturated never presented stable")
	check(Owner.present(s, "build1",
		"saturated")["ok"],
		"saturated distinguishable from stable")
	# Delay: deviations inside the lag queue.
	Owner.define(s, "smooth1",
		"smoothing_engraving", "tile:6,6,13",
		"completion_progress", "job_state", 0, 0,
		"smooth_rule", "player_order",
		"smooth_response", 1, 5, 10,
		"negative_feedback", 3)
	r = Owner.step(s, "smooth1", 0)
	check(r["ok"] and r["pending"] == 1,
		"response delayed by rowed lag")
	r = Owner.step(s, "smooth1", 2)
	check(r["ok"] and r["pending"] == 2
		and r["value"] == 3,
		"deviation inside lag queued, not dropped")
	r = Owner.advance_time(s, "smooth1", 5)
	check(r["pending"] == 0 and r["applied"] == -6,
		"queued responses land after delay")
	# Overshoot then oscillation, never stable.
	Owner.define(s, "osc1",
		"fluid_temperature_tile", "tile:9,9,13",
		"fluid_depth", "tile_state", 0, 0,
		"flow_rule", "player_order",
		"fluid_response", 3, 0, 100,
		"negative_feedback", 2)
	Owner.step(s, "osc1", 0)
	r = Owner.step(s, "osc1", 0)
	check(r["ok"] and r["value"] == -4
		and r["outcome"] == "overshooting",
		"overshoot past setpoint named")
	r = Owner.step(s, "osc1", 0)
	check(r["ok"] and r["value"] == 8
		and r["outcome"] == "oscillating",
		"repeated overshoot oscillates tile to tile")
	check(not Owner.present(s, "osc1",
		"stable")["ok"],
		"oscillating never presented stable")
	# Hazard 1: re-issuing completed designation.
	Owner.define(s, "des1",
		"tile_designation_removal", "region:dig",
		"designation_state", "designation_state",
		0, 0, "designation_rule", "player_order",
		"designation_response", 1, 0, 10,
		"negative_feedback", 1)
	Owner.mark_completed(s, "des1", "5,5,13")
	check(not Owner.reissue(s, "des1",
		"5,5,13")["ok"],
		"completed tile work never re-issued")
	check(Owner.reissue(s, "des1", "6,5,13")["ok"],
		"incomplete tile work re-issuable")
	# Gain/delay invented contrary to rows.
	check(not Owner.amend(s, "fluid1", 9, 9,
		"builder_whim")["ok"],
		"invented gain/delay refused")
	r = Owner.amend(s, "fluid1", 2, 1,
		"rowed_amendment")
	check(r["ok"] and r["gain"] == 2,
		"rowed amendment exact")
	# Override only by the rowed overrider.
	check(not Owner.override_response(s,
		"fluid1", "stranger", 1)["ok"],
		"unrowed override refused")
	check(Owner.override_response(s, "fluid1",
		"player_order", 1)["ok"],
		"rowed override exact")
	# Unregulated explicit, distinct regulated.
	Owner.define_unregulated(s, "unreg1",
		"tile_occupancy_wear_contamination",
		"tile:1,1,13", "occupancy", 3)
	check(Owner.sense(s, "unreg1",
		"occupancy", 5)["ok"],
		"unregulated surface still sensed")
	check(not Owner.step(s, "unreg1", 0)["ok"],
		"unregulated never decides/responds")
	check(not Owner.present(s, "unreg1",
		"regulated")["ok"],
		"unregulated never presented regulated")
	check(Owner.present(s, "unreg1",
		"unregulated")["ok"],
		"unregulated explicit")
	# No-feedback explicit, distinct unregulated.
	Owner.define_no_feedback(s, "none1",
		"tile_designation_removal", "tile:0,0,0")
	check(not Owner.sense(s, "none1",
		"designation_state", 1)["ok"],
		"no-feedback no sensor invented")
	check(not Owner.step(s, "none1", 0)["ok"],
		"no-feedback never responds")
	check(not Owner.present(s, "none1",
		"unregulated")["ok"],
		"no-feedback distinct unregulated")
	check(Owner.present(s, "none1",
		"no_feedback")["ok"],
		"no-feedback explicit")
	check(not Owner.define(s, "bad1", "nowhere",
		"x", "fluid_depth", "tile_state", 0, 0,
		"c", "o", "a", 1, 0, 10,
		"negative_feedback", 0)["ok"],
		"unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"digging_channeling", "x", "whim",
		"tile_state", 0, 0, "c", "o", "a", 1, 0,
		10, "negative_feedback", 0)["ok"],
		"unrowed sensed variable refused")
	check(not Owner.define(s, "bad3",
		"digging_channeling", "x", "fluid_depth",
		"tile_state", 0, 0, "c", "o", "a", 0, 0,
		10, "negative_feedback", 0)["ok"],
		"unrowed zero gain refused")
	# Save/load roundtrip and forged refusals.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"]
		and loaded["state"]["loops"]["build1"]
			["variant"] == "saturated",
		"roundtrip preserves saturated")
	check(loaded["ok"]
		and loaded["state"]["loops"]["osc1"]
			["variant"] == "oscillating",
		"roundtrip preserves oscillating")
	var forged = Owner.save_state(s)
	forged["loops"]["build1"]["variant"] = "stable"
	check(not Owner.load_state(forged)["ok"],
		"forged saturated-as-stable refused")
	forged = Owner.save_state(s)
	forged["loops"]["wear1"]["variant"] = \
		"negative_feedback"
	check(not Owner.load_state(forged)["ok"],
		"forged positive-as-negative refused")
	forged = Owner.save_state(s)
	forged["loops"]["dig1"]["variant"] = \
		"negative_feedback"
	check(not Owner.load_state(forged)["ok"],
		"forged feedforward-as-feedback refused")
	forged = Owner.save_state(s)
	forged["loops"]["none1"]["gain"] = 3
	check(not Owner.load_state(forged)["ok"],
		"forged no-feedback response refused")
	forged = Owner.save_state(s)
	forged["loops"]["unreg1"]["controller"] = \
		"invented_controller"
	check(not Owner.load_state(forged)["ok"],
		"forged unregulated controller refused")
	forged = Owner.save_state(s)
	forged["loops"]["osc1"]["variant"] = "stable"
	check(not Owner.load_state(forged)["ok"],
		"forged oscillating-as-stable refused")
	forged = Owner.save_state(s)
	forged["loops"]["fluid1"]["gain"] = -1
	check(not Owner.load_state(forged)["ok"],
		"forged invented gain refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-65-01-F16-2-37-feedback"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_37_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_37_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
