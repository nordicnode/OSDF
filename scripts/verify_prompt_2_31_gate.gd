extends SceneTree
## Prompt 2.31 gate: tile representation forms.
## Self-test plus staged in-memory exact/
## approximate/lossy/ambiguous/unparseable/
## display-only/stored-only/migrated/legacy/
## no-representation legs, PARTIAL naming
## VERIFY-59-01-F16-2-31-representation and
## Prompt 70.54. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_representation_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func subj(mat: String) -> Dictionary:
	return {"terrain": "floor", "material": mat,
		"construction": "", "designation": "",
		"fluid_depth": 0, "occupancy": ""}
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 500, "500 census rows")
	check(int(v["impossible"]) == 35,
		"35 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Exact: encode/render/parse roundtrip.
	check(Owner.define(s, "t1", "digging",
		subj("granite"), "exact", ".", "grey",
		"granite floor", "v2|floor|granite",
		2, {}, 0)["ok"], "define exact tile")
	check(Owner.encode(s, "t1", "player", 1)["ok"],
		"exact encodes canonical stored")
	var rd = Owner.render(s, "t1", 2)
	check(rd["ok"] and rd["glyph"] == "."
		and rd["look_current"],
		"exact renders glyph and current look")
	check(Owner.parse(s, "t1", "player", 3)["ok"],
		"exact parses")
	check(Owner.claim_exact(s, "t1")["ok"],
		"exact claimed exact")
	# Approximate/lossy never exact.
	Owner.define(s, "t2",
		"tile_inspection_look_display",
		subj("granite"), "approximate", ".",
		"grey", "stone floor (approx)",
		"v2|floor|granite", 2, {}, 0)
	Owner.define(s, "t3",
		"tile_inspection_look_display",
		subj("granite"), "lossy", ".", "grey",
		"floor", "v2|floor", 2, {}, 0)
	check(not Owner.claim_exact(s, "t2")["ok"]
		and not Owner.claim_exact(s, "t3")["ok"],
		"approximate/lossy as exact refused")
	check(not Owner.define(s, "t3b", "digging",
		subj("granite"), "exact", ".", "grey",
		"", "v2|x", 2, {"lossy": true}, 0)["ok"],
		"exact carrying loss refused")
	# Ambiguous shared glyph: readings retained,
	# never silently resolved.
	Owner.define(s, "t4", "digging",
		subj("granite"), "ambiguous", "#",
		"grey", "wall", "v2|wall|?",
		2, {"readings": ["granite", "slate"]}, 0)
	var pa = Owner.parse(s, "t4", "player", 4)
	check(pa["ok"] and pa["readings"].size() == 2
		and not pa["resolved"],
		"ambiguous parse returns both readings")
	check(not Owner.resolve_ambiguous(s, "t4",
		"slate", "", 5)["ok"],
		"silent resolution refused")
	check(not Owner.resolve_ambiguous(s, "t4",
		"marble", "look-panel", 5)["ok"],
		"unrowed reading refused")
	check(Owner.resolve_ambiguous(s, "t4",
		"slate", "look-panel-material", 5)["ok"],
		"resolution with named evidence")
	check(not Owner.define(s, "t4b", "digging",
		subj("granite"), "ambiguous", "#",
		"grey", "", "v2|x", 2,
		{"readings": ["granite"]}, 0)["ok"],
		"one-reading ambiguous refused")
	# Unparseable rejected.
	Owner.define(s, "t5",
		"tile_persistence_save_load", subj(""),
		"unparseable", "?", "red", "",
		"@@garbage@@", 2, {}, 0)
	check(not Owner.parse(s, "t5", "player",
		6)["ok"], "unparseable accepted refused")
	check(not Owner.encode(s, "t5", "player",
		6)["ok"], "unparseable re-encoded refused")
	# Display-only / stored-only distinct.
	Owner.define(s, "t6",
		"tile_inspection_look_display",
		subj("granite"), "display_only", ".",
		"grey", "granite floor", "", 2, {}, 0)
	check(Owner.render(s, "t6", 7)["ok"],
		"display-only renders")
	check(not Owner.encode(s, "t6", "player",
		7)["ok"],
		"display-only written stored refused")
	check(not Owner.parse(s, "t6", "player",
		7)["ok"],
		"display-only parsed as stored refused")
	Owner.define(s, "t7",
		"tile_persistence_save_load",
		subj("granite"), "stored_only", "", "",
		"", "v2|floor|granite", 2, {}, 0)
	check(Owner.parse(s, "t7", "player", 8)["ok"],
		"stored-only parses")
	check(not Owner.render(s, "t7", 8)["ok"],
		"stored-only displayed refused")
	# Stale look under change marked, refreshed.
	Owner.define(s, "t8",
		"tile_inspection_look_display",
		subj("granite"), "exact", ".", "grey",
		"granite floor fluid 0",
		"v2|floor|granite", 2, {}, 0)
	var up = Owner.update_subject(s, "t8",
		{"fluid_depth": 4}, "simulation", 9)
	check(up["ok"] and up["stale"],
		"change marks look stale")
	var rs = Owner.render(s, "t8", 10)
	check(rs["stale"] and not rs["look_current"],
		"stale look never presented current")
	var rf = Owner.refresh_look(s, "t8", 11)
	check(rf["ok"] and not rf["stale"]
		and rf["look_text"].contains("fluid 4"),
		"refresh regenerates look from state")
	# Designation notation distinct construction;
	# overlapping designations encoded distinctly.
	var cs = subj("granite")
	cs["construction"] = "wall"
	Owner.define(s, "t9",
		"designation_placement_removal", cs,
		"exact", "#", "grey", "granite wall",
		"v2|wall|granite", 2,
		{"construction_glyph": "#",
			"construction_colour": "grey"}, 0)
	check(not Owner.set_designation(s, "t9",
		"remove_construction", "#", "grey",
		12)["ok"],
		"designation identical construction refused")
	var d1 = Owner.set_designation(s, "t9",
		"smooth", "+", "yellow", 12)
	var d2 = Owner.set_designation(s, "t9",
		"engrave", "+", "yellow", 13)
	check(d1["ok"] and d2["ok"]
		and d2["designations"].size() == 2,
		"overlapping designations distinct")
	# Legacy parse under legacy rules, explicit
	# migration preserving material, no re-migrate,
	# no downgrade, wrong material refused.
	Owner.define(s, "t10",
		"tile_persistence_save_load",
		subj("slate"), "legacy", ".", "grey",
		"slate floor", "v1|floor|slate", 1, {}, 0)
	var pl = Owner.parse(s, "t10", "player", 14)
	check(pl["ok"] and pl["outcome"] == "legacy"
		and int(pl["version"]) == 1,
		"legacy read under legacy rules")
	check(not Owner.migrate(s, "t10", "player",
		"granite", 15)["ok"],
		"legacy decoded wrong material refused")
	var mg = Owner.migrate(s, "t10", "player",
		"slate", 15)
	check(mg["ok"] and mg["outcome"] == "migrated"
		and mg["material"] == "slate"
		and int(mg["source_version"]) == 1,
		"legacy migrates material preserved")
	check(not Owner.migrate(s, "t10", "player",
		"slate", 16)["ok"],
		"re-migrating migrated refused")
	check(not Owner.downgrade(s, "t10",
		"player", 16)["ok"], "downgrade refused")
	check(not Owner.define(s, "t10b",
		"tile_persistence_save_load",
		subj("slate"), "legacy", ".", "grey",
		"", "v2|x", 2, {}, 0)["ok"],
		"legacy at current version refused")
	# No-representation explicit, carrying nothing.
	check(Owner.define(s, "n1", "digging", {},
		"no_representation", "", "", "", "",
		0, {}, 0)["ok"], "no-representation explicit")
	check(not Owner.define(s, "n2", "digging",
		{}, "no_representation", ".", "", "",
		"", 0, {}, 0)["ok"],
		"no-representation carrying glyph refused")
	check(not Owner.render(s, "n1", 17)["ok"]
		and not Owner.parse(s, "n1", "player",
			17)["ok"]
		and not Owner.encode(s, "n1", "player",
			17)["ok"],
		"no-representation render/parse/encode refused")
	check(not Owner.define(s, "x1", "invented",
		subj("granite"), "exact", ".", "grey",
		"", "v2|x", 2, {}, 0)["ok"]
		and not Owner.define(s, "x2", "digging",
			subj("granite"), "invented", ".",
			"grey", "", "v2|x", 2, {}, 0)["ok"],
		"unrowed surface/variant refused")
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
	forged["records"]["n1"]["glyph"] = "."
	check(not Owner.import_state(forged)["ok"],
		"forged no-representation glyph refused")
	forged = exported.duplicate(true)
	forged["records"]["t6"]["stored"] = "v2|x"
	check(not Owner.import_state(forged)["ok"],
		"forged display-only stored refused")
	forged = exported.duplicate(true)
	forged["records"]["t7"]["glyph"] = "."
	check(not Owner.import_state(forged)["ok"],
		"forged stored-only displayed refused")
	forged = exported.duplicate(true)
	forged["records"]["t4"]["readings"] = ["slate"]
	check(not Owner.import_state(forged)["ok"],
		"forged ambiguous one reading refused")
	forged = exported.duplicate(true)
	forged["records"]["t3"]["state"] = "exact"
	check(not Owner.import_state(forged)["ok"],
		"forged lossy as exact refused")
	forged = exported.duplicate(true)
	forged["records"]["t10"]["state"] = "legacy"
	check(not Owner.import_state(forged)["ok"],
		"forged legacy at current version refused")
	forged = exported.duplicate(true)
	forged["records"]["t8"]["stale"] = true
	forged["records"]["t8"]["look_current"] = true
	check(not Owner.import_state(forged)["ok"],
		"forged stale look current refused")
	forged = exported.duplicate(true)
	forged["records"]["t9"]["designation_glyph"] \
		= "#"
	forged["records"]["t9"][
		"designation_colour"] = "grey"
	check(not Owner.import_state(forged)["ok"],
		"forged designation identical refused")
	# Register row present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-59-01-F16-2-31-representation"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_31_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_31_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
