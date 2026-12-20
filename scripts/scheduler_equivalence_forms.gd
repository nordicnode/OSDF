class_name SchedulerEquivalenceForms
extends RefCounted
## Prompt 14.55 sole owner: interim
## scheduler equivalence forms,
## job/worker equivalence,
## reassignment substitution and
## progress loss. Cites host 14.54,
## neighbours 14.46/14.47, template
## 70.44, registers 140.29/444.26
## by label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt is
## created.
## Genuine evidence first: research
## R1 (2026-12-20) pins the job
## auction where application value
## differs per worker, so workers
## are not interchangeable; labour
## enabled is a hard gate regardless
## of skill; skill affects speed and
## quality; workshop profiles
## restrict named workers and skill
## range. Shipped announcements pin
## CANCEL_JOB A_D:D_D. Zero
## equivalence, fungibility,
## substitution or interchangeability
## tokens in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20;
## only language-word entries in
## raws). No classic equivalence
## class, counts-as rule, fungibility
## distinction, near-equivalence
## fields, substitution cost/loss or
## breaking-event record evidenced.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-228-01-F18-14-55-equivalence,
## spec VERIFY-49.20-14-55-equivalence,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-228-01-F18-14-55-equivalence"
const SPEC_VERIFY := "VERIFY-49.20-14-55-equivalence"
const GENUINE := {"auction_value_differs_evidenced": true, "labour_hard_gate_evidenced": true, "skill_speed_quality_evidenced": true, "workshop_profile_skill_range_evidenced": true, "cancel_job_announcement_evidenced": true, "equivalence_class_record_evidenced": false, "fungibility_distinction_evidenced": false, "substitution_cost_evidenced": false, "near_equivalence_fields_evidenced": false, "breaking_event_record_evidenced": false}
const SURFACES := ["job_assignment", "job_cancellation", "recurring_jobs", "worker_loss", "queue_recovery"]
const EQUIVALENCE_FORMS := ["class_fungibility", "counts_as", "substitution_cost_loss", "near_vs_exact", "breaking_event", "equivalence_persistence"]
const FORMS := ["equivalence_census", "equivalence_tuple", "assignment_and_jobs", "cancellation_recurring_loss", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["exact", "fungible", "near_equivalent", "non_equivalent", "broken"]
static func reachable(surface: String, equivalence_form: String) -> bool:
	if not SURFACES.has(surface) or not EQUIVALENCE_FORMS.has(equivalence_form):
		return false
	if surface == "job_cancellation" and equivalence_form == "class_fungibility":
		return false
	if surface == "worker_loss" and equivalence_form == "counts_as":
		return false
	if surface == "queue_recovery" and equivalence_form == "near_vs_exact":
		return false
	if surface == "job_cancellation" and equivalence_form == "equivalence_persistence":
		return false
	return true
const HAZARDS := {
	"substitute_at_original_skill_speed": "repaired interim",
	"requeue_retains_progress_reservation": "repaired interim",
	"distinct_jobs_merged_as_equivalents": "repaired interim",
	"orphan_continues_no_reassignment": "repaired interim",
	"near_equivalent_shown_exact": "repaired interim",
	"unknown_shown_interchangeable": "repaired interim",
}
## Interim worker equivalence:
## labour disabled or unreachable
## is non-equivalent outright;
## equal skill and equipped is
## exact; otherwise near-equivalent
## with the differing fields named.
static func worker_equivalence(labour_enabled: bool, reachable_worker: bool, skill_original: int, skill_substitute: int, equipped: bool) -> String:
	if skill_original < 0 or skill_substitute < 0:
		return "refused"
	if not labour_enabled or not reachable_worker:
		return "non_equivalent"
	if skill_original == skill_substitute and equipped:
		return "exact"
	return "near_equivalent"
## Interim substitution loss: each
## skill level below the original
## costs 100 permille speed, capped
## 900; a better substitute loses
## nothing and gains no claimed
## bonus. Never silently the
## original's skill and speed.
static func substitution_loss_permille(skill_original: int, skill_substitute: int) -> int:
	if skill_original < 0 or skill_substitute < 0:
		return -1
	return mini(maxi(skill_original - skill_substitute, 0) * 100, 900)
## Interim job equivalence: exact
## only when type, material,
## workshop, priority and
## reservation all match; priority
## alone differing is near; any
## other differing field makes jobs
## non-equivalent for merging.
static func job_equivalence(same_type: bool, same_material: bool, same_workshop: bool, same_priority: bool, same_reservation: bool) -> String:
	if same_type and same_material and same_workshop and same_priority and same_reservation:
		return "exact"
	if same_type and same_material and same_workshop and same_reservation:
		return "near_equivalent"
	return "non_equivalent"
## Interim re-queue: a re-queued
## job is a near-equivalent
## successor, progress reset to
## zero and reservation released;
## priority alone is kept.
static func requeue_progress_permille(progress_permille: int) -> int:
	if progress_permille < 0 or progress_permille > 1000:
		return -1
	return 0
static func requeue_keeps() -> String:
	return "priority_only_progress_lost_reservation_released"
## Interim recurrence equivalence:
## unchanged recurrence is exact,
## a changed worker alone is near,
## changed input or condition
## breaks equivalence.
static func recurrence_equivalence(changed_input: bool, changed_worker: bool, changed_condition: bool) -> String:
	if changed_input or changed_condition:
		return "broken"
	if changed_worker:
		return "near_equivalent"
	return "exact"
## Interim orphan handling: worker
## death or incapacitation breaks
## the equivalence and the job is
## reassigned at stated loss, never
## silently continuing.
static func orphan_outcome(worker_dead: bool, worker_incapacitated: bool) -> String:
	if worker_dead or worker_incapacitated:
		return "broken_reassign_at_stated_loss"
	return "persists"
## Interim symmetry/transitivity:
## equivalence through an
## intermediate, or in one
## direction, extends to a further
## thing or purpose only with its
## own row.
static func equivalence_extends(has_own_row: bool) -> String:
	return "extends_rowed" if has_own_row else "refused_no_row"
## Interim unknown equivalence:
## represented unknown, distinct
## from recorded broken.
static func unknown_form(recorded_broken: bool) -> String:
	return "broken" if recorded_broken else "unknown"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"equivalence_census":
			behaviour = "every surface job assignment job cancellation recurring jobs worker death or incapacitation and queue recovery crossed with every equivalence form equivalence class and fungibility when X counts as Y substitution rule with cost and loss near-equivalence versus exact equivalence equivalence-breaking event and equivalence persistence across save transform and transfer interim, thirty combinations twenty-six reachable four impossible printed impossible, a cancelled job holds no fungible class membership and its equivalence does not persist, a lost worker counts as nobody and no successor counts as the original, a recovered job is exact or refused never near-equivalent, exact fungible near-equivalent non-equivalent and broken variants kept distinct, no row inherits another fields"
		"equivalence_tuple":
			behaviour = "the full 70.44 equivalence tuple prints per row interim citing the template and restating none, thing and equivalence classes counts-as rule with scope and purpose fungible-versus-individual status exact-versus-near-equivalence with differing fields substitution rules with per-substitution cost and loss symmetry and transitivity of each relation citing round 44 equivalence-breaking events and detection equivalence persistence across save load retire transform transfer and mode transfer non-equivalence and unknown-equivalence representation and VERIFY status per row, together with job worker labour queue-position material-reservation and priority identities progress and recurrence markers, no equivalence class recorded no counts-as rule no fungibility distinction no near-equivalence differing fields no substitution cost or loss no breaking surface and no equivalence persistence stated in words where ruled, exact distinct from near-equivalent fungible distinct from individual non-equivalent distinct from interchangeable and broken distinct from persisting"
		"assignment_and_jobs":
			behaviour = "assignment rows state interim when two workers count as equivalent for a job, labour enabled and reachability as hard gates as genuine, equal skill and equipment exact, otherwise near-equivalent with skill or equipment named as the differing field and substitution loss stated in permille speed, a substitute never silently works at the original skill and speed, genuine auction value differing per worker and workshop profile skill range printed with these rows, job rows state two queued jobs exact only when type material workshop priority and reservation all match, priority alone differing near, material workshop or reservation differing non-equivalent despite sharing a type, distinct jobs never merged as queue equivalents"
		"cancellation_recurring_loss":
			behaviour = "cancellation and re-queue rows state interim a re-queued job re-enters as a near-equivalent successor with progress reset to zero and material reservation released and priority alone kept, never retaining progress or reservations it should have lost, the genuine cancellation announcement surfaces the outcome, recurring rows state each recurrence exact while input worker and condition are unchanged, changed worker alone near, changed input or condition breaks equivalence, death incapacitation and queue-recovery rows name the breaking events ending worker-job equivalence and reassign the orphaned job at stated substitution loss rather than silently continuing as if the original worker remained, symmetry and transitivity stated per row citing round 44, equivalence through an intermediate extends only with its own row"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a substitute worker silently working at the original skill and speed a re-queued job retaining progress or reservations it should have lost distinct jobs merged as queue equivalents and orphaned jobs continuing after worker death or incapacitation with no reassignment row each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, near-equivalent shown exact and unknown shown interchangeable likewise repaired, genuine auction labour-gate skill and profile behaviour printed with these rows and not ruled away, no equivalence form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states job and worker equivalence class assignment and reservation state and progress or priority loss on substitution interim where the row grants a surface, unrowed equivalence shows no invented counts-as claim, unknown equivalence shows unknown and recorded broken shows broken never unknown, no surface presents interim as classic near-equivalent as exact a substitute as the original or unknown as established interchangeability, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "equivalence_census": "equivalence census interim as rowed, five surfaces six equivalence forms twenty-six reachable four impossible, none classic", "equivalence_tuple": "equivalence tuple interim as rowed, citing 70.44, none classic", "assignment_and_jobs": "assignment and jobs interim as rowed, hard gates exact near non-equivalent loss stated, none classic", "cancellation_recurring_loss": "cancellation recurring and loss interim as rowed, successor progress lost orphan reassigned, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown distinct from broken, none classic", "persistence": "persistence interim, equivalence class counts-as scope substitution terms and breaking state carried across pause save load retire transform transfer and mode transfer without reviving cancelled equivalence or back-filling unknown from resemblance", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as exact fungible interchangeable broken or classic, unrowed equivalence gets no invented counts-as claim", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(substitute_at_original: bool, requeue_retains: bool, distinct_merged: bool, orphan_continues: bool, near_as_exact: bool, unknown_interchangeable: bool) -> Dictionary:
	var flags: Array = []
	if substitute_at_original:
		flags.append("substitute at original skill speed")
	if requeue_retains:
		flags.append("requeue retains progress reservation")
	if distinct_merged:
		flags.append("distinct jobs merged as equivalents")
	if orphan_continues:
		flags.append("orphan continues no reassignment")
	if near_as_exact:
		flags.append("near equivalent shown exact")
	if unknown_interchangeable:
		flags.append("unknown shown interchangeable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in EQUIVALENCE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "equivalence_forms": EQUIVALENCE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * EQUIVALENCE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * EQUIVALENCE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
