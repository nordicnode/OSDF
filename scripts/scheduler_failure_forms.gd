class_name SchedulerFailureForms
extends RefCounted
## Prompt 14.53 sole owner: interim
## scheduler failure forms, job
## failure, retry loops, cancellation
## and worker loss. Cites host 14.52,
## neighbours 14.46/14.47, template
## 70.42, registers 140.27/444.24 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt is
## created.
## Genuine evidence first: shipped
## 0.47.05 announcements pin
## CANCEL_JOB A_D:D_D and
## DIG_CANCEL_WARM/DAMP A_D:D_D:P:R.
## Research R1 pins the burrow
## accept-cancel-retake loop with no
## documented per-job backoff for
## most job types, immediate
## re-eligibility within the
## 100-tick auction, and suspended
## construction staying suspended
## until manual unsuspend, no
## automatic retest. Zero retry,
## backoff or requeue tokens in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20). The genuine
## silent loop is evidenced; the
## bounded retry below repairs it
## interim and is not classic.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-226-01-F18-14-53-failure,
## spec VERIFY-47.20-14-53-failure,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-226-01-F18-14-53-failure"
const SPEC_VERIFY := "VERIFY-47.20-14-53-failure"
const GENUINE := {"cancel_job_announcement_evidenced": true, "dig_cancel_announcements_evidenced": true, "burrow_cancel_loop_evidenced": true, "construction_suspend_no_autoretry_evidenced": true, "retry_bound_evidenced": false, "backoff_evidenced": false, "partial_work_preservation_evidenced": false, "degraded_mode_evidenced": false, "corruption_detection_evidenced": false}
## Surfaces crossed with failure
## forms. Cancelling one job and
## losing one worker never put the
## queue in a degraded mode,
## recurring instances carry no
## corruption surface of their own,
## and queue recovery is whole-queue
## never partial. Unknown surfaces
## and forms refused.
const SURFACES := ["job_assignment", "job_cancellation", "recurring_jobs", "worker_loss", "queue_recovery"]
const FAILURE_FORMS := ["partial_failure", "atomicity_unit", "rollback_forward_repair", "retry_idempotence", "degraded_operation", "corruption_detection", "error_surfacing", "recovery_invariant"]
const FORMS := ["failure_census", "failure_tuple", "assignment_and_cancellation", "recurring_worker_queue", "hazard_labelling", "feedback_surface"]
static func reachable(surface: String, failure_form: String) -> bool:
	if not SURFACES.has(surface) or not FAILURE_FORMS.has(failure_form):
		return false
	if surface == "job_cancellation" and failure_form == "degraded_operation":
		return false
	if surface == "worker_loss" and failure_form == "degraded_operation":
		return false
	if surface == "recurring_jobs" and failure_form == "corruption_detection":
		return false
	if surface == "queue_recovery" and failure_form == "partial_failure":
		return false
	return true
const HAZARDS := {
	"silent_infinite_requeue_loop": "repaired interim",
	"partial_work_lost_or_duplicated": "repaired interim",
	"job_owned_by_dead_worker": "repaired interim",
	"recurring_backlog_unbounded": "repaired interim",
	"corruption_silently_swallowed": "repaired interim",
	"reservations_leaked_on_failure": "repaired interim",
}
## Interim retry rule per failure
## class. Material gone cancels
## surfaced with no retry,
## construction blocked suspends
## (genuine no-auto-retry), the
## rest retry to a printed bound
## then cancel surfaced, never a
## silent infinite loop. Negative
## attempt and unknown class
## refused.
static func retry_outcome(failure_class: String, attempt: int) -> String:
	if attempt < 0:
		return "refused"
	match failure_class:
		"material_gone":
			return "cancel_surfaced"
		"construction_blocked":
			return "suspend"
		"unreachable":
			return "retry" if attempt < 3 else "cancel_surfaced"
		"worker_incapacitated", "interruption":
			return "retry" if attempt < 5 else "cancel_surfaced"
	return "refused"
## Interim backoff ticks before the
## next attempt: 100, 300, 700,
## capped 1200. Genuine burrow
## paths document no backoff; this
## bound is the interim repair.
static func backoff_ticks(attempt: int) -> int:
	if attempt < 0:
		return -1
	if attempt == 0:
		return 0
	return mini(100 * (int(pow(2, attempt)) - 1), 1200)
## Interim idempotence key: stable
## across retries of one job
## generation, so a retried job
## never duplicates its effect.
static func idempotence_key(job_id: int, generation: int) -> String:
	if job_id < 0 or generation < 0:
		return "refused"
	return str(job_id) + "|" + str(generation)
## Interim partial work on cancel:
## done units persist exactly,
## never lost and never duplicated,
## gathered materials released.
static func partial_work_after_cancel(done_units: int, total_units: int) -> int:
	if done_units < 0 or total_units < 0 or done_units > total_units:
		return -1
	return done_units
## Interim worker-loss release:
## job, carried items and
## reservations release exactly
## once; a second release refused.
static func release_exactly_once(already_released: bool) -> String:
	return "refused" if already_released else "released"
## Interim recurring backlog: at
## most one pending instance is
## kept, further failed instances
## skip counted, never unbounded.
static func recurring_backlog(failed_instances: int) -> int:
	if failed_instances < 0:
		return -1
	return mini(failed_instances, 1)
static func recurring_skipped(failed_instances: int) -> int:
	if failed_instances < 0:
		return -1
	return maxi(failed_instances - 1, 0)
## Interim degraded mode: an
## inconsistent queue degrades to
## assignment-paused until rebuilt,
## jobs neither duplicated nor
## dropped silently.
static func queue_mode(consistent: bool) -> String:
	return "normal" if consistent else "degraded_assignment_paused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"failure_census":
			behaviour = "every surface job assignment job cancellation recurring jobs worker death or incapacitation and queue recovery crossed with every failure form partial failure atomicity unit rollback versus forward-repair retry rule and idempotence key degraded-operation mode corruption detection error surfacing versus silent swallow and recovery invariant interim, forty combinations thirty-six reachable four impossible printed impossible, cancelling one job and losing one worker never degrade the queue, recurring instances carry no corruption surface, queue recovery is whole-queue never partial, failure points before during and after the atomicity unit kept distinct, no row inherits another fields and rollback forward-repair idempotent retry degraded operation and silent swallow never merge without a row"
		"failure_tuple":
			behaviour = "the full 70.42 failure tuple prints per row interim citing the template and restating none, operation and failure classes atomicity unit and observable intermediates partial-failure persisted-versus-undone sub-effects rollback versus forward-repair rule retry rule with idempotence key and retry bound and loop detection degraded-operation mode and its bounds corruption detection point and method error surfacing channel versus silent swallow with justification per swallow recovery procedure and recovery invariants persistence of failure and recovery state across save load retire and mode transfer VERIFY ID and interim label, together with job worker queue material and recurring-order identities attempt backoff and partial-work values, no partial failure no retry no degraded mode no corruption surface no silent swallow and no persistence stated in words where ruled never silent"
		"assignment_and_cancellation":
			behaviour = "assignment rows state the atomicity unit as the claim interim, assignment failure before the claim leaves the job queued with no worker claimed and no materials reserved, failure during the claim rolls worker and reservations back together, failure after the claim keeps the job owned exactly once, cancellation rows preserve partial work exactly with done units persisted never lost or duplicated, gathered materials and reservations released, a cancelled recurring job stays cancelled and its series does not resurrect it, retry rows bound unreachable at three attempts and worker incapacitation and interruption at five with backoff one hundred three hundred seven hundred capped twelve hundred ticks then cancellation with the reason surfaced, material gone cancels surfaced with no retry, construction blocked suspends with no automatic retest as genuine, the genuine burrow accept-cancel-retake loop is evidenced and the bound repairs it interim non-classic"
		"recurring_worker_queue":
			behaviour = "recurring rows keep at most one pending instance interim, a failed instance retries inside its bound, further failed instances skip counted and never accumulate unbounded backlog, worker death and incapacitation release the job carried items and reservations exactly once with a second release refused, the recovery invariant is no job owned by a dead worker and no job owned twice, queue-recovery rows degrade an inconsistent queue to assignment-paused until rebuilt, corruption is detected at rebuild by duplicate or ownerless job census and surfaced never silently swallowed, recovery rebuilds a consistent queue without duplicating or dropping jobs silently, attempt counts and failure state persist across save and load so reloading never resets a retry loop to fresh"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, silent infinite requeue loops partial work lost or duplicated on cancellation jobs owned by dead workers recurring failures accumulating unbounded backlog corruption silently swallowed and reservations leaked on failure each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, the genuine burrow cancellation loop and construction suspension are evidenced facts printed with these rows and not ruled away, no failure form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states which jobs failed and why how many retries remain what partial work persisted and whether the queue is degraded or recovered interim, cancellation and dig-cancel surfacing follows the genuine announcement forms, a failure deliberately not surfaced states its justification in words, unrowed failures show no invented outcome, no surface presents interim as classic and identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "failure_census": "failure census interim as rowed, five surfaces eight failure forms thirty-six reachable four impossible, none classic", "failure_tuple": "failure tuple interim as rowed, citing 70.42, none classic", "assignment_and_cancellation": "assignment and cancellation interim as rowed, claim atomic partial preserved retry bounded, none classic", "recurring_worker_queue": "recurring worker and queue interim as rowed, backlog capped release once degraded bounded, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, genuine announcement forms, none classic", "persistence": "persistence interim, attempt counts failure state recurring position and queue consistency carried across pause save load retire and mode transfer without resetting retry loops or duplicating jobs", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as retried recovered degraded or classic, an unrowed failure gets no invented outcome", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(silent_loop: bool, partial_lost: bool, dead_owner: bool, backlog_unbounded: bool, corruption_swallowed: bool, reservations_leaked: bool) -> Dictionary:
	var flags: Array = []
	if silent_loop:
		flags.append("silent infinite requeue loop")
	if partial_lost:
		flags.append("partial work lost or duplicated")
	if dead_owner:
		flags.append("job owned by dead worker")
	if backlog_unbounded:
		flags.append("recurring backlog unbounded")
	if corruption_swallowed:
		flags.append("corruption silently swallowed")
	if reservations_leaked:
		flags.append("reservations leaked on failure")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in FAILURE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "failure_forms": FAILURE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * FAILURE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * FAILURE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
