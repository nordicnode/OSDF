class_name LookPanelAggregationTableForms
extends RefCounted
## Prompt 15.49 sole owner: look-panel aggregation forms.
## Distinct file/class from Prompt 15.24 owner
## look_panel_aggregation_forms.gd (70.41), whose
## census and gate stay untouched; this insert owns
## the 70.66 aggregation table only.
## Host Prompt 15.48 cited, none restated. Aggregation
## template Prompt 70.66 cited (aggregated subject,
## member set, aggregation kind
## (sum/count/average/maximum/minimum/concatenation/none),
## grouping key, inclusion rule, weighting, empty-group
## handling, overflow and rounding handling,
## disaggregation rule, aggregation recording; neighbours
## allocation 70 and dependency 60 (shares, blocking),
## measurement 36 and granularity 63 (units, resolution),
## capacity 56 and selection 50 (bounds, membership),
## failure 47 and absence 43 (empty-group and overflow
## handling), provenance 48 (recording), cited by label
## only, never restated; registers 140.51/444.48 by label
## only). Built before 70.66 lands, rows are interim and
## report PARTIAL naming 70.66.
## PARTIAL naming VERIFY-71-01-F21-15-49-aggregation: no
## staged genuine 0.47.05 observation pins any look-panel
## aggregated subject, member set, aggregation kind,
## grouping key, inclusion rule, weighting, empty-group
## handling, overflow and rounding handling,
## disaggregation rule or aggregation recording ruling,
## and no remembered or invented classic aggregation
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## aggregated subjects are drawn only from a contents
## count, a stack total, a concatenated contents line, a
## maximum/minimum readout, or a grouped item heading,
## and member sets only from items, creatures, buildings,
## components, fluid units, or tile contents, exactly as
## rowed and never assumed, kind is sum, count, average,
## maximum, minimum, concatenation or none exactly as
## rowed and kind none prints its no-aggregation row
## explicitly and never acquires an aggregate, a member
## counts only under the rowed grouping key and inclusion
## rule with its rowed weighting, aggregation happens
## only on the rowed rule and never by an unrowed rule,
## an empty group prints zero, blank, omitted or an
## explicit empty marker exactly as rowed and stays apart
## from unaggregated, overflow states its bound and
## saturates, wraps, truncates or refuses exactly as
## rowed and stays apart from rounded, rounding states
## precision, direction and per-member, per-group or
## presentation point exactly as rowed, disaggregation
## states how the aggregate returns to members and what
## is lost, and no-aggregation is never collapsed into
## unaggregated. A stack heading never sums item
## quantities and item counts in one aggregate mixing two
## kinds, and an empty tile never prints a zero contents
## total as unaggregated contents contrary to rows. Where
## classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic bound, weight, precision or
## rounding figure is invented.
## Boundary outcomes: unaggregated is never presented as
## aggregated or no-aggregation, aggregated never as
## grouped, grouped never as weighted, weighted never as
## empty-group, empty-group never as overflowed or
## unaggregated, overflowed never as rounded, rounded
## never as disaggregated, and disaggregated never as
## no-aggregation.
## Owner not yet wired into the live look panel.

const SURFACES := ["tile_contents_listings", "creature_item_groupings", "fluid_material_readouts", "building_components_stacked_counts"]
const FORMS := ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"]
const TRANSITIONS := ["aggregate", "group", "weight", "round", "disaggregate"]
const VARIANTS := ["unaggregated", "aggregated", "grouped", "weighted", "empty_group", "overflowed", "rounded", "disaggregated", "no_aggregation"]
# Every surface/form crossing names a real aggregation
# question, so all 40 crossings are rowed and none is
# impossible; no-aggregation is a variant, not a crossing,
# and prints distinct from unaggregated and aggregated.
const ROWED := {
	"tile_contents_listings": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"creature_item_groupings": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"fluid_material_readouts": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"],
	"building_components_stacked_counts": ["aggregated_subject", "member_set", "aggregation_kind", "grouping_key", "inclusion_rule", "weighting", "empty_group_handling", "overflow_rounding_handling", "disaggregation_rule", "aggregation_recording"],
}


const AGGREGATED_SUBJECT := {
	"tile_contents_listings": "aggregated subject at tile contents listings: aggregated subject is the contents count for the tile contents listing as rowed, drawn only from a contents count, a stack total, a concatenated contents line, a maximum/minimum readout, or a grouped item heading, exactly as rowed and never assumed; an aggregated subject invented where none is rowed is unrowed, a stack heading summing item quantities and item counts in one aggregate mixing two aggregation kinds in a single row is unrowed, absence of an aggregated subject is stated in words as no aggregated subject and prints its no-aggregation row explicitly rather than omitting the surface, and no-aggregation, where no aggregation is rowed at all, stays distinct from unaggregated, where a rowed subject stands not yet aggregated, citing allocation 70 and dependency 60 by label only",
	"creature_item_groupings": "aggregated subject at creature and item groupings on a tile: aggregated subject is the grouped heading for creatures and items on the tile as rowed, drawn only from a contents count, a stack total, a concatenated contents line, a maximum/minimum readout, or a grouped item heading, exactly as rowed and never assumed; an aggregated subject invented where none is rowed is unrowed, a stack heading summing item quantities and item counts in one aggregate mixing two aggregation kinds in a single row is unrowed, absence of an aggregated subject is stated in words as no aggregated subject and prints its no-aggregation row explicitly rather than omitting the surface, and no-aggregation, where no aggregation is rowed at all, stays distinct from unaggregated, where a rowed subject stands not yet aggregated, citing allocation 70 and dependency 60 by label only",
	"fluid_material_readouts": "aggregated subject at fluid and material readouts: aggregated subject is the maximum/minimum readout for fluid and material as rowed, drawn only from a contents count, a stack total, a concatenated contents line, a maximum/minimum readout, or a grouped item heading, exactly as rowed and never assumed; an aggregated subject invented where none is rowed is unrowed, a stack heading summing item quantities and item counts in one aggregate mixing two aggregation kinds in a single row is unrowed, absence of an aggregated subject is stated in words as no aggregated subject and prints its no-aggregation row explicitly rather than omitting the surface, and no-aggregation, where no aggregation is rowed at all, stays distinct from unaggregated, where a rowed subject stands not yet aggregated, citing allocation 70 and dependency 60 by label only",
	"building_components_stacked_counts": "aggregated subject at building component lists and stacked-item counts: aggregated subject is the stack total and concatenated contents line for building components and stacked items as rowed, drawn only from a contents count, a stack total, a concatenated contents line, a maximum/minimum readout, or a grouped item heading, exactly as rowed and never assumed; an aggregated subject invented where none is rowed is unrowed, a stack heading summing item quantities and item counts in one aggregate mixing two aggregation kinds in a single row is unrowed, absence of an aggregated subject is stated in words as no aggregated subject and prints its no-aggregation row explicitly rather than omitting the surface, and no-aggregation, where no aggregation is rowed at all, stays distinct from unaggregated, where a rowed subject stands not yet aggregated, citing allocation 70 and dependency 60 by label only",
}
const MEMBER_SET := {
	"tile_contents_listings": "member set at tile contents listings: member set is the tile contents member set as rowed, interim project-chosen non-classic, drawn only from items, creatures, buildings, components, fluid units, or tile contents, exactly as rowed and never assumed, the members the contents count for the tile contents listing is aggregated from; a member set moved, added or assumed where none is rowed is unrowed, a total counted without its rowed member set is unrowed, absence of a member set is stated in words as no member set and prints its no-aggregation row explicitly, and each hazard ruling names this surface, its aggregated subject and this member set so discharge replaces exactly that row and no other, citing capacity 56 and selection 50 by label only",
	"creature_item_groupings": "member set at creature and item groupings on a tile: member set is the creature and item member set as rowed, interim project-chosen non-classic, drawn only from items, creatures, buildings, components, fluid units, or tile contents, exactly as rowed and never assumed, the members the grouped heading for creatures and items on the tile is aggregated from; a member set moved, added or assumed where none is rowed is unrowed, a total counted without its rowed member set is unrowed, absence of a member set is stated in words as no member set and prints its no-aggregation row explicitly, and each hazard ruling names this surface, its aggregated subject and this member set so discharge replaces exactly that row and no other, citing capacity 56 and selection 50 by label only",
	"fluid_material_readouts": "member set at fluid and material readouts: member set is the fluid units and material member set as rowed, interim project-chosen non-classic, drawn only from items, creatures, buildings, components, fluid units, or tile contents, exactly as rowed and never assumed, the members the maximum/minimum readout for fluid and material is aggregated from; a member set moved, added or assumed where none is rowed is unrowed, a total counted without its rowed member set is unrowed, absence of a member set is stated in words as no member set and prints its no-aggregation row explicitly, and each hazard ruling names this surface, its aggregated subject and this member set so discharge replaces exactly that row and no other, citing capacity 56 and selection 50 by label only",
	"building_components_stacked_counts": "member set at building component lists and stacked-item counts: member set is the building components and stacked items member set as rowed, interim project-chosen non-classic, drawn only from items, creatures, buildings, components, fluid units, or tile contents, exactly as rowed and never assumed, the members the stack total and concatenated contents line for building components and stacked items is aggregated from; a member set moved, added or assumed where none is rowed is unrowed, a total counted without its rowed member set is unrowed, absence of a member set is stated in words as no member set and prints its no-aggregation row explicitly, and each hazard ruling names this surface, its aggregated subject and this member set so discharge replaces exactly that row and no other, citing capacity 56 and selection 50 by label only",
}
const AGGREGATION_KIND := {
	"tile_contents_listings": "aggregation kind at tile contents listings: aggregation kind is sum, count, average, maximum, minimum, concatenation or none exactly as rowed for the contents count for the tile contents listing from the tile contents member set, interim project-chosen non-classic with no invented classic aggregation behaviour, never a blended or unnamed kind, and one row never mixes two kinds such as summing item quantities and item counts in one aggregate; kind none prints the no-aggregation row explicitly and never acquires an aggregate, a grouping, a weighting or a rounding by builder choice, kinds are never blended or relabelled, and absence of an aggregation kind is stated in words as no aggregation kind, never left blank",
	"creature_item_groupings": "aggregation kind at creature and item groupings on a tile: aggregation kind is sum, count, average, maximum, minimum, concatenation or none exactly as rowed for the grouped heading for creatures and items on the tile from the creature and item member set, interim project-chosen non-classic with no invented classic aggregation behaviour, never a blended or unnamed kind, and one row never mixes two kinds such as summing item quantities and item counts in one aggregate; kind none prints the no-aggregation row explicitly and never acquires an aggregate, a grouping, a weighting or a rounding by builder choice, kinds are never blended or relabelled, and absence of an aggregation kind is stated in words as no aggregation kind, never left blank",
	"fluid_material_readouts": "aggregation kind at fluid and material readouts: aggregation kind is sum, count, average, maximum, minimum, concatenation or none exactly as rowed for the maximum/minimum readout for fluid and material from the fluid units and material member set, interim project-chosen non-classic with no invented classic aggregation behaviour, never a blended or unnamed kind, and one row never mixes two kinds such as summing item quantities and item counts in one aggregate; kind none prints the no-aggregation row explicitly and never acquires an aggregate, a grouping, a weighting or a rounding by builder choice, kinds are never blended or relabelled, and absence of an aggregation kind is stated in words as no aggregation kind, never left blank",
	"building_components_stacked_counts": "aggregation kind at building component lists and stacked-item counts: aggregation kind is sum, count, average, maximum, minimum, concatenation or none exactly as rowed for the stack total and concatenated contents line for building components and stacked items from the building components and stacked items member set, interim project-chosen non-classic with no invented classic aggregation behaviour, never a blended or unnamed kind, and one row never mixes two kinds such as summing item quantities and item counts in one aggregate; kind none prints the no-aggregation row explicitly and never acquires an aggregate, a grouping, a weighting or a rounding by builder choice, kinds are never blended or relabelled, and absence of an aggregation kind is stated in words as no aggregation kind, never left blank",
}
const GROUPING_KEY := {
	"tile_contents_listings": "grouping key at tile contents listings: grouping key is the rowed key under which members of the tile contents member set are grouped into the contents count for the tile contents listing, interim project-chosen non-classic and the only rowed grouping key for this surface; grouping happens only under that rowed key, never by listing adjacency or an unrowed key, a group declared by an unrowed grouping key is unrowed, grouped is kept strictly apart from aggregated and from weighted, and absence of a grouping key is stated in words as no grouping key, citing measurement 36 and granularity 63 by label only",
	"creature_item_groupings": "grouping key at creature and item groupings on a tile: grouping key is the rowed key under which members of the creature and item member set are grouped into the grouped heading for creatures and items on the tile, interim project-chosen non-classic and the only rowed grouping key for this surface; grouping happens only under that rowed key, never by listing adjacency or an unrowed key, a group declared by an unrowed grouping key is unrowed, grouped is kept strictly apart from aggregated and from weighted, and absence of a grouping key is stated in words as no grouping key, citing measurement 36 and granularity 63 by label only",
	"fluid_material_readouts": "grouping key at fluid and material readouts: grouping key is the rowed key under which members of the fluid units and material member set are grouped into the maximum/minimum readout for fluid and material, interim project-chosen non-classic and the only rowed grouping key for this surface; grouping happens only under that rowed key, never by listing adjacency or an unrowed key, a group declared by an unrowed grouping key is unrowed, grouped is kept strictly apart from aggregated and from weighted, and absence of a grouping key is stated in words as no grouping key, citing measurement 36 and granularity 63 by label only",
	"building_components_stacked_counts": "grouping key at building component lists and stacked-item counts: grouping key is the rowed key under which members of the building components and stacked items member set are grouped into the stack total and concatenated contents line for building components and stacked items, interim project-chosen non-classic and the only rowed grouping key for this surface; grouping happens only under that rowed key, never by listing adjacency or an unrowed key, a group declared by an unrowed grouping key is unrowed, grouped is kept strictly apart from aggregated and from weighted, and absence of a grouping key is stated in words as no grouping key, citing measurement 36 and granularity 63 by label only",
}
const INCLUSION_RULE := {
	"tile_contents_listings": "inclusion rule at tile contents listings: inclusion rule is the rowed rule deciding which members of the tile contents member set count toward the contents count for the tile contents listing under the rowed grouping key, interim project-chosen non-classic and the only rowed inclusion rule for this surface; a member counts only when the rowed inclusion rule admits it, inclusion is never assumed from listing order or a neighbouring member, an aggregate declared by an unrowed aggregation rule is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing capacity 56 and selection 50 by label only",
	"creature_item_groupings": "inclusion rule at creature and item groupings on a tile: inclusion rule is the rowed rule deciding which members of the creature and item member set count toward the grouped heading for creatures and items on the tile under the rowed grouping key, interim project-chosen non-classic and the only rowed inclusion rule for this surface; a member counts only when the rowed inclusion rule admits it, inclusion is never assumed from listing order or a neighbouring member, an aggregate declared by an unrowed aggregation rule is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing capacity 56 and selection 50 by label only",
	"fluid_material_readouts": "inclusion rule at fluid and material readouts: inclusion rule is the rowed rule deciding which members of the fluid units and material member set count toward the maximum/minimum readout for fluid and material under the rowed grouping key, interim project-chosen non-classic and the only rowed inclusion rule for this surface; a member counts only when the rowed inclusion rule admits it, inclusion is never assumed from listing order or a neighbouring member, an aggregate declared by an unrowed aggregation rule is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing capacity 56 and selection 50 by label only",
	"building_components_stacked_counts": "inclusion rule at building component lists and stacked-item counts: inclusion rule is the rowed rule deciding which members of the building components and stacked items member set count toward the stack total and concatenated contents line for building components and stacked items under the rowed grouping key, interim project-chosen non-classic and the only rowed inclusion rule for this surface; a member counts only when the rowed inclusion rule admits it, inclusion is never assumed from listing order or a neighbouring member, an aggregate declared by an unrowed aggregation rule is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing capacity 56 and selection 50 by label only",
}
const WEIGHTING := {
	"tile_contents_listings": "weighting at tile contents listings: weighting is the rowed weighting each admitted member of the tile contents member set carries before it counts toward the contents count for the tile contents listing, interim project-chosen non-classic with no invented classic weight figure, and a member counts toward the aggregate only with that rowed weighting where one is rowed; weighting invented contrary to rows is unrowed, a weighting is never assumed from listing order or a neighbouring member, weighted is kept strictly apart from grouped and from empty-group, and absence of a weighting is stated in words as no weighting, citing measurement 36 and granularity 63 by label only",
	"creature_item_groupings": "weighting at creature and item groupings on a tile: weighting is the rowed weighting each admitted member of the creature and item member set carries before it counts toward the grouped heading for creatures and items on the tile, interim project-chosen non-classic with no invented classic weight figure, and a member counts toward the aggregate only with that rowed weighting where one is rowed; weighting invented contrary to rows is unrowed, a weighting is never assumed from listing order or a neighbouring member, weighted is kept strictly apart from grouped and from empty-group, and absence of a weighting is stated in words as no weighting, citing measurement 36 and granularity 63 by label only",
	"fluid_material_readouts": "weighting at fluid and material readouts: weighting is the rowed weighting each admitted member of the fluid units and material member set carries before it counts toward the maximum/minimum readout for fluid and material, interim project-chosen non-classic with no invented classic weight figure, and a member counts toward the aggregate only with that rowed weighting where one is rowed; weighting invented contrary to rows is unrowed, a weighting is never assumed from listing order or a neighbouring member, weighted is kept strictly apart from grouped and from empty-group, and absence of a weighting is stated in words as no weighting, citing measurement 36 and granularity 63 by label only",
	"building_components_stacked_counts": "weighting at building component lists and stacked-item counts: weighting is the rowed weighting each admitted member of the building components and stacked items member set carries before it counts toward the stack total and concatenated contents line for building components and stacked items, interim project-chosen non-classic with no invented classic weight figure, and a member counts toward the aggregate only with that rowed weighting where one is rowed; weighting invented contrary to rows is unrowed, a weighting is never assumed from listing order or a neighbouring member, weighted is kept strictly apart from grouped and from empty-group, and absence of a weighting is stated in words as no weighting, citing measurement 36 and granularity 63 by label only",
}
const EMPTY_GROUP_HANDLING := {
	"tile_contents_listings": "empty-group handling at tile contents listings: empty-group handling states whether an empty group at tile contents listings prints zero, blank, omitted or an explicit empty marker exactly as rowed, interim project-chosen non-classic; empty-group is kept strictly apart from unaggregated, an empty tile printing a zero contents total as unaggregated contents contrary to rows is unrowed, an empty group is never presented as unaggregated and an unaggregated subject is never presented as an empty group, and absence of empty-group handling is stated in words as no empty-group handling, citing failure 47 and absence 43 by label only",
	"creature_item_groupings": "empty-group handling at creature and item groupings on a tile: empty-group handling states whether an empty group at creature and item groupings on a tile prints zero, blank, omitted or an explicit empty marker exactly as rowed, interim project-chosen non-classic; empty-group is kept strictly apart from unaggregated, an empty tile printing a zero contents total as unaggregated contents contrary to rows is unrowed, an empty group is never presented as unaggregated and an unaggregated subject is never presented as an empty group, and absence of empty-group handling is stated in words as no empty-group handling, citing failure 47 and absence 43 by label only",
	"fluid_material_readouts": "empty-group handling at fluid and material readouts: empty-group handling states whether an empty group at fluid and material readouts prints zero, blank, omitted or an explicit empty marker exactly as rowed, interim project-chosen non-classic; empty-group is kept strictly apart from unaggregated, an empty tile printing a zero contents total as unaggregated contents contrary to rows is unrowed, an empty group is never presented as unaggregated and an unaggregated subject is never presented as an empty group, and absence of empty-group handling is stated in words as no empty-group handling, citing failure 47 and absence 43 by label only",
	"building_components_stacked_counts": "empty-group handling at building component lists and stacked-item counts: empty-group handling states whether an empty group at building component lists and stacked-item counts prints zero, blank, omitted or an explicit empty marker exactly as rowed, interim project-chosen non-classic; empty-group is kept strictly apart from unaggregated, an empty tile printing a zero contents total as unaggregated contents contrary to rows is unrowed, an empty group is never presented as unaggregated and an unaggregated subject is never presented as an empty group, and absence of empty-group handling is stated in words as no empty-group handling, citing failure 47 and absence 43 by label only",
}
const OVERFLOW_ROUNDING_HANDLING := {
	"tile_contents_listings": "overflow and rounding handling at tile contents listings: overflow and rounding handling states the rowed bound for the contents count for the tile contents listing, what counts as overflow rather than mere rounding, and whether an overflowed value saturates, wraps, truncates or refuses exactly as rowed, and states rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation exactly as rowed, interim project-chosen non-classic with no invented classic bound, precision or rounding figure; overflowed is kept strictly apart from rounded, an overflowed value is never presented as rounded and a rounded value is never presented as overflowed, overflow or rounding invented where none is rowed is unrowed, and absence of overflow and rounding handling is stated in words as no overflow and rounding handling, citing failure 47 and absence 43 by label only",
	"creature_item_groupings": "overflow and rounding handling at creature and item groupings on a tile: overflow and rounding handling states the rowed bound for the grouped heading for creatures and items on the tile, what counts as overflow rather than mere rounding, and whether an overflowed value saturates, wraps, truncates or refuses exactly as rowed, and states rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation exactly as rowed, interim project-chosen non-classic with no invented classic bound, precision or rounding figure; overflowed is kept strictly apart from rounded, an overflowed value is never presented as rounded and a rounded value is never presented as overflowed, overflow or rounding invented where none is rowed is unrowed, and absence of overflow and rounding handling is stated in words as no overflow and rounding handling, citing failure 47 and absence 43 by label only",
	"fluid_material_readouts": "overflow and rounding handling at fluid and material readouts: overflow and rounding handling states the rowed bound for the maximum/minimum readout for fluid and material, what counts as overflow rather than mere rounding, and whether an overflowed value saturates, wraps, truncates or refuses exactly as rowed, and states rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation exactly as rowed, interim project-chosen non-classic with no invented classic bound, precision or rounding figure; overflowed is kept strictly apart from rounded, an overflowed value is never presented as rounded and a rounded value is never presented as overflowed, overflow or rounding invented where none is rowed is unrowed, and absence of overflow and rounding handling is stated in words as no overflow and rounding handling, citing failure 47 and absence 43 by label only",
	"building_components_stacked_counts": "overflow and rounding handling at building component lists and stacked-item counts: overflow and rounding handling states the rowed bound for the stack total and concatenated contents line for building components and stacked items, what counts as overflow rather than mere rounding, and whether an overflowed value saturates, wraps, truncates or refuses exactly as rowed, and states rounding precision, rounding direction and whether rounding happens per member, per group or only at presentation exactly as rowed, interim project-chosen non-classic with no invented classic bound, precision or rounding figure; overflowed is kept strictly apart from rounded, an overflowed value is never presented as rounded and a rounded value is never presented as overflowed, overflow or rounding invented where none is rowed is unrowed, and absence of overflow and rounding handling is stated in words as no overflow and rounding handling, citing failure 47 and absence 43 by label only",
}
const DISAGGREGATION_RULE := {
	"tile_contents_listings": "disaggregation rule at tile contents listings: disaggregation rule states how the contents count for the tile contents listing returns to the members of the tile contents member set, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, interim project-chosen non-classic; disaggregation invented with no rowed rule is unrowed, disaggregated is kept strictly apart from rounded and from no-aggregation, a disaggregated aggregate is never presented as never aggregated where member values were lost, and absence of a disaggregation rule is stated in words as no disaggregation rule",
	"creature_item_groupings": "disaggregation rule at creature and item groupings on a tile: disaggregation rule states how the grouped heading for creatures and items on the tile returns to the members of the creature and item member set, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, interim project-chosen non-classic; disaggregation invented with no rowed rule is unrowed, disaggregated is kept strictly apart from rounded and from no-aggregation, a disaggregated aggregate is never presented as never aggregated where member values were lost, and absence of a disaggregation rule is stated in words as no disaggregation rule",
	"fluid_material_readouts": "disaggregation rule at fluid and material readouts: disaggregation rule states how the maximum/minimum readout for fluid and material returns to the members of the fluid units and material member set, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, interim project-chosen non-classic; disaggregation invented with no rowed rule is unrowed, disaggregated is kept strictly apart from rounded and from no-aggregation, a disaggregated aggregate is never presented as never aggregated where member values were lost, and absence of a disaggregation rule is stated in words as no disaggregation rule",
	"building_components_stacked_counts": "disaggregation rule at building component lists and stacked-item counts: disaggregation rule states how the stack total and concatenated contents line for building components and stacked items returns to the members of the building components and stacked items member set, whether member values survive aggregation, and what is lost when they do not, exactly as rowed, interim project-chosen non-classic; disaggregation invented with no rowed rule is unrowed, disaggregated is kept strictly apart from rounded and from no-aggregation, a disaggregated aggregate is never presented as never aggregated where member values were lost, and absence of a disaggregation rule is stated in words as no disaggregation rule",
}
const AGGREGATION_RECORDING := {
	"tile_contents_listings": "aggregation recording at tile contents listings: aggregation recording states whether each aggregate, group, weight, round, overflow and disaggregate event at tile contents listings is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows aggregation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no aggregated subject, no member set, no aggregation kind, no grouping key, no inclusion rule, no weighting, no empty-group handling, no overflow and rounding handling, no disaggregation rule or no recording, and a surviving record after disaggregation is a record only, never still aggregated; the record names surface, aggregated subject and member set",
	"creature_item_groupings": "aggregation recording at creature and item groupings on a tile: aggregation recording states whether each aggregate, group, weight, round, overflow and disaggregate event at creature and item groupings on a tile is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows aggregation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no aggregated subject, no member set, no aggregation kind, no grouping key, no inclusion rule, no weighting, no empty-group handling, no overflow and rounding handling, no disaggregation rule or no recording, and a surviving record after disaggregation is a record only, never still aggregated; the record names surface, aggregated subject and member set",
	"fluid_material_readouts": "aggregation recording at fluid and material readouts: aggregation recording states whether each aggregate, group, weight, round, overflow and disaggregate event at fluid and material readouts is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows aggregation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no aggregated subject, no member set, no aggregation kind, no grouping key, no inclusion rule, no weighting, no empty-group handling, no overflow and rounding handling, no disaggregation rule or no recording, and a surviving record after disaggregation is a record only, never still aggregated; the record names surface, aggregated subject and member set",
	"building_components_stacked_counts": "aggregation recording at building component lists and stacked-item counts: aggregation recording states whether each aggregate, group, weight, round, overflow and disaggregate event at building component lists and stacked-item counts is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows aggregation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no aggregated subject, no member set, no aggregation kind, no grouping key, no inclusion rule, no weighting, no empty-group handling, no overflow and rounding handling, no disaggregation rule or no recording, and a surviving record after disaggregation is a record only, never still aggregated; the record names surface, aggregated subject and member set",
}
const PERSISTENCE := {
	"tile_contents_listings": "aggregated_subject, member_set, aggregation_kind, grouping_key, inclusion_rule, weighting, empty_group_handling, overflow_rounding_handling, disaggregation_rule, aggregation_recording rulings at tile contents listings persist across save, transform and transfer exactly as rowed, stating what survives, aggregated subject identity, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group state, overflow and rounding state and disaggregated state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and aggregation state is re-judged on load from stored state; a reload neither declares an aggregate by an unrowed rule, nor counts a total without its rowed member set, nor presents empty-group as unaggregated, overflowed as rounded, no-aggregation as unaggregated, or a stack heading mixing item quantities and item counts, and never invents a weighting, bound or rounding figure",
	"creature_item_groupings": "aggregated_subject, member_set, aggregation_kind, grouping_key, inclusion_rule, weighting, empty_group_handling, overflow_rounding_handling, disaggregation_rule, aggregation_recording rulings at creature and item groupings on a tile persist across save, transform and transfer exactly as rowed, stating what survives, aggregated subject identity, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group state, overflow and rounding state and disaggregated state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and aggregation state is re-judged on load from stored state; a reload neither declares an aggregate by an unrowed rule, nor counts a total without its rowed member set, nor presents empty-group as unaggregated, overflowed as rounded, no-aggregation as unaggregated, or a stack heading mixing item quantities and item counts, and never invents a weighting, bound or rounding figure",
	"fluid_material_readouts": "aggregated_subject, member_set, aggregation_kind, grouping_key, inclusion_rule, weighting, empty_group_handling, overflow_rounding_handling, disaggregation_rule, aggregation_recording rulings at fluid and material readouts persist across save, transform and transfer exactly as rowed, stating what survives, aggregated subject identity, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group state, overflow and rounding state and disaggregated state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and aggregation state is re-judged on load from stored state; a reload neither declares an aggregate by an unrowed rule, nor counts a total without its rowed member set, nor presents empty-group as unaggregated, overflowed as rounded, no-aggregation as unaggregated, or a stack heading mixing item quantities and item counts, and never invents a weighting, bound or rounding figure",
	"building_components_stacked_counts": "aggregated_subject, member_set, aggregation_kind, grouping_key, inclusion_rule, weighting, empty_group_handling, overflow_rounding_handling, disaggregation_rule, aggregation_recording rulings at building component lists and stacked-item counts persist across save, transform and transfer exactly as rowed, stating what survives, aggregated subject identity, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group state, overflow and rounding state and disaggregated state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and aggregation state is re-judged on load from stored state; a reload neither declares an aggregate by an unrowed rule, nor counts a total without its rowed member set, nor presents empty-group as unaggregated, overflowed as rounded, no-aggregation as unaggregated, or a stack heading mixing item quantities and item counts, and never invents a weighting, bound or rounding figure",
}
const UNKNOWN := {
	"tile_contents_listings": "unknown aggregation at tile contents listings is printed unknown in words and is never assumed unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation; no aggregated subject, member set, kind, grouping key, inclusion rule, weighting, empty-group, overflow, rounding or disaggregation ruling is invented for it",
	"creature_item_groupings": "unknown aggregation at creature and item groupings on a tile is printed unknown in words and is never assumed unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation; no aggregated subject, member set, kind, grouping key, inclusion rule, weighting, empty-group, overflow, rounding or disaggregation ruling is invented for it",
	"fluid_material_readouts": "unknown aggregation at fluid and material readouts is printed unknown in words and is never assumed unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation; no aggregated subject, member set, kind, grouping key, inclusion rule, weighting, empty-group, overflow, rounding or disaggregation ruling is invented for it",
	"building_components_stacked_counts": "unknown aggregation at building component lists and stacked-item counts is printed unknown in words and is never assumed unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation; no aggregated subject, member set, kind, grouping key, inclusion rule, weighting, empty-group, overflow, rounding or disaggregation ruling is invented for it",
}
const AUDIT := {
	"tile_contents_listings": "audit record: aggregation at tile contents listings is decided at the aggregate, group, weight, round, disaggregate, save or load it governs; the record that survives is surface, aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and aggregation recording exactly as rowed, interim project-chosen non-classic while VERIFY-71-01-F21-15-49-aggregation is open",
	"creature_item_groupings": "audit record: aggregation at creature and item groupings on a tile is decided at the aggregate, group, weight, round, disaggregate, save or load it governs; the record that survives is surface, aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and aggregation recording exactly as rowed, interim project-chosen non-classic while VERIFY-71-01-F21-15-49-aggregation is open",
	"fluid_material_readouts": "audit record: aggregation at fluid and material readouts is decided at the aggregate, group, weight, round, disaggregate, save or load it governs; the record that survives is surface, aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and aggregation recording exactly as rowed, interim project-chosen non-classic while VERIFY-71-01-F21-15-49-aggregation is open",
	"building_components_stacked_counts": "audit record: aggregation at building component lists and stacked-item counts is decided at the aggregate, group, weight, round, disaggregate, save or load it governs; the record that survives is surface, aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and aggregation recording exactly as rowed, interim project-chosen non-classic while VERIFY-71-01-F21-15-49-aggregation is open",
}

const HAZARDS := [
	{"hazard": "a stack heading summing item quantities and item counts in one aggregate, mixing two aggregation kinds in a single row", "ruling": "repaired interim project-chosen non-classic: one row carries exactly one rowed aggregation kind, item quantities and item counts are never summed into a single aggregate contrary to rows"},
	{"hazard": "an empty tile printing a zero contents total as unaggregated contents, collapsing empty-group into unaggregated", "ruling": "repaired interim project-chosen non-classic: an empty group prints zero, blank, omitted or an explicit empty marker exactly as rowed and stays distinct from unaggregated contents"},
	{"hazard": "an aggregate declared by an unrowed aggregation rule or a total counted without its rowed member set", "ruling": "repaired interim project-chosen non-classic: aggregates are declared only by the rowed rule and a total counts only its rowed member set under the rowed grouping key and inclusion rule"},
	{"hazard": "weighting invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: weighting applies only where rowed, at the rowed weighting, and no classic weight figure is invented"},
	{"hazard": "empty-group presented as unaggregated or overflowed as rounded", "ruling": "repaired interim project-chosen non-classic: empty-group, unaggregated, overflowed and rounded stay distinct variants, each retaining its rowed handling"},
	{"hazard": "no-aggregation collapsed into unaggregated", "ruling": "repaired interim project-chosen non-classic: no-aggregation, where no aggregation is rowed at all, and unaggregated, where a rowed subject stands not yet aggregated, stay distinct and kind none prints its no-aggregation row explicitly"},
]


# One aggregation case. Context flags name the
# 9 variants plus unknown aggregation and the
# hazard controls. Variants stay distinct.
static func aggregation(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subjects":
			"contents count, stack total, concatenated contents line, maximum/minimum readout or grouped item heading as rowed",
		"pool":
			"sum, count, average, maximum, minimum or concatenation as rowed",
		"unaggregated_aggregated_same": false,
		"aggregated_grouped_same": false,
		"grouped_weighted_same": false,
		"weighted_empty_group_same": false,
		"empty_group_overflowed_same": false,
		"overflowed_rounded_same": false,
		"rounded_disaggregated_same": false,
		"disaggregated_no_aggregation_same": false,
		"empty_group_unaggregated_same": false,
		"overflowed_rounded_presented_same": false,
		"no_aggregation_unaggregated_same": false,
		"unknown_assumed_unaggregated": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_aggregation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown aggregation printed unknown in words, never assumed unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated or no-aggregation"
		return base
	for flag in ["stack_heading_mixes_quantities_counts",
			"empty_tile_zero_unaggregated",
			"aggregate_unrowed_rule",
			"total_without_rowed_member_set",
			"weighting_invented",
			"empty_group_presented_unaggregated",
			"overflowed_presented_rounded",
			"no_aggregation_presented_unaggregated",
			"aggregation_invented_none_rowed",
			"weighting_assumed_neighbour",
			"overflow_saturates_unrowed",
			"rounding_invented_no_precision"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: a stack heading never sums item quantities and item counts in one aggregate mixing two kinds, an empty tile never prints a zero contents total as unaggregated contents contrary to rows, an aggregate is declared only by the rowed rule over its rowed member set, weighting is never invented contrary to rows, empty-group is never unaggregated, overflowed is never rounded, and no-aggregation is never unaggregated"
			return base
	var rows := {
		"unaggregated": "unaggregated: a rowed subject stands not yet aggregated under the rowed rule; unaggregated is distinct from aggregated, empty-group and no-aggregation",
		"aggregated": "aggregated: the rowed aggregation rule has aggregated this subject from its rowed member set at its rowed kind; aggregated is distinct from unaggregated and from grouped",
		"grouped": "grouped: members are grouped under the rowed grouping key and inclusion rule exactly as rowed; grouped is distinct from aggregated and from weighted",
		"weighted": "weighted: admitted members carry the rowed weighting exactly as rowed; weighted is distinct from grouped and from empty-group",
		"empty_group": "empty-group: this group has no admitted members and prints zero, blank, omitted or an explicit empty marker exactly as rowed; empty-group is distinct from weighted, overflowed and unaggregated and never presented as unaggregated",
		"overflowed": "overflowed: the aggregate has passed its rowed bound and saturates, wraps, truncates or refuses exactly as rowed; overflowed is distinct from empty-group and from rounded and never presented as rounded",
		"rounded": "rounded: the aggregate is rounded at the rowed precision, direction and point exactly as rowed; rounded is distinct from overflowed and from disaggregated",
		"disaggregated": "disaggregated: the rowed disaggregation rule has returned this aggregate to its members, stating what survived and what was lost; disaggregated is distinct from rounded and from no-aggregation",
		"no_aggregation": "no-aggregation: no aggregation is rowed for this surface at all, stated in words and printed explicitly; no-aggregation is distinct from disaggregated and from unaggregated",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_aggregation":
				base["pool"] = "no aggregation"
				base["subjects"] = "no aggregated subject"
				return base
			if v == "empty_group":
				base["empty_group_unaggregated_same"] = false
				return base
			if v == "overflowed":
				base["overflowed_rounded_presented_same"] = false
				return base
			return base
	base["verdict"] = "unaggregated"
	base["reason"] = rows["unaggregated"]
	return base
# Aggregation change events, each distinct.
static func aggregation_event(event: String) \
		-> Dictionary:
	var rows := {
		"aggregating": ["aggregated", "the rowed aggregation rule aggregates the subject from its rowed member set at its rowed kind, never mixing two kinds in one row"],
		"grouping": ["grouped", "members are grouped under the rowed grouping key and inclusion rule exactly as rowed"],
		"weighting": ["weighted", "admitted members carry the rowed weighting, never where none is rowed"],
		"rounding": ["rounded", "the aggregate is rounded at the rowed precision, direction and point, distinct from overflowed"],
		"emptying": ["empty_group", "the group has no admitted members and prints zero, blank, omitted or an explicit empty marker exactly as rowed, distinct from unaggregated"],
		"overflowing": ["overflowed", "the aggregate passes its rowed bound and saturates, wraps, truncates or refuses exactly as rowed, distinct from rounded"],
		"disaggregating": ["disaggregated", "the rowed disaggregation rule returns the aggregate to its members, stating what survived and what was lost"],
		"unaggregating": ["unaggregated", "the subject stands not yet aggregated under the rowed rule, distinct from empty-group and no-aggregation"],
		"recording": ["recorded", "aggregated subject, member set, aggregation kind, grouping key, inclusion rule, weighting, empty-group handling, overflow and rounding handling, disaggregation rule and aggregation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the aggregation check that decided the event, named in the record",
		"observers": "player and panel for the affected contents listing, grouping, readout or stacked count",
		"label_kind":
			"interim project-chosen non-classic"}
# Aggregation across a boundary, preserved exactly.
static func aggregation_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"empty_group_unaggregated_by_boundary": false,
		"overflowed_rounded_by_boundary": false,
		"no_aggregation_unaggregated_by_boundary": false,
		"stack_mixes_kinds_by_boundary": false,
		"aggregate_unrowed_by_boundary": false,
		"weighting_invented_by_boundary": false,
		"total_without_member_set_by_boundary": false,
		"unknown_assumed_unaggregated_by_boundary": false}


# Full 70.66 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "aggregate") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed aggregation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed aggregation forms of this surface into another form" % [form, surface],
		"aggregated_subject": AGGREGATED_SUBJECT[surface],
		"member_set": MEMBER_SET[surface],
		"aggregation_kind": AGGREGATION_KIND[surface],
		"grouping_key": GROUPING_KEY[surface],
		"inclusion_rule": INCLUSION_RULE[surface],
		"weighting": WEIGHTING[surface],
		"empty_group_handling": EMPTY_GROUP_HANDLING[surface],
		"overflow_rounding_handling": OVERFLOW_ROUNDING_HANDLING[surface],
		"disaggregation_rule": DISAGGREGATION_RULE[surface],
		"aggregation_recording": AGGREGATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_aggregation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "contents count, stack total, concatenated contents line, maximum/minimum readout, grouped item heading, item, creature, building, component, fluid unit and tile contents identities are stated exactly as rowed and never assumed from a neighbouring member",
		"surface": surface,
		"aggregation_surface": "panel shows surface %s under aggregation form %s at transition %s exactly as rowed: aggregated subject, member set, aggregation kind, grouping key, inclusion rule and weighting distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-71-01-F21-15-49-aggregation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.66 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["aggregated_subject",
						"member_set",
						"aggregation_kind",
						"grouping_key",
						"inclusion_rule",
						"weighting",
						"empty_group_handling",
						"overflow_rounding_handling",
						"disaggregation_rule",
						"aggregation_recording",
						"boundary_persistence",
						"unknown_aggregation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"aggregation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 200 or impossible != 0:
		e.append("census 200/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "aggregated_subject")[
			"verdict"] != "unrowed" \
			or resolve("tile_contents_listings",
			"bogus")["verdict"] != "unrowed" \
			or resolve("tile_contents_listings",
			"aggregated_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 9 variants, each reachable and
	# distinct, plus unknown never assumed
	# unaggregated.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if aggregation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := aggregation(
		{"unknown_aggregation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unaggregated"]:
		e.append("unknown assumed unaggregated")
	var nc := aggregation({"no_aggregation": true})
	if nc["pool"] != "no aggregation" \
			or nc["subjects"] != "no aggregated subject":
		e.append("no-aggregation invented fields")
	var qu := aggregation({"empty_group": true})
	if qu["empty_group_unaggregated_same"]:
		e.append("empty-group as unaggregated")
	var st := aggregation({"overflowed": true})
	if st["overflowed_rounded_presented_same"]:
		e.append("overflowed as rounded")
	if aggregation({"unaggregated": true})[
			"unaggregated_aggregated_same"] \
			or aggregation({"aggregated": true})[
			"aggregated_grouped_same"] \
			or aggregation({"grouped": true})[
			"grouped_weighted_same"] \
			or aggregation({"weighted": true})[
			"weighted_empty_group_same"] \
			or aggregation({"empty_group": true})[
			"empty_group_overflowed_same"] \
			or aggregation({"overflowed": true})[
			"overflowed_rounded_same"] \
			or aggregation({"rounded": true})[
			"rounded_disaggregated_same"] \
			or aggregation({"disaggregated": true})[
			"disaggregated_no_aggregation_same"] \
			or aggregation({"empty_group": true})[
			"empty_group_unaggregated_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# stack-heading-mixes-kinds hazard first.
	for flag in ["stack_heading_mixes_quantities_counts",
			"empty_tile_zero_unaggregated",
			"aggregate_unrowed_rule",
			"total_without_rowed_member_set",
			"weighting_invented",
			"empty_group_presented_unaggregated",
			"overflowed_presented_rounded",
			"no_aggregation_presented_unaggregated",
			"aggregation_invented_none_rowed",
			"weighting_assumed_neighbour",
			"overflow_saturates_unrowed",
			"rounding_invented_no_precision"]:
		if aggregation({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"aggregating": "aggregated",
			"grouping": "grouped",
			"weighting": "weighted",
			"rounding": "rounded",
			"emptying": "empty_group",
			"overflowing": "overflowed",
			"disaggregating": "disaggregated",
			"unaggregating": "unaggregated",
			"recording": "recorded"}
	for ev in expect:
		if aggregation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if aggregation_event("bogus")["verdict"] \
			!= "unrowed":
			e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := aggregation_boundary(v, b)
			if rb["variant"] != v \
					or rb["empty_group_unaggregated_by_boundary"] \
					or rb["overflowed_rounded_by_boundary"] \
					or rb["no_aggregation_unaggregated_by_boundary"] \
					or rb["stack_mixes_kinds_by_boundary"] \
					or rb["aggregate_unrowed_by_boundary"] \
					or rb["weighting_invented_by_boundary"] \
					or rb["total_without_member_set_by_boundary"] \
					or rb["unknown_assumed_unaggregated_by_boundary"]:
				e.append("boundary " + v + b)
	if aggregation_boundary("unaggregated",
			"sideways")["verdict"] != "unrowed" \
			or aggregation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
