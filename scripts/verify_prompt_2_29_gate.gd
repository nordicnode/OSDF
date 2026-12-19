extends SceneTree
## Prompt 2.29 gate: tile reversibility forms.
## Self-test plus staged in-memory reversible/
## irreversible/partially-reversible/compensated/
## restored/redo/expired-window/no-reversal legs,
## PARTIAL naming
## VERIFY-57-01-F16-2-29-reversibility and
## Prompt 70.52. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_reversibility_forms.gd")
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
	check(int(v["rows"]) == 480, "480 census rows")
	check(int(v["impossible"]) == 25,
		"25 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Designation cancel before worker acts.
	check(Owner.define(s, "d1",
		"designation_placement_cancellation",
		"dig designation tile5", "reversible",
		"undo", "player", 100, "exact",
		[], 0)["ok"], "define designation")
	var r1 = Owner.reverse(s, "d1", "player", 10)
	check(r1["ok"] and r1["outcome"] == "restored",
		"cancel before acted restored")
	check(not Owner.mark_acted_on(s, "d1", 11)["ok"],
		"cancelled designation worked refused")
	check(not Owner.reverse(s, "d1", "player",
		12)["ok"], "double reversal refused")
	check(Owner.redo(s, "d1", "player", 13)["ok"],
		"redo after reversal")
	# Acted-on designation: partial, labour kept.
	Owner.define(s, "d2",
		"designation_placement_cancellation",
		"dig designation tile6", "reversible",
		"undo", "player", 100, "exact", [], 0)
	Owner.mark_acted_on(s, "d2", 5)
	var r2 = Owner.reverse(s, "d2", "player", 10)
	check(r2["ok"] and r2["outcome"]
		== "partially_reversible"
		and "labour" in r2["retained"],
		"acted-on cancel partial labour retained")
	# Wrong reverser and expired window.
	Owner.define(s, "d3", "digging", "dug tile7",
		"reversible", "recreate", "player", 50,
		"approximate", ["ore_item1"], 0)
	check(not Owner.reverse(s, "d3", "worker",
		10)["ok"], "wrong reverser refused")
	var r3 = Owner.reverse(s, "d3", "player", 51)
	check(not r3["ok"] and r3["outcome"]
		== "expired_window",
		"expired window never reversible")
	# Rebuild dug tile: approximate, ore retained,
	# exact engraving claim refused.
	Owner.define(s, "d4", "digging", "dug tile8",
		"reversible", "recreate", "player", 100,
		"approximate", ["ore_item2", "stone1"], 0)
	check(not Owner.rebuild(s, "d4", "player",
		true, 10)["ok"],
		"rebuilt exact engraving refused")
	var rb = Owner.rebuild(s, "d4", "player",
		false, 10)
	check(rb["ok"] and rb["exactness"]
		== "approximate"
		and "ore_item2" in rb["retained"],
		"rebuild approximate ore retained not un-mined")
	# Smoothing/engraving irreversible, compensate.
	check(not Owner.define(s, "e0",
		"smoothing_engraving", "engraved wall",
		"reversible", "undo", "player", 100,
		"exact", [], 0)["ok"],
		"engraving exact define refused")
	Owner.define(s, "e1", "smoothing_engraving",
		"engraved wall1", "irreversible", "",
		"", -1, "none", ["engraving_history"], 0)
	var ri = Owner.reverse(s, "e1", "player", 10)
	check(not ri["ok"] and ri["outcome"]
		== "irreversible", "engraving irreversible")
	var cp = Owner.compensate(s, "e1", "player", 11)
	check(cp["ok"] and cp["outcome"]
		== "compensated"
		and cp["exactness"] == "approximate",
		"compensated distinct exactly restored")
	# Channeling partial multi-tile.
	Owner.define(s, "c1", "channeling",
		"channel tiles", "partially_reversible",
		"restore", "player", 100, "approximate",
		[], 0)
	var pp = Owner.reverse_partial(s, "c1", 2, 5, 10)
	check(pp["ok"] and pp["outcome"]
		== "partially_reversible", "partial 2/5")
	pp = Owner.reverse_partial(s, "c1", 5, 5, 11)
	check(pp["ok"] and pp["outcome"] == "restored",
		"partial complete restored")
	check(not Owner.reverse_partial(s, "c1", 6, 5,
		12)["ok"], "partial beyond total refused")
	# Construction deconstruction.
	Owner.define(s, "b1",
		"construction_deconstruction",
		"wall construction", "reversible",
		"rollback", "player", 100, "approximate",
		[], 0)
	var dc = Owner.deconstruct(s, "b1", "player", 10)
	check(dc["ok"] and dc["materials_returned"]
		and not dc["construction_standing"],
		"deconstruct returns materials, not standing")
	check(not Owner.deconstruct(s, "b1", "player",
		11)["ok"], "double deconstruction refused")
	# Fluid/material: fluid stands, approximate.
	Owner.define(s, "f1",
		"tile_fluid_material_change",
		"flooded tile", "reversible", "restore",
		"simulation", 100, "exact", [], 0)
	s["records"]["f1"]["fluid_present"] = true
	var fm = Owner.reverse_material(s, "f1",
		false, 10)
	check(fm["ok"] and fm["fluid_standing"]
		and fm["exactness"] == "approximate",
		"material reversed fluid standing approximate")
	# No-reversal explicit.
	check(Owner.define(s, "n1", "digging",
		"void tile", "no_reversal", "", "", -1,
		"none", [], 0)["ok"], "no-reversal explicit")
	check(not Owner.define(s, "n2", "digging",
		"void tile2", "no_reversal", "undo",
		"player", 100, "none", [], 0)["ok"],
		"no-reversal carrying mode refused")
	check(not Owner.reverse(s, "n1", "player",
		1)["ok"], "no-reversal reverse refused")
	check(not Owner.define(s, "x1", "invented",
		"tile", "reversible", "undo", "player",
		100, "exact", [], 0)["ok"]
		and not Owner.define(s, "x2", "digging",
			"unknown", "reversible", "undo",
			"player", 100, "exact", [], 0)["ok"]
		and not Owner.define(s, "x3", "digging",
			"tile", "reversible", "invented",
			"player", 100, "exact", [], 0)["ok"],
		"unrowed surface/subject/mode refused")
	check(not Owner.redo(s, "n1", "player", 2)["ok"],
		"redo without reversal refused")
	# Roundtrip verbatim.
	var exported = Owner.export_state(s)
	var imported = Owner.import_state(exported)
	check(imported["ok"], "roundtrip import ok")
	check(JSON.stringify(imported["state"]
		["records"]) == JSON.stringify(
		exported["records"]),
		"roundtrip verbatim")
	# Forged saves refused.
	var forged = exported.duplicate(true)
	forged["records"]["n1"]["mode"] = "undo"
	check(not Owner.import_state(forged)["ok"],
		"forged no-reversal mode refused")
	forged = exported.duplicate(true)
	forged["records"]["e1"]["exactness"] = "exact"
	check(not Owner.import_state(forged)["ok"],
		"forged compensated/engraving exact refused")
	forged = exported.duplicate(true)
	forged["records"]["b1"][
		"construction_standing"] = true
	check(not Owner.import_state(forged)["ok"],
		"forged materials+standing refused")
	forged = exported.duplicate(true)
	forged["records"]["d2"]["state"] = "restored"
	check(not Owner.import_state(forged)["ok"],
		"forged cancelled-worked restored refused")
	# Register row present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-57-01-F16-2-29-reversibility"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_29_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_29_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
