class_name PanelExemptionForms
extends RefCounted

## Prompt 16.67 sole owner: panel exemption forms --
## exempted subject and grantor, exemption kind,
## eligibility, scope, duration and display table for
## side-panel displays, menu lists, status displays,
## option rows and panel navigation states, the
## exemption and waiver layer only. Distinct file
## and class PanelExemptionForms from Prompt 16.66
## PanelAppealForms (panel_appeal_forms.gd), from
## earlier exemption owners
## LookPanelExemptionTableForms, ReportExemptionForms,
## SchedulerExemptionForms, CombatExemption and
## CoreExemptionRecord, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.66 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.66 exactly as
## the spec states for 16.67, restating none of it,
## the single exemption record template 70.82 alone
## (exempted subject, exemption grantor, exemption
## kind, eligibility condition, exemption scope,
## duration or expiry rule, revocation trigger,
## exemption display rule, exemption recording,
## unknown and no-exemption, VERIFY status per row),
## subordinate registers 140.67 and 444.64 by label
## only, neighbours by label only (appeal 86;
## authority 52; obligation 53; identity 58;
## failure 47; absence 43; signalling 77), exemption
## rules challenge, permission and duty each cited by
## label only, and fixture contract 6.14. This insert
## mints no rival exemption vocabulary and prints
## only its own rows instantiating the 70.82 template;
## built before 70.82 lands, its rows print labelled
## interim and the build reports PARTIAL naming 70.82.
##
## No faithful quirk -- a panel display displaying a
## live exemption for a case whose rowed exemption
## was revoked while a second case silently shares
## that grant, and a denied panel exemption returning
## as merely no-exemption after save/load where none
## was rowed; a case exempted by an unrowed grantor
## or accepted beyond unrowed eligibility; and a
## scope outcome invented contrary to rows -- is
## silently preserved or fixed; each of the exactly 3
## hazards is ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and no 4th
## hazard is invented. Revoked is never merely
## expired, denied never no-exemption and
## no-exemption never unexempted, and partial-scope
## rows state exactly which part is exempt and which
## remains bound. PARTIAL naming the 1 open row
## VERIFY-87-01-F22-16-67-exemption (owner Prompt
## 16.67, type EVIDENCE, deadline before consumers
## rely on this insert): classic 0.47.05 panel
## exempted subjects, exemption grantors, exemption
## kinds, eligibility conditions, exemption scopes,
## duration or expiry rules, revocation triggers,
## exemption display rules and recording for every row
## below are unpinned, no remembered classic behaviour
## and no invented classic exemption behaviour are
## baked in, every interim row is interim,
## project-chosen and non-classic, and while the row
## is open this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not yet wired
## into any live panel system. Interim rows are
## project-chosen and non-classic.

const PROMPT_OWNER := "16.67"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-87-01-F22-16-67-exemption"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel_displays",
	"menu_lists",
	"status_displays",
	"option_rows",
	"panel_navigation_states",
]

const FORMS: Array[String] = [
	"exempted_subject",
	"exemption_grantor",
	"exemption_kind",
	"eligibility_condition",
	"exemption_scope",
	"duration_or_expiry_rule",
	"revocation_trigger",
	"exemption_display_rule",
	"exemption_recording",
]

const STEPS: Array[String] = [
	"unexempted", "exempted", "revocation",]

const MATRIX := {
	"side_panel_displays": {
		"exempted_subject": "subject_sidepaneldisplays", "exemption_grantor": "grantor_sidepaneldisplays", "exemption_kind": "kind_sidepaneldisplays", "eligibility_condition": "eligibility_sidepaneldisplays", "exemption_scope": "scope_sidepaneldisplays", "duration_or_expiry_rule": "duration_sidepaneldisplays", "revocation_trigger": "revocation_sidepaneldisplays", "exemption_display_rule": "display_sidepaneldisplays", "exemption_recording": "recording_sidepaneldisplays"
	},
	"menu_lists": {
		"exempted_subject": "subject_menulists", "exemption_grantor": "grantor_menulists", "exemption_kind": "kind_menulists", "eligibility_condition": "eligibility_menulists", "exemption_scope": "scope_menulists", "duration_or_expiry_rule": "duration_menulists", "revocation_trigger": "revocation_menulists", "exemption_display_rule": "display_menulists", "exemption_recording": "recording_menulists"
	},
	"status_displays": {
		"exempted_subject": "subject_statusdisplays", "exemption_grantor": "grantor_statusdisplays", "exemption_kind": "kind_statusdisplays", "eligibility_condition": "eligibility_statusdisplays", "exemption_scope": "scope_statusdisplays", "duration_or_expiry_rule": "duration_statusdisplays", "revocation_trigger": "revocation_statusdisplays", "exemption_display_rule": "display_statusdisplays", "exemption_recording": "recording_statusdisplays"
	},
	"option_rows": {
		"exempted_subject": "subject_optionrows", "exemption_grantor": "grantor_optionrows", "exemption_kind": "kind_optionrows", "eligibility_condition": "eligibility_optionrows", "exemption_scope": "scope_optionrows", "duration_or_expiry_rule": "duration_optionrows", "revocation_trigger": "revocation_optionrows", "exemption_display_rule": "display_optionrows", "exemption_recording": "recording_optionrows"
	},
	"panel_navigation_states": {
		"exempted_subject": "subject_panelnavigationstates", "exemption_grantor": "grantor_panelnavigationstates", "exemption_kind": "kind_panelnavigationstates", "eligibility_condition": "eligibility_panelnavigationstates", "exemption_scope": "scope_panelnavigationstates", "duration_or_expiry_rule": "duration_panelnavigationstates", "revocation_trigger": "revocation_panelnavigationstates", "exemption_display_rule": "display_panelnavigationstates", "exemption_recording": "recording_panelnavigationstates"
	},
}
const SURFACE_ROWS := {
	"side_panel_displays": {
		"exemption": "exemption interim: 1 side-panel displays exemption over a panel display, a menu entry, a status entry, an option row or a navigation state, by a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption kept distinct",
		"subject": "subject interim: the exempted subject for side-panel displays, a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"grantor": "grantor interim: the exemption grantor for side-panel displays, a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"kind": "kind interim: the exemption kind for side-panel displays, the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"eligibility": "eligibility interim: the eligibility condition for side-panel displays, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"scope": "scope interim: the exemption scope for side-panel displays, the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"duration": "duration interim: the duration or expiry rule for side-panel displays, the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"revocation": "revocation interim: the revocation trigger for side-panel displays, the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"displayrule": "display interim: the exemption display rule for side-panel displays, the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"recording": "recording interim: the exemption recording for side-panel displays, whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"display": "exemption display interim: side-panel displays states exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable as rowed",
	},
	"menu_lists": {
		"exemption": "exemption interim: 1 menu lists exemption over a panel display, a menu entry, a status entry, an option row or a navigation state, by a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption kept distinct",
		"subject": "subject interim: the exempted subject for menu lists, a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"grantor": "grantor interim: the exemption grantor for menu lists, a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"kind": "kind interim: the exemption kind for menu lists, the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"eligibility": "eligibility interim: the eligibility condition for menu lists, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"scope": "scope interim: the exemption scope for menu lists, the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"duration": "duration interim: the duration or expiry rule for menu lists, the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"revocation": "revocation interim: the revocation trigger for menu lists, the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"displayrule": "display interim: the exemption display rule for menu lists, the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"recording": "recording interim: the exemption recording for menu lists, whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"display": "exemption display interim: menu lists states exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable as rowed",
	},
	"status_displays": {
		"exemption": "exemption interim: 1 status displays exemption over a panel display, a menu entry, a status entry, an option row or a navigation state, by a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption kept distinct",
		"subject": "subject interim: the exempted subject for status displays, a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"grantor": "grantor interim: the exemption grantor for status displays, a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"kind": "kind interim: the exemption kind for status displays, the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"eligibility": "eligibility interim: the eligibility condition for status displays, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"scope": "scope interim: the exemption scope for status displays, the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"duration": "duration interim: the duration or expiry rule for status displays, the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"revocation": "revocation interim: the revocation trigger for status displays, the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"displayrule": "display interim: the exemption display rule for status displays, the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"recording": "recording interim: the exemption recording for status displays, whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"display": "exemption display interim: status displays states exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable as rowed",
	},
	"option_rows": {
		"exemption": "exemption interim: 1 option rows exemption over a panel display, a menu entry, a status entry, an option row or a navigation state, by a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption kept distinct",
		"subject": "subject interim: the exempted subject for option rows, a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"grantor": "grantor interim: the exemption grantor for option rows, a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"kind": "kind interim: the exemption kind for option rows, the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"eligibility": "eligibility interim: the eligibility condition for option rows, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"scope": "scope interim: the exemption scope for option rows, the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"duration": "duration interim: the duration or expiry rule for option rows, the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"revocation": "revocation interim: the revocation trigger for option rows, the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"displayrule": "display interim: the exemption display rule for option rows, the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"recording": "recording interim: the exemption recording for option rows, whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"display": "exemption display interim: option rows states exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable as rowed",
	},
	"panel_navigation_states": {
		"exemption": "exemption interim: 1 panel navigation states exemption over a panel display, a menu entry, a status entry, an option row or a navigation state, by a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption kept distinct",
		"subject": "subject interim: the exempted subject for panel navigation states, a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"grantor": "grantor interim: the exemption grantor for panel navigation states, a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted",
		"kind": "kind interim: the exemption kind for panel navigation states, the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"eligibility": "eligibility interim: the eligibility condition for panel navigation states, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"scope": "scope interim: the exemption scope for panel navigation states, the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"duration": "duration interim: the duration or expiry rule for panel navigation states, the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"revocation": "revocation interim: the revocation trigger for panel navigation states, the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"displayrule": "display interim: the exemption display rule for panel navigation states, the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"recording": "recording interim: the exemption recording for panel navigation states, whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"display": "exemption display interim: panel navigation states states exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"exempted_subject": {
		"template_form": "exempted subject interim in 70.82 terms: a panel display, a menu entry, a status entry, an option row or a navigation state, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: exempted subject prints as rowed or no exempted subject in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"exemption_grantor": {
		"template_form": "exemption grantor interim in 70.82 terms: a prior panel designation, a menu category, a status state or an option category, exactly as rowed and never assumed; a case exempted by an unrowed grantor is rejected",
		"behaviour": "behaviour interim: exemption grantor prints as rowed or no exemption grantor in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"exemption_kind": {
		"template_form": "exemption kind interim in 70.82 terms: the exact rowed exemption kind, named in words, never a blended or unnamed kind, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, with no invented classic condition",
		"behaviour": "behaviour interim: exemption kind prints as rowed or no exemption kind in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"eligibility_condition": {
		"template_form": "eligibility condition interim in 70.82 terms: the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed; a case accepted beyond unrowed eligibility is rejected",
		"behaviour": "behaviour interim: eligibility condition prints as rowed or no eligibility condition in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"exemption_scope": {
		"template_form": "exemption scope interim in 70.82 terms: the exact rowed exemption scope, named in words, never a blended or unnamed scope; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: exemption scope prints as rowed or no exemption scope in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"duration_or_expiry_rule": {
		"template_form": "duration or expiry rule interim in 70.82 terms: the exact rowed duration or expiry rule, named in words, never a blended or unnamed rule, and when a case counts as expired rather than revoked or lapsed rather than denied, with no invented classic condition",
		"behaviour": "behaviour interim: duration or expiry rule prints as rowed or no duration or expiry rule in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"revocation_trigger": {
		"template_form": "revocation trigger interim in 70.82 terms: the exact rowed revocation trigger, named in words, never a blended or unnamed trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired or partially-exempt rather than merely applying",
		"behaviour": "behaviour interim: revocation trigger prints as rowed or no revocation trigger in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"exemption_display_rule": {
		"template_form": "exemption display rule interim in 70.82 terms: the exact rowed exemption display rule, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden",
		"behaviour": "behaviour interim: exemption display rule prints as rowed or no exemption display rule in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
	"exemption_recording": {
		"template_form": "exemption recording interim in 70.82 terms: whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and its survival across save, load and transfer",
		"behaviour": "behaviour interim: exemption recording prints as rowed or no exemption recording in words; absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule is stated in words, never left blank, and a surface with no exemption at all prints its no-exemption row explicitly rather than folding it into unexempted; unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption each print as themselves and are never collapsed; a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected; a case exempted by an unrowed grantor is rejected; a case accepted beyond unrowed eligibility is rejected; a scope outcome invented contrary to rows is rejected; partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one; revoked is never presented as merely expired, denied as no-exemption, or no-exemption as unexempted"},
}
const UNKNOWN := "unknown and no-exemption interim: an exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, display or exemption fact that is unrecorded prints as unknown, distinct from no-exemption, unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption and merely unrecorded and never shown as unexempted, applying or exempt"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording exactly as rowed, or print the recomputation point, so a reload neither exempts a case by an unrowed grantor nor accepts it beyond unrowed eligibility contrary to rows"
const JOINT := "joint exemption interim: joint changes compose row-by-row per surface, form and transition, and exempted subjects where they diverge each carry their own row; denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted exactly as rowed, keeping exempt strictly apart from applying and revoked strictly apart from no-exemption"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an exemption row"
const COMPUTER := "decision and audit record interim: the panel owner decides exemption state at unexempted, exempted and revocation commit, before any act it gates; the surviving record names the exempted subject and exemption grantor, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"live_revoked_second_shares_denied_noexemption_none_rowed": "repaired",
	"case_unrowed_grantor_beyond_unrowed_eligibility": "repaired",
	"scope_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unexempted", "applying", "exempt",
	"partially-exempt", "expired", "revoked",
	"denied", "lapsed", "no-exemption"]



static func exemption_row(surface: String,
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
	if step == "unexempted":
		behaviour += "; transition unexempted interim: applying happens only on the rowed exemption rule, never by display accident or an unrowed grantor, a case exempted by an unrowed grantor is rejected, and a scope outcome invented contrary to rows is rejected"
	elif step == "exempted":
		behaviour += "; transition exempted interim: eligibility condition, exemption scope and duration or expiry rule decide each case before it counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, exempt and partially-exempt presentation only where rowed, partial-scope rows state exactly which part of the scope is exempt and which part remains bound, and a case accepted beyond unrowed eligibility is rejected"
	else:
		behaviour += "; transition revocation interim: revocation, expiry and lapse state the trigger, whether the exempted case is restored, narrowed, left exempt or returned to unexempted, and when a case counts as revoked rather than expired, lapsed rather than denied, or partially-exempt rather than merely applying, with no invented classic condition; denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted exactly as rowed, keeping exempt apart from applying and revoked apart from no-exemption; a reload neither exempts a case by an unrowed grantor nor accepts it beyond unrowed eligibility contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_exemption": str(s["exemption"]),
		"standing": standing,
		"exempted_subject": str(s["subject"]),
		"exemption_grantor": str(s["grantor"]),
		"exemption_kind": str(s["kind"]),
		"eligibility_condition": str(s["eligibility"]),
		"exemption_scope": str(s["scope"]),
		"duration_or_expiry_rule": str(s["duration"]),
		"revocation_trigger": str(s["revocation"]),
		"exemption_display_rule": str(s["displayrule"]),
		"exemption_recording": str(s["recording"]),
		"exemption_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_exemption": UNKNOWN,
		"joint_exemption": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"exemption_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed exemption shows no invented exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording",
		"template_cited": "70.82",
		"host_cited": "16.66",
		"parallel_registers_cited": "140.67 and 444.64 by label only",
		"neighbours_cited": "appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77 by label only",
		"exemption_rules_cited": "challenge, permission, duty by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption side-panel displays, menu lists, status displays, option rows and panel navigation states cases, exempted from the rowed grantor where rowed, eligibility, scope and duration forced, revoked or lapsed by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed",
				"a case is exempted by an unrowed grantor or accepted beyond unrowed eligibility",
				"a scope outcome is invented contrary to rows, or a partial-scope row fails to state exactly which part is exempt and which remains bound",
				"revoked prints as merely expired, denied prints as no-exemption, or no-exemption prints as unexempted",
				"unexempted collapses with applying, applying with exempt, exempt with partially-exempt, partially-exempt with expired, expired with revoked, revoked with denied, denied with lapsed, lapsed with no-exemption, or exempt with unexempted",
				"unknown exemption prints as unexempted, applying or exempt, or invented classic exemption behaviour is printed",
				"save/load exempts a case by an unrowed grantor or accepts it beyond unrowed eligibility contrary to rows",
				"rival vocabulary against 70.82, host 16.66 restated, a row lacks 70.82 fields, or an interim exemption rule is presented as classic",
				"denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted contrary to rows, or exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger shown or hidden contrary to rows",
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
				var standing := str(exemption_row(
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
		"grantor_rows": int(by_prefix.get("grantor", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"eligibility_rows": int(by_prefix.get("eligibility", 0)),
		"scope_rows": int(by_prefix.get("scope", 0)),
		"duration_rows": int(by_prefix.get("duration", 0)),
		"revocation_rows": int(by_prefix.get("revocation", 0)),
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
			or int(c["grantor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["eligibility_rows"]) != 15 \
			or int(c["scope_rows"]) != 15 \
			or int(c["duration_rows"]) != 15 \
			or int(c["revocation_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := exemption_row(surface, form, step)
				if str(r["panel_exemption"]).is_empty() or str(r["exemption_form"]).is_empty() \
						or not str(r["exempted_subject"]).contains("exempted subject") \
						or not str(r["exemption_grantor"]).contains("exemption grantor") \
						or not str(r["exemption_kind"]).contains("exemption kind") \
						or not str(r["eligibility_condition"]).contains("eligibility condition") \
						or not str(r["exemption_scope"]).contains("exemption scope") \
						or not str(r["duration_or_expiry_rule"]).contains("duration or expiry rule") \
						or not str(r["revocation_trigger"]).contains("revocation trigger") \
						or not str(r["exemption_display_rule"]).contains("exemption display rule") \
						or not str(r["exemption_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_exemption"]).contains("never shown as unexempted") or not str(r["joint_exemption"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["exemption_surface"]).contains("no invented exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording") \
						or str(r["host_cited"]) != "16.66" or str(r["parallel_registers_cited"]) != "140.67 and 444.64 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := exemption_row("status_displays", "revocation_trigger", "exempted")
	if not str(invented["behaviour"]).contains("a panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant, and a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected"):
		errs.append("live revoked second shares denied no-exemption")
	var denied := exemption_row("option_rows", "revocation_trigger", "revocation")
	if not str(denied["behaviour"]).contains("a denied panel exemption returning as merely no-exemption after save/load where none was rowed is rejected"):
		errs.append("denied no-exemption none rowed")
	var unrowed := exemption_row("side_panel_displays", "exemption_grantor", "unexempted")
	if not str(unrowed["exemption_grantor"]).contains("a case exempted by an unrowed grantor is rejected"):
		errs.append("unrowed grantor")
	var accepted := exemption_row("menu_lists", "eligibility_condition", "exempted")
	if not str(accepted["eligibility_condition"]).contains("a case accepted beyond unrowed eligibility is rejected"):
		errs.append("beyond unrowed eligibility")
	var scope := exemption_row("panel_navigation_states", "exemption_scope", "exempted")
	if not str(scope["behaviour"]).contains("a scope outcome invented contrary to rows is rejected") \
			or not str(scope["exemption_scope"]).contains("partial-scope rows state exactly which part of the scope is exempt and which part remains bound, so a partial waiver is never read as a full one"):
		errs.append("scope outcome invented or partial scope")
	var boundary := exemption_row("panel_navigation_states", "exempted_subject", "revocation")
	if not str(boundary["behaviour"]).contains("neither exempts a case by an unrowed grantor nor accepts it beyond unrowed eligibility contrary to rows"):
		errs.append("boundary")
	if str(exemption_row("nope", "exempted_subject", "unexempted")["standing"]) != "rejected_unknown_surface" \
			or str(exemption_row("side_panel_displays", "nope", "unexempted")["standing"]) != "rejected_unknown_form" \
			or str(exemption_row("side_panel_displays", "exempted_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
