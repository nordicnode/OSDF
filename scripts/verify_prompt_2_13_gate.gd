extends SceneTree

## Prompt 2.13 gate: tile state-transition table,
## digging, construction, deconstruction, collapse
## and residue. Self-test plus staged in-memory
## transition, collapse and partial-work legs,
## PARTIAL naming VERIFY-41.16-2-13-lifecycle and
## Prompt 70.36. No fixture files written, no player
## save, gamelog, legends or records touched.

const Owner := preload(
	"res://scripts/tile_state_transition.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 54, "54 census rows")
	check(int(v["impossible"]) == 29, "29 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field), "tuple field %s %s" % [
				field, String(row["id"])])
		check(String(row["verify_id"]) == Owner.VERIFY_ROW,
			"verify id " + String(row["id"]))
	# Census diffed against shipped host tokens.
	var sim_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(sim_src.contains("const FLAG_CONSTRUCTED"),
		"host constructed flag token exists")
	check(sim_src.contains("const FLAG_REVEALED"),
		"neighbour 2.3 flag token exists")
	check(not Owner.deconstruction_restores_natural(),
		"deconstruction never restores natural")
	check(not Owner.decoration_survives_clearing(),
		"decoration never survives clearing")
	check(not Owner.partial_work_is_finished(),
		"partial work is never finished")

	var t = Owner.new()
	# Dig, smooth, engrave, then collapse clears
	# decoration and leaves blocked rubble residue.
	t.create_tile("a", "natural_wall", "granite")
	check(bool(t.apply_transition("a", "dig", "w1")["ok"]),
		"dig natural wall")
	check(t.surface("a")["state"] == "dug"
		and bool(t.surface("a")["passable"]),
		"dug passable")
	check(bool(t.apply_transition("a", "smooth", "w2")["ok"]),
		"smooth dug")
	check(bool(t.apply_transition("a", "engrave", "w3")["ok"]),
		"engrave smoothed")
	check(bool(t.surface("a")["engraving"])
		and bool(t.surface("a")["smoothing"]),
		"engraved carries smoothing and engraving")
	check(bool(t.apply_transition("a", "collapse", "w4")["ok"]),
		"collapse engraved")
	var collapsed: Dictionary = t.surface("a")
	check(collapsed["state"] == "collapsed"
		and not bool(collapsed["passable"])
		and bool(collapsed["rubble"])
		and not bool(collapsed["engraving"])
		and not bool(collapsed["smoothing"]),
		"collapsed blocked rubble, decoration cleared")
	# Absorbing except printed dig-clearing route.
	check(not bool(t.apply_transition("a", "construct",
		"w5")["ok"]), "collapsed construct impossible")
	check(not bool(t.apply_transition("a", "smooth",
		"w6")["ok"]), "collapsed smooth impossible")
	check(bool(t.apply_transition("a", "dig", "w7")["ok"]),
		"dig clears collapse to rubble")
	check(t.surface("a")["state"] == "rubble"
		and bool(t.surface("a")["passable"]),
		"rubble passable")
	check(bool(t.apply_transition("a", "dig", "w8")["ok"]),
		"dig clears rubble")
	check(t.surface("a")["state"] == "dug", "rubble cleared to dug")
	# Ledger: stone yielded once, collapse/rubble
	# clearing minted no second refund.
	var kinds: Array = []
	for entry in t.ledger:
		kinds.append(String(entry["kind"]))
	check(kinds.count("stone_yielded") == 1,
		"stone yielded exactly once")
	check(kinds.count("rubble_in_place_no_refund") == 1,
		"collapse accounted once, no refund")
	check(not bool(t.apply_transition("a", "smooth",
		"w1")["ok"]), "duplicate work id residue refused")

	# Construct then deconstruct: successor is
	# deconstructed built floor, never natural, and
	# engraving does not survive construction.
	t.create_tile("b", "engraved", "marble")
	check(bool(t.apply_transition("b", "construct", "w10")["ok"]),
		"construct over engraved")
	check(t.surface("b")["state"] == "constructed"
		and not bool(t.surface("b")["passable"])
		and not bool(t.surface("b")["engraving"])
		and not bool(t.surface("b")["smoothing"]),
		"constructed blocked, decoration cleared")
	check(bool(t.apply_transition("b", "deconstruct",
		"w11")["ok"]), "deconstruct constructed")
	check(t.surface("b")["state"] == "deconstructed"
		and t.surface("b")["state"] != "natural_wall"
		and t.surface("b")["state"] != "natural_floor"
		and bool(t.surface("b")["passable"]),
		"deconstructed built floor, never natural")
	check(not bool(t.apply_transition("b", "deconstruct",
		"w12")["ok"]), "deconstruct deconstructed impossible")
	check(bool(t.apply_transition("b", "construct", "w13")["ok"]),
		"rebuild deconstructed")
	check(bool(t.apply_transition("b", "collapse", "w14")["ok"]),
		"collapse constructed")
	var refunds := 0
	for entry in t.ledger:
		if String(entry["kind"]) == "material_refunded":
			refunds += 1
	check(refunds == 1,
		"material refunded once, collapse no second refund")

	# Impossible guards and negative controls.
	t.create_tile("c", "natural_floor", "soil")
	check(not bool(t.apply_transition("c", "engrave",
		"w20")["ok"]), "engrave unsmoothed impossible")
	check(not bool(t.apply_transition("c", "deconstruct",
		"w21")["ok"]), "deconstruct natural impossible")
	check(not bool(t.apply_transition("c", "dig", "w22")["ok"]),
		"dig natural floor impossible")
	check(t.surface("c")["state"] == "natural_floor",
		"impossible rows leave state whole")
	check(not bool(t.apply_transition("nope", "dig",
		"w23")["ok"]), "unknown tile refused")
	check(not bool(t.apply_transition("c", "channel",
		"w24")["ok"]), "unrowed transition refused")

	# Half-dug: cancel strands part-done, blocked,
	# neither predecessor nor finished; resume
	# completes under the same ledger entry.
	t.create_tile("d", "natural_wall", "granite")
	check(bool(t.begin_work("d", "dig", "w30")["ok"]),
		"begin dig")
	var half: Dictionary = t.surface("d")
	check(half["presentation"] == "half_dug"
		and half["state"] == "natural_wall"
		and not bool(half["passable"])
		and half["partial_work"] == "half_dug",
		"half_dug blocked part-done, not finished")
	check(bool(t.cancel_work("d")["ok"]), "cancel dig")
	check(t.surface("d")["presentation"] == "half_dug",
		"cancel strands half_dug, predecessor not restored")
	check(not bool(t.apply_transition("d", "smooth",
		"w31")["ok"]), "transition over part-done refused")
	check(bool(t.complete_work("d")["ok"]),
		"resume completes dig")
	check(t.surface("d")["state"] == "dug"
		and t.surface("d")["partial_work"] == "none",
		"completed dig stands dug")

	# Half-built: material consumed once at begin,
	# cancel strands it, complete finishes with no
	# second consumption.
	t.create_tile("e", "dug", "granite")
	check(bool(t.begin_work("e", "construct", "w40")["ok"]),
		"begin construct")
	check(t.surface("e")["presentation"] == "half_built"
		and not bool(t.surface("e")["passable"]),
		"half_built blocked part-done")
	check(bool(t.cancel_work("e")["ok"]), "cancel construct")
	check(t.surface("e")["presentation"] == "half_built",
		"cancel strands half_built")
	var consumed := 0
	for entry in t.ledger:
		if String(entry["kind"]) == "material_consumed" \
				and String(entry["tile"]) == "e":
			consumed += 1
	check(consumed == 1, "material consumed exactly once")
	check(bool(t.complete_work("e")["ok"]),
		"resume completes construct")
	check(t.surface("e")["state"] == "constructed",
		"completed construct stands")
	consumed = 0
	for entry in t.ledger:
		if String(entry["kind"]) == "material_consumed" \
				and String(entry["tile"]) == "e":
			consumed += 1
	check(consumed == 1, "completion consumes no second material")
	check(not bool(t.begin_work("e", "smooth", "w41")["ok"]),
		"atomic transition mints no part-done")

	# Identical states, identical surfaces.
	var t2 = Owner.new()
	t2.create_tile("x", "engraved", "marble")
	t2.create_tile("y", "engraved", "marble")
	check(t2.surface("x") == t2.surface("y"),
		"identical states identical surfaces")

	# Save/load preserves part-done, collapsed and
	# deconstructed verbatim; forged saves refused.
	t.create_tile("f", "natural_wall", "granite")
	t.begin_work("f", "dig", "w50")
	var saved: Dictionary = t.serialize()
	var t3 = Owner.new()
	check(bool(t3.load_from(saved)["ok"]),
		"lifecycle roundtrip loads")
	check(t3.surface("f")["presentation"] == "half_dug",
		"load preserves part-done, completes no work")
	check(t3.surface("a")["state"] == "dug",
		"load preserves successor states verbatim")
	check(t3.surface("b")["state"] == "collapsed"
		and bool(t3.surface("b")["rubble"]),
		"load clears no rubble")
	var forged: Dictionary = saved.duplicate(true)
	forged["tiles"]["bad"] = {"state": "collapsed",
		"material": "granite", "smoothing": false,
		"engraving": true, "part_done": "",
		"pending_transition": "", "pending_work_id": ""}
	check(not bool(Owner.new().load_from(forged)["ok"]),
		"forged engraving surviving collapse refused")
	var forged2: Dictionary = saved.duplicate(true)
	forged2["ledger"].append(forged2["ledger"][0].duplicate())
	check(not bool(Owner.new().load_from(forged2)["ok"]),
		"forged duplicate residue ledger refused")
	var forged3: Dictionary = saved.duplicate(true)
	forged3["tiles"]["bad2"] = {"state": "dug",
		"material": "granite", "smoothing": false,
		"engraving": false, "part_done": "half_built",
		"pending_transition": "dig",
		"pending_work_id": "w99"}
	check(not bool(Owner.new().load_from(forged3)["ok"]),
		"forged half_built without construct refused")

	var register := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(register.count(
		"ID: VERIFY-41.16-2-13-lifecycle") == 1,
		"register row exactly once")

	if fails == 0:
		print("verify_prompt_2_13_gate PASS PARTIAL ",
			"fails=0")
	else:
		print("verify_prompt_2_13_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
