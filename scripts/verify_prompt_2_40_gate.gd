extends SceneTree
## Prompt 2.40 gate: tile synchronisation forms.
## Self-test plus staged in-memory synchronised/
## waiting-at-barrier/released/skewed/late/early/
## missing-participant/desynchronised/
## no-synchronisation legs, PARTIAL naming
## VERIFY-68-01-F16-2-40-synchronisation and Prompt
## 70.63. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_synchronisation_forms.gd")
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
	check(int(v["rows"]) == 216, "216 rows")
	check(int(v["impossible"]) == 24,
		"24 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Fluid barrier: hold, readiness, release.
	var d = Owner.define(s, "fluid1",
		"fluid_magma_flow", "fluid_volume",
		"barrier", ["tile_state", "fluid_step"],
		["support_settled"], "hold_until_release",
		"tile_state_committed", 2, "wait", "wait",
		"wait_next")
	check(d["ok"]
		and d["outcome"] == "waiting_at_barrier",
		"fluid barrier waiting")
	check(not Owner.advance(s, "fluid1",
		"fluid_step")["ok"],
		"fluid ahead of tile state refused")
	check(not Owner.arrive(s, "fluid1",
		"fluid_step", [])["ok"],
		"ready without readiness refused")
	var r = Owner.arrive(s, "fluid1", "tile_state",
		["support_settled"])
	check(r["ok"]
		and r["outcome"] == "waiting_at_barrier",
		"one participant waits at barrier")
	check(not Owner.release(s, "fluid1",
		"tile_state_committed")["ok"],
		"missing participant group waits")
	check(not Owner.present(s, "fluid1",
		"late")["ok"],
		"missing never presented late")
	r = Owner.arrive(s, "fluid1", "fluid_step",
		["support_settled"])
	check(r["ok"] and r["outcome"] == "synchronised",
		"all ready synchronised")
	check(not Owner.release(s, "fluid1",
		"whenever")["ok"],
		"unrowed release trigger refused")
	r = Owner.release(s, "fluid1",
		"tile_state_committed")
	check(r["ok"] and r["outcome"] == "released",
		"released on rowed trigger")
	check(Owner.advance(s, "fluid1",
		"fluid_step")["ok"],
		"fluid advances after release")
	# Cave-in: release before support settles refused.
	Owner.define(s, "cave1", "cave_in_checks",
		"tile", "rendezvous",
		["support_removal", "cavein_check"],
		["support_settled"], "hold_until_release",
		"support_settled", 0, "wait", "wait",
		"refused")
	Owner.arrive(s, "cave1", "support_removal",
		["support_settled"])
	Owner.arrive(s, "cave1", "cavein_check",
		["support_settled"])
	check(not Owner.release(s, "cave1",
		"support_removed")["ok"],
		"cave-in early release refused")
	check(Owner.release(s, "cave1",
		"support_settled")["ok"],
		"cave-in released when settled")
	# Skew inside tolerance held, outside desync.
	Owner.define(s, "temp1", "temperature_updates",
		"temperature_cell", "phase_lock",
		["cell_a", "cell_b"], ["sampled"],
		"hold_until_release", "phase_point", 3,
		"wait", "wait", "wait_next")
	r = Owner.arrive(s, "temp1", "cell_a",
		["sampled"], 2)
	check(r["ok"] and r["outcome"] == "skewed",
		"skew inside tolerance held skewed")
	check(not Owner.present(s, "temp1",
		"synchronised")["ok"],
		"skewed never synchronised")
	r = Owner.arrive(s, "temp1", "cell_b",
		["sampled"], 9)
	check(r["ok"]
		and r["outcome"] == "desynchronised",
		"skew outside tolerance desynchronised")
	check(not Owner.release(s, "temp1",
		"phase_point")["ok"],
		"desynchronised not released synchronised")
	check(not Owner.present(s, "temp1",
		"no_synchronisation")["ok"],
		"desynchronised never no-synchronisation")
	# Early held, late joins next, missing substitute.
	Owner.define(s, "dig1",
		"tile_designation_digging",
		"designation_batch", "simultaneous_start",
		["batch_a", "batch_b"], ["designated"],
		"hold_with_timeout", "start_tick", 1,
		"wait", "substitute", "wait_next")
	r = Owner.arrive(s, "dig1", "batch_a",
		["designated"], 0, "early")
	check(r["ok"] and r["outcome"] == "early",
		"early participant held early")
	Owner.mark_missing(s, "dig1", "batch_b")
	check(not Owner.present(s, "dig1",
		"late")["ok"], "missing distinct late")
	check(not Owner.release(s, "dig1",
		"start_tick")["ok"],
		"missing awaits substitute")
	r = Owner.substitute(s, "dig1", "batch_b",
		"batch_c")
	check(r["ok"]
		and r["outcome"] == "waiting_at_barrier",
		"missing substituted redundancy cited")
	Owner.arrive(s, "dig1", "batch_a",
		["designated"])
	check(Owner.release(s, "dig1",
		"start_tick")["ok"], "digging released")
	r = Owner.arrive(s, "dig1", "batch_d",
		["designated"], 0, "late")
	check(r["ok"] and r["outcome"] == "late"
		and r["join_rule"] == "wait_next",
		"late waits next rendezvous")
	# Missing proceed and desynchronise handlings.
	Owner.define(s, "build1",
		"construction_placement", "tile",
		"simultaneous_finish",
		["wall_a", "wall_b"], ["materials"],
		"hold_abandonable", "finish_tick", 0,
		"proceed", "proceed", "join_current",
		"staggered")
	Owner.arrive(s, "build1", "wall_a",
		["materials"])
	Owner.mark_missing(s, "build1", "wall_b")
	r = Owner.release(s, "build1", "finish_tick")
	check(r["ok"] and r["outcome"] == "released"
		and r["release_mode"] == "staggered"
		and r["missing"].size() == 1,
		"missing proceed staggered recorded")
	Owner.define(s, "reveal1", "tile_reveal_hiding",
		"reveal_frontier", "barrier",
		["frontier_a", "frontier_b"], ["revealed"],
		"hold_interruptible", "reveal_tick", 0,
		"desynchronise", "desynchronise",
		"refused")
	Owner.arrive(s, "reveal1", "frontier_a",
		["revealed"])
	r = Owner.release(s, "reveal1", "reveal_tick")
	check(r["ok"]
		and r["outcome"] == "desynchronised",
		"missing desynchronises as rowed")
	# No-synchronisation explicit.
	r = Owner.define_no_synchronisation(s, "none1",
		"temperature_updates")
	check(r["ok"]
		and r["outcome"] == "no_synchronisation",
		"no-synchronisation explicit")
	check(not Owner.release(s, "none1",
		"phase_point")["ok"],
		"no-synchronisation release refused")
	check(not Owner.desynchronise(s, "none1",
		"drift")["ok"],
		"desync never collapsed into no-sync")
	check(Owner.advance(s, "none1",
		"temperature")["ok"],
		"no-sync surface advances uncoordinated")
	# Definition refusals.
	check(not Owner.define(s, "bad1", "nowhere",
		"tile", "barrier", ["a", "b"], [],
		"hold_until_release", "t", 0, "wait",
		"wait", "wait_next")["ok"],
		"unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"cave_in_checks", "tile", "barrier",
		["a", "b"], [], "none", "t", 0, "wait",
		"wait", "wait_next")["ok"],
		"invented hold rule refused")
	check(not Owner.define(s, "bad3",
		"cave_in_checks", "tile", "barrier",
		["a", "b"], [], "hold_until_release",
		"t", -1, "wait", "wait",
		"wait_next")["ok"],
		"invented skew tolerance refused")
	check(not Owner.define(s, "bad4",
		"cave_in_checks", "tile", "barrier",
		["only"], [], "hold_until_release", "t",
		0, "wait", "wait", "wait_next")["ok"],
		"single participant refused")
	# Roundtrip + forged saves.
	var loaded = Owner.load_state(Owner.save_state(s))
	check(loaded["ok"], "roundtrip verbatim")
	var forged = Owner.save_state(s)
	forged["groups"]["none1"]["kind"] = "barrier"
	check(not Owner.load_state(forged)["ok"],
		"forged desync as no-sync refused")
	forged = Owner.save_state(s)
	forged["groups"]["temp1"]["variant"] = \
		"synchronised"
	check(not Owner.load_state(forged)["ok"],
		"forged skewed synchronised refused")
	forged = Owner.save_state(s)
	forged["groups"]["build1"]["variant"] = "late"
	check(not Owner.load_state(forged)["ok"],
		"forged missing as late refused")
	forged = Owner.save_state(s)
	forged["groups"]["fluid1"]["released_by"] = \
		"whenever"
	check(not Owner.load_state(forged)["ok"],
		"forged unrowed-trigger release refused")
	forged = Owner.save_state(s)
	forged["groups"]["fluid1"]["missing_handling"] \
		= "wait"
	forged["groups"]["fluid1"]["participants"]\
		["fluid_step"]["state"] = "missing"
	check(not Owner.load_state(forged)["ok"],
		"forged released while missing waits refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-68-01-F16-2-40-synchronisation"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_40_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_40_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
