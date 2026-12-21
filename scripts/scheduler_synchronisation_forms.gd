class_name SchedulerSynchronisationForms
extends RefCounted
## Prompt 14.74 sole owner: interim
## scheduler synchronisation forms,
## barrier and rendezvous, readiness,
## wait, release, skew and
## late/missing handling.
## Cites host 14.73, neighbours
## 14.46/14.47, template 70.63,
## registers 140.48/444.45 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_MILITARY with its alerts binds,
## MANAGER_NEW_ORDER and the other
## manager binds, and D_STOCKPILES,
## so a job list, military schedule
## rotation, manager order
## processing and hauling surfaces
## are evidenced in outline;
## announcements pin CANCEL_JOB and
## CONSTRUCTION_SUSPENDED A_D:D_D.
## Research R1 (2026-12-20) pins
## the job auction checked every
## 100 ticks staggered with heap
## cap 2000, so assignment passes
## run on a staggered cadence, not
## a simultaneous release. Research
## R4 pins the military schedule as
## per squad, per alert, broken by
## month into 12 cells, so rotation
## advances by month, with no
## evidenced barrier waiting for
## every squad member. Zero
## barrier, rendezvous, phase-lock,
## simultaneous or skew vocabulary
## in genuine interface, d_init and
## announcements text (grep verified
## 2026-12-20; the only synchron-
## isation hit anywhere is the
## vertical-sync comment in init).
## No classic barrier, rendezvous,
## readiness condition, wait/hold
## rule, release trigger, skew
## tolerance, late/early/missing
## handling or synchronisation
## recording evidenced, and no
## invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-247-01-F18-14-74-synchronisation,
## spec VERIFY-68-01-F20-14-74-synchronisation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-247-01-F18-14-74-synchronisation"
const SPEC_VERIFY := "VERIFY-68-01-F20-14-74-synchronisation"
const GENUINE := {"joblist_bind_evidenced": true, "military_alerts_binds_evidenced": true, "manager_binds_evidenced": true, "stockpiles_bind_evidenced": true, "cancel_suspended_announcements_evidenced": true, "auction_staggered_cadence_evidenced": true, "military_monthly_schedule_evidenced": true, "barrier_rendezvous_evidenced": false, "readiness_condition_evidenced": false, "wait_hold_rule_evidenced": false, "release_trigger_evidenced": false, "skew_tolerance_evidenced": false, "late_early_missing_handling_evidenced": false, "synchronisation_recording_evidenced": false}
const SURFACES := ["job_assignment_passes", "labour_workshop_scheduling", "hauling_route_planning", "military_schedule_rotation", "manager_order_processing", "periodic_cleanup_passes"]
const SYNCHRONISATION_FORMS := ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"]
const FORMS := ["synchronisation_census", "synchronisation_tuple", "barrier_wait_release", "skew_late_missing_boundary", "hazard_labelling", "synchronisation_surface"]
const VARIANTS := ["synchronised", "waiting_at_barrier", "released", "skewed", "late", "early", "missing_participant", "desynchronised", "no_synchronisation"]
const TRIGGERS := ["all_participants_ready", "phase_point_reached", "manual_order", "monthly_rotation", "cleanup_timer"]
const KINDS := ["barrier", "rendezvous", "simultaneous_start", "simultaneous_finish", "phase_lock", "none"]
static func reachable(surface: String, synchronisation_form: String) -> bool:
	if not SURFACES.has(surface) or not SYNCHRONISATION_FORMS.has(synchronisation_form):
		return false
	if surface == "periodic_cleanup_passes" and synchronisation_form == "readiness_condition":
		return false
	if surface == "hauling_route_planning" and synchronisation_form == "rendezvous_phase_point":
		return false
	return true
const HAZARDS := {
	"assignment_releases_before_readiness_settles": "repaired interim",
	"rotation_advances_ahead_of_squad": "repaired interim",
	"missing_worker_treated_as_late": "repaired interim",
	"release_from_unrowed_trigger": "repaired interim",
	"counted_ready_without_condition": "repaired interim",
	"wait_hold_invented": "repaired interim",
}
## Interim barrier: participants
## wait at the barrier until every
## expected participant is ready,
## then release is all-at-once;
## a participant who will never
## arrive is missing, stated as
## missing and never as late, and
## the group never releases early
## while anyone is still waiting.
static func barrier(expected: int, ready: int, missing: int) -> String:
	if expected <= 0 or ready < 0 or missing < 0 or ready > expected or missing > expected:
		return "refused"
	if missing > 0 and ready + missing >= expected:
		return "missing_participant_" + str(missing) + "_of_" + str(expected) + "_stated_never_late_never_released"
	if ready >= expected:
		return "released_all_at_once_" + str(ready) + "_of_" + str(expected) + "_ready_stated"
	return "waiting_at_barrier_" + str(ready) + "_of_" + str(expected) + "_ready_stated_never_released_early"
## Interim readiness: a participant
## counts as ready only when its
## rowed readiness condition is
## met; counting one ready without
## the condition is refused stated,
## never silently assumed.
static func readiness(condition_met: bool, counted_ready: bool) -> String:
	if counted_ready and not condition_met:
		return "readiness_refused_counted_ready_without_condition_stated"
	if condition_met:
		return "ready_condition_met_stated"
	return "not_ready_condition_unmet_stated_never_counted"
## Interim release: release fires
## only on a rowed trigger and only
## when every participant is ready;
## an unrowed trigger is refused
## and a rowed trigger with anyone
## unready keeps the group waiting,
## never released early.
static func release(trigger: String, all_ready: bool) -> String:
	if not TRIGGERS.has(trigger):
		return "release_refused_unrowed_trigger_stated"
	if not all_ready:
		return "waiting_at_barrier_release_" + trigger + "_held_not_all_ready_stated"
	return "released_on_" + trigger + "_all_at_once_stated"
## Interim wait/hold: a hold with
## no stated timeout waits and is
## stated as waiting, never as
## desynchronised; a hold past its
## stated timeout is abandoned
## stated, never silently released
## as if everyone had arrived.
static func wait_hold(waited_ticks: int, timeout_ticks: int) -> String:
	if waited_ticks < 0 or timeout_ticks < 0:
		return "refused"
	if timeout_ticks == 0:
		return "waiting_at_barrier_no_timeout_waited_" + str(waited_ticks) + "_ticks_stated_never_desynchronised"
	if waited_ticks >= timeout_ticks:
		return "hold_abandoned_timeout_" + str(timeout_ticks) + "_ticks_stated_never_released_as_complete"
	return "waiting_at_barrier_" + str(waited_ticks) + "_of_" + str(timeout_ticks) + "_ticks_stated"
## Interim skew: an offset inside
## the stated tolerance window,
## boundary included, counts as
## synchronised; outside it the
## participant is skewed, late when
## behind and early when ahead,
## never presented as synchronised.
static func skew(offset_ticks: int, tolerance_ticks: int) -> String:
	if tolerance_ticks < 0:
		return "refused"
	if absi(offset_ticks) <= tolerance_ticks:
		return "synchronised_offset_" + str(offset_ticks) + "_within_tolerance_" + str(tolerance_ticks) + "_stated"
	if offset_ticks > 0:
		return "skewed_late_offset_" + str(offset_ticks) + "_past_tolerance_" + str(tolerance_ticks) + "_stated_never_synchronised"
	return "skewed_early_offset_" + str(offset_ticks) + "_past_tolerance_" + str(tolerance_ticks) + "_stated_never_synchronised"
## Interim late/early/missing: the
## stated policy decides whether
## the group proceeds, waits,
## substitutes a participant or
## desynchronises, with missing
## kept strictly apart from late
## and desynchronised apart from
## no synchronisation at all.
static func late_missing(state: String, policy: String) -> String:
	if not ["late", "early", "missing_participant"].has(state):
		return "refused"
	if not ["proceed", "wait", "substitute", "desynchronise"].has(policy):
		return "refused"
	if state == "missing_participant" and policy == "wait":
		return "missing_participant_group_waits_stated_never_late"
	return state + "_group_" + policy + "_stated"
## Interim joining during release:
## a participant arriving while the
## group is releasing either joins
## the current cycle, waits for the
## next rendezvous, or is refused,
## exactly as stated, never folded
## in silently.
static func join_during_release(policy: String) -> String:
	match policy:
		"join_current":
			return "joins_current_cycle_stated"
		"wait_next":
			return "waits_for_next_rendezvous_stated_never_current"
		"refused":
			return "joining_refused_during_release_stated"
	return "refused"
## Interim boundary rows: absence
## of a barrier, a rendezvous, a
## readiness condition or any
## coordination at all is stated
## in words, never blank, and a
## surface with no synchronisation
## prints its no-synchronisation
## row explicitly.
static func boundary(event: String) -> String:
	match event:
		"no_barrier":
			return "no_barrier_absence_stated_never_blank"
		"no_rendezvous":
			return "no_rendezvous_absence_stated_never_blank"
		"no_readiness_condition":
			return "no_readiness_condition_absence_stated_never_blank"
		"missing_participant":
			return "missing_participant_stated_never_late"
		"no_synchronisation":
			return "no_synchronisation_kind_none_stated_never_desynchronised"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"synchronised":
			return "synchronised_stated_never_waiting_at_barrier"
		"waiting_at_barrier":
			return "waiting_at_barrier_stated_never_released"
		"released":
			return "released_stated_never_skewed"
		"skewed":
			return "skewed_stated_never_late"
		"late":
			return "late_stated_never_early"
		"early":
			return "early_stated_never_missing_participant"
		"missing_participant":
			return "missing_participant_stated_never_desynchronised"
		"desynchronised":
			return "desynchronised_stated_never_no_synchronisation"
		"no_synchronisation":
			return "no_synchronisation_stated_never_waiting_at_barrier"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"synchronisation_census":
			behaviour = "every surface job assignment passes labour and workshop scheduling hauling route planning military schedule rotation manager order processing and periodic cleanup passes crossed with every synchronisation form in the 70.63 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, periodic cleanup passes run on their timer with no participant readiness condition and hauling routes plan per job with no shared rendezvous or phase point, synchronised waiting-at-barrier released skewed late early missing-participant desynchronised and no-synchronisation variants kept distinct, no row inherits another fields and absence of a barrier a rendezvous or any coordination at all is stated never blank, a surface with no synchronisation prints its no-synchronisation row explicitly"
		"synchronisation_tuple":
			behaviour = "the full 70.63 synchronisation tuple prints per row interim citing the template and restating none, coordinating subjects synchronisation kind barrier rendezvous simultaneous-start simultaneous-finish phase-lock or none rendezvous or phase point readiness condition wait or hold rule release trigger skew or tolerance window late early or missing participant handling and synchronisation recording, coordinating subjects a scheduled job a worker a workshop queue a manager order a rotation phase or no coordinating subject at all exactly as rowed, neighbours redundancy dependency interruption feedback granularity measurement failure absence and provenance cited by label, absent fields stated in words, synchronised distinct from waiting-at-barrier waiting-at-barrier from released released from skewed skewed from late late from early early from missing-participant missing-participant from desynchronised desynchronised from no-synchronisation waiting-at-barrier from desynchronised"
		"barrier_wait_release":
			behaviour = "barrier rows state interim which subjects must coordinate whether a barrier rendezvous simultaneous start simultaneous finish or phase-lock applies at what rendezvous or phase point and what readiness condition each participant must meet before it counts as ready, participants wait at the barrier until every expected participant is ready and release is all-at-once on a rowed trigger only, an unrowed trigger is refused stated and a rowed trigger with anyone unready keeps the group waiting never released early, wait rows state who waits under what hold rule and whether the hold times out at a stated tick count is interrupted or is abandoned stated never silently released as complete, genuine job-list military alerts manager and stockpiles binds and the staggered auction cadence printed with these rows"
		"skew_late_missing_boundary":
			behaviour = "skew rows name interim the stated tolerance window with an offset inside it boundary included counting synchronised and an offset outside it skewed late when behind and early when ahead never presented as synchronised, late early and missing participant rows state whether the group proceeds waits substitutes a participant or desynchronises keeping missing strictly apart from late and desynchronised apart from no synchronisation, a participant arriving during release joins the current cycle waits for the next rendezvous or is refused exactly as stated, boundary rows state no barrier no rendezvous no readiness condition missing participant and no synchronisation in words never blank, save load and transfer preserve subjects kind phase point readiness wait release skew and handling or print the recomputation point so a reload neither releases early nor treats missing as late"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, an assignment pass releasing workers before job readiness settles a rotation phase advancing ahead of its squad members and a missing worker treated as late release from an unrowed trigger or a participant counted ready without its rowed readiness condition and wait or hold invented contrary to rows are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel and suspended announcements and the monthly military schedule printed with these rows and not ruled away, no synchronisation form collapsed and no quirk silently preserved fixed or presented as classic"
		"synchronisation_surface":
			behaviour = "each row states the subjects kind phase point readiness wait release skew handling or recording flag the full 70.63 tuple and synchronised waiting-at-barrier released skewed late early missing-participant desynchronised or no-synchronisation state interim where the row grants a surface, skewed is distinguishable from synchronised missing-participant from late and desynchronised from no-synchronisation, unrowed synchronisation shows no invented barrier, synchronised shows synchronised waiting-at-barrier shows waiting-at-barrier released shows released skewed shows skewed late shows late early shows early missing-participant shows missing-participant desynchronised shows desynchronised no-synchronisation shows no-synchronisation unknown shows unknown, no surface presents interim as classic skewed as synchronised missing as late or desynchronised as no-synchronisation, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "synchronisation_census": "synchronisation census interim as rowed, six surfaces nine synchronisation forms fifty-two reachable two impossible, none classic", "synchronisation_tuple": "synchronisation tuple interim as rowed, citing 70.63, none classic", "barrier_wait_release": "barrier wait and release interim as rowed, all ready all-at-once, none classic", "skew_late_missing_boundary": "skew late missing and boundary interim as rowed, missing never late, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "synchronisation_surface": "synchronisation surface interim as rowed, unknown never synchronised, none classic", "persistence": "persistence interim, subjects kind phase point readiness wait release skew handling and recording carried across pause save load retire transform transfer and re-judged on load, never early release, missing as late, unrowed trigger, ready without condition, invented hold, or desynchronised as none", "unknown_surface": "unknown surface interim, unknown synchronisation represented unknown, never shown as synchronised released or classic, unrowed synchronisation gets no invented barrier", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(release_before_ready: bool, rotation_ahead: bool, missing_as_late: bool, unrowed_trigger: bool, ready_without_condition: bool, hold_invented: bool) -> Dictionary:
	var flags: Array = []
	if release_before_ready:
		flags.append("assignment releases before readiness settles")
	if rotation_ahead:
		flags.append("rotation advances ahead of squad")
	if missing_as_late:
		flags.append("missing worker treated as late")
	if unrowed_trigger:
		flags.append("release from unrowed trigger")
	if ready_without_condition:
		flags.append("counted ready without condition")
	if hold_invented:
		flags.append("wait hold invented")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SYNCHRONISATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "synchronisation_forms": SYNCHRONISATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SYNCHRONISATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SYNCHRONISATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
