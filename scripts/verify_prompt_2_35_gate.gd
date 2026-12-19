extends SceneTree
## Prompt 2.35 gate: tile granularity forms.
## Self-test plus staged in-memory fine/coarse/
## mixed/promoted/demoted/quantised/rounded/
## truncated/lossy/no-granularity legs, PARTIAL
## naming VERIFY-63-01-F16-2-35-granularity and
## Prompt 70.58. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_granularity_forms.gd")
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
	check(int(v["impossible"]) == 42,
		"42 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Fluid depth: finer amount, digit display.
	var d = Owner.define(s, "fluid1",
		"fluid_depth_display", "fluid:12,40,13",
		"tile", "one_fluid_depth_unit", 1000, 8,
		"floor", "carried", true, true)
	check(d["ok"] and d["outcome"] == "fine",
		"fine fluid defined")
	var q = Owner.quantise(s, "fluid1", 6700,
		"floor")
	check(q["ok"] and q["displayed_units"] == 6
		and q["remainder_milli"] == 700
		and not q["exact"],
		"depth digit 6, remainder carried")
	check(q["outcome"] == "rounded",
		"rounded distinct quantised")
	# Hazard 1: rounded display re-read exact.
	check(not Owner.read_display_as_exact(s,
		"fluid1")["ok"],
		"rounded re-read as exact refused")
	check(Owner.spend_remainder(s,
		"fluid1")["ok"], "carried remainder spent")
	check(not Owner.spend_remainder(s,
		"fluid1")["ok"],
		"remainder never spent twice")
	check(not Owner.quantise(s, "fluid1", 6700,
		"ceil")["ok"],
		"rounding contrary to rows refused")
	q = Owner.quantise(s, "fluid1", 7000, "floor")
	check(q["outcome"] == "quantised"
		and q["exact"],
		"exact quantum quantised")
	check(Owner.read_display_as_exact(s,
		"fluid1")["ok"], "exact display readable")
	# Truncate distinct rounded, discarded held.
	Owner.define(s, "temp1",
		"temperature_material_inspection",
		"material:granite", "part", "one_tile",
		1000, 4, "truncate", "discarded",
		false, true)
	q = Owner.quantise(s, "temp1", 2900,
		"truncate")
	check(q["outcome"] == "truncated"
		and q["discarded_milli"] == 900,
		"truncated, remainder discarded")
	check(not Owner.spend_remainder(s,
		"temp1")["ok"],
		"discarded remainder unspendable")
	check(not Owner.read_display_as_exact(s,
		"temp1")["ok"],
		"truncated re-read exact refused")
	# Threshold collapse, hysteresis, split-back.
	Owner.define(s, "dig1",
		"tile_designation_mining",
		"designation:row", "local", "one_tile",
		1, 10, "floor", "held", true, true)
	check(Owner.set_members(s, "dig1", 9)
		["outcome"] == "fine", "below threshold")
	check(Owner.set_members(s, "dig1", 10)
		["outcome"] == "collapsed",
		"threshold collapses coarse")
	var h = Owner.set_members(s, "dig1", 9)
	check(h["outcome"] == "collapsed"
		and h["hysteresis_held"],
		"hysteresis holds inside band")
	check(Owner.set_members(s, "dig1", 8)
		["outcome"] == "split_back",
		"split back below band")
	# Hazard 2: building whole vs per-cell.
	Owner.define(s, "bld1",
		"building_footprint_placement",
		"workshop:3x3", "whole",
		"one_footprint_cell", 1, 9, "floor",
		"held", true, true)
	check(Owner.count_subject(s, "bld1",
		"per_cell", 9)["count"] == 9,
		"footprint counted per cell")
	var whole = Owner.count_subject(s, "bld1",
		"whole", 9)
	check(whole["count"] == 1
		and whole["label"] != "",
		"whole count labelled distinct")
	check(not Owner.count_subject(s, "fluid1",
		"per_cell", 9)["ok"],
		"count mode contrary to unit refused")
	# Hazard 3: sub-tile contents retained.
	Owner.define(s, "look1",
		"tile_display_look_cursor",
		"tile:5,5,13", "tile", "one_tile",
		1, 4, "floor", "held", true, true)
	var sum1 = Owner.summarise_tile(s, "look1",
		"dwarf", ["sock", "mug", "stone"])
	check(sum1["shown"] == "dwarf"
		and sum1["subcontents_retained"] == 3,
		"topmost shown, contents retained")
	# Demote/promote, recoverable exact return.
	check(not Owner.demote(s, "look1",
		"whim")["ok"],
		"demotion unrowed trigger refused")
	check(Owner.demote(s, "look1",
		"distance")["outcome"] == "demoted",
		"demoted on rowed trigger")
	check(not Owner.present(s, "look1",
		"promoted")["ok"],
		"demoted never presented promoted")
	check(not Owner.promote(s, "look1",
		"whim", 7)["ok"],
		"promotion unrowed trigger refused")
	var pr = Owner.promote(s, "look1",
		"inspection", 7)
	check(pr["ok"]
		and pr["detail"] == "tile:5,5,13@tile",
		"recoverable detail returned exact")
	# Lossy demotion, seeded stable invention.
	Owner.define(s, "z1", "z_level_scrolling",
		"z:13", "local", "one_z_level", 1, 15,
		"floor", "held", false, true)
	check(Owner.demote(s, "z1", "departure")
		["outcome"] == "lossy",
		"unrecoverable demotion lossy")
	check(not Owner.present(s, "z1",
		"fine")["ok"], "lossy never fine")
	pr = Owner.promote(s, "z1", "arrival", 42)
	check(pr["ok"]
		and pr["detail"] == "z:13@seed42",
		"seeded invented detail")
	Owner.demote(s, "z1", "abandonment")
	check(not Owner.promote(s, "z1", "zoom",
		99)["ok"], "re-rolled detail refused")
	check(Owner.promote(s, "z1", "zoom", 42)
		["detail"] == "z:13@seed42",
		"seeded detail stable")
	# No-granularity explicit, distinct coarse.
	Owner.define_no_granularity(s, "none1",
		"tile_display_look_cursor", "tile:0,0,0")
	check(not Owner.quantise(s, "none1", 100,
		"floor")["ok"],
		"no-granularity no quantum invented")
	check(not Owner.present(s, "none1",
		"coarse")["ok"],
		"no-granularity never coarse")
	check(Owner.present(s, "none1",
		"no_granularity")["ok"],
		"no-granularity explicit")
	check(Owner.levels_agree(s, "fluid1"),
		"modelled and counted levels agree")
	check(not Owner.define(s, "bad1",
		"nowhere", "x", "tile", "one_tile",
		1, 1, "floor", "held", true,
		true)["ok"], "unrowed surface refused")
	check(not Owner.define(s, "bad2",
		"fluid_depth_display", "x", "tile",
		"one_tile", 0, 1, "floor", "held",
		true, true)["ok"],
		"zero quantum refused")
	# Save/load roundtrip and forged refusals.
	var saved = Owner.save_state(s)
	var loaded = Owner.load_state(saved)
	check(loaded["ok"]
		and loaded["state"]["subjects"]["z1"]
			["variant"] == "promoted",
		"roundtrip preserves promoted")
	var forged = Owner.save_state(s)
	forged["subjects"]["fluid1"]["variant"] = \
		"rounded"
	forged["subjects"]["fluid1"] \
		["remainder_milli"] = 0
	forged["subjects"]["fluid1"] \
		["discarded_milli"] = 0
	check(not Owner.load_state(forged)["ok"],
		"forged rounded-as-exact refused")
	forged = Owner.save_state(s)
	forged["subjects"]["none1"]["quantum"] = 5
	check(not Owner.load_state(forged)["ok"],
		"forged no-granularity quantum refused")
	forged = Owner.save_state(s)
	forged["subjects"]["temp1"] \
		["remainder_spent"] = true
	check(not Owner.load_state(forged)["ok"],
		"forged kept-and-spent refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-63-01-F16-2-35-granularity"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_35_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_35_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
