class_name LookPanelTopologyForms
extends RefCounted
## Prompt 15.29 sole owner: look-panel topology
## forms. Host Prompt 15.27 cited, none restated.
## Topology template Prompt 70.46 (a-N36) cited
## (component definition with membership test,
## adjacency edges directed/symmetric/transitive,
## reachability predicate per mover/medium/actor,
## enclosure/interior/exterior test, barrier/
## bridge/portal kinds and states, split/merge
## events with triggers, observers and
## invalidation, disconnected-state handling,
## persistence across save/load/retire/transform/
## transfer/mode-transfer, unknown/unmapped
## representation, VERIFY per row), never
## redefined; registers 140.31/444.28 by label
## only. Built before 70.46 lands, rows are
## interim and report PARTIAL naming 70.46.
## PARTIAL naming VERIFY-51.21-15-29-topology: no
## staged genuine 0.47.05 observation pins how
## tile contents form a containment graph, whether
## interior contents of a closed container or
## sealed building are listed, reachable or
## hidden, or how entries in a disconnected
## component behind a wall on the same tile column
## are presented, and no remembered classic
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## a tile stack is a containment graph whose nodes
## are floor, creature, held or worn item,
## container, building and interior content;
## containment edges run directed child to parent,
## listing adjacency is symmetric only across
## exterior co-location and open portals, and
## reachability is transitive only through open
## portals, never through a closed lid, closed
## door, sealed enclosure or wall; exterior
## contents and open-portal interiors form the
## connected component, a closed container's
## contents are interior behind a barrier, listed
## under their container and not reachable until
## opened, a sealed no-portal interior is listed
## only as its enclosure with contents unknown and
## never listed as open, and an entry behind a
## wall on the same tile column is a disconnected
## component listed separately and never presented
## as part of the connected stack; a lone exterior
## entry is an isolated singleton, distinct from
## connected; opening a lid or door merges the
## interior component, closing or sealing splits
## it, moving a container moves its whole
## component without splitting it, and transferring
## contents splits them from the old component and
## merges them into the new one; unknown contents
## stay unknown, never silently listed as known
## or hidden as absent; component, edges,
## reachability, enclosure, barrier state and
## split/merge outcome persist exactly as rowed
## across save, load, retire, transform, transfer
## and mode transfer. Connected, disconnected,
## enclosed-no-portal, portal-open, barrier-closed,
## split-event, merge-event and isolated-singleton
## stay distinct, never merged.
const SURFACES := ["look_mode",
	"tile_contents_listing",
	"unit_item_inspection"]
const FORMS := ["component_definition",
	"adjacency_edges", "reachability_predicate",
	"enclosure_test", "barrier_portal_states",
	"split_merge_events", "disconnected_handling"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
# Rowed crossings; every other crossing is
# impossible because it would collapse a
# distinction the census exists to keep
# (reachability is decided at inspection, not
# while defining the graph or listing it;
# disconnected handling is a listing/inspection
# presentation, not a graph definition; adjacency
# edges are defined in look mode and followed at
# inspection, the listing groups by component and
# invents no edge; component definition and
# split/merge events belong to the graph and its
# listing, inspection follows the result).
const ROWED := {
	"look_mode": ["component_definition",
		"adjacency_edges", "enclosure_test",
		"barrier_portal_states",
		"split_merge_events"],
	"tile_contents_listing": [
		"component_definition", "enclosure_test",
		"barrier_portal_states",
		"split_merge_events",
		"disconnected_handling"],
	"unit_item_inspection": ["adjacency_edges",
		"reachability_predicate", "enclosure_test",
		"barrier_portal_states",
		"disconnected_handling"],
}
const COMPONENT := {
	"look_mode": "component definition: nodes are floor, creature, held or worn item, container, building and interior content on the cursor tile; membership test is connection to the tile's exterior component through exterior co-location or open-portal containment edges only, every other node belonging to its own interior or disconnected component",
	"tile_contents_listing": "component definition for listing: entries group by the component the look-mode graph assigns them, exterior connected entries first, open-portal interiors nested under their container, barrier-closed interiors under their container marked interior, enclosed-no-portal shown as the enclosure only, disconnected entries in a separate disconnected group, isolated singletons alone; components are never interleaved",
	"unit_item_inspection": "no component-definition row, stated in words: inspection follows the component the graph already assigned and defines none; redefining membership at inspection would let an entry be connected for inspection while disconnected in the listing",
}
const ADJACENCY := {
	"look_mode": "adjacency edges: containment edges are directed child to parent (item to holder, content to container, container to floor or building); listing adjacency is symmetric across exterior co-location and across an open lid or door portal; adjacency is transitive only through open portals, never through a closed lid, closed door, sealed enclosure or wall, and containment alone never implies reachability",
	"tile_contents_listing": "no adjacency-edge row, stated in words: the listing groups and orders by component and enclosure and invents no edge; an edge invented at listing time could present an interior or disconnected entry as part of the connected stack",
	"unit_item_inspection": "adjacency edges at inspection: inspection follows directed containment from entry to parent and symmetric open-portal edges back down; a closed, sealed or walled edge is not traversable for inspection however short the containment chain, so transitivity stops at every barrier",
}
const REACHABILITY := {
	"look_mode": "no reachability-predicate row, stated in words: look mode defines the graph, reachability is decided when an entry is inspected; deciding it here would bake one actor's reach into the graph every observer shares",
	"tile_contents_listing": "no reachability-predicate row, stated in words: the listing classifies entries exterior, interior, enclosed or disconnected and grants no reach; listing an entry never makes it reachable",
	"unit_item_inspection": "reachability predicate per mover, medium and actor: the player panel reaches an entry only if it is exterior in the connected component or interior through a chain of open portals from that component; barrier-closed interiors, enclosed-no-portal contents, disconnected entries behind a wall and unknown contents are not reachable from the panel, and no mover or medium row grants reach through a barrier the panel cannot cross",
}
const ENCLOSURE := {
	"look_mode": "enclosure/interior/exterior test: an entry is exterior if no container or building encloses it on the tile, interior if a container or building encloses it, and its interior class is portal-open, barrier-closed or enclosed-no-portal by the state of its enclosure's portal; the test consults enclosure and portal state only, never contents value or visibility of the contents themselves",
	"tile_contents_listing": "enclosure test for listing: exterior entries list at top level, portal-open interiors list nested under their container as interior, barrier-closed interiors list under their container marked interior behind a barrier, enclosed-no-portal interiors do not list individually at all, only the enclosure lists with contents unknown; an interior entry never presents as exterior",
	"unit_item_inspection": "enclosure test for inspection: exterior and portal-open interior entries are inspectable, barrier-closed interiors are not inspectable until their portal opens (the container itself is), enclosed-no-portal contents are not inspectable and stay unknown; inspection never treats an interior as exterior because its enclosure was inspected",
}
const BARRIER := {
	"look_mode": "barrier/bridge/portal kinds and states: open lid and open door are open portals joining interior to exterior component; closed lid and closed door are closed portals, a barrier with a portal that can open; a sealed building or container with no portal is enclosed-no-portal; a wall on the tile column is a barrier with no portal for panel purposes; no bridge kind is rowed for a tile stack, stated in words",
	"tile_contents_listing": "barrier/portal states in the listing: portal-open interiors nest as reachable interior, barrier-closed interiors nest marked behind a closed lid or door, enclosed-no-portal shows the enclosure only with contents unknown, walled-off entries list in the disconnected group; barrier-closed is never presented as portal-open and enclosed-no-portal never as barrier-closed",
	"unit_item_inspection": "barrier/portal states at inspection: an open portal admits inspection of the interior, a closed lid or door refuses inspection of contents while admitting inspection of the container or building itself, no portal refuses contents entirely as unknown, a wall refuses the disconnected entry; opening the portal is the only rowed change of state",
}
const SPLIT_MERGE := {
	"look_mode": "split/merge events: opening a lid or door merges the interior component into the exterior component, closing or sealing splits it out, building a wall across the tile column splits the walled-off entries into a disconnected component and removing it merges them back, moving a container moves its whole component with no split, transferring contents splits them from the old component and merges them into the new one; each event names its trigger, observers are the panel listing and any open inspection, and a split invalidates any inspection of the split-off interior",
	"tile_contents_listing": "split/merge events in the listing: a merge re-nests the interior under its container as portal-open at the next refresh, a split re-marks it barrier-closed, enclosed or disconnected at the next refresh, never mid-listing; the listing never shows a component half-merged, and an event with no rowed trigger changes no grouping",
	"unit_item_inspection": "no split/merge-event row, stated in words: inspection is invalidated by a split and admitted by a merge, but fires neither; an inspection that split or merged components by looking would change the graph it claims only to read",
}
const DISCONNECTED := {
	"look_mode": "no disconnected-state-handling row, stated in words: look mode defines which component is disconnected, how disconnected entries are presented belongs to the listing and inspection surfaces",
	"tile_contents_listing": "disconnected-state handling in the listing: entries behind a wall on the same tile column list in a separate disconnected group after the connected stack, marked disconnected, never interleaved with connected entries and never omitted silently; an isolated singleton lists alone and is not labelled disconnected",
	"unit_item_inspection": "disconnected-state handling at inspection: a disconnected entry is not inspectable from the panel and inspection says so in words, naming the wall barrier; it is never inspected as if connected, and its unknown interior, if any, stays unknown",
}
const BOUNDARY_PERSISTENCE := {
	"look_mode": "component membership, adjacency edges, enclosure class and barrier/portal state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the rebuild point prints; a boundary never opens a portal, seals an enclosure or merges a disconnected component by itself",
	"tile_contents_listing": "component grouping, interior/exterior classification, disconnected grouping and unknown marking persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a reopened listing re-derives the same groups from the persisted graph, never from listing order accident",
	"unit_item_inspection": "reachability outcome and disconnected refusal persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary makes a barrier-closed, enclosed or disconnected entry inspectable",
}
const UNKNOWN := {
	"look_mode": "unknown or unmapped contents are an unknown node in no component, never silently listed as known, hidden as absent, or merged into the connected stack; an entry missing identity or enclosure state is unmapped and printed unknown where its existence is known",
	"tile_contents_listing": "unknown contents list as unknown under their enclosure or in the unknown group, never as exterior, interior-known or disconnected-known entries; enclosed-no-portal contents are unknown in count and kind, never a stated number invented by the listing",
	"unit_item_inspection": "unknown contents are never inspected and never presented as reachable; unmapped entries refuse inspection as unknown, distinct from barrier-closed refusal and from disconnected refusal",
}
const AUDIT := {
	"look_mode": "audit record: the look-mode graph builder computes components when the cursor arrives or contents change, before the listing it gates is built; the record that survives is component membership, containment edges, enclosure class, barrier state and the last split/merge event with its trigger, so a disputed connectivity claim can be audited rather than reconstructed from the listing alone",
	"tile_contents_listing": "audit record: the listing builder groups by the persisted graph at refresh, after the graph computation it depends on; the record that survives is each entry's component, classification and group, so a disputed grouping can be checked against the graph rather than the printed order",
	"unit_item_inspection": "audit record: the inspection reachability check runs when inspection is attempted, before any interior is shown; the record that survives is the reachability predicate outcome, the portal chain or barrier that decided it, and the actor, so a disputed inspection can be audited",
}
const HAZARDS := [
	{"hazard": "sealed container contents listed as open", "ruling": "repaired interim project-chosen non-classic: enclosed-no-portal interiors list only as their enclosure with contents unknown, never individually and never as open or reachable; VERIFY-51.21-15-29-topology"},
	{"hazard": "an entry behind a wall presented in the connected stack", "ruling": "repaired interim project-chosen non-classic: walled-off entries form a disconnected component listed separately after the connected stack, marked disconnected and not inspectable from the panel; VERIFY-51.21-15-29-topology"},
	{"hazard": "containment assumed transitive without a row", "ruling": "repaired interim project-chosen non-classic: containment edges are directed child to parent and reachability is transitive only through open portals, stopping at every closed lid, closed door, sealed enclosure and wall; VERIFY-51.21-15-29-topology"},
	{"hazard": "interior contents hidden or shown contrary to the enclosure test", "ruling": "repaired interim project-chosen non-classic: portal-open interiors list nested and inspectable, barrier-closed interiors list under their container marked interior and uninspectable until opened, enclosed-no-portal contents stay unknown; VERIFY-51.21-15-29-topology"},
]
# Classify one node by enclosure and barrier.
# Node fields: id, kind, parent (container,
# holder, building or floor id, "" if none),
# enclosure exterior/interior, portal
# open/closed/none, behind_wall, unknown.
static func classify_node(node: Dictionary) \
		-> Dictionary:
	var id := String(node.get("id", ""))
	if id.is_empty() or bool(node.get("unknown",
			false)):
		return {"id": id,
			"classification": "unknown",
			"listed": false, "listed_as_known": false,
			"reachable": false, "inspectable": false,
			"reason": "unknown or unmapped, never silently listed as known or hidden as absent"}
	if bool(node.get("behind_wall", false)):
		return {"id": id,
			"classification": "disconnected",
			"listed": true, "listed_as_known": true,
			"reachable": false, "inspectable": false,
			"reason": "behind a wall on the same tile column, disconnected component, listed separately, not inspectable from the panel"}
	if String(node.get("enclosure", "exterior")) \
			== "interior":
		match String(node.get("portal", "none")):
			"open":
				return {"id": id,
					"classification": "portal_open",
					"listed": true,
					"listed_as_known": true,
					"reachable": true,
					"inspectable": true,
					"reason": "interior through an open lid or door portal, nested under its container, reachable"}
			"closed":
				return {"id": id,
					"classification": "barrier_closed",
					"listed": true,
					"listed_as_known": true,
					"reachable": false,
					"inspectable": false,
					"reason": "interior behind a closed lid or door, listed under its container marked interior, not reachable until opened"}
			_:
				return {"id": id,
					"classification":
						"enclosed_no_portal",
					"listed": false,
					"listed_as_known": false,
					"reachable": false,
					"inspectable": false,
					"reason": "sealed interior with no portal, only the enclosure lists, contents unknown, never listed as open"}
	return {"id": id, "classification": "exterior",
		"listed": true, "listed_as_known": true,
		"reachable": true, "inspectable": true,
		"reason": "exterior on the tile, part of the connected component unless alone"}
# Build components and listing order. Exterior
# nodes connect by co-location; portal-open
# interiors connect to their parent; barrier-
# closed, enclosed, disconnected and unknown
# nodes never join the connected component.
static func build_components(nodes: Array) \
		-> Dictionary:
	var parent_of := {}
	var classes := {}
	for n in nodes:
		var id := String(n.get("id", ""))
		if id.is_empty():
			continue
		parent_of[id] = id
		classes[id] = classify_node(n)
	var find_root := func find_root(x: String) \
			-> String:
		var r := x
		while parent_of[r] != r:
			r = parent_of[r]
		return r
	var union := func(a: String, b: String) -> void:
		var ra: String = find_root.call(a)
		var rb: String = find_root.call(b)
		if ra != rb:
			parent_of[rb if ra < rb else ra] = \
				ra if ra < rb else rb
	var exterior: Array = []
	for n in nodes:
		var id := String(n.get("id", ""))
		if id.is_empty():
			continue
		var cls := String(classes[id][
			"classification"])
		if cls == "exterior":
			exterior.append(id)
		elif cls == "portal_open":
			var p := String(n.get("parent", ""))
			if parent_of.has(p):
				union.call(id, p)
	for i in range(1, exterior.size()):
		union.call(String(exterior[0]),
			String(exterior[i]))
	var by_root := {}
	for id in parent_of:
		var r: String = find_root.call(id)
		if not by_root.has(r):
			by_root[r] = []
		by_root[r].append(id)
	var components: Array = []
	var entries: Array = []
	for r in by_root:
		var members: Array = by_root[r]
		members.sort()
		var kind := "connected"
		if members.size() == 1:
			var only := String(classes[
				String(members[0])][
				"classification"])
			kind = "isolated_singleton" \
				if only == "exterior" else only
		components.append({"id": r,
			"members": members, "kind": kind})
	components.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		return String(a["members"][0]) \
			< String(b["members"][0]))
	var rank := {"exterior": 0, "portal_open": 1,
		"barrier_closed": 2,
		"enclosed_no_portal": 3, "disconnected": 4,
		"unknown": 5}
	var ordered: Array = []
	for n in nodes:
		var id := String(n.get("id", ""))
		if id.is_empty():
			continue
		var c: Dictionary = classes[id]
		var root: String = find_root.call(id)
		var comp_kind := ""
		for comp in components:
			if comp["id"] == root:
				comp_kind = String(comp["kind"])
		ordered.append({"id": id,
			"kind": String(n.get("kind", "")),
			"parent": String(n.get("parent", "")),
			"classification":
				String(c["classification"]),
			"component": root,
			"component_kind": comp_kind,
			"listed": bool(c["listed"]),
			"listed_as_known":
				bool(c["listed_as_known"]),
			"reachable": bool(c["reachable"]),
			"inspectable": bool(c["inspectable"]),
			"section_rank":
				int(rank[c["classification"]])})
	ordered.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		if int(a["section_rank"]) \
				!= int(b["section_rank"]):
			return int(a["section_rank"]) \
				< int(b["section_rank"])
		return String(a["id"]) < String(b["id"]))
	for e in ordered:
		if bool(e["listed"]):
			entries.append(e)
	return {"components": components,
		"entries": entries, "ordered": ordered,
		"component_count": components.size(),
		"transitive_through_barrier": false,
		"label_kind":
			"interim project-chosen non-classic"}
# Inspection reachability from the panel.
static func inspect_reachability(node: Dictionary,
		actor: String = "player_panel") -> Dictionary:
	var c := classify_node(node)
	return {"verdict": "reachable" \
			if bool(c["inspectable"]) else "refused",
		"classification": c["classification"],
		"inspectable": bool(c["inspectable"]),
		"actor": actor, "reason": c["reason"],
		"presented_as_connected":
			String(c["classification"]) == "exterior",
		"label_kind":
			"interim project-chosen non-classic"}
# Split/merge event outcomes.
static func topology_event(event: String) \
		-> Dictionary:
	match event:
		"open_lid", "open_door", "remove_wall":
			return {"verdict": "merge_event",
				"event": event, "split": false,
				"merge": true,
				"trigger": event,
				"observers": "panel listing and any open inspection",
				"invalidation": "none, interior joins the connected component at next refresh"}
		"close_lid", "close_door", "seal", "build_wall":
			return {"verdict": "split_event",
				"event": event, "split": true,
				"merge": false,
				"trigger": event,
				"observers": "panel listing and any open inspection",
				"invalidation": "inspection of the split-off interior is invalidated, listing re-marks it at next refresh"}
		"move_container":
			return {"verdict": "no_split",
				"event": event, "split": false,
				"merge": false,
				"trigger": event,
				"observers": "panel listing and any open inspection",
				"invalidation": "none, the whole component moves together"}
		"transfer_contents":
			return {"verdict": "split_and_merge",
				"event": event, "split": true,
				"merge": true,
				"trigger": event,
				"observers": "panel listing and any open inspection",
				"invalidation": "contents split from the old component and merge into the new one, inspection follows identity only if still reachable"}
	return {"verdict": "unrowed"}
# Topology across a boundary, preserved exactly.
static func topology_boundary(status: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not ["connected", "disconnected",
			"enclosed_no_portal", "portal_open",
			"barrier_closed", "split_event",
			"merge_event", "isolated_singleton",
			"unknown"].has(status):
		return {"verdict": "unrowed"}
	return {"verdict": "preserved", "status": status,
		"boundary": boundary,
		"portal_opened_by_boundary": false,
		"disconnected_merged_by_boundary": false,
		"enclosed_made_inspectable": false}
# Full 70.46 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed topology form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed topology forms of this surface into another form" % [form, surface],
		"component_definition_membership":
			COMPONENT[surface],
		"adjacency_edges_direction_transitivity":
			ADJACENCY[surface],
		"reachability_predicate_actor":
			REACHABILITY[surface],
		"enclosure_interior_exterior_test":
			ENCLOSURE[surface],
		"barrier_bridge_portal_kinds_states":
			BARRIER[surface],
		"split_merge_events_invalidation":
			SPLIT_MERGE[surface],
		"disconnected_state_handling":
			DISCONNECTED[surface],
		"boundary_persistence":
			BOUNDARY_PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "tile, stack entry, creature, held item, container, building, interior content and panel entry identity, component, adjacency-edge, reachability, enclosure, barrier/portal-state and split/merge-event markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under topology form %s across boundary %s exactly as rowed: each stack entry's containment component, interior or exterior classification, container and building portal states, and every disconnected entry; interim never presented as classic, disconnected never as connected, enclosed-no-portal never as portal-open, barrier-closed never as portal-open, isolated-singleton never as connected, unknown never as reachable; unrowed topology shows no invented component, edge or portal" % [surface, form, boundary],
		"verify": "VERIFY-51.21-15-29-topology",
		"interim_label": "interim project-chosen non-classic; Prompt 70.46 not yet landed"}
static func _node(id: String, kind: String,
		extra: Dictionary = {}) -> Dictionary:
	var n := {"id": id, "kind": kind}
	for k in extra:
		n[k] = extra[k]
	return n
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"component_definition_membership",
						"adjacency_edges_direction_transitivity",
						"reachability_predicate_actor",
						"enclosure_interior_exterior_test",
						"barrier_bridge_portal_kinds_states",
						"split_merge_events_invalidation",
						"disconnected_state_handling",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 45 or impossible != 18:
		e.append("census 45/18 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "enclosure_test")["verdict"] \
			!= "unrowed" \
			or resolve("look_mode", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "enclosure_test",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Connected: creature holding an item, open
	# container on the floor with contents inside,
	# all one component, interior reachable.
	var connected := build_components([
		_node("floor", "floor"),
		_node("u1", "creature", {"parent": "floor"}),
		_node("mug", "item", {"parent": "u1"}),
		_node("bin", "container",
			{"parent": "floor"}),
		_node("gem", "item", {"parent": "bin",
			"enclosure": "interior",
			"portal": "open"})])
	if connected["component_count"] != 1 \
			or connected["components"][0]["kind"] \
			!= "connected" \
			or connected["entries"].size() != 5:
		e.append("connected component")
	# Isolated singleton: lone exterior entry.
	var solo := build_components([
		_node("mug", "item")])
	if solo["component_count"] != 1 \
			or solo["components"][0]["kind"] \
			!= "isolated_singleton":
		e.append("isolated singleton")
	# Barrier-closed: closed bin contents listed
	# interior under the bin, not reachable, own
	# component, exterior entries listed first.
	var closed := build_components([
		_node("floor", "floor"),
		_node("bin", "container",
			{"parent": "floor"}),
		_node("gem", "item", {"parent": "bin",
			"enclosure": "interior",
			"portal": "closed"})])
	var gem_entry: Dictionary = {}
	for en in closed["entries"]:
		if en["id"] == "gem":
			gem_entry = en
	if closed["component_count"] != 2 \
			or gem_entry.get("classification") \
			!= "barrier_closed" \
			or gem_entry.get("reachable") \
			or gem_entry.get("inspectable") \
			or closed["entries"][-1]["id"] != "gem":
		e.append("barrier closed")
	if inspect_reachability(_node("gem", "item",
			{"parent": "bin",
			"enclosure": "interior",
			"portal": "closed"}))["verdict"] \
			!= "refused" \
			or inspect_reachability(_node("gem",
			"item", {"parent": "bin",
			"enclosure": "interior",
			"portal": "open"}))["verdict"] \
			!= "reachable":
		e.append("inspection reachability")
	# Enclosed-no-portal: sealed building contents
	# never listed as known, never reachable.
	var sealed := build_components([
		_node("floor", "floor"),
		_node("vault", "building",
			{"parent": "floor"}),
		_node("gold", "item", {"parent": "vault",
			"enclosure": "interior",
			"portal": "none"})])
	for en in sealed["entries"]:
		if en["id"] == "gold":
			e.append("sealed contents listed")
	if classify_node(_node("gold", "item",
			{"enclosure": "interior",
			"portal": "none"}))[
			"classification"] \
			!= "enclosed_no_portal":
		e.append("enclosed classification")
	# Disconnected: behind a wall, separate
	# component, listed last, never connected,
	# not inspectable.
	var walled := build_components([
		_node("floor", "floor"),
		_node("u1", "creature", {"parent": "floor"}),
		_node("corpse", "creature",
			{"behind_wall": true})])
	if walled["component_count"] != 2 \
			or walled["entries"][-1]["id"] \
			!= "corpse" \
			or walled["entries"][-1][
			"classification"] != "disconnected" \
			or walled["entries"][-1]["inspectable"]:
		e.append("disconnected")
	# Unknown: never listed as known or reachable.
	var unk := build_components([
		_node("floor", "floor"),
		_node("mystery", "item",
			{"unknown": true})])
	for en in unk["entries"]:
		if en["id"] == "mystery":
			e.append("unknown listed")
	if classify_node(_node("", "item"))[
			"classification"] != "unknown":
		e.append("unmapped unknown")
	# Split/merge events and their distinctness.
	if topology_event("open_lid")["verdict"] \
			!= "merge_event" \
			or topology_event("close_lid")[
			"verdict"] != "split_event" \
			or topology_event("seal")["verdict"] \
			!= "split_event" \
			or topology_event("build_wall")[
			"verdict"] != "split_event" \
			or topology_event("remove_wall")[
			"verdict"] != "merge_event" \
			or topology_event("move_container")[
			"split"] \
			or not topology_event(
			"transfer_contents")["split"] \
			or not topology_event(
			"transfer_contents")["merge"] \
			or topology_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("split merge events")
	# Boundaries preserve status exactly.
	for b in ["save_load", "retire", "transform",
			"transfer", "mode_transfer"]:
		var tb := topology_boundary("disconnected",
			b)
		if tb["status"] != "disconnected" \
				or tb["portal_opened_by_boundary"] \
				or tb[
				"disconnected_merged_by_boundary"] \
				or tb["enclosed_made_inspectable"]:
			e.append("boundary " + b)
	if topology_boundary("connected", "sideways")[
			"verdict"] != "unrowed" \
			or topology_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
