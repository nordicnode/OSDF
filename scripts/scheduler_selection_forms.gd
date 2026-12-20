class_name SchedulerSelectionForms
extends RefCounted
## Prompt 14.56 sole owner: interim
## scheduler selection forms,
## job/worker candidate pools,
## assignment eligibility and
## ranking. Cites host 14.55,
## neighbours 14.46/14.47, template
## 70.45, registers 140.30/444.27
## by label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt is
## created.
## Genuine evidence first: research
## R1 (2026-12-20) pins the job
## auction since 0.40.20, invisible
## postings dwarves apply to,
## assignment and application checks
## every 100 ticks staggered, an
## application binary heap capped at
## 2000 nodes with the highest value
## on top, equal values resolving by
## heap mechanics not a documented
## secondary key; labour enabled a
## hard gate regardless of skill;
## workshop profiles restrict named
## workers and skill range; burrow
## assignment filters job acceptance
## to the union of active burrows;
## designation priority 1-7 default
## 4 strict, higher before lower
## regardless of distance; a
## per-building per-worker job
## cooldown exists. Narrowed only:
## straight-line not path distance,
## skill and job-importance terms in
## application value, exact formula
## and weights unknown. Shipped
## announcements pin CANCEL_JOB
## A_D:D_D. Zero candidate-pool,
## eligibility, ranking or
## tie-breaking vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20; selection
## binds are notes and burrow UI,
## candidate is the noble list). No
## classic pool definition, filter
## order, ranking weights, exclusion
## kinds or sticky-versus-reselect
## rule evidenced beyond the pins.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-229-01-F18-14-56-selection,
## spec VERIFY-50.20-14-56-selection,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-229-01-F18-14-56-selection"
const SPEC_VERIFY := "VERIFY-50.20-14-56-selection"
const GENUINE := {"auction_100_tick_staggered_evidenced": true, "heap_cap_2000_highest_value_evidenced": true, "labour_hard_gate_evidenced": true, "workshop_profile_evidenced": true, "burrow_filter_evidenced": true, "designation_priority_strict_evidenced": true, "job_cooldown_exists_evidenced": true, "cancel_job_announcement_evidenced": true, "pool_definition_record_evidenced": false, "filter_order_evidenced": false, "ranking_weights_evidenced": false, "tie_break_secondary_key_evidenced": false, "exclusion_kinds_record_evidenced": false, "sticky_reselect_rule_evidenced": false}
const SURFACES := ["job_creation", "worker_assignment", "job_cancellation", "work_prioritisation"]
const SELECTION_FORMS := ["pool_definition", "eligibility_filters", "ranking", "tie_breaking", "exclusion", "persistence_reselection"]
const FORMS := ["selection_census", "selection_tuple", "creation_and_assignment", "cancellation_prioritisation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["empty_pool", "single", "clear_winner", "tied", "ineligible_top_ranked", "excluded", "reselection"]
static func reachable(surface: String, selection_form: String) -> bool:
	if not SURFACES.has(surface) or not SELECTION_FORMS.has(selection_form):
		return false
	if surface == "job_creation" and selection_form == "tie_breaking":
		return false
	if surface == "job_cancellation" and selection_form == "ranking":
		return false
	if surface == "job_cancellation" and selection_form == "tie_breaking":
		return false
	return true
const HAZARDS := {
	"labour_disabled_burrow_unreachable_assigned": "repaired interim",
	"claimed_job_taken_by_second_worker": "repaired interim",
	"ties_break_by_list_order": "repaired interim",
	"churn_or_stick_no_ruled_trigger": "repaired interim",
	"ineligible_top_ranked_selected": "repaired interim",
	"unknown_shown_ranked": "repaired interim",
}
## Interim eligibility, filters in
## stated order: labour, burrow,
## workshop profile, reachability,
## busyness. First failure names
## the exclusion; labour, burrow
## and profile are genuine hard
## gates, the order is interim.
static func eligibility(labour_enabled: bool, burrow_ok: bool, profile_ok: bool, reachable_worker: bool, busy: bool) -> String:
	if not labour_enabled:
		return "ineligible_labour"
	if not burrow_ok:
		return "ineligible_burrow"
	if not profile_ok:
		return "ineligible_profile"
	if not reachable_worker:
		return "ineligible_unreachable"
	if busy:
		return "ineligible_busy"
	return "eligible"
## Interim pool outcome: empty pool
## is no assignment, never an
## invented pairing; single is
## distinct from empty and from a
## ranked clear winner.
static func pool_outcome(eligible_count: int) -> String:
	if eligible_count < 0:
		return "refused"
	if eligible_count == 0:
		return "empty_no_assignment"
	if eligible_count == 1:
		return "single"
	return "ranked"
## Interim ranking value:
## designation priority 1-7 strict
## as genuine, one priority step
## outweighs any skill and distance
## term; skill adds 100 per level,
## straight-line distance subtracts
## 1 per tile capped 999. Weights
## interim, formula unevidenced.
static func ranking_value(priority: int, skill: int, distance_tiles: int) -> int:
	if priority < 1 or priority > 7 or skill < 0 or skill > 20 or distance_tiles < 0:
		return -1
	return (8 - priority) * 10000 + skill * 100 - mini(distance_tiles, 999)
## Interim tie-break: higher value
## wins; exact tie goes to the
## lower stated id, never list
## accident. Genuine equal values
## resolve by heap mechanics, so
## this rule is interim only.
static func tie_break(value_a: int, value_b: int, id_a: int, id_b: int) -> int:
	if id_a < 0 or id_b < 0 or id_a == id_b or value_a < 0 or value_b < 0:
		return -1
	if value_a != value_b:
		return id_a if value_a > value_b else id_b
	return mini(id_a, id_b)
## Interim exclusion kinds with
## release conditions; a claimed
## job excludes every other worker
## until completion, interruption
## or cancellation releases it.
static func exclusion_release(kind: String) -> String:
	match kind:
		"claimed":
			return "released_on_completion_interruption_cancellation"
		"reserved":
			return "released_on_assignment_or_cancellation"
		"deferred":
			return "released_at_stated_tick"
		"permanent":
			return "never_released"
	return "refused"
static func claim_admits_second_worker(claimed: bool) -> String:
	return "excluded_claimed" if claimed else "available"
## Interim persistence: assignment
## is sticky; a challenger must
## beat the current value by more
## than 500 to force re-selection,
## exact margin stays sticky, so
## workers do not thrash.
## Invalidation always re-selects.
static func reselection(current_value: int, challenger_value: int, invalidated: bool) -> String:
	if current_value < 0 or challenger_value < 0:
		return "refused"
	if invalidated:
		return "reselect_invalidated"
	if challenger_value > current_value + 500:
		return "reselect_better_by_margin"
	return "sticky"
## Interim unknown skill or
## reachability is unrankable,
## never ranked on a guess.
static func rankable(skill_known: bool, reachability_known: bool) -> String:
	if skill_known and reachability_known:
		return "rankable"
	return "unrankable_unknown"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"selection_census":
			behaviour = "every surface job creation worker assignment job cancellation and work prioritisation crossed with every selection form pool definition with snapshot-versus-live timing hard and soft eligibility filters in order ranking criteria combination and weights tie-breaking exclusion kind deferred reserved claimed permanent and persistence versus re-selection invalidation interim, twenty-four combinations twenty-one reachable three impossible printed impossible, job creation has no pairing so no tie-break, job cancellation chooses no pairing so no ranking and no tie-break, empty-pool single clear-winner tied ineligible-top-ranked excluded and re-selection variants kept distinct, no row inherits another fields"
		"selection_tuple":
			behaviour = "the full 70.45 selection tuple prints per row interim citing the template and restating none, selection site and chooser candidate-pool definition with snapshot-versus-live timing and pool entry and exit eligibility filters hard and soft in application order with facts each may consult ranking criteria direction combination weights and total-order status tie-breaking including any random draw exclusion kinds deferred reserved claimed permanent with release empty-pool and no-eligible outcome persistence invalidation triggers and re-selection churn bounds persistence across save load retire transform transfer and mode transfer unknown and unrankable representation and VERIFY status per row, together with job worker labour skill burrow priority claim reservation distance and assignment markers, no pool no filter order no ranking no tie-break no exclusion kind no empty-pool outcome and no persistence rule stated in words where ruled, empty-pool distinct from single tied distinct from clear-winner ineligible-top-ranked distinct from eligible excluded distinct from available sticky distinct from re-selection"
		"creation_and_assignment":
			behaviour = "job-creation rows state interim which jobs enter the schedulable pool live at each auction check as genuine, suspended unreachable and input-less jobs hard-ineligible, assignment rows state both directions jobs in a worker pool and workers in a job pool, eligibility filters in stated order labour burrow workshop profile reachability busyness with labour burrow and profile genuine hard gates, ranking value designation priority 1 to 7 strict as genuine one step outweighing skill at 100 per level and straight-line distance at 1 per tile capped 999 weights interim, exact ties to the lower stated id never list accident genuine heap mechanics printed, empty pool no assignment never invented, unknown skill or reachability unrankable"
		"cancellation_prioritisation":
			behaviour = "claim and reservation rows state interim a claimed job excludes every other worker and a reserved worker is excluded from other pairings, release on completion interruption or cancellation for claims, on assignment or cancellation for reservations, deferred released at its stated tick, permanent never released, cancellation rows state pool exit claim release and re-selection of displaced workers and jobs with the genuine cancellation announcement surfacing the outcome, prioritisation rows state assignment sticky against a nearer or better worker freeing up unless the challenger beats the current value by more than 500 exact margin sticky, invalidation by cancellation interruption or worker loss always re-selects, churn bounded by the margin so workers do not thrash between jobs"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a labour-disabled burrow-restricted or unreachable worker silently assigned a claimed job taken by a second worker pairing ties breaking by list order and assignments churning or sticking when a better worker frees up with no ruled trigger each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, ineligible-top-ranked selected and unknown shown ranked likewise repaired, genuine auction heap labour burrow profile priority and cooldown behaviour printed with these rows and not ruled away, no selection form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states job and worker pool eligibility outcome pairing ranking and tie-break claim and reservation exclusion and persistence or re-selection result interim where the row grants a surface, unrowed selection shows no invented pool filter or ranking, empty pool shows empty and single shows single never a clear winner, tied shows tied, unknown shows unrankable, no surface presents interim as classic ineligible as eligible excluded as available tied as clear-winner or unknown as ranked, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "selection_census": "selection census interim as rowed, four surfaces six selection forms twenty-one reachable three impossible, none classic", "selection_tuple": "selection tuple interim as rowed, citing 70.45, none classic", "creation_and_assignment": "creation and assignment interim as rowed, filter order ranking weights tie-break stated, none classic", "cancellation_prioritisation": "cancellation and prioritisation interim as rowed, exclusion release sticky margin, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, empty single tied unknown distinct, none classic", "persistence": "persistence interim, pool definition filter order ranking tie-break exclusion and outcome carried across pause save load retire transform transfer and mode transfer without reviving a cancelled claim or re-ranking unknown as known", "unknown_surface": "unknown surface interim, unknown represented unrankable, never shown as eligible ranked clear-winner available or classic, unrowed selection gets no invented pool", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(ineligible_assigned: bool, claimed_taken: bool, list_order_tie: bool, churn_no_trigger: bool, ineligible_top_selected: bool, unknown_ranked: bool) -> Dictionary:
	var flags: Array = []
	if ineligible_assigned:
		flags.append("ineligible worker assigned")
	if claimed_taken:
		flags.append("claimed job taken second worker")
	if list_order_tie:
		flags.append("ties break list order")
	if churn_no_trigger:
		flags.append("churn or stick no trigger")
	if ineligible_top_selected:
		flags.append("ineligible top ranked selected")
	if unknown_ranked:
		flags.append("unknown shown ranked")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SELECTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "selection_forms": SELECTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SELECTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SELECTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
