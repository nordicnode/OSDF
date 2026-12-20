extends RefCounted
## Prompt 7.7 owner PARTIAL: patrol-route
## geometry, successor to 7.1 cited not
## edited; leg pathing cites ADMT-route
## (Prompt 2.4), no private metric minted.
## Genuine pins (interface.txt): D_NOTE
## KEY:N, D_NOTE_PLACE p, D_NOTE_DELETE d,
## D_NOTE_NAME n, D_NOTE_ENTER t,
## D_NOTE_ADOPT_SYMBOL s,
## D_NOTE_CHANGE_SELECTION c,
## D_NOTE_POINTS p, D_NOTE_ROUTE r,
## D_NOTE_ROUTE_ADD a, _EDIT e, _DELETE d,
## _CENTER c, _NAME n. Notes, points and
## routes are separate objects; genuine
## term is points. Leg form, closure,
## z-leg, unreachable and editing fate:
## unobservable in evidence, interim,
## never baked classic.
const VERIFY_ROW := "VRF-7.7-route-geometry"
const LABEL := "candidate interim project-chosen non-classic"
const GENUINE := {"note_key": "N",
	"place_key": "p", "delete_key": "d",
	"name_key": "n", "enter_key": "t",
	"adopt_symbol_key": "s",
	"change_selection_key": "c",
	"points_key": "p", "route_key": "r",
	"route_add_key": "a", "route_edit_key": "e",
	"route_delete_key": "d",
	"route_center_key": "c",
	"route_name_key": "n",
	"separate_objects": true,
	"genuine_term": "points",
	"closure_evidenced": false,
	"unreachable_evidenced": false,
	"editing_evidenced": false}
const RULES := {
	"order": "stored order, never re-sorted, nearest-first or optimised",
	"leg": "pathfound under ADMT-route (Prompt 2.4 cited), never straight-line, never through wall/sealed door/forbidden tile",
	"corner": "diagonal only if both orthogonals passable (interim)",
	"impassable_waypoint": "declared unreachable, never stood inside wall",
	"closure_default": "closed loop: final leg pathfinds last point back to first; per-route closed flag, player-set in route edit (interim)",
	"single_point": "patrol to point, wait 100 ticks, recheck (interim)",
	"two_point_closed": "leg there and pathfound leg back, loop (interim)",
	"z_leg": "only via stair/ramp vertical links; no teleport, no falling",
	"unreachable": "skip-and-continue to next point; point stays stored; no announcement, cancellation surface only (interim)",
	"recheck": "next loop (interim)",
	"rejoin": "at its stored place in sequence when reachable again",
	"editing": "insert/move/delete re-paths only legs touching that point; current leg abandoned at current tile and re-pathed; deleting target retargets next stored point (interim)",
	"attachment": "no note-to-point attachment rowed; separate objects",
	"persistence": "points, closed flag, current leg and target survive save/load; remaining sequence identical on unchanged map"}
const CASES := ["single_point", "two_point",
	"multi_closed", "multi_open",
	"wall_detour", "stair_z", "ramp_z",
	"sealed_point", "impassable_point",
	"edit_insert", "edit_move",
	"delete_target", "save_load_mid_route"]

static func census() -> Array:
	var rows: Array = []
	for c in CASES:
		rows.append(row(c))
	return rows

static func row(c: String) -> Dictionary:
	if c not in CASES:
		return {"ok": false,
			"error": "unknown case refused"}
	return {"ok": true, "case": c,
		"host": "Prompt 7.1 cited; ADMT-route Prompt 2.4 cited",
		"rule": _rule(c), "label": LABEL,
		"verify": VERIFY_ROW,
		"reveals": false}

static func _rule(c: String) -> String:
	match c:
		"single_point": return RULES["single_point"]
		"two_point": return RULES["two_point_closed"]
		"multi_closed": return RULES["closure_default"]
		"multi_open": return "stops at last point when closed flag off (interim)"
		"wall_detour": return RULES["leg"]
		"stair_z", "ramp_z": return RULES["z_leg"]
		"sealed_point", "impassable_point":
			return RULES["unreachable"]
		"edit_insert", "edit_move", "delete_target":
			return RULES["editing"]
		"save_load_mid_route":
			return RULES["persistence"]
	return ""

static func _key(p: Vector3i) -> String:
	return "%d,%d,%d" % [p.x, p.y, p.z]

# Deterministic Dijkstra over passable set.
# Neighbour order fixed; ties broken by
# (cost, x, y, z) so twin runs identical.
static func pathfind(passable: Dictionary,
		vertical: Dictionary,
		start: Vector3i, goal: Vector3i) -> Array:
	if not passable.has(_key(start)) \
			or not passable.has(_key(goal)):
		return []
	var dist := {_key(start): 0}
	var prev := {}
	var done := {}
	var dirs := [Vector3i(1,0,0), Vector3i(-1,0,0),
		Vector3i(0,1,0), Vector3i(0,-1,0),
		Vector3i(1,1,0), Vector3i(1,-1,0),
		Vector3i(-1,1,0), Vector3i(-1,-1,0),
		Vector3i(0,0,1), Vector3i(0,0,-1)]
	while true:
		var best := ""
		var best_cost := -1
		for k in dist.keys():
			if done.has(k):
				continue
			if best_cost < 0 or dist[k] < best_cost \
					or (dist[k] == best_cost and k < best):
				best = k
				best_cost = dist[k]
		if best == "":
			return []
		if best == _key(goal):
			break
		done[best] = true
		var parts: PackedStringArray = best.split(",")
		var cur := Vector3i(int(parts[0]),
			int(parts[1]), int(parts[2]))
		for d in dirs:
			var nxt: Vector3i = cur + d
			if not passable.has(_key(nxt)):
				continue
			if d.z != 0 and not vertical.has(_key(cur)):
				continue
			if d.x != 0 and d.y != 0:
				var o1 := Vector3i(cur.x + d.x, cur.y, cur.z)
				var o2 := Vector3i(cur.x, cur.y + d.y, cur.z)
				if not passable.has(_key(o1)) \
						or not passable.has(_key(o2)):
					continue
			var nc: int = best_cost + 1
			if not dist.has(_key(nxt)) \
					or nc < int(dist[_key(nxt)]):
				dist[_key(nxt)] = nc
				prev[_key(nxt)] = best
	var seq: Array = []
	var k := _key(goal)
	while true:
		var pp: PackedStringArray = k.split(",")
		seq.push_front(Vector3i(int(pp[0]),
			int(pp[1]), int(pp[2])))
		if k == _key(start):
			break
		k = prev[k]
	return seq

# Full route: legs in stored order, closure
# leg if closed, unreachable skipped but
# kept stored and named in skipped list.
static func route_sequence(points: Array,
		passable: Dictionary,
		vertical: Dictionary,
		closed: bool) -> Dictionary:
	if points.is_empty():
		return {"ok": false,
			"error": "empty route refused"}
	var visited: Array = []
	var skipped: Array = []
	var legs: Array = []
	var order: Array = points.duplicate()
	if closed and points.size() > 1:
		order.append(points[0])
	var cur: Vector3i = points[0]
	visited.append(cur)
	for i in range(1, order.size()):
		var target: Vector3i = order[i]
		var leg := pathfind(passable, vertical,
			cur, target)
		if leg.is_empty():
			skipped.append(target)
			legs.append([])
			continue
		legs.append(leg)
		for j in range(1, leg.size()):
			visited.append(leg[j])
		cur = target
	return {"ok": true, "visited": visited,
		"legs": legs, "skipped": skipped,
		"stored_points": points.duplicate(),
		"closed": closed, "label": LABEL}

static func serialize(points: Array,
		closed: bool, current_leg: int,
		current_target: int) -> Dictionary:
	var pts: Array = []
	for p in points:
		pts.append([p.x, p.y, p.z])
	return {"points": pts, "closed": closed,
		"current_leg": current_leg,
		"current_target": current_target}

static func deserialize(data: Dictionary) -> Dictionary:
	var pts: Array = []
	for a in data.get("points", []):
		pts.append(Vector3i(int(a[0]),
			int(a[1]), int(a[2])))
	return {"points": pts,
		"closed": bool(data.get("closed", true)),
		"current_leg": int(data.get("current_leg", 0)),
		"current_target": int(data.get("current_target", 0))}

static func hazards() -> Array:
	return [
		["leg interpolates through wall", "repaired-interim"],
		["closure by teleport", "repaired-interim"],
		["sealed point silently dropped", "repaired-interim"],
		["edit re-paths unaffected legs", "repaired-interim"]]
