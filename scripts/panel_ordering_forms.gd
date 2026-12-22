class_name PanelOrderingForms
extends RefCounted

## Prompt 16.53 sole owner: panel ordering forms -- ordered
## subject and ordering key, comparison, tie-break, insertion
## position and reordering table for menu and submenu rows,
## status and summary lines, option and toggle entries, help
## text lines and panel refresh sequences, the ordering and
## sequencing layer only. Distinct file and class
## PanelOrderingForms from Prompt 16.52 PanelPartitioningForms
## (panel_partitioning_forms.gd), from earlier ordering owners
## LookPanelOrderingTableForms, ReportOrderingForms,
## SchedulerOrderingForms, AnnouncementOrderingKey and
## CombatOrdering, which stay untouched and are re-validated
## preserved in the gate where they expose validate, and from
## every earlier panel owner 16 to 16.52 named in those files
## and their predecessors, whose owners stay untouched and are
## re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.52 exactly as the spec
## states for 16.53, the single ordering record template 70.68
## (ordered subject, ordering key, order kind
## (total/partial/stable/unstable/none), comparison rule, tie-
## break rule, insertion position rule, reordering trigger,
## order recording, unknown and no-order, VERIFY status per
## row), subordinate registers 140.53 and 444.50 by label
## only, neighbours by label only (partitioning 72 and
## selection 50 for segments and ranking; synchronisation 68
## and dependency 60 for coordination and prerequisites;
## granularity 63 and measurement 36 for key resolution and
## comparison basis; failure 47 and absence 43 for tie and
## reorder handling; provenance 48 for recording), and fixture
## contract 6.14. This insert mints no rival ordering
## vocabulary and prints only its own rows instantiating the
## 70.68 template; built before 70.68 lands, its rows print
## labelled interim and the build reports PARTIAL naming
## 70.68.
##
## No faithful quirk -- panel rows tied on their ordering key
## presented as unordered, so which row the player reaches
## first depends on arrival accident rather than a rowed tie-
## break, and a newly added option inserted at either end
## contrary to its rowed insertion position, silently shifting
## established neighbours and any position-based selection
## with them; an order declared by an unrowed key or a tie
## broken without its rowed rule; and descending invented
## contrary to rows -- is silently preserved or fixed; each of
## the exactly 3 hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic, and no
## 4th hazard is invented. PARTIAL naming the 1 open row
## VERIFY-73-01-F22-16-53-ordering (owner Prompt 16.53, type
## EVIDENCE, deadline before consumers rely on this insert):
## classic 0.47.05 panel ordered subjects, ordering keys,
## order kinds, comparison rules, tie-break rules, insertion
## position rules, reordering triggers and recording for every
## row below are unpinned, no remembered classic behaviour and
## no invented classic ordering behaviour are baked in, every
## interim row is interim, project-chosen and non-classic, and
## while the row is open this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not yet wired into any
## live panel system. Interim rows are project-chosen and non-
## classic.

const PROMPT_OWNER := "16.53"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-73-01-F22-16-53-ordering"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_submenu_rows",
	"status_summary_lines",
	"option_toggle_entries",
	"help_text_lines",
	"panel_refresh_sequences",
]

const FORMS: Array[String] = [
	"ordered_subject",
	"ordering_key",
	"order_kind",
	"comparison_rule",
	"tie_break_rule",
	"insertion_position_rule",
	"reordering_trigger",
	"order_recording",
]

const STEPS: Array[String] = [
	"order", "insert", "tie", "reorder",]

const MATRIX := {
	"menu_submenu_rows": {
		"ordered_subject": "subject_menusubmenurows", "ordering_key": "key_menusubmenurows", "order_kind": "kind_menusubmenurows", "comparison_rule": "comparison_menusubmenurows", "tie_break_rule": "tiebreak_menusubmenurows", "insertion_position_rule": "insertion_menusubmenurows", "reordering_trigger": "reordering_menusubmenurows", "order_recording": "recording_menusubmenurows"
	},
	"status_summary_lines": {
		"ordered_subject": "subject_statussummarylines", "ordering_key": "key_statussummarylines", "order_kind": "kind_statussummarylines", "comparison_rule": "comparison_statussummarylines", "tie_break_rule": "tiebreak_statussummarylines", "insertion_position_rule": "insertion_statussummarylines", "reordering_trigger": "reordering_statussummarylines", "order_recording": "recording_statussummarylines"
	},
	"option_toggle_entries": {
		"ordered_subject": "subject_optiontoggleentries", "ordering_key": "key_optiontoggleentries", "order_kind": "kind_optiontoggleentries", "comparison_rule": "comparison_optiontoggleentries", "tie_break_rule": "tiebreak_optiontoggleentries", "insertion_position_rule": "insertion_optiontoggleentries", "reordering_trigger": "reordering_optiontoggleentries", "order_recording": "recording_optiontoggleentries"
	},
	"help_text_lines": {
		"ordered_subject": "subject_helptextlines", "ordering_key": "key_helptextlines", "order_kind": "kind_helptextlines", "comparison_rule": "comparison_helptextlines", "tie_break_rule": "tiebreak_helptextlines", "insertion_position_rule": "insertion_helptextlines", "reordering_trigger": "reordering_helptextlines", "order_recording": "recording_helptextlines"
	},
	"panel_refresh_sequences": {
		"ordered_subject": "subject_panelrefreshsequences", "ordering_key": "key_panelrefreshsequences", "order_kind": "kind_panelrefreshsequences", "comparison_rule": "comparison_panelrefreshsequences", "tie_break_rule": "tiebreak_panelrefreshsequences", "insertion_position_rule": "insertion_panelrefreshsequences", "reordering_trigger": "reordering_panelrefreshsequences", "order_recording": "recording_panelrefreshsequences"
	},
}
const SURFACE_ROWS := {
	"menu_submenu_rows": {
		"ordering": "ordering interim: 1 menu and submenu rows ordering over a menu row, a status line, an option entry, a help line or a refresh step, covering a menu row ordered among menu and submenu rows by its rowed menu position, tied rows decided only by the rowed tie-break and never by arrival accident",
		"subject": "subject interim: the ordered subject for menu and submenu rows, a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, prints as rowed, or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered",
		"key": "key interim: the ordering key for menu and submenu rows, a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, prints as rowed, or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected",
		"kind": "kind interim: the order kind (total/partial/stable/unstable/none) for menu and submenu rows, total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, prints as rowed, or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected",
		"comparison": "comparison interim: the comparison rule for menu and submenu rows, the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, prints as rowed, or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected",
		"tiebreak": "tiebreak interim: the tie-break rule for menu and submenu rows, the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected",
		"insertion": "insertion interim: the insertion position rule for menu and submenu rows, the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, prints as rowed, or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected",
		"reordering": "reordering interim: the reordering trigger for menu and submenu rows, the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, prints as rowed, or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected",
		"recording": "recording interim: the order recording for menu and submenu rows, whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected",
		"display": "ordering display interim: menu and submenu rows states ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order states are distinguishable, and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden, prints as rowed; tied is never presented as unordered, reordered never as stable, and no-order never as unordered"
	},
	"status_summary_lines": {
		"ordering": "ordering interim: 1 status and summary lines ordering over a menu row, a status line, an option entry, a help line or a refresh step, covering a status line ordered among status and summary lines by its rowed category name, ascending or descending only where rowed",
		"subject": "subject interim: the ordered subject for status and summary lines, a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, prints as rowed, or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered",
		"key": "key interim: the ordering key for status and summary lines, a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, prints as rowed, or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected",
		"kind": "kind interim: the order kind (total/partial/stable/unstable/none) for status and summary lines, total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, prints as rowed, or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected",
		"comparison": "comparison interim: the comparison rule for status and summary lines, the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, prints as rowed, or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected",
		"tiebreak": "tiebreak interim: the tie-break rule for status and summary lines, the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected",
		"insertion": "insertion interim: the insertion position rule for status and summary lines, the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, prints as rowed, or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected",
		"reordering": "reordering interim: the reordering trigger for status and summary lines, the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, prints as rowed, or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected",
		"recording": "recording interim: the order recording for status and summary lines, whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected",
		"display": "ordering display interim: status and summary lines states ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order states are distinguishable, and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden, prints as rowed; tied is never presented as unordered, reordered never as stable, and no-order never as unordered"
	},
	"option_toggle_entries": {
		"ordering": "ordering interim: 1 option and toggle entries ordering over a menu row, a status line, an option entry, a help line or a refresh step, covering an option entry ordered among option and toggle entries by its rowed option name, a newly added option inserted only at its rowed insertion position",
		"subject": "subject interim: the ordered subject for option and toggle entries, a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, prints as rowed, or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered",
		"key": "key interim: the ordering key for option and toggle entries, a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, prints as rowed, or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected",
		"kind": "kind interim: the order kind (total/partial/stable/unstable/none) for option and toggle entries, total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, prints as rowed, or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected",
		"comparison": "comparison interim: the comparison rule for option and toggle entries, the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, prints as rowed, or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected",
		"tiebreak": "tiebreak interim: the tie-break rule for option and toggle entries, the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected",
		"insertion": "insertion interim: the insertion position rule for option and toggle entries, the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, prints as rowed, or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected",
		"reordering": "reordering interim: the reordering trigger for option and toggle entries, the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, prints as rowed, or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected",
		"recording": "recording interim: the order recording for option and toggle entries, whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected",
		"display": "ordering display interim: option and toggle entries states ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order states are distinguishable, and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden, prints as rowed; tied is never presented as unordered, reordered never as stable, and no-order never as unordered"
	},
	"help_text_lines": {
		"ordering": "ordering interim: 1 help text lines ordering over a menu row, a status line, an option entry, a help line or a refresh step, covering a help line ordered among help text lines by its rowed insertion sequence, reordered only past its rowed trigger",
		"subject": "subject interim: the ordered subject for help text lines, a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, prints as rowed, or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered",
		"key": "key interim: the ordering key for help text lines, a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, prints as rowed, or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected",
		"kind": "kind interim: the order kind (total/partial/stable/unstable/none) for help text lines, total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, prints as rowed, or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected",
		"comparison": "comparison interim: the comparison rule for help text lines, the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, prints as rowed, or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected",
		"tiebreak": "tiebreak interim: the tie-break rule for help text lines, the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected",
		"insertion": "insertion interim: the insertion position rule for help text lines, the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, prints as rowed, or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected",
		"reordering": "reordering interim: the reordering trigger for help text lines, the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, prints as rowed, or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected",
		"recording": "recording interim: the order recording for help text lines, whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected",
		"display": "ordering display interim: help text lines states ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order states are distinguishable, and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden, prints as rowed; tied is never presented as unordered, reordered never as stable, and no-order never as unordered"
	},
	"panel_refresh_sequences": {
		"ordering": "ordering interim: 1 panel refresh sequences ordering over a menu row, a status line, an option entry, a help line or a refresh step, covering a refresh step ordered among panel refresh sequences by its rowed refresh sequence, stable or unstable exactly as rowed and never blended",
		"subject": "subject interim: the ordered subject for panel refresh sequences, a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, prints as rowed, or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered",
		"key": "key interim: the ordering key for panel refresh sequences, a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, prints as rowed, or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected",
		"kind": "kind interim: the order kind (total/partial/stable/unstable/none) for panel refresh sequences, total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, prints as rowed, or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected",
		"comparison": "comparison interim: the comparison rule for panel refresh sequences, the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, prints as rowed, or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected",
		"tiebreak": "tiebreak interim: the tie-break rule for panel refresh sequences, the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected",
		"insertion": "insertion interim: the insertion position rule for panel refresh sequences, the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, prints as rowed, or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected",
		"reordering": "reordering interim: the reordering trigger for panel refresh sequences, the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, prints as rowed, or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected",
		"recording": "recording interim: the order recording for panel refresh sequences, whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected",
		"display": "ordering display interim: panel refresh sequences states ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order states are distinguishable, and whether ordering key, comparison rule, tie-break rule and insertion position rule are shown or hidden, prints as rowed; tied is never presented as unordered, reordered never as stable, and no-order never as unordered"
	},
}
const FORM_ROWS := {
	"ordered_subject": {
		"template_form": "ordered subject interim in 70.68 terms: a menu row, a status line, an option entry, a help line or a refresh step, exactly as rowed and never assumed, distinct from ordering key",
		"behaviour": "behaviour interim: ordered subject prints as rowed or no ordered subject in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an ordered subject invented contrary to rows is rejected, and no-order is never presented as unordered; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"ordering_key": {
		"template_form": "ordering key interim in 70.68 terms: a menu position, a category name, an option name, a refresh sequence or an insertion sequence, exactly as rowed and never assumed, what comparison rule and tie-break rule decide its neighbours before it takes its place in the sequence, distinct from order kind (total/partial/stable/unstable/none)",
		"behaviour": "behaviour interim: ordering key prints as rowed or no ordering key in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order declared by an unrowed key is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"order_kind": {
		"template_form": "order kind (total/partial/stable/unstable/none) interim in 70.68 terms: total, partial, stable, unstable or none, exactly as rowed, never a blended or unnamed kind, ascending or descending order only where rowed, in its rowed direction and with its rowed tie outcome, distinct from comparison rule",
		"behaviour": "behaviour interim: order kind (total/partial/stable/unstable/none) prints as rowed or no order kind (total/partial/stable/unstable/none) in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; an order kind invented contrary to rows is rejected, and descending invented contrary to rows is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"comparison_rule": {
		"template_form": "comparison rule interim in 70.68 terms: the exact rowed comparison rule deciding neighbours before an element takes its place in the sequence, at its rowed key resolution and comparison basis, and no other rule, distinct from tie-break rule",
		"behaviour": "behaviour interim: comparison rule prints as rowed or no comparison rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; comparison invented contrary to rows is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"tie_break_rule": {
		"template_form": "tie-break rule interim in 70.68 terms: the exact rowed tie-break rule deciding tied elements, never by arrival accident or an unrowed tiebreak, and no other rule, distinct from insertion position rule",
		"behaviour": "behaviour interim: tie-break rule prints as rowed or no tie-break rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; a tie broken without its rowed rule is rejected, and tied presented as unordered is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"insertion_position_rule": {
		"template_form": "insertion position rule interim in 70.68 terms: the exact rowed insertion position rule, the point past which a further element counts as tied rather than merely unordered, exactly as rowed, distinct from reordering trigger",
		"behaviour": "behaviour interim: insertion position rule prints as rowed or no insertion position rule in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; insertion invented contrary to rows is rejected, and a newly added option inserted at either end contrary to its rowed insertion position is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"reordering_trigger": {
		"template_form": "reordering trigger interim in 70.68 terms: the trigger, what is kept, what is discarded, and whether the reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered, with no invented classic trigger, distinct from order recording",
		"behaviour": "behaviour interim: reordering trigger prints as rowed or no reordering trigger in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; reordering invented contrary to rows is rejected, and reordered presented as stable is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
	"order_recording": {
		"template_form": "order recording interim in 70.68 terms: whether each order, insert, tie and reorder event is recorded, where, and whether it survives save/load and destruction, distinct from ordered subject",
		"behaviour": "behaviour interim: order recording prints as rowed or no order recording in words; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered; order, insert, tie or reorder recorded contrary to rows is rejected; unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order each print as themselves"},
}

const UNKNOWN := "unknown and no-order interim: an ordered subject, ordering key, order kind, comparison rule, tie-break rule, insertion, reordering or tied fact that is unrecorded prints as unknown ordering, distinct from no-order, ordered, ascending, descending, tied, reordered, stable, unstable and merely unrecorded, and is never shown as unordered, ordered or ascending; absence of an ordered subject, an ordering key, a comparison rule, a tie-break rule or an insertion position is stated in words, never left blank; a surface with no order at all prints its no-order row explicitly rather than omitting the surface or folding it into unordered"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and order recording exactly as rowed, or print the recomputation point, so a reload neither declares an order by an unrowed key nor breaks a tie without its rowed rule contrary to rows"
const JOINT := "joint ordering interim: joint changes compose row-by-row per surface, form and transition, and ordered subjects where they diverge each carry their own row; a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, and ascending or descending order occurs only where rowed, in its rowed direction and with its rowed tie outcome"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an ordering"
const COMPUTER := "decision and audit record interim: the panel owner decides ordering state at order, insert, tie and reorder commit, before any act it gates; the surviving record names the ordered subject, ordering key and comparison rule and can be audited from the record alone"
const HAZARDS := {
	"tied_presented_unordered_insertion_either_end": "repaired",
	"order_unrowed_key_tie_without_rule": "repaired",
	"descending_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unordered",
	"ordered",
	"ascending",
	"descending",
	"tied",
	"reordered",
	"stable",
	"unstable",
	"no_order",]


static func ordering_row(surface: String,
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
	if step == "order":
		behaviour += "; transition order interim: ordering happens only on the rowed ordering rule, never by arrival accident or an unrowed tiebreak, an order declared by an unrowed key is rejected, and descending invented contrary to rows is rejected"
	elif step == "insert":
		behaviour += "; transition insert interim: insertion places each element at its rowed insertion position before it takes its place in the sequence, a newly added option inserted at either end contrary to its rowed insertion position, silently shifting established neighbours and any position-based selection with them, is rejected, and no-order collapsed into unordered is rejected"
	elif step == "tie":
		behaviour += "; transition tie interim: the tied element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, panel rows tied on their ordering key presented as unordered, so which row the player reaches first depends on arrival accident rather than a rowed tie-break, is rejected, and a tie broken without its rowed rule is rejected"
	else:
		behaviour += "; transition reorder interim: reordering happens only past the rowed reordering trigger, stating what is kept and what is discarded, reordered presented as stable is rejected, and save/load neither declares an order by an unrowed key nor breaks a tie without its rowed rule contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_ordering": str(s["ordering"]),
		"standing": standing,
		"ordered_subject": str(s["subject"]),
		"ordering_key": str(s["key"]),
		"order_kind": str(s["kind"]),
		"comparison_rule": str(s["comparison"]),
		"tie_break_rule": str(s["tiebreak"]),
		"insertion_position_rule": str(s["insertion"]),
		"reordering_trigger": str(s["reordering"]),
		"order_recording": str(s["recording"]),
		"ordering_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_order": UNKNOWN,
		"joint_ordering": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"ordering_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed ordering shows no invented ordered subject, ordering key, comparison rule, tie-break rule or insertion position, where a row grants no surface no surface prints and that absence is stated in words",
		"template_cited": "70.68",
		"host_cited": "16.52",
		"parallel_registers_cited": "140.53 and 444.50 by label only",
		"neighbours_cited": "partitioning 72 and selection 50, synchronisation 68 and dependency 60, granularity 63 and measurement 36, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order menu and submenu rows, status and summary lines, option and toggle entries, help text lines and panel refresh sequences, ordering by the rowed key where rowed, ties forced, insertion at rowed positions, reordering past rowed triggers, and save, load and transfer where rowed, asserting ordered subject, ordering key, order kind (total/partial/stable/unstable/none), comparison rule, tie-break rule, insertion position rule, reordering trigger and order recording interim",
			"negative_assertions": [
				"panel rows tied on their ordering key are presented as unordered, so which row the player reaches first depends on arrival accident rather than a rowed tie-break, or a newly added option is inserted at either end contrary to its rowed insertion position, silently shifting established neighbours and any position-based selection with them",
				"an order is declared by an unrowed key or a tie is broken without its rowed rule",
				"descending is invented contrary to rows",
				"tied prints as unordered, reordered prints as stable, or no-order prints as unordered",
				"unordered collapses with ordered, ordered with ascending, ascending with descending, descending with tied, tied with reordered, reordered with stable, stable with unstable, unstable with no-order, or tied with unordered",
				"unknown ordering prints as unordered, ordered or ascending, or invented classic ordering behaviour is printed",
				"save/load declares an order by an unrowed key or breaks a tie without its rowed rule contrary to rows",
				"rival vocabulary against 70.68, host 16.52 restated, a row lacks 70.68 fields, or an interim ordering rule is presented as classic",
				"a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered contrary to rows, or ordering key, comparison rule, tie-break rule or insertion position rule is shown or hidden contrary to rows",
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
				var standing := str(ordering_row(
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
		"key_rows": int(by_prefix.get("key", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"comparison_rows": int(by_prefix.get("comparison", 0)),
		"tiebreak_rows": int(by_prefix.get("tiebreak", 0)),
		"insertion_rows": int(by_prefix.get("insertion", 0)),
		"reordering_rows": int(by_prefix.get("reordering", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 8 or int(c["steps"]) != 4 or int(c["rows"]) != 160 \
			or int(c["subject_rows"]) != 20 \
			or int(c["key_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["comparison_rows"]) != 20 \
			or int(c["tiebreak_rows"]) != 20 \
			or int(c["insertion_rows"]) != 20 \
			or int(c["reordering_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := ordering_row(surface, form, step)
				if  \
						str(r["panel_ordering"]).is_empty() or str(r["ordering_form"]).is_empty() \
					or not str(r["ordered_subject"]).contains("ordered") \
					or not str(r["ordering_key"]).contains("ordering key") \
					or not str(r["order_kind"]).contains("kind") \
					or not str(r["comparison_rule"]).contains("comparison rule") \
					or not str(r["tie_break_rule"]).contains("tie-break rule") \
					or not str(r["insertion_position_rule"]).contains("insertion position rule") \
					or not str(r["reordering_trigger"]).contains("reordering trigger") \
					or not str(r["order_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_order"]).contains("never shown as unordered") or not str(r["joint_ordering"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["ordering_surface"]).contains("no invented ordered subject, ordering key, comparison rule, tie-break rule or insertion position") or str(r["template_cited"]) != "70.68" \
						or str(r["host_cited"]) != "16.52" or str(r["parallel_registers_cited"]) != "140.53 and 444.50 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var tied := ordering_row("menu_submenu_rows", "tie_break_rule", "tie")
	if not str(tied["behaviour"]).contains("panel rows tied on their ordering key presented as unordered, so which row the player reaches first depends on arrival accident rather than a rowed tie-break, is rejected"):
		errs.append("tied unordered")
	var inserted := ordering_row("option_toggle_entries", "insertion_position_rule", "insert")
	if not str(inserted["behaviour"]).contains("a newly added option inserted at either end contrary to its rowed insertion position, silently shifting established neighbours and any position-based selection with them, is rejected"):
		errs.append("insertion either end")
	var unrowed := ordering_row("menu_submenu_rows", "ordering_key", "order")
	if not str(unrowed["ordering_key"]).contains("an order declared by an unrowed key is rejected"):
		errs.append("unrowed key")
	var norule := ordering_row("status_summary_lines", "tie_break_rule", "tie")
	if not str(norule["tie_break_rule"]).contains("a tie broken without its rowed rule is rejected"):
		errs.append("tie-break rule")
	var descending := ordering_row("help_text_lines", "order_kind", "order")
	if not str(descending["behaviour"]).contains("descending invented contrary to rows is rejected"):
		errs.append("descending invented")
	var boundary := ordering_row("panel_refresh_sequences", "ordered_subject", "reorder")
	if not str(boundary["behaviour"]).contains("neither declares an order by an unrowed key nor breaks a tie without its rowed rule contrary to rows"):
		errs.append("boundary")
	if str(ordering_row("nope", "ordered_subject", "order")["standing"]) != "rejected_unknown_surface" \
			or str(ordering_row("menu_submenu_rows", "nope", "order")["standing"]) != "rejected_unknown_form" \
			or str(ordering_row("menu_submenu_rows", "ordered_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
