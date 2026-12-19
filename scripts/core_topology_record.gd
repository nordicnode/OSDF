extends RefCounted

## Prompt 1.15 sole owner: core topology record.
## Host Prompt 1.14 cited, restated none. Template owner
## Prompt 70.46 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.46 and
## VERIFY-51.15-1-15-topology. Registers 140.31/444.28
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names no component, adjacency,
## reachability, enclosure, barrier, portal or
## connectivity-change rule (adjacent occurs only for
## texture filtering in init.txt), so no classic topology
## rule is claimed; every ruling below is interim,
## project-chosen and non-classic.
## Hazards repaired, labelled interim: one owner computes
## components so two systems never disagree on the same
## graph, reachability is never assumed symmetric or
## transitive without a row, interior is never counted
## as exterior or the reverse, and a disconnected or
## unknown node is never silently reconnected on load,
## transform or transfer.
## No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-51.15-1-15-topology"
const TEMPLATE_OWNER := "70.46"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["component_definition_membership",
	"adjacency_edges", "reachability_predicate",
	"enclosure_test", "barrier_portal_states",
	"split_merge_events", "disconnected_handling"]
const VARIANTS := ["connected", "disconnected",
	"enclosed_no_portal", "barrier_closed", "portal_open",
	"split_event", "merge_event", "isolated_singleton"]
const RELATION_KINDS := ["spatial", "containment",
	"reference", "dependency"]
const BARRIER_STATES := ["open", "barrier_closed",
	"portal_open", "enclosed_no_portal"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/split_merge_events":
		"save/load itself fires no split or merge; it persists components, edges and barrier states verbatim or invalidates them at the printed point, and any split or merge happened at its own site before saving",
	"mode_transitions/component_definition_membership":
		"a mode transition itself defines no new component; the rowed component carries across or membership invalidates there, never a fresh component by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"topology_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"component_definition": "component definition with membership test named on " + surface + ", or no component in words",
					"adjacency_edges": "adjacency edges per spatial/containment/reference/dependency relation with direction, symmetry and transitivity named per kind, or no adjacency edge in words; kinds never borrow one another's predicate",
					"reachability_predicate": "reachability predicate per mover/medium/actor named, or no reachability predicate in words; never assumed symmetric or transitive without a row",
					"enclosure_test": "enclosure/interior/exterior test with enclosing barriers and reopening portals named, or no enclosure test in words",
					"barrier_portal_states": "barrier/bridge/portal kinds and states named, or no barrier/portal state in words; barrier-closed distinct from portal-open and from enclosed-no-portal",
					"split_merge_events": "split/merge events with triggers, observers and invalidation named, or no split/merge event in words; split-event distinct from merge-event",
					"disconnected_handling": "disconnected-state handling named, or no disconnected-state handling in words; disconnected and isolated-singleton distinct from connected, unknown never silently connected",
					"crossing_persistence": "components, edges, barrier states and disconnected states after save/load/retire/transform/transfer/mode-transfer stated per row: persist, rebuilt or re-derived, or the invalidation point printed",
					"unknown_unmapped": "unknown or unmapped node representation explicit, never silently connected or reachable, distinct from disconnected",
					"distinction": "connected/disconnected, enclosed-no-portal/portal-open, barrier-closed/portal-open, split-event/merge-event and isolated-singleton/connected never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _nodes := {} # node_id -> node record
var _graphs := {} # graph_id -> graph record
var _enclosures := {} # enclosure_id -> enclosure record
var _events: Array = [] # split/merge event records


# Register a node. Unknown/unmapped nodes are explicit
# and never silently connected or reachable.
func register_node(node_id: String, surface: String,
		known: bool) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if node_id == "" or _nodes.has(node_id):
		return {"ok": false,
			"reason": "duplicate or blank node id"}
	_nodes[node_id] = {
		"node_id": node_id, "surface": surface,
		"status": "known" if known else "unknown",
	}
	return {"ok": true, "node_id": node_id}


# Define one graph: relation kinds each rowed directed/
# symmetric/transitive in words, reachability predicate
# per mover/medium/actor, observers, crossing points.
func define_graph(graph_id: String, surface: String,
		relations: Dictionary, mover: String,
		observers: Array, persists_across: Array) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if graph_id == "" or _graphs.has(graph_id):
		return {"ok": false,
			"reason": "duplicate or blank graph id"}
	if relations.is_empty():
		return {"ok": false,
			"reason": "adjacency relation kinds required"}
	for kind in relations:
		if not RELATION_KINDS.has(String(kind)):
			return {"ok": false,
				"reason": "unrowed relation kind"}
		var rel: Dictionary = relations[kind]
		for field in ["directed", "symmetric", "transitive"]:
			if not rel.has(field):
				return {"ok": false, "reason":
					"direction/symmetry/transitivity rowed per kind"}
		if bool(rel["directed"]) and bool(rel["symmetric"]):
			return {"ok": false, "reason":
				"directed and symmetric never both rowed"}
	if mover == "":
		return {"ok": false, "reason":
			"reachability mover/medium/actor required"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "split/merge observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_graphs[graph_id] = {
		"graph_id": graph_id, "surface": surface,
		"relations": relations.duplicate(true),
		"mover": mover, "observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
		"edges": [], # {from,to,kind,barrier_state}
	}
	return {"ok": true, "graph_id": graph_id}


func _component_map(graph: Dictionary) -> Dictionary:
	# Weak component membership: rowed edges join a
	# component regardless of direction; direction is a
	# reachability property, never a membership accident.
	var parent := {}
	for node_id in _nodes:
		if String(_nodes[node_id]["status"]) == "known":
			parent[node_id] = node_id
	var find_root := func find_root(x: String) -> String:
		var root := x
		while String(parent[root]) != root:
			root = String(parent[root])
		return root
	for edge in graph["edges"]:
		var a := String(edge["from"])
		var b := String(edge["to"])
		if parent.has(a) and parent.has(b):
			parent[find_root.call(a)] = find_root.call(b)
	var comps := {}
	for node_id in parent:
		comps[node_id] = find_root.call(node_id)
	return comps


func _component_count(graph: Dictionary) -> int:
	var seen := {}
	var comps := _component_map(graph)
	for node_id in comps:
		seen[comps[node_id]] = true
	return seen.size()


# Add a rowed adjacency edge. A merge event fires, to
# the named observers, exactly when component count
# falls; adding inside one component fires nothing.
func add_edge(graph_id: String, from_id: String,
		to_id: String, kind: String,
		barrier_state: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty():
		return {"ok": false, "reason": "unrowed graph"}
	if not graph["relations"].has(kind):
		return {"ok": false,
			"reason": "unrowed adjacency relation kind"}
	if not BARRIER_STATES.has(barrier_state):
		return {"ok": false,
			"reason": "barrier/portal state required"}
	for node_id in [from_id, to_id]:
		if not _nodes.has(node_id):
			return {"ok": false, "reason": "unrowed node"}
		if String(_nodes[node_id]["status"]) != "known":
			return {"ok": false, "reason":
				"unknown node never silently connected"}
	var before := _component_count(graph)
	graph["edges"].append({"from": from_id, "to": to_id,
		"kind": kind, "barrier_state": barrier_state})
	var after := _component_count(graph)
	if after < before:
		_events.append({"event": "merge_event",
			"graph_id": graph_id, "trigger": "edge_added",
			"observers": graph["observers"].duplicate(),
			"components_before": before,
			"components_after": after})
	return {"ok": true, "components": after,
		"merged": after < before}


# Remove an edge. A split event fires exactly when
# component count rises.
func remove_edge(graph_id: String, from_id: String,
		to_id: String, kind: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty():
		return {"ok": false, "reason": "unrowed graph"}
	var before := _component_count(graph)
	var kept: Array = []
	var removed := false
	for edge in graph["edges"]:
		if not removed and String(edge["from"]) == from_id \
				and String(edge["to"]) == to_id \
				and String(edge["kind"]) == kind:
			removed = true
		else:
			kept.append(edge)
	if not removed:
		return {"ok": false, "reason": "no such rowed edge"}
	graph["edges"] = kept
	var after := _component_count(graph)
	if after > before:
		_events.append({"event": "split_event",
			"graph_id": graph_id, "trigger": "edge_removed",
			"observers": graph["observers"].duplicate(),
			"components_before": before,
			"components_after": after})
	return {"ok": true, "components": after,
		"split": after > before}


# Component membership test. Unknown nodes belong to no
# component; an isolated known node is its own singleton,
# distinct from connected.
func component_of(graph_id: String,
		node_id: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty() or not _nodes.has(node_id):
		return {"ok": false, "reason": "unrowed graph or node"}
	if String(_nodes[node_id]["status"]) != "known":
		return {"ok": true, "state": "unknown",
			"component": ""}
	var comps := _component_map(graph)
	var members: Array = []
	for other in comps:
		if String(comps[other]) == String(comps[node_id]):
			members.append(other)
	members.sort()
	return {"ok": true,
		"state": "isolated_singleton" if members.size() == 1
			else "connected",
		"component": String(comps[node_id]),
		"members": members}


# Reachability predicate for the graph's rowed mover:
# directed kinds traverse forward only, symmetric kinds
# both ways, transitive kinds close over paths while
# non-transitive kinds reach direct neighbours only.
# Barrier-closed and enclosed-no-portal edges block;
# portal-open and open edges pass. Unknown never reaches
# and is never reached.
func reachable(graph_id: String, from_id: String,
		to_id: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty():
		return {"ok": false, "reason": "unrowed graph"}
	for node_id in [from_id, to_id]:
		if not _nodes.has(node_id):
			return {"ok": false, "reason": "unrowed node"}
		if String(_nodes[node_id]["status"]) != "known":
			return {"ok": true, "reachable": false,
				"state": "unknown"}
	if from_id == to_id:
		return {"ok": true, "reachable": true,
			"state": "same_node"}
	var frontier := [from_id]
	var seen := {from_id: true}
	var depth := {from_id: 0}
	while not frontier.is_empty():
		var current: String = frontier.pop_front()
		for edge in graph["edges"]:
			var state := String(edge["barrier_state"])
			if state == "barrier_closed" \
					or state == "enclosed_no_portal":
				continue
			var rel: Dictionary = \
				graph["relations"][String(edge["kind"])]
			var nxt := ""
			if String(edge["from"]) == current:
				nxt = String(edge["to"])
			elif String(edge["to"]) == current \
					and bool(rel["symmetric"]):
				nxt = String(edge["from"])
			if nxt == "" or seen.has(nxt):
				continue
			if not bool(rel["transitive"]) \
					and int(depth[current]) >= 1:
				continue
			if nxt == to_id:
				return {"ok": true, "reachable": true,
					"state": "connected"}
			seen[nxt] = true
			depth[nxt] = int(depth[current]) + 1
			frontier.append(nxt)
	return {"ok": true, "reachable": false,
		"state": "disconnected"}


# Change a barrier/portal state on a rowed edge.
func set_barrier_state(graph_id: String, from_id: String,
		to_id: String, kind: String,
		barrier_state: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty() \
			or not BARRIER_STATES.has(barrier_state):
		return {"ok": false,
			"reason": "unrowed graph or barrier state"}
	for edge in graph["edges"]:
		if String(edge["from"]) == from_id \
				and String(edge["to"]) == to_id \
				and String(edge["kind"]) == kind:
			edge["barrier_state"] = barrier_state
			return {"ok": true, "barrier_state": barrier_state}
	return {"ok": false, "reason": "no such rowed edge"}


# Enclosure: interior set plus barrier/portal state.
# Enclosed-no-portal, barrier-closed and portal-open
# are three distinct states, never merged.
func define_enclosure(enclosure_id: String,
		interior: Array, barrier_state: String) -> Dictionary:
	if enclosure_id == "" or _enclosures.has(enclosure_id):
		return {"ok": false,
			"reason": "duplicate or blank enclosure id"}
	if not BARRIER_STATES.has(barrier_state):
		return {"ok": false,
			"reason": "barrier/portal state required"}
	for node_id in interior:
		if not _nodes.has(String(node_id)):
			return {"ok": false, "reason": "unrowed node"}
	_enclosures[enclosure_id] = {
		"enclosure_id": enclosure_id,
		"interior": interior.duplicate(),
		"barrier_state": barrier_state,
	}
	return {"ok": true, "enclosure_id": enclosure_id}


func classify_enclosure(enclosure_id: String,
		node_id: String) -> Dictionary:
	var enc: Dictionary = _enclosures.get(enclosure_id, {})
	if enc.is_empty() or not _nodes.has(node_id):
		return {"ok": false,
			"reason": "unrowed enclosure or node"}
	if String(_nodes[node_id]["status"]) != "known":
		return {"ok": true, "classification": "unknown",
			"barrier_state": String(enc["barrier_state"])}
	return {"ok": true,
		"classification": "interior"
			if enc["interior"].has(node_id) else "exterior",
		"barrier_state": String(enc["barrier_state"])}


func events() -> Array:
	return _events.duplicate(true)


# Crossing a persistence point: rowed points keep edges
# verbatim; unrowed points disconnect explicitly and
# print the invalidation point, never silently reconnect.
func cross_point(graph_id: String,
		point: String) -> Dictionary:
	var graph: Dictionary = _graphs.get(graph_id, {})
	if graph.is_empty() \
			or not PERSISTENCE_POINTS.has(point):
		return {"ok": false,
			"reason": "unrowed graph or persistence point"}
	if graph["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"components": _component_count(graph)}
	graph["edges"] = []
	return {"ok": true, "persisted": false,
		"invalidation_point": point,
		"state": "disconnected"}


func serialize() -> Dictionary:
	return {
		"nodes": _nodes.duplicate(true),
		"graphs": _graphs.duplicate(true),
		"enclosures": _enclosures.duplicate(true),
		"events": _events.duplicate(true),
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


# Load verbatim; forged records refused: unknown node
# carrying edges, unrowed relation/barrier state,
# truncated node/graph sets, directed-and-symmetric.
func deserialize(data: Dictionary) -> Dictionary:
	for field in ["nodes", "graphs", "enclosures", "events"]:
		if not data.has(field):
			return {"ok": false,
				"reason": "truncated topology record"}
	var nodes: Dictionary = data["nodes"]
	var graphs: Dictionary = data["graphs"]
	for graph_id in graphs:
		var graph: Dictionary = graphs[graph_id]
		for kind in graph.get("relations", {}):
			if not RELATION_KINDS.has(String(kind)):
				return {"ok": false,
					"reason": "unrowed relation kind on load"}
			var rel: Dictionary = graph["relations"][kind]
			if bool(rel.get("directed", false)) \
					and bool(rel.get("symmetric", false)):
				return {"ok": false, "reason":
					"directed and symmetric forged on load"}
		for edge in graph.get("edges", []):
			if not BARRIER_STATES.has(
					String(edge.get("barrier_state", ""))):
				return {"ok": false,
					"reason": "barrier state dropped on load"}
			for node_id in [String(edge.get("from", "")),
					String(edge.get("to", ""))]:
				if not nodes.has(node_id):
					return {"ok": false, "reason":
						"edge to truncated node set on load"}
				if String(nodes[node_id].get("status", "")) \
						!= "known":
					return {"ok": false, "reason":
						"unknown node reconnected on load"}
	_nodes = nodes.duplicate(true)
	_graphs = graphs.duplicate(true)
	_enclosures = Dictionary(data["enclosures"]).duplicate(true)
	_events = Array(data["events"]).duplicate(true)
	return {"ok": true}
