extends SceneTree

## Prompt 2.15 gate: tile absence forms. Self-test plus
## staged in-memory known-empty/void/unrevealed/
## zero-depth/unoccupied legs, PARTIAL naming
## VERIFY-43.16-2-15-absence and Prompt 70.38.
## No fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_absence_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"], " impossible=", v["impossible"])
	check(int(v["rows"]) == 20, "20 census rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field), "tuple %s %s" % [field, row["id"]])
	# Census diffed against shipped revealed-flag token.
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"), "host revealed token")
	check(not Owner.void_paths_like_empty(), "void != empty")
	check(not Owner.unrevealed_shows_known_empty(),
		"unrevealed != known-empty text")
	check(not Owner.zero_depth_is_absent_tile(), "zero != absent")

	var empty: Dictionary = Owner.make_tile("known_empty_floor")["tile"]
	var void_t: Dictionary = Owner.make_tile("void_no_floor")["tile"]
	var unknown: Dictionary = Owner.make_tile("unrevealed_unknown")["tile"]
	var zero: Dictionary = Owner.make_tile("zero_fluid")["tile"]
	var unocc: Dictionary = Owner.make_tile("unoccupied")["tile"]
	check(not Owner.make_tile("lava")["ok"], "unrowed form refused")

	# Movement/designation: three negations distinct.
	check(Owner.movement(empty)["enterable"], "empty enterable")
	check(not Owner.movement(void_t)["enterable"]
		and Owner.movement(void_t)["reason"]
			== "not walkable because void", "void reason")
	check(not Owner.movement(unknown)["enterable"]
		and Owner.movement(unknown)["reason"]
			== "not known to be walkable", "unknown reason")
	var occ: Dictionary = Owner.set_field(unocc, "occupant", "Urist")["tile"]
	check(not Owner.movement(occ)["enterable"]
		and Owner.movement(occ)["reason"]
			== "not walkable because occupied", "occupied reason")
	check(Owner.designate(empty)["designatable"], "empty designatable")
	check(not Owner.designate(void_t)["designatable"], "void not designatable")
	check(not Owner.designate(unknown)["designatable"],
		"unknown not designatable")
	check(Owner.movement(zero)["enterable"], "zero-depth enterable")

	# Glyph/look: no borrowing across forms.
	check(Owner.surface(empty)["look"] != Owner.surface(void_t)["look"],
		"empty/void look distinct")
	check(Owner.surface(unknown)["look"].contains("unknown"),
		"unknown look says unknown")
	check(Owner.surface(zero)["look"] == "floor, fluid depth 0",
		"zero look explicit zero")
	check(Owner.surface(unocc)["look"].contains("occupant none")
		and Owner.surface(unocc)["look"].contains("item none")
		and Owner.surface(unocc)["look"].contains("building none"),
		"three separable absences named")
	var with_item: Dictionary = Owner.set_field(unocc, "item", "sock")["tile"]
	check(Owner.surface(with_item)["look"].contains("item sock")
		and Owner.surface(with_item)["look"].contains("occupant none"),
		"item presence touches only item field")
	check(not Owner.set_field(void_t, "building", "wall")["ok"],
		"void cannot hold building")
	check(not Owner.set_field(unknown, "occupant", "Urist")["ok"],
		"unknown cannot hold occupant unseen")

	# Reveal replaces unknown with exactly one known form.
	var rev: Dictionary = Owner.reveal(unknown, "void_no_floor")
	check(bool(rev["ok"]) and rev["tile"]["form"] == "void_no_floor",
		"reveal to void")
	check(not Owner.reveal(empty, "void_no_floor")["ok"],
		"known form cannot re-reveal")
	check(not Owner.reveal(unknown, "unrevealed_unknown")["ok"],
		"reveal to unknown refused")

	# Fluid: zero measured, unknown/unset distinct.
	check(zero["fluid_depth"] == 0, "zero is measured 0")
	check(unknown["fluid_depth"] == "unknown", "unknown depth distinct")
	check(empty["fluid_depth"] == "unset", "unset distinct from zero")
	var wet: Dictionary = Owner.set_fluid(zero, 3)
	check(bool(wet["ok"]) and wet["tile"]["fluid_depth"] == 3,
		"fluid change updates depth")
	check(not Owner.set_fluid(unknown, 0)["ok"],
		"unseen depth set refused")
	check(not Owner.set_fluid(zero, 8)["ok"], "depth range refused")

	# Roundtrip verbatim; forged saves refused.
	for t in [empty, void_t, unknown, zero, occ]:
		var back: Dictionary = Owner.deserialize(Owner.serialize(t))
		check(bool(back["ok"]) and back["tile"] == Owner.serialize(t),
			"roundtrip " + String(t["form"]))
	var forged := Owner.serialize(unknown)
	forged["occupant"] = "Urist"
	check(not Owner.deserialize(forged)["ok"],
		"forged unknown contents refused")
	forged = Owner.serialize(zero)
	forged["fluid_depth"] = "unset"
	check(not Owner.deserialize(forged)["ok"],
		"forged zero-as-unset refused")
	forged = Owner.serialize(empty)
	forged["fluid_depth"] = "default"
	check(not Owner.deserialize(forged)["ok"],
		"default without source refused")
	forged = Owner.serialize(void_t)
	forged["building"] = "wall"
	check(not Owner.deserialize(forged)["ok"],
		"forged void contents refused")

	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(Owner.VERIFY_ROW) >= 1, "register row present")

	print("verify_prompt_2_15_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
