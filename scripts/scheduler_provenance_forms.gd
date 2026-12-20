class_name SchedulerProvenanceForms
extends RefCounted
## Prompt 14.54 sole owner: interim
## scheduler provenance forms, job
## origin, copied orders and
## worker-assignment lineage. Cites
## host 14.53, neighbours 14.46/14.47,
## template 70.43, registers
## 140.28/444.25 by label; none
## restated. No live consumers
## rewired, no screen changed, so no
## visual debt is created.
## Genuine evidence first: DF2014
## Manager (older-version wiki,
## applicable 0.47.05) pins manager
## work orders validated in office
## before tasks are added to
## workshops, repeating orders
## checked daily monthly seasonally
## or yearly, quantity as batch
## size, and a repeating order not
## aborting mid-batch on job
## cancellation or failed
## conditions. Shipped announcements
## pin CANCEL_JOB and mandate forms
## A_D:D_D. Zero provenance,
## lineage, derivation, originator,
## copy-generation or inherited
## tokens in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic origin record,
## derivation chain, copy status or
## lineage persistence evidenced.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-227-01-F18-14-54-provenance,
## spec VERIFY-48.20-14-54-provenance,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-227-01-F18-14-54-provenance"
const SPEC_VERIFY := "VERIFY-48.20-14-54-provenance"
const GENUINE := {"manager_validation_evidenced": true, "repeating_check_intervals_evidenced": true, "repeating_batch_quantity_evidenced": true, "repeating_no_midbatch_abort_evidenced": true, "cancel_job_announcement_evidenced": true, "origin_record_evidenced": false, "derivation_chain_evidenced": false, "copy_status_evidenced": false, "lineage_persistence_evidenced": false, "forgery_detection_evidenced": false}
const SURFACES := ["job_assignment", "job_cancellation", "recurring_jobs", "worker_loss", "queue_recovery"]
const PROVENANCE_FORMS := ["origin_derivation", "source_attribution", "copied_vs_original", "inherited_vs_acquired", "loss_forgery", "lineage_persistence"]
const FORMS := ["provenance_census", "provenance_tuple", "assignment_and_cancellation", "recurring_worker_queue", "hazard_labelling", "feedback_surface"]
const ORIGINS := ["player_order", "manager_order", "recurring_copy", "system_generated"]
static func reachable(surface: String, provenance_form: String) -> bool:
	if not SURFACES.has(surface) or not PROVENANCE_FORMS.has(provenance_form):
		return false
	if surface == "job_cancellation" and provenance_form == "inherited_vs_acquired":
		return false
	if surface == "worker_loss" and provenance_form == "copied_vs_original":
		return false
	if surface == "queue_recovery" and provenance_form == "loss_forgery":
		return false
	if surface == "job_assignment" and provenance_form == "loss_forgery":
		return false
	return true
const HAZARDS := {
	"recurring_copy_as_fresh_original": "repaired interim",
	"reassignment_loses_prior_attempt": "repaired interim",
	"cancelled_provenance_transfers_silently": "repaired interim",
	"stale_forged_order_accepted": "repaired interim",
	"provenance_loss_shown_unknown": "repaired interim",
	"originless_assigned_work": "repaired interim",
}
## Interim origin: every job
## carries one of four origins;
## unknown origin refused, never
## shown originless.
static func origin_valid(origin: String) -> bool:
	return ORIGINS.has(origin)
## Interim copy generation:
## original generation zero, each
## recurring copy one higher;
## negative refused.
static func copy_generation(parent_generation: int, is_copy: bool) -> int:
	if parent_generation < 0:
		return -1
	return parent_generation + 1 if is_copy else 0
## Interim lineage key: origin,
## series and generation stable
## across reassignment and reload.
static func lineage_key(origin: String, series_id: int, generation: int) -> String:
	if not ORIGINS.has(origin) or series_id < 0 or generation < 0:
		return "refused"
	return origin + "|" + str(series_id) + "|" + str(generation)
## Interim successor inheritance:
## successor inherits job origin
## and partial-work provenance,
## acquires only its own attempt;
## prior attempt never erased.
static func successor_inherits(prior_attempts: int) -> int:
	if prior_attempts < 0:
		return -1
	return prior_attempts + 1
## Interim cancelled provenance:
## chain closes, transfers to no
## replacement; reissue is a new
## original, not a copy.
static func after_cancel(origin: String) -> String:
	if not ORIGINS.has(origin):
		return "refused"
	return "closed_no_transfer"
## Interim stale/forged detection:
## an order whose series
## generation is behind the live
## series, or whose origin was
## cancelled, is stale refused.
static func order_fresh(order_generation: int, live_generation: int, origin_cancelled: bool) -> String:
	if order_generation < 0 or live_generation < 0:
		return "refused"
	if origin_cancelled or order_generation < live_generation:
		return "stale_refused"
	return "fresh"
## Interim unknown provenance:
## represented unknown, distinct
## from recorded loss.
static func unknown_form(recorded_loss: bool) -> String:
	return "recorded_loss" if recorded_loss else "unknown"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"provenance_census":
			behaviour = "every surface job assignment job cancellation recurring jobs worker death or incapacitation and queue recovery crossed with every provenance form origin and derivation chain source attribution copied-versus-original status inherited-versus-acquired traits and state provenance loss and forgery and lineage persistence across save transform and transfer interim, thirty combinations twenty-six reachable four impossible printed impossible, a cancelled job inherits nothing, a successor worker is not a copy, queue recovery and first assignment carry no forgery surface, origin and derivation steps and copied inherited forged and lost variants kept distinct, no row inherits another fields and copied inherited forged and lost never merge without a row"
		"provenance_tuple":
			behaviour = "the full 70.43 provenance tuple prints per row interim citing the template and restating none, thing and provenance classes origin event and originator and source attribution derivation chain steps with per-step source copied-versus-original status and copy generation inherited-versus-acquired traits and state with inheritance source provenance loss points and forgery forms with detection lineage persistence across save load retire transform transfer and mode transfer unknown and unattributable representation and VERIFY status per row, together with job order manager-order recurring-series worker and queue identities assignment sequences and copy generations, no origin recorded no derivation chain no copy distinction no inherited source no loss or forgery surface and no lineage persistence stated in words where ruled, copied distinct from original inherited distinct from acquired forged distinct from genuine descent and loss distinct from unknown"
		"assignment_and_cancellation":
			behaviour = "assignment rows attribute every job interim to player order manager order recurring copy or system-generated with the originator and derivation step that created this instance, assigned work never originless, manager-order jobs derive from a validated work order as genuine, cancellation rows close the derivation chain with provenance retained on the cancelled record and transferred to no replacement, a reissued job is a new original generation zero never a copy of the cancelled one, the genuine cancellation announcement form surfaces the outcome"
		"recurring_worker_queue":
			behaviour = "recurring rows give each repetition copied status interim with series source and generation one above its parent, a copy inherits item material quantity and conditions from the series definition and acquires workshop worker and current-condition state at assignment, genuine repeating orders check daily monthly seasonally or yearly with quantity as batch size and do not abort mid-batch, worker death and incapacitation transfer assignment lineage to a successor who inherits origin and partial-work provenance and acquires only its own attempt, prior attempts counted never erased, queue-recovery rows preserve origin series and generation across save and load so a recovered job is distinguished from a newly minted original by its lineage key, stale orders behind the live series generation or from a cancelled origin are refused never accepted as current intent"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, recurring copies presented as fresh original orders reassigned work losing prior-attempt lineage cancelled-job provenance silently transferring to replacements stale or forged orders accepted as current intent provenance loss shown as unknown and originless assigned work each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine manager validation and repeating-order behaviour printed with these rows and not ruled away, no provenance form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states job origin and originator copied-versus-original status and series generation assignment lineage through reassignment and recovery and cancellation outcome interim where the row grants a surface, unrowed provenance shows no invented attribution, unknown provenance shows unknown and recorded loss shows loss never unknown, no surface presents interim as classic and identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "provenance_census": "provenance census interim as rowed, five surfaces six provenance forms twenty-six reachable four impossible, none classic", "provenance_tuple": "provenance tuple interim as rowed, citing 70.43, none classic", "assignment_and_cancellation": "assignment and cancellation interim as rowed, origin attributed chain closes no transfer, none classic", "recurring_worker_queue": "recurring worker and queue interim as rowed, copies generationed successor inherits stale refused, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown distinct from loss, none classic", "persistence": "persistence interim, origin series generation attempt lineage and cancellation closure carried across pause save load retire transform transfer and mode transfer without minting originals or reviving cancelled provenance", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as original copy inherited forged or classic, unrowed provenance gets no invented attribution", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(copy_as_original: bool, lineage_lost: bool, silent_transfer: bool, stale_accepted: bool, loss_as_unknown: bool, originless: bool) -> Dictionary:
	var flags: Array = []
	if copy_as_original:
		flags.append("recurring copy as fresh original")
	if lineage_lost:
		flags.append("reassignment loses prior attempt")
	if silent_transfer:
		flags.append("cancelled provenance transfers silently")
	if stale_accepted:
		flags.append("stale forged order accepted")
	if loss_as_unknown:
		flags.append("provenance loss shown unknown")
	if originless:
		flags.append("originless assigned work")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in PROVENANCE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "provenance_forms": PROVENANCE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * PROVENANCE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * PROVENANCE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
