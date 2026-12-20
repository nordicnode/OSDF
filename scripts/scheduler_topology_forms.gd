class_name SchedulerTopologyForms
extends RefCounted
## Prompt 14.57 sole owner: interim
## scheduler topology forms,
## job/worker reachability
## components, path-component
## caching and split/merge
## invalidation. Cites host 14.56,
## neighbours 14.46/14.47, template
## 70.46, registers 140.31/444.28
## by label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt is
## created.
## Genuine evidence first: research
## R1 (2026-12-20) pins burrow as a
## job/item location acceptance
## gate, not a movement gate, paths
## may cross non-burrow tiles; a
## stockpile job accepted on the
## stockpile location can cancel on
## an item outside, the dwarf
## immediately re-looks and often
## re-takes it, a cancellation loop
## with no documented per-job
## backoff beyond the next check;
## stockpiles stop generating fetch
## jobs when there is no actual
## path, e.g. a locked door;
## construction instead suspends
## until manual unsuspend. Shipped
## d_init pins PATH_COST 1:2:5:25
## traffic weights; interface pins
## BUILDJOB_DOOR_LOCK and
## BUILDJOB_DOOR_AJAR binds;
## announcements pin CANCEL_JOB
## A_D:D_D and DIG_CANCEL_WARM/DAMP
## A_D:D_D:P:R. Zero topology,
## reachability or component
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic component definition,
## same-component pre-check,
## path-component cache or its
## split/merge invalidation,
## disconnected outcome or
## unreachable-spam bound evidenced;
## the genuine cancel loop is
## printed, not ruled away, and
## bounding it below is interim.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-230-01-F18-14-57-topology,
## spec VERIFY-51.20-14-57-topology,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-230-01-F18-14-57-topology"
const SPEC_VERIFY := "VERIFY-51.20-14-57-topology"
const GENUINE := {"burrow_location_gate_not_movement_evidenced": true, "stockpile_stops_no_path_evidenced": true, "cancel_loop_no_backoff_evidenced": true, "construction_suspends_evidenced": true, "path_cost_1_2_5_25_evidenced": true, "door_lock_ajar_binds_evidenced": true, "cancel_job_announcement_evidenced": true, "component_definition_evidenced": false, "same_component_precheck_evidenced": false, "path_component_cache_evidenced": false, "split_merge_invalidation_evidenced": false, "disconnected_outcome_evidenced": false, "unreachable_spam_bound_evidenced": false}
const SURFACES := ["job_creation_assignment", "hauling", "workshop_jobs", "cancellations"]
const TOPOLOGY_FORMS := ["component_definition", "adjacency_edges", "reachability_predicate", "enclosure_test", "barrier_portal_states", "split_merge_events", "disconnected_handling"]
const FORMS := ["topology_census", "topology_tuple", "assignment_and_hauling", "workshop_and_cancellation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["connected", "disconnected", "enclosed_no_portal", "barrier_closed", "portal_open", "split_event", "merge_event", "isolated_singleton"]
static func reachable(surface: String, topology_form: String) -> bool:
	if not SURFACES.has(surface) or not TOPOLOGY_FORMS.has(topology_form):
		return false
	if surface == "cancellations" and topology_form == "adjacency_edges":
		return false
	if surface == "cancellations" and topology_form == "enclosure_test":
		return false
	return true
const HAZARDS := {
	"worker_repeatedly_assigned_across_sealed_barrier": "repaired interim",
	"stale_path_component_cache_surviving_split": "repaired interim",
	"disconnected_job_spamming_cancellations_unbounded": "repaired interim",
	"job_waiting_forever_where_rows_say_cancel": "repaired interim",
	"unknown_shown_reachable": "repaired interim",
	"enclosed_no_portal_shown_portal_open": "repaired interim",
}
## Interim same-component pre-check:
## worker, every input and workshop
## must share one component before
## assignment; any unknown component
## (-1) is unknown, never silently
## assignable; a mismatch is
## disconnected, refused at once
## rather than assigned across a
## sealed barrier. Genuine burrow
## acceptance does not do this.
static func assignment_topology(worker_component: int, input_component: int, workshop_component: int) -> String:
	if worker_component < -1 or input_component < -1 or workshop_component < -1:
		return "refused"
	if worker_component == -1 or input_component == -1 or workshop_component == -1:
		return "unknown_not_assignable"
	if worker_component == input_component and input_component == workshop_component:
		return "connected_assignable"
	return "disconnected_refused"
## Interim reachability per mover:
## a walker needs same component
## and an open or ajar portal; a
## locked or closed portal and a
## raised bridge block every mover;
## a flyer crosses an open portal
## between components but never a
## locked one; unknown portal state
## is unknown, never reachable.
static func reachability(mover: String, same_component: bool, portal_state: String) -> String:
	if not ["walker", "flyer", "swimmer"].has(mover):
		return "refused"
	if portal_state == "unknown":
		return "unknown_not_reachable"
	if not ["open", "ajar", "closed", "locked", "raised_bridge", "lowered_bridge", "none"].has(portal_state):
		return "refused"
	if portal_state in ["closed", "locked", "raised_bridge"]:
		return "barrier_closed_unreachable"
	if same_component:
		return "connected_reachable"
	if mover == "flyer" and portal_state in ["open", "lowered_bridge"]:
		return "portal_open_reachable"
	return "disconnected_unreachable"
## Interim adjacency: ordinary edges
## are symmetric; a one-way drop is
## directed down only, never up;
## transitivity holds only through
## stated edges, never assumed.
static func adjacency_edge(kind: String, forward: bool) -> String:
	match kind:
		"floor", "ramp", "stair", "open_door", "lowered_bridge":
			return "symmetric_edge"
		"one_way_drop":
			return "directed_edge" if forward else "no_edge"
		"locked_door", "raised_bridge", "wall":
			return "no_edge"
	return "refused"
## Interim enclosure test: interior
## with no portal is enclosed-no-
## portal, distinct from enclosed
## with an open portal and from
## exterior; unknown stays unknown.
static func enclosure(interior: bool, has_portal: bool, portal_open: bool, known: bool) -> String:
	if not known:
		return "unknown_enclosure"
	if not interior:
		return "exterior"
	if not has_portal:
		return "enclosed_no_portal"
	if portal_open:
		return "enclosed_portal_open"
	return "enclosed_barrier_closed"
## Interim isolated singleton: a
## one-tile component is its own
## outcome, never shown connected;
## size zero is refused, unknown
## size (-1) is unknown.
static func component_kind(component_size: int) -> String:
	if component_size == -1:
		return "unknown_component"
	if component_size < 1:
		return "refused"
	if component_size == 1:
		return "isolated_singleton"
	return "connected_component"
## Interim split/merge invalidation:
## door locking or unlocking, bridge
## raising or lowering, wall built
## or removed and collapse each
## bump the component generation;
## a cache is valid only at the
## current generation, so no stale
## cache survives a split or merge.
static func invalidating_event(event: String) -> String:
	match event:
		"door_lock", "bridge_raise", "wall_built", "collapse":
			return "split_invalidates_cache"
		"door_unlock", "bridge_lower", "wall_removed":
			return "merge_invalidates_cache"
		"none":
			return "no_invalidation"
	return "refused"
static func cache_valid(cache_generation: int, world_generation: int) -> String:
	if cache_generation < 0 or world_generation < 0:
		return "refused"
	if cache_generation == world_generation:
		return "cache_valid"
	return "cache_stale_rebuild"
## Interim disconnected handling,
## bounding the genuine cancel
## loop: first disconnect re-routes
## once, second waits, third and
## later cancels surfaced once;
## construction suspends instead,
## as genuine. No job waits
## forever and none spams.
static func disconnected_outcome(surface: String, disconnect_count: int) -> String:
	if not SURFACES.has(surface) or disconnect_count < 1:
		return "refused"
	if surface == "workshop_jobs" and disconnect_count >= 3:
		return "cancel_surfaced_once"
	if disconnect_count == 1:
		return "reroute_once"
	if disconnect_count == 2:
		return "wait_bounded"
	return "cancel_surfaced_once"
static func construction_disconnected() -> String:
	return "suspended_until_manual_unsuspend"
## Interim spam bound: at most one
## unreachable cancellation
## announcement per job per 1200
## ticks; inside the window the
## repeat is suppressed and counted,
## never announced again.
static func spam_bound(ticks_since_last_announcement: int) -> String:
	if ticks_since_last_announcement < 0:
		return "refused"
	if ticks_since_last_announcement >= 1200:
		return "announce_once"
	return "suppress_repeat_counted"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"topology_census":
			behaviour = "every surface job creation and assignment hauling workshop jobs and cancellations crossed with every topology form component definition and membership test adjacency edges directed symmetric transitive reachability predicate per mover medium actor enclosure interior exterior test barrier bridge portal kinds and states split merge events and disconnected-state handling interim, twenty-eight combinations twenty-six reachable two impossible printed impossible, cancellations create no path edges and classify no new enclosure so adjacency and enclosure are impossible there, connected disconnected enclosed-no-portal barrier-closed portal-open split-event merge-event and isolated-singleton variants kept distinct, no row inherits another fields"
		"topology_tuple":
			behaviour = "the full 70.46 topology tuple prints per row interim citing the template and restating none, component definition with membership test adjacency edges directed symmetric transitive reachability predicate per mover medium actor enclosure interior exterior test barrier bridge portal kinds and states split merge events with triggers observers and invalidation disconnected-state handling persistence across save load retire transform transfer and mode transfer unknown and unmapped representation and VERIFY status per row, together with job worker input workshop path-component cache door bridge wall and cancellation identity markers, no component no adjacency edge no reachability predicate no enclosure test no barrier portal state no split merge event and no disconnected handling stated in words where ruled, connected distinct from disconnected enclosed-no-portal from portal-open barrier-closed from portal-open split-event from merge-event isolated-singleton from connected"
		"assignment_and_hauling":
			behaviour = "assignment rows state interim worker every input and workshop must share one component before assignment, unknown component unknown never silently assignable, mismatch disconnected refused at once, reachability per mover walker needing same component and open or ajar portal flyer crossing an open portal between components never a locked one locked closed and raised bridge blocking every mover, genuine burrow location gate and stockpile stop-on-no-path printed with these rows, hauling rows state adjacency ordinary edges symmetric one-way drop directed down only locked door raised bridge and wall no edge, source and destination components tested before the haul and again on a split mid-haul, first disconnect re-routes once second waits bounded third cancels surfaced once"
		"workshop_and_cancellation":
			behaviour = "workshop rows state interim worker workshop and every input one component, container and building portals count open only when open or ajar, a split event during a job re-tests reachability and follows the disconnected outcome rather than carrying on across the barrier, cancellation rows state disconnected jobs re-route once wait bounded then cancel surfaced once, construction suspends until manual unsuspend as genuine, unreachable announcements at most one per job per 1200 ticks repeats suppressed and counted bounding the genuine cancel loop interim, door locking bridge raising wall building and collapse are split events door unlocking bridge lowering and wall removal merge events each bumping the component generation so a cache is valid only at the current generation and no stale cache survives, save load and retire rebuild components at load rather than trusting a saved cache, unknown component unknown never assignable"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a worker repeatedly assigned across a sealed barrier a stale path-component cache surviving a split a disconnected job spamming cancellations unbounded and a job waiting forever where rows say cancel or re-route each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, unknown shown reachable and enclosed-no-portal shown portal-open likewise repaired, the genuine burrow cancel loop stockpile stop-on-no-path construction suspension path costs and door binds printed with these rows and not ruled away, no topology form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states job worker input and workshop components cache validity barrier and portal states on its path and every disconnected job interim where the row grants a surface, unrowed topology shows no invented component edge or portal, disconnected shows disconnected enclosed-no-portal shows enclosed-no-portal barrier-closed shows barrier-closed isolated-singleton shows isolated-singleton unknown shows unknown, no surface presents interim as classic disconnected as connected enclosed-no-portal as portal-open barrier-closed as portal-open isolated-singleton as connected or unknown as reachable, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "topology_census": "topology census interim as rowed, four surfaces seven topology forms twenty-six reachable two impossible, none classic", "topology_tuple": "topology tuple interim as rowed, citing 70.46, none classic", "assignment_and_hauling": "assignment and hauling interim as rowed, same-component pre-check reachability per mover, none classic", "workshop_and_cancellation": "workshop and cancellation interim as rowed, split merge invalidation spam bound, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, disconnected enclosed unknown distinct, none classic", "persistence": "persistence interim, component membership barrier and portal states and disconnected outcome carried across pause save load retire transform transfer and mode transfer with components rebuilt at load, never reviving a stale cache or showing unknown as reachable", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as connected reachable portal-open assignable or classic, unrowed topology gets no invented component", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(across_barrier: bool, stale_cache: bool, spam_unbounded: bool, waits_forever: bool, unknown_reachable: bool, enclosed_as_open: bool) -> Dictionary:
	var flags: Array = []
	if across_barrier:
		flags.append("worker assigned across sealed barrier")
	if stale_cache:
		flags.append("stale cache surviving split")
	if spam_unbounded:
		flags.append("disconnected spam unbounded")
	if waits_forever:
		flags.append("job waiting forever")
	if unknown_reachable:
		flags.append("unknown shown reachable")
	if enclosed_as_open:
		flags.append("enclosed shown portal open")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in TOPOLOGY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "topology_forms": TOPOLOGY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * TOPOLOGY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * TOPOLOGY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
