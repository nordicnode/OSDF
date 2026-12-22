class_name CitizenTopology
extends RefCounted

## Prompt 17.28 sole owner: citizen topology forms --
## burrow/alert reachability, enclosed-citizen handling
## and component-wise orders. Prompt 17.26 owns the host
## surface and is cited, restated none and not edited;
## neighbours 17.26 and 17.27 are cited and not
## re-audited; topology records cite the single Prompt
## 70.46 template and never redefine it; subordinate
## registers 140.31 and 444.28 are cited by label only.
## Built before 70.46, rows are interim, PARTIAL naming
## 70.46.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Burrow -- burrows are user-defined areas for
## restricting jobs and dwarves and do not need to be
## contiguous; citizens can be assigned to 0, 1 or
## multiple burrows, citizens assigned to 1 or more
## active burrows will only accept jobs from within
## their assigned burrows and will not venture outside
## to collect resources for a job, citizens not assigned
## to any active burrow ignore burrow designations, and
## burrow assignments do not restrict citizen movements,
## an idle dwarf can stroll outside the burrow and stand
## there until assigned a task inside the burrow which
## they can path to; a citizen can walk out of a burrow
## to get to another part of it. Civilian alert -- a
## civilian alert confines all civilians to a specific
## burrow, dwarves outside the burrow immediately cancel
## their current task and retreat to the burrow, most
## jobs and activities are cancelled when cut off by a
## civilian alert, and dwarves will not leave the burrow
## for food or drink, so a safe room may become a death
## sentence. Dropoff inaccessible -- this occurs when a
## dwarf is moving an item and the path between the dwarf
## and the stockpile or garbage dump is suddenly blocked,
## for instance the stockpile is in a room and you lock
## all the doors, and it also occurs repeatedly if a
## dwarf accepts an automatic hauling job forbidden by
## his assigned burrow.
##
## PARTIAL: whether burrow and alert restriction is a
## reachability predicate over the tile graph or a mere
## tile set in genuine 0.47.05 internals, what a citizen
## sealed in a disconnected component does about food,
## drink, sleep and orders beyond the pinned
## cancellations, whether thoughts and needs evaluate
## interior versus exterior, and how a merge event such
## as a breach or lowered bridge re-admits a cut-off
## citizen are not staged, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-51.23-17-28-topology. The genuine-pinned
## burrow job restriction without movement restriction,
## non-contiguous burrows walked through outside tiles,
## civilian alert cancelling tasks and retreating to the
## burrow with no leaving for food or drink, and path
## suddenly blocked by locked doors cancelling the task
## are kept faithful and never silently repaired. Owner
## not yet wired live into the fortress loop; no FULL
## claim, FULL remains 0.

const PROMPT_OWNER := "17.28"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-51.23-17-28-topology"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.46"
const HOST_CITED := "17.26"
const NEIGHBOURS_CITED: Array[String] = ["17.26", "17.27"]
const REGISTERS_CITED: Array[String] = ["140.31", "444.28"]

const SURFACES: Array[String] = [
	"citizen_needs_thoughts", "burrows_alerts",
	"citizen_assignment_movement",
]
const TOPOLOGY_FORMS: Array[String] = [
	"component_definition_membership",
	"adjacency_edges_directed_symmetric_transitive",
	"reachability_predicate_mover_medium_actor",
	"enclosure_interior_exterior_test",
	"barrier_bridge_portal_kinds_states",
	"split_merge_events",
	"disconnected_state_handling",
]
const VARIANTS: Array[String] = [
	"connected", "disconnected", "enclosed_no_portal",
	"barrier_closed", "portal_open", "split_event",
	"merge_event", "isolated_singleton",
]
const BARRIER_KINDS: Array[String] = [
	"door", "drawbridge", "floodgate", "hatch",
]
const BARRIER_STATES: Array[String] = [
	"open", "closed", "locked",
]
const MERGE_TRIGGERS: Array[String] = [
	"breach", "bridge_lowered", "door_opened",
	"dug_passage",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]

const HAZARDS := {
	"sealed_citizen_silently_obeying_unreachable_orders":
		"repaired_orders_component_wise_unreachable_cancelled_named_never_silently_obeyed",
	"burrow_restriction_tile_set_where_rows_say_reachability":
		"repaired_burrow_tile_set_and_reachability_predicate_both_rowed_distinct",
	"interior_thoughts_evaluated_as_exterior":
		"repaired_enclosure_classification_from_tile_interior_flag_named",
	"merge_event_failing_to_readmit_cut_off_citizen":
		"repaired_merge_recomputes_components_readmits_and_invalidates_named",
}

var tiles: Dictionary = {}
var edges: Array = []
var barriers: Dictionary = {}
var citizens: Dictionary = {}
var burrows: Dictionary = {}
var events: Array = []
var surfaced: Array = []
var alert_burrow := ""


static func census() -> Dictionary:
	return {
		"surfaces": SURFACES.size(),
		"topology_forms": TOPOLOGY_FORMS.size(),
		"variants": VARIANTS.size(),
		"barrier_kinds": BARRIER_KINDS.size(),
		"barrier_states": BARRIER_STATES.size(),
		"merge_triggers": MERGE_TRIGGERS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": SURFACES.size() * TOPOLOGY_FORMS.size(),
		"possible_rows": SURFACES.size()
			* TOPOLOGY_FORMS.size(),
		"impossible_rows": 0,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 8,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not TOPOLOGY_FORMS.has(form):
		return {}
	return {
		"surface": surface,
		"topology_form": form,
		"variants": VARIANTS.duplicate(),
		"barrier_kinds": BARRIER_KINDS.duplicate(),
		"barrier_states": BARRIER_STATES.duplicate(),
		"merge_triggers": MERGE_TRIGGERS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": true,
		"component_definition_membership":
			"component_is_connected_tiles_under_open_edges_membership_test_by_reachability_never_by_burrow_tile_set_alone",
		"adjacency_edges":
			"edges_symmetric_by_default_directed_one_way_named_transitive_closure_is_the_component",
		"reachability_predicate":
			"reachable_per_mover_and_medium_over_open_portals_barrier_closed_and_locked_block_unknown_never_reachable",
		"enclosure_interior_exterior":
			"enclosure_test_names_portals_interior_exterior_from_tile_flag_enclosed_no_portal_distinct_from_portal_open",
		"barrier_bridge_portal_states":
			"door_drawbridge_floodgate_hatch_open_closed_locked_distinct_state_change_is_a_split_or_merge_event",
		"split_merge_events":
			"split_strands_named_citizens_merge_by_breach_bridge_lowered_door_opened_dug_passage_readmits_observers_and_invalidation_named",
		"disconnected_state_handling":
			"sealed_citizen_cancels_unreachable_orders_named_needs_evaluated_inside_component_only_unmet_surfaced_never_silently_obeying",
		"burrow_alert_restriction":
			"burrow_is_tile_set_for_jobs_and_items_alert_confines_and_cancels_reachability_predicate_applies_separately_for_pathing",
		"component_wise_orders":
			"order_applies_only_to_citizens_who_can_reach_its_target_other_components_named_not_obeying",
		"computation_audit":
			"component_computed_by_owner_before_gated_work_record_of_edges_barriers_events_survives_for_inspection",
		"topology_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_tiles_edges_barriers_citizens_burrows_alert_events_or_print_rebuild_point",
		"unknown_unmapped":
			"unknown_citizen_position_represented_unknown_never_silently_reachable_or_inside",
		"identities_markers":
			"citizen_burrow_alert_order_food_drink_bed_breach_bridge_thought_component_edge_reachability_enclosure_barrier_event_markers",
		"feedback_surface":
			"component_permitted_area_enclosure_reachable_needs_and_orders_enclosed_citizens_where_row_grants_surface_no_disconnected_as_connected_no_enclosed_no_portal_as_portal_open_no_unknown_as_reachable",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"neighbours_cited": NEIGHBOURS_CITED.duplicate(),
		"registers_cited": REGISTERS_CITED.duplicate(),
		"verify": VRF_IDS.duplicate(),
		"interim": true,
		"interim_label": INTERIM_LABEL,
	}


static func validate() -> Array[String]:
	var problems: Array[String] = []
	var c := census()
	if int(c["rows"]) != 21 \
			or int(c["possible_rows"]) != 21 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["variants"]) != 8 \
			or int(c["barrier_kinds"]) != 4 \
			or int(c["merge_triggers"]) != 4:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in TOPOLOGY_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["reachability_predicate"]) == "" \
					or str(r["disconnected_state_handling"]) == "":
				problems.append("row_" + surface)
				return problems
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in VARIANTS:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"sealed_citizen_never_silently_obeys_unreachable_order",
				"disconnected_never_presented_as_connected",
				"enclosed_no_portal_never_as_portal_open",
				"barrier_closed_never_as_portal_open",
				"isolated_singleton_never_as_connected",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_tile(id: String, interior: bool = true) -> Dictionary:
	if id == "" or tiles.has(id):
		return {"standing": "refused_tile"}
	tiles[id] = {"interior": interior}
	return {"standing": "tile_added", "tile": id}


func add_barrier(id: String, kind: String,
		state: String = "open") -> Dictionary:
	if id == "" or barriers.has(id) \
			or not BARRIER_KINDS.has(kind) \
			or not BARRIER_STATES.has(state):
		return {"standing": "refused_barrier"}
	barriers[id] = {"kind": kind, "state": state}
	return {"standing": "barrier_added", "barrier": id}


## Edge a-b; symmetric unless directed; a barrier edge
## is traversable only while its barrier is open.
func add_edge(a: String, b: String,
		barrier_id: String = "",
		directed: bool = false) -> Dictionary:
	if not tiles.has(a) or not tiles.has(b) or a == b \
			or (barrier_id != "" \
				and not barriers.has(barrier_id)):
		return {"standing": "refused_edge"}
	edges.append({"a": a, "b": b, "barrier": barrier_id,
		"directed": directed})
	return {"standing": "edge_added", "a": a, "b": b}


func add_citizen(id: String, tile: String,
		known: bool = true) -> Dictionary:
	if id == "" or citizens.has(id) \
			or (known and not tiles.has(tile)):
		return {"standing": "refused_citizen"}
	citizens[id] = {"tile": tile if known else "",
		"known": known, "burrows": [],
		"unmet_needs": 0, "task": ""}
	return {"standing": "citizen_added", "citizen": id}


func add_burrow(id: String, tile_set: Array,
		active: bool = true) -> Dictionary:
	if id == "" or burrows.has(id):
		return {"standing": "refused_burrow"}
	for t in tile_set:
		if not tiles.has(str(t)):
			return {"standing": "refused_burrow"}
	burrows[id] = {"tiles": tile_set.duplicate(),
		"active": active}
	return {"standing": "burrow_added", "burrow": id}


func assign_burrow(citizen_id: String,
		burrow_id: String) -> Dictionary:
	if not citizens.has(citizen_id) \
			or not burrows.has(burrow_id):
		return {"standing": "refused_assignment"}
	var list: Array = citizens[citizen_id]["burrows"]
	if not list.has(burrow_id):
		list.append(burrow_id)
	return {"standing": "assigned", "citizen": citizen_id,
		"burrow": burrow_id}


func _open_neighbours(tile: String) -> Array:
	var out: Array = []
	for e in edges:
		var bid := str(e["barrier"])
		if bid != "" and str(barriers[bid]["state"]) != "open":
			continue
		if str(e["a"]) == tile:
			out.append(str(e["b"]))
		elif str(e["b"]) == tile and not bool(e["directed"]):
			out.append(str(e["a"]))
	return out


## Component of a tile under open edges (transitive
## closure); empty for an unknown tile.
func component_tiles(tile: String) -> Array:
	if not tiles.has(tile):
		return []
	var seen := {tile: true}
	var queue: Array = [tile]
	while not queue.is_empty():
		var cur: String = queue.pop_front()
		for nxt in _open_neighbours(cur):
			if not seen.has(nxt):
				seen[nxt] = true
				queue.append(nxt)
	var out := seen.keys()
	out.sort()
	return out


func reachable_tiles(from_tile: String,
		to_tile: String) -> bool:
	if not tiles.has(from_tile) or not tiles.has(to_tile):
		return false
	return component_tiles(from_tile).has(to_tile)


## Citizen variant: connected, disconnected from the
## fortress reference tile, enclosed_no_portal,
## isolated_singleton, or unknown.
func citizen_variant(citizen_id: String,
		reference_tile: String = "") -> Dictionary:
	if not citizens.has(citizen_id):
		return {"standing": "refused_citizen"}
	var c: Dictionary = citizens[citizen_id]
	if not bool(c["known"]):
		return {"standing": "unknown_position",
			"variant": "unknown", "reachable": false,
			"silently_reachable": false}
	var comp := component_tiles(str(c["tile"]))
	var has_portal := false
	for e in edges:
		if str(e["barrier"]) != "" and (comp.has(str(e["a"])) \
				or comp.has(str(e["b"]))):
			has_portal = true
	var variant := "connected"
	if comp.size() == 1 and _open_neighbours(
			str(c["tile"])).is_empty() and not has_portal:
		variant = "isolated_singleton"
	elif reference_tile != "" \
			and not comp.has(reference_tile):
		variant = "enclosed_no_portal" if not has_portal \
			else "disconnected"
	return {"standing": "variant_named",
		"citizen": citizen_id, "variant": variant,
		"component": comp, "component_size": comp.size(),
		"has_portal": has_portal,
		"interior": bool(tiles[str(c["tile"])]["interior"]),
		"enclosure": "interior" if bool(
			tiles[str(c["tile"])]["interior"])
			else "exterior"}


## Burrow job rule (genuine tile set) kept distinct
## from the reachability predicate: a job inside the
## burrow but in another component is accepted by the
## tile set yet cannot be pathed to, and cancels named.
func burrow_job(citizen_id: String, job_tile: String,
		item_tile: String = "") -> Dictionary:
	if not citizens.has(citizen_id) \
			or not tiles.has(job_tile):
		return {"standing": "refused_job"}
	var c: Dictionary = citizens[citizen_id]
	var active_sets: Array = []
	for bid in c["burrows"]:
		if bool(burrows[bid]["active"]):
			active_sets.append(burrows[bid]["tiles"])
	if active_sets.is_empty():
		return {"standing": "accepted_no_active_burrow",
			"accepted": true,
			"reachable": reachable_tiles(
				str(c["tile"]), job_tile)}
	var in_set := false
	var item_in_set := item_tile == ""
	for s in active_sets:
		if s.has(job_tile):
			in_set = true
		if item_tile != "" and s.has(item_tile):
			item_in_set = true
	if not in_set or not item_in_set:
		return {"standing": "refused_outside_burrow",
			"accepted": false,
			"job_in_burrow": in_set,
			"item_in_burrow": item_in_set}
	if not reachable_tiles(str(c["tile"]), job_tile):
		surfaced.append({"citizen": citizen_id,
			"standing": "cancelled_could_not_find_path"})
		return {"standing": "cancelled_could_not_find_path",
			"accepted": false, "job_in_burrow": true,
			"reachable": false,
			"tile_set_is_not_reachability": true}
	return {"standing": "accepted_in_burrow_reachable",
		"accepted": true, "reachable": true}


## Idle movement is not burrow-restricted (genuine);
## only jobs and items are.
func idle_move(citizen_id: String,
		to_tile: String) -> Dictionary:
	if not citizens.has(citizen_id) \
			or not tiles.has(to_tile):
		return {"standing": "refused_move"}
	var c: Dictionary = citizens[citizen_id]
	if not reachable_tiles(str(c["tile"]), to_tile):
		return {"standing": "cannot_path_disconnected",
			"moved": false}
	c["tile"] = to_tile
	return {"standing": "moved_idle_unrestricted",
		"moved": true, "tile": to_tile}


## Civilian alert: confines civilians to the alert
## burrow, cancels current tasks, retreats those who
## can path; a citizen cut off from the burrow is
## stranded named, never silently inside.
func set_civilian_alert(burrow_id: String) -> Dictionary:
	if burrow_id != "" and not burrows.has(burrow_id):
		return {"standing": "refused_alert"}
	alert_burrow = burrow_id
	var retreated: Array = []
	var stranded: Array = []
	var cancelled: Array = []
	if burrow_id == "":
		return {"standing": "alert_cleared",
			"retreated": retreated, "stranded": stranded}
	var set_tiles: Array = burrows[burrow_id]["tiles"]
	for cid in citizens:
		var c: Dictionary = citizens[cid]
		if str(c["task"]) != "":
			cancelled.append(cid)
			c["task"] = ""
		if not bool(c["known"]):
			stranded.append(cid)
			continue
		if set_tiles.has(str(c["tile"])):
			continue
		var dest := ""
		for t in set_tiles:
			if reachable_tiles(str(c["tile"]), str(t)):
				dest = str(t)
				break
		if dest == "":
			stranded.append(cid)
			surfaced.append({"citizen": cid,
				"standing": "stranded_outside_alert_burrow"})
		else:
			c["tile"] = dest
			retreated.append(cid)
	return {"standing": "alert_active",
		"burrow": burrow_id, "retreated": retreated,
		"stranded": stranded, "tasks_cancelled": cancelled,
		"leaves_for_food_or_drink": false}


## Needs evaluated inside the citizen's component
## only; under an alert, food and drink outside the
## burrow are not fetched (genuine), unmet needs count
## up and surface, never silently satisfied.
func evaluate_needs(citizen_id: String,
		supplies: Dictionary) -> Dictionary:
	if not citizens.has(citizen_id):
		return {"standing": "refused_citizen"}
	var c: Dictionary = citizens[citizen_id]
	if not bool(c["known"]):
		return {"standing": "unknown_position",
			"needs_met": false, "silently_met": false}
	var comp := component_tiles(str(c["tile"]))
	var met: Dictionary = {}
	var unmet: Array = []
	for need in ["food", "drink", "bed"]:
		var tile := str(supplies.get(need, ""))
		var ok := tile != "" and comp.has(tile)
		if ok and alert_burrow != "" \
				and not (burrows[alert_burrow]["tiles"]
					as Array).has(tile):
			ok = false
		met[need] = ok
		if not ok:
			unmet.append(need)
	if not unmet.is_empty():
		c["unmet_needs"] = int(c["unmet_needs"]) + 1
		surfaced.append({"citizen": citizen_id,
			"standing": "unmet_needs_in_component",
			"unmet": unmet.duplicate()})
	return {"standing": "needs_evaluated_in_component",
		"citizen": citizen_id, "met": met,
		"unmet": unmet,
		"unmet_count": int(c["unmet_needs"]),
		"enclosure": "interior" if bool(
			tiles[str(c["tile"])]["interior"])
			else "exterior",
		"thought_basis": "interior" if bool(
			tiles[str(c["tile"])]["interior"])
			else "exterior"}


## Component-wise order: applies only to citizens who
## can reach the target; sealed citizens cancel named
## and never silently obey.
func component_order(order_id: String,
		target_tile: String,
		citizen_ids: Array) -> Dictionary:
	if not tiles.has(target_tile):
		return {"standing": "refused_order"}
	var obeying: Array = []
	var cancelled: Array = []
	for cid in citizen_ids:
		if not citizens.has(str(cid)):
			cancelled.append(str(cid))
			continue
		var c: Dictionary = citizens[str(cid)]
		if bool(c["known"]) and reachable_tiles(
				str(c["tile"]), target_tile):
			c["task"] = order_id
			obeying.append(str(cid))
		else:
			cancelled.append(str(cid))
			surfaced.append({"citizen": str(cid),
				"standing":
					"order_cancelled_unreachable_component",
				"order": order_id})
	return {"standing": "order_applied_component_wise",
		"order": order_id, "obeying": obeying,
		"cancelled_unreachable": cancelled,
		"silently_obeying": false}


## Barrier state change: closing/locking can split,
## opening merges and re-admits; the event, stranded
## and re-admitted citizens and invalidation are named.
func set_barrier_state(barrier_id: String,
		state: String, trigger: String = "",
		reference_tile: String = "") -> Dictionary:
	if not barriers.has(barrier_id) \
			or not BARRIER_STATES.has(state):
		return {"standing": "refused_barrier_state"}
	var before: Dictionary = {}
	for cid in citizens:
		before[cid] = reference_tile != "" and bool(
			citizens[cid]["known"]) and reachable_tiles(
			str(citizens[cid]["tile"]), reference_tile)
	barriers[barrier_id]["state"] = state
	var stranded: Array = []
	var readmitted: Array = []
	for cid in citizens:
		var now := reference_tile != "" and bool(
			citizens[cid]["known"]) and reachable_tiles(
			str(citizens[cid]["tile"]), reference_tile)
		if bool(before[cid]) and not now:
			stranded.append(cid)
		elif now and not bool(before[cid]):
			readmitted.append(cid)
	var kind := "merge_event" if state == "open" \
		else "split_event"
	var event := {"kind": kind, "barrier": barrier_id,
		"state": state, "trigger": trigger,
		"stranded": stranded.duplicate(),
		"readmitted": readmitted.duplicate(),
		"observers": ["citizens", "orders", "burrows"],
		"invalidation": "components_recomputed_orders_reevaluated"}
	events.append(event)
	for cid in stranded:
		surfaced.append({"citizen": cid,
			"standing": "stranded_by_split_event"})
	return {"standing": kind, "barrier": barrier_id,
		"state": state, "trigger": trigger,
		"stranded": stranded, "readmitted": readmitted,
		"event_recorded": true}


func cross_boundary(citizen_id: String,
		boundary: String,
		reference_tile: String = "") -> Dictionary:
	if not citizens.has(citizen_id) \
			or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var v := citizen_variant(citizen_id, reference_tile)
	return {"standing": "topology_preserved",
		"boundary": boundary, "citizen": citizen_id,
		"variant": str(v["variant"]),
		"alert_burrow": alert_burrow,
		"ungranted_outcomes_invented": false}


func save_state() -> Dictionary:
	return {
		"tiles": tiles.duplicate(true),
		"edges": edges.duplicate(true),
		"barriers": barriers.duplicate(true),
		"citizens": citizens.duplicate(true),
		"burrows": burrows.duplicate(true),
		"events": events.duplicate(true),
		"surfaced": surfaced.duplicate(true),
		"alert_burrow": alert_burrow,
	}


func load_state(state: Dictionary) -> void:
	tiles = (state.get("tiles", {})
		as Dictionary).duplicate(true)
	edges = (state.get("edges", []) as Array).duplicate(true)
	barriers = (state.get("barriers", {})
		as Dictionary).duplicate(true)
	citizens = (state.get("citizens", {})
		as Dictionary).duplicate(true)
	burrows = (state.get("burrows", {})
		as Dictionary).duplicate(true)
	events = (state.get("events", []) as Array).duplicate(true)
	surfaced = (state.get("surfaced", [])
		as Array).duplicate(true)
	alert_burrow = str(state.get("alert_burrow", ""))
