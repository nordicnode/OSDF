extends SceneTree
## Prompt 7.8 gate PASS PARTIAL: break-cause
## census, unknown causes indistinguishable,
## no flip before entitlement, no auto
## re-acquisition.
const Owner := preload(
	"res://scripts/camera_break_feedback.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 13, "census 13")
	for r in rows:
		for k in ["cause", "host", "entitled",
				"camera_fate", "signal",
				"equivalence", "reveals",
				"verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		check(r["reveals"] == false,
			"break feedback never reveals")
		check(r["camera_fate"] != ""
			and r["signal"] != "",
			"fate and signal printed, silence ruled")
	check(Owner.GENUINE["look_follow_key"] == "F",
		"look follow pin")
	check(Owner.GENUINE["hotkey_slots"] == 16,
		"hotkey slots pin")
	check(Owner.GENUINE["citizen_death_announcement"]
		== "A_D:D_D:UCR_A", "death announcement pin")
	check(not Owner.GENUINE["break_feedback_evidenced"],
		"break feedback unevidenced")
	# Unknown causes indistinguishable.
	var unknown := ["dies_unknown",
		"leaves_map_unknown",
		"becomes_undiscovered",
		"removed_other_unknown"]
	var first = Owner.decide(unknown[0], 100, 160)
	for c in unknown:
		var d = Owner.decide(c, 100, 160)
		check(d["ok"]
			and d["camera_fate"] == first["camera_fate"]
			and d["signal"] == first["signal"]
			and d["flip_tick"] == 160
			and not d["message_before_entitled"],
			"unknown form identical " + c)
	# Known death distinct, flips at event.
	var known = Owner.decide("dies_known", 100, 100)
	check(known["ok"] and known["flip_tick"] == 100
		and known["camera_fate"] != first["camera_fate"],
		"known death distinct row")
	# Hotkey invalidation generic, changed silent.
	var inv = Owner.decide("hotkey_invalidated", 100, 100)
	check(inv["ok"] and "generic" in inv["signal"]
		and "encodes nothing" in inv["camera_fate"],
		"hotkey refusal encodes nothing")
	var chg = Owner.decide("hotkey_now_changed", 100, 100)
	check(chg["ok"] and "silence" in chg["signal"]
		and "known view" in chg["camera_fate"],
		"changed hotkey masked, silent")
	var unrev = Owner.decide("hotkey_now_unrevealed", 100, 100)
	check(unrev["ok"] and not unrev["reveals"]
		and "nothing refreshed" in unrev["camera_fate"],
		"unrevealed hotkey refreshes nothing")
	# No automatic re-acquisition.
	for c in ["rediscovered", "returns_to_map", "replaced"]:
		var d = Owner.decide(c, 100, 100)
		check(d["ok"] and not d["auto_reacquire"],
			"no auto re-acquire " + c)
	# Negatives.
	check(not Owner.decide("ghost", 100, 100)["ok"],
		"unknown cause refused")
	check(not Owner.decide("dies_unknown", 160, 100)["ok"],
		"entitled before event refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_7_8_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=13")
	else:
		print("verify_prompt_7_8_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
