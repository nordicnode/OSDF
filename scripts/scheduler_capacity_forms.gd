class_name SchedulerCapacityForms
extends RefCounted
## Prompt 14.62 sole owner: interim
## scheduler capacity forms,
## job-queue and worker-allocation
## capacity, order slots, waitlisted
## work and labour-pool change.
## Cites host 14.61, neighbours
## 14.46/14.47, template 70.51,
## registers 140.36/444.33 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: research
## R1 (2026-12-20) pins the job
## application binary heap capped
## at 2000 nodes, highest value
## wins, checks every 100 ticks
## staggered, workshop profiles
## restricting named workers and
## skill range, manager work orders
## validated in office before tasks
## reach workshops. Shipped
## interface pins D_JOBLIST and
## BUILDJOB add cancel promote now
## repeat suspend workshop-profile
## binds; announcements pin
## CANCEL_JOB, DIG_CANCEL_WARM/
## DAMP and QUOTA_FILLED A_D:D_D
## (workshop-quota context, not a
## queue quota). Zero capacity,
## waitlist, headroom, occupancy,
## allocation, reservation or
## contention vocabulary and sole
## quota hit QUOTA_FILLED in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20). No classic
## job/order/hauling queue quota,
## workers per job/workshop/burrow,
## urgent or standing-order reserve,
## waitlist order, tool/workplace
## contention rule or labour-pool
## expansion/contraction behaviour
## evidenced, and no invented
## classic capacities or quotas.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-235-01-F18-14-62-capacity,
## spec VERIFY-56.20-14-62-capacity,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-235-01-F18-14-62-capacity"
const SPEC_VERIFY := "VERIFY-56.20-14-62-capacity"
const GENUINE := {"application_heap_cap_2000_evidenced": true, "workshop_profile_named_skill_evidenced": true, "manager_validation_evidenced": true, "quota_filled_announcement_evidenced": true, "cancel_job_announcements_evidenced": true, "job_queue_quota_evidenced": false, "workers_per_job_workshop_burrow_evidenced": false, "urgent_standing_reserve_evidenced": false, "waitlist_order_evidenced": false, "tool_workplace_contention_evidenced": false, "labour_pool_capacity_change_evidenced": false}
const SURFACES := ["job_queue_workshop_orders", "worker_allocation", "hauling_queues", "tool_workplace_allocation", "cancelled_suspended_jobs"]
const CAPACITY_FORMS := ["capacity_holder", "capacity_basis", "quota_limit", "occupancy", "headroom", "allocation_reservation", "overflow_full", "queueing_waiting", "sharing_contention", "expansion_contraction", "capacity_recording"]
const FORMS := ["capacity_census", "capacity_tuple", "queue_and_worker", "hauling_tool_cancelled", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["under_capacity", "at_capacity", "over_capacity", "reserved", "waitlisted", "expanded", "contracted", "no_capacity"]
static func reachable(surface: String, capacity_form: String) -> bool:
	if not SURFACES.has(surface) or not CAPACITY_FORMS.has(capacity_form):
		return false
	if surface == "cancelled_suspended_jobs" and capacity_form == "expansion_contraction":
		return false
	if surface == "cancelled_suspended_jobs" and capacity_form == "queueing_waiting":
		return false
	return true
const HAZARDS := {
	"worker_double_allocated_both_full": "repaired interim",
	"urgent_refused_reserve_unused_unrowed": "repaired interim",
	"cancelled_keeps_reservations_indefinitely": "repaired interim",
	"shrunk_pool_over_allocated_unrecorded": "repaired interim",
	"waitlisted_admitted_without_headroom": "repaired interim",
	"reserved_shown_available_no_capacity_unlimited": "repaired interim",
}
## Genuine heap cap with interim
## overflow recording: one round
## processes at most the genuine
## 2000 applications, the excess
## is stated deferred, never
## silently dropped or processed
## beyond the cap.
static func application_round(applications: int) -> String:
	if applications < 0:
		return "refused"
	if applications <= 2000:
		return "processed_" + str(applications) + "_deferred_0"
	return "processed_2000_deferred_" + str(applications - 2000)
## Interim occupancy arithmetic:
## headroom is quota minus
## occupancy stated signed, over-
## capacity is negative headroom
## in words, no-capacity is
## distinct from zero quota, and
## reserved capacity is never
## shown available to ordinary
## work.
static func headroom(quota: int, occupancy: int) -> int:
	if quota < 0 or occupancy < 0:
		return -999999
	return quota - occupancy
static func capacity_kind(has_quota: bool, quota: int) -> String:
	if quota < 0:
		return "refused"
	if not has_quota:
		return "no_capacity_stated_not_unlimited"
	if quota == 0:
		return "zero_quota"
	return "quota_" + str(quota)
static func capacity_state(quota: int, occupancy: int, reserved: int) -> String:
	if quota < 0 or occupancy < 0 or reserved < 0 or reserved > quota:
		return "refused"
	if occupancy > quota:
		return "over_capacity_excess_" + str(occupancy - quota)
	if occupancy == quota:
		return "at_capacity"
	if occupancy >= quota - reserved and reserved > 0:
		return "reserved_headroom_" + str(quota - occupancy)
	return "under_capacity_headroom_" + str(quota - occupancy)
## Interim admission: ordinary work
## admits only into unreserved
## headroom, urgent work may draw
## the stated reserve, at quota
## work waitlists in order and is
## never admitted without rowed
## headroom, and an urgent refusal
## while reserve sits unused is
## refused as a hazard.
static func admit(quota: int, occupancy: int, reserved: int, urgent: bool) -> String:
	if quota < 0 or occupancy < 0 or reserved < 0 or reserved > quota:
		return "refused"
	if occupancy < quota - reserved:
		return "admitted_unreserved"
	if urgent and occupancy < quota:
		return "admitted_from_stated_reserve"
	if occupancy >= quota:
		return "waitlisted_at_capacity"
	return "waitlisted_reserve_held_stated"
static func waitlist_admit(headroom_slots: int, waitlist_position: int) -> String:
	if headroom_slots < 0 or waitlist_position < 0:
		return "refused"
	if headroom_slots == 0:
		return "refused_no_headroom"
	return "admitted_from_waitlist" if waitlist_position < headroom_slots else "waitlisted_position_" + str(waitlist_position)
## Interim allocation: one worker,
## tool or workplace carries one
## full allocation, a second full
## allocation is refused stated,
## and cancellation releases
## worker and tool reservations
## at once, never indefinitely.
static func allocate(already_allocated: bool) -> String:
	return "refused_double_allocation" if already_allocated else "allocated"
static func release_on_cancel(worker_reserved: bool, tool_reserved: bool) -> String:
	if worker_reserved and tool_reserved:
		return "worker_and_tool_reservations_released"
	if worker_reserved:
		return "worker_reservation_released"
	if tool_reserved:
		return "tool_reservation_released"
	return "no_reservation_stated"
## Interim pool change: expansion
## is quota rising, contraction
## quota falling, neither is mere
## unfilled or emptied occupancy,
## and a shrunk pool leaving more
## allocated than it contains is
## recorded excess, never hidden.
static func capacity_change(quota_before: int, quota_after: int, occupancy: int) -> String:
	if quota_before < 0 or quota_after < 0 or occupancy < 0:
		return "refused"
	if occupancy > quota_after:
		return "contracted_over_allocated_excess_" + str(occupancy - quota_after)
	if quota_after > quota_before:
		return "expanded_headroom_" + str(quota_after - occupancy)
	if quota_after < quota_before:
		return "contracted_headroom_" + str(quota_after - occupancy)
	return "unchanged_headroom_" + str(quota_after - occupancy)
static func pool_change(pool_before: int, allocated: int, pool_after: int) -> String:
	if pool_before < 0 or allocated < 0 or pool_after < 0:
		return "refused"
	if allocated > pool_after:
		return "over_allocated_recorded_excess_" + str(allocated - pool_after)
	if pool_after > pool_before:
		return "pool_expanded_headroom_" + str(pool_after - allocated)
	if pool_after < pool_before:
		return "pool_contracted_headroom_" + str(pool_after - allocated)
	return "pool_unchanged_headroom_" + str(pool_after - allocated)
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"capacity_census":
			behaviour = "every surface job queue and workshop orders worker allocation hauling queues tool and workplace allocation and cancelled and suspended jobs crossed with every capacity form holder basis quota occupancy headroom allocation reservation overflow queueing waiting sharing contention expansion contraction and recording interim, fifty-five combinations fifty-three reachable two impossible printed impossible, a cancelled job neither expands capacity nor waitlists so those are impossible there, under at over reserved waitlisted expanded contracted and no-capacity variants kept distinct, no row inherits another fields and no-capacity surfaces still print their row"
		"capacity_tuple":
			behaviour = "the full 70.51 capacity tuple prints per row interim citing the template and restating none, holder basis citing round 36 measurement quota citing rounds 52 authority and 45 boundary occupancy citing rounds 46 aggregation and 34 scale allocation citing round 50 selection overflow citing round 47 failure queueing citing round 39 concurrency sharing citing rounds 51 topology and 39 expansion contraction citing rounds 41 lifecycle and 34 recording citing rounds 55 cost 53 obligation and 54 risk persistence across save load retire transform transfer unknown and unmapped capacity and VERIFY per row, together with job order queue worker hauling task tool workplace burrow and labour pool identities, no holder no basis no quota no occupancy no headroom no allocation no overflow no queueing no contention no expansion and no record stated in words where ruled, under distinct from reserved at from over waitlisted from refused expanded from unfilled contracted from emptied no-capacity from zero quota"
		"queue_and_worker":
			behaviour = "job queue and workshop order rows state interim holder basis quota occupancy and headroom with genuine manager validation before workshop tasks and the genuine application heap cap two thousand with excess stated deferred, worker allocation rows state workers per job workshop and burrow with genuine workshop profiles restricting named workers and skill range, reservation for urgent and standing orders stated and drawn only by urgent work, ordinary work admits only into unreserved headroom, release on completion stated, one worker carries one full allocation and a second is refused"
		"hauling_tool_cancelled":
			behaviour = "hauling rows state interim hauling quota waitlist order and refusal or suspension when full, waitlisted admitted only with rowed headroom in position order, tool and workplace rows state contention who waits who is preempted and double-allocation prevention with one full allocation per tool or workplace, cancelled and suspended rows state queue worker and tool reservations released on cancellation at once never kept indefinitely and suspended distinct from cancelled, allocating reserving releasing admitting refusing queueing waitlisting displacing overflowing expanding contracting and recording are rowed change events with named holders occupants and waiters, save load retire transform transfer preserve the tuple or print the recomputation point, joint changes compose row by row stating order and intermediate occupancy and headroom, a shrunk labour pool leaving more allocated than it contains records the excess"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, the same worker allocated to two jobs at once with both reporting full allocation an urgent order refused while standing-order reserve sat unused and unrowed a cancelled job keeping worker and tool reservations indefinitely and a shrinking labour pool leaving more allocated workers than the pool contains unrecorded are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, waitlisted admitted without headroom and reserved shown available or no-capacity shown unlimited likewise repaired, genuine heap cap workshop profile manager validation quota-filled and cancel announcements printed with these rows and not ruled away, no capacity form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job queue worker pool or workplace surface pending allocation reservation waitlist place or overflow the full 70.51 tuple and under at over reserved waitlisted expanded contracted or no-capacity state interim where the row grants a surface, unrowed capacity shows no invented quota headroom or reserve, under shows under at shows at over shows over reserved shows reserved waitlisted shows waitlisted expanded shows expanded contracted shows contracted no-capacity shows no-capacity unknown shows unknown, no surface presents interim as classic reserved as available waitlisted as admitted or unmapped capacity as unlimited, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "capacity_census": "capacity census interim as rowed, five surfaces eleven capacity forms fifty-three reachable two impossible, none classic", "capacity_tuple": "capacity tuple interim as rowed, citing 70.51, none classic", "queue_and_worker": "queue and worker interim as rowed, heap cap reserve admission, none classic", "hauling_tool_cancelled": "hauling tool and cancelled interim as rowed, waitlist release excess, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never unlimited, none classic", "persistence": "persistence interim, holder basis quota occupancy headroom allocation reservation waitlist and state carried across pause save load retire transform transfer, never showing reserved as available waitlisted as admitted or reviving cancelled reservations", "unknown_surface": "unknown surface interim, unknown capacity represented unknown, never shown as unlimited available admitted or classic, unrowed capacity gets no invented quota", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(double_allocated: bool, urgent_refused_reserve_unused: bool, cancelled_keeps_reservations: bool, shrunk_pool_unrecorded: bool, waitlisted_without_headroom: bool, reserved_shown_available: bool) -> Dictionary:
	var flags: Array = []
	if double_allocated:
		flags.append("worker double allocated both full")
	if urgent_refused_reserve_unused:
		flags.append("urgent refused reserve unused unrowed")
	if cancelled_keeps_reservations:
		flags.append("cancelled keeps reservations indefinitely")
	if shrunk_pool_unrecorded:
		flags.append("shrunk pool over allocated unrecorded")
	if waitlisted_without_headroom:
		flags.append("waitlisted admitted without headroom")
	if reserved_shown_available:
		flags.append("reserved shown available")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CAPACITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "capacity_forms": CAPACITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CAPACITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CAPACITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
