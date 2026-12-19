extends SceneTree
## Prompt 2.36 gate: tile interruption forms.
## Self-test plus staged in-memory running/
## interrupted/preempted/suspended/resumed/
## restarted/abandoned/compensated/
## uninterruptible/no-interruption legs,
## PARTIAL naming
## VERIFY-64-01-F16-2-36-interruption and
## Prompt 70.59. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_interruption_forms.gd")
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
	check(int(v["rows"]) == 300, "300 rows")
	check(int(v["impossible"]) == 45,
		"45 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Digging stopped by danger, continue resume.
	var d = Owner.define(s, "dig1",
		"digging_construction_tile",
		"dig:10,10,13", 5, "immediate",
		"continue", 3, 100, 7,
		["danger", "order", "cancellation"],
		["need"], ["save_load"], false)
	check(d["ok"] and d["outcome"] == "running",
		"running dig defined")
	Owner.set_work(s, "dig1", "dwarf:1",
		"10,10,13", "dig", ["pick"])
	Owner.advance(s, "dig1", 40)
	# Hazard 1: partial progress, no finished tile.
	check(not Owner.finish_tile(s, "dig1")["ok"],
		"partial dig invents no finished tile")
	check(Owner.interrupt(s, "dig1", "need", 9)
		["outcome"] == "queued",
		"need queues, work keeps running")
	check(Owner.interrupt(s, "dig1",
		"save_load", 9)["outcome"] == "ignored",
		"save/load source ignored as rowed")
	check(not Owner.interrupt(s, "dig1",
		"destruction", 9)["ok"],
		"unrowed source refused")
	var r = Owner.interrupt(s, "dig1",
		"danger", 9)
	check(r["ok"] and r["outcome"] == "interrupted"
		and r["saved_progress"] == 40,
		"danger interrupts, progress saved")
	check(not Owner.present(s, "dig1",
		"running")["ok"],
		"interrupted never presented running")
	check(not Owner.advance(s, "dig1", 10)["ok"],
		"suspended work does not advance")
	# Hazard 2: changed tile blocks continue.
	check(not Owner.resume(s, "dig1", "all_clear",
		8, true)["ok"],
		"resume on changed tile refused")
	check(not Owner.resume(s, "dig1", "all_clear",
		7, false)["ok"],
		"unmet prerequisites refused")
	r = Owner.resume(s, "dig1", "all_clear", 7,
		true)
	check(r["ok"] and r["outcome"] == "resumed"
		and r["progress"] == 40,
		"continue resumes from saved progress")
	Owner.advance(s, "dig1", 60)
	check(Owner.finish_tile(s, "dig1")["ok"],
		"full progress finishes tile")
	# Preemption priority comparison.
	Owner.define(s, "fluid1", "fluid_flow_tiles",
		"fluid:12,40,13", 5, "immediate",
		"continue", 1, 50, 3,
		["order", "destruction"], [], [], false)
	Owner.advance(s, "fluid1", 10)
	check(not Owner.preempt(s, "fluid1",
		"order", 5)["ok"],
		"equal priority preemption refused")
	r = Owner.preempt(s, "fluid1", "order", 9)
	check(r["ok"] and r["outcome"] == "preempted",
		"higher priority preempts")
	check(not Owner.present(s, "fluid1",
		"interrupted")["ok"],
		"preempted distinct interrupted")
	# Construction suspended, material hauled away.
	Owner.define(s, "bld1",
		"digging_construction_tile",
		"build:wall:20,20,13", 5, "safe_boundary",
		"continue", 4, 80, 2,
		["material_removed", "cancellation"],
		[], [], false)
	Owner.set_work(s, "bld1", "dwarf:2",
		"20,20,13", "build_wall",
		["granite_block", "granite_block"])
	Owner.advance(s, "bld1", 30)
	r = Owner.suspend(s, "bld1",
		"material_removed", 9, 20)
	check(r["outcome"] == "queued_until_boundary",
		"safe boundary queues suspension")
	Owner.advance(s, "bld1", 10)
	r = Owner.suspend(s, "bld1",
		"material_removed", 9, 20)
	check(r["ok"] and r["outcome"] == "suspended"
		and r["saved_progress"] == 40,
		"suspended at safe boundary")
	# Hazard 3: dropped inputs never vanish.
	r = Owner.drop_inputs(s, "bld1", false)
	check(r["ok"] and r["dropped"] == 2
		and r["cost_paid"] > 4,
		"dropped inputs recorded with cost")
	check(not Owner.present(s, "bld1",
		"running")["ok"],
		"suspended never presented running")
	# Nested interruption stacks, inner first.
	r = Owner.nested_interrupt(s, "bld1",
		"cancellation", 9)
	check(r["ok"] and r["depth"] == 1
		and r["outer_saved_progress"] == 40,
		"nested interruption stacks")
	check(not Owner.resume(s, "bld1", "retry",
		2, true)["ok"],
		"outer cannot resume past inner")
	check(not Owner.abandon(s, "bld1",
		"outer")["ok"],
		"outer abandon while inner live refused")
	r = Owner.resume_inner(s, "bld1")
	check(r["ok"] and r["saved_progress"] == 40
		and r["depth"] == 0,
		"inner resumes first, outer intact")
	r = Owner.resume(s, "bld1", "material_back",
		2, true)
	check(r["ok"] and r["outcome"] == "resumed"
		and r["progress"] == 40,
		"outer resumes after inner")
	# Designation cancelled after partial progress.
	Owner.define(s, "des1", "tile_designation",
		"designation:dig:5,5,13", 5, "immediate",
		"abandon", 2, 60, 1,
		["cancellation"], [], [], false)
	Owner.set_work(s, "des1", "dwarf:3",
		"5,5,13", "dig", ["pick"])
	Owner.advance(s, "des1", 25)
	Owner.interrupt(s, "des1", "cancellation", 9)
	r = Owner.resume(s, "des1", "cancelled", 1,
		true)
	check(r["ok"] and r["outcome"] == "abandoned"
		and not r["completed"],
		"cancelled designation abandoned")
	check(not Owner.present(s, "des1",
		"completed")["ok"],
		"abandoned never presented completed")
	check(not Owner.resume(s, "des1", "retry",
		1, true)["ok"],
		"abandoned never resumes")
	# Restart path discards progress, exact.
	Owner.define(s, "col1", "tile_collapse",
		"collapse:30,30,14", 5, "immediate",
		"restart", 6, 100, 4,
		["danger"], [], [], false)
	Owner.advance(s, "col1", 70)
	Owner.suspend(s, "col1", "danger", 9, 0)
	r = Owner.resume(s, "col1", "stable", 5, true)
	check(r["ok"] and r["outcome"] == "restarted"
		and r["progress"] == 0,
		"restart path restarts, changed tile ok")
	# Compensate path pays for partial work.
	Owner.define(s, "insp1", "tile_inspection",
		"inspect:1,1,13", 5, "immediate",
		"compensate", 2, 100, 1,
		["order"], [], [], false)
	Owner.advance(s, "insp1", 30)
	Owner.interrupt(s, "insp1", "order", 9)
	r = Owner.compensate(s, "insp1")
	check(r["ok"] and r["outcome"] == "compensated"
		and r["compensated_amount"] == 60
		and not r["completed"],
		"compensated distinct abandoned/completed")
	# Explicit restart and abandon transitions.
	Owner.define(s, "dig2",
		"digging_construction_tile",
		"dig:11,11,13", 5, "immediate",
		"continue", 1, 50, 1,
		["danger"], [], [], false)
	Owner.advance(s, "dig2", 20)
	Owner.suspend(s, "dig2", "danger", 9, 0)
	r = Owner.restart(s, "dig2")
	check(r["ok"] and r["progress"] == 0,
		"explicit restart zeroes progress")
	Owner.advance(s, "dig2", 10)
	Owner.interrupt(s, "dig2", "danger", 9)
	r = Owner.abandon(s, "dig2", "")
	check(r["ok"] and r["outcome"] == "abandoned"
		and not r["completed"],
		"explicit abandon never completes")
	# Uninterruptible explicit, distinct running.
	Owner.define(s, "col2", "tile_collapse",
		"collapse:31,31,14", 9, "never",
		"continue", 0, 10, 1,
		["danger"], [], [], true)
	check(Owner.present(s, "col2",
		"uninterruptible")["ok"],
		"uninterruptible explicit")
	check(not Owner.interrupt(s, "col2",
		"danger", 99)["ok"],
		"uninterruptible never interrupted")
	check(not Owner.present(s, "col2",
		"running")["ok"],
		"uninterruptible distinct running")
	# No-interruption explicit, distinct running.
	Owner.define_no_interruption(s, "none1",
		"tile_inspection", "tile:0,0,0")
	check(not Owner.interrupt(s, "none1",
		"danger", 99)["ok"],
		"no-interruption no source invented")
	check(Owner.present(s, "none1",
		"no_interruption")["ok"],
		"no-interruption explicit")
	check(not Owner.present(s, "none1",
		"running")["ok"],
		"no-interruption distinct running")
	check(not Owner.define(s, "bad1", "nowhere",
		"x", 1, "immediate", "continue", 1, 10,
		1, ["danger"], [], [], false)["ok"],
		"unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"tile_designation", "x", 1, "whenever",
		"continue", 1, 10, 1, ["danger"], [],
		[], false)["ok"],
		"unrowed suspension point refused")
	check(not Owner.define(s, "bad3",
		"tile_designation", "x", 1, "immediate",
		"continue", 1, 10, 1, ["whim"], [],
		[], false)["ok"],
		"unrowed source definition refused")
	# Save/load roundtrip and forged refusals.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"]
		and loaded["state"]["subjects"]["des1"]
			["variant"] == "abandoned",
		"roundtrip preserves abandoned")
	check(loaded["ok"]
		and loaded["state"]["subjects"]["bld1"]
			["variant"] == "resumed",
		"roundtrip preserves resumed")
	var forged = Owner.save_state(s)
	forged["subjects"]["des1"]["completed"] = true
	check(not Owner.load_state(forged)["ok"],
		"forged abandoned-completed refused")
	forged = Owner.save_state(s)
	forged["subjects"]["none1"]["source"] = \
		"danger"
	check(not Owner.load_state(forged)["ok"],
		"forged no-interruption source refused")
	forged = Owner.save_state(s)
	forged["subjects"]["col2"]["variant"] = \
		"interrupted"
	check(not Owner.load_state(forged)["ok"],
		"forged uninterruptible interrupted refused")
	forged = Owner.save_state(s)
	forged["subjects"]["fluid1"]["variant"] = \
		"running"
	check(not Owner.load_state(forged)["ok"],
		"forged suspended-as-running refused")
	forged = Owner.save_state(s)
	forged["subjects"]["dig1"]["progress"] = 999
	check(not Owner.load_state(forged)["ok"],
		"forged invented finished tile refused")
	forged = Owner.save_state(s)
	forged["subjects"]["bld1"]["stack"] = \
		[{"source": "danger"}]
	check(not Owner.load_state(forged)["ok"],
		"forged corrupted nesting refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-64-01-F16-2-36-interruption"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_36_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_36_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
