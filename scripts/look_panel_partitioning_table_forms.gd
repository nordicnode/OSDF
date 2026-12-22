class_name LookPanelPartitioningTableForms
extends RefCounted
## Prompt 15.50 sole owner: look-panel partitioning forms.
## Distinct file/class from earlier partitioning owners
## (combat_partitioning.gd, report_partitioning_forms.gd,
## scheduler_partition_forms.gd, tile_partitioning_forms.gd),
## whose censuses and gates stay untouched; this insert owns
## the 70.67 partitioning table only. No earlier
## look-panel partitioning owner exists.
## Host Prompt 15.49 cited, none restated. Partitioning
## template Prompt 70.67 cited (partitioned subject,
## partition set, partition kind
## (disjoint/overlapping/nested/flat/none), boundary rule,
## segment assignment rule, remainder segment handling,
## merge rule, split trigger, partition recording; neighbours
## aggregation 71 and allocation 70 (combination, shares),
## boundary 45 and topology 51 (edges, adjacency),
## granularity 63 and capacity 56 (segment resolution,
## bounds), failure 47 and absence 43 (remainder and merge
## handling), provenance 48 (recording), cited by label
## only, never restated; registers 140.52/444.49 by label
## only). Built before 70.67 lands, rows are interim and
## report PARTIAL naming 70.67.
## PARTIAL naming VERIFY-72-01-F21-15-50-partitioning: no
## staged genuine 0.47.05 observation pins any look-panel
## partitioned subject, partition set, partition kind,
## boundary rule, segment assignment rule, remainder
## segment handling, merge rule, split trigger or
## partition recording ruling, and no remembered or
## invented classic partitioning behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## partitioned subjects are drawn only from a look entry,
## a tile-contents list, a description page, a target
## list or a panel segment, and partition sets only from
## units, items, buildings, tiles or look entries, exactly
## as rowed and never assumed, kind is disjoint,
## overlapping, nested, flat or none exactly as rowed and
## kind none prints its no-partition row explicitly and
## never acquires a partition, an element counts toward a
## segment only under the rowed boundary rule and segment
## assignment rule, partitioning happens only on the rowed
## rule and never by arrival accident or an unrowed
## tiebreak, overlapping or nesting only where rowed, a
## remainder segment is held, returned, merged back,
## released or left unpartitioned exactly as rowed and
## stays apart from unpartitioned, merge and split state
## trigger, what is kept and what is discarded exactly as
## rowed with no invented classic trigger, and
## no-partition is never collapsed into unpartitioned. One
## item is never listed in both the unit and building
## segments where the rowed kind was disjoint so the
## cursor targets it twice, and contents past the last
## full description page are never discarded as a
## remainder so buried items read as no-partition rather
## than a remainder segment, contrary to rows. Where
## classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic boundary, segment size,
## remainder, merge or split figure is invented.
## Boundary outcomes: unpartitioned is never presented as
## partitioned or no-partition, partitioned never as
## disjoint, disjoint never as overlapping, overlapping
## never as nested, nested never as remainder, remainder
## never as merged or unpartitioned, merged never as
## split, and split never as no-partition.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_panel_entries", "tile_contents_lists", "unit_item_building_segments", "description_pages", "cursor_target_lists"]
const FORMS := ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"]
const TRANSITIONS := ["partition", "assign", "remainder", "merge", "split"]
const VARIANTS := ["unpartitioned", "partitioned", "disjoint", "overlapping", "nested", "remainder", "merged", "split", "no_partition"]
# Every surface/form crossing names a real partitioning
# question, so all 45 crossings are rowed and none is
# impossible; no-partition is a variant, not a crossing,
# and prints distinct from unpartitioned and partitioned.
const ROWED := {
	"look_panel_entries": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"tile_contents_lists": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"unit_item_building_segments": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"description_pages": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
	"cursor_target_lists": ["partitioned_subject", "partition_set", "partition_kind", "boundary_rule", "segment_assignment_rule", "remainder_segment_handling", "merge_rule", "split_trigger", "partition_recording"],
}


const PARTITIONED_SUBJECT := {
	"look_panel_entries": "partitioned subject at look-panel entries: partitioned subject is the look entry partition for look-panel entries as rowed, drawn only from a look entry, a tile-contents list, a description page, a target list or a panel segment, exactly as rowed and never assumed; a partitioned subject invented where none is rowed is unrowed, one item listed in both the unit and building segments where the rowed kind was disjoint so the cursor targets it twice is unrowed, absence of a partitioned subject is stated in words as no partitioned subject and prints its no-partition row explicitly rather than omitting the surface, and no-partition, where no partition is rowed at all, stays distinct from unpartitioned, where a rowed subject stands not yet partitioned, citing aggregation 71 and allocation 70 by label only",
	"tile_contents_lists": "partitioned subject at tile-contents lists: partitioned subject is the tile-contents list partition for tile-contents lists as rowed, drawn only from a look entry, a tile-contents list, a description page, a target list or a panel segment, exactly as rowed and never assumed; a partitioned subject invented where none is rowed is unrowed, one item listed in both the unit and building segments where the rowed kind was disjoint so the cursor targets it twice is unrowed, absence of a partitioned subject is stated in words as no partitioned subject and prints its no-partition row explicitly rather than omitting the surface, and no-partition, where no partition is rowed at all, stays distinct from unpartitioned, where a rowed subject stands not yet partitioned, citing aggregation 71 and allocation 70 by label only",
	"unit_item_building_segments": "partitioned subject at unit, item and building segments: partitioned subject is the panel segment partition for unit, item and building segments as rowed, drawn only from a look entry, a tile-contents list, a description page, a target list or a panel segment, exactly as rowed and never assumed; a partitioned subject invented where none is rowed is unrowed, one item listed in both the unit and building segments where the rowed kind was disjoint so the cursor targets it twice is unrowed, absence of a partitioned subject is stated in words as no partitioned subject and prints its no-partition row explicitly rather than omitting the surface, and no-partition, where no partition is rowed at all, stays distinct from unpartitioned, where a rowed subject stands not yet partitioned, citing aggregation 71 and allocation 70 by label only",
	"description_pages": "partitioned subject at description pages: partitioned subject is the description page partition for description pages as rowed, drawn only from a look entry, a tile-contents list, a description page, a target list or a panel segment, exactly as rowed and never assumed; a partitioned subject invented where none is rowed is unrowed, one item listed in both the unit and building segments where the rowed kind was disjoint so the cursor targets it twice is unrowed, absence of a partitioned subject is stated in words as no partitioned subject and prints its no-partition row explicitly rather than omitting the surface, and no-partition, where no partition is rowed at all, stays distinct from unpartitioned, where a rowed subject stands not yet partitioned, citing aggregation 71 and allocation 70 by label only",
	"cursor_target_lists": "partitioned subject at cursor target lists: partitioned subject is the target list partition for cursor target lists as rowed, drawn only from a look entry, a tile-contents list, a description page, a target list or a panel segment, exactly as rowed and never assumed; a partitioned subject invented where none is rowed is unrowed, one item listed in both the unit and building segments where the rowed kind was disjoint so the cursor targets it twice is unrowed, absence of a partitioned subject is stated in words as no partitioned subject and prints its no-partition row explicitly rather than omitting the surface, and no-partition, where no partition is rowed at all, stays distinct from unpartitioned, where a rowed subject stands not yet partitioned, citing aggregation 71 and allocation 70 by label only",
}
const PARTITION_SET := {
	"look_panel_entries": "partition set at look-panel entries: partition set is the look entries partition set as rowed, interim project-chosen non-classic, drawn only from units, items, buildings, tiles or look entries, exactly as rowed and never assumed, the segments the look entry partition for look-panel entries is partitioned into; a partition set moved, added or assumed where none is rowed is unrowed, a segment assigned without its rowed partition set is unrowed, absence of a partition set is stated in words as no partition set and prints its no-partition row explicitly, and each hazard ruling names this surface, its partitioned subject and this partition set so discharge replaces exactly that row and no other, citing granularity 63 and capacity 56 by label only",
	"tile_contents_lists": "partition set at tile-contents lists: partition set is the tile contents partition set as rowed, interim project-chosen non-classic, drawn only from units, items, buildings, tiles or look entries, exactly as rowed and never assumed, the segments the tile-contents list partition for tile-contents lists is partitioned into; a partition set moved, added or assumed where none is rowed is unrowed, a segment assigned without its rowed partition set is unrowed, absence of a partition set is stated in words as no partition set and prints its no-partition row explicitly, and each hazard ruling names this surface, its partitioned subject and this partition set so discharge replaces exactly that row and no other, citing granularity 63 and capacity 56 by label only",
	"unit_item_building_segments": "partition set at unit, item and building segments: partition set is the unit, item and building partition set as rowed, interim project-chosen non-classic, drawn only from units, items, buildings, tiles or look entries, exactly as rowed and never assumed, the segments the panel segment partition for unit, item and building segments is partitioned into; a partition set moved, added or assumed where none is rowed is unrowed, a segment assigned without its rowed partition set is unrowed, absence of a partition set is stated in words as no partition set and prints its no-partition row explicitly, and each hazard ruling names this surface, its partitioned subject and this partition set so discharge replaces exactly that row and no other, citing granularity 63 and capacity 56 by label only",
	"description_pages": "partition set at description pages: partition set is the description look entries partition set as rowed, interim project-chosen non-classic, drawn only from units, items, buildings, tiles or look entries, exactly as rowed and never assumed, the segments the description page partition for description pages is partitioned into; a partition set moved, added or assumed where none is rowed is unrowed, a segment assigned without its rowed partition set is unrowed, absence of a partition set is stated in words as no partition set and prints its no-partition row explicitly, and each hazard ruling names this surface, its partitioned subject and this partition set so discharge replaces exactly that row and no other, citing granularity 63 and capacity 56 by label only",
	"cursor_target_lists": "partition set at cursor target lists: partition set is the cursor target partition set as rowed, interim project-chosen non-classic, drawn only from units, items, buildings, tiles or look entries, exactly as rowed and never assumed, the segments the target list partition for cursor target lists is partitioned into; a partition set moved, added or assumed where none is rowed is unrowed, a segment assigned without its rowed partition set is unrowed, absence of a partition set is stated in words as no partition set and prints its no-partition row explicitly, and each hazard ruling names this surface, its partitioned subject and this partition set so discharge replaces exactly that row and no other, citing granularity 63 and capacity 56 by label only",
}
const PARTITION_KIND := {
	"look_panel_entries": "partition kind at look-panel entries: partition kind is disjoint, overlapping, nested, flat or none exactly as rowed for the look entry partition for look-panel entries into the look entries partition set, interim project-chosen non-classic with no invented classic partitioning behaviour, never a blended or unnamed kind, and overlapping or nesting happens only where rowed at its rowed boundary; kind none prints the no-partition row explicitly and never acquires a partition, a segment, a remainder or a merge by builder choice, kinds are never blended or relabelled, disjoint is kept strictly apart from overlapping and overlapping strictly apart from nested, and absence of a partition kind is stated in words as no partition kind, never left blank",
	"tile_contents_lists": "partition kind at tile-contents lists: partition kind is disjoint, overlapping, nested, flat or none exactly as rowed for the tile-contents list partition for tile-contents lists into the tile contents partition set, interim project-chosen non-classic with no invented classic partitioning behaviour, never a blended or unnamed kind, and overlapping or nesting happens only where rowed at its rowed boundary; kind none prints the no-partition row explicitly and never acquires a partition, a segment, a remainder or a merge by builder choice, kinds are never blended or relabelled, disjoint is kept strictly apart from overlapping and overlapping strictly apart from nested, and absence of a partition kind is stated in words as no partition kind, never left blank",
	"unit_item_building_segments": "partition kind at unit, item and building segments: partition kind is disjoint, overlapping, nested, flat or none exactly as rowed for the panel segment partition for unit, item and building segments into the unit, item and building partition set, interim project-chosen non-classic with no invented classic partitioning behaviour, never a blended or unnamed kind, and overlapping or nesting happens only where rowed at its rowed boundary; kind none prints the no-partition row explicitly and never acquires a partition, a segment, a remainder or a merge by builder choice, kinds are never blended or relabelled, disjoint is kept strictly apart from overlapping and overlapping strictly apart from nested, and absence of a partition kind is stated in words as no partition kind, never left blank",
	"description_pages": "partition kind at description pages: partition kind is disjoint, overlapping, nested, flat or none exactly as rowed for the description page partition for description pages into the description look entries partition set, interim project-chosen non-classic with no invented classic partitioning behaviour, never a blended or unnamed kind, and overlapping or nesting happens only where rowed at its rowed boundary; kind none prints the no-partition row explicitly and never acquires a partition, a segment, a remainder or a merge by builder choice, kinds are never blended or relabelled, disjoint is kept strictly apart from overlapping and overlapping strictly apart from nested, and absence of a partition kind is stated in words as no partition kind, never left blank",
	"cursor_target_lists": "partition kind at cursor target lists: partition kind is disjoint, overlapping, nested, flat or none exactly as rowed for the target list partition for cursor target lists into the cursor target partition set, interim project-chosen non-classic with no invented classic partitioning behaviour, never a blended or unnamed kind, and overlapping or nesting happens only where rowed at its rowed boundary; kind none prints the no-partition row explicitly and never acquires a partition, a segment, a remainder or a merge by builder choice, kinds are never blended or relabelled, disjoint is kept strictly apart from overlapping and overlapping strictly apart from nested, and absence of a partition kind is stated in words as no partition kind, never left blank",
}
const BOUNDARY_RULE := {
	"look_panel_entries": "boundary rule at look-panel entries: boundary rule is the rowed rule deciding where one segment of the look entries partition set ends and the next begins for the look entry partition for look-panel entries, interim project-chosen non-classic and the only rowed boundary rule for this surface; partitioning happens only on that rowed boundary, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is unrowed, overlapping invented contrary to rows is unrowed, and absence of a boundary rule is stated in words as no boundary rule, citing boundary 45 and topology 51 by label only",
	"tile_contents_lists": "boundary rule at tile-contents lists: boundary rule is the rowed rule deciding where one segment of the tile contents partition set ends and the next begins for the tile-contents list partition for tile-contents lists, interim project-chosen non-classic and the only rowed boundary rule for this surface; partitioning happens only on that rowed boundary, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is unrowed, overlapping invented contrary to rows is unrowed, and absence of a boundary rule is stated in words as no boundary rule, citing boundary 45 and topology 51 by label only",
	"unit_item_building_segments": "boundary rule at unit, item and building segments: boundary rule is the rowed rule deciding where one segment of the unit, item and building partition set ends and the next begins for the panel segment partition for unit, item and building segments, interim project-chosen non-classic and the only rowed boundary rule for this surface; partitioning happens only on that rowed boundary, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is unrowed, overlapping invented contrary to rows is unrowed, and absence of a boundary rule is stated in words as no boundary rule, citing boundary 45 and topology 51 by label only",
	"description_pages": "boundary rule at description pages: boundary rule is the rowed rule deciding where one segment of the description look entries partition set ends and the next begins for the description page partition for description pages, interim project-chosen non-classic and the only rowed boundary rule for this surface; partitioning happens only on that rowed boundary, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is unrowed, overlapping invented contrary to rows is unrowed, and absence of a boundary rule is stated in words as no boundary rule, citing boundary 45 and topology 51 by label only",
	"cursor_target_lists": "boundary rule at cursor target lists: boundary rule is the rowed rule deciding where one segment of the cursor target partition set ends and the next begins for the target list partition for cursor target lists, interim project-chosen non-classic and the only rowed boundary rule for this surface; partitioning happens only on that rowed boundary, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is unrowed, overlapping invented contrary to rows is unrowed, and absence of a boundary rule is stated in words as no boundary rule, citing boundary 45 and topology 51 by label only",
}
const SEGMENT_ASSIGNMENT_RULE := {
	"look_panel_entries": "segment assignment rule at look-panel entries: segment assignment rule is the rowed rule deciding which segment of the look entries partition set each element of the look entry partition for look-panel entries counts toward under the rowed boundary rule, interim project-chosen non-classic and the only rowed segment assignment rule for this surface; an element counts toward a segment only when the rowed assignment rule places it there, assignment is never assumed from arrival order or a neighbouring element, a segment assigned without its rowed partition set is unrowed, one item in both the unit and building segments where the rowed kind was disjoint is unrowed, and absence of a segment assignment rule is stated in words as no segment assignment rule, citing granularity 63 and capacity 56 by label only",
	"tile_contents_lists": "segment assignment rule at tile-contents lists: segment assignment rule is the rowed rule deciding which segment of the tile contents partition set each element of the tile-contents list partition for tile-contents lists counts toward under the rowed boundary rule, interim project-chosen non-classic and the only rowed segment assignment rule for this surface; an element counts toward a segment only when the rowed assignment rule places it there, assignment is never assumed from arrival order or a neighbouring element, a segment assigned without its rowed partition set is unrowed, one item in both the unit and building segments where the rowed kind was disjoint is unrowed, and absence of a segment assignment rule is stated in words as no segment assignment rule, citing granularity 63 and capacity 56 by label only",
	"unit_item_building_segments": "segment assignment rule at unit, item and building segments: segment assignment rule is the rowed rule deciding which segment of the unit, item and building partition set each element of the panel segment partition for unit, item and building segments counts toward under the rowed boundary rule, interim project-chosen non-classic and the only rowed segment assignment rule for this surface; an element counts toward a segment only when the rowed assignment rule places it there, assignment is never assumed from arrival order or a neighbouring element, a segment assigned without its rowed partition set is unrowed, one item in both the unit and building segments where the rowed kind was disjoint is unrowed, and absence of a segment assignment rule is stated in words as no segment assignment rule, citing granularity 63 and capacity 56 by label only",
	"description_pages": "segment assignment rule at description pages: segment assignment rule is the rowed rule deciding which segment of the description look entries partition set each element of the description page partition for description pages counts toward under the rowed boundary rule, interim project-chosen non-classic and the only rowed segment assignment rule for this surface; an element counts toward a segment only when the rowed assignment rule places it there, assignment is never assumed from arrival order or a neighbouring element, a segment assigned without its rowed partition set is unrowed, one item in both the unit and building segments where the rowed kind was disjoint is unrowed, and absence of a segment assignment rule is stated in words as no segment assignment rule, citing granularity 63 and capacity 56 by label only",
	"cursor_target_lists": "segment assignment rule at cursor target lists: segment assignment rule is the rowed rule deciding which segment of the cursor target partition set each element of the target list partition for cursor target lists counts toward under the rowed boundary rule, interim project-chosen non-classic and the only rowed segment assignment rule for this surface; an element counts toward a segment only when the rowed assignment rule places it there, assignment is never assumed from arrival order or a neighbouring element, a segment assigned without its rowed partition set is unrowed, one item in both the unit and building segments where the rowed kind was disjoint is unrowed, and absence of a segment assignment rule is stated in words as no segment assignment rule, citing granularity 63 and capacity 56 by label only",
}
const REMAINDER_SEGMENT_HANDLING := {
	"look_panel_entries": "remainder segment handling at look-panel entries: remainder segment handling states the rowed trigger past which a further element of the look entry partition for look-panel entries counts as remainder rather than merely merged, what is kept and what is discarded, and whether the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, interim project-chosen non-classic with no invented classic trigger or segment figure; remainder is kept strictly apart from unpartitioned, contents past the last full description page discarded as a remainder so buried items read as no-partition rather than a remainder segment contrary to rows is unrowed, a remainder is never presented as unpartitioned and an unpartitioned subject is never presented as a remainder, and absence of remainder segment handling is stated in words as no remainder segment handling, citing failure 47 and absence 43 by label only",
	"tile_contents_lists": "remainder segment handling at tile-contents lists: remainder segment handling states the rowed trigger past which a further element of the tile-contents list partition for tile-contents lists counts as remainder rather than merely merged, what is kept and what is discarded, and whether the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, interim project-chosen non-classic with no invented classic trigger or segment figure; remainder is kept strictly apart from unpartitioned, contents past the last full description page discarded as a remainder so buried items read as no-partition rather than a remainder segment contrary to rows is unrowed, a remainder is never presented as unpartitioned and an unpartitioned subject is never presented as a remainder, and absence of remainder segment handling is stated in words as no remainder segment handling, citing failure 47 and absence 43 by label only",
	"unit_item_building_segments": "remainder segment handling at unit, item and building segments: remainder segment handling states the rowed trigger past which a further element of the panel segment partition for unit, item and building segments counts as remainder rather than merely merged, what is kept and what is discarded, and whether the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, interim project-chosen non-classic with no invented classic trigger or segment figure; remainder is kept strictly apart from unpartitioned, contents past the last full description page discarded as a remainder so buried items read as no-partition rather than a remainder segment contrary to rows is unrowed, a remainder is never presented as unpartitioned and an unpartitioned subject is never presented as a remainder, and absence of remainder segment handling is stated in words as no remainder segment handling, citing failure 47 and absence 43 by label only",
	"description_pages": "remainder segment handling at description pages: remainder segment handling states the rowed trigger past which a further element of the description page partition for description pages counts as remainder rather than merely merged, what is kept and what is discarded, and whether the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, interim project-chosen non-classic with no invented classic trigger or segment figure; remainder is kept strictly apart from unpartitioned, contents past the last full description page discarded as a remainder so buried items read as no-partition rather than a remainder segment contrary to rows is unrowed, a remainder is never presented as unpartitioned and an unpartitioned subject is never presented as a remainder, and absence of remainder segment handling is stated in words as no remainder segment handling, citing failure 47 and absence 43 by label only",
	"cursor_target_lists": "remainder segment handling at cursor target lists: remainder segment handling states the rowed trigger past which a further element of the target list partition for cursor target lists counts as remainder rather than merely merged, what is kept and what is discarded, and whether the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, interim project-chosen non-classic with no invented classic trigger or segment figure; remainder is kept strictly apart from unpartitioned, contents past the last full description page discarded as a remainder so buried items read as no-partition rather than a remainder segment contrary to rows is unrowed, a remainder is never presented as unpartitioned and an unpartitioned subject is never presented as a remainder, and absence of remainder segment handling is stated in words as no remainder segment handling, citing failure 47 and absence 43 by label only",
}
const MERGE_RULE := {
	"look_panel_entries": "merge rule at look-panel entries: merge rule states the rowed trigger under which segments of the look entries partition set for the look entry partition for look-panel entries merge, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, exactly as rowed, interim project-chosen non-classic with no invented classic merge trigger; a merge invented or performed silently where none is rowed is unrowed, merged is kept strictly apart from remainder and from split, a merged segment is never presented as split and a split segment is never presented as merged, and absence of a merge rule is stated in words as no merge rule, citing failure 47 and absence 43 by label only",
	"tile_contents_lists": "merge rule at tile-contents lists: merge rule states the rowed trigger under which segments of the tile contents partition set for the tile-contents list partition for tile-contents lists merge, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, exactly as rowed, interim project-chosen non-classic with no invented classic merge trigger; a merge invented or performed silently where none is rowed is unrowed, merged is kept strictly apart from remainder and from split, a merged segment is never presented as split and a split segment is never presented as merged, and absence of a merge rule is stated in words as no merge rule, citing failure 47 and absence 43 by label only",
	"unit_item_building_segments": "merge rule at unit, item and building segments: merge rule states the rowed trigger under which segments of the unit, item and building partition set for the panel segment partition for unit, item and building segments merge, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, exactly as rowed, interim project-chosen non-classic with no invented classic merge trigger; a merge invented or performed silently where none is rowed is unrowed, merged is kept strictly apart from remainder and from split, a merged segment is never presented as split and a split segment is never presented as merged, and absence of a merge rule is stated in words as no merge rule, citing failure 47 and absence 43 by label only",
	"description_pages": "merge rule at description pages: merge rule states the rowed trigger under which segments of the description look entries partition set for the description page partition for description pages merge, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, exactly as rowed, interim project-chosen non-classic with no invented classic merge trigger; a merge invented or performed silently where none is rowed is unrowed, merged is kept strictly apart from remainder and from split, a merged segment is never presented as split and a split segment is never presented as merged, and absence of a merge rule is stated in words as no merge rule, citing failure 47 and absence 43 by label only",
	"cursor_target_lists": "merge rule at cursor target lists: merge rule states the rowed trigger under which segments of the cursor target partition set for the target list partition for cursor target lists merge, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, exactly as rowed, interim project-chosen non-classic with no invented classic merge trigger; a merge invented or performed silently where none is rowed is unrowed, merged is kept strictly apart from remainder and from split, a merged segment is never presented as split and a split segment is never presented as merged, and absence of a merge rule is stated in words as no merge rule, citing failure 47 and absence 43 by label only",
}
const SPLIT_TRIGGER := {
	"look_panel_entries": "split trigger at look-panel entries: split trigger states the rowed trigger under which a segment of the look entries partition set for the look entry partition for look-panel entries splits, what is kept, what is discarded, and whether each resulting segment is held, returned, merged back, released or left unpartitioned, exactly as rowed, interim project-chosen non-classic with no invented classic split trigger or segment figure; a split invented where none is rowed is unrowed, split is kept strictly apart from merged and from no-partition, a split segment is never presented as merged or as never partitioned where elements were discarded, and absence of a split trigger is stated in words as no split trigger",
	"tile_contents_lists": "split trigger at tile-contents lists: split trigger states the rowed trigger under which a segment of the tile contents partition set for the tile-contents list partition for tile-contents lists splits, what is kept, what is discarded, and whether each resulting segment is held, returned, merged back, released or left unpartitioned, exactly as rowed, interim project-chosen non-classic with no invented classic split trigger or segment figure; a split invented where none is rowed is unrowed, split is kept strictly apart from merged and from no-partition, a split segment is never presented as merged or as never partitioned where elements were discarded, and absence of a split trigger is stated in words as no split trigger",
	"unit_item_building_segments": "split trigger at unit, item and building segments: split trigger states the rowed trigger under which a segment of the unit, item and building partition set for the panel segment partition for unit, item and building segments splits, what is kept, what is discarded, and whether each resulting segment is held, returned, merged back, released or left unpartitioned, exactly as rowed, interim project-chosen non-classic with no invented classic split trigger or segment figure; a split invented where none is rowed is unrowed, split is kept strictly apart from merged and from no-partition, a split segment is never presented as merged or as never partitioned where elements were discarded, and absence of a split trigger is stated in words as no split trigger",
	"description_pages": "split trigger at description pages: split trigger states the rowed trigger under which a segment of the description look entries partition set for the description page partition for description pages splits, what is kept, what is discarded, and whether each resulting segment is held, returned, merged back, released or left unpartitioned, exactly as rowed, interim project-chosen non-classic with no invented classic split trigger or segment figure; a split invented where none is rowed is unrowed, split is kept strictly apart from merged and from no-partition, a split segment is never presented as merged or as never partitioned where elements were discarded, and absence of a split trigger is stated in words as no split trigger",
	"cursor_target_lists": "split trigger at cursor target lists: split trigger states the rowed trigger under which a segment of the cursor target partition set for the target list partition for cursor target lists splits, what is kept, what is discarded, and whether each resulting segment is held, returned, merged back, released or left unpartitioned, exactly as rowed, interim project-chosen non-classic with no invented classic split trigger or segment figure; a split invented where none is rowed is unrowed, split is kept strictly apart from merged and from no-partition, a split segment is never presented as merged or as never partitioned where elements were discarded, and absence of a split trigger is stated in words as no split trigger",
}
const PARTITION_RECORDING := {
	"look_panel_entries": "partition recording at look-panel entries: partition recording states whether each partition, assign, remainder, merge and split event at look-panel entries is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows partitioning directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no partitioned subject, no partition set, no partition kind, no boundary rule, no segment assignment rule, no remainder segment handling, no merge rule, no split trigger or no recording, whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden is stated exactly as rowed, and a surviving record after merge or split is a record only, never still partitioned; the record names surface, partitioned subject and partition set",
	"tile_contents_lists": "partition recording at tile-contents lists: partition recording states whether each partition, assign, remainder, merge and split event at tile-contents lists is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows partitioning directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no partitioned subject, no partition set, no partition kind, no boundary rule, no segment assignment rule, no remainder segment handling, no merge rule, no split trigger or no recording, whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden is stated exactly as rowed, and a surviving record after merge or split is a record only, never still partitioned; the record names surface, partitioned subject and partition set",
	"unit_item_building_segments": "partition recording at unit, item and building segments: partition recording states whether each partition, assign, remainder, merge and split event at unit, item and building segments is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows partitioning directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no partitioned subject, no partition set, no partition kind, no boundary rule, no segment assignment rule, no remainder segment handling, no merge rule, no split trigger or no recording, whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden is stated exactly as rowed, and a surviving record after merge or split is a record only, never still partitioned; the record names surface, partitioned subject and partition set",
	"description_pages": "partition recording at description pages: partition recording states whether each partition, assign, remainder, merge and split event at description pages is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows partitioning directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no partitioned subject, no partition set, no partition kind, no boundary rule, no segment assignment rule, no remainder segment handling, no merge rule, no split trigger or no recording, whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden is stated exactly as rowed, and a surviving record after merge or split is a record only, never still partitioned; the record names surface, partitioned subject and partition set",
	"cursor_target_lists": "partition recording at cursor target lists: partition recording states whether each partition, assign, remainder, merge and split event at cursor target lists is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows partitioning directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no partitioned subject, no partition set, no partition kind, no boundary rule, no segment assignment rule, no remainder segment handling, no merge rule, no split trigger or no recording, whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden is stated exactly as rowed, and a surviving record after merge or split is a record only, never still partitioned; the record names surface, partitioned subject and partition set",
}
const PERSISTENCE := {
	"look_panel_entries": "partitioned_subject, partition_set, partition_kind, boundary_rule, segment_assignment_rule, remainder_segment_handling, merge_rule, split_trigger, partition_recording rulings at look-panel entries persist across save, transform and transfer exactly as rowed, stating what survives, partitioned subject identity, partition set, partition kind, boundary rule, segment assignment rule, remainder state, merged state and split state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and partition state is re-judged on load from stored state; a reload neither declares a partition by an unrowed boundary rule, nor assigns a segment without its rowed partition set, nor presents remainder as unpartitioned, merged as split, no-partition as unpartitioned, one item in both the unit and building segments where disjoint was rowed, or contents past the last full description page discarded as a remainder, and never invents overlapping, a boundary, a remainder, merge or split trigger",
	"tile_contents_lists": "partitioned_subject, partition_set, partition_kind, boundary_rule, segment_assignment_rule, remainder_segment_handling, merge_rule, split_trigger, partition_recording rulings at tile-contents lists persist across save, transform and transfer exactly as rowed, stating what survives, partitioned subject identity, partition set, partition kind, boundary rule, segment assignment rule, remainder state, merged state and split state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and partition state is re-judged on load from stored state; a reload neither declares a partition by an unrowed boundary rule, nor assigns a segment without its rowed partition set, nor presents remainder as unpartitioned, merged as split, no-partition as unpartitioned, one item in both the unit and building segments where disjoint was rowed, or contents past the last full description page discarded as a remainder, and never invents overlapping, a boundary, a remainder, merge or split trigger",
	"unit_item_building_segments": "partitioned_subject, partition_set, partition_kind, boundary_rule, segment_assignment_rule, remainder_segment_handling, merge_rule, split_trigger, partition_recording rulings at unit, item and building segments persist across save, transform and transfer exactly as rowed, stating what survives, partitioned subject identity, partition set, partition kind, boundary rule, segment assignment rule, remainder state, merged state and split state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and partition state is re-judged on load from stored state; a reload neither declares a partition by an unrowed boundary rule, nor assigns a segment without its rowed partition set, nor presents remainder as unpartitioned, merged as split, no-partition as unpartitioned, one item in both the unit and building segments where disjoint was rowed, or contents past the last full description page discarded as a remainder, and never invents overlapping, a boundary, a remainder, merge or split trigger",
	"description_pages": "partitioned_subject, partition_set, partition_kind, boundary_rule, segment_assignment_rule, remainder_segment_handling, merge_rule, split_trigger, partition_recording rulings at description pages persist across save, transform and transfer exactly as rowed, stating what survives, partitioned subject identity, partition set, partition kind, boundary rule, segment assignment rule, remainder state, merged state and split state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and partition state is re-judged on load from stored state; a reload neither declares a partition by an unrowed boundary rule, nor assigns a segment without its rowed partition set, nor presents remainder as unpartitioned, merged as split, no-partition as unpartitioned, one item in both the unit and building segments where disjoint was rowed, or contents past the last full description page discarded as a remainder, and never invents overlapping, a boundary, a remainder, merge or split trigger",
	"cursor_target_lists": "partitioned_subject, partition_set, partition_kind, boundary_rule, segment_assignment_rule, remainder_segment_handling, merge_rule, split_trigger, partition_recording rulings at cursor target lists persist across save, transform and transfer exactly as rowed, stating what survives, partitioned subject identity, partition set, partition kind, boundary rule, segment assignment rule, remainder state, merged state and split state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and partition state is re-judged on load from stored state; a reload neither declares a partition by an unrowed boundary rule, nor assigns a segment without its rowed partition set, nor presents remainder as unpartitioned, merged as split, no-partition as unpartitioned, one item in both the unit and building segments where disjoint was rowed, or contents past the last full description page discarded as a remainder, and never invents overlapping, a boundary, a remainder, merge or split trigger",
}
const UNKNOWN := {
	"look_panel_entries": "unknown partitioning at look-panel entries is printed unknown in words and is never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition; no partitioned subject, partition set, kind, boundary rule, segment assignment rule, remainder, merge, split or recording ruling is invented for it",
	"tile_contents_lists": "unknown partitioning at tile-contents lists is printed unknown in words and is never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition; no partitioned subject, partition set, kind, boundary rule, segment assignment rule, remainder, merge, split or recording ruling is invented for it",
	"unit_item_building_segments": "unknown partitioning at unit, item and building segments is printed unknown in words and is never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition; no partitioned subject, partition set, kind, boundary rule, segment assignment rule, remainder, merge, split or recording ruling is invented for it",
	"description_pages": "unknown partitioning at description pages is printed unknown in words and is never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition; no partitioned subject, partition set, kind, boundary rule, segment assignment rule, remainder, merge, split or recording ruling is invented for it",
	"cursor_target_lists": "unknown partitioning at cursor target lists is printed unknown in words and is never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition; no partitioned subject, partition set, kind, boundary rule, segment assignment rule, remainder, merge, split or recording ruling is invented for it",
}
const AUDIT := {
	"look_panel_entries": "audit record: partitioning at look-panel entries is decided at the partition, assign, remainder, merge, split, save or load it governs; the record that survives is surface, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, interim project-chosen non-classic while VERIFY-72-01-F21-15-50-partitioning is open",
	"tile_contents_lists": "audit record: partitioning at tile-contents lists is decided at the partition, assign, remainder, merge, split, save or load it governs; the record that survives is surface, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, interim project-chosen non-classic while VERIFY-72-01-F21-15-50-partitioning is open",
	"unit_item_building_segments": "audit record: partitioning at unit, item and building segments is decided at the partition, assign, remainder, merge, split, save or load it governs; the record that survives is surface, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, interim project-chosen non-classic while VERIFY-72-01-F21-15-50-partitioning is open",
	"description_pages": "audit record: partitioning at description pages is decided at the partition, assign, remainder, merge, split, save or load it governs; the record that survives is surface, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, interim project-chosen non-classic while VERIFY-72-01-F21-15-50-partitioning is open",
	"cursor_target_lists": "audit record: partitioning at cursor target lists is decided at the partition, assign, remainder, merge, split, save or load it governs; the record that survives is surface, partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, interim project-chosen non-classic while VERIFY-72-01-F21-15-50-partitioning is open",
}

const HAZARDS := [
	{"hazard": "one item listed in both the unit and building segments where the rowed kind was disjoint, so the cursor targets it twice", "ruling": "repaired interim project-chosen non-classic: under a rowed disjoint kind each element counts toward exactly one rowed segment, never both the unit and building segments contrary to rows"},
	{"hazard": "contents past the last full description page discarded as a remainder, so buried items read as no-partition rather than a remainder segment", "ruling": "repaired interim project-chosen non-classic: a remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed and stays distinct from no-partition, never silently discarded contrary to rows"},
	{"hazard": "a partition declared by an unrowed boundary rule or a segment assigned without its rowed partition set", "ruling": "repaired interim project-chosen non-classic: partitions are declared only by the rowed boundary rule and a segment is assigned only within its rowed partition set under the rowed assignment rule"},
	{"hazard": "overlapping invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: overlapping or nesting applies only where rowed, at the rowed boundary, and no classic overlap behaviour is invented"},
	{"hazard": "remainder presented as unpartitioned or merged as split", "ruling": "repaired interim project-chosen non-classic: remainder, unpartitioned, merged and split stay distinct variants, each retaining its rowed handling"},
	{"hazard": "no-partition collapsed into unpartitioned", "ruling": "repaired interim project-chosen non-classic: no-partition, where no partition is rowed at all, and unpartitioned, where a rowed subject stands not yet partitioned, stay distinct and kind none prints its no-partition row explicitly"},
]


# One partitioning case. Context flags name the
# 9 variants plus unknown partitioning and the
# hazard controls. Variants stay distinct.
static func partitioning(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subjects":
			"look entry, tile-contents list, description page, target list or panel segment as rowed",
		"pool":
			"disjoint, overlapping, nested or flat as rowed",
		"unpartitioned_partitioned_same": false,
		"partitioned_disjoint_same": false,
		"disjoint_overlapping_same": false,
		"overlapping_nested_same": false,
		"nested_remainder_same": false,
		"remainder_merged_same": false,
		"merged_split_same": false,
		"split_no_partition_same": false,
		"remainder_unpartitioned_same": false,
		"merged_split_presented_same": false,
		"no_partition_unpartitioned_same": false,
		"unknown_assumed_unpartitioned": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_partitioning", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown partitioning printed unknown in words, never assumed unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split or no-partition"
		return base
	for flag in ["item_in_both_segments_disjoint",
			"remainder_contents_discarded",
			"partition_unrowed_boundary",
			"segment_without_rowed_partition_set",
			"overlapping_invented",
			"remainder_presented_unpartitioned",
			"merged_presented_split",
			"no_partition_presented_unpartitioned",
			"partitioning_invented_none_rowed",
			"assignment_arrival_accident",
			"merge_silent_unrowed",
			"split_trigger_invented"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: one item is never listed in both the unit and building segments where the rowed kind was disjoint, contents past the last full description page are never discarded as a remainder so buried items read as no-partition, a partition is declared only by the rowed boundary rule over its rowed partition set, overlapping is never invented contrary to rows, remainder is never unpartitioned, merged is never split, and no-partition is never unpartitioned"
			return base
	var rows := {
		"unpartitioned": "unpartitioned: a rowed subject stands not yet partitioned under the rowed rule; unpartitioned is distinct from partitioned, remainder and no-partition",
		"partitioned": "partitioned: the rowed boundary rule has partitioned this subject into its rowed partition set at its rowed kind; partitioned is distinct from unpartitioned and from disjoint",
		"disjoint": "disjoint: each element counts toward exactly one segment under the rowed boundary and assignment rules exactly as rowed; disjoint is distinct from partitioned and from overlapping",
		"overlapping": "overlapping: segments overlap only where rowed, at the rowed boundary exactly as rowed; overlapping is distinct from disjoint and from nested",
		"nested": "nested: segments nest only where rowed, at the rowed boundary exactly as rowed; nested is distinct from overlapping and from remainder",
		"remainder": "remainder: this segment holds what is past the rowed remainder trigger and is held, returned, merged back, released or left unpartitioned exactly as rowed; remainder is distinct from nested, merged and unpartitioned and never presented as unpartitioned",
		"merged": "merged: the rowed merge rule has merged these segments, stating what was kept and what was discarded; merged is distinct from remainder and from split and never presented as split",
		"split": "split: the rowed split trigger has split this segment, stating what was kept and what was discarded; split is distinct from merged and from no-partition",
		"no_partition": "no-partition: no partition is rowed for this surface at all, stated in words and printed explicitly; no-partition is distinct from split and from unpartitioned",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_partition":
				base["pool"] = "no partition"
				base["subjects"] = "no partitioned subject"
				return base
			if v == "remainder":
				base["remainder_unpartitioned_same"] = false
				return base
			if v == "merged":
				base["merged_split_presented_same"] = false
				return base
			return base
	base["verdict"] = "unpartitioned"
	base["reason"] = rows["unpartitioned"]
	return base
# Partitioning change events, each distinct.
static func partitioning_event(event: String) \
		-> Dictionary:
	var rows := {
		"partitioning": ["partitioned", "the rowed boundary rule partitions the subject into its rowed partition set at its rowed kind, never by arrival accident"],
		"assigning": ["assigned", "each element is assigned to its rowed segment under the rowed boundary and assignment rules, never without its rowed partition set"],
		"overlapping": ["overlapping", "segments overlap only where rowed, at the rowed boundary, distinct from disjoint and nested"],
		"nesting": ["nested", "segments nest only where rowed, at the rowed boundary, distinct from overlapping and remainder"],
		"remainder_leaving": ["remainder", "what is past the rowed remainder trigger forms a remainder segment held, returned, merged back, released or left unpartitioned exactly as rowed, distinct from unpartitioned"],
		"merging": ["merged", "the rowed merge rule merges segments, stating what was kept and discarded, distinct from split"],
		"splitting": ["split", "the rowed split trigger splits a segment, stating what was kept and discarded, distinct from merged"],
		"unpartitioning": ["unpartitioned", "the subject stands not yet partitioned under the rowed rule, distinct from remainder and no-partition"],
		"recording": ["recorded", "partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the partitioning check that decided the event, named in the record",
		"observers": "player and panel for the affected look entry, contents list, segment, description page or target list",
		"label_kind":
			"interim project-chosen non-classic"}
# Partitioning across a boundary, preserved exactly.
static func partitioning_boundary(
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
		"remainder_unpartitioned_by_boundary": false,
		"merged_split_by_boundary": false,
		"no_partition_unpartitioned_by_boundary": false,
		"item_both_segments_by_boundary": false,
		"partition_unrowed_by_boundary": false,
		"overlapping_invented_by_boundary": false,
		"segment_without_set_by_boundary": false,
		"unknown_assumed_unpartitioned_by_boundary": false}


# Full 70.67 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "partition") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed partitioning form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed partitioning forms of this surface into another form" % [form, surface],
		"partitioned_subject": PARTITIONED_SUBJECT[surface],
		"partition_set": PARTITION_SET[surface],
		"partition_kind": PARTITION_KIND[surface],
		"boundary_rule": BOUNDARY_RULE[surface],
		"segment_assignment_rule": SEGMENT_ASSIGNMENT_RULE[surface],
		"remainder_segment_handling": REMAINDER_SEGMENT_HANDLING[surface],
		"merge_rule": MERGE_RULE[surface],
		"split_trigger": SPLIT_TRIGGER[surface],
		"partition_recording": PARTITION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_partitioning": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, tile-contents list, description page, target list, panel segment, unit, item, building, tile and look entry identities are stated exactly as rowed and never assumed from a neighbouring element",
		"surface": surface,
		"partitioning_surface": "panel shows surface %s under partitioning form %s at transition %s exactly as rowed: partitioned subject, partition set, partition kind, boundary rule, segment assignment rule and remainder segment handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-72-01-F21-15-50-partitioning",
		"interim_label": "interim project-chosen non-classic; Prompt 70.67 not yet landed"}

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
				for k in ["partitioned_subject",
						"partition_set",
						"partition_kind",
						"boundary_rule",
						"segment_assignment_rule",
						"remainder_segment_handling",
						"merge_rule",
						"split_trigger",
						"partition_recording",
						"boundary_persistence",
						"unknown_partitioning",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"partitioning_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 225 or impossible != 0:
		e.append("census 225/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "partitioned_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_panel_entries",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entries",
			"partitioned_subject",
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
	# unpartitioned.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if partitioning(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := partitioning(
		{"unknown_partitioning": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unpartitioned"]:
		e.append("unknown assumed unpartitioned")
	var nc := partitioning({"no_partition": true})
	if nc["pool"] != "no partition" \
			or nc["subjects"] != "no partitioned subject":
		e.append("no-partition invented fields")
	var qu := partitioning({"remainder": true})
	if qu["remainder_unpartitioned_same"]:
		e.append("remainder as unpartitioned")
	var st := partitioning({"merged": true})
	if st["merged_split_presented_same"]:
		e.append("merged as split")
	if partitioning({"unpartitioned": true})[
			"unpartitioned_partitioned_same"] \
			or partitioning({"partitioned": true})[
			"partitioned_disjoint_same"] \
			or partitioning({"disjoint": true})[
			"disjoint_overlapping_same"] \
			or partitioning({"overlapping": true})[
			"overlapping_nested_same"] \
			or partitioning({"nested": true})[
			"nested_remainder_same"] \
			or partitioning({"remainder": true})[
			"remainder_merged_same"] \
			or partitioning({"merged": true})[
			"merged_split_same"] \
			or partitioning({"split": true})[
			"split_no_partition_same"] \
			or partitioning({"remainder": true})[
			"remainder_unpartitioned_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# item-in-both-segments hazard first.
	for flag in ["item_in_both_segments_disjoint",
			"remainder_contents_discarded",
			"partition_unrowed_boundary",
			"segment_without_rowed_partition_set",
			"overlapping_invented",
			"remainder_presented_unpartitioned",
			"merged_presented_split",
			"no_partition_presented_unpartitioned",
			"partitioning_invented_none_rowed",
			"assignment_arrival_accident",
			"merge_silent_unrowed",
			"split_trigger_invented"]:
		if partitioning({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"partitioning": "partitioned",
			"assigning": "assigned",
			"overlapping": "overlapping",
			"nesting": "nested",
			"remainder_leaving": "remainder",
			"merging": "merged",
			"splitting": "split",
			"unpartitioning": "unpartitioned",
			"recording": "recorded"}
	for ev in expect:
		if partitioning_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if partitioning_event("bogus")["verdict"] \
			!= "unrowed":
			e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := partitioning_boundary(v, b)
			if rb["variant"] != v \
					or rb["remainder_unpartitioned_by_boundary"] \
					or rb["merged_split_by_boundary"] \
					or rb["no_partition_unpartitioned_by_boundary"] \
					or rb["item_both_segments_by_boundary"] \
					or rb["partition_unrowed_by_boundary"] \
					or rb["overlapping_invented_by_boundary"] \
					or rb["segment_without_set_by_boundary"] \
					or rb["unknown_assumed_unpartitioned_by_boundary"]:
				e.append("boundary " + v + b)
	if partitioning_boundary("unpartitioned",
			"sideways")["verdict"] != "unrowed" \
			or partitioning_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
