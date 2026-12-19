extends SceneTree
## Prompt 2.23 gate: tile topology forms. Self-test
## plus staged in-memory connected/disconnected/
## enclosed-no-portal/barrier-closed/portal-open/
## split-event/merge-event/isolated-singleton legs,
## PARTIAL naming VERIFY-51.16-2-23-topology and
## Prompt 70.46. No fixture files, no player save.
const Owner := preload("res://scripts/tile_topology_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func node(id, x, y, z, kind, state = "none"):
	var r = Owner.make_node(id, x, y, z, kind, state)
	check(r["ok"], "node " + id)
	return r["node"]
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 224, "224 census rows")
	check(int(v["impossible"]) == 8, "8 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	check(not Owner.make_node("", 0, 0, 0, "floor")["ok"]
		and not Owner.make_node("t", 0, 0, 0,
			"invented")["ok"]
		and not Owner.make_node("t", 0, 0, 0, "door")["ok"],
		"unrowed node refused")
	# Connected corridor vs disconnected pocket vs
	# isolated singleton.
	var corridor = [node("a", 0, 0, 0, "floor"),
		node("b", 1, 0, 0, "floor"),
		node("c", 2, 0, 0, "floor"),
		node("wall", 3, 0, 0, "wall"),
		node("pocket", 4, 0, 0, "floor"),
		node("alone", 9, 9, 0, "floor")]
	check(Owner.reachable(corridor, "a", "c",
		"walker")["reachable"], "connected reachable")
	check(not Owner.reachable(corridor, "a", "pocket",
		"walker")["reachable"],
		"disconnected pocket unreachable")
	var comps = Owner.components(corridor, "walker")
	check(comps["count"] == 3
		and comps["components"].has(["alone"]),
		"isolated singleton own component")
	# Diagonal gap: both flanks wall. Sealed for
	# walker and fluid/gas (no flank open); one flank
	# open lets fluid/gas through, walker still sealed
	# (rowed difference, not unrowed).
	var diag = [node("sw", 0, 0, 0, "floor"),
		node("ne", 1, 1, 0, "floor"),
		node("se", 1, 0, 0, "wall"),
		node("nw", 0, 1, 0, "wall")]
	check(not Owner.reachable(diag, "sw", "ne",
		"walker")["reachable"],
		"diagonal gap sealed for walker")
	check(not Owner.reachable(diag, "sw", "ne",
		"fluid")["reachable"],
		"diagonal gap sealed for fluid, no flank open")
	var diag2 = [node("sw", 0, 0, 0, "floor"),
		node("ne", 1, 1, 0, "floor"),
		node("se", 1, 0, 0, "floor"),
		node("nw", 0, 1, 0, "wall")]
	# Remove orthogonal route by checking edge list:
	# sw->ne diagonal present for fluid, absent walker.
	check(Owner.edges_from(diag2[0], diag2,
		"fluid").has("ne"),
		"fluid diagonal open with one flank")
	check(not Owner.edges_from(diag2[0], diag2,
		"walker").has("ne"),
		"walker diagonal sealed with one flank wall")
	check(Owner.diagonal_gap("walker")
		!= Owner.diagonal_gap("fluid"),
		"diagonal difference rowed per medium")
	# Fortification: blocks walker, passes fluid/gas.
	var fort = [node("a", 0, 0, 0, "floor"),
		node("f", 1, 0, 0, "fortification"),
		node("b", 2, 0, 0, "floor")]
	check(not Owner.reachable(fort, "a", "b",
		"walker")["reachable"],
		"fortification blocks walker")
	check(Owner.reachable(fort, "a", "b",
		"fluid")["reachable"]
		and Owner.reachable(fort, "a", "b",
			"gas")["reachable"],
		"fortification passes fluid and gas")
	# Barrier-closed vs portal-open door; bridge.
	var door_closed = [node("a", 0, 0, 0, "floor"),
		node("d", 1, 0, 0, "door", "closed"),
		node("b", 2, 0, 0, "floor")]
	check(not Owner.reachable(door_closed, "a", "b",
		"walker")["reachable"]
		and not Owner.reachable(door_closed, "a", "b",
			"gas")["reachable"],
		"closed door barrier for walker and gas")
	var opened = Owner.apply_change(door_closed,
		{"trigger": "portal_open", "tile": "d"})
	check(opened["ok"] and opened["events"].size() == 1
		and opened["events"][0]["event"] == "merge_event",
		"opening door fires merge event")
	check(Owner.reachable(opened["nodes"], "a", "b",
		"walker")["reachable"], "portal-open reachable")
	var bridge = [node("a", 0, 0, 0, "floor"),
		node("br", 1, 0, 0, "bridge", "raised"),
		node("b", 2, 0, 0, "floor")]
	check(not Owner.reachable(bridge, "a", "b",
		"walker")["reachable"], "raised bridge blocks")
	# Vertical portals: stair pair symmetric, up-only
	# directed, ramp complete symmetric, drop directed.
	var stairs = [node("low", 0, 0, 0, "stair_up"),
		node("high", 0, 0, 1, "stair_down")]
	check(Owner.reachable(stairs, "low", "high",
		"walker")["reachable"]
		and Owner.reachable(stairs, "high", "low",
			"walker")["reachable"],
		"stair pair symmetric")
	var up_only = [node("low", 0, 0, 0, "stair_up"),
		node("high", 0, 0, 1, "floor")]
	check(not Owner.reachable(up_only, "low", "high",
		"walker")["reachable"],
		"stair up into plain floor no portal edge")
	var ramp = [node("r", 0, 0, 0, "ramp"),
		node("top", 1, 0, 1, "floor"),
		node("base", -1, 0, 0, "floor")]
	check(Owner.reachable(ramp, "base", "top",
		"walker")["reachable"]
		and Owner.reachable(ramp, "top", "base",
			"walker")["reachable"],
		"complete ramp symmetric")
	var drop = [node("r", 0, 0, 0, "ramp"),
		node("base", -1, 0, 0, "floor")]
	check(Owner.edges_from(drop[0], drop,
		"walker").has("base")
		and Owner.components(drop, "walker")["count"]
			== 1,
		"ramp with no upper neighbour still joins base")
	# Enclosed-no-portal vs interior with door vs
	# exterior; unknown unclassified.
	var room = [node("out", 0, 0, 0, "floor"),
		node("w1", 1, 0, 0, "wall"),
		node("in", 2, 0, 0, "floor")]
	check(Owner.classify(room, "out", "out")["class"]
		== "exterior", "exterior classification")
	check(Owner.classify(room, "in", "out")["class"]
		== "enclosed_no_portal",
		"enclosed-no-portal classification")
	var room_door = [node("out", 0, 0, 0, "floor"),
		node("d", 1, 0, 0, "door", "closed"),
		node("in", 2, 0, 0, "floor")]
	check(Owner.classify(room_door, "in", "out")["class"]
		== "interior",
		"interior behind closed door, not exterior")
	var unk = [node("out", 0, 0, 0, "floor"),
		node("u", 1, 0, 0, "unknown")]
	check(Owner.classify(unk, "u", "out")["class"]
		== "unknown"
		and not Owner.reachable(unk, "out", "u",
			"walker")["reachable"],
		"unknown unclassified, never reachable")
	# Split event: build wall across corridor.
	var split = Owner.apply_change(corridor,
		{"trigger": "build_wall", "tile": "b"})
	check(split["ok"] and split["events"].size() == 1
		and split["events"][0]["event"] == "split_event"
		and split["components_after"]
			> split["components_before"],
		"building wall fires split event")
	# Merge event: dig the wall between corridor and
	# pocket.
	var merge = Owner.apply_change(corridor,
		{"trigger": "dig", "tile": "wall"})
	check(merge["ok"] and merge["events"].size() == 1
		and merge["events"][0]["event"] == "merge_event",
		"digging wall fires merge event")
	check(Owner.reachable(merge["nodes"], "a", "pocket",
		"walker")["reachable"],
		"merged pocket reachable after dig")
	# Collapse splitting a floor route for walker.
	var collapse = Owner.apply_change(corridor,
		{"trigger": "collapse", "tile": "b"})
	check(collapse["ok"]
		and collapse["events"].size() == 1
		and collapse["events"][0]["event"]
			== "split_event",
		"collapse fires split event for walker")
	check(not Owner.apply_change(corridor,
		{"trigger": "invented", "tile": "b"})["ok"]
		and not Owner.apply_change(corridor,
			{"trigger": "dig", "tile": "nope"})["ok"],
		"unrowed trigger/tile refused")
	# Hazard claims refused by name.
	for claim in ["diagonal_unrowed_difference",
			"enclosed_as_exterior",
			"directed_portal_as_symmetric",
			"split_without_event",
			"unknown_as_reachable",
			"barrier_closed_as_portal_open"]:
		check(not Owner.resolve_claim(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim; forged saves refused.
	var saved = Owner.serialize(door_closed)
	var back = Owner.deserialize(saved)
	check(back["ok"]
		and back["nodes"][1]["state"] == "closed",
		"roundtrip verbatim, portal state kept")
	var forged = Owner.serialize(unk)
	forged["nodes"][1]["passable"] = true
	check(not Owner.deserialize(forged)["ok"],
		"unknown passable forged refused")
	forged = Owner.serialize(room)
	forged["nodes"][2]["class"] = "exterior"
	forged["nodes"][2]["enclosed"] = true
	check(not Owner.deserialize(forged)["ok"],
		"enclosed exterior forged refused")
	forged = Owner.serialize(door_closed)
	forged["nodes"][1]["portal_open"] = true
	check(not Owner.deserialize(forged)["ok"],
		"barrier-closed portal-open forged refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-51.16-2-23-topology") >= 1,
		"register row present")
	if fails == 0:
		print("PASS PARTIAL verify_prompt_2_23_gate")
	else:
		print("FAIL verify_prompt_2_23_gate fails=", fails)
	quit(1 if fails > 0 else 0)
