class_name PanelDelegationForms
extends RefCounted

## Prompt 16.63 sole owner: panel delegation forms --
## delegated subject, delegator and delegate, delegation
## kind, scope, revocation, accountability and display
## table for panel entries, menu and submenu lists,
## selection and highlight states, page totals and
## status lines and panel transition totals, the
## delegation layer only. Distinct file and class
## PanelDelegationForms from Prompt 16.62
## PanelSubstitutionForms (panel_substitution_forms.gd),
## from earlier delegation owners
## LookPanelDelegationTableForms, ReportDelegationForms,
## SchedulerDelegationForms and CombatDelegation, which
## stay untouched and are re-validated preserved in the
## gate where they expose validate, and from every
## earlier panel owner 16 to 16.62 named in those files
## and their predecessors, whose owners stay untouched
## and are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.62 exactly as
## the spec states for 16.63, the single delegation
## record template 70.78 (delegated subject, delegator,
## delegate or proxy, delegation kind, scope of
## delegated power, revocation trigger, accountability
## rule, delegation display rule, delegation recording,
## unknown and no-delegation, VERIFY status per row),
## subordinate registers 140.63 and 444.60 by label
## only, neighbours by label only (substitution 82 and
## authority 52; obligation 53 and custody 61; identity
## 58 and failure 47; absence 43 and signalling 77), and
## fixture contract 6.14. This insert mints no rival
## delegation vocabulary and prints only its own rows
## instantiating the 70.78 template; built before 70.78
## lands, its rows print labelled interim and the build
## reports PARTIAL naming 70.78.
##
## No faithful quirk -- a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed;
## a case delegated by an unrowed delegator or accepted
## beyond an unrowed scope of delegated power; and
## accountability invented contrary to rows -- is
## silently preserved or fixed; each of the exactly 3
## hazards is ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and no 4th
## hazard is invented. PARTIAL naming the 1 open row
## VERIFY-83-01-F22-16-63-delegation (owner Prompt
## 16.63, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel delegated
## subjects, delegators, delegates or proxies,
## delegation kinds, scopes of delegated power,
## revocation triggers, accountability rules, delegation
## display rules and recording for every row below are
## unpinned, no remembered classic behaviour and no
## invented classic delegation behaviour are baked in,
## every interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel
## system. Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.63"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-83-01-F22-16-63-delegation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_entries",
	"menu_submenu_lists",
	"selection_highlight_states",
	"page_totals",
	"status_lines_panel_transition_totals",
]

const FORMS: Array[String] = [
	"delegated_subject",
	"delegator",
	"delegate_or_proxy",
	"delegation_kind",
	"scope_of_delegated_power",
	"revocation_trigger",
	"accountability_rule",
	"delegation_display_rule",
	"delegation_recording",
]

const STEPS: Array[String] = [
	"direct", "delegated", "revocation",]

const MATRIX := {
	"panel_entries": {
		"delegated_subject": "subject_panelentries", "delegator": "delegator_panelentries", "delegate_or_proxy": "delegate_panelentries", "delegation_kind": "kind_panelentries", "scope_of_delegated_power": "scope_panelentries", "revocation_trigger": "revocation_panelentries", "accountability_rule": "accountability_panelentries", "delegation_display_rule": "display_panelentries", "delegation_recording": "recording_panelentries"
	},
	"menu_submenu_lists": {
		"delegated_subject": "subject_menusubmenulists", "delegator": "delegator_menusubmenulists", "delegate_or_proxy": "delegate_menusubmenulists", "delegation_kind": "kind_menusubmenulists", "scope_of_delegated_power": "scope_menusubmenulists", "revocation_trigger": "revocation_menusubmenulists", "accountability_rule": "accountability_menusubmenulists", "delegation_display_rule": "display_menusubmenulists", "delegation_recording": "recording_menusubmenulists"
	},
	"selection_highlight_states": {
		"delegated_subject": "subject_selectionhighlightstates", "delegator": "delegator_selectionhighlightstates", "delegate_or_proxy": "delegate_selectionhighlightstates", "delegation_kind": "kind_selectionhighlightstates", "scope_of_delegated_power": "scope_selectionhighlightstates", "revocation_trigger": "revocation_selectionhighlightstates", "accountability_rule": "accountability_selectionhighlightstates", "delegation_display_rule": "display_selectionhighlightstates", "delegation_recording": "recording_selectionhighlightstates"
	},
	"page_totals": {
		"delegated_subject": "subject_pagetotals", "delegator": "delegator_pagetotals", "delegate_or_proxy": "delegate_pagetotals", "delegation_kind": "kind_pagetotals", "scope_of_delegated_power": "scope_pagetotals", "revocation_trigger": "revocation_pagetotals", "accountability_rule": "accountability_pagetotals", "delegation_display_rule": "display_pagetotals", "delegation_recording": "recording_pagetotals"
	},
	"status_lines_panel_transition_totals": {
		"delegated_subject": "subject_statuslinespaneltransitiontotals", "delegator": "delegator_statuslinespaneltransitiontotals", "delegate_or_proxy": "delegate_statuslinespaneltransitiontotals", "delegation_kind": "kind_statuslinespaneltransitiontotals", "scope_of_delegated_power": "scope_statuslinespaneltransitiontotals", "revocation_trigger": "revocation_statuslinespaneltransitiontotals", "accountability_rule": "accountability_statuslinespaneltransitiontotals", "delegation_display_rule": "display_statuslinespaneltransitiontotals", "delegation_recording": "recording_statuslinespaneltransitiontotals"
	},
}
const SURFACE_ROWS := {
	"panel_entries": {
		"delegation": "delegation interim: 1 panel entries delegation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation kept distinct",
		"subject": "subject interim: the delegated subject for panel entries, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegator": "delegator interim: the delegator for panel entries, the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegate": "delegate interim: the delegate or proxy for panel entries, the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator, keeping proxied strictly apart from direct",
		"kind": "kind interim: the delegation kind for panel entries, the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"scope": "scope interim: the scope of delegated power for panel entries, the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"revocation": "revocation interim: the revocation trigger for panel entries, the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"accountability": "accountability interim: the accountability rule for panel entries, the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"displayrule": "display interim: the delegation display rule for panel entries, the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"recording": "recording interim: the delegation recording for panel entries, whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "delegation display interim: panel entries states delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable as rowed",
	},
	"menu_submenu_lists": {
		"delegation": "delegation interim: 1 menu and submenu lists delegation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation kept distinct",
		"subject": "subject interim: the delegated subject for menu and submenu lists, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegator": "delegator interim: the delegator for menu and submenu lists, the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegate": "delegate interim: the delegate or proxy for menu and submenu lists, the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator, keeping proxied strictly apart from direct",
		"kind": "kind interim: the delegation kind for menu and submenu lists, the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"scope": "scope interim: the scope of delegated power for menu and submenu lists, the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"revocation": "revocation interim: the revocation trigger for menu and submenu lists, the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"accountability": "accountability interim: the accountability rule for menu and submenu lists, the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"displayrule": "display interim: the delegation display rule for menu and submenu lists, the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"recording": "recording interim: the delegation recording for menu and submenu lists, whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "delegation display interim: menu and submenu lists states delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable as rowed",
	},
	"selection_highlight_states": {
		"delegation": "delegation interim: 1 selection and highlight states delegation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation kept distinct",
		"subject": "subject interim: the delegated subject for selection and highlight states, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegator": "delegator interim: the delegator for selection and highlight states, the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegate": "delegate interim: the delegate or proxy for selection and highlight states, the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator, keeping proxied strictly apart from direct",
		"kind": "kind interim: the delegation kind for selection and highlight states, the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"scope": "scope interim: the scope of delegated power for selection and highlight states, the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"revocation": "revocation interim: the revocation trigger for selection and highlight states, the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"accountability": "accountability interim: the accountability rule for selection and highlight states, the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"displayrule": "display interim: the delegation display rule for selection and highlight states, the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"recording": "recording interim: the delegation recording for selection and highlight states, whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "delegation display interim: selection and highlight states states delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable as rowed",
	},
	"page_totals": {
		"delegation": "delegation interim: 1 page totals delegation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation kept distinct",
		"subject": "subject interim: the delegated subject for page totals, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegator": "delegator interim: the delegator for page totals, the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegate": "delegate interim: the delegate or proxy for page totals, the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator, keeping proxied strictly apart from direct",
		"kind": "kind interim: the delegation kind for page totals, the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"scope": "scope interim: the scope of delegated power for page totals, the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"revocation": "revocation interim: the revocation trigger for page totals, the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"accountability": "accountability interim: the accountability rule for page totals, the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"displayrule": "display interim: the delegation display rule for page totals, the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"recording": "recording interim: the delegation recording for page totals, whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "delegation display interim: page totals states delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable as rowed",
	},
	"status_lines_panel_transition_totals": {
		"delegation": "delegation interim: 1 status lines and panel transition totals delegation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation kept distinct",
		"subject": "subject interim: the delegated subject for status lines and panel transition totals, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegator": "delegator interim: the delegator for status lines and panel transition totals, the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct",
		"delegate": "delegate interim: the delegate or proxy for status lines and panel transition totals, the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator, keeping proxied strictly apart from direct",
		"kind": "kind interim: the delegation kind for status lines and panel transition totals, the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"scope": "scope interim: the scope of delegated power for status lines and panel transition totals, the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"revocation": "revocation interim: the revocation trigger for status lines and panel transition totals, the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"accountability": "accountability interim: the accountability rule for status lines and panel transition totals, the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"displayrule": "display interim: the delegation display rule for status lines and panel transition totals, the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"recording": "recording interim: the delegation recording for status lines and panel transition totals, whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "delegation display interim: status lines and panel transition totals states delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"delegated_subject": {
		"template_form": "delegated subject interim in 70.78 terms: a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: delegated subject prints as rowed or no delegated subject in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"delegator": {
		"template_form": "delegator interim in 70.78 terms: the panel definition, a menu state, a selection state, or a page category, exactly as rowed and never assumed; a case delegated by an unrowed delegator is rejected",
		"behaviour": "behaviour interim: delegator prints as rowed or no delegator in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"delegate_or_proxy": {
		"template_form": "delegate or proxy interim in 70.78 terms: the exact rowed delegate or proxy, named in words, never a blended or unnamed delegate, delegating only on the rowed rule, never by display accident or an unrowed delegator",
		"behaviour": "behaviour interim: delegate or proxy prints as rowed or no delegate or proxy in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"delegation_kind": {
		"template_form": "delegation kind interim in 70.78 terms: the exact rowed delegation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, with no invented classic condition",
		"behaviour": "behaviour interim: delegation kind prints as rowed or no delegation kind in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"scope_of_delegated_power": {
		"template_form": "scope of delegated power interim in 70.78 terms: the exact rowed scope of delegated power, named in words, never a blended or unnamed scope, deciding each case before it counts as delegated or proxied; a case accepted beyond an unrowed scope of delegated power is rejected",
		"behaviour": "behaviour interim: scope of delegated power prints as rowed or no scope of delegated power in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"revocation_trigger": {
		"template_form": "revocation trigger interim in 70.78 terms: the exact rowed revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with proxied or shared presentation only where rowed, keeping revoked strictly apart from no-delegation",
		"behaviour": "behaviour interim: revocation trigger prints as rowed or no revocation trigger in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"accountability_rule": {
		"template_form": "accountability rule interim in 70.78 terms: the exact rowed accountability rule, stating who answers for each delegated or proxied act; accountability invented contrary to rows is rejected",
		"behaviour": "behaviour interim: accountability rule prints as rowed or no accountability rule in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"delegation_display_rule": {
		"template_form": "delegation display rule interim in 70.78 terms: the exact rowed delegation display rule, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden",
		"behaviour": "behaviour interim: delegation display rule prints as rowed or no delegation display rule in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
	"delegation_recording": {
		"template_form": "delegation recording interim in 70.78 terms: whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: delegation recording prints as rowed or no delegation recording in words; absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule is stated in words, never left blank, and a surface with no delegation at all prints its no-delegation row explicitly rather than folding it into direct; direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation each print as themselves and are never collapsed; a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected; a case delegated by an unrowed delegator is rejected; a case accepted beyond an unrowed scope of delegated power is rejected; accountability invented contrary to rows is rejected; proxied is never presented as direct, revoked as no-delegation, or no-delegation as direct"},
}
const UNKNOWN := "unknown and no-delegation interim: a delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, display or delegation fact that is unrecorded prints as unknown, distinct from no-delegation, direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation and merely unrecorded and never shown as direct, delegated or proxied"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording exactly as rowed, or print the recomputation point, so a reload neither delegates a case by an unrowed delegator nor accepts it beyond an unrowed scope of delegated power contrary to rows"
const JOINT := "joint delegation interim: joint changes compose row-by-row per surface, form and transition, and delegated subjects where they diverge each carry their own row; delegated cases are held, shared, prioritised, merged, released or left direct exactly as rowed, keeping proxied strictly apart from direct and revoked strictly apart from no-delegation"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a delegation row"
const COMPUTER := "decision and audit record interim: the panel owner decides delegation state at direct, delegated and revocation commit, before any act it gates; the surviving record names the delegated subject, delegator and delegate or proxy, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"delegate_revoked_second_shares_revoked_direct_no_direct": "repaired",
	"case_unrowed_delegator_beyond_unrowed_scope": "repaired",
	"accountability_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"direct", "delegated", "proxied",
	"shared", "revoking", "revoked",
	"refused", "expired", "no-delegation"]


static func delegation_row(surface: String,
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
	if step == "direct":
		behaviour += "; transition direct interim: delegating happens only on the rowed delegation rule, never by display accident or an unrowed delegator, a case delegated by an unrowed delegator is rejected, and accountability invented contrary to rows is rejected"
	elif step == "delegated":
		behaviour += "; transition delegated interim: scope of delegated power, revocation trigger and accountability rule decide each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired, proxied or shared presentation only where rowed, and a case accepted beyond an unrowed scope of delegated power is rejected"
	else:
		behaviour += "; transition revocation interim: scope, accountability and revocation state the revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking, with no invented classic condition; shared and expired cases are held, shared, prioritised, merged, released or left direct exactly as rowed, keeping proxied apart from direct and revoked apart from no-delegation; a reload neither delegates a case by an unrowed delegator nor accepts it beyond an unrowed scope of delegated power contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_delegation": str(s["delegation"]),
		"standing": standing,
		"delegated_subject": str(s["subject"]),
		"delegator": str(s["delegator"]),
		"delegate_or_proxy": str(s["delegate"]),
		"delegation_kind": str(s["kind"]),
		"scope_of_delegated_power": str(s["scope"]),
		"revocation_trigger": str(s["revocation"]),
		"accountability_rule": str(s["accountability"]),
		"delegation_display_rule": str(s["displayrule"]),
		"delegation_recording": str(s["recording"]),
		"delegation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_delegation": UNKNOWN,
		"joint_delegation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"delegation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed delegation shows no invented delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording",
		"template_cited": "70.78",
		"host_cited": "16.62",
		"parallel_registers_cited": "140.63 and 444.60 by label only",
		"neighbours_cited": "substitution 82 and authority 52, obligation 53 and custody 61, identity 58 and failure 47, absence 43 and signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation panel entries, menu and submenu lists, selection and highlight states, page totals and status lines and panel transition totals cases, delegated by the rowed delegator where rowed, scope, revocation and accountability forced, revoked or expired by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed",
				"a case is delegated by an unrowed delegator or accepted beyond an unrowed scope of delegated power",
				"accountability is invented contrary to rows",
				"proxied prints as direct, revoked prints as no-delegation, or no-delegation prints as direct",
				"direct collapses with delegated, delegated with proxied, proxied with shared, shared with revoking, revoking with revoked, revoked with refused, refused with expired, expired with no-delegation, or delegated with direct",
				"unknown delegation prints as direct, delegated or proxied, or invented classic delegation behaviour is printed",
				"save/load delegates a case by an unrowed delegator or accepts it beyond an unrowed scope of delegated power contrary to rows",
				"rival vocabulary against 70.78, host 16.62 restated, a row lacks 70.78 fields, or an interim delegation rule is presented as classic",
				"delegated cases are held, shared, prioritised, merged, released or left direct contrary to rows, or delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule shown or hidden contrary to rows",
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
				var standing := str(delegation_row(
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
		"delegator_rows": int(by_prefix.get("delegator", 0)),
		"delegate_rows": int(by_prefix.get("delegate", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"scope_rows": int(by_prefix.get("scope", 0)),
		"revocation_rows": int(by_prefix.get("revocation", 0)),
		"accountability_rows": int(by_prefix.get("accountability", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 135 \
			or int(c["subject_rows"]) != 15 \
			or int(c["delegator_rows"]) != 15 \
			or int(c["delegate_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["scope_rows"]) != 15 \
			or int(c["revocation_rows"]) != 15 \
			or int(c["accountability_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := delegation_row(surface, form, step)
				if str(r["panel_delegation"]).is_empty() or str(r["delegation_form"]).is_empty() \
						or not str(r["delegated_subject"]).contains("delegated subject") \
						or not str(r["delegator"]).contains("delegator") \
						or not str(r["delegate_or_proxy"]).contains("delegate or proxy") \
						or not str(r["delegation_kind"]).contains("delegation kind") \
						or not str(r["scope_of_delegated_power"]).contains("scope of delegated power") \
						or not str(r["revocation_trigger"]).contains("revocation trigger") \
						or not str(r["accountability_rule"]).contains("accountability rule") \
						or not str(r["delegation_display_rule"]).contains("delegation display rule") \
						or not str(r["delegation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_delegation"]).contains("never shown as direct") or not str(r["joint_delegation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["delegation_surface"]).contains("no invented delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule, delegation recording") \
						or str(r["host_cited"]) != "16.62" or str(r["parallel_registers_cited"]) != "140.63 and 444.60 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := delegation_row("selection_highlight_states", "revocation_trigger", "delegated")
	if not str(invented["behaviour"]).contains("a panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate, and a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected"):
		errs.append("delegate revoked second shares revoked direct")
	var revoked := delegation_row("status_lines_panel_transition_totals", "revocation_trigger", "revocation")
	if not str(revoked["behaviour"]).contains("a revoked panel delegation returning as merely direct after save/load where no direct state was rowed is rejected"):
		errs.append("revoked direct no direct")
	var unrowed := delegation_row("panel_entries", "delegator", "direct")
	if not str(unrowed["delegator"]).contains("a case delegated by an unrowed delegator is rejected"):
		errs.append("unrowed delegator")
	var accepted := delegation_row("page_totals", "scope_of_delegated_power", "delegated")
	if not str(accepted["scope_of_delegated_power"]).contains("a case accepted beyond an unrowed scope of delegated power is rejected"):
		errs.append("beyond unrowed scope")
	var accountability := delegation_row("menu_submenu_lists", "accountability_rule", "delegated")
	if not str(accountability["behaviour"]).contains("accountability invented contrary to rows is rejected"):
		errs.append("accountability invented")
	var boundary := delegation_row("menu_submenu_lists", "delegated_subject", "revocation")
	if not str(boundary["behaviour"]).contains("neither delegates a case by an unrowed delegator nor accepts it beyond an unrowed scope of delegated power contrary to rows"):
		errs.append("boundary")
	if str(delegation_row("nope", "delegated_subject", "direct")["standing"]) != "rejected_unknown_surface" \
			or str(delegation_row("panel_entries", "nope", "direct")["standing"]) != "rejected_unknown_form" \
			or str(delegation_row("panel_entries", "delegated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

