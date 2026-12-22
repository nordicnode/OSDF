class_name PanelPartitioningForms
extends RefCounted

## Prompt 16.52 sole owner: panel partitioning
## forms -- partitioned subject and partition
## set, boundary, segment assignment,
## remainder, merge and split table for menu
## panels, list pages, sidebar segments,
## status panels and option groups, the
## partitioning and segmentation layer only.
## Distinct file and class
## PanelPartitioningForms from Prompt 16.51
## PanelAggregationCompositionForms
## (panel_aggregation_composition_forms.gd),
## from earlier partitioning owners
## LookPanelPartitioningTableForms,
## ReportPartitioningForms and
## TilePartitioningForms, which stay untouched
## and are re-validated preserved in the gate
## where they expose validate, and from every
## earlier panel owner 16 to 16.51 named in
## those files and their predecessors, whose
## owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.51
## exactly as the spec states for 16.52, the
## single partitioning record template 70.67
## (partitioned subject, partition set,
## partition kind
## (disjoint/overlapping/nested/flat/none),
## boundary rule, segment assignment rule,
## remainder segment handling, merge rule,
## split trigger, partition recording,
## unknown and no-partition, VERIFY status
## per row), subordinate registers 140.52 and
## 444.49 by label only, neighbours by label
## only (aggregation 71 and allocation 70 for
## combination and shares; boundary 45 and
## topology 51 for edges and adjacency;
## granularity 63 and capacity 56 for segment
## resolution and bounds; failure 47 and
## absence 43 for remainder and merge
## handling; provenance 48 for recording), and
## fixture contract 6.14. This insert mints no
## rival partitioning vocabulary and prints
## only its own rows instantiating the 70.67
## template; built before 70.67 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.67.
##
## No faithful quirk -- 1 option shown in 2
## sidebar segments where the rowed kind was
## disjoint, so selecting either copy drives a
## different row, and options past the last
## full page dropped as a remainder, so the
## final partial page reads as unpartitioned
## instead of a remainder segment; a partition
## declared by an unrowed boundary rule or a
## segment assigned without its rowed
## partition set; and overlapping invented
## contrary to rows -- is silently preserved
## or fixed; each of the exactly 3 hazards is
## ruled repaired interim below, labelled
## interim, project-chosen and non-classic,
## and no 4th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-72-01-F22-16-52-partitioning (owner
## Prompt 16.52, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 panel partitioned subjects,
## partition sets, partition kinds, boundary
## rules, segment assignment rules, remainder
## segment handling, merge rules, split
## triggers and recording for every row below
## are unpinned, no remembered classic
## behaviour and no invented classic
## partitioning behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this
## prompt and its consumers report PARTIAL
## naming it, never pass. Owner not yet wired
## into any live panel system. Interim rows
## are project-chosen and non-classic.

const PROMPT_OWNER := "16.52"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-72-01-F22-16-52-partitioning"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_panels",
	"list_pages",
	"sidebar_segments",
	"status_panels",
	"option_groups",
]

const FORMS: Array[String] = [
	"partitioned_subject",
	"partition_set",
	"partition_kind",
	"boundary_rule",
	"segment_assignment_rule",
	"remainder_segment_handling",
	"merge_rule",
	"split_trigger",
	"partition_recording",
]

const STEPS: Array[String] = [
	"partition", "assign", "remainder", "merge", "split",]

const MATRIX := {
	"menu_panels": {
		"partitioned_subject": "subject_menupanels", "partition_set": "set_menupanels", "partition_kind": "kind_menupanels", "boundary_rule": "boundary_menupanels", "segment_assignment_rule": "assignment_menupanels", "remainder_segment_handling": "remainder_menupanels", "merge_rule": "merge_menupanels", "split_trigger": "split_menupanels", "partition_recording": "recording_menupanels"
	},
	"list_pages": {
		"partitioned_subject": "subject_listpages", "partition_set": "set_listpages", "partition_kind": "kind_listpages", "boundary_rule": "boundary_listpages", "segment_assignment_rule": "assignment_listpages", "remainder_segment_handling": "remainder_listpages", "merge_rule": "merge_listpages", "split_trigger": "split_listpages", "partition_recording": "recording_listpages"
	},
	"sidebar_segments": {
		"partitioned_subject": "subject_sidebarsegments", "partition_set": "set_sidebarsegments", "partition_kind": "kind_sidebarsegments", "boundary_rule": "boundary_sidebarsegments", "segment_assignment_rule": "assignment_sidebarsegments", "remainder_segment_handling": "remainder_sidebarsegments", "merge_rule": "merge_sidebarsegments", "split_trigger": "split_sidebarsegments", "partition_recording": "recording_sidebarsegments"
	},
	"status_panels": {
		"partitioned_subject": "subject_statuspanels", "partition_set": "set_statuspanels", "partition_kind": "kind_statuspanels", "boundary_rule": "boundary_statuspanels", "segment_assignment_rule": "assignment_statuspanels", "remainder_segment_handling": "remainder_statuspanels", "merge_rule": "merge_statuspanels", "split_trigger": "split_statuspanels", "partition_recording": "recording_statuspanels"
	},
	"option_groups": {
		"partitioned_subject": "subject_optiongroups", "partition_set": "set_optiongroups", "partition_kind": "kind_optiongroups", "boundary_rule": "boundary_optiongroups", "segment_assignment_rule": "assignment_optiongroups", "remainder_segment_handling": "remainder_optiongroups", "merge_rule": "merge_optiongroups", "split_trigger": "split_optiongroups", "partition_recording": "recording_optiongroups"
	},
}
const SURFACE_ROWS := {
	"menu_panels": {
		"partitioning": "partitioning interim: 1 menu panels partitioning over a panel, a menu page, a sidebar segment, an option group or a status division, covering a panel partitioned into menus and pages exactly as rowed, disjoint where rowed disjoint and never overlapping contrary to rows",
		"subject": "subject interim: the partitioned subject for menu panels, a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, prints as rowed, or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned",
		"set": "set interim: the partition set for menu panels, panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, prints as rowed, or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected",
		"kind": "kind interim: the partition kind (disjoint/overlapping/nested/flat/none) for menu panels, disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, prints as rowed, or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected",
		"boundary": "boundary interim: the boundary rule for menu panels, the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, prints as rowed, or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected",
		"assignment": "assignment interim: the segment assignment rule for menu panels, the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected",
		"remainder": "remainder interim: the remainder segment handling for menu panels, whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, prints as rowed, or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected",
		"merge": "merge interim: the merge rule for menu panels, the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, prints as rowed, or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected",
		"split": "split interim: the split trigger for menu panels, the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, prints as rowed, or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected",
		"recording": "recording interim: the partition recording for menu panels, whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected",
		"display": "partitioning display interim: menu panels states partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition states are distinguishable, and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden, prints as rowed; remainder is never presented as unpartitioned, merged never as split, and no-partition never as unpartitioned"
	},
	"list_pages": {
		"partitioning": "partitioning interim: 1 list pages partitioning over a panel, a menu page, a sidebar segment, an option group or a status division, covering a menu page partitioned into pages and panel entries, options past the last full page held as a remainder segment exactly as rowed and never dropped",
		"subject": "subject interim: the partitioned subject for list pages, a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, prints as rowed, or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned",
		"set": "set interim: the partition set for list pages, panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, prints as rowed, or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected",
		"kind": "kind interim: the partition kind (disjoint/overlapping/nested/flat/none) for list pages, disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, prints as rowed, or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected",
		"boundary": "boundary interim: the boundary rule for list pages, the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, prints as rowed, or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected",
		"assignment": "assignment interim: the segment assignment rule for list pages, the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected",
		"remainder": "remainder interim: the remainder segment handling for list pages, whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, prints as rowed, or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected",
		"merge": "merge interim: the merge rule for list pages, the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, prints as rowed, or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected",
		"split": "split interim: the split trigger for list pages, the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, prints as rowed, or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected",
		"recording": "recording interim: the partition recording for list pages, whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected",
		"display": "partitioning display interim: list pages states partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition states are distinguishable, and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden, prints as rowed; remainder is never presented as unpartitioned, merged never as split, and no-partition never as unpartitioned"
	},
	"sidebar_segments": {
		"partitioning": "partitioning interim: 1 sidebar segments partitioning over a panel, a menu page, a sidebar segment, an option group or a status division, covering a sidebar segment partitioned into panels and options, 1 option in exactly 1 segment where the rowed kind is disjoint",
		"subject": "subject interim: the partitioned subject for sidebar segments, a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, prints as rowed, or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned",
		"set": "set interim: the partition set for sidebar segments, panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, prints as rowed, or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected",
		"kind": "kind interim: the partition kind (disjoint/overlapping/nested/flat/none) for sidebar segments, disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, prints as rowed, or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected",
		"boundary": "boundary interim: the boundary rule for sidebar segments, the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, prints as rowed, or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected",
		"assignment": "assignment interim: the segment assignment rule for sidebar segments, the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected",
		"remainder": "remainder interim: the remainder segment handling for sidebar segments, whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, prints as rowed, or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected",
		"merge": "merge interim: the merge rule for sidebar segments, the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, prints as rowed, or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected",
		"split": "split interim: the split trigger for sidebar segments, the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, prints as rowed, or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected",
		"recording": "recording interim: the partition recording for sidebar segments, whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected",
		"display": "partitioning display interim: sidebar segments states partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition states are distinguishable, and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden, prints as rowed; remainder is never presented as unpartitioned, merged never as split, and no-partition never as unpartitioned"
	},
	"status_panels": {
		"partitioning": "partitioning interim: 1 status panels partitioning over a panel, a menu page, a sidebar segment, an option group or a status division, covering a status division partitioned into panels and panel entries, merged and split only past rowed triggers",
		"subject": "subject interim: the partitioned subject for status panels, a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, prints as rowed, or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned",
		"set": "set interim: the partition set for status panels, panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, prints as rowed, or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected",
		"kind": "kind interim: the partition kind (disjoint/overlapping/nested/flat/none) for status panels, disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, prints as rowed, or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected",
		"boundary": "boundary interim: the boundary rule for status panels, the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, prints as rowed, or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected",
		"assignment": "assignment interim: the segment assignment rule for status panels, the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected",
		"remainder": "remainder interim: the remainder segment handling for status panels, whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, prints as rowed, or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected",
		"merge": "merge interim: the merge rule for status panels, the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, prints as rowed, or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected",
		"split": "split interim: the split trigger for status panels, the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, prints as rowed, or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected",
		"recording": "recording interim: the partition recording for status panels, whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected",
		"display": "partitioning display interim: status panels states partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition states are distinguishable, and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden, prints as rowed; remainder is never presented as unpartitioned, merged never as split, and no-partition never as unpartitioned"
	},
	"option_groups": {
		"partitioning": "partitioning interim: 1 option groups partitioning over a panel, a menu page, a sidebar segment, an option group or a status division, covering an option group partitioned into options and panel entries, nested or flat exactly as rowed and never blended",
		"subject": "subject interim: the partitioned subject for option groups, a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, prints as rowed, or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned",
		"set": "set interim: the partition set for option groups, panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, prints as rowed, or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected",
		"kind": "kind interim: the partition kind (disjoint/overlapping/nested/flat/none) for option groups, disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, prints as rowed, or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected",
		"boundary": "boundary interim: the boundary rule for option groups, the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, prints as rowed, or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected",
		"assignment": "assignment interim: the segment assignment rule for option groups, the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected",
		"remainder": "remainder interim: the remainder segment handling for option groups, whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, prints as rowed, or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected",
		"merge": "merge interim: the merge rule for option groups, the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, prints as rowed, or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected",
		"split": "split interim: the split trigger for option groups, the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, prints as rowed, or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected",
		"recording": "recording interim: the partition recording for option groups, whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected",
		"display": "partitioning display interim: option groups states partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition states are distinguishable, and whether partition set, boundary rule, segment assignment rule and remainder segment handling are shown or hidden, prints as rowed; remainder is never presented as unpartitioned, merged never as split, and no-partition never as unpartitioned"
	},
}
const FORM_ROWS := {
	"partitioned_subject": {
		"template_form": "partitioned subject interim in 70.67 terms: a panel, a menu page, a sidebar segment, an option group or a status division, exactly as rowed and never assumed, distinct from partition set",
		"behaviour": "behaviour interim: partitioned subject prints as rowed or no partitioned subject in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partitioned subject invented contrary to rows is rejected, and no-partition is never presented as unpartitioned; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"partition_set": {
		"template_form": "partition set interim in 70.67 terms: panels, menus, pages, options or panel entries, exactly as rowed and never assumed, what boundary rule and segment assignment rule place each element before it counts toward a segment, distinct from partition kind (disjoint/overlapping/nested/flat/none)",
		"behaviour": "behaviour interim: partition set prints as rowed or no partition set in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a segment assigned without its rowed partition set is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"partition_kind": {
		"template_form": "partition kind (disjoint/overlapping/nested/flat/none) interim in 70.67 terms: disjoint, overlapping, nested, flat or none, exactly as rowed, never a blended or unnamed kind, overlapping or nesting only where rowed, distinct from boundary rule",
		"behaviour": "behaviour interim: partition kind (disjoint/overlapping/nested/flat/none) prints as rowed or no partition kind (disjoint/overlapping/nested/flat/none) in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition kind invented contrary to rows is rejected, and overlapping invented contrary to rows is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"boundary_rule": {
		"template_form": "boundary rule interim in 70.67 terms: the exact rowed boundary rule deciding where 1 segment ends and the next begins, at its rowed boundary and with its rowed remainder outcome, and no other rule, distinct from segment assignment rule",
		"behaviour": "behaviour interim: boundary rule prints as rowed or no boundary rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; a partition declared by an unrowed boundary rule is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"segment_assignment_rule": {
		"template_form": "segment assignment rule interim in 70.67 terms: the exact rowed segment assignment rule placing each element before it counts toward a segment, never by arrival accident or an unrowed tiebreak, and no other rule, distinct from remainder segment handling",
		"behaviour": "behaviour interim: segment assignment rule prints as rowed or no segment assignment rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; segment assignment invented contrary to rows is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"remainder_segment_handling": {
		"template_form": "remainder segment handling interim in 70.67 terms: whether the remainder segment is held, returned, merged back, released or left unpartitioned, keeping remainder strictly apart from unpartitioned, exactly as rowed, distinct from merge rule",
		"behaviour": "behaviour interim: remainder segment handling prints as rowed or no remainder segment handling in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; remainder presented as unpartitioned is rejected, and options past the last full page dropped as a remainder is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"merge_rule": {
		"template_form": "merge rule interim in 70.67 terms: the trigger, what is kept, what is discarded, and the point past which a further element counts as remainder rather than merely merged, with no invented classic trigger, distinct from split trigger",
		"behaviour": "behaviour interim: merge rule prints as rowed or no merge rule in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; merge invented contrary to rows is rejected, and merged presented as split is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"split_trigger": {
		"template_form": "split trigger interim in 70.67 terms: the trigger, what is kept, what is discarded, and whether the split segment is held, returned, merged back, released or left unpartitioned, with no invented classic trigger, distinct from partition recording",
		"behaviour": "behaviour interim: split trigger prints as rowed or no split trigger in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; split invented contrary to rows is rejected, and split presented as merged is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
	"partition_recording": {
		"template_form": "partition recording interim in 70.67 terms: whether each partition, assign, remainder, merge and split event is recorded, where, and whether it survives save/load and destruction, distinct from partitioned subject",
		"behaviour": "behaviour interim: partition recording prints as rowed or no partition recording in words; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned; partition, assign, remainder, merge or split recorded contrary to rows is rejected; unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition each print as themselves"},
}
const UNKNOWN := "unknown and no-partition interim: a partitioned subject, partition set, partition kind, boundary rule, segment assignment rule, remainder, merge or split fact that is unrecorded prints as unknown partitioning, distinct from no-partition, partitioned, disjoint, overlapping, nested, remainder, merged, split and merely unrecorded, and is never shown as unpartitioned, partitioned or disjoint; absence of a partitioned subject, a partition set, a boundary rule, a segment assignment rule or a remainder segment is stated in words, never left blank; a surface with no partition at all prints its no-partition row explicitly rather than omitting the surface or folding it into unpartitioned"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording exactly as rowed, or print the recomputation point, so a reload neither declares a partition by an unrowed boundary rule nor assigns a segment without its rowed partition set contrary to rows"
const JOINT := "joint partitioning interim: joint changes compose row-by-row per surface, form and transition, and partitioned subjects where they diverge each carry their own row; a remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, and overlapping or nesting occurs only where rowed, at its rowed boundary and with its rowed remainder outcome"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a partition"
const COMPUTER := "decision and audit record interim: the panel owner decides partitioning state at partition, assign, remainder, merge and split commit, before any act it gates; the surviving record names the partitioned subject, partition set and boundary rule and can be audited from the record alone"
const HAZARDS := {
	"option_two_segments_disjoint_remainder_dropped": "repaired",
	"partition_unrowed_boundary_segment_without_set": "repaired",
	"overlapping_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unpartitioned",
	"partitioned",
	"disjoint",
	"overlapping",
	"nested",
	"remainder",
	"merged",
	"split",
	"no_partition",]


static func partitioning_row(surface: String,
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
	if step == "partition":
		behaviour += "; transition partition interim: partitioning happens only on the rowed partitioning rule, never by arrival accident or an unrowed tiebreak, a partition declared by an unrowed boundary rule is rejected, and overlapping invented contrary to rows is rejected"
	elif step == "assign":
		behaviour += "; transition assign interim: segment assignment places each element before it counts toward a segment, a segment assigned without its rowed partition set is rejected, and 1 option shown in 2 sidebar segments where the rowed kind was disjoint, so selecting either copy drives a different row, is rejected"
	elif step == "remainder":
		behaviour += "; transition remainder interim: the remainder segment is held, returned, merged back, released or left unpartitioned exactly as rowed, options past the last full page dropped as a remainder, so the final partial page reads as unpartitioned instead of a remainder segment, is rejected, and remainder presented as unpartitioned is rejected"
	elif step == "merge":
		behaviour += "; transition merge interim: merging happens only past the rowed merge trigger, stating what is kept and what is discarded, merged presented as split is rejected, and no-partition collapsed into unpartitioned is rejected"
	else:
		behaviour += "; transition split interim: splitting happens only past the rowed split trigger, stating whether the segment is held, returned, merged back, released or left unpartitioned, and save/load neither declares a partition by an unrowed boundary rule nor assigns a segment without its rowed partition set contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_partitioning": str(s["partitioning"]),
		"standing": standing,
		"partitioned_subject": str(s["subject"]),
		"partition_set": str(s["set"]),
		"partition_kind": str(s["kind"]),
		"boundary_rule": str(s["boundary"]),
		"segment_assignment_rule": str(s["assignment"]),
		"remainder_segment_handling": str(s["remainder"]),
		"merge_rule": str(s["merge"]),
		"split_trigger": str(s["split"]),
		"partition_recording": str(s["recording"]),
		"partitioning_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_partition": UNKNOWN,
		"joint_partitioning": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"partitioning_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed partitioning shows no invented partitioned subject, partition set, boundary rule, segment assignment rule or remainder segment, where a row grants no surface no surface prints and that absence is stated in words",
		"template_cited": "70.67",
		"host_cited": "16.51",
		"parallel_registers_cited": "140.52 and 444.49 by label only",
		"neighbours_cited": "aggregation 71 and allocation 70, boundary 45 and topology 51, granularity 63 and capacity 56, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition menu panels, list pages, sidebar segments, status panels and option groups, partition sets where rowed, assignment on the rowed rule, a remainder where rowed, merge and split past rowed triggers, and save, load and transfer where rowed, asserting partitioned subject, partition set, partition kind (disjoint/overlapping/nested/flat/none), boundary rule, segment assignment rule, remainder segment handling, merge rule, split trigger and partition recording interim",
			"negative_assertions": [
				"1 option is shown in 2 sidebar segments where the rowed kind was disjoint, so selecting either copy drives a different row, or options past the last full page are dropped as a remainder, so the final partial page reads as unpartitioned instead of a remainder segment",
				"a partition is declared by an unrowed boundary rule or a segment is assigned without its rowed partition set",
				"overlapping is invented contrary to rows",
				"remainder prints as unpartitioned, merged prints as split, or no-partition prints as unpartitioned",
				"unpartitioned collapses with partitioned, partitioned with disjoint, disjoint with overlapping, overlapping with nested, nested with remainder, remainder with merged, merged with split, split with no-partition, or remainder with unpartitioned",
				"unknown partitioning prints as unpartitioned, partitioned or disjoint, or invented classic partitioning behaviour is printed",
				"save/load declares a partition by an unrowed boundary rule or assigns a segment without its rowed partition set contrary to rows",
				"rival vocabulary against 70.67, host 16.51 restated, a row lacks 70.67 fields, or an interim partitioning rule is presented as classic",
				"a remainder segment is held, returned, merged back, released or left unpartitioned contrary to rows, or partition set, boundary rule, segment assignment rule or remainder segment handling is shown or hidden contrary to rows",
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
				var standing := str(partitioning_row(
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
		"set_rows": int(by_prefix.get("set", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"boundary_rows": int(by_prefix.get("boundary", 0)),
		"assignment_rows": int(by_prefix.get("assignment", 0)),
		"remainder_rows": int(by_prefix.get("remainder", 0)),
		"merge_rows": int(by_prefix.get("merge", 0)),
		"split_rows": int(by_prefix.get("split", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 5 or int(c["rows"]) != 225 \
			or int(c["subject_rows"]) != 25 \
			or int(c["set_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["boundary_rows"]) != 25 \
			or int(c["assignment_rows"]) != 25 \
			or int(c["remainder_rows"]) != 25 \
			or int(c["merge_rows"]) != 25 \
			or int(c["split_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := partitioning_row(surface, form, step)
				if  \
						str(r["panel_partitioning"]).is_empty() or str(r["partitioning_form"]).is_empty() \
					or not str(r["partitioned_subject"]).contains("partitioned") \
					or not str(r["partition_set"]).contains("partition set") \
					or not str(r["partition_kind"]).contains("kind") \
					or not str(r["boundary_rule"]).contains("boundary rule") \
					or not str(r["segment_assignment_rule"]).contains("segment assignment rule") \
					or not str(r["remainder_segment_handling"]).contains("remainder") \
					or not str(r["merge_rule"]).contains("merge rule") \
					or not str(r["split_trigger"]).contains("split trigger") \
					or not str(r["partition_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_partition"]).contains("never shown as unpartitioned") or not str(r["joint_partitioning"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["partitioning_surface"]).contains("no invented partitioned subject, partition set, boundary rule, segment assignment rule or remainder segment") or str(r["template_cited"]) != "70.67" \
						or str(r["host_cited"]) != "16.51" or str(r["parallel_registers_cited"]) != "140.52 and 444.49 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var sidebar := partitioning_row("sidebar_segments", "segment_assignment_rule", "assign")
	if not str(sidebar["behaviour"]).contains("1 option shown in 2 sidebar segments where the rowed kind was disjoint, so selecting either copy drives a different row, is rejected"):
		errs.append("sidebar option")
	var remainder := partitioning_row("list_pages", "remainder_segment_handling", "remainder")
	if not str(remainder["behaviour"]).contains("options past the last full page dropped as a remainder, so the final partial page reads as unpartitioned instead of a remainder segment, is rejected"):
		errs.append("remainder dropped")
	var unrowed := partitioning_row("menu_panels", "boundary_rule", "partition")
	if not str(unrowed["boundary_rule"]).contains("a partition declared by an unrowed boundary rule is rejected"):
		errs.append("unrowed boundary")
	var noset := partitioning_row("status_panels", "partition_set", "assign")
	if not str(noset["partition_set"]).contains("a segment assigned without its rowed partition set is rejected"):
		errs.append("partition set")
	var overlap := partitioning_row("option_groups", "partition_kind", "partition")
	if not str(overlap["behaviour"]).contains("overlapping invented contrary to rows is rejected"):
		errs.append("overlapping invented")
	var boundary := partitioning_row("option_groups", "partitioned_subject", "split")
	if not str(boundary["behaviour"]).contains("neither declares a partition by an unrowed boundary rule nor assigns a segment without its rowed partition set contrary to rows"):
		errs.append("boundary")
	if str(partitioning_row("nope", "partitioned_subject", "partition")["standing"]) != "rejected_unknown_surface" \
			or str(partitioning_row("menu_panels", "nope", "partition")["standing"]) != "rejected_unknown_form" \
			or str(partitioning_row("menu_panels", "partitioned_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

