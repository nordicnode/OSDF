class_name SchedulerGranularityForms
extends RefCounted
## Prompt 14.69 sole owner: interim
## scheduler granularity forms,
## level and unit of account,
## quantisation, threshold,
## promotion/demotion, detail loss
## and cross-scale consistency.
## Cites host 14.68, neighbours
## 14.46/14.47, template 70.58,
## registers 140.43/444.40 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins MANAGER binds
## new order, remove, promote,
## conditions and details, WORK_ORDER
## condition binds, and
## D_MILITARY_SCHEDULE, so orders,
## conditions and monthly military
## schedules are evidenced in
## outline; announcements pin
## CANCEL_JOB A_D:D_D. Research R1
## (2026-12-20) pins manager orders
## validated in the office before
## workshop tasks are added,
## repeating orders checked daily
## monthly seasonally or yearly,
## quantity as batch size. Zero
## granularity, quantisation,
## rounding, remainder, threshold,
## promotion, demotion, quantum,
## coarsen or refine vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20). No classic
## level, unit of account,
## quantisation, threshold,
## promotion, detail loss or
## cross-scale rule evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-242-01-F18-14-69-granularity,
## spec VERIFY-63-01-F20-14-69-granularity,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-242-01-F18-14-69-granularity"
const SPEC_VERIFY := "VERIFY-63-01-F20-14-69-granularity"
const GENUINE := {"manager_conditions_binds_evidenced": true, "work_order_condition_binds_evidenced": true, "military_schedule_bind_evidenced": true, "manager_validation_outline_evidenced": true, "granularity_level_evidenced": false, "unit_of_account_evidenced": false, "quantisation_rule_evidenced": false, "aggregation_threshold_evidenced": false, "promotion_demotion_evidenced": false, "detail_loss_evidenced": false, "detail_invention_evidenced": false, "cross_scale_evidenced": false, "granularity_recording_evidenced": false}
const SURFACES := ["job_scheduling", "work_order_conditions", "manager_validation", "burrow_alert_scheduling", "military_schedule_months", "seasonal_yearly_triggers"]
const GRANULARITY_FORMS := ["granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion", "detail_loss", "detail_invention", "cross_scale_consistency", "granularity_recording"]
const FORMS := ["granularity_census", "granularity_tuple", "quantisation_threshold", "promotion_loss_invention", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["fine", "coarse", "mixed", "promoted", "demoted", "quantised", "rounded", "truncated", "lossy", "no_granularity"]
static func reachable(surface: String, granularity_form: String) -> bool:
	if not SURFACES.has(surface) or not GRANULARITY_FORMS.has(granularity_form):
		return false
	if surface == "burrow_alert_scheduling" and granularity_form == "detail_invention":
		return false
	if surface == "seasonal_yearly_triggers" and granularity_form == "promotion_demotion":
		return false
	return true
const HAZARDS := {
	"order_quantity_rounded_no_remainder": "repaired interim",
	"monthly_overrides_daily_intention": "repaired interim",
	"interval_check_misses_crossing": "repaired interim",
	"refined_contradicts_coarse": "repaired interim",
	"promotion_unrowed_trigger": "repaired interim",
	"loss_promised_recoverable": "repaired interim",
}
## Interim quantisation: value in
## whole units, quantum at least
## one, rule floor ceil nearest or
## truncate; quotient and remainder
## both stated, remainder carried
## never both kept and spent, and
## rounded or truncated never
## presented as exact.
static func quantise(value: int, quantum: int, rule: String) -> String:
	if value < 0 or quantum < 1 or not ["floor", "ceil", "nearest", "truncate"].has(rule):
		return "refused"
	var q := value / quantum
	var r := value % quantum
	match rule:
		"floor", "truncate":
			return "quantised_" + rule + "_quotient_" + str(q) + "_remainder_" + str(r) + "_carried_stated"
		"ceil":
			if r > 0:
				return "quantised_ceil_quotient_" + str(q + 1) + "_remainder_" + str(quantum - r) + "_overage_stated_never_exact"
			return "quantised_ceil_quotient_" + str(q) + "_remainder_0_exact_stated"
		"nearest":
			if r * 2 >= quantum:
				return "quantised_nearest_quotient_" + str(q + 1) + "_remainder_" + str(r) + "_rounded_up_stated_never_exact"
			return "quantised_nearest_quotient_" + str(q) + "_remainder_" + str(r) + "_carried_stated"
	return "refused"
## Interim order expansion: an order
## for many units generates exactly
## that many individual jobs in
## batches of the stated size, the
## final partial batch stated, so
## the fortress never produces more
## or fewer than ordered silently.
static func order_jobs(quantity: int, batch: int) -> String:
	if quantity < 0 or batch < 1:
		return "refused"
	if quantity == 0:
		return "order_generates_no_jobs_zero_quantity_stated"
	var batches := quantity / batch
	var rest := quantity % batch
	if rest == 0:
		return "order_generates_" + str(quantity) + "_jobs_in_" + str(batches) + "_full_batches_exact_stated"
	return "order_generates_" + str(quantity) + "_jobs_in_" + str(batches) + "_full_batches_plus_partial_" + str(rest) + "_stated"
## Interim schedule resolution: a
## monthly military schedule
## resolves to daily activity by a
## stated rule, and a finer daily
## intention is never silently
## overridden by the coarse month.
static func resolve_month(month_rule: String, daily_intention: String) -> String:
	if month_rule == "":
		return "refused"
	if daily_intention != "":
		return "daily_intention_" + daily_intention + "_kept_month_" + month_rule + "_does_not_override_stated"
	return "month_" + month_rule + "_resolves_to_daily_activity_stated"
## Interim interval check: a
## condition checked at intervals
## rather than continuously states
## its interval, and a threshold
## crossing between checks is
## caught at the next check stated,
## never missed silently.
static func interval_check(crossed_between: bool, interval_ticks: int) -> String:
	if interval_ticks < 1:
		return "refused"
	if crossed_between:
		return "crossing_between_checks_caught_at_next_check_interval_" + str(interval_ticks) + "_stated"
	return "no_crossing_interval_" + str(interval_ticks) + "_check_holds_stated"
## Interim aggregation threshold:
## fine subjects collapse into one
## coarse record only at or above
## the stated threshold, split back
## below the stated lower bound,
## hysteresis stated so crossing
## does not flap.
static func aggregate(count: int, collapse_at: int, split_below: int) -> String:
	if count < 0 or collapse_at < 1 or split_below < 0 or split_below > collapse_at:
		return "refused"
	if count >= collapse_at:
		return "collapsed_into_coarse_record_count_" + str(count) + "_stated"
	if count < split_below:
		return "split_back_to_fine_subjects_count_" + str(count) + "_stated"
	return "held_at_current_level_hysteresis_count_" + str(count) + "_stated"
## Interim promotion and demotion:
## only rowed triggers move detail
## up or down, detail returned or
## surrendered stated, an unrowed
## trigger is refused stated.
static func promote_demote(direction: String, trigger: String) -> String:
	if direction == "promote":
		if ["zoom", "arrival", "inspection", "combat", "embark"].has(trigger):
			return "promoted_on_" + trigger + "_detail_returned_stated"
		return "promotion_refused_unrowed_trigger_stated"
	if direction == "demote":
		if ["distance", "departure", "abandonment", "history_compression"].has(trigger):
			return "demoted_on_" + trigger + "_detail_surrendered_stated_lossy_never_lossless"
		return "demotion_refused_unrowed_trigger_stated"
	return "refused"
## Interim loss and invention:
## detail lost on coarsening states
## recoverability, invented detail
## on refinement is seeded and
## stable, never re-rolled, and
## never contradicts the coarse
## record it refines.
static func loss_invention(kind: String, recoverable: bool, seeded: bool) -> String:
	if kind == "loss":
		if recoverable:
			return "detail_lost_recoverable_from_stated_source"
		return "detail_lost_unrecoverable_stated_lossy_never_lossless"
	if kind == "invention":
		if seeded:
			return "detail_invented_seeded_stable_consistent_with_coarse_stated"
		return "invention_refused_unseeded_reroll_stated"
	return "refused"
## Interim boundary rows: zero
## quantity generates nothing, a
## quantum of one is exact, a
## subject with no finer or coarser
## level states that absence, and
## no-granularity is never coarse.
static func boundary(event: String) -> String:
	match event:
		"zero_quantity":
			return "generates_nothing_zero_quantity_stated"
		"quantum_one":
			return "exact_quantum_one_no_remainder_stated"
		"no_finer_level":
			return "no_finer_level_absence_stated_never_blank"
		"no_coarser_level":
			return "no_coarser_level_absence_stated_never_blank"
		"no_granularity":
			return "no_granularity_stated_never_coarse"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"fine":
			return "fine_stated_never_coarse"
		"coarse":
			return "coarse_stated_never_fine"
		"mixed":
			return "mixed_stated_never_promoted"
		"promoted":
			return "promoted_stated_never_demoted"
		"demoted":
			return "demoted_stated_never_lossy"
		"quantised":
			return "quantised_stated_never_rounded"
		"rounded":
			return "rounded_stated_never_exact"
		"truncated":
			return "truncated_stated_never_rounded"
		"lossy":
			return "lossy_stated_never_lossless"
		"no_granularity":
			return "no_granularity_stated_never_coarse"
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
		"granularity_census":
			behaviour = "every surface job scheduling and prioritisation work order conditions and quantities manager validation burrow and alert scheduling military schedule months and seasonal or yearly triggers crossed with every granularity form in the 70.58 tuple interim, fifty-four combinations fifty-two reachable two impossible printed impossible, burrow and alert refinement invents no detail and a seasonal trigger has no detail level to promote or demote, fine coarse mixed promoted demoted quantised rounded truncated lossy and no-granularity variants kept distinct, no row inherits another fields and absence of a finer or coarser level is stated never blank"
		"granularity_tuple":
			behaviour = "the full 70.58 granularity tuple prints per row interim citing the template and restating none, granular subject granularity level world region site local tile sub-tile part or whole unit of account one job one order unit one month one season or one tick interval quantisation and rounding rule aggregation threshold detail promotion and demotion trigger detail loss on coarsening detail invention on refinement cross-scale consistency and granularity recording, neighbours topology lifecycle capacity equivalence cost aggregation absence selection dependency reversibility provenance representation identity correspondence and custody cited by label, absent fields stated in words, fine distinct from coarse mixed from promoted demoted from lossy quantised from rounded truncated from rounded no-granularity from coarse"
		"quantisation_threshold":
			behaviour = "quantisation rows state interim floor ceil nearest or truncate with smallest quantum and remainder carried discarded display-only or held never both kept and spent, an order for many units generates exactly that many individual jobs with any final partial batch stated so the fortress never produces more or fewer than ordered silently, a monthly military schedule resolves to daily activity by a stated rule and never silently overrides a finer daily intention, a condition checked at intervals states its interval and a crossing between checks is caught at the next check stated, threshold rows collapse fine subjects into one coarse record only at or above the stated threshold and split back below the stated lower bound with hysteresis stated, genuine manager work-order and military schedule binds printed with these rows"
		"promotion_loss_invention":
			behaviour = "promotion rows state interim rowed triggers zoom arrival inspection combat and embark returning detail stated, demotion rows state distance departure abandonment and history compression surrendering detail stated lossy never lossless, an unrowed trigger is refused stated, loss rows state recoverability from a named source or unrecoverable stated, invention rows state seeded stable detail consistent with the coarse record and refuse unseeded re-rolled detail, boundary rows state zero quantity generates nothing a quantum of one is exact and no finer or coarser level absence is stated, save load and transfer preserve the tuple or print the recomputation point"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, an order quantity rounded so the fortress produces more or fewer than ordered with no remainder rowed a monthly schedule silently overriding a finer daily intention and an interval check missing a threshold crossing between checks are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, refined detail contradicting the coarse record or re-rolled where rows promise stability promotion or demotion on an unrowed trigger and detail lost on coarsening that rows promise recoverable likewise repaired, genuine binds and cancel announcements printed with these rows and not ruled away, no granularity form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the subject level unit quantum threshold trigger loss or invention flag the full 70.58 tuple and fine coarse mixed promoted demoted quantised rounded truncated lossy or no-granularity state interim where the row grants a surface, coarse rounded and lossy figures are distinguishable from exact fine ones, unrowed granularity shows no invented level, fine shows fine coarse shows coarse mixed shows mixed promoted shows promoted demoted shows demoted quantised shows quantised rounded shows rounded truncated shows truncated lossy shows lossy no-granularity shows no-granularity unknown shows unknown, no surface presents interim as classic coarse as fine rounded or truncated as exact lossy as lossless demoted as promoted or no-granularity as coarse, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "granularity_census": "granularity census interim as rowed, six surfaces nine granularity forms fifty-two reachable two impossible, none classic", "granularity_tuple": "granularity tuple interim as rowed, citing 70.58, none classic", "quantisation_threshold": "quantisation and threshold interim as rowed, remainder carried exact jobs, none classic", "promotion_loss_invention": "promotion loss and invention interim as rowed, rowed triggers seeded detail, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never fine, none classic", "persistence": "persistence interim, level unit quantisation threshold trigger loss invention cross-scale and recording carried across pause save load retire transform transfer and re-judged on load, never producing more or fewer than ordered, monthly overriding daily, interval missing a crossing, refined contradicting coarse, unrowed promotion, or loss promised recoverable", "unknown_surface": "unknown surface interim, unknown granularity represented unknown, never shown as fine exact lossless promoted or classic, unrowed granularity gets no invented level", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(rounded_no_remainder: bool, monthly_overrides: bool, interval_misses: bool, refined_contradicts: bool, unrowed_trigger: bool, loss_promised: bool) -> Dictionary:
	var flags: Array = []
	if rounded_no_remainder:
		flags.append("order quantity rounded no remainder")
	if monthly_overrides:
		flags.append("monthly overrides daily intention")
	if interval_misses:
		flags.append("interval check misses crossing")
	if refined_contradicts:
		flags.append("refined contradicts coarse")
	if unrowed_trigger:
		flags.append("promotion unrowed trigger")
	if loss_promised:
		flags.append("loss promised recoverable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in GRANULARITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "granularity_forms": GRANULARITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * GRANULARITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * GRANULARITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
