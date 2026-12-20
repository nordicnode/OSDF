extends SceneTree
## Prompt 7.7 gate PASS PARTIAL: route
## geometry census, genuine binds, staged
## wall/stair/sealed/save-load sequences.
const Owner := preload(
	"res://scripts/patrol_route_geometry.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func grid(w: int, h: int, z: int,
		walls: Array) -> Dictionary:
	var p := {}
	for x in range(w):
		for y in range(h):
			var v := Vector3i(x, y, z)
			if v not in walls:
				p["%d,%d,%d" % [x, y, z]] = true
	return p

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 13, "census 13")
	for r in rows:
		check(r["ok"], "row ok")
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		check("interim" in r["label"]
			or "non-classic" in r["label"],
			"label interim")
		check(not r["reveals"], "reveals nothing")
	check(Owner.GENUINE["note_key"] == "N", "note pin")
	check(Owner.GENUINE["route_key"] == "r", "route pin")
	check(Owner.GENUINE["route_add_key"] == "a", "add pin")
	check(Owner.GENUINE["route_edit_key"] == "e", "edit pin")
	check(Owner.GENUINE["route_delete_key"] == "d", "del pin")
	check(Owner.GENUINE["route_center_key"] == "c", "center pin")
	check(Owner.GENUINE["route_name_key"] == "n", "name pin")
	check(Owner.GENUINE["points_key"] == "p", "points pin")
	check(Owner.GENUINE["separate_objects"],
		"separate objects")
	check(not Owner.GENUINE["closure_evidenced"],
		"closure unevidenced")
	# Wall detour: wall column x=2, y=0..3,
	# gap at y=4. Leg must go around.
	var walls: Array = []
	for y in range(4):
		walls.append(Vector3i(2, y, 0))
	var passable := grid(6, 6, 0, walls)
	var pts := [Vector3i(0, 0, 0), Vector3i(5, 0, 0)]
	var r1 = Owner.route_sequence(pts, passable, {}, true)
	check(r1["ok"], "wall route ok")
	for v in r1["visited"]:
		check(v not in walls, "never in wall")
	check(r1["visited"][0] == Vector3i(0, 0, 0),
		"starts first point")
	check(r1["visited"][-1] == Vector3i(0, 0, 0),
		"closure returns to first")
	check(Vector3i(5, 0, 0) in r1["visited"],
		"reaches second point")
	# Determinism twin.
	var r2 = Owner.route_sequence(pts, passable, {}, true)
	check(r1["visited"] == r2["visited"],
		"twin identical sequence")
	# Open route stops at last.
	var r3 = Owner.route_sequence(pts, passable, {}, false)
	check(r3["visited"][-1] == Vector3i(5, 0, 0),
		"open stops at last")
	# Sealed point skipped, kept stored.
	var seal_walls: Array = [Vector3i(4, 4, 0),
		Vector3i(5, 4, 0), Vector3i(4, 5, 0)]
	var p2 := grid(6, 6, 0, seal_walls)
	# (5,5) enclosed by walls + edge.
	var pts2 := [Vector3i(0, 0, 0),
		Vector3i(5, 5, 0), Vector3i(0, 5, 0)]
	var r4 = Owner.route_sequence(pts2, p2, {}, false)
	check(Vector3i(5, 5, 0) in r4["skipped"],
		"sealed skipped")
	check(r4["stored_points"].size() == 3,
		"sealed kept stored")
	check(r4["visited"][-1] == Vector3i(0, 5, 0),
		"continues past sealed")
	# Stair z leg only via vertical link.
	var p3 := grid(3, 3, 0, [])
	for x in range(3):
		for y in range(3):
			p3["%d,%d,1" % [x, y]] = true
	var no_stair = Owner.pathfind(p3, {},
		Vector3i(0, 0, 0), Vector3i(0, 0, 1))
	check(no_stair.is_empty(), "no stair no z leg")
	var stair = Owner.pathfind(p3, {"0,0,0": true},
		Vector3i(0, 0, 0), Vector3i(2, 2, 1))
	check(not stair.is_empty(), "stair z leg works")
	check(stair[-1] == Vector3i(2, 2, 1), "z goal")
	# Impassable point unreachable.
	var imp = Owner.pathfind(passable, {},
		Vector3i(0, 0, 0), Vector3i(2, 0, 0))
	check(imp.is_empty(), "impassable refused")
	# Save/load identical remaining sequence.
	var data = Owner.serialize(pts, true, 1, 0)
	var back = Owner.deserialize(data)
	check(back["points"] == pts, "points roundtrip")
	check(back["closed"] == true, "closed roundtrip")
	var r5 = Owner.route_sequence(back["points"],
		passable, {}, back["closed"])
	check(r5["visited"] == r1["visited"],
		"sequence identical after load")
	# Negatives.
	check(not Owner.route_sequence([], passable,
		{}, true)["ok"], "empty route refused")
	check(not Owner.row("ghost")["ok"],
		"unknown case refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_7_7_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=13")
	else:
		print("verify_prompt_7_7_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
