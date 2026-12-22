class_name PanelAggregationCompositionForms
extends RefCounted

## Prompt 16.51 sole owner: panel aggregation
## forms -- aggregated subject and member set,
## grouping key, inclusion, weighting,
## empty-group and disaggregation table for
## menu and list headings, stock and citizen
## panel totals, category counts, filtered-list
## summaries and scroll position readouts and
## selection counts, the aggregation and
## composition layer only. Distinct file and
## class PanelAggregationCompositionForms from
## Prompt 16.50 PanelAllocationForms
## (panel_allocation_forms.gd), from the
## earlier Prompt 16.26 panel aggregation
## owner PanelAggregationForms
## (panel_aggregation_forms.gd, room/zone
## value rollups, occupant totals and contents
## composition), which stays untouched and is
## re-validated preserved in the gate, and
## from every earlier panel owner 16 to 16.49
## named in those files and their
## predecessors, whose owners stay untouched
## and are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.50
## exactly as the spec states for 16.51, the
## single aggregation record template 70.66
## (aggregated subject, member set,
## aggregation kind
## (sum/count/average/maximum/minimum/
## concatenation/none), grouping key,
## inclusion rule, weighting, empty-group
## handling, overflow and rounding handling,
## disaggregation rule, aggregation recording,
## unknown and no-aggregation, VERIFY status
## per row), subordinate registers 140.51 and
## 444.48 by label only, neighbours by label
## only (allocation 70 and dependency 60 for
## shares and blocking; measurement 36 and
## granularity 63 for units and resolution;
## capacity 56 and selection 50 for bounds and
## membership; failure 47 and absence 43 for
## empty-group and overflow handling;
## provenance 48 for recording), and fixture
## contract 6.14. This insert mints no rival
## aggregation vocabulary and prints only its
## own rows instantiating the 70.66 template;
## built before 70.66 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.66.
##
## No faithful quirk -- a filtered panel total
## counting entries the filter excludes, so
## heading and visible members never
## reconcile, and a category average weighting
## each category equally where rows weight by
## member count, skewing the printed figure;
## an aggregate declared by an unrowed
## aggregation rule or a total counted without
## its rowed member set; and weighting
## invented contrary to rows -- is silently
## preserved or fixed; each of the exactly 3
## hazards is ruled repaired interim below,
## labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented.
## PARTIAL naming the 1 open row
## VERIFY-71-01-F22-16-51-aggregation (owner
## Prompt 16.51, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 panel aggregated subjects,
## member sets, aggregation kinds, grouping
## keys, inclusion rules, weightings,
## empty-group handling, overflow and rounding
## handling, disaggregation rules and
## recording for every row below are unpinned,
## no remembered classic behaviour and no
## invented classic aggregation behaviour are
## baked in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system. Interim rows are project-
## chosen and non-classic.

const PROMPT_OWNER := "16.51"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-71-01-F22-16-51-aggregation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_list_headings",
	"stock_citizen_panel_totals",
	"category_counts",
	"filtered_list_summaries",
	"scroll_position_selection_counts",
]

const FORMS: Array[String] = [
	"aggregated_subject",
	"member_set",
	"aggregation_kind",
	"grouping_key",
	"inclusion_rule",
	"weighting",
	"empty_group_handling",
	"overflow_rounding_handling",
	"disaggregation_rule",
	"aggregation_recording",
]

const STEPS: Array[String] = [
	"aggregate", "group", "weight", "round", "disaggregate",]

const MATRIX := {
	"menu_list_headings": {
		"aggregated_subject": "subject_menulistheadings", "member_set": "members_menulistheadings", "aggregation_kind": "kind_menulistheadings", "grouping_key": "key_menulistheadings", "inclusion_rule": "inclusion_menulistheadings", "weighting": "weighting_menulistheadings", "empty_group_handling": "empty_menulistheadings", "overflow_rounding_handling": "overflow_menulistheadings", "disaggregation_rule": "disaggregation_menulistheadings", "aggregation_recording": "recording_menulistheadings"
	},
	"stock_citizen_panel_totals": {
		"aggregated_subject": "subject_stockcitizenpaneltotals", "member_set": "members_stockcitizenpaneltotals", "aggregation_kind": "kind_stockcitizenpaneltotals", "grouping_key": "key_stockcitizenpaneltotals", "inclusion_rule": "inclusion_stockcitizenpaneltotals", "weighting": "weighting_stockcitizenpaneltotals", "empty_group_handling": "empty_stockcitizenpaneltotals", "overflow_rounding_handling": "overflow_stockcitizenpaneltotals", "disaggregation_rule": "disaggregation_stockcitizenpaneltotals", "aggregation_recording": "recording_stockcitizenpaneltotals"
	},
	"category_counts": {
		"aggregated_subject": "subject_categorycounts", "member_set": "members_categorycounts", "aggregation_kind": "kind_categorycounts", "grouping_key": "key_categorycounts", "inclusion_rule": "inclusion_categorycounts", "weighting": "weighting_categorycounts", "empty_group_handling": "empty_categorycounts", "overflow_rounding_handling": "overflow_categorycounts", "disaggregation_rule": "disaggregation_categorycounts", "aggregation_recording": "recording_categorycounts"
	},
	"filtered_list_summaries": {
		"aggregated_subject": "subject_filteredlistsummaries", "member_set": "members_filteredlistsummaries", "aggregation_kind": "kind_filteredlistsummaries", "grouping_key": "key_filteredlistsummaries", "inclusion_rule": "inclusion_filteredlistsummaries", "weighting": "weighting_filteredlistsummaries", "empty_group_handling": "empty_filteredlistsummaries", "overflow_rounding_handling": "overflow_filteredlistsummaries", "disaggregation_rule": "disaggregation_filteredlistsummaries", "aggregation_recording": "recording_filteredlistsummaries"
	},
	"scroll_position_selection_counts": {
		"aggregated_subject": "subject_scrollpositionselectioncounts", "member_set": "members_scrollpositionselectioncounts", "aggregation_kind": "kind_scrollpositionselectioncounts", "grouping_key": "key_scrollpositionselectioncounts", "inclusion_rule": "inclusion_scrollpositionselectioncounts", "weighting": "weighting_scrollpositionselectioncounts", "empty_group_handling": "empty_scrollpositionselectioncounts", "overflow_rounding_handling": "overflow_scrollpositionselectioncounts", "disaggregation_rule": "disaggregation_scrollpositionselectioncounts", "aggregation_recording": "recording_scrollpositionselectioncounts"
	},
}
const SURFACE_ROWS := {
	"menu_list_headings": {
		"aggregation": "aggregation interim: 1 menu and list headings aggregation over a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, covering a concatenated panel heading aggregated from list entries and a category count grouped by its rowed grouping key exactly as rowed, never summed where classic counts",
		"subject": "subject interim: the aggregated subject for menu and list headings, a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, prints as rowed, or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated",
		"members": "members interim: the member set for menu and list headings, list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, prints as rowed, or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected",
		"kind": "kind interim: the aggregation kind (sum/count/average/maximum/minimum/concatenation/none) for menu and list headings, sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, prints as rowed, or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded",
		"key": "key interim: the grouping key for menu and list headings, the exact rowed grouping key deciding which members group together, and no other key, prints as rowed, or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated",
		"inclusion": "inclusion interim: the inclusion rule for menu and list headings, the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, prints as rowed, or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected",
		"weighting": "weighting interim: the weighting for menu and list headings, what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, prints as rowed, or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected",
		"empty": "empty interim: the empty-group handling for menu and list headings, whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, prints as rowed, or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected",
		"overflow": "overflow interim: the overflow and rounding handling for menu and list headings, the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, prints as rowed, or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected",
		"disaggregation": "disaggregation interim: the disaggregation rule for menu and list headings, how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, prints as rowed, or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed",
		"recording": "recording interim: the aggregation recording for menu and list headings, whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected",
		"display": "aggregation display interim: menu and list headings states aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation states are distinguishable, and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate, prints as rowed; empty-group is never presented as unaggregated, overflowed never as rounded, and no-aggregation never as unaggregated"
	},
	"stock_citizen_panel_totals": {
		"aggregation": "aggregation interim: 1 stock and citizen panel totals aggregation over a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, covering a panel total aggregated from stock items and citizens only under the rowed inclusion rule, with weighting exactly as rowed",
		"subject": "subject interim: the aggregated subject for stock and citizen panel totals, a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, prints as rowed, or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated",
		"members": "members interim: the member set for stock and citizen panel totals, list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, prints as rowed, or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected",
		"kind": "kind interim: the aggregation kind (sum/count/average/maximum/minimum/concatenation/none) for stock and citizen panel totals, sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, prints as rowed, or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded",
		"key": "key interim: the grouping key for stock and citizen panel totals, the exact rowed grouping key deciding which members group together, and no other key, prints as rowed, or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated",
		"inclusion": "inclusion interim: the inclusion rule for stock and citizen panel totals, the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, prints as rowed, or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected",
		"weighting": "weighting interim: the weighting for stock and citizen panel totals, what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, prints as rowed, or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected",
		"empty": "empty interim: the empty-group handling for stock and citizen panel totals, whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, prints as rowed, or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected",
		"overflow": "overflow interim: the overflow and rounding handling for stock and citizen panel totals, the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, prints as rowed, or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected",
		"disaggregation": "disaggregation interim: the disaggregation rule for stock and citizen panel totals, how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, prints as rowed, or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed",
		"recording": "recording interim: the aggregation recording for stock and citizen panel totals, whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected",
		"display": "aggregation display interim: stock and citizen panel totals states aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation states are distinguishable, and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate, prints as rowed; empty-group is never presented as unaggregated, overflowed never as rounded, and no-aggregation never as unaggregated"
	},
	"category_counts": {
		"aggregation": "aggregation interim: 1 category counts aggregation over a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, covering a category count aggregated from categories, a category average weighted by member count exactly as rowed and never weighting each category equally contrary to rows",
		"subject": "subject interim: the aggregated subject for category counts, a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, prints as rowed, or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated",
		"members": "members interim: the member set for category counts, list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, prints as rowed, or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected",
		"kind": "kind interim: the aggregation kind (sum/count/average/maximum/minimum/concatenation/none) for category counts, sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, prints as rowed, or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded",
		"key": "key interim: the grouping key for category counts, the exact rowed grouping key deciding which members group together, and no other key, prints as rowed, or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated",
		"inclusion": "inclusion interim: the inclusion rule for category counts, the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, prints as rowed, or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected",
		"weighting": "weighting interim: the weighting for category counts, what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, prints as rowed, or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected",
		"empty": "empty interim: the empty-group handling for category counts, whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, prints as rowed, or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected",
		"overflow": "overflow interim: the overflow and rounding handling for category counts, the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, prints as rowed, or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected",
		"disaggregation": "disaggregation interim: the disaggregation rule for category counts, how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, prints as rowed, or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed",
		"recording": "recording interim: the aggregation recording for category counts, whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected",
		"display": "aggregation display interim: category counts states aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation states are distinguishable, and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate, prints as rowed; empty-group is never presented as unaggregated, overflowed never as rounded, and no-aggregation never as unaggregated"
	},
	"filtered_list_summaries": {
		"aggregation": "aggregation interim: 1 filtered-list summaries aggregation over a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, covering a filtered panel total counting only entries the filter includes, so heading and visible members reconcile exactly as rowed",
		"subject": "subject interim: the aggregated subject for filtered-list summaries, a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, prints as rowed, or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated",
		"members": "members interim: the member set for filtered-list summaries, list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, prints as rowed, or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected",
		"kind": "kind interim: the aggregation kind (sum/count/average/maximum/minimum/concatenation/none) for filtered-list summaries, sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, prints as rowed, or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded",
		"key": "key interim: the grouping key for filtered-list summaries, the exact rowed grouping key deciding which members group together, and no other key, prints as rowed, or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated",
		"inclusion": "inclusion interim: the inclusion rule for filtered-list summaries, the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, prints as rowed, or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected",
		"weighting": "weighting interim: the weighting for filtered-list summaries, what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, prints as rowed, or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected",
		"empty": "empty interim: the empty-group handling for filtered-list summaries, whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, prints as rowed, or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected",
		"overflow": "overflow interim: the overflow and rounding handling for filtered-list summaries, the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, prints as rowed, or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected",
		"disaggregation": "disaggregation interim: the disaggregation rule for filtered-list summaries, how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, prints as rowed, or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed",
		"recording": "recording interim: the aggregation recording for filtered-list summaries, whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected",
		"display": "aggregation display interim: filtered-list summaries states aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation states are distinguishable, and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate, prints as rowed; empty-group is never presented as unaggregated, overflowed never as rounded, and no-aggregation never as unaggregated"
	},
	"scroll_position_selection_counts": {
		"aggregation": "aggregation interim: 1 scroll position readouts and selection counts aggregation over a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, covering a selection sum aggregated from selections and panel rows, disaggregated back to members exactly as rowed",
		"subject": "subject interim: the aggregated subject for scroll position readouts and selection counts, a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, prints as rowed, or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated",
		"members": "members interim: the member set for scroll position readouts and selection counts, list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, prints as rowed, or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected",
		"kind": "kind interim: the aggregation kind (sum/count/average/maximum/minimum/concatenation/none) for scroll position readouts and selection counts, sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, prints as rowed, or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded",
		"key": "key interim: the grouping key for scroll position readouts and selection counts, the exact rowed grouping key deciding which members group together, and no other key, prints as rowed, or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated",
		"inclusion": "inclusion interim: the inclusion rule for scroll position readouts and selection counts, the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, prints as rowed, or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected",
		"weighting": "weighting interim: the weighting for scroll position readouts and selection counts, what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, prints as rowed, or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected",
		"empty": "empty interim: the empty-group handling for scroll position readouts and selection counts, whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, prints as rowed, or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected",
		"overflow": "overflow interim: the overflow and rounding handling for scroll position readouts and selection counts, the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, prints as rowed, or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected",
		"disaggregation": "disaggregation interim: the disaggregation rule for scroll position readouts and selection counts, how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, prints as rowed, or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed",
		"recording": "recording interim: the aggregation recording for scroll position readouts and selection counts, whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected",
		"display": "aggregation display interim: scroll position readouts and selection counts states aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation states are distinguishable, and whether member set, grouping key, inclusion rule and weighting are shown or hidden behind the aggregate, prints as rowed; empty-group is never presented as unaggregated, overflowed never as rounded, and no-aggregation never as unaggregated"
	},
}
const FORM_ROWS := {
	"aggregated_subject": {
		"template_form": "aggregated subject interim in 70.66 terms: a panel total, a category count, a selection sum, an average readout, or a concatenated panel heading, exactly as rowed and never assumed, distinct from member set",
		"behaviour": "behaviour interim: aggregated subject prints as rowed or no aggregated subject in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregated subject invented contrary to rows is rejected, and no-aggregation is never presented as unaggregated; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"member_set": {
		"template_form": "member set interim in 70.66 terms: list entries, categories, stock items, citizens, selections, or panel rows, exactly as rowed and never assumed, what weighting each member carries before it counts toward the aggregate, distinct from aggregation kind (sum/count/average/maximum/minimum/concatenation/none)",
		"behaviour": "behaviour interim: member set prints as rowed or no member set in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a total counted without its rowed member set is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"aggregation_kind": {
		"template_form": "aggregation kind (sum/count/average/maximum/minimum/concatenation/none) interim in 70.66 terms: sum, count, average, maximum, minimum, concatenation or none, exactly as rowed, never a blended or unnamed kind, never summed where classic counts, distinct from grouping key",
		"behaviour": "behaviour interim: aggregation kind (sum/count/average/maximum/minimum/concatenation/none) prints as rowed or no aggregation kind (sum/count/average/maximum/minimum/concatenation/none) in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregation kind invented contrary to rows is rejected, and overflowed is never collapsed into rounded; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"grouping_key": {
		"template_form": "grouping key interim in 70.66 terms: the exact rowed grouping key deciding which members group together, and no other key, distinct from inclusion rule",
		"behaviour": "behaviour interim: grouping key prints as rowed or no grouping key in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; a grouping key invented contrary to rows is rejected, and empty-group is never presented as unaggregated; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"inclusion_rule": {
		"template_form": "inclusion rule interim in 70.66 terms: the exact rowed inclusion rule deciding which members count toward the aggregate, never arrival accident or an unrowed filter, and no other rule, distinct from weighting",
		"behaviour": "behaviour interim: inclusion rule prints as rowed or no inclusion rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; an aggregate declared by an unrowed aggregation rule is rejected, and a filtered panel total counting entries the filter excludes is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"weighting": {
		"template_form": "weighting interim in 70.66 terms: what weighting each member carries before it counts toward the aggregate, exactly as rowed, a category average weighted by member count where rows so weight, distinct from empty-group handling",
		"behaviour": "behaviour interim: weighting prints as rowed or no weighting in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; weighting invented contrary to rows is rejected, and a category average weighting each category equally where rows weight by member count is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"empty_group_handling": {
		"template_form": "empty-group handling interim in 70.66 terms: whether the group prints zero, blank, omitted or an explicit empty marker, keeping empty-group strictly apart from unaggregated, exactly as rowed, distinct from overflow and rounding handling",
		"behaviour": "behaviour interim: empty-group handling prints as rowed or no empty-group handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; empty-group presented as unaggregated is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"overflow_rounding_handling": {
		"template_form": "overflow and rounding handling interim in 70.66 terms: the bound, what counts as overflow rather than mere rounding, whether the value saturates, wraps, truncates or refuses with no invented classic bound, and rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation, exactly as rowed, distinct from disaggregation rule",
		"behaviour": "behaviour interim: overflow and rounding handling prints as rowed or no overflow and rounding handling in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; overflowed presented as rounded is rejected, and rounding silently contrary to rows is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"disaggregation_rule": {
		"template_form": "disaggregation rule interim in 70.66 terms: how the aggregate returns to members, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, distinct from aggregation recording",
		"behaviour": "behaviour interim: disaggregation rule prints as rowed or no disaggregation rule in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; disaggregation invented contrary to rows is rejected, and no disaggregation occurs where none is rowed; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
	"aggregation_recording": {
		"template_form": "aggregation recording interim in 70.66 terms: whether each aggregate, group, weight, round, overflow and disaggregate event is recorded, where, and whether it survives save/load and destruction, distinct from aggregated subject",
		"behaviour": "behaviour interim: aggregation recording prints as rowed or no aggregation recording in words; absence of an aggregated subject, a member set, a grouping key, an inclusion rule or a weighting is stated in words, never left blank; a surface with no aggregation at all prints its no-aggregation row explicitly rather than omitting the surface or folding it into unaggregated; aggregate, group, weight, round, overflow or disaggregate recorded contrary to rows is rejected; unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation each print as themselves"},
}
const UNKNOWN := "unknown and no-aggregation interim: an aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group, overflow, rounding or disaggregation fact that is unrecorded prints unknown in words, distinct from no-aggregation, aggregated, empty-group, overflowed, rounded, disaggregated and merely unrecorded, and unknown aggregation is never shown as unaggregated, aggregated or grouped"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve aggregated subject, member set, aggregation kind (sum/count/average/maximum/minimum/concatenation/none), grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling and disaggregation rule exactly as rowed, or print the recomputation point, what is discarded or reseeded, so a reload neither declares an aggregate by an unrowed aggregation rule nor counts a total without its rowed member set contrary to rows"
const JOINT := "joint aggregation interim: joint changes compose row-by-row per surface, form and transition, and aggregated subjects where they diverge each carry their own row; an empty group prints zero, blank, omitted or an explicit empty marker exactly as rowed, and no ruling for 1 surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an aggregated pair"
const COMPUTER := "decision and audit record interim: the panel owner decides aggregation state at aggregate, group, weight, round and disaggregate commit, before any act it gates; the surviving record names the aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling and disaggregation rule, so the decision can be audited from the record"
const HAZARDS := {
	"filtered_total_counts_excluded_category_average_equal_weighted": "repaired",
	"aggregate_unrowed_rule_total_without_member_set": "repaired",
	"weighting_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unaggregated",
	"aggregated",
	"grouped",
	"weighted",
	"empty_group",
	"overflowed",
	"rounded",
	"disaggregated",
	"no_aggregation",]


static func aggregation_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "aggregate":
		behaviour += "; transition aggregate interim: subjects aggregate only from the rowed member set under the rowed inclusion rule, a total counted without its rowed member set is rejected, and absence of an aggregated subject is stated in words"
	elif step == "group":
		behaviour += "; transition group interim: grouping happens only on the rowed grouping key, an aggregate declared by an unrowed aggregation rule is rejected, and no-aggregation collapsed into unaggregated is rejected"
	elif step == "weight":
		behaviour += "; transition weight interim: weighting happens only where rowed, at its rowed weight per member, weighting invented contrary to rows is rejected, and empty-group presented as unaggregated is rejected"
	elif step == "round":
		behaviour += "; transition round interim: rounding happens only at its rowed precision, direction and stage, overflowed presented as rounded is rejected, and a filtered panel total counting entries the filter excludes, so heading and visible members never reconcile, is rejected"
	else:
		behaviour += "; transition disaggregate interim: disaggregation returns the aggregate to members exactly as rowed, stating whether member values survive aggregation, a category average weighting each category equally where rows weight by member count is rejected, and save/load neither declares an aggregate by an unrowed aggregation rule nor counts a total without its rowed member set contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_aggregation": str(s["aggregation"]),
		"standing": standing,
		"aggregated_subject": str(s["subject"]),
		"member_set": str(s["members"]),
		"aggregation_kind": str(s["kind"]),
		"grouping_key": str(s["key"]),
		"inclusion_rule": str(s["inclusion"]),
		"weighting": str(s["weighting"]),
		"empty_group_handling": str(s["empty"]),
		"overflow_rounding_handling": str(s["overflow"]),
		"disaggregation_rule": str(s["disaggregation"]),
		"aggregation_recording": str(s["recording"]),
		"aggregation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_aggregation": UNKNOWN,
		"joint_aggregation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"aggregation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed aggregation shows no invented aggregated subject, member set, grouping key, inclusion rule or weighting, where a row grants no surface no surface prints in words, and no surface presents interim aggregation as classic",
		"template_cited": "70.66",
		"host_cited": "16.50",
		"parallel_registers_cited": "140.51 and 444.48 by label only",
		"neighbours_cited": "allocation 70 and dependency 60, measurement 36 and granularity 63, capacity 56 and selection 50, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation menu and list headings, stock and citizen panel totals, category counts, filtered-list summaries and scroll position readouts and selection counts cases; stage member sets where rowed, aggregate on the rowed rule, weight 1 member where rowed, overflow past its rowed bound, and save, load and transfer where rowed",
			"negative_assertions": [
				"a filtered panel total counts entries the filter excludes, so heading and visible members never reconcile, or a category average weights each category equally where rows weight by member count",
				"an aggregate is declared by an unrowed aggregation rule or a total is counted without its rowed member set",
				"weighting is invented contrary to rows",
				"empty-group prints as unaggregated, overflowed prints as rounded, or no-aggregation prints as unaggregated",
				"unaggregated collapses with aggregated, aggregated with grouped, grouped with weighted, weighted with empty-group, empty-group with overflowed, overflowed with rounded, rounded with disaggregated, disaggregated with no-aggregation, or empty-group with unaggregated",
				"unknown aggregation prints as unaggregated, aggregated or grouped, or invented classic aggregation behaviour is printed",
				"save/load declares an aggregate by an unrowed aggregation rule or counts a total without its rowed member set contrary to rows",
				"rival vocabulary against 70.66, host 16.50 restated, a row lacks 70.66 fields, or an interim aggregation rule is presented as classic",
				"an empty group prints zero, blank, omitted or an explicit empty marker contrary to rows, or member set, grouping key, inclusion rule or weighting is shown or hidden contrary to rows",
				],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(aggregation_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"subject_rows": int(by_prefix.get("subject", 0)),
		"members_rows": int(by_prefix.get("members", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"key_rows": int(by_prefix.get("key", 0)),
		"inclusion_rows": int(by_prefix.get("inclusion", 0)),
		"weighting_rows": int(by_prefix.get("weighting", 0)),
		"empty_rows": int(by_prefix.get("empty", 0)),
		"overflow_rows": int(by_prefix.get("overflow", 0)),
		"disaggregation_rows": int(by_prefix.get("disaggregation", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 5 or int(c["rows"]) != 250 \
			or int(c["subject_rows"]) != 25 \
			or int(c["members_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["key_rows"]) != 25 \
			or int(c["inclusion_rows"]) != 25 \
			or int(c["weighting_rows"]) != 25 \
			or int(c["empty_rows"]) != 25 \
			or int(c["overflow_rows"]) != 25 \
			or int(c["disaggregation_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := aggregation_row(surface, form, step)
				if  \
						str(r["panel_aggregation"]).is_empty() or str(r["aggregation_form"]).is_empty() \
					or not str(r["aggregated_subject"]).contains("aggregated") \
					or not str(r["member_set"]).contains("member") \
					or not str(r["aggregation_kind"]).contains("kind") \
					or not str(r["grouping_key"]).contains("grouping key") \
					or not str(r["inclusion_rule"]).contains("inclusion rule") \
					or not str(r["weighting"]).contains("weighting") \
					or not str(r["empty_group_handling"]).contains("empty-group") \
					or not str(r["overflow_rounding_handling"]).contains("overflow") \
					or not str(r["disaggregation_rule"]).contains("disaggregation") \
					or not str(r["aggregation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_aggregation"]).contains("never shown as unaggregated") or not str(r["joint_aggregation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["aggregation_surface"]).contains("no invented aggregated subject, member set, grouping key, inclusion rule or weighting") or str(r["template_cited"]) != "70.66" \
						or str(r["host_cited"]) != "16.50" or str(r["parallel_registers_cited"]) != "140.51 and 444.48 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var filtered := aggregation_row("filtered_list_summaries", "inclusion_rule", "round")
	if not str(filtered["behaviour"]).contains("a filtered panel total counting entries the filter excludes, so heading and visible members never reconcile, is rejected"):
		errs.append("filtered total")
	var average := aggregation_row("category_counts", "weighting", "disaggregate")
	if not str(average["behaviour"]).contains("a category average weighting each category equally where rows weight by member count is rejected"):
		errs.append("category average")
	var unrowed_rule := aggregation_row("menu_list_headings", "inclusion_rule", "group")
	if not str(unrowed_rule["inclusion_rule"]).contains("an aggregate declared by an unrowed aggregation rule is rejected"):
		errs.append("unrowed rule")
	var member_set := aggregation_row("stock_citizen_panel_totals", "member_set", "aggregate")
	if not str(member_set["member_set"]).contains("a total counted without its rowed member set is rejected"):
		errs.append("member set")
	var invented_weighting := aggregation_row("category_counts", "weighting", "weight")
	if not str(invented_weighting["behaviour"]).contains("weighting invented contrary to rows is rejected"):
		errs.append("invented weighting")
	var boundary := aggregation_row("scroll_position_selection_counts", "aggregated_subject", "disaggregate")
	if not str(boundary["behaviour"]).contains("neither declares an aggregate by an unrowed aggregation rule nor counts a total without its rowed member set contrary to rows"):
		errs.append("boundary")
	if str(aggregation_row("nope", "aggregated_subject", "aggregate")["standing"]) != "rejected_unknown_surface" \
			or str(aggregation_row("menu_list_headings", "nope", "aggregate")["standing"]) != "rejected_unknown_form" \
			or str(aggregation_row("menu_list_headings", "aggregated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

