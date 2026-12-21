class_name SchedulerCustodyForms
extends RefCounted
## Prompt 14.67 sole owner: interim
## scheduler custody forms, holder
## and custody kind, acquisition,
## transfer/handover, loss/seizure,
## contested claim and reclaim.
## Cites host 14.66, neighbours
## 14.46/14.47, template 70.56,
## registers 140.41/444.38 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST and
## BUILDJOB binds add, cancel,
## promote, now, repeat, suspend
## and workshop profile, so a job
## can be queued, cancelled,
## repeated and suspended is
## evidenced; announcements pin
## CANCEL_JOB A_D:D_D and
## MOOD_BUILDING_CLAIMED. Research
## R1 (2026-12-20) pins the job
## auction: invisible postings,
## dwarves apply, checks every 100
## ticks staggered, heap cap 2000,
## highest value wins, labour and
## burrow hard filters, so one
## worker holding a job at a time
## is evidenced in outline. Zero
## custody, contested, handover,
## seizure or reclaim vocabulary
## for jobs in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20;
## SETUP_RECLAIM is embark reclaim,
## not job custody). No classic
## holder, custody kind,
## acquisition, transfer, loss,
## contest, reclaim or recording
## rule evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-240-01-F18-14-67-custody,
## spec VERIFY-61-01-F20-14-67-custody,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-240-01-F18-14-67-custody"
const SPEC_VERIFY := "VERIFY-61-01-F20-14-67-custody"
const GENUINE := {"joblist_buildjob_binds_evidenced": true, "cancel_job_announcements_evidenced": true, "job_auction_single_holder_outline_evidenced": true, "suspend_repeat_binds_evidenced": true, "holder_custodian_evidenced": false, "custody_kind_evidenced": false, "acquisition_mode_evidenced": false, "transfer_handover_evidenced": false, "loss_seizure_theft_evidenced": false, "contested_claim_resolution_evidenced": false, "reclaim_return_evidenced": false, "custody_recording_evidenced": false}
const SURFACES := ["queued_task", "timed_event", "recurring_schedule", "suspended_schedule", "due_task", "cancelled_schedule"]
const CUSTODY_FORMS := ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"]
const FORMS := ["custody_census", "custody_tuple", "acquisition_transfer", "loss_contest_reclaim", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["owned", "possessed", "carried", "stored", "claimed", "contested", "seized", "abandoned", "unheld", "no_custody"]
static func reachable(surface: String, custody_form: String) -> bool:
	if not SURFACES.has(surface) or not CUSTODY_FORMS.has(custody_form):
		return false
	if surface == "cancelled_schedule" and custody_form == "acquisition_mode":
		return false
	if surface == "suspended_schedule" and custody_form == "transfer_handover":
		return false
	return true
const HAZARDS := {
	"due_task_two_holders": "repaired interim",
	"recurring_held_by_none": "repaired interim",
	"cancelled_reclaims_slot": "repaired interim",
	"transfer_drops_or_duplicates": "repaired interim",
	"contest_unfavoured_or_never": "repaired interim",
	"reclaim_no_claim": "repaired interim",
}
## Interim acquisition: queueing
## gives custody to the queue,
## assignment to one worker only;
## a second holder is refused
## stated, never two holders.
static func acquire(current_holder: String, claimant: String, mode: String) -> String:
	if claimant == "" or not ["assignment", "queueing", "timing", "recurrence", "production"].has(mode):
		return "refused"
	if current_holder == "":
		return "acquired_by_" + claimant + "_via_" + mode
	if current_holder == claimant:
		return "already_held_by_" + claimant + "_stated"
	return "acquisition_refused_held_by_" + current_holder + "_contested_stated"
## Interim transfer: payload and
## timing move together exactly
## once, no neither/both interval;
## refusal or interruption leaves
## custody with the releaser stated.
static func transfer(releaser: String, receiver: String, receiver_accepts: bool, interrupted: bool) -> String:
	if releaser == "" or receiver == "" or releaser == receiver:
		return "refused"
	if interrupted:
		return "transfer_interrupted_custody_stays_" + releaser + "_stated"
	if not receiver_accepts:
		return "transfer_refused_custody_stays_" + releaser + "_stated"
	return "transferred_" + releaser + "_to_" + receiver + "_payload_timing_together"
## Interim loss: holder death or
## removal releases to the queue
## stated, cancellation closes
## custody and reclaims nothing,
## abandonment and seizure are
## distinct stated outcomes.
static func holder_loss(event: String, holder: String) -> String:
	if holder == "":
		return "refused"
	match event:
		"holder_died":
			return "released_to_queue_holder_died_stated"
		"holder_removed":
			return "released_to_queue_holder_removed_stated"
		"cancelled":
			return "custody_closed_cancelled_reclaims_nothing"
		"abandoned":
			return "abandoned_stated_unheld_never_owned"
		"seized":
			return "seized_stated_involuntary_never_voluntary"
		"timer_expired_unheld":
			return "expired_unheld_stated_no_holder_invented"
	return "refused"
## Interim contest: competing
## claimants resolve to the
## highest stated value, ties to
## the earliest claimant stated;
## losers are recorded, never
## silently dropped, and a former
## assignee reclaims only on a
## surviving claim.
static func contest(values: Array) -> String:
	if values.is_empty():
		return "refused"
	var best := 0
	for i in values.size():
		if int(values[i]) > int(values[best]):
			best = i
	return "contest_winner_" + str(best) + "_losers_recorded_" + str(values.size() - 1)
static func reclaim(surviving_claim: bool, cancelled: bool, substitute_offered: bool) -> String:
	if cancelled:
		return "reclaim_refused_cancelled_reclaims_nothing"
	if not surviving_claim:
		return "reclaim_refused_no_surviving_claim_stated"
	if substitute_offered:
		return "reclaimed_substitute_returned_stated_never_original"
	return "reclaimed_on_surviving_claim_stated"
## Interim recurring custody: the
## schedule itself holds custody
## between firings, never none;
## each firing hands one instance
## to one holder.
static func recurring_between_firings(pending_instances: int) -> String:
	if pending_instances < 0:
		return "refused"
	if pending_instances == 0:
		return "held_by_schedule_between_firings_stated"
	if pending_instances == 1:
		return "one_pending_instance_held_stated"
	return "refused_backlog_above_one_pending"
static func variant_state(variant: String) -> String:
	match variant:
		"owned":
			return "owned_settled_holder_stated"
		"possessed":
			return "possessed_stated_never_owned"
		"carried":
			return "carried_by_holder_stated"
		"stored":
			return "stored_in_queue_stated_never_carried"
		"claimed":
			return "claimed_stated_never_settled"
		"contested":
			return "contested_stated_never_resolved"
		"seized":
			return "seized_stated_never_voluntary"
		"abandoned":
			return "abandoned_stated_distinct_unheld"
		"unheld":
			return "unheld_stated_no_holder_invented"
		"no_custody":
			return "no_custody_no_holder_invented"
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
		"custody_census":
			behaviour = "every surface queued task timed event recurring schedule suspended schedule due task and cancelled schedule crossed with every custody form in the 70.56 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, a cancelled schedule acquires no new custody and a suspended schedule transfers nothing until unsuspended, owned possessed carried stored claimed contested seized abandoned unheld and no-custody variants kept distinct, no row inherits another fields and unheld and no-custody rows print distinct from abandoned or merely unrecorded"
		"custody_tuple":
			behaviour = "the full 70.56 custody tuple prints per row interim citing the template and restating none, held subject holder and custodian custody kind owned possessed carried worn stored claimed held-in-trust contested or abandoned acquisition mode transfer and handover trigger loss seizure and theft contested-claim resolution reclaim and return and custody recording, neighbours identity aggregation precedence failure provenance equivalence selection topology authority obligation risk cost capacity reversibility representation and dependency cited by label, together with task event timer schedule assignee queue and controlling session, no subject no holder no kind no acquisition no transfer no loss no contest no reclaim and no recording ruling stated in words where ruled, owned distinct from possessed carried distinct from stored claimed distinct from contested seized distinct from abandoned unheld distinct from no-custody"
		"acquisition_transfer":
			behaviour = "acquisition rows state interim queueing gives custody to the queue timing to the timer recurrence to the schedule and assignment to exactly one worker with a second holder refused contested stated, mode named assignment queueing timing recurrence or production with the exact change moment, transfer rows state becoming due hands one instance to one holder suspension holds custody with the schedule reassignment moves payload and timing together exactly once with no neither or both interval and refusal or interruption leaves custody with the releaser stated, genuine job-list build-job suspend and repeat binds and the auction single-holder outline printed with these rows"
		"loss_contest_reclaim":
			behaviour = "loss rows state interim holder death or removal releases the task to the queue stated cancellation closes custody and reclaims nothing abandonment and seizure are distinct stated outcomes and a timer expiring unheld invents no holder, container and contents and subject and successor each carry their own holder where they diverge, contested rows resolve competing queues or assignees to the highest stated value ties to the earliest claimant with losers recorded never dropped, reclaim rows allow a former assignee only on a surviving claim with a substitute returned stated never as the original and refusal leaving custody unchanged, transfer after contest and reclaim after seizure are rowed change events, save load and transfer preserve the tuple or print the recomputation point including re-judging on load"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, one due task executed by two holders a recurring schedule held by none between firings and a cancelled task reclaiming its slot are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, transfer dropping duplicating or silently reassigning subject or contents contest resolved for an unfavoured claimant or never and reclaim with no rowed claim likewise repaired, genuine binds and cancel announcements printed with these rows and not ruled away, no custody form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the subject holder kind acquisition pending transfer contest and reclaim right the full 70.56 tuple and owned possessed carried stored claimed contested seized abandoned unheld or no-custody state interim where the row grants a surface, unrowed custody shows no invented holder, owned shows owned possessed shows possessed carried shows carried stored shows stored claimed shows claimed contested shows contested seized shows seized abandoned shows abandoned unheld shows unheld no-custody shows no-custody unknown shows unknown, no surface presents interim as classic possessed or carried as owned claimed as settled contested as resolved seized as voluntary or abandoned unheld and no-custody as one another, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "custody_census": "custody census interim as rowed, six surfaces nine custody forms fifty-two reachable two impossible, none classic", "custody_tuple": "custody tuple interim as rowed, citing 70.56, none classic", "acquisition_transfer": "acquisition and transfer interim as rowed, one holder payload timing together, none classic", "loss_contest_reclaim": "loss contest and reclaim interim as rowed, release stated losers recorded surviving claim only, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never owned, none classic", "persistence": "persistence interim, subject holder kind acquisition transfer loss contest reclaim and recording carried across pause save load retire transform transfer and re-judged on load, never two holders, held by none between firings, reclaiming a cancelled slot, dropping or duplicating on transfer, resolving contest unfavoured or reclaiming without claim", "unknown_surface": "unknown surface interim, unknown custody represented unknown, never shown as owned settled resolved or classic, unrowed custody gets no invented holder", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(two_holders: bool, held_by_none: bool, cancelled_reclaims: bool, transfer_drops: bool, contest_unfavoured: bool, reclaim_no_claim: bool) -> Dictionary:
	var flags: Array = []
	if two_holders:
		flags.append("due task two holders")
	if held_by_none:
		flags.append("recurring held by none")
	if cancelled_reclaims:
		flags.append("cancelled reclaims slot")
	if transfer_drops:
		flags.append("transfer drops or duplicates")
	if contest_unfavoured:
		flags.append("contest unfavoured or never")
	if reclaim_no_claim:
		flags.append("reclaim no claim")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CUSTODY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "custody_forms": CUSTODY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CUSTODY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CUSTODY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
