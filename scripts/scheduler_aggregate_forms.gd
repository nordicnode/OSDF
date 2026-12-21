class_name SchedulerAggregateForms
extends RefCounted
## Prompt 14.77 sole owner: interim
## scheduler aggregation forms,
## aggregated subject and member
## set, grouping key, inclusion,
## weighting, empty-group and
## disaggregation. Distinct from
## 14.52 queue rollups, cited not
## restated. Cites host 14.76,
## neighbours 14.46/14.47,
## template 70.66, registers
## 140.51/444.48 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## MANAGER_NEW_ORDER and the other
## manager binds, D_STOCKPILES,
## D_BURROWS and its binds,
## D_MILITARY_ALERTS and
## BUILDJOB_NOW, so job, manager,
## burrow, alert and do-it-now
## surfaces are evidenced in
## outline; announcements pin
## CANCEL_JOB, CONSTRUCTION_
## SUSPENDED and QUOTA_FILLED
## A_D:D_D. Research R1 pins the
## job auction checked every 100
## ticks staggered with heap cap
## 2000 and highest value winning,
## designation priority 1-7
## strict; R11 pins manager
## quantity 0 perpetual with no
## 30-job cap. Zero aggregation,
## grouping, weighted,
## disaggregation, overflow or
## rollup vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20; the one
## average hit is the init texture
## filtering comment). No classic
## grouping key, inclusion rule,
## weighting, empty-group form,
## overflow bound, rounding point
## or disaggregation rule
## evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-250-01-F18-14-77-aggregation,
## spec VERIFY-71-01-F20-14-77-aggregation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-250-01-F18-14-77-aggregation"
const SPEC_VERIFY := "VERIFY-71-01-F20-14-77-aggregation"
const GENUINE := {"joblist_bind_evidenced": true, "manager_binds_evidenced": true, "stockpiles_bind_evidenced": true, "burrows_binds_evidenced": true, "military_alerts_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_perpetual_evidenced": true, "grouping_key_evidenced": false, "inclusion_rule_evidenced": false, "weighting_evidenced": false, "empty_group_form_evidenced": false, "overflow_bound_evidenced": false, "rounding_point_evidenced": false, "disaggregation_rule_evidenced": false, "aggregation_recording_evidenced": false}
const SURFACES := ["job_queue_counts", "scheduled_order_totals", "seasonal_automation_tallies", "workshop_profile_summaries", "burrow_alert_counts", "pending_task_readouts"]
const AGGREGATION_FORMS := ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"]
const FORMS := ["aggregation_census", "aggregation_tuple", "grouping_inclusion_weighting", "empty_overflow_rounding_disaggregation_boundary", "hazard_labelling", "aggregation_surface"]
const VARIANTS := ["unaggregated", "aggregated", "grouped", "weighted", "empty_group", "overflowed", "rounded", "disaggregated", "no_aggregation"]
const KINDS := ["sum", "count", "average", "maximum", "minimum", "concatenation", "none"]
static func reachable(surface: String, aggregation_form: String) -> bool:
	if not SURFACES.has(surface) or not AGGREGATION_FORMS.has(aggregation_form):
		return false
	if surface == "seasonal_automation_tallies" and aggregation_form == "weighting":
		return false
	if surface == "burrow_alert_counts" and aggregation_form == "disaggregation_rule":
		return false
	return true
const HAZARDS := {
	"queue_count_includes_suspended_excluded_by_inclusion": "repaired interim",
	"pending_total_rounds_subtotals_before_summing": "repaired interim",
	"aggregate_by_unrowed_aggregation_rule": "repaired interim",
	"total_counted_without_rowed_member_set": "repaired interim",
	"weighting_invented_contrary_to_rows": "repaired interim",
	"empty_group_presented_as_unaggregated": "repaired interim",
	"overflowed_presented_as_rounded": "repaired interim",
}
## Interim combine: members combine
## only on the rowed kind, never a
## blended or unnamed kind; an
## empty member set prints its
## empty-group row, never zero
## passed off as a real total.
## Average floors and states its
## remainder; concatenation joins
## in member order.
static func combine(kind: String, values: Array) -> String:
	if not KINDS.has(kind):
		return "aggregation_refused_unrowed_kind_nothing_aggregated_stated"
	if kind == "none":
		return "no_aggregation_kind_none_members_" + str(values.size()) + "_stated_never_unaggregated"
	if values.is_empty():
		return "empty_group_no_members_stated_never_unaggregated"
	var total := 0
	var hi: int = values[0]
	var lo: int = values[0]
	var parts: Array = []
	for v in values:
		total += int(v)
		hi = maxi(hi, int(v))
		lo = mini(lo, int(v))
		parts.append(str(int(v)))
	match kind:
		"sum":
			return "aggregated_sum_" + str(total) + "_members_" + str(values.size()) + "_stated"
		"count":
			return "aggregated_count_" + str(values.size()) + "_members_stated_never_sum"
		"average":
			return "aggregated_average_" + str(total / values.size()) + "_members_" + str(values.size()) + "_remainder_" + str(total % values.size()) + "_stated_never_rounded_silently"
		"maximum":
			return "aggregated_maximum_" + str(hi) + "_members_" + str(values.size()) + "_stated"
		"minimum":
			return "aggregated_minimum_" + str(lo) + "_members_" + str(values.size()) + "_stated"
		"concatenation":
			return "aggregated_concatenation_" + ",".join(parts) + "_members_" + str(values.size()) + "_stated"
	return "refused"
## Interim inclusion: only members
## the rowed inclusion rule admits
## count toward the aggregate, so
## suspended jobs the rule excludes
## never overstate runnable work;
## no rowed rule, no total.
static func included_count(total_members: int, excluded_members: int, rule_rowed: bool) -> String:
	if not rule_rowed:
		return "aggregation_refused_no_rowed_inclusion_rule_nothing_counted_stated"
	if total_members < 0 or excluded_members < 0 or excluded_members > total_members:
		return "refused"
	return "grouped_included_" + str(total_members - excluded_members) + "_of_" + str(total_members) + "_excluded_" + str(excluded_members) + "_stated_never_counted"
## Interim weighting: a member
## counts at its stated weight
## only where weighting is rowed;
## invented weighting is refused
## and the unweighted total is
## never shown as weighted.
static func weighted_sum(values: Array, weights: Array, weighting_rowed: bool) -> String:
	if not weighting_rowed:
		return "weighting_refused_none_rowed_unweighted_total_stated_never_weighted"
	if values.size() != weights.size() or values.is_empty():
		return "refused"
	var total := 0
	for i in values.size():
		if int(weights[i]) < 0:
			return "refused"
		total += int(values[i]) * int(weights[i])
	return "weighted_sum_" + str(total) + "_members_" + str(values.size()) + "_weights_stated_never_unweighted"
## Interim empty group: the group
## prints zero, blank, omitted or
## an explicit empty marker
## exactly as stated, keeping
## empty-group strictly apart
## from unaggregated.
static func empty_group(policy: String) -> String:
	match policy:
		"zero":
			return "empty_group_prints_zero_stated_never_unaggregated"
		"blank":
			return "empty_group_prints_blank_stated_never_unaggregated"
		"omitted":
			return "empty_group_omitted_stated_never_unaggregated"
		"marker":
			return "empty_group_explicit_marker_stated_never_unaggregated"
	return "refused"
## Interim overflow: past the
## stated bound the value
## saturates, wraps, truncates or
## refuses exactly as stated;
## exactly at the bound is not
## overflow, and overflowed is
## never mere rounding.
static func overflow(value: int, bound: int, policy: String) -> String:
	if bound <= 0 or value < 0:
		return "refused"
	if value <= bound:
		return "aggregated_" + str(value) + "_inside_bound_" + str(bound) + "_stated_never_overflowed"
	match policy:
		"saturate":
			return "overflowed_value_" + str(value) + "_saturates_at_bound_" + str(bound) + "_stated_never_rounded"
		"wrap":
			return "overflowed_value_" + str(value) + "_wraps_to_" + str(value % (bound + 1)) + "_bound_" + str(bound) + "_stated_never_rounded"
		"truncate":
			return "overflowed_value_" + str(value) + "_truncates_to_bound_" + str(bound) + "_excess_" + str(value - bound) + "_stated_never_rounded"
		"refuse":
			return "overflowed_value_" + str(value) + "_refused_past_bound_" + str(bound) + "_stated_never_rounded"
	return "refused"
## Interim rounding: precision and
## direction are stated, and
## rounding happens once at
## presentation on the member
## total, never per subtotal
## before summing.
static func rounded_total(member_total: int, precision: int, direction: String) -> String:
	if member_total < 0 or precision <= 0:
		return "refused"
	var whole: int = member_total / precision
	var rem: int = member_total % precision
	match direction:
		"floor":
			return "rounded_" + str(whole * precision) + "_precision_" + str(precision) + "_floor_remainder_" + str(rem) + "_stated_at_presentation_never_per_subtotal"
		"ceil":
			var up: int = whole + (1 if rem > 0 else 0)
			return "rounded_" + str(up * precision) + "_precision_" + str(precision) + "_ceil_remainder_" + str(rem) + "_stated_at_presentation_never_per_subtotal"
		"nearest":
			var near: int = whole + (1 if rem * 2 >= precision else 0)
			return "rounded_" + str(near * precision) + "_precision_" + str(precision) + "_nearest_remainder_" + str(rem) + "_stated_at_presentation_never_per_subtotal"
	return "refused"
## Interim disaggregation: the
## aggregate returns to members
## exactly where member values
## survive; where they do not,
## what is lost is stated and the
## split remainder is never
## silently dropped.
static func disaggregate(total: int, members: int, member_values_survive: bool) -> String:
	if total < 0 or members <= 0:
		return "refused"
	if member_values_survive:
		return "disaggregated_total_" + str(total) + "_members_" + str(members) + "_member_values_restored_exactly_stated"
	return "disaggregated_total_" + str(total) + "_members_" + str(members) + "_each_" + str(total / members) + "_remainder_" + str(total % members) + "_stated_member_values_lost_stated_never_restored"
## Interim boundary rows: absence
## of a subject, a member set, a
## grouping key, an inclusion
## rule or a weighting is stated
## in words, never blank, and a
## surface with no aggregation
## prints its no-aggregation row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_aggregated_subject_absence_stated_never_blank"
		"no_member_set":
			return "no_member_set_absence_stated_never_blank"
		"no_grouping_key":
			return "no_grouping_key_absence_stated_never_blank"
		"no_inclusion_rule":
			return "no_inclusion_rule_absence_stated_nothing_counted"
		"no_weighting":
			return "no_weighting_absence_stated_unweighted_never_blank"
		"no_aggregation":
			return "no_aggregation_kind_none_stated_never_unaggregated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unaggregated":
			return "unaggregated_stated_never_aggregated"
		"aggregated":
			return "aggregated_stated_never_grouped"
		"grouped":
			return "grouped_stated_never_weighted"
		"weighted":
			return "weighted_stated_never_empty_group"
		"empty_group":
			return "empty_group_stated_never_overflowed"
		"overflowed":
			return "overflowed_stated_never_rounded"
		"rounded":
			return "rounded_stated_never_disaggregated"
		"disaggregated":
			return "disaggregated_stated_never_no_aggregation"
		"no_aggregation":
			return "no_aggregation_stated_never_unaggregated"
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
		"aggregation_census":
			behaviour = "every surface job queue counts scheduled order totals seasonal automation tallies workshop profile summaries burrow and alert counts and pending-task readouts crossed with every aggregation form in the 70.66 tuple interim, sixty combinations fifty-eight reachable two impossible printed impossible, seasonal automation tallies carry no member weighting of their own and burrow and alert counts print no disaggregation back to members, unaggregated aggregated grouped weighted empty-group overflowed rounded disaggregated and no-aggregation variants kept distinct, no row inherits another fields and absence of an aggregated subject a member set a grouping key an inclusion rule or a weighting is stated never blank, a surface with no aggregation prints its no-aggregation row explicitly"
		"aggregation_tuple":
			behaviour = "the full 70.66 aggregation tuple prints per row interim citing the template and restating none, aggregated subject member set aggregation kind sum count average maximum minimum concatenation or none grouping key inclusion rule weighting empty-group handling overflow and rounding handling disaggregation rule and aggregation recording, aggregated subjects a queue count an order total a pending-task sum an average wait readout or a concatenated schedule line and member sets jobs orders workshops burrows alerts tasks or scheduled entries exactly as rowed, neighbours allocation dependency measurement granularity capacity selection failure absence and provenance cited by label, absent fields stated in words, unaggregated distinct from aggregated aggregated from grouped grouped from weighted weighted from empty-group empty-group from overflowed overflowed from rounded rounded from disaggregated disaggregated from no-aggregation empty-group from unaggregated"
		"grouping_inclusion_weighting":
			behaviour = "grouping rows state interim what subject is aggregated from which member set under what grouping key and inclusion rule and what weighting each member carries before it counts toward the aggregate, members combine only on the rowed kind never a blended or unnamed kind, suspended jobs the inclusion rule excludes never count toward runnable work, weighting only where rowed at its stated weight, genuine job-list manager stockpiles burrows military-alerts and do-it-now binds and the heap-capped auction with strict designation priority printed with these rows"
		"empty_overflow_rounding_disaggregation_boundary":
			behaviour = "empty-group rows state interim whether the group prints zero blank omitted or an explicit empty marker, overflowed rows state the bound what counts as overflow rather than mere rounding and whether the value saturates wraps truncates or refuses with no invented classic bound, rounded rows state precision direction and that rounding happens once at presentation on the member total never per workshop subtotal before summing, disaggregated rows state how the aggregate returns to members whether member values survive aggregation and what is lost when they do not with the split remainder stated, boundary rows state no subject no member set no grouping key no inclusion rule no weighting and no aggregation in words never blank, save load and transfer preserve subject member set kind grouping key inclusion weighting empty-group overflow rounding and disaggregation handling or print the recomputation point so a reload neither counts excluded members nor presents empty-group as unaggregated"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a queue count including suspended jobs the inclusion rule excludes so the aggregate overstates runnable work and a pending total rounding each workshop subtotal before summing drifting from the member-level sum and an aggregate declared by an unrowed aggregation rule or a total counted without its rowed member set and weighting invented contrary to rows and empty-group presented as unaggregated and overflowed presented as rounded are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel suspended and quota-filled announcements printed with these rows and not ruled away, no aggregation form collapsed and no quirk silently preserved fixed or presented as classic"
		"aggregation_surface":
			behaviour = "each row states the subject member set kind grouping key inclusion weighting empty-group handling overflow and rounding handling disaggregation rule or recording flag the full 70.66 tuple and unaggregated aggregated grouped weighted empty-group overflowed rounded disaggregated or no-aggregation state interim where the row grants a surface, empty-group is distinguishable from unaggregated overflowed from rounded and no-aggregation from unaggregated, unrowed aggregation shows no invented total, unaggregated shows unaggregated aggregated shows aggregated grouped shows grouped weighted shows weighted empty-group shows empty-group overflowed shows overflowed rounded shows rounded disaggregated shows disaggregated no-aggregation shows no-aggregation unknown shows unknown, no surface presents interim as classic empty-group as unaggregated overflowed as rounded or no-aggregation as unaggregated, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "aggregation_census": "aggregation census interim as rowed, six surfaces ten aggregation forms fifty-eight reachable two impossible, none classic", "aggregation_tuple": "aggregation tuple interim as rowed, citing 70.66, none classic", "grouping_inclusion_weighting": "grouping inclusion and weighting interim as rowed, rowed rule only, none classic", "empty_overflow_rounding_disaggregation_boundary": "empty-group overflow rounding disaggregation and boundary interim as rowed, empty-group never unaggregated, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "aggregation_surface": "aggregation surface interim as rowed, unknown never aggregated, none classic", "persistence": "persistence interim, subject member set kind grouping key inclusion weighting empty-group overflow rounding disaggregation handling and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed rule, total without member set, invented weighting, empty-group as unaggregated, overflowed as rounded, or no-aggregation as unaggregated", "unknown_surface": "unknown surface interim, unknown aggregation represented unknown, never shown as aggregated unaggregated or classic, unrowed aggregation gets no invented total", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(suspended_counted: bool, subtotal_rounding: bool, unrowed_aggregate: bool, no_member_set: bool, invented_weighting: bool, empty_as_unaggregated: bool, overflow_as_rounded: bool) -> Dictionary:
	var flags: Array = []
	if suspended_counted:
		flags.append("queue count includes suspended excluded by inclusion")
	if subtotal_rounding:
		flags.append("pending total rounds subtotals before summing")
	if unrowed_aggregate:
		flags.append("aggregate by unrowed aggregation rule")
	if no_member_set:
		flags.append("total counted without rowed member set")
	if invented_weighting:
		flags.append("weighting invented contrary to rows")
	if empty_as_unaggregated:
		flags.append("empty-group presented as unaggregated")
	if overflow_as_rounded:
		flags.append("overflowed presented as rounded")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in AGGREGATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "aggregation_forms": AGGREGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * AGGREGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * AGGREGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 10, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
