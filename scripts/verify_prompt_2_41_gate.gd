extends SceneTree
## Prompt 2.41 gate: tile contention forms.
## Self-test plus staged in-memory uncontested/
## contested/won/lost/queued/preempted/starved/
## deadlocked/no-contention legs, PARTIAL naming
## VERIFY-69-01-F16-2-41-contention and Prompt
## 70.64. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_contention_forms.gd")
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
	check(int(v["rows"]) == 315, "315 rows")
	check(int(v["impossible"]) == 49,
		"49 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: uncontested then contested.
	for surface in Owner.SURFACES:
		var cid: String = "surf_" + surface
		check(Owner.define(s, cid, surface,
			"exclusive", "tile claim",
			"highest_priority", 10, 3,
			"queue")["ok"], "define " + surface)
		var r = Owner.claim(s, cid, "first",
			"creature", 5, 1)
		check(r["ok"]
			and r["outcome"] == "uncontested",
			"uncontested " + surface)
		r = Owner.claim(s, cid, "second",
			"designation", 7, 2)
		check(r["ok"]
			and r["outcome"] == "contested",
			"contested " + surface)
	# Exclusive arbitration by rowed rule only.
	var r = Owner.arbitrate(s,
		"surf_tile_occupancy", "first_arrival")
	check(not r["ok"],
		"winner by unrowed rule refused")
	r = Owner.arbitrate(s, "surf_tile_occupancy",
		"highest_priority")
	check(r["ok"] and r["winner"] == "second",
		"highest priority wins, not arrival")
	check(r["queue"] == ["first"],
		"loser queued, queued apart from lost")
	check(not Owner.present(s,
		"surf_tile_occupancy", "lost")["ok"],
		"queued/won never presented lost")
	# Hazard 1: second exclusive grant refused.
	Owner.claim(s, "surf_tile_occupancy", "third",
		"building", 9, 3)
	check(not Owner.arbitrate(s,
		"surf_tile_occupancy",
		"highest_priority")["ok"],
		"two exclusive holders refused")
	# Strengthless contender refused.
	check(not Owner.claim(s, "surf_tile_designation",
		"weak", "plant", 0, 4)["ok"],
		"contender without strength refused")
	# Lost handling distinct from queued.
	Owner.define(s, "lost1", "item_placement",
		"exclusive", "item tile",
		"first_arrival", 5, 0, "abandon")
	Owner.claim(s, "lost1", "a", "item_stack", 1, 1)
	Owner.claim(s, "lost1", "b", "item_stack", 9, 2)
	r = Owner.arbitrate(s, "lost1", "first_arrival")
	check(r["ok"] and r["winner"] == "a",
		"rowed first-arrival rule wins")
	check(s["claims"]["lost1"]["contenders"]["b"]
		["state"] == "lost", "loser lost as rowed")
	# Shared kind grants all.
	Owner.define(s, "shared1", "fluid_occupation",
		"shared", "fluid tile", "ageing", 5, 0,
		"queue")
	Owner.claim(s, "shared1", "water", "fluid", 3, 1)
	Owner.claim(s, "shared1", "steam", "fluid", 3, 2)
	r = Owner.arbitrate(s, "shared1", "ageing")
	check(r["ok"] and r["holders"].size() == 2,
		"shared grants both")
	# Preemption only where rowed, stronger only.
	Owner.define(s, "pre1", "creature_movement",
		"preemptive", "movement tile",
		"highest_priority", 5, 4, "queue")
	Owner.claim(s, "pre1", "walker", "creature", 5, 1)
	Owner.arbitrate(s, "pre1", "highest_priority")
	check(not Owner.preempt(s, "pre1", "equal",
		"creature", 5, 2)["ok"],
		"equal-strength preemption refused")
	r = Owner.preempt(s, "pre1", "militia",
		"creature", 8, 3)
	check(r["ok"] and r["outcome"] == "preempted"
		and int(r["cost"]) == 4,
		"preemption at rowed cost")
	check(s["claims"]["pre1"]["contenders"]["walker"]
		["state"] == "preempted",
		"preempted distinct from lost")
	check(not Owner.preempt(s,
		"surf_tile_occupancy", "usurper",
		"creature", 99, 9)["ok"],
		"preemption invented contrary to rows")
	# Release grants queued fairly; starvation bound.
	r = Owner.release(s, "pre1", "militia")
	check(r["ok"] and r["winner"] == "walker",
		"release restores preempted from queue")
	Owner.define(s, "starve1",
		"digging_channeling_designation", "queued",
		"dig tile", "ageing", 10, 0, "queue")
	Owner.claim(s, "starve1", "occupant",
		"creature", 9, 1)
	Owner.claim(s, "starve1", "digging",
		"designation", 1, 2)
	Owner.arbitrate(s, "starve1", "ageing")
	r = Owner.wait_ticks(s, "starve1", 10)
	check(r["ok"] and r["outcome"] == "queued",
		"at bound still queued, not starved")
	r = Owner.wait_ticks(s, "starve1", 1)
	check(r["ok"] and r["outcome"] == "starved",
		"past bound starved")
	check(not Owner.present(s, "starve1",
		"deadlocked")["ok"],
		"starved never presented deadlocked")
	r = Owner.release(s, "starve1", "occupant")
	check(r["ok"] and r["winner"] == "digging",
		"starved designation granted on release")
	# Deadlock cycle detected, weakest yields.
	Owner.define(s, "dead1", "building_placement",
		"exclusive", "building tile",
		"highest_priority", 5, 0, "queue")
	Owner.claim(s, "dead1", "wall", "building", 3, 1,
		"floor")
	Owner.claim(s, "dead1", "floor", "building", 6,
		2, "wall")
	r = Owner.detect_deadlock(s, "dead1")
	check(r["ok"] and r["outcome"] == "deadlocked"
		and r["yielding"] == "wall",
		"deadlock cycle, weakest yields")
	check(not Owner.present(s, "dead1",
		"starved")["ok"],
		"deadlocked never presented starved")
	# No-contention explicit, distinct uncontested.
	Owner.define_no_contention(s, "none1",
		"tile_occupancy")
	check(not Owner.claim(s, "none1", "x",
		"creature", 1, 1)["ok"],
		"no-contention claim refused")
	check(not Owner.present(s, "none1",
		"uncontested")["ok"],
		"no-contention never uncontested")
	check(Owner.present(s, "none1",
		"no_contention")["ok"],
		"no-contention explicit")
	# Definition refusals.
	check(not Owner.define(s, "bad1", "nowhere",
		"exclusive", "tile", "ageing", 5, 0,
		"queue")["ok"], "unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"tile_occupancy", "blended", "tile",
		"ageing", 5, 0, "queue")["ok"],
		"blended kind refused")
	check(not Owner.define(s, "bad3",
		"tile_occupancy", "exclusive", "tile",
		"coin_flip", 5, 0, "queue")["ok"],
		"unrowed arbitration refused")
	# Roundtrip verbatim.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"], "roundtrip loads")
	check(loaded["state"]["claims"]["dead1"]
		["variant"] == "deadlocked",
		"roundtrip preserving deadlocked")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["claims"]["surf_tile_occupancy"][
		"holders"] = ["first", "second"]
	check(not Owner.load_state(forged)["ok"],
		"forged two exclusive holders refused")
	forged = Owner.save_state(s)
	forged["claims"]["lost1"][
		"arbitration_rule_used"] = "ageing"
	check(not Owner.load_state(forged)["ok"],
		"forged unrowed-rule winner refused")
	forged = Owner.save_state(s)
	forged["claims"]["none1"]["contenders"] = {
		"x": {"kind": "creature", "strength": 1,
			"arrival": 1, "waited": 0,
			"state": "contested", "waits_on": "",
			"retained": ""}}
	check(not Owner.load_state(forged)["ok"],
		"forged no-contention contenders refused")
	forged = Owner.save_state(s)
	forged["claims"]["starve1"]["contenders"][
		"digging"]["state"] = "starved"
	forged["claims"]["starve1"]["contenders"][
		"digging"]["waited"] = 0
	check(not Owner.load_state(forged)["ok"],
		"forged starved before bound refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-69-01-F16-2-41-contention")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_41_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_41_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
