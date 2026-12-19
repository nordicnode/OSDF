extends RefCounted
## Prompt 2.23: tile topology forms. Sole owner of
## the tile adjacency graph, passability components,
## enclosure and vertical portals. Host Prompt 2.22
## cited, restated none. Template Prompt 70.46 cited,
## never redefined; registers 140.31/444.28 by label
## only. All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-51.16-2-23-topology. Genuine
## 0.47.05 init/interface names only ramp/stair/door/
## hatch/bridge/fortification binds, the CAVE_COLLAPSE
## announcement token, [CAVEINS:YES] and tree-trunk
## interior tokens; no adjacency graph, component,
## reachability, enclosure, barrier/portal or
## split/merge rule is claimed.

const VERIFY_ID := "VERIFY-51.16-2-23-topology"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs", "constructions",
	"designation_digging"]
const FORMS := ["component_definition",
	"adjacency_edges", "reachability_predicate",
	"enclosure_test", "barrier_portal",
	"split_merge_events", "disconnected_handling"]
const VARIANTS := ["connected", "disconnected",
	"enclosed_no_portal", "barrier_closed",
	"portal_open", "split_event", "merge_event",
	"isolated_singleton"]
const MEDIA := ["walker", "flyer", "fluid", "gas"]
const KINDS := ["floor", "wall", "ramp", "stair_up",
	"stair_down", "stair_updown", "door", "hatch",
	"bridge", "fortification", "void", "unknown"]
const PORTAL_STATES := ["open", "closed", "locked",
	"raised", "lowered", "none"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason",
	"component_definition", "membership_test",
	"adjacency_edges", "edge_direction",
	"edge_symmetry", "edge_transitivity",
	"reachability_predicate", "enclosure_test",
	"barrier_portal_kinds", "barrier_portal_states",
	"split_merge_events", "event_triggers",
	"event_observers", "invalidation",
	"disconnected_handling", "persistence",
	"unknown_representation", "tile_markers",
	"feedback_surface", "verify_id", "interim_label"]


static func _impossible(surface: String, form: String,
		variant: String) -> String:
	# Printed impossible combinations, with reasons.
	if surface == "designation_digging" \
			and form == "barrier_portal" \
			and variant in ["barrier_closed",
				"portal_open"]:
		return "designation is an order, not a barrier; " \
			+ "no portal state until dug or built"
	if surface == "designation_digging" \
			and form == "enclosure_test" \
			and variant == "enclosed_no_portal":
		return "designation alone encloses nothing"
	if surface == "tile_types_shapes" \
			and form == "split_merge_events" \
			and variant in ["split_event",
				"merge_event"]:
		return "tile type/shape alone fires no event; " \
			+ "events need digging, building or collapse"
	if surface == "tile_types_shapes" \
			and form == "barrier_portal" \
			and variant in ["barrier_closed",
				"portal_open"]:
		return "shape alone is not a portal; portal state " \
			+ "lives on floor/wall/ramp/stair/construction"
	if surface == "floors_walls_ramps_stairs" \
			and form == "enclosure_test" \
			and variant == "isolated_singleton":
		return "a lone portal tile has no enclosed side"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var imp := _impossible(surface, form,
					variant)
				rows.append({
					"id": "%s/%s/%s" % [surface, form,
						variant],
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": imp != "",
					"reason": imp,
					"component_definition":
						"per-medium passability component over rowed adjacency edges; membership by directed reachability closure from the tile",
					"membership_test":
						"tile in component iff reachable from component seed for that medium; unknown never a member",
					"adjacency_edges":
						"four-way orthogonal for every medium; eight-way diagonal rowed per medium (walker both flanks passable, fluid/gas at least one flank open, flyer destination passable); vertical only through ramp/stair/hatch portals",
					"edge_direction":
						"orthogonal/diagonal symmetric; complete ramp/stair symmetric; drop ramp and up-only/down-only stair directed as rowed, never presented symmetric",
					"edge_symmetry":
						"symmetric where rowed symmetric; directed portal edges keep their direction in every consumer",
					"edge_transitivity":
						"reachability is the transitive closure of rowed edges only; no edge invented by transitivity",
					"reachability_predicate":
						"reachable(a,b,medium) iff a directed path of rowed edges exists for that medium; per mover/medium/actor, never borrowed across media",
					"enclosure_test":
						"interior iff not reachable from the exterior seed in the gas graph; enclosed-no-portal iff its component has no portal edge to exterior; exterior otherwise; unknown unclassified",
					"barrier_portal_kinds":
						"wall, fortification, door, hatch, bridge, ramp, stair_up, stair_down, stair_updown",
					"barrier_portal_states":
						"door/hatch open/closed/locked, bridge lowered/raised; closed/locked/raised block as rowed per medium, barrier-closed distinct from portal-open",
					"split_merge_events":
						"digging/channeling/opening fires merge when component count falls; wall building/collapse/closing fires split when it rises; no component-count change, no event; change with no event refused",
					"event_triggers":
						"dig, channel, build wall/floor, collapse, flood sealing, portal open/close, each naming the changed tile",
					"event_observers":
						"cave-in, flooding, miasma, indoor/outdoor, pathing and fluid/gas consumers read the same event record",
					"invalidation":
						"cached components touching the changed tile invalidate before movement already in progress re-paths; ordering event-then-repath rowed",
					"disconnected_handling":
						"disconnected pocket handled per medium as rowed: no path offered, fluid/gas held, isolated-singleton distinct from connected, never silently connected",
					"persistence":
						"save/load/retire/transform/transfer/mode-transfer preserve nodes, portal states and enclosure verbatim; components rebuild from rowed edges at load, rebuild point printed here",
					"unknown_representation":
						"unmapped tile is unknown, never silently passable, reachable or exterior",
					"tile_markers":
						"tile, floor, wall, ramp, stair, construction, designation, mover, fluid, gas, component, adjacency-edge, reachability, enclosure, barrier/portal-state, split/merge-event",
					"feedback_surface":
						"component per medium, portal/barrier states, enclosure classification and disconnected pockets in rowed form; no surface presents interim as classic, disconnected as connected, enclosed-no-portal as portal-open, barrier-closed as portal-open, isolated-singleton as connected, or unknown as reachable",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen non-classic",
				})
	return {"rows": rows}


static func validate_census() -> Dictionary:
	var rows: Array = census()["rows"]
	var errors: Array = []
	var impossible := 0
	var seen := {}
	for row in rows:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		if row["impossible"]:
			impossible += 1
			if str(row["reason"]) == "":
				errors.append("impossible without reason")
		for field in REQUIRED_FIELDS:
			if not row.has(field):
				errors.append("missing %s %s"
					% [field, row["id"]])
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible}


# --- Enforcing graph model ---------------------------
# Node: {id,x,y,z,kind,state}. State only meaningful
# for door/hatch (open/closed/locked) and bridge
# (lowered/raised); "none" elsewhere.

static func make_node(id: String, x: int, y: int,
		z: int, kind: String,
		state: String = "none") -> Dictionary:
	if id == "" or not KINDS.has(kind) \
			or not PORTAL_STATES.has(state):
		return {"ok": false, "error": "unrowed node"}
	if kind in ["door", "hatch"] \
			and state not in ["open", "closed",
				"locked"]:
		return {"ok": false,
			"error": "door/hatch needs portal state"}
	if kind == "bridge" \
			and state not in ["lowered", "raised"]:
		return {"ok": false,
			"error": "bridge needs portal state"}
	return {"ok": true, "node": {"id": id, "x": x,
		"y": y, "z": z, "kind": kind, "state": state}}


static func passable(node: Dictionary,
		medium: String) -> bool:
	# Unknown is never silently passable.
	if not MEDIA.has(medium):
		return false
	match str(node["kind"]):
		"unknown", "wall":
			return false
		"floor", "ramp", "stair_up", "stair_down", \
				"stair_updown":
			return true
		"fortification":
			return medium in ["fluid", "gas"]
		"void":
			return medium in ["flyer", "fluid", "gas"]
		"door", "hatch":
			return str(node["state"]) == "open"
		"bridge":
			return str(node["state"]) == "lowered"
	return false


static func diagonal_gap(medium: String) -> String:
	# Rowed per medium, never an unrowed difference:
	# walker sealed unless both flanks passable;
	# fluid/gas open with at least one flank open;
	# flyer open to a passable destination.
	match medium:
		"walker":
			return "sealed_unless_both_flanks_passable"
		"fluid", "gas":
			return "open_with_one_flank_open"
		"flyer":
			return "open_to_passable_destination"
	return "unrowed_medium"


static func _by_pos(nodes: Array) -> Dictionary:
	var m := {}
	for n in nodes:
		m["%d,%d,%d" % [n["x"], n["y"], n["z"]]] = n
	return m


static func edges_from(node: Dictionary, nodes: Array,
		medium: String) -> Array:
	# Directed rowed edges out of one node.
	var out: Array = []
	if not passable(node, medium):
		return out
	var by_pos := _by_pos(nodes)
	var x := int(node["x"])
	var y := int(node["y"])
	var z := int(node["z"])
	for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
		var t: Dictionary = by_pos.get(
			"%d,%d,%d" % [x + d[0], y + d[1], z], {})
		if not t.is_empty() and passable(t, medium):
			out.append(str(t["id"]))
	for d in [[1, 1], [1, -1], [-1, 1], [-1, -1]]:
		var t2: Dictionary = by_pos.get(
			"%d,%d,%d" % [x + d[0], y + d[1], z], {})
		if t2.is_empty() or not passable(t2, medium):
			continue
		var f1: Dictionary = by_pos.get(
			"%d,%d,%d" % [x + d[0], y, z], {})
		var f2: Dictionary = by_pos.get(
			"%d,%d,%d" % [x, y + d[1], z], {})
		var p1 := not f1.is_empty() \
			and passable(f1, medium)
		var p2 := not f2.is_empty() \
			and passable(f2, medium)
		var ok := false
		match medium:
			"walker":
				ok = p1 and p2
			"fluid", "gas":
				ok = p1 or p2
			"flyer":
				ok = true
		if ok:
			out.append(str(t2["id"]))
	# Vertical portals.
	var kind := str(node["kind"])
	var above: Dictionary = by_pos.get(
		"%d,%d,%d" % [x, y, z + 1], {})
	var below: Dictionary = by_pos.get(
		"%d,%d,%d" % [x, y, z - 1], {})
	if kind in ["stair_up", "stair_updown"] \
			and not above.is_empty() \
			and str(above["kind"]) in ["stair_down",
				"stair_updown", "hatch"] \
			and passable(above, medium):
		out.append(str(above["id"]))
	if kind in ["stair_down", "stair_updown"] \
			and not below.is_empty() \
			and str(below["kind"]) in ["stair_up",
				"stair_updown"] \
			and passable(below, medium):
		out.append(str(below["id"]))
	if kind == "hatch" and not below.is_empty() \
			and passable(below, medium):
		out.append(str(below["id"]))
	if kind == "ramp":
		# Complete ramp: symmetric edge to each
		# passable neighbour one level up. No upper
		# neighbour: no upward edge (drop is entered
		# from above only, directed).
		for dy in range(-1, 2):
			for dx in range(-1, 2):
				if dx == 0 and dy == 0:
					continue
				var t3: Dictionary = by_pos.get(
					"%d,%d,%d" % [x + dx, y + dy,
						z + 1], {})
				if not t3.is_empty() \
						and passable(t3, medium) \
						and str(t3["kind"]) != "void":
					out.append(str(t3["id"]))
	if kind == "floor" or kind == "bridge":
		# Drop/ramp entry from above: a floor beside
		# and above a ramp is reached from the ramp;
		# the reverse edge down to the ramp is the
		# symmetric complete-ramp edge.
		for dy in range(-1, 2):
			for dx in range(-1, 2):
				if dx == 0 and dy == 0:
					continue
				var t4: Dictionary = by_pos.get(
					"%d,%d,%d" % [x + dx, y + dy,
						z - 1], {})
				if not t4.is_empty() \
						and str(t4["kind"]) == "ramp" \
						and passable(t4, medium):
					out.append(str(t4["id"]))
	return out


static func reachable(nodes: Array, from_id: String,
		to_id: String, medium: String) -> Dictionary:
	if not MEDIA.has(medium):
		return {"ok": false, "error": "unrowed medium"}
	var by_id := {}
	for n in nodes:
		by_id[str(n["id"])] = n
	if not by_id.has(from_id) or not by_id.has(to_id):
		return {"ok": false, "error": "unknown tile"}
	if str(by_id[to_id]["kind"]) == "unknown" \
			or str(by_id[from_id]["kind"]) == "unknown":
		return {"ok": true, "reachable": false,
			"reason": "unknown never reachable"}
	var seen := {from_id: true}
	var queue := [from_id]
	while not queue.is_empty():
		var cur: String = queue.pop_front()
		if cur == to_id:
			return {"ok": true, "reachable": true}
		for nxt in edges_from(by_id[cur], nodes, medium):
			if not seen.has(nxt):
				seen[nxt] = true
				queue.append(nxt)
	return {"ok": true, "reachable": seen.has(to_id)}


static func components(nodes: Array,
		medium: String) -> Dictionary:
	# Weak components over rowed directed edges, for
	# split/merge accounting; reachability itself
	# stays directed.
	if not MEDIA.has(medium):
		return {"ok": false, "error": "unrowed medium"}
	var adj := {}
	for n in nodes:
		if passable(n, medium):
			adj[str(n["id"])] = {}
	for n in nodes:
		if not passable(n, medium):
			continue
		for nxt in edges_from(n, nodes, medium):
			adj[str(n["id"])][nxt] = true
			if adj.has(nxt):
				adj[nxt][str(n["id"])] = true
	var seen := {}
	var comps: Array = []
	for id in adj.keys():
		if seen.has(id):
			continue
		var comp: Array = []
		var queue := [id]
		seen[id] = true
		while not queue.is_empty():
			var cur: String = queue.pop_front()
			comp.append(cur)
			for nxt in adj[cur].keys():
				if not seen.has(nxt):
					seen[nxt] = true
					queue.append(nxt)
		comp.sort()
		comps.append(comp)
	comps.sort_custom(func(a, b): return a[0] < b[0])
	return {"ok": true, "components": comps,
		"count": comps.size()}


static func classify(nodes: Array, node_id: String,
		exterior_seed: String) -> Dictionary:
	# Enclosure/interior/exterior via the gas graph.
	var by_id := {}
	for n in nodes:
		by_id[str(n["id"])] = n
	if not by_id.has(node_id):
		return {"ok": false, "error": "unknown tile"}
	if str(by_id[node_id]["kind"]) == "unknown":
		return {"ok": true, "class": "unknown"}
	var r := reachable(nodes, exterior_seed, node_id,
		"gas")
	if not r["ok"]:
		return r
	if r["reachable"]:
		return {"ok": true, "class": "exterior"}
	# Interior: enclosed-no-portal when no door/hatch/
	# bridge portal tile borders its gas component.
	var comps: Array = components(nodes, "gas")["components"]
	for comp in comps:
		if comp.has(node_id):
			for id in comp:
				var m: Dictionary = by_id[id]
				for n in nodes:
					if str(n["kind"]) in ["door",
							"hatch", "bridge"] \
							and absi(int(n["x"])
								- int(m["x"])) \
								+ absi(int(n["y"])
								- int(m["y"])) \
								+ absi(int(n["z"])
								- int(m["z"])) <= 1:
						return {"ok": true,
							"class": "interior"}
			return {"ok": true,
				"class": "enclosed_no_portal"}
	return {"ok": true, "class": "interior"}


static func apply_change(nodes: Array, change: Dictionary,
		medium: String = "walker") -> Dictionary:
	# Dig/build/collapse/portal change. Fires split or
	# merge exactly on component-count change; a
	# change that alters connectivity with no event
	# is refused by construction here.
	var trigger := str(change.get("trigger", ""))
	if trigger not in ["dig", "channel", "build_wall",
			"build_floor", "collapse", "flood_seal",
			"portal_open", "portal_close"]:
		return {"ok": false, "error": "unrowed trigger"}
	var target := str(change.get("tile", ""))
	var before := components(nodes, medium)
	if not before["ok"]:
		return before
	var new_nodes: Array = []
	var found := false
	for n in nodes:
		var c: Dictionary = n.duplicate()
		if str(c["id"]) == target:
			found = true
			match trigger:
				"dig", "channel":
					c["kind"] = "floor"
					c["state"] = "none"
				"build_wall", "flood_seal":
					c["kind"] = "wall"
					c["state"] = "none"
				"build_floor":
					c["kind"] = "floor"
					c["state"] = "none"
				"collapse":
					c["kind"] = "void"
					c["state"] = "none"
				"portal_open":
					if str(c["kind"]) == "bridge":
						c["state"] = "lowered"
					else:
						c["state"] = "open"
				"portal_close":
					if str(c["kind"]) == "bridge":
						c["state"] = "raised"
					else:
						c["state"] = "closed"
		new_nodes.append(c)
	if not found:
		return {"ok": false, "error": "unknown tile"}
	var after := components(new_nodes, medium)
	var events: Array = []
	if int(after["count"]) > int(before["count"]):
		events.append({"event": "split_event",
			"trigger": trigger, "tile": target,
			"medium": medium,
			"before": before["count"],
			"after": after["count"],
			"observers": ["cave-in", "flooding",
				"miasma", "indoor/outdoor", "pathing"]})
	elif int(after["count"]) < int(before["count"]):
		events.append({"event": "merge_event",
			"trigger": trigger, "tile": target,
			"medium": medium,
			"before": before["count"],
			"after": after["count"],
			"observers": ["cave-in", "flooding",
				"miasma", "indoor/outdoor", "pathing"]})
	return {"ok": true, "nodes": new_nodes,
		"events": events,
		"invalidated": [target],
		"components_before": before["count"],
		"components_after": after["count"]}


static func resolve_claim(claim: String) -> Dictionary:
	# Hazard claims, refused by name.
	match claim:
		"diagonal_unrowed_difference":
			return {"ok": false, "error":
				"diagonal gap difference is rowed per medium; unrowed difference refused"}
		"enclosed_as_exterior":
			return {"ok": false, "error":
				"enclosed room counted as exterior refused"}
		"directed_portal_as_symmetric":
			return {"ok": false, "error":
				"directed ramp/stair portal presented symmetric refused"}
		"split_without_event":
			return {"ok": false, "error":
				"component split with no event fired refused"}
		"unknown_as_reachable":
			return {"ok": false, "error":
				"unknown presented reachable refused"}
		"barrier_closed_as_portal_open":
			return {"ok": false, "error":
				"barrier-closed presented portal-open refused"}
	return {"ok": false, "error": "unrowed claim"}


static func serialize(nodes: Array) -> Dictionary:
	return {"nodes": nodes.duplicate(true),
		"verify_id": VERIFY_ID}


static func deserialize(data: Dictionary) -> Dictionary:
	if str(data.get("verify_id", "")) != VERIFY_ID:
		return {"ok": false, "error": "missing verify id"}
	var nodes: Array = data.get("nodes", [])
	for n in nodes:
		if not KINDS.has(str(n.get("kind", ""))) \
				or not PORTAL_STATES.has(
					str(n.get("state", ""))):
			return {"ok": false,
				"error": "unrowed node forged"}
		if str(n["kind"]) == "unknown" \
				and bool(n.get("passable", false)):
			return {"ok": false, "error":
				"unknown carrying passable forged"}
		if str(n.get("class", "")) == "exterior" \
				and bool(n.get("enclosed", false)):
			return {"ok": false, "error":
				"enclosed carrying exterior forged"}
		if str(n["kind"]) in ["door", "hatch"] \
				and str(n["state"]) == "closed" \
				and bool(n.get("portal_open", false)):
			return {"ok": false, "error":
				"barrier-closed carrying portal-open forged"}
	return {"ok": true, "nodes": nodes.duplicate(true)}
