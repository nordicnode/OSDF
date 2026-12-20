extends SceneTree
## Prompt 14.57 gate PASS PARTIAL VERIFY-230-01-F18-14-57-topology
const Owner = preload("res://scripts/scheduler_topology_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["component_definition_evidenced", "same_component_precheck_evidenced", "path_component_cache_evidenced", "split_merge_invalidation_evidenced", "disconnected_outcome_evidenced", "unreachable_spam_bound_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["burrow_location_gate_not_movement_evidenced", "stockpile_stops_no_path_evidenced", "cancel_loop_no_backoff_evidenced", "construction_suspends_evidenced", "path_cost_1_2_5_25_evidenced", "door_lock_ajar_binds_evidenced", "cancel_job_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["topology_census", "topology_tuple", "assignment_and_hauling", "workshop_and_cancellation", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 28 or c["reachable"] != 26 or c["impossible"] != 2: fails.append("topology census")
	if Owner.reachable("cancellations", "adjacency_edges") or Owner.reachable("cancellations", "enclosure_test"): fails.append("scoped impossible")
	if not Owner.reachable("hauling", "adjacency_edges") or not Owner.reachable("workshop_jobs", "split_merge_events") or not Owner.reachable("cancellations", "disconnected_handling"): fails.append("reachable forms")
	if Owner.reachable("lottery", "adjacency_edges") or Owner.reachable("hauling", "sideways"): fails.append("unknown refused reachable")
	if Owner.assignment_topology(3, 3, 3) != "connected_assignable": fails.append("same component interim")
	if Owner.assignment_topology(3, 4, 3) != "disconnected_refused" or Owner.assignment_topology(3, 3, 4) != "disconnected_refused": fails.append("mismatch refused interim")
	if Owner.assignment_topology(-1, 3, 3) != "unknown_not_assignable" or Owner.assignment_topology(3, -1, 3) != "unknown_not_assignable": fails.append("unknown not assignable interim")
	if Owner.assignment_topology(-2, 3, 3) != "refused": fails.append("assignment refused interim")
	if Owner.reachability("walker", true, "open") != "connected_reachable" or Owner.reachability("walker", true, "ajar") != "connected_reachable": fails.append("walker connected interim")
	if Owner.reachability("walker", false, "open") != "disconnected_unreachable": fails.append("walker disconnected interim")
	if Owner.reachability("flyer", false, "open") != "portal_open_reachable" or Owner.reachability("flyer", false, "locked") != "barrier_closed_unreachable": fails.append("flyer portal interim")
	if Owner.reachability("walker", true, "locked") != "barrier_closed_unreachable" or Owner.reachability("swimmer", true, "raised_bridge") != "barrier_closed_unreachable": fails.append("barrier closed interim")
	if Owner.reachability("walker", true, "unknown") != "unknown_not_reachable": fails.append("unknown portal interim")
	if Owner.reachability("ghost", true, "open") != "refused" or Owner.reachability("walker", true, "sideways") != "refused": fails.append("reachability refused interim")
	if Owner.adjacency_edge("floor", true) != "symmetric_edge" or Owner.adjacency_edge("open_door", false) != "symmetric_edge": fails.append("symmetric edge interim")
	if Owner.adjacency_edge("one_way_drop", true) != "directed_edge" or Owner.adjacency_edge("one_way_drop", false) != "no_edge": fails.append("directed drop interim")
	if Owner.adjacency_edge("locked_door", true) != "no_edge" or Owner.adjacency_edge("wall", true) != "no_edge" or Owner.adjacency_edge("sideways", true) != "refused": fails.append("no edge interim")
	if Owner.enclosure(true, false, false, true) != "enclosed_no_portal": fails.append("enclosed no portal interim")
	if Owner.enclosure(true, true, true, true) != "enclosed_portal_open" or Owner.enclosure(true, true, false, true) != "enclosed_barrier_closed": fails.append("enclosed portal interim")
	if Owner.enclosure(false, false, false, true) != "exterior" or Owner.enclosure(true, false, false, false) != "unknown_enclosure": fails.append("exterior unknown interim")
	if Owner.component_kind(1) != "isolated_singleton" or Owner.component_kind(2) != "connected_component": fails.append("singleton interim")
	if Owner.component_kind(-1) != "unknown_component" or Owner.component_kind(0) != "refused": fails.append("component kind refused interim")
	for e in ["door_lock", "bridge_raise", "wall_built", "collapse"]:
		if Owner.invalidating_event(e) != "split_invalidates_cache": fails.append("split event " + e)
	for e in ["door_unlock", "bridge_lower", "wall_removed"]:
		if Owner.invalidating_event(e) != "merge_invalidates_cache": fails.append("merge event " + e)
	if Owner.invalidating_event("none") != "no_invalidation" or Owner.invalidating_event("sideways") != "refused": fails.append("invalidation refused interim")
	if Owner.cache_valid(5, 5) != "cache_valid" or Owner.cache_valid(4, 5) != "cache_stale_rebuild" or Owner.cache_valid(6, 5) != "cache_stale_rebuild": fails.append("cache generation interim")
	if Owner.cache_valid(-1, 5) != "refused": fails.append("cache refused interim")
	if Owner.disconnected_outcome("hauling", 1) != "reroute_once" or Owner.disconnected_outcome("hauling", 2) != "wait_bounded": fails.append("reroute wait interim")
	if Owner.disconnected_outcome("hauling", 3) != "cancel_surfaced_once" or Owner.disconnected_outcome("workshop_jobs", 9) != "cancel_surfaced_once": fails.append("cancel bounded interim")
	if Owner.disconnected_outcome("lottery", 1) != "refused" or Owner.disconnected_outcome("hauling", 0) != "refused": fails.append("disconnected refused interim")
	if Owner.construction_disconnected() != "suspended_until_manual_unsuspend": fails.append("construction suspends interim")
	if Owner.spam_bound(1200) != "announce_once" or Owner.spam_bound(1199) != "suppress_repeat_counted" or Owner.spam_bound(0) != "suppress_repeat_counted": fails.append("spam bound interim")
	if Owner.spam_bound(-1) != "refused": fails.append("spam refused interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "topology_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("hauling", "topology")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean topology")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_57_gate PASS PARTIAL census combinations 28 reachable 26 VERIFY-230-01-F18-14-57-topology"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
