class_name SchedulerReversibilityForms
extends RefCounted
## Prompt 14.63 sole owner: interim
## scheduler reversibility forms,
## job/order cancellation undo,
## work-started point of no return,
## queue restoration and redo.
## Cites host 14.62, neighbours
## 14.46/14.47, template 70.52,
## registers 140.37/444.34 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins DESIGNATE_UNDO
## on x, a designation-mode undo,
## not a job-cancellation undo;
## D_JOBLIST and BUILDJOB add
## cancel promote now repeat
## suspend workshop-profile binds;
## announcements pin CANCEL_JOB
## and DIG_CANCEL_WARM/DAMP
## A_D:D_D. Research R1
## (2026-12-20) pins suspended
## construction staying suspended
## until manual unsuspend with no
## automatic retest, burrow
## cancel-loop immediate
## re-eligibility, manager
## work-order jobs cancelled in a
## workshop re-queued to a
## workshop, and displaced
## do-it-now jobs not cancelled.
## Zero redo, rollback, restore or
## job-undo vocabulary in genuine
## interface, d_init, init and
## announcements text beyond
## DESIGNATE_UNDO and a graphics
## redo-a-tile comment (grep
## verified 2026-12-20). No classic
## cancellation undo window,
## queue-position restore,
## work-started point of no
## return, redo identity, labour
## re-enable resurrection or
## reserved-material restore rule
## evidenced, and no invented
## classic undo behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-236-01-F18-14-63-reversibility,
## spec VERIFY-57.20-14-63-reversibility,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-236-01-F18-14-63-reversibility"
const SPEC_VERIFY := "VERIFY-57.20-14-63-reversibility"
const UNDO_WINDOW_TICKS := 1200
const GENUINE := {"designate_undo_x_evidenced": true, "buildjob_cancel_suspend_repeat_evidenced": true, "cancel_job_announcements_evidenced": true, "suspended_construction_manual_unsuspend_evidenced": true, "manager_cancelled_requeued_evidenced": true, "job_cancellation_undo_evidenced": false, "queue_position_restore_evidenced": false, "work_started_point_of_no_return_evidenced": false, "redo_identity_evidenced": false, "labour_reenable_resurrection_evidenced": false, "reserved_material_restore_evidenced": false}
const SURFACES := ["job_order_queueing", "job_cancellation_suspension", "worker_assignment", "labour_enabling_disabling", "order_completion"]
const REVERSIBILITY_FORMS := ["reversible_subject", "reversal_mode", "point_of_no_return", "reversal_window", "reverser", "restoration_exactness", "retained_effects", "partial_reversal", "reversal_of_reversal", "reversal_recording"]
const FORMS := ["reversibility_census", "reversibility_tuple", "queue_cancel_suspend", "worker_labour_completion", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["reversible", "irreversible", "partially_reversible", "compensated", "restored", "redo", "expired_window", "no_reversal"]
static func reachable(surface: String, reversibility_form: String) -> bool:
	if not SURFACES.has(surface) or not REVERSIBILITY_FORMS.has(reversibility_form):
		return false
	if surface == "order_completion" and reversibility_form == "reversal_window":
		return false
	if surface == "order_completion" and reversibility_form == "reversal_of_reversal":
		return false
	return true
const HAZARDS := {
	"cancelled_restored_ahead_moved_up": "repaired interim",
	"labour_reenable_resurrects_cancelled": "repaired interim",
	"completed_redone_products_remain_twice": "repaired interim",
	"restore_duplicates_reserved_materials": "repaired interim",
	"compensated_shown_exactly_restored": "repaired interim",
	"expired_window_shown_reversible": "repaired interim",
}
## Interim undo window: cancelling
## a not-yet-started job may be
## undone inside the stated window
## restoring the same job; work
## started or materials consumed
## is the point of no return and
## only compensation remains,
## never an exact restore.
static func undo_cancel(ticks_since_cancel: int, work_started: bool, materials_consumed: bool) -> String:
	if ticks_since_cancel < 0:
		return "refused"
	if materials_consumed:
		return "irreversible_materials_consumed_compensation_only"
	if work_started:
		return "irreversible_work_started_compensation_only"
	if ticks_since_cancel > UNDO_WINDOW_TICKS:
		return "expired_window_reissue_as_new_job"
	return "restored_same_job_exact"
static func window_state(elapsed_ticks: int) -> String:
	if elapsed_ticks < 0:
		return "refused"
	if elapsed_ticks <= UNDO_WINDOW_TICKS:
		return "reversible_window_remaining_" + str(UNDO_WINDOW_TICKS - elapsed_ticks)
	return "expired_window"
## Interim queue restore: a job
## restored after entries
## legitimately moved up goes
## behind those entries, stated
## approximate, never ahead of
## them; with none moved up the
## exact prior position returns.
static func restore_position(prior_position: int, queue_length: int, moved_up: int) -> String:
	if prior_position < 0 or queue_length < 0 or moved_up < 0 or prior_position > queue_length:
		return "refused"
	if moved_up == 0:
		return "restored_exact_position_" + str(prior_position)
	var pos := mini(prior_position + moved_up, queue_length)
	return "restored_approximate_position_" + str(pos) + "_behind_moved_up_" + str(moved_up)
## Interim suspension: genuine
## manual unsuspend resumes the
## same job with its reserved
## materials still reserved once,
## never recreated and never
## duplicated by the restore.
static func resume_suspended(suspended: bool, reserved_materials: int) -> String:
	if reserved_materials < 0:
		return "refused"
	if not suspended:
		return "refused_not_suspended"
	return "resumed_same_job_reserved_" + str(reserved_materials) + "_once"
static func restore_reservations(reserved_before: int, already_reserved: int) -> String:
	if reserved_before < 0 or already_reserved < 0 or already_reserved > reserved_before:
		return "refused"
	return "reserved_total_" + str(reserved_before) + "_added_" + str(reserved_before - already_reserved)
## Interim worker unassign: the
## prior assignee returns only if
## still eligible, labour and
## travel already spent are
## retained stated, and a partial
## reassignment names its split.
static func unassign(prior_eligible: bool, labour_spent: int, travel_spent: int) -> String:
	if labour_spent < 0 or travel_spent < 0:
		return "refused"
	if prior_eligible:
		return "prior_assignee_restored_retained_labour_" + str(labour_spent) + "_travel_" + str(travel_spent)
	return "no_prior_assignee_retained_labour_" + str(labour_spent) + "_travel_" + str(travel_spent)
static func partial_restore(total_jobs: int, restored_jobs: int) -> String:
	if total_jobs < 0 or restored_jobs < 0 or restored_jobs > total_jobs:
		return "refused"
	if restored_jobs == total_jobs:
		return "restored_all_" + str(total_jobs)
	return "partially_restored_" + str(restored_jobs) + "_remaining_" + str(total_jobs - restored_jobs)
## Interim labour toggle:
## re-enabling a labour permits
## future assignment only; jobs
## cancelled by disabling stay
## cancelled stated, never
## silently resurrected.
static func labour_reenable(cancelled_by_disabling: int) -> String:
	if cancelled_by_disabling < 0:
		return "refused"
	return "future_assignment_only_cancelled_stay_cancelled_" + str(cancelled_by_disabling)
## Interim redo: a completed order
## is only re-issued as a new job;
## its products remain exactly
## once, consumed materials are
## not returned, and redo is
## never the same order again.
static func redo_completed(products: int, materials_consumed: int) -> String:
	if products < 0 or materials_consumed < 0:
		return "refused"
	return "reissued_new_job_products_retained_once_" + str(products) + "_materials_not_returned_" + str(materials_consumed)
static func double_reversal(already_reversed: bool) -> String:
	return "refused_already_reversed" if already_reversed else "reversed_once_recorded"
static func exactness(compensated: bool, exact: bool) -> String:
	if compensated and exact:
		return "refused_compensated_is_not_exact"
	if exact:
		return "exactly_restored"
	if compensated:
		return "compensated_not_restored"
	return "no_reversal_stated"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"reversibility_census":
			behaviour = "every surface job and order queueing job cancellation and suspension worker assignment labour enabling and disabling and order completion crossed with every reversibility form subject mode point of no return window reverser exactness retained effects partial reversal reversal of reversal and recording interim, fifty combinations forty-eight reachable two impossible printed impossible, a completed order carries no reversal window and no reversal of reversal so those are impossible there, reversible irreversible partially reversible compensated restored redo expired window and no reversal variants kept distinct, no row inherits another fields and no-reversal rows print with no mode window or reverser invented"
		"reversibility_tuple":
			behaviour = "the full 70.52 reversibility tuple prints per row interim citing the template and restating none, subject citing identity and ownership mode citing failure and causality point of no return citing round 45 boundary and lifecycle window citing time reverser citing rounds 52 authority and 53 obligation exactness citing persistence determinism and provenance retained effects citing causality round 55 cost and round 54 risk partial reversal citing round 56 capacity and failure reversal of reversal citing causality and time recording citing provenance and persistence across save load retire transform transfer unknown and unmapped reversibility and VERIFY per row, together with job order queue position worker reserved material workshop and record identities, no subject no mode no point of no return no window no reverser no exactness no retained effects no partial reversal no redo and no record stated in words where ruled, compensated distinct from exactly restored expired window distinct from reversible redo distinct from restored"
		"queue_cancel_suspend":
			behaviour = "job and order queueing rows state interim a queued entry withdrawn and restored inside the stated window to its exact prior position only when no entry legitimately moved up, otherwise behind the moved up entries stated approximate never ahead of them, the player as reverser, job cancellation rows state the undo window with work started or materials consumed as the point of no return beyond which only compensation remains, suspension rows state genuine manual unsuspend resuming the same job never recreated with reserved materials still reserved exactly once, genuine designation undo on x printed as designation only never a job undo"
		"worker_labour_completion":
			behaviour = "worker assignment rows state interim unassigning restoring the prior assignee only if still eligible with labour and travel already spent retained stated and partial reassignment naming its split, labour rows state re-enabling permitting future assignment only with jobs cancelled by disabling staying cancelled never silently resurrected, order completion rows state a completed order only re-issued as a new job with products retained exactly once consumed materials not returned and skill products and records retained, reversing refusing expiring partially reversing compensating restoring redoing and recording are rowed change events with named actors and subjects, double reversal refused explicitly, save load retire transform transfer preserve the tuple or print the recomputation point, joint changes compose row by row stating order and intermediate queue state"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a cancelled job restored ahead of entries that legitimately moved up re-enabling a labour silently resurrecting cancelled jobs a completed order redone while its products also remain twice and reserved materials duplicated by a queue restore are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, compensated shown exactly restored and expired window shown reversible likewise repaired, genuine designation undo buildjob cancel suspend repeat cancel announcements manual unsuspend and manager requeue printed with these rows and not ruled away, no reversibility form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job or order queue position assignee reserved materials mode exactness and window the full 70.52 tuple and reversible irreversible partially reversible compensated restored redo expired window or no reversal state interim where the row grants a surface, unrowed reversibility shows no invented undo window or restore, reversible shows reversible irreversible shows irreversible compensated shows compensated restored shows restored redo shows redo expired shows expired no-reversal shows no-reversal unknown shows unknown, no surface presents interim as classic compensated as exactly restored expired window as reversible or unmapped reversibility as a general undo, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "reversibility_census": "reversibility census interim as rowed, five surfaces ten reversibility forms forty-eight reachable two impossible, none classic", "reversibility_tuple": "reversibility tuple interim as rowed, citing 70.52, none classic", "queue_cancel_suspend": "queue cancel and suspend interim as rowed, window point of no return same job, none classic", "worker_labour_completion": "worker labour and completion interim as rowed, retained spent stay cancelled reissue, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never general undo, none classic", "persistence": "persistence interim, subject mode window exactness retained effects and state carried across pause save load retire transform transfer, never reviving expired windows resurrecting cancelled jobs or duplicating reservations and products", "unknown_surface": "unknown surface interim, unknown reversibility represented unknown, never shown as reversible restored redo or classic, unrowed reversibility gets no invented undo", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(restored_ahead_moved_up: bool, labour_resurrects_cancelled: bool, redo_products_twice: bool, restore_duplicates_reservations: bool, compensated_shown_exact: bool, expired_shown_reversible: bool) -> Dictionary:
	var flags: Array = []
	if restored_ahead_moved_up:
		flags.append("cancelled restored ahead moved up")
	if labour_resurrects_cancelled:
		flags.append("labour reenable resurrects cancelled")
	if redo_products_twice:
		flags.append("completed redone products remain twice")
	if restore_duplicates_reservations:
		flags.append("restore duplicates reserved materials")
	if compensated_shown_exact:
		flags.append("compensated shown exactly restored")
	if expired_shown_reversible:
		flags.append("expired window shown reversible")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in REVERSIBILITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "reversibility_forms": REVERSIBILITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * REVERSIBILITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * REVERSIBILITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
