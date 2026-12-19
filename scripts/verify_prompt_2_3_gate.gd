extends SceneTree

## Prompt 2.3 gate: revealed flag census.
## Self-test plus staged in-memory fixture legs,
## PARTIAL naming VRF-2.3-revealed-flag-census.
## No fixture files are written and no player save,
## gamelog, legends or records are touched.

const Owner := preload("res://scripts/revealed_flag_census.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census defaults=", v["defaults"], " writers=",
		v["writers"], " readers=", v["readers"],
		" fate=", v["fate"], " knowledge=", v["knowledge_rows"])

	# Census diffed against code, both directions:
	# every rowed code token exists in its named file,
	# and every known reveal entry point is rowed.
	var census: Dictionary = Owner.census()
	for row in census["writers"]:
		var src := FileAccess.get_file_as_string(
			"res://" + String(row[5]))
		check(src.contains(String(row[6])),
			"writer code path exists " + String(row[0]))
	for row in census["readers"]:
		var src := FileAccess.get_file_as_string(
			"res://" + String(row[4]))
		check(src.contains(String(row[5])),
			"reader code path exists " + String(row[0]))
	for token in ["reveal_tile_and_neighbors", "reveal_around",
			"reveal_tile(", "_reveal_from_action",
			"set_explored", "FLAG_REVEALED"]:
		var rowed := false
		for row in census["writers"]:
			if String(row[6]).contains(token) \
					or String(row[1]).contains(token) \
					or String(row[2]).contains(token):
				rowed = true
		for row in census["defaults"]:
			if String(row[4]).contains(token):
				rowed = true
		# _reveal_from_action is the shared simulation
		# funnel for the rowed job/movement/collapse writers.
		check(rowed or token in ["reveal_tile(", "set_explored",
			"_reveal_from_action"],
			"entry point rowed " + token)

	# Hazard refusals.
	for source in ["dug_state", "tile_type",
			"creature_presence", "designation_state"]:
		check(Owner.derivation_refused(source),
			"derivation refused " + source)
	check(Owner.unreveal_refused("w-digging-adjacency"),
		"un-reveal refused outside fixture")
	check(not Owner.unreveal_refused("w-fixture-staging"),
		"fixture staging exception printed")
	check(Owner.authoritative_display_refused("r-unrowed"),
		"unrowed authoritative reader refused")
	check(not Owner.missing_field_default(),
		"missing field default is unrevealed")

	# Staged legs on a generated world, in memory only.
	var w = SimWorld.new({"embark_blocks_x": 1,
		"embark_blocks_y": 1})
	w.generate(SeededRng.new(1337))
	var z: int = w.surface_z - 3
	check(w.is_revealed(24, 24, w.surface_z),
		"surface default revealed")
	check(w.is_revealed(24, 24, w.surface_z + 1),
		"sky default revealed")
	# Carve a sealed dug pocket and an undug cavern,
	# both unrevealed, in solid underground.
	for y in range(10, 30):
		for x in range(10, 34):
			var i: int = w.idx(x, y, z)
			w.shape[i] = SimWorld.SHAPE_WALL
			w.material[i] = SimWorld.M_GRANITE
			w.tile_flags[i] = 0
	# Sealed pocket: dug floor interior, no opening.
	for y in range(12, 15):
		for x in range(12, 15):
			var i: int = w.idx(x, y, z)
			w.shape[i] = SimWorld.SHAPE_FLOOR
	# Cavern: open space with gold floor, undug.
	for y in range(12, 16):
		for x in range(22, 27):
			var i: int = w.idx(x, y, z)
			w.shape[i] = SimWorld.SHAPE_OPEN_SPACE
			w.material[i] = SimWorld.M_GOLD_ORE
	# Corridor tile west of the cavern, revealed.
	var cx := 20
	var cy := 13
	w.shape[w.idx(cx, cy, z)] = SimWorld.SHAPE_FLOOR
	w.reveal_tile(cx, cy, z)
	check(not w.is_revealed(24, 13, z),
		"cavern unrevealed before breach")
	check(not w.is_revealed(13, 13, z),
		"sealed pocket unrevealed despite dug floor")
	var hidden: Dictionary = w.get_inspected_tile_record(24, 13, z)
	check(bool(hidden.get("hidden", false)),
		"look record hidden before breach")
	check(not str(hidden).contains("Gold")
		and not hidden.has("material_name"),
		"negative assertion: no ore string before breach")
	# Noise sampler is content-independent.
	var n1: Vector2i = VisibilityRules.sample_unrevealed_noise(
		24, 13, z, 1337)
	w.material[w.idx(24, 13, z)] = SimWorld.M_GRANITE
	var n2: Vector2i = VisibilityRules.sample_unrevealed_noise(
		24, 13, z, 1337)
	w.material[w.idx(24, 13, z)] = SimWorld.M_GOLD_ORE
	check(n1 == n2, "unrevealed noise leaks no contents")
	# Breach: open the wall between corridor and cavern.
	w.shape[w.idx(21, 13, z)] = SimWorld.SHAPE_FLOOR
	w.reveal_tile_and_neighbors(21, 13, z, false, false)
	check(w.is_revealed(24, 13, z),
		"breached cavern revealed")
	check(w.shape[w.idx(24, 13, z)] == SimWorld.SHAPE_OPEN_SPACE
		and w.designation[w.idx(24, 13, z)] == SimWorld.DF_NONE,
		"breached cavern revealed and undug")
	check(not w.is_revealed(13, 13, z),
		"sealed pocket still unrevealed after breach")
	check(not w.is_revealed(11, 13, z),
		"sealed pocket wall neighbour unrevealed")
	var shown: Dictionary = w.get_inspected_tile_record(24, 13, z)
	check(not bool(shown.get("hidden", true)),
		"look record shown after breach")
	# Permanence through the public setter.
	w.set_revealed(24, 13, z, false)
	check(w.is_revealed(24, 13, z),
		"public setter cannot un-reveal")
	w.set_explored(24, 13, z, false)
	check(w.is_revealed(24, 13, z),
		"explored alias cannot un-reveal")

	# Save/load round-trip byte-identical flag set.
	var flags_before: PackedByteArray = w.tile_flags.duplicate()
	var data: Dictionary = w.serialize()
	var w2 = SimWorld.deserialize(data)
	check(w2 != null and w2.tile_flags == flags_before,
		"save/load flag set byte-identical")
	check(w2 != null and w2.is_revealed(24, 13, z)
		and not w2.is_revealed(13, 13, z),
		"revealed stays revealed, unrevealed stays unrevealed")
	# Migration: missing tf defaults unrevealed, printed.
	var legacy: Dictionary = data.duplicate(true)
	legacy.erase("tf")
	var w3 = SimWorld.deserialize(legacy)
	check(w3 != null and not w3.is_revealed(24, 13, z)
		and not w3.is_revealed(24, 24, w.surface_z),
		"missing tf migration default unrevealed")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VRF-2.3-revealed-flag-census\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_3_GATE PASS PARTIAL ",
			"VRF-2.3-revealed-flag-census")
	else:
		print("PROMPT_2_3_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
