extends SceneTree
## Prompt 2.30 gate: tile identity forms.
## Self-test plus staged in-memory same/
## duplicate/copy/mistaken/recognised/
## unrecognised/transferred/lost/no-identity
## legs, PARTIAL naming
## VERIFY-58-01-F16-2-30-identity and
## Prompt 70.53. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_identity_forms.gd")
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
	check(int(v["rows"]) == 432, "432 census rows")
	check(int(v["impossible"]) == 30,
		"30 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Same bearer through dig/smooth/engrave/flood.
	check(Owner.define(s, "t1", "digging",
		"tile:t1", "10,10,13", "granite", [],
		"same", 0)["ok"], "define tile")
	var tr = Owner.transform(s, "t1", "dig",
		"worker1", 1)
	check(tr["ok"] and tr["bearer"] == "tile:t1",
		"digging continues same bearer")
	tr = Owner.transform(s, "t1", "engrave",
		"engraver1", 2)
	check(tr["ok"] and "engraved" in tr["marks"],
		"engraving adds mark, same bearer")
	tr = Owner.transform(s, "t1", "flood",
		"simulation", 3)
	check(tr["ok"] and tr["bearer"] == "tile:t1",
		"fluid occupation mints no duplicate bearer")
	# Recognition by marks; unrecognised without.
	check(Owner.recognise(s, "t1", "player",
		["engraved"], 4)["ok"],
		"recognised by engraving mark")
	Owner.define(s, "t2", "smoothing_engraving",
		"tile:t2", "11,10,13", "granite",
		["engraved"], "same", 0)
	var un = Owner.recognise(s, "t2", "player",
		[], 4)
	check(not un["ok"] and un["outcome"]
		== "unrecognised",
		"marks not seen unrecognised")
	# Designation binds bearer, not coordinates.
	check(Owner.bind_designation(s, "des1", "t1",
		5)["ok"], "bind designation to bearer")
	check(Owner.act_on_designation(s, "des1",
		"t1", 6)["ok"],
		"designation acts on designated bearer")
	# Identical neighbour swapped: mistaken.
	Owner.define(s, "t3", "digging", "tile:t3",
		"10,11,13", "granite", ["engraved"],
		"same", 0)
	var mk = Owner.act_on_designation(s, "des1",
		"t3", 7)
	check(not mk["ok"] and mk["outcome"]
		== "mistaken",
		"identical neighbour mistaken, not swapped")
	# Rebuilt on same square: copy, new bearer,
	# no inherited engraving/designation.
	check(not Owner.rebuild(s, "t1", "t1b",
		"player", true, false, 8)["ok"],
		"rebuilt inheriting engraving refused")
	check(not Owner.rebuild(s, "t1", "t1b",
		"player", false, true, 8)["ok"],
		"rebuilt inheriting designation refused")
	var rb = Owner.rebuild(s, "t1", "t1b",
		"player", false, false, 8)
	check(rb["ok"] and rb["outcome"] == "copy"
		and rb["bearer"] != "tile:t1",
		"rebuilt tile copy distinct bearer")
	check(not Owner.claim_same(s, "t1", "t1b")["ok"],
		"rebuilt recognised as predecessor refused")
	var mk2 = Owner.act_on_designation(s, "des1",
		"t1b", 9)
	check(not mk2["ok"] and mk2["outcome"]
		== "mistaken",
		"designation does not follow square onto replacement")
	# Duplicate/copy distinct from same.
	var dp = Owner.make_duplicate(s, "t3", "t3d",
		"duplicate", 10)
	check(dp["ok"] and dp["bearer"] != "tile:t3",
		"duplicate distinct bearer")
	check(not Owner.claim_same(s, "t3", "t3d")["ok"],
		"duplicate as same refused")
	check(Owner.claim_same(s, "t3", "t3")["ok"],
		"same bearer same")
	# Transfer to construction/item; prior unbound.
	Owner.define(s, "t4",
		"construction_deconstruction",
		"tile:t4", "12,10,13", "granite", [],
		"same", 0)
	var tf = Owner.transfer(s, "t4",
		"construction", "wall1", 11)
	check(tf["ok"] and tf["bound_to"]
		== "construction:wall1",
		"identity transferred to construction")
	check(not Owner.recognise(s, "t4", "player",
		[], 12)["ok"],
		"transferred not recognised at prior bearer")
	check(not Owner.transfer(s, "t4", "item",
		"block1", 12)["ok"],
		"double transfer refused")
	# Lost denotes no live bearer.
	Owner.define(s, "t5", "channeling",
		"tile:t5", "13,10,13", "granite", [],
		"same", 0)
	check(Owner.lose(s, "t5", "collapse", 13)["ok"],
		"identity lost on collapse")
	check(not Owner.recognise(s, "t5", "player",
		[], 14)["ok"], "lost not recognised live")
	check(not Owner.bind_designation(s, "des2",
		"t5", 14)["ok"],
		"designation on lost bearer refused")
	# No-identity explicit, carrying nothing.
	check(Owner.define(s, "n1",
		"tile_fluid_material_change", "", "0,0,0",
		"", [], "no_identity", 0)["ok"],
		"no-identity explicit")
	check(not Owner.define(s, "n2", "digging",
		"tile:n2", "0,0,0", "", [],
		"no_identity", 0)["ok"],
		"no-identity carrying bearer refused")
	check(not Owner.transfer(s, "n1", "item",
		"x", 1)["ok"],
		"no-identity transfer refused")
	check(not Owner.define(s, "x1", "invented",
		"tile:x", "0,0,0", "", [], "same",
		0)["ok"]
		and not Owner.define(s, "x2", "digging",
			"unknown", "0,0,0", "", [],
			"same", 0)["ok"]
		and not Owner.transform(s, "t3",
			"invented", "player", 1)["ok"],
		"unrowed surface/bearer/event refused")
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
	forged["records"]["t3d"]["bearer"] = "tile:t3"
	check(not Owner.import_state(forged)["ok"],
		"forged duplicate-as-same refused")
	forged = exported.duplicate(true)
	forged["records"]["t1b"][
		"inherited_engraving"] = true
	check(not Owner.import_state(forged)["ok"],
		"forged rebuilt-inheriting refused")
	forged = exported.duplicate(true)
	forged["records"]["t4"]["bound_to"] = "tile:t4"
	check(not Owner.import_state(forged)["ok"],
		"forged transferred-bound-prior refused")
	forged = exported.duplicate(true)
	forged["records"]["t5"]["live"] = true
	check(not Owner.import_state(forged)["ok"],
		"forged lost-live refused")
	forged = exported.duplicate(true)
	forged["records"]["n1"]["bearer"] = "tile:n1"
	check(not Owner.import_state(forged)["ok"],
		"forged no-identity bearer refused")
	forged = exported.duplicate(true)
	forged["designations"]["des1"][
		"bound_by_coords_only"] = true
	check(not Owner.import_state(forged)["ok"],
		"forged coords-only designation refused")
	# Register row present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-58-01-F16-2-30-identity"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_30_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_30_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
