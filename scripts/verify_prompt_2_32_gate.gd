extends SceneTree
## Prompt 2.32 gate: tile dependency forms.
## Self-test plus staged in-memory satisfied/
## unsatisfied/partially-satisfied/blocked/
## waived/substituted/cyclic/broken/
## no-dependency legs, PARTIAL naming
## VERIFY-60-01-F16-2-32-dependency and
## Prompt 70.55. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_dependency_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func subj() -> Dictionary:
	return {"tile": "12,40,13",
		"material": "granite",
		"designation": "dig", "worker": "",
		"tool": "pick", "fluid_depth": 0,
		"temperature": 10015, "room": "",
		"stockpile": "", "path": "",
		"stored_record": "v2|wall|granite"}
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 450, "450 census rows")
	check(int(v["impossible"]) == 40,
		"40 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Blocked on hard access, proceed refused,
	# unblocks only on its trigger.
	var d = Owner.define(s, "mine1",
		"mining_construction_tile_change",
		"start", subj(),
		[{"name": "material_diggable",
			"kind": "hard", "satisfied": true},
		{"name": "access", "kind": "hard",
			"satisfied": false},
		{"name": "support", "kind": "hard",
			"satisfied": true}],
		"player", ["player"],
		["room:hall", "path:main",
			"stockpile:stone"], 0)
	check(d["ok"] and d["outcome"] == "blocked",
		"hard access unsatisfied blocked")
	check(not Owner.proceed(s, "mine1",
		"miner", 1)["ok"],
		"tile changing before access satisfied refused")
	var sat = Owner.satisfy(s, "mine1", "access",
		"miner", 1.0, 2)
	check(sat["ok"] and sat["outcome"] == "satisfied"
		and sat["unblocked"],
		"access opening unblocks the job")
	check(Owner.proceed(s, "mine1", "miner", 3)["ok"],
		"satisfied dependent proceeds")
	# Withdrawal after satisfaction re-blocks.
	var wd = Owner.withdraw(s, "mine1", "access",
		"simulation", 4)
	check(wd["ok"] and wd["outcome"] == "blocked",
		"withdrawal after satisfaction re-blocks")
	Owner.satisfy(s, "mine1", "access", "miner",
		1.0, 5)
	# Loss mid-course cascades to rowed dependents.
	var lost = Owner.lose(s, "mine1", "support",
		"simulation", 6)
	check(lost["ok"] and lost["outcome"] == "broken"
		and lost["cascade"].size() == 3,
		"collapse cascades rooms/paths/stockpiles")
	check(not Owner.proceed(s, "mine1",
		"miner", 7)["ok"],
		"broken never proceeds or merely waits")
	check(not Owner.satisfy(s, "mine1", "support",
		"miner", 1.0, 7)["ok"],
		"lost prerequisite satisfied refused")
	check(not Owner.waive(s, "mine1", "support",
		"player", 7)["ok"],
		"broken waived refused")
	# Soft unsatisfied distinct blocked, proceeds.
	var d2 = Owner.define(s, "des1",
		"designation_job_creation", "start",
		subj(),
		[{"name": "diggable", "kind": "hard",
			"satisfied": true},
		{"name": "dry", "kind": "soft",
			"satisfied": false}],
		"player", ["player"], [], 0)
	check(d2["ok"]
		and d2["outcome"] == "unsatisfied",
		"soft unsatisfied distinct blocked")
	check(Owner.proceed(s, "des1", "player", 1)["ok"],
		"soft unsatisfied proceeds")
	# Partial: below threshold refused, at/above
	# partially-satisfied proceeds, full satisfied.
	Owner.define(s, "part1",
		"look_pathing_stored_record", "continue",
		subj(),
		[{"name": "stored_record_fresh",
			"kind": "partial", "fraction": 0.25,
			"threshold": 0.5}],
		"player", ["player"], [], 0)
	check(s["records"]["part1"]["state"]
		== "partially_satisfied",
		"stale record partially satisfies path")
	check(not Owner.proceed(s, "part1",
		"pathing", 1)["ok"],
		"partial below threshold refused")
	var ps = Owner.satisfy(s, "part1",
		"stored_record_fresh", "simulation",
		0.75, 2)
	check(ps["ok"]
		and ps["outcome"] == "partially_satisfied"
		and Owner.proceed(s, "part1",
			"pathing", 3)["ok"],
		"partial at threshold proceeds, not satisfied")
	var pf = Owner.satisfy(s, "part1",
		"stored_record_fresh", "simulation",
		1.0, 4)
	check(pf["outcome"] == "satisfied",
		"partial full satisfied")
	# Alternative group: any one satisfies.
	var d3 = Owner.define(s, "alt1",
		"fluid_temperature_tile_state", "start",
		subj(),
		[{"name": "dry", "kind": "alternative",
			"group": "usable",
			"satisfied": false},
		{"name": "frozen", "kind": "alternative",
			"group": "usable",
			"satisfied": false}],
		"player", ["player"], [], 0)
	check(d3["outcome"] == "blocked",
		"no alternative satisfied blocked")
	var alt = Owner.satisfy(s, "alt1", "frozen",
		"simulation", 1.0, 1)
	check(alt["ok"] and alt["outcome"] == "satisfied"
		and alt["unblocked"],
		"cooling alternative unblocks automatically")
	check(not Owner.define(s, "altbad",
		"fluid_temperature_tile_state", "start",
		subj(), [{"name": "x",
			"kind": "alternative"}],
		"player", ["player"], [], 0)["ok"],
		"alternative without group refused")
	# Waiver/substitution only by granted actor,
	# distinct satisfied.
	Owner.define(s, "waive1",
		"designation_job_creation", "start",
		subj(),
		[{"name": "undiggable_override",
			"kind": "hard", "satisfied": false}],
		"player", ["player"], [], 0)
	check(not Owner.waive(s, "waive1",
		"undiggable_override", "miner", 1)["ok"],
		"waiver by ungranted actor refused")
	var wv = Owner.waive(s, "waive1",
		"undiggable_override", "player", 2)
	check(wv["ok"] and wv["outcome"] == "waived"
		and Owner.proceed(s, "waive1",
			"player", 3)["ok"],
		"granted waiver distinct satisfied, proceeds")
	Owner.define(s, "sub1",
		"mining_construction_tile_change",
		"start", subj(),
		[{"name": "tool_pick", "kind": "hard",
			"satisfied": false}],
		"player", ["player"], [], 0)
	check(not Owner.substitute(s, "sub1",
		"tool_pick", "tool_mattock", "miner",
		1)["ok"],
		"substitution by ungranted actor refused")
	check(not Owner.substitute(s, "sub1",
		"tool_pick", "", "player", 1)["ok"],
		"unnamed substitute refused")
	var sb = Owner.substitute(s, "sub1",
		"tool_pick", "tool_mattock", "player", 2)
	check(sb["ok"] and sb["outcome"] == "substituted",
		"substituted distinct satisfied/waived")
	# Cycle: two tiles each requiring the other,
	# detected, never silently deadlocking,
	# broken by granted waiver.
	Owner.define(s, "tileA",
		"tile_persistence_transfer", "complete",
		subj(),
		[{"name": "tileB_changed",
			"kind": "hard", "satisfied": false,
			"depends_on_id": "tileB"}],
		"player", ["player"], [], 0)
	var dc = Owner.define(s, "tileB",
		"tile_persistence_transfer", "complete",
		subj(),
		[{"name": "tileA_changed",
			"kind": "hard", "satisfied": false,
			"depends_on_id": "tileA"}],
		"player", ["player"], [], 0)
	check(dc["ok"] and dc["outcome"] == "cyclic"
		and s["records"]["tileA"]["state"]
			== "cyclic"
		and s["records"]["tileA"]["cycle_members"]
			.size() == 2,
		"cycle detected and named both tiles")
	check(not Owner.proceed(s, "tileA",
		"player", 1)["ok"],
		"cyclic never proceeds or merely waits")
	var br = Owner.waive(s, "tileA",
		"tileB_changed", "player", 2)
	check(br["ok"] and br["outcome"] == "waived"
		and s["records"]["tileB"]["state"]
			== "blocked",
		"granted waiver breaks cycle")
	# No-dependency explicit.
	var dn = Owner.define(s, "none1",
		"look_pathing_stored_record", "start",
		subj(), [], "player", ["player"], [], 0)
	check(dn["ok"]
		and dn["outcome"] == "no_dependency"
		and Owner.proceed(s, "none1",
			"player", 1)["ok"],
		"no-dependency explicit, proceeds")
	check(not Owner.satisfy(s, "none1", "x",
		"player", 1.0, 1)["ok"]
		and not Owner.waive(s, "none1", "x",
			"player", 1)["ok"],
		"no-dependency prerequisite/waiver refused")
	check(not Owner.define(s, "x1", "invented",
		"start", subj(), [], "player",
		["player"], [], 0)["ok"]
		and not Owner.define(s, "x2",
			"designation_job_creation",
			"invented", subj(), [], "player",
			["player"], [], 0)["ok"]
		and not Owner.define(s, "x3",
			"designation_job_creation", "start",
			subj(), [{"name": "a",
				"kind": "invented"}],
			"player", ["player"], [], 0)["ok"]
		and not Owner.define(s, "x4",
			"designation_job_creation", "start",
			subj(), [], "unknown",
			["player"], [], 0)["ok"],
		"unrowed surface/transition/kind/judge refused")
	# Roundtrip verbatim, re-judged on load.
	var exported = Owner.export_state(s)
	var imported = Owner.import_state(exported)
	check(imported["ok"], "roundtrip import ok " + str(imported.get("reason","")))
	check(imported["ok"] and JSON.stringify(
		imported["state"]["records"])
		== JSON.stringify(exported["records"]),
		"roundtrip verbatim")
	# Forged saves refused.
	var forged = exported.duplicate(true)
	forged["records"]["mine1"]["state"] = "satisfied"
	check(not Owner.import_state(forged)["ok"],
		"forged broken as satisfied refused")
	forged = exported.duplicate(true)
	forged["records"]["waive1"]["prereqs"][0][
		"waived_by"] = "miner"
	check(not Owner.import_state(forged)["ok"],
		"forged waiver by ungranted refused")
	forged = exported.duplicate(true)
	forged["records"]["none1"]["prereqs"] = [
		{"name": "x", "kind": "hard",
			"group": "", "satisfied": false,
			"fraction": 0.0, "threshold": 0.5,
			"waived": false, "waived_by": "",
			"substitute": "", "lost": false,
			"depends_on_id": ""}]
	check(not Owner.import_state(forged)["ok"],
		"forged no-dependency prerequisite refused")
	forged = exported.duplicate(true)
	forged["records"]["tileB"]["state"] = "satisfied"
	check(not Owner.import_state(forged)["ok"],
		"forged blocked/cyclic as satisfied refused")
	forged = exported.duplicate(true)
	forged["records"]["sub1"]["prereqs"][0][
		"substitute"] = ""
	check(not Owner.import_state(forged)["ok"],
		"forged substituted without substitute refused")
	forged = exported.duplicate(true)
	forged["records"]["des1"]["state"] = "blocked"
	check(not Owner.import_state(forged)["ok"],
		"forged soft unsatisfied as blocked refused")
	# Register row present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-60-01-F16-2-32-dependency"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_32_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_32_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
