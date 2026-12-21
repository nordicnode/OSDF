class_name SchedulerIdentityForms
extends RefCounted
## Prompt 14.64 sole owner: interim
## scheduler identity forms, job
## and order bearer through
## interruption, reissue duplicates
## and wrong-worker or material
## binding. Cites host 14.63,
## neighbours 14.46/14.47,
## template 70.53, prompt 70.29,
## registers 140.38/444.35 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST and
## BUILDJOB add cancel name
## promote now repeat suspend
## workshop-profile binds;
## announcements pin CANCEL_JOB
## A_D:D_D. The only identity
## vocabulary in shipped interface
## is adventure A_ASSUME_IDENTITY
## new none name origin profession
## worship binds, not job or order
## identity. Research R1
## (2026-12-20) pins the job
## auction where application value
## differs per worker, labour as a
## hard gate, suspended
## construction staying suspended
## until manual unsuspend, and
## manager work-order jobs
## cancelled in a workshop
## re-queued to a workshop. Zero
## duplicate, bearer, same-job or
## job-recognition vocabulary in
## genuine interface, d_init, init
## and announcements text beyond
## the adventure binds (grep
## verified 2026-12-20). No classic
## job bearer, identical-job
## marks, resumed-versus-copy
## recognition, reissue duplicate
## ruling, mistaken-binding
## marking or identity loss and
## transfer rule evidenced, and no
## invented classic identity
## behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-237-01-F18-14-64-identity,
## spec VERIFY-58.20-14-64-identity,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-237-01-F18-14-64-identity"
const SPEC_VERIFY := "VERIFY-58.20-14-64-identity"
const GENUINE := {"joblist_buildjob_binds_evidenced": true, "cancel_job_announcements_evidenced": true, "adventure_assume_identity_binds_evidenced": true, "suspended_manual_unsuspend_evidenced": true, "manager_cancelled_requeued_evidenced": true, "job_bearer_evidenced": false, "identical_job_marks_evidenced": false, "resumed_vs_copy_recognition_evidenced": false, "reissue_duplicate_ruling_evidenced": false, "mistaken_binding_marking_evidenced": false, "identity_loss_transfer_evidenced": false}
const SURFACES := ["job_order_queueing", "job_cancellation_suspension", "worker_assignment", "labour_enabling_disabling", "order_completion"]
const IDENTITY_FORMS := ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"]
const FORMS := ["identity_census", "identity_tuple", "queue_cancel_suspend", "worker_labour_completion", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["same", "duplicate", "copy", "mistaken", "recognised", "unrecognised", "transferred", "lost", "no_identity"]
static func reachable(surface: String, identity_form: String) -> bool:
	if not SURFACES.has(surface) or not IDENTITY_FORMS.has(identity_form):
		return false
	if surface == "labour_enabling_disabling" and identity_form == "duplicates_copies":
		return false
	if surface == "order_completion" and identity_form == "continuity_through_change":
		return false
	return true
const HAZARDS := {
	"resumed_duplicated_alongside_reissue": "repaired interim",
	"wrong_worker_bound_to_job": "repaired interim",
	"wrong_material_bound_to_job": "repaired interim",
	"cancelled_completes_through_copy": "repaired interim",
	"completed_recognised_as_queued": "repaired interim",
	"duplicate_shown_as_same_bearer": "repaired interim",
}
## Interim minting: each queued job
## or order mints one bearer with
## a distinct identity number;
## two identical queued jobs share
## marks but never a bearer, so
## they are two jobs stated, never
## merged as one.
static func mint(bearer_id: int) -> String:
	if bearer_id < 0:
		return "refused"
	return "bearer_" + str(bearer_id) + "_marks_type_material_station"
static func distinguish(id_a: int, id_b: int, same_marks: bool) -> String:
	if id_a < 0 or id_b < 0:
		return "refused"
	if id_a == id_b:
		return "same_bearer_" + str(id_a)
	if same_marks:
		return "distinct_bearers_identical_marks_" + str(id_a) + "_" + str(id_b)
	return "distinct_bearers_distinct_marks_" + str(id_a) + "_" + str(id_b)
## Interim split and merge:
## splitting ends the parent
## bearer and mints stated child
## bearers; merging ends both
## parents and mints one successor,
## never silently continuing one
## parent as if nothing changed.
static func split_job(parent_id: int, parts: int) -> String:
	if parent_id < 0 or parts < 2:
		return "refused"
	return "parent_" + str(parent_id) + "_ended_children_" + str(parts)
static func merge_jobs(id_a: int, id_b: int) -> String:
	if id_a < 0 or id_b < 0 or id_a == id_b:
		return "refused"
	return "parents_" + str(id_a) + "_" + str(id_b) + "_ended_successor_minted"
## Interim suspension and reissue:
## suspension preserves the bearer
## and resumption is recognised as
## the same job, never a copy; a
## reissue while the original is
## live is a duplicate counted
## once stated, and a reissue
## after cancellation is a new
## bearer successor, never the
## cancelled job revived.
static func resume(suspended: bool, same_bearer: bool) -> String:
	if not suspended:
		return "refused_not_suspended"
	if same_bearer:
		return "recognised_same_job_resumed"
	return "unrecognised_copy_refused"
static func reissue(original_live: bool, original_cancelled: bool) -> String:
	if original_live and original_cancelled:
		return "refused"
	if original_live:
		return "duplicate_of_live_original_counted_once"
	if original_cancelled:
		return "new_bearer_successor_of_cancelled"
	return "new_bearer_original"
static func cancel(bearer_id: int) -> String:
	if bearer_id < 0:
		return "refused"
	return "bearer_" + str(bearer_id) + "_identity_lost_copy_cannot_complete"
## Interim binding: a worker or
## material binds to exactly one
## job bearer; binding to a job
## other than the one it was
## reserved for is mistaken
## identity, marked and refused,
## never silently rebound.
static func bind_worker(job_id: int, reserved_job_id: int) -> String:
	if job_id < 0 or reserved_job_id < 0:
		return "refused"
	if job_id == reserved_job_id:
		return "worker_bound_recognised_job_" + str(job_id)
	return "mistaken_worker_binding_marked_refused_job_" + str(job_id) + "_reserved_" + str(reserved_job_id)
static func bind_material(job_id: int, reserved_job_id: int) -> String:
	if job_id < 0 or reserved_job_id < 0:
		return "refused"
	if job_id == reserved_job_id:
		return "material_bound_recognised_job_" + str(job_id)
	return "mistaken_material_binding_marked_refused_job_" + str(job_id) + "_reserved_" + str(reserved_job_id)
static func reassign(job_id: int, new_worker_eligible: bool) -> String:
	if job_id < 0:
		return "refused"
	if new_worker_eligible:
		return "same_bearer_" + str(job_id) + "_worker_binding_transferred"
	return "same_bearer_" + str(job_id) + "_unassigned_no_mistaken_binding"
## Interim labour toggle: disabling
## a labour ends the identity of
## jobs it cancels stated;
## re-enabling mints successor
## jobs for future work only and
## never revives the cancelled
## bearers as the same jobs.
static func labour_disable(cancelled_jobs: int) -> String:
	if cancelled_jobs < 0:
		return "refused"
	return "identity_lost_cancelled_" + str(cancelled_jobs)
static func labour_reenable(cancelled_jobs: int) -> String:
	if cancelled_jobs < 0:
		return "refused"
	return "successors_minted_future_only_cancelled_stay_lost_" + str(cancelled_jobs)
## Interim completion: completing
## an order loses its job identity
## and transfers stated identity
## to its products or successor
## order; a completed order is
## never recognised as still
## queued work.
static func complete(products: int, successor_order: bool) -> String:
	if products < 0:
		return "refused"
	if successor_order:
		return "identity_lost_transferred_successor_products_" + str(products)
	return "identity_lost_transferred_products_" + str(products)
static func recognition(state: String) -> String:
	match state:
		"same":
			return "recognised_same_bearer"
		"duplicate":
			return "duplicate_counted_once_not_same"
		"copy":
			return "copy_new_bearer_not_same"
		"mistaken":
			return "mistaken_marked_never_recognised"
		"transferred":
			return "transferred_prior_bearer_unbound"
		"lost":
			return "lost_no_live_bearer"
		"no_identity":
			return "no_identity_no_bearer_marks_recognition"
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
		"identity_census":
			behaviour = "every surface job and order queueing job cancellation and suspension worker assignment labour enabling and disabling and order completion crossed with every identity form bearer marks continuity duplicates and copies mistaken identity recognition loss and transfer and recording interim, forty combinations thirty-eight reachable two impossible printed impossible, labour toggling mints no duplicate or copy and a completed order carries no continuity beyond completion so those are impossible there, same duplicate copy mistaken recognised unrecognised transferred lost and no-identity variants kept distinct, no row inherits another fields and no-identity rows print with no bearer invented"
		"identity_tuple":
			behaviour = "the full 70.53 identity tuple prints per row interim citing the template and 70.29 and restating none, bearer citing reversibility round 57 and lifecycle marks citing provenance and equivalence continuity citing lifecycle persistence and causality duplicates and copies citing provenance equivalence capacity round 56 and cost round 55 mistaken identity citing causality risk round 54 and authority round 52 recognition citing authority round 52 and obligation round 53 loss and transfer citing persistence authority round 52 and obligation round 53 recording citing provenance and persistence across save load retire transform transfer unknown and unmapped identity and VERIFY per row, together with job order worker material station successor order and product identities, no bearer no marks no continuity no duplicate ruling no mistaken marking no recognition no loss ruling and no record stated in words where ruled, duplicate and copy distinct from same mistaken distinct from recognised lost distinct from transferred"
		"queue_cancel_suspend":
			behaviour = "job and order queueing rows state interim each queued entry minting one bearer with a distinct identity number, two identical queued jobs sharing type material and station marks but never a bearer so they count as two stated, splitting ending the parent bearer with stated children and merging ending both parents with one successor minted, cancellation rows state cancellation losing the identity so no unmarked copy completes through it, suspension rows state genuine manual unsuspend recognising the resumed job as the same bearer never a copy, a reissue beside a live original ruled a duplicate counted once and a reissue after cancellation a new bearer successor, genuine adventure assume-identity binds printed as adventure only never job identity"
		"worker_labour_completion":
			behaviour = "worker assignment rows state interim a worker and a material each binding to exactly one job bearer, binding to a job other than the reserved one marked mistaken and refused never silently rebound, reassignment transferring the worker binding while the job bearer stays the same, labour rows state disabling ending the identity of jobs it cancels and re-enabling minting successors for future work only never reviving cancelled bearers, order completion rows state completion losing job identity with stated transfer to products or a successor order and a completed order never recognised as still queued, minting continuing splitting merging duplicating copying mistaking recognising losing transferring and recording are rowed change events with named actors and recognisers, save load retire transform transfer preserve the tuple or print the recomputation point, joint changes compose row by row"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a resumed job duplicated alongside its reissue the wrong worker bound to a job the wrong material bound to a job a cancelled job completing through an unmarked copy and a completed order still recognised as queued work are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, a duplicate shown as the same bearer likewise repaired, genuine joblist and buildjob binds cancel announcements adventure assume-identity binds manual unsuspend and manager requeue printed with these rows and not ruled away, no identity form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job or order worker and material bindings suspension or completion state and successor or product link the full 70.53 tuple and same duplicate copy mistaken recognised unrecognised transferred lost or no-identity state interim where the row grants a surface, unrowed identity shows no invented bearer or marks, same shows same duplicate shows duplicate copy shows copy mistaken shows mistaken recognised shows recognised unrecognised shows unrecognised transferred shows transferred lost shows lost no-identity shows no-identity unknown shows unknown, no surface presents interim as classic a duplicate or copy as the same bearer a mistaken bearer as recognised or unmapped identity as freely transferable, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "identity_census": "identity census interim as rowed, five surfaces eight identity forms thirty-eight reachable two impossible, none classic", "identity_tuple": "identity tuple interim as rowed, citing 70.53 and 70.29, none classic", "queue_cancel_suspend": "queue cancel and suspend interim as rowed, bearer marks duplicate successor, none classic", "worker_labour_completion": "worker labour and completion interim as rowed, mistaken marked stay lost transfer, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never same bearer, none classic", "persistence": "persistence interim, bearer marks continuity recognition loss transfer and state carried across pause save load retire transform transfer, never duplicating a resumed job reviving a cancelled bearer or recognising a completed order as queued", "unknown_surface": "unknown surface interim, unknown identity represented unknown, never shown as same recognised transferred or classic, unrowed identity gets no invented bearer", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(resumed_duplicated: bool, wrong_worker: bool, wrong_material: bool, cancelled_copy_completes: bool, completed_as_queued: bool, duplicate_as_same: bool) -> Dictionary:
	var flags: Array = []
	if resumed_duplicated:
		flags.append("resumed duplicated alongside reissue")
	if wrong_worker:
		flags.append("wrong worker bound to job")
	if wrong_material:
		flags.append("wrong material bound to job")
	if cancelled_copy_completes:
		flags.append("cancelled completes through copy")
	if completed_as_queued:
		flags.append("completed recognised as queued")
	if duplicate_as_same:
		flags.append("duplicate shown as same bearer")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in IDENTITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "identity_forms": IDENTITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * IDENTITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * IDENTITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
