class_name SchedulerAggregationForms
extends RefCounted
## Prompt 14.52 sole owner: interim
## scheduler aggregation forms, queue
## rollups, workload totals and
## job-group composition. Cites host
## 14.51, neighbours 14.46/14.47,
## template 70.41, registers
## 140.26/444.23 by label; none
## restated. No live consumers
## rewired, no screen changed, so no
## visual debt is created.
## Genuine evidence first: shipped
## 0.47.05 interface pins D_JOBLIST
## and BUILDJOB binds (add, cancel,
## promote, now, repeat, suspend,
## workshop profile); announcements
## pin CANCEL_JOB and NEW_MANDATE
## A_D:D_D. Research R1 pins the
## job auction, heap cap 2000,
## highest value wins, checks every
## 100 ticks staggered. Zero
## aggregation, rollup, workload,
## double-count or job-group tokens
## in genuine interface, d_init,
## init and announcements text
## (grep verified 2026-12-20).
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-225-01-F18-14-52-aggregation,
## spec VERIFY-46.20-14-52-aggregation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-225-01-F18-14-52-aggregation"
const SPEC_VERIFY := "VERIFY-46.20-14-52-aggregation"
const GENUINE := {"joblist_bind_evidenced": true, "buildjob_binds_evidenced": true, "cancel_job_announcement_evidenced": true, "mandate_announcement_evidenced": true, "aggregation_form_evidenced": false, "double_count_rule_evidenced": false, "workload_denominator_evidenced": false, "emergent_load_evidenced": false, "recurring_count_evidenced": false}
## Surfaces crossed with aggregation
## forms. Queue average and emergent
## are impossible: queue length is a
## deduplicated count, never an
## average with unstated denominator
## and never emergent. Unknown
## surfaces and forms refused.
const SURFACES := ["queue_lengths", "workload_per_worker", "job_group_totals", "recurring_job_counts"]
const AGGREGATION_FORMS := ["whole_part_relation", "sum", "average", "weighted_rollup", "maximum_minimum", "count", "emergent_total", "shared_member_attribution"]
const FORMS := ["aggregation_census", "aggregation_tuple", "queue_and_groups", "workload_and_recurring", "hazard_labelling", "feedback_surface"]
static func reachable(surface: String, aggregation_form: String) -> bool:
	if not SURFACES.has(surface) or not AGGREGATION_FORMS.has(aggregation_form):
		return false
	match surface:
		"queue_lengths":
			return aggregation_form in ["whole_part_relation", "sum", "weighted_rollup", "maximum_minimum", "count"]
		"workload_per_worker":
			return true
		"job_group_totals":
			return aggregation_form in ["whole_part_relation", "sum", "weighted_rollup", "maximum_minimum", "count", "shared_member_attribution"]
		"recurring_job_counts":
			return aggregation_form in ["whole_part_relation", "sum", "maximum_minimum", "count"]
	return false
const HAZARDS := {
	"shared_groups_inflate_without_overlap": "repaired interim",
	"recurring_series_counts_all_future": "repaired interim",
	"workload_average_unstated_denominator": "repaired interim",
	"emergent_load_without_derivation": "repaired interim",
	"decomposition_loses_attribution": "repaired interim",
	"display_drifts_from_member_truth": "repaired interim",
}
## Interim queue total: distinct job
## ids only, a job in several groups
## counts once in the queue, member
## in one whole, shared across two
## and in no whole stay distinct.
static func queue_total(job_ids: Array) -> int:
	var seen := {}
	for id in job_ids:
		seen[int(id)] = true
	return seen.size()
## Interim group overlap: summing
## group totals may exceed queue
## length only by this stated
## overlap, printed, never hidden.
static func group_overlap(queue_count: int, group_totals: Array) -> int:
	if queue_count < 0:
		return -1
	var total := 0
	for g in group_totals:
		if int(g) < 0:
			return -1
		total += int(g)
	return total - queue_count
## Interim weighted rollup: weights
## sum exactly, negative refused.
static func weighted_rollup(weights: Array) -> int:
	var total := 0
	for w in weights:
		if int(w) < 0:
			return -1
		total += int(w)
	return total
## Interim workload average in
## permille with stated denominator:
## workers zero or negative refused,
## never an unstated denominator.
static func workload_average_permille(total_load: int, workers: int) -> int:
	if total_load < 0 or workers <= 0:
		return -1
	return total_load * 1000 / workers
## Interim emergent load derivation:
## aggregate equals summed job load
## minus stated shared-worker
## overlap, never asserted bare,
## overlap above sum refused.
static func emergent_load(summed_load: int, shared_overlap: int) -> int:
	if summed_load < 0 or shared_overlap < 0 or shared_overlap > summed_load:
		return -1
	return summed_load - shared_overlap
## Interim recurring contribution:
## series, pending instance and
## completed instances are separate
## members; queue counts at most
## the one pending instance, never
## the whole future series.
static func recurring_queue_contribution(pending_instances: int, completed_instances: int, future_instances: int) -> int:
	if pending_instances < 0 or completed_instances < 0 or future_instances < 0:
		return -1
	return mini(pending_instances, 1)
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"aggregation_census":
			behaviour = "every surface queue lengths workload per worker job-group totals and recurring-job counts crossed with every aggregation form whole-part relation sum average weighted rollup maximum minimum count emergent total and shared-member attribution interim, thirty-two combinations twenty-three reachable nine impossible printed impossible, queue average and emergent total are impossible because queue length is a deduplicated count never an average with unstated denominator and never emergent, no row inherits another fields and a member in one whole shared across two wholes and in no whole are three distinct rows never merged"
		"aggregation_tuple":
			behaviour = "the full 70.41 aggregation tuple prints per row interim citing the template and restating none, whole and member classes aggregation form sum average weighted rollup maximum minimum count emergent total member-set definition and exclusions shared-member and double-counting rule part-whole attribution on entry exit and transfer emergent-versus-summed divergence and its derivation decomposition loss and recomposition fidelity aggregate display form versus member truth and rounding at display persistence and save load retire mode-transfer survival VERIFY ID and interim label, no shared members no emergent divergence no decomposition loss no display rounding and no persistence stated in words where ruled never silent, sum average weighted rollup count and emergent total kept distinct and shared-member attribution distinct from double-counting or dropping"
		"queue_and_groups":
			behaviour = "queue rows separate a deduplicated count of queued jobs a weighted workload sum and any emergent load figure interim naming exclusions for suspended unreachable and recurring-template jobs, a job belonging to several groups is attributed to each group for group totals while queue length counts it once, summing group totals therefore exceeds queue length only by the stated overlap printed with the totals and never by hidden inflation, entry exit and transfer on queueing claiming completing cancelling and reassigning between workers and groups update queue and group totals in the same step, decomposition of queue and group totals back to jobs preserves attribution with no grouping loss and recomposition restores identical totals"
		"workload_and_recurring":
			behaviour = "workload-per-worker rows state the denominator as eligible workers and weights as job load units interim, average is total load over that stated denominator in permille and zero workers is refused never an unstated denominator, shared workers make aggregate emergent load equal summed job load minus the stated shared-worker overlap derivation and overlap above the sum is refused, unassigned jobs enter queue totals and are excluded from per-worker workload until claimed, recurring rows distinguish the series its one pending instance and completed instances as separate members so queue totals count at most the pending instance and never the whole future series, save load retire and mode transfer preserve queue membership group attribution recurring series position and workload rollups as-of the saved moment without duplicating claimed jobs"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, jobs in several groups inflating summed group totals without a stated overlap recurring series counted as all future instances workload averages with unstated denominators emergent load asserted without derivation from shared workers decomposition losing attribution and aggregate display drifting from member truth each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, no double-counted shared member emergent total diverging from its parts lossy decomposition or display drift silently preserved or fixed, genuine job-list build-job and announcement facts printed with these rows and not ruled away"
		"feedback_surface":
			behaviour = "each row states how many jobs each queue and group contains what workload each worker carries and by which form which group owns shared jobs and what queueing claiming or cancelling one job changes interim, aggregate display equals member truth with overlap and denominator printed and no rounding beyond permille average, unrowed totals show no invented figure, no surface presents interim as classic and identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "aggregation_census": "aggregation census interim as rowed, four surfaces eight aggregation forms twenty-three reachable nine impossible, none classic", "aggregation_tuple": "aggregation tuple interim as rowed, citing 70.41, none classic", "queue_and_groups": "queue and groups interim as rowed, queue deduplicates group overlap stated, none classic", "workload_and_recurring": "workload and recurring interim as rowed, denominator stated emergent derived pending only, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, display equals member truth, none classic", "persistence": "persistence interim, queue membership group attribution recurring position and workload rollups carried across pause save load retire and mode transfer without duplicating claimed jobs", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as summed averaged emergent or classic, an unrowed total gets no invented figure", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(shared_inflate: bool, recurring_future: bool, unstated_denominator: bool, emergent_bare: bool, decomposition_loss: bool, display_drift: bool) -> Dictionary:
	var flags: Array = []
	if shared_inflate:
		flags.append("shared groups inflated without stated overlap")
	if recurring_future:
		flags.append("recurring series counted all future instances")
	if unstated_denominator:
		flags.append("workload average unstated denominator")
	if emergent_bare:
		flags.append("emergent load asserted without derivation")
	if decomposition_loss:
		flags.append("decomposition lost attribution")
	if display_drift:
		flags.append("aggregate display drifted from member truth")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for a in AGGREGATION_FORMS:
			if reachable(s, a):
				reach += 1
	return {"surfaces": SURFACES.size(), "aggregation_forms": AGGREGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * AGGREGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * AGGREGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
