class_name ReportAggregationCompositionForms
extends RefCounted
## Prompt 13.54 sole owner: report aggregation forms.
## Host Prompt 13.53 cited, restated none; cites
## allocation 70 and dependency 60 (shares,
## blocking), measurement 36 and granularity 63
## (units, resolution), capacity 56 and selection 50
## (bounds, membership), failure 47 and absence 43
## (empty-group/overflow handling), provenance 48
## (recording), 70.66 aggregation template,
## registers 140.51/444.48 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero aggregat/grouping/weighting/disaggregat/
## empty-group/concatenat tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three; maximum hits are
## d_init population/visitor/invader/seed caps only).
## No aggregated subject, member set, aggregation
## kind, grouping key, inclusion rule, weighting,
## empty-group handling, overflow and rounding
## handling, disaggregation rule or aggregation
## recording rule is evidenced for reports, and no
## classic report aggregation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-71-01-F19-13-54-aggregation,
## VERIFY-151-01-F18-13-54-aggregation, template 70.66.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-151-01-F18-13-54-aggregation"
const SPEC_VERIFY := "VERIFY-71-01-F19-13-54-aggregation"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "aggregated_subject_evidenced": false, "member_set_evidenced": false, "aggregation_kind_evidenced": false, "grouping_key_evidenced": false, "inclusion_rule_evidenced": false, "weighting_evidenced": false, "empty_group_handling_evidenced": false, "overflow_and_rounding_handling_evidenced": false, "disaggregation_rule_evidenced": false, "aggregation_recording_evidenced": false}
const SURFACES := ["announcement_combat_and_job_report_listings", "repeated_report_collapsing", "category_headings_and_counts", "dated_event_groupings", "search_results"]
const FORMS := ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_combat_and_job_report_listings": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"repeated_report_collapsing": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"category_headings_and_counts": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"dated_event_groupings": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "empty_group_handling", "overflow_and_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"search_results": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_and_rounding_handling", "aggregation_recording"],
}
const HAZARDS := {
	"category_heading_double_counts_collapsed_repeats": "repaired interim",
	"dated_grouping_averages_dates_across_seasons_inventing_midpoint": "repaired interim",
	"aggregate_unrowed_rule_or_total_without_member_set": "repaired interim",
	"weighting_invented_contrary_to_rows": "repaired interim",
	"empty_group_presented_unaggregated_or_overflowed_rounded": "repaired interim",
	"no_aggregation_collapsed_unaggregated": "repaired interim",
}
## One census row interim: surface x aggregation
## form, full 70.66 tuple fields cited. Impossible
## print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"aggregated_subject":
				behaviour = "the aggregated subject, a report count, a collapsed repeat total, a category heading, a concatenated report line, an earliest or latest date marker or no aggregated subject at all exactly as rowed and never assumed, is printed interim citing allocation (round 70) and dependency (round 60), unaggregated distinct from aggregated, aggregated from grouped, grouped from weighted, weighted from empty-group, empty-group from overflowed, overflowed from rounded, rounded from disaggregated, disaggregated from no-aggregation, empty-group from unaggregated, absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting stated in words never left blank, a surface with no aggregation printing its no-aggregation row explicitly, a category heading never counting reports already collapsed into a repeat total"
			"member_set":
				behaviour = "the member set, reports, announcements, combat entries, job messages, categories, dated events or no member set at all as rowed, is printed interim, no total counted without its rowed member set and no aggregate declared by an unrowed aggregation rule"
			"aggregation_kind":
				behaviour = "the aggregation kind, sum, count, average, maximum, minimum, concatenation or none as rowed and never a blended or unnamed kind, is printed interim citing measurement (round 36) and granularity (round 63), a dated grouping never averaging event dates across seasons the grouping key separates or inventing a midpoint no row states"
			"grouping_key":
				behaviour = "the grouping key deciding which members share a group is printed interim citing measurement (round 36) and granularity (round 63), and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate stated"
			"inclusion_rule":
				behaviour = "the inclusion rule deciding which members count toward the aggregate is printed interim citing capacity (round 56) and selection (round 50), no member counted or excluded by an unrowed rule"
			"weighting":
				behaviour = "the weighting each member carries before it counts toward the aggregate is printed interim citing capacity (round 56) and selection (round 50), weighting never invented contrary to rows, weighted kept strictly apart from grouped and from empty-group"
			"empty_group_handling":
				behaviour = "empty-group handling, whether the group prints zero, blank, omitted or an explicit empty marker, is printed interim citing failure (round 47) and absence (round 43), empty-group kept strictly apart from unaggregated and never presented as unaggregated"
			"overflow_and_rounding_handling":
				behaviour = "overflow and rounding handling is printed interim citing failure (round 47) and absence (round 43), the bound, what counts as overflow rather than mere rounding, and whether the value saturates, wraps, truncates or refuses stated with no invented classic bound, rounded rows stating precision, rounding direction and whether rounding happens per member, per group or only at presentation, overflowed kept strictly apart from rounded"
			"disaggregation_rule":
				behaviour = "the disaggregation rule, how the aggregate returns to members, whether member values survive aggregation and what is lost when they do not, is printed interim, disaggregated kept strictly apart from rounded and from no-aggregation"
			"aggregation_recording":
				behaviour = "aggregation recording is printed interim citing provenance (round 48), whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save, load and destruction stated, no-aggregation never carrying an aggregated subject, member set, grouping key, inclusion rule or weighting"
	return {"ok": true, "classic": false, "reachable": reachable, "aggregated_subject": "aggregated subject interim (report count/collapsed repeat total/category heading/concatenated report line/earliest or latest date marker/no aggregated subject as rowed), no aggregated subject stated in words where that is the ruling, unaggregated distinct from aggregated, empty-group from unaggregated, disaggregated from no-aggregation", "member_set": "member set interim (reports/announcements/combat entries/job messages/categories/dated events/no member set as rowed), no member set stated in words where that is the ruling, total never counted without its rowed member set", "aggregation_kind": "aggregation kind interim (sum/count/average/maximum/minimum/concatenation/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind", "grouping_key": "grouping key interim, no grouping key stated in words where that is the ruling, shown or hidden behind the aggregate stated", "inclusion_rule": "inclusion rule interim, no inclusion rule stated in words where that is the ruling, member never counted or excluded by an unrowed rule", "weighting": "weighting interim, no weighting stated in words where that is the ruling, weighting never invented contrary to rows, weighted distinct from grouped", "empty_group_handling": "empty-group handling interim, group prints zero/blank/omitted/explicit empty marker as rowed, empty-group distinct from unaggregated", "overflow_and_rounding_handling": "overflow and rounding handling interim, bound and saturate/wrap/truncate/refuse as rowed with no invented classic bound, precision, direction and per-member/per-group/presentation stated, overflowed distinct from rounded", "disaggregation_rule": "disaggregation rule interim, member survival and loss stated, disaggregated distinct from rounded and from no-aggregation", "aggregation_recording": "aggregation recording interim, no record stated in words where that is the ruling, no-aggregation never carrying an aggregated subject, member set, grouping key, inclusion rule or weighting", "persistence": "persistence across save, load, transform and transfer interim, aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group, overflow and rounding and disaggregation state preserved or recomputation point printed, aggregate/group/weight/round/disaggregate rowed transitions, a reload neither double-counting collapsed repeats under a category heading nor averaging dated events across seasons into an invented midpoint, a contradicted row reopens its Check", "unknown_aggregation": "unknown aggregation interim, unknown represented unknown, never shown as unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation, unrowed aggregation gets no invented member set, grouping key, inclusion rule or weighting ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Aggregation assessment interim: category heading
## double-counting collapsed repeats, dated grouping
## averaging across seasons inventing a midpoint,
## aggregate by unrowed rule or total without member
## set, invented weighting, empty-group as
## unaggregated or overflowed as rounded,
## no-aggregation collapsed into unaggregated flagged.
static func assess(category_heading_double_counts_collapsed_repeats: bool, dated_grouping_averages_dates_across_seasons_inventing_midpoint: bool, aggregate_unrowed_rule_or_total_without_member_set: bool, weighting_invented_contrary_to_rows: bool, empty_group_presented_unaggregated_or_overflowed_rounded: bool, no_aggregation_collapsed_unaggregated: bool) -> Dictionary:
	var flags: Array = []
	if category_heading_double_counts_collapsed_repeats:
		flags.append("a category heading counting reports already collapsed into a repeat total, double-counting every repeated entry")
	if dated_grouping_averages_dates_across_seasons_inventing_midpoint:
		flags.append("a dated grouping averaging event dates across seasons the grouping key separates, inventing a midpoint no row states")
	if aggregate_unrowed_rule_or_total_without_member_set:
		flags.append("an aggregate declared by an unrowed aggregation rule, or a total counted without its rowed member set")
	if weighting_invented_contrary_to_rows:
		flags.append("weighting invented contrary to rows")
	if empty_group_presented_unaggregated_or_overflowed_rounded:
		flags.append("empty-group presented as unaggregated, or overflowed as rounded")
	if no_aggregation_collapsed_unaggregated:
		flags.append("no-aggregation collapsed into unaggregated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
