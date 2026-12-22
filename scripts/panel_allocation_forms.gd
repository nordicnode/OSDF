class_name PanelAllocationForms
extends RefCounted

## Prompt 16.50 sole owner: panel allocation
## forms -- allocated subject and recipient
## pool, share, rule, reallocation, remainder
## and over-allocation table for menu and list
## panel display, panel paging and scrolling,
## selection and highlight assignment, panel
## resize and layout and input focus routing,
## the allocation and distribution layer only.
## Distinct file and class PanelAllocationForms
## from Prompt 16.49 PanelContentionForms
## (panel_contention_forms.gd) and every
## earlier panel owner 16 to 16.48 named in
## those files and their predecessors, whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier panel
## allocation-form owner existed.
##
## Cited never restated: host Prompt 16.49
## exactly as the spec states for 16.50, the
## single allocation record template 70.65
## (allocated subject, recipient pool,
## allocation kind
## (exclusive/shared/rotating/proportional/none),
## share or quota, allocation rule,
## reallocation trigger, unallocated remainder
## handling, over-allocation handling,
## allocation recording, unknown and
## no-allocation, VERIFY status per row),
## subordinate registers 140.50 and 444.47 by
## label only, neighbours by label only
## (contention 69 and dependency 60 for rival
## claims and blocking; selection 50 and
## capacity 56 for share and quota; custody 61
## and obligation 53 for holding and duty;
## failure 47 and absence 43 for remainder and
## over-allocation handling; provenance 48 for
## recording), and fixture contract 6.14. This
## insert mints no rival allocation vocabulary
## and prints only its own rows instantiating
## the 70.65 template; built before 70.65
## lands, its rows print labelled interim and
## the build reports PARTIAL naming 70.65.
##
## No faithful quirk -- the whole screen layout
## allocated to one panel while a second panel
## remainder is clipped without a row, and
## focus shares over-allocated to two panels
## with the conflict shown as shared; a
## recipient declared by an unrowed allocation
## rule or a share counted without its rowed
## quota; and rotation invented contrary to
## rows -- is silently preserved or fixed; each
## of the exactly 3 hazards is ruled repaired
## interim below, labelled interim,
## project-chosen and non-classic, and no 4th
## hazard is invented. PARTIAL naming the 1
## open row VERIFY-70-01-F22-16-50-allocation
## (owner Prompt 16.50, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 panel allocated subjects,
## recipient pools, allocation kinds, shares,
## allocation rules, reallocation triggers,
## remainder and over-allocation handling and
## recording for every row below are unpinned,
## no remembered classic behaviour and no
## invented classic allocation behaviour are
## baked in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system. Interim rows are project-
## chosen and non-classic.

const PROMPT_OWNER := "16.50"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-70-01-F22-16-50-allocation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_list_panel_display",
	"panel_paging_scrolling",
	"selection_highlight_assignment",
	"panel_resize_layout",
	"input_focus_routing",
]

const FORMS: Array[String] = [
	"allocated_subject",
	"recipient_pool",
	"allocation_kind",
	"share_quota",
	"allocation_rule",
	"reallocation_trigger",
	"remainder_handling",
	"over_allocation_handling",
	"allocation_recording",
]

const STEPS: Array[String] = [
	"allocate", "share", "rotate", "reallocate", "withdraw",]

const MATRIX := {
	"menu_list_panel_display": {
		"allocated_subject": "subject_menulistpaneldisplay", "recipient_pool": "pool_menulistpaneldisplay", "allocation_kind": "kind_menulistpaneldisplay", "share_quota": "share_menulistpaneldisplay", "allocation_rule": "rule_menulistpaneldisplay", "reallocation_trigger": "trigger_menulistpaneldisplay", "remainder_handling": "remainder_menulistpaneldisplay", "over_allocation_handling": "over_menulistpaneldisplay", "allocation_recording": "recording_menulistpaneldisplay"
	},
	"panel_paging_scrolling": {
		"allocated_subject": "subject_panelpagingscrolling", "recipient_pool": "pool_panelpagingscrolling", "allocation_kind": "kind_panelpagingscrolling", "share_quota": "share_panelpagingscrolling", "allocation_rule": "rule_panelpagingscrolling", "reallocation_trigger": "trigger_panelpagingscrolling", "remainder_handling": "remainder_panelpagingscrolling", "over_allocation_handling": "over_panelpagingscrolling", "allocation_recording": "recording_panelpagingscrolling"
	},
	"selection_highlight_assignment": {
		"allocated_subject": "subject_selectionhighlightassignment", "recipient_pool": "pool_selectionhighlightassignment", "allocation_kind": "kind_selectionhighlightassignment", "share_quota": "share_selectionhighlightassignment", "allocation_rule": "rule_selectionhighlightassignment", "reallocation_trigger": "trigger_selectionhighlightassignment", "remainder_handling": "remainder_selectionhighlightassignment", "over_allocation_handling": "over_selectionhighlightassignment", "allocation_recording": "recording_selectionhighlightassignment"
	},
	"panel_resize_layout": {
		"allocated_subject": "subject_panelresizelayout", "recipient_pool": "pool_panelresizelayout", "allocation_kind": "kind_panelresizelayout", "share_quota": "share_panelresizelayout", "allocation_rule": "rule_panelresizelayout", "reallocation_trigger": "trigger_panelresizelayout", "remainder_handling": "remainder_panelresizelayout", "over_allocation_handling": "over_panelresizelayout", "allocation_recording": "recording_panelresizelayout"
	},
	"input_focus_routing": {
		"allocated_subject": "subject_inputfocusrouting", "recipient_pool": "pool_inputfocusrouting", "allocation_kind": "kind_inputfocusrouting", "share_quota": "share_inputfocusrouting", "allocation_rule": "rule_inputfocusrouting", "reallocation_trigger": "trigger_inputfocusrouting", "remainder_handling": "remainder_inputfocusrouting", "over_allocation_handling": "over_inputfocusrouting", "allocation_recording": "recording_inputfocusrouting"
	},
}
const SURFACE_ROWS := {
	"menu_list_panel_display": {
		"allocation": "allocation interim: 1 menu and list panel display allocation over a panel region, a list row, a page slot, a focus share, or a layout budget, covering a panel region allocated to a menu, a list row to a list, and a page slot shared exactly as rowed, never handed wholly to the first recipient",
		"subject": "subject interim: the allocated subject for menu and list panel display, a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, prints as rowed, or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated",
		"pool": "pool interim: the recipient pool for menu and list panel display, a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, prints as rowed, or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"kind": "kind interim: the allocation kind (exclusive/shared/rotating/proportional/none) for menu and list panel display, exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared",
		"share": "share interim: the share or quota for menu and list panel display, what share or quota each recipient carries before it counts as a recipient, exactly as rowed, prints as rowed, or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected",
		"rule": "rule interim: the allocation rule for menu and list panel display, the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"trigger": "trigger interim: the reallocation trigger for menu and list panel display, the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, prints as rowed, or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed",
		"remainder": "remainder interim: the unallocated remainder handling for menu and list panel display, whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, prints as rowed, or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected",
		"over": "over interim: the over-allocation handling for menu and list panel display, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, prints as rowed, or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected",
		"recording": "recording interim: the allocation recording for menu and list panel display, whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected",
		"display": "allocation display interim: menu and list panel display states allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation states are distinguishable, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden, prints as rowed; remainder is never presented as unallocated, over-allocated never as shared, and no-allocation never as unallocated"
	},
	"panel_paging_scrolling": {
		"allocation": "allocation interim: 1 panel paging and scrolling allocation over a panel region, a list row, a page slot, a focus share, or a layout budget, covering a page slot allocated to a list, rotated only where rowed at its rowed period, with the unallocated remainder held, pooled, discarded, carried forward or left stranded exactly as rowed",
		"subject": "subject interim: the allocated subject for panel paging and scrolling, a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, prints as rowed, or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated",
		"pool": "pool interim: the recipient pool for panel paging and scrolling, a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, prints as rowed, or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"kind": "kind interim: the allocation kind (exclusive/shared/rotating/proportional/none) for panel paging and scrolling, exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared",
		"share": "share interim: the share or quota for panel paging and scrolling, what share or quota each recipient carries before it counts as a recipient, exactly as rowed, prints as rowed, or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected",
		"rule": "rule interim: the allocation rule for panel paging and scrolling, the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"trigger": "trigger interim: the reallocation trigger for panel paging and scrolling, the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, prints as rowed, or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed",
		"remainder": "remainder interim: the unallocated remainder handling for panel paging and scrolling, whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, prints as rowed, or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected",
		"over": "over interim: the over-allocation handling for panel paging and scrolling, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, prints as rowed, or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected",
		"recording": "recording interim: the allocation recording for panel paging and scrolling, whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected",
		"display": "allocation display interim: panel paging and scrolling states allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation states are distinguishable, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden, prints as rowed; remainder is never presented as unallocated, over-allocated never as shared, and no-allocation never as unallocated"
	},
	"selection_highlight_assignment": {
		"allocation": "allocation interim: 1 selection and highlight assignment allocation over a panel region, a list row, a page slot, a focus share, or a layout budget, covering a list row allocated to a selection cursor, reallocated only on the rowed trigger, the old quota released before the new one counts exactly as rowed",
		"subject": "subject interim: the allocated subject for selection and highlight assignment, a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, prints as rowed, or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated",
		"pool": "pool interim: the recipient pool for selection and highlight assignment, a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, prints as rowed, or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"kind": "kind interim: the allocation kind (exclusive/shared/rotating/proportional/none) for selection and highlight assignment, exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared",
		"share": "share interim: the share or quota for selection and highlight assignment, what share or quota each recipient carries before it counts as a recipient, exactly as rowed, prints as rowed, or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected",
		"rule": "rule interim: the allocation rule for selection and highlight assignment, the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"trigger": "trigger interim: the reallocation trigger for selection and highlight assignment, the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, prints as rowed, or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed",
		"remainder": "remainder interim: the unallocated remainder handling for selection and highlight assignment, whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, prints as rowed, or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected",
		"over": "over interim: the over-allocation handling for selection and highlight assignment, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, prints as rowed, or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected",
		"recording": "recording interim: the allocation recording for selection and highlight assignment, whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected",
		"display": "allocation display interim: selection and highlight assignment states allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation states are distinguishable, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden, prints as rowed; remainder is never presented as unallocated, over-allocated never as shared, and no-allocation never as unallocated"
	},
	"panel_resize_layout": {
		"allocation": "allocation interim: 1 panel resize and layout allocation over a panel region, a list row, a page slot, a focus share, or a layout budget, covering a layout budget allocated across panels, never the whole screen layout to one panel while a second panel remainder is clipped without a row",
		"subject": "subject interim: the allocated subject for panel resize and layout, a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, prints as rowed, or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated",
		"pool": "pool interim: the recipient pool for panel resize and layout, a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, prints as rowed, or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"kind": "kind interim: the allocation kind (exclusive/shared/rotating/proportional/none) for panel resize and layout, exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared",
		"share": "share interim: the share or quota for panel resize and layout, what share or quota each recipient carries before it counts as a recipient, exactly as rowed, prints as rowed, or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected",
		"rule": "rule interim: the allocation rule for panel resize and layout, the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"trigger": "trigger interim: the reallocation trigger for panel resize and layout, the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, prints as rowed, or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed",
		"remainder": "remainder interim: the unallocated remainder handling for panel resize and layout, whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, prints as rowed, or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected",
		"over": "over interim: the over-allocation handling for panel resize and layout, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, prints as rowed, or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected",
		"recording": "recording interim: the allocation recording for panel resize and layout, whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected",
		"display": "allocation display interim: panel resize and layout states allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation states are distinguishable, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden, prints as rowed; remainder is never presented as unallocated, over-allocated never as shared, and no-allocation never as unallocated"
	},
	"input_focus_routing": {
		"allocation": "allocation interim: 1 input focus routing allocation over a panel region, a list row, a page slot, a focus share, or a layout budget, covering a focus share allocated to an input context, never over-allocated to two panels with the conflict shown as shared",
		"subject": "subject interim: the allocated subject for input focus routing, a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, prints as rowed, or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated",
		"pool": "pool interim: the recipient pool for input focus routing, a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, prints as rowed, or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"kind": "kind interim: the allocation kind (exclusive/shared/rotating/proportional/none) for input focus routing, exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared",
		"share": "share interim: the share or quota for input focus routing, what share or quota each recipient carries before it counts as a recipient, exactly as rowed, prints as rowed, or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected",
		"rule": "rule interim: the allocation rule for input focus routing, the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, prints as rowed, or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected",
		"trigger": "trigger interim: the reallocation trigger for input focus routing, the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, prints as rowed, or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed",
		"remainder": "remainder interim: the unallocated remainder handling for input focus routing, whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, prints as rowed, or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected",
		"over": "over interim: the over-allocation handling for input focus routing, whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, prints as rowed, or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected",
		"recording": "recording interim: the allocation recording for input focus routing, whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected",
		"display": "allocation display interim: input focus routing states allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation states are distinguishable, and whether share or quota, allocation rule, reallocation trigger and remainder are shown or hidden, prints as rowed; remainder is never presented as unallocated, over-allocated never as shared, and no-allocation never as unallocated"
	},
}
const FORM_ROWS := {
	"allocated_subject": {
		"template_form": "allocated subject interim in 70.65 terms: a panel region, a list row, a page slot, a focus share, or a layout budget, exactly as rowed and never assumed, distinct from recipient pool",
		"behaviour": "behaviour interim: allocated subject prints as rowed or no allocated subject in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocated subject invented contrary to rows is rejected, and no-allocation is never presented as unallocated; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"recipient_pool": {
		"template_form": "recipient pool interim in 70.65 terms: a menu, a list, a selection cursor, an input context, or the screen pool, exactly as rowed and never assumed, distinct from allocation kind (exclusive/shared/rotating/proportional/none)",
		"behaviour": "behaviour interim: recipient pool prints as rowed or no recipient pool in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"allocation_kind": {
		"template_form": "allocation kind (exclusive/shared/rotating/proportional/none) interim in 70.65 terms: exclusive, shared, rotating, proportional or none, exactly as rowed, never a blended or unnamed kind, distinct from share or quota",
		"behaviour": "behaviour interim: allocation kind (exclusive/shared/rotating/proportional/none) prints as rowed or no allocation kind (exclusive/shared/rotating/proportional/none) in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; an allocation kind invented contrary to rows is rejected, and over-allocated is never collapsed into shared; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"share_quota": {
		"template_form": "share or quota interim in 70.65 terms: what share or quota each recipient carries before it counts as a recipient, exactly as rowed, distinct from allocation rule",
		"behaviour": "behaviour interim: share or quota prints as rowed or no share or quota in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a share counted without its rowed quota is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"allocation_rule": {
		"template_form": "allocation rule interim in 70.65 terms: the exact rowed allocation rule deciding distribution, never arrival accident or an unrowed tiebreak, and no other rule, distinct from reallocation trigger",
		"behaviour": "behaviour interim: allocation rule prints as rowed or no allocation rule in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; a recipient declared by an unrowed allocation rule is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"reallocation_trigger": {
		"template_form": "reallocation trigger interim in 70.65 terms: the rowed trigger, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, distinct from unallocated remainder handling",
		"behaviour": "behaviour interim: reallocation trigger prints as rowed or no reallocation trigger in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; reallocation invented contrary to rows is rejected, and no reallocation occurs where none is rowed; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"remainder_handling": {
		"template_form": "unallocated remainder handling interim in 70.65 terms: whether the unallocated remainder is held, pooled, discarded, carried forward or left stranded, keeping remainder strictly apart from unallocated, exactly as rowed, distinct from over-allocation handling",
		"behaviour": "behaviour interim: unallocated remainder handling prints as rowed or no unallocated remainder handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; remainder presented as unallocated is rejected, and a remainder stranded contrary to rows is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"over_allocation_handling": {
		"template_form": "over-allocation handling interim in 70.65 terms: whether the excess is refused, queued, scaled back, withdrawn or allowed past the bound, keeping over-allocated strictly apart from shared, exactly as rowed, distinct from allocation recording",
		"behaviour": "behaviour interim: over-allocation handling prints as rowed or no over-allocation handling in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; over-allocated presented as shared is rejected, and focus shares over-allocated to two panels with the conflict shown as shared is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
	"allocation_recording": {
		"template_form": "allocation recording interim in 70.65 terms: whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event is recorded, where, and whether it survives save/load and destruction, distinct from allocated subject",
		"behaviour": "behaviour interim: allocation recording prints as rowed or no allocation recording in words; absence of an allocated subject, a recipient pool, a share or quota, an allocation rule or a reallocation trigger is stated in words, never left blank; a surface with no allocation at all prints its no-allocation row explicitly rather than omitting the surface or folding it into unallocated; allocate, share, rotate, reallocate, withdraw, remainder or over-allocation recorded contrary to rows is rejected; unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation each print as themselves"},
}
const UNKNOWN := "unknown and no-allocation interim: an allocated subject, recipient pool, allocation kind, share, allocation rule, reallocation, remainder or over-allocation fact that is unrecorded prints unknown in words, distinct from no-allocation, allocated, remainder, over-allocated, withdrawn and merely unrecorded, and unknown allocation is never shown as unallocated, allocated or shared"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve allocated subject, recipient pool, allocation kind (exclusive/shared/rotating/proportional/none), share or quota, allocation rule, reallocation trigger, unallocated remainder handling and over-allocation handling exactly as rowed, or print the recomputation point, what is discarded or reseeded, so a reload neither declares a recipient by an unrowed allocation rule nor counts a share without its rowed quota contrary to rows"
const JOINT := "joint allocation interim: joint changes compose row-by-row per surface, form and transition, and allocated subjects where they diverge each carry their own row; a remainder is held, pooled, discarded, carried forward or left stranded exactly as rowed, and no ruling for 1 surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an allocated pair"
const COMPUTER := "decision and audit record interim: the panel owner decides allocation state at allocate, share, rotate, reallocate and withdraw commit, before any act it gates; the surviving record names the allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling and over-allocation handling, so the decision can be audited from the record"
const HAZARDS := {
	"whole_screen_one_panel_remainder_clipped_focus_over_allocated_shown_shared": "repaired",
	"recipient_unrowed_allocation_rule_share_without_quota": "repaired",
	"rotation_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unallocated",
	"allocated",
	"shared",
	"rotated",
	"reallocated",
	"remainder",
	"over_allocated",
	"withdrawn",
	"no_allocation",]


static func allocation_row(surface: String,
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
	if step == "allocate":
		behaviour += "; transition allocate interim: subjects allocate only to the rowed recipient pool with the rowed share or quota, a share counted without its rowed quota is rejected, and absence of an allocated subject is stated in words"
	elif step == "share":
		behaviour += "; transition share interim: distribution happens only on the rowed allocation rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is rejected, and no-allocation collapsed into unallocated is rejected"
	elif step == "rotate":
		behaviour += "; transition rotate interim: rotation or proportional division happens only where rowed, at its rowed period or proportion and with its rowed rounding, rotation invented contrary to rows is rejected, and remainder presented as unallocated is rejected"
	elif step == "reallocate":
		behaviour += "; transition reallocate interim: reallocation happens only on the rowed trigger, stating what share moves, from which pool to which, and whether the old quota is released before the new one counts, and the whole screen layout allocated to one panel while a second panel remainder is clipped without a row is rejected"
	else:
		behaviour += "; transition withdraw interim: withdrawal states who withdraws, what is released, and where the released share goes exactly as rowed, focus shares over-allocated to two panels with the conflict shown as shared is rejected, over-allocated presented as shared is rejected, and save/load neither declares a recipient by an unrowed allocation rule nor counts a share without its rowed quota contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_allocation": str(s["allocation"]),
		"standing": standing,
		"allocated_subject": str(s["subject"]),
		"recipient_pool": str(s["pool"]),
		"allocation_kind": str(s["kind"]),
		"share_quota": str(s["share"]),
		"allocation_rule": str(s["rule"]),
		"reallocation_trigger": str(s["trigger"]),
		"remainder_handling": str(s["remainder"]),
		"over_allocation_handling": str(s["over"]),
		"allocation_recording": str(s["recording"]),
		"allocation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_allocation": UNKNOWN,
		"joint_allocation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"allocation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed allocation shows no invented allocated subject, recipient pool, share, allocation rule or rotation, where a row grants no surface no surface prints in words, and no surface presents interim allocation as classic",
		"template_cited": "70.65",
		"host_cited": "16.49",
		"parallel_registers_cited": "140.50 and 444.47 by label only",
		"neighbours_cited": "contention 69 and dependency 60, selection 50 and capacity 56, custody 61 and obligation 53, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation menu and list panel display, panel paging and scrolling, selection and highlight assignment, panel resize and layout and input focus routing cases; stage recipient pools where rowed, allocate on the rowed rule, reallocate 1 share where rowed, over-allocate past its rowed bound, and save, load and transfer where rowed",
			"negative_assertions": [
				"the whole screen layout is allocated to one panel while a second panel remainder is clipped without a row, or focus shares are over-allocated to two panels with the conflict shown as shared",
				"a recipient is declared by an unrowed allocation rule or a share is counted without its rowed quota",
				"rotation is invented contrary to rows",
				"remainder prints as unallocated, over-allocated prints as shared, or no-allocation prints as unallocated",
				"unallocated collapses with allocated, allocated with shared, shared with rotated, rotated with reallocated, reallocated with remainder, remainder with over-allocated, over-allocated with withdrawn, withdrawn with no-allocation, or remainder with unallocated",
				"unknown allocation prints as unallocated, allocated or shared, or invented classic allocation behaviour is printed",
				"save/load declares a recipient by an unrowed allocation rule or counts a share without its rowed quota contrary to rows",
				"rival vocabulary against 70.65, host 16.49 restated, a row lacks 70.65 fields, or an interim allocation rule is presented as classic",
				"a remainder is held, pooled, discarded, carried forward or left stranded contrary to rows, or that choice is shown or hidden contrary to rows",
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
				var standing := str(allocation_row(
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
		"pool_rows": int(by_prefix.get("pool", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"share_rows": int(by_prefix.get("share", 0)),
		"rule_rows": int(by_prefix.get("rule", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"remainder_rows": int(by_prefix.get("remainder", 0)),
		"over_rows": int(by_prefix.get("over", 0)),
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
			or int(c["pool_rows"]) != 25 \
			or int(c["kind_rows"]) != 25 \
			or int(c["share_rows"]) != 25 \
			or int(c["rule_rows"]) != 25 \
			or int(c["trigger_rows"]) != 25 \
			or int(c["remainder_rows"]) != 25 \
			or int(c["over_rows"]) != 25 \
			or int(c["recording_rows"]) != 25 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := allocation_row(surface, form, step)
				if  \
						str(r["panel_allocation"]).is_empty() or str(r["allocation_form"]).is_empty() \
					or not str(r["allocated_subject"]).contains("allocated") \
					or not str(r["recipient_pool"]).contains("recipient") \
					or not str(r["allocation_kind"]).contains("kind") \
					or not str(r["share_quota"]).contains("share") \
					or not str(r["allocation_rule"]).contains("allocation rule") \
					or not str(r["reallocation_trigger"]).contains("reallocation") \
					or not str(r["remainder_handling"]).contains("remainder") \
					or not str(r["over_allocation_handling"]).contains("over-allocation") \
					or not str(r["allocation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_allocation"]).contains("never shown as unallocated") or not str(r["joint_allocation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["allocation_surface"]).contains("no invented allocated subject, recipient pool, share, allocation rule or rotation") or str(r["template_cited"]) != "70.65" \
						or str(r["host_cited"]) != "16.49" or str(r["parallel_registers_cited"]) != "140.50 and 444.47 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var whole := allocation_row("panel_resize_layout", "remainder_handling", "reallocate")
	if not str(whole["behaviour"]).contains("the whole screen layout allocated to one panel while a second panel remainder is clipped without a row is rejected"):
		errs.append("whole screen")
	var focus := allocation_row("input_focus_routing", "over_allocation_handling", "withdraw")
	if not str(focus["behaviour"]).contains("focus shares over-allocated to two panels with the conflict shown as shared is rejected"):
		errs.append("focus over-allocated")
	var unrowed_rule := allocation_row("menu_list_panel_display", "allocation_rule", "share")
	if not str(unrowed_rule["allocation_rule"]).contains("a recipient declared by an unrowed allocation rule is rejected"):
		errs.append("unrowed rule")
	var share_quota := allocation_row("selection_highlight_assignment", "share_quota", "allocate")
	if not str(share_quota["share_quota"]).contains("a share counted without its rowed quota is rejected"):
		errs.append("share quota")
	var invented_rotation := allocation_row("panel_paging_scrolling", "allocation_kind", "rotate")
	if not str(invented_rotation["behaviour"]).contains("rotation invented contrary to rows is rejected"):
		errs.append("invented rotation")
	var boundary := allocation_row("panel_paging_scrolling", "allocated_subject", "withdraw")
	if not str(boundary["behaviour"]).contains("neither declares a recipient by an unrowed allocation rule nor counts a share without its rowed quota contrary to rows"):
		errs.append("boundary")
	if str(allocation_row("nope", "allocated_subject", "allocate")["standing"]) != "rejected_unknown_surface" \
			or str(allocation_row("menu_list_panel_display", "nope", "allocate")["standing"]) != "rejected_unknown_form" \
			or str(allocation_row("menu_list_panel_display", "allocated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
