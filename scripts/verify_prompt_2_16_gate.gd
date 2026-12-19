extends SceneTree

## Prompt 2.16 gate: tile symmetry forms. Self-test
## plus staged in-memory pair/mirror/corner legs,
## PARTIAL naming VERIFY-44.16-2-16-symmetry and
## Prompt 70.39. No fixture files written, no player
## save touched.

const Owner := preload("res://scripts/tile_symmetry_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func pair(surface: String, variant: String) -> Dictionary:
	return Owner.make_pair(surface, variant)["pair"]


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 36, "36 census rows")
	check(int(v["impossible"]) == 14, "14 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	# Census diffed against shipped host tokens.
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	check(not Owner.make_pair("orthogonal_pair",
		"one_way")["ok"], "unrowed variant refused")

	# Orthogonal reciprocal; traffic cost asymmetric.
	var open_p := pair("orthogonal_pair", "open")
	check(Owner.is_reciprocal(open_p), "orthogonal reciprocal")
	check(Owner.exact_undo(open_p), "open exact undo")
	var traffic := pair("orthogonal_pair", "traffic")
	check(Owner.traverse(traffic, "forward")["cost"] == 1
		and Owner.traverse(traffic, "reverse")["cost"] == 5,
		"traffic cost by direction")
	check(not Owner.exact_undo(traffic),
		"asymmetric inverse not exact undo")
	check(Owner.round_trip_cost(traffic) == 6,
		"traffic round trip 6")

	# Ramp complete reciprocal but asymmetric cost;
	# drop ramp one-way down, never reciprocates.
	var ramp := pair("ramp_pair", "complete")
	check(Owner.is_reciprocal(ramp), "complete ramp reciprocal")
	check(Owner.traverse(ramp, "forward")["cost"] == 3
		and Owner.traverse(ramp, "reverse")["cost"] == 2,
		"ascend dearer than descend")
	check(not Owner.exact_undo(ramp), "ramp undo not exact")
	var drop := pair("ramp_pair", "drop")
	check(Owner.is_one_way(drop), "drop ramp one-way")
	check(not Owner.traverse(drop, "forward")["permitted"]
		and Owner.traverse(drop, "reverse")["permitted"],
		"descend only")
	check(Owner.round_trip_cost(drop) == -1,
		"one-way no round trip")

	# Stair up-only one-way up; updown reciprocal.
	var up_only := pair("stair_pair", "up_only")
	check(Owner.traverse(up_only, "forward")["permitted"]
		and not Owner.traverse(up_only,
			"reverse")["permitted"], "stair up only")
	check(Owner.is_reciprocal(pair("stair_pair",
		"updown")), "updown reciprocal")

	# Door: movement one-way, visibility reciprocal
	# apart from movement.
	var door := pair("door_pair", "locked_one_way")
	check(Owner.is_one_way(door), "locked door one-way")
	check(Owner.visibility(door, "forward")["visible"]
		== Owner.visibility(door, "reverse")["visible"],
		"door sight reciprocal apart from movement")

	# Fortification: passes neither way (not one-way),
	# visibility asymmetric apart from movement.
	var fort := pair("fortification_pair", "standing")
	check(not Owner.is_reciprocal(fort)
		and not Owner.is_one_way(fort),
		"fortification neither reciprocal nor one-way")
	check(Owner.visibility(fort, "forward")["visible"]
		and not Owner.visibility(fort,
			"reverse")["visible"],
		"fortification sight asymmetric")

	# Diagonal corner: same flanks both ways; either
	# flank blocked refuses; mirror swaps flanks.
	check(Owner.corner_cut(false, false,
		"forward")["permitted"], "corner open")
	check(not Owner.corner_cut(true, false,
		"forward")["permitted"], "one flank blocks cut")
	check(Owner.corner_cut(true, false, "forward")
		== Owner.corner_cut(true, false, "reverse"),
		"same flanks entering and leaving")
	check(Owner.corner_cut(true, false, "forward")
		== Owner.corner_cut(false, true, "forward"),
		"corner rule mirrors with diagonal")
	check(not Owner.corner_cut(false, false,
		"sideways")["ok"], "unrowed direction refused")

	# Mirror: mirrored map paths identically, high
	# side flips, double mirror is identity.
	for key in Owner.VARIANTS:
		var parts := String(key).split("/")
		var p := pair(parts[0], parts[1])
		var m: Dictionary = Owner.mirror(p)
		check(Owner.traverse(m, "reverse")
			== Owner.traverse(p, "forward"),
			"mirror paths identically " + key)
		check(Owner.visibility(m, "reverse")
			== Owner.visibility(p, "forward"),
			"mirror sight identically " + key)
		check(Owner.mirror(m) == p,
			"double mirror identity " + key)
	check(Owner.mirror(ramp)["high_side"] == "a",
		"mirror flips high side")
	check(Owner.Z_UP == 1, "height sign +z up")

	# Rotation: facing only, rules invariant.
	var rot: Dictionary = Owner.rotate90(ramp)
	check(rot["facing"] == "south"
		and Owner.traverse(rot, "forward")
			== Owner.traverse(ramp, "forward"),
		"rotation invariant")

	# Identical rows identical surfaces per side;
	# sides differ where direction differs.
	check(Owner.surface_text(drop, "a")
		== Owner.surface_text(pair("ramp_pair",
			"drop"), "a"), "identical rows identical text")
	check(Owner.surface_text(drop, "a")["look"]
		!= Owner.surface_text(drop, "b")["look"],
		"one-way sides render differently")

	# Roundtrip verbatim; forged saves refused.
	for key in Owner.VARIANTS:
		var parts := String(key).split("/")
		var p := pair(parts[0], parts[1])
		var back: Dictionary = Owner.deserialize(
			Owner.serialize(p))
		check(bool(back["ok"])
			and back["pair"] == Owner.serialize(p),
			"roundtrip " + key)
	var forged := Owner.serialize(drop)
	forged["forward_permission"] = true
	forged["forward_cost"] = 2
	check(not Owner.deserialize(forged)["ok"],
		"forged symmetrised one-way refused")
	forged = Owner.serialize(ramp)
	forged["high_side"] = "none"
	check(not Owner.deserialize(forged)["ok"],
		"forged height sign refused")
	forged = Owner.serialize(open_p)
	forged["forward_cost"] = 0
	check(not Owner.deserialize(forged)["ok"],
		"forged invented cost refused")
	forged = Owner.serialize(open_p)
	forged["surface"] = "portal_pair"
	check(not Owner.deserialize(forged)["ok"],
		"forged unrowed surface refused")

	# Register row present.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(Owner.VERIFY_ROW) >= 1,
		"register row present")

	print("verify_prompt_2_16_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails else 0)
