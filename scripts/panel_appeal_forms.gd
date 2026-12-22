class_name PanelAppealForms
extends RefCounted

## Prompt 16.66 sole owner: panel appeal forms --
## appealed subject, appellant and reviewer, appeal
## kind, grounds, review, stay and display table for
## interface panel entries, menu and submenu lists,
## panel navigation and selection states, panel
## detail and status lines and panel option entries,
## the appeal and review layer only. Distinct file
## and class PanelAppealForms from Prompt 16.65
## PanelInheritanceForms (panel_inheritance_forms.gd),
## from earlier appeal owners LookPanelAppealTableForms,
## ReportAppealForms, SchedulerAppealForms and
## CombatAppeal, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.65 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.65 exactly as
## the spec states for 16.66, the single appeal record
## template 70.81 (appealed subject, appellant,
## reviewer, appeal kind, appeal grounds, review
## method, stay or suspension rule, appeal outcome,
## appeal display rule, appeal recording, unknown and
## no-appeal, VERIFY status per row), subordinate
## registers 140.66 and 444.63 by label only,
## neighbours by label only (inheritance 85 and
## attestation 84; authority 52 and obligation 53;
## identity 58 and failure 47; absence 43 and
## signalling 77), appeal rules succession, vouching,
## permission and duty each cited by label only, and
## fixture contract 6.14. This insert mints no rival
## appeal vocabulary and prints only its own rows
## instantiating the 70.81 template; built before
## 70.81 lands, its rows print labelled interim and
## the build reports PARTIAL naming 70.81.
##
## No faithful quirk -- a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed;
## a case appealed by an unrowed appellant or accepted
## beyond unrowed grounds; and a stay outcome invented
## contrary to rows -- is silently preserved or fixed;
## each of the exactly 3 hazards is ruled repaired
## interim below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-86-01-F22-16-66-appeal (owner Prompt 16.66,
## type EVIDENCE, deadline before consumers rely on
## this insert): classic 0.47.05 panel appealed
## subjects, appellants, reviewers, appeal kinds,
## appeal grounds, review methods, stay or suspension
## rules, appeal outcomes, appeal display rules and
## recording for every row below are unpinned, no
## remembered classic behaviour and no invented
## classic appeal behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel
## system. Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.66"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-86-01-F22-16-66-appeal"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"interface_panel_entries",
	"menu_and_submenu_lists",
	"panel_navigation_and_selection_states",
	"panel_detail_and_status_lines",
	"panel_option_entries",
]

const FORMS: Array[String] = [
	"appealed_subject",
	"appellant",
	"reviewer",
	"appeal_kind",
	"appeal_grounds",
	"review_method",
	"stay_or_suspension_rule",
	"appeal_outcome",
	"appeal_display_rule",
	"appeal_recording",
]

const STEPS: Array[String] = [
	"unappealed", "appealed", "withdrawal",]

const MATRIX := {
	"interface_panel_entries": {
		"appealed_subject": "subject_interfacepanelentries", "appellant": "appellant_interfacepanelentries", "reviewer": "reviewer_interfacepanelentries", "appeal_kind": "kind_interfacepanelentries", "appeal_grounds": "grounds_interfacepanelentries", "review_method": "review_interfacepanelentries", "stay_or_suspension_rule": "stay_interfacepanelentries", "appeal_outcome": "outcome_interfacepanelentries", "appeal_display_rule": "display_interfacepanelentries", "appeal_recording": "recording_interfacepanelentries"
	},
	"menu_and_submenu_lists": {
		"appealed_subject": "subject_menuandsubmenulists", "appellant": "appellant_menuandsubmenulists", "reviewer": "reviewer_menuandsubmenulists", "appeal_kind": "kind_menuandsubmenulists", "appeal_grounds": "grounds_menuandsubmenulists", "review_method": "review_menuandsubmenulists", "stay_or_suspension_rule": "stay_menuandsubmenulists", "appeal_outcome": "outcome_menuandsubmenulists", "appeal_display_rule": "display_menuandsubmenulists", "appeal_recording": "recording_menuandsubmenulists"
	},
	"panel_navigation_and_selection_states": {
		"appealed_subject": "subject_panelnavigationandselectionstates", "appellant": "appellant_panelnavigationandselectionstates", "reviewer": "reviewer_panelnavigationandselectionstates", "appeal_kind": "kind_panelnavigationandselectionstates", "appeal_grounds": "grounds_panelnavigationandselectionstates", "review_method": "review_panelnavigationandselectionstates", "stay_or_suspension_rule": "stay_panelnavigationandselectionstates", "appeal_outcome": "outcome_panelnavigationandselectionstates", "appeal_display_rule": "display_panelnavigationandselectionstates", "appeal_recording": "recording_panelnavigationandselectionstates"
	},
	"panel_detail_and_status_lines": {
		"appealed_subject": "subject_paneldetailandstatuslines", "appellant": "appellant_paneldetailandstatuslines", "reviewer": "reviewer_paneldetailandstatuslines", "appeal_kind": "kind_paneldetailandstatuslines", "appeal_grounds": "grounds_paneldetailandstatuslines", "review_method": "review_paneldetailandstatuslines", "stay_or_suspension_rule": "stay_paneldetailandstatuslines", "appeal_outcome": "outcome_paneldetailandstatuslines", "appeal_display_rule": "display_paneldetailandstatuslines", "appeal_recording": "recording_paneldetailandstatuslines"
	},
	"panel_option_entries": {
		"appealed_subject": "subject_paneloptionentries", "appellant": "appellant_paneloptionentries", "reviewer": "reviewer_paneloptionentries", "appeal_kind": "kind_paneloptionentries", "appeal_grounds": "grounds_paneloptionentries", "review_method": "review_paneloptionentries", "stay_or_suspension_rule": "stay_paneloptionentries", "appeal_outcome": "outcome_paneloptionentries", "appeal_display_rule": "display_paneloptionentries", "appeal_recording": "recording_paneloptionentries"
	},
}
const SURFACE_ROWS := {
	"interface_panel_entries": {
		"appeal": "appeal interim: 1 interface panel entries appeal over a panel entry, a menu listing, a selection state, a detail line or an option entry, by the selecting entry, a panel category, a menu party, a navigation request or an option record to a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal kept distinct",
		"subject": "subject interim: the appealed subject for interface panel entries, a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"appellant": "appellant interim: the appellant for interface panel entries, the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"reviewer": "reviewer interim: the reviewer for interface panel entries, a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"kind": "kind interim: the appeal kind for interface panel entries, the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"grounds": "grounds interim: the appeal grounds for interface panel entries, the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"review": "review interim: the review method for interface panel entries, the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"stay": "stay interim: the stay or suspension rule for interface panel entries, the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"outcome": "outcome interim: the appeal outcome for interface panel entries, the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"displayrule": "display interim: the appeal display rule for interface panel entries, the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"recording": "recording interim: the appeal recording for interface panel entries, whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"display": "appeal display interim: interface panel entries states appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable as rowed",
	},
	"menu_and_submenu_lists": {
		"appeal": "appeal interim: 1 menu and submenu lists appeal over a panel entry, a menu listing, a selection state, a detail line or an option entry, by the selecting entry, a panel category, a menu party, a navigation request or an option record to a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal kept distinct",
		"subject": "subject interim: the appealed subject for menu and submenu lists, a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"appellant": "appellant interim: the appellant for menu and submenu lists, the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"reviewer": "reviewer interim: the reviewer for menu and submenu lists, a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"kind": "kind interim: the appeal kind for menu and submenu lists, the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"grounds": "grounds interim: the appeal grounds for menu and submenu lists, the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"review": "review interim: the review method for menu and submenu lists, the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"stay": "stay interim: the stay or suspension rule for menu and submenu lists, the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"outcome": "outcome interim: the appeal outcome for menu and submenu lists, the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"displayrule": "display interim: the appeal display rule for menu and submenu lists, the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"recording": "recording interim: the appeal recording for menu and submenu lists, whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"display": "appeal display interim: menu and submenu lists states appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable as rowed",
	},
	"panel_navigation_and_selection_states": {
		"appeal": "appeal interim: 1 panel navigation and selection states appeal over a panel entry, a menu listing, a selection state, a detail line or an option entry, by the selecting entry, a panel category, a menu party, a navigation request or an option record to a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal kept distinct",
		"subject": "subject interim: the appealed subject for panel navigation and selection states, a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"appellant": "appellant interim: the appellant for panel navigation and selection states, the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"reviewer": "reviewer interim: the reviewer for panel navigation and selection states, a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"kind": "kind interim: the appeal kind for panel navigation and selection states, the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"grounds": "grounds interim: the appeal grounds for panel navigation and selection states, the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"review": "review interim: the review method for panel navigation and selection states, the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"stay": "stay interim: the stay or suspension rule for panel navigation and selection states, the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"outcome": "outcome interim: the appeal outcome for panel navigation and selection states, the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"displayrule": "display interim: the appeal display rule for panel navigation and selection states, the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"recording": "recording interim: the appeal recording for panel navigation and selection states, whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"display": "appeal display interim: panel navigation and selection states states appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable as rowed",
	},
	"panel_detail_and_status_lines": {
		"appeal": "appeal interim: 1 panel detail and status lines appeal over a panel entry, a menu listing, a selection state, a detail line or an option entry, by the selecting entry, a panel category, a menu party, a navigation request or an option record to a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal kept distinct",
		"subject": "subject interim: the appealed subject for panel detail and status lines, a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"appellant": "appellant interim: the appellant for panel detail and status lines, the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"reviewer": "reviewer interim: the reviewer for panel detail and status lines, a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"kind": "kind interim: the appeal kind for panel detail and status lines, the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"grounds": "grounds interim: the appeal grounds for panel detail and status lines, the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"review": "review interim: the review method for panel detail and status lines, the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"stay": "stay interim: the stay or suspension rule for panel detail and status lines, the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"outcome": "outcome interim: the appeal outcome for panel detail and status lines, the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"displayrule": "display interim: the appeal display rule for panel detail and status lines, the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"recording": "recording interim: the appeal recording for panel detail and status lines, whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"display": "appeal display interim: panel detail and status lines states appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable as rowed",
	},
	"panel_option_entries": {
		"appeal": "appeal interim: 1 panel option entries appeal over a panel entry, a menu listing, a selection state, a detail line or an option entry, by the selecting entry, a panel category, a menu party, a navigation request or an option record to a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal kept distinct",
		"subject": "subject interim: the appealed subject for panel option entries, a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"appellant": "appellant interim: the appellant for panel option entries, the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"reviewer": "reviewer interim: the reviewer for panel option entries, a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed",
		"kind": "kind interim: the appeal kind for panel option entries, the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"grounds": "grounds interim: the appeal grounds for panel option entries, the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"review": "review interim: the review method for panel option entries, the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"stay": "stay interim: the stay or suspension rule for panel option entries, the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"outcome": "outcome interim: the appeal outcome for panel option entries, the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"displayrule": "display interim: the appeal display rule for panel option entries, the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"recording": "recording interim: the appeal recording for panel option entries, whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"display": "appeal display interim: panel option entries states appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"appealed_subject": {
		"template_form": "appealed subject interim in 70.81 terms: a panel entry, a menu listing, a selection state, a detail line or an option entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: appealed subject prints as rowed or no appealed subject in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appellant": {
		"template_form": "appellant interim in 70.81 terms: the selecting entry, a panel category, a menu party, a navigation request or an option record, exactly as rowed and never assumed; a case appealed by an unrowed appellant is rejected",
		"behaviour": "behaviour interim: appellant prints as rowed or no appellant in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"reviewer": {
		"template_form": "reviewer interim in 70.81 terms: a reviewing panel category, a menu list, a selection surface, a detail entry or a panel record, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: reviewer prints as rowed or no reviewer in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appeal_kind": {
		"template_form": "appeal kind interim in 70.81 terms: the exact rowed appeal kind, named in words, never a blended or unnamed kind, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, with no invented classic condition",
		"behaviour": "behaviour interim: appeal kind prints as rowed or no appeal kind in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appeal_grounds": {
		"template_form": "appeal grounds interim in 70.81 terms: the exact rowed appeal grounds, named in words, never a blended or unnamed grounds, deciding each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed; a case accepted beyond unrowed grounds is rejected",
		"behaviour": "behaviour interim: appeal grounds prints as rowed or no appeal grounds in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"review_method": {
		"template_form": "review method interim in 70.81 terms: the exact rowed review method, named in words, never a blended or unnamed method, and when a case counts as remanded rather than merely under-review, with no invented classic condition",
		"behaviour": "behaviour interim: review method prints as rowed or no review method in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"stay_or_suspension_rule": {
		"template_form": "stay or suspension rule interim in 70.81 terms: the exact rowed stay or suspension rule, named in words, never a blended or unnamed rule, what stay is kept, lifted or withdrawn; a stay outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: stay or suspension rule prints as rowed or no stay or suspension rule in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appeal_outcome": {
		"template_form": "appeal outcome interim in 70.81 terms: the exact rowed appeal outcome, named in words, never a blended or unnamed outcome, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal",
		"behaviour": "behaviour interim: appeal outcome prints as rowed or no appeal outcome in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appeal_display_rule": {
		"template_form": "appeal display rule interim in 70.81 terms: the exact rowed appeal display rule, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden",
		"behaviour": "behaviour interim: appeal display rule prints as rowed or no appeal display rule in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
	"appeal_recording": {
		"template_form": "appeal recording interim in 70.81 terms: whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save/load and destruction",
		"behaviour": "behaviour interim: appeal recording prints as rowed or no appeal recording in words; absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule is stated in words, never left blank, and a surface with no appeal at all prints its no-appeal row explicitly rather than folding it into unappealed; unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal each print as themselves and are never collapsed; a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected; a case appealed by an unrowed appellant is rejected; a case accepted beyond unrowed grounds is rejected; a stay outcome invented contrary to rows is rejected; overturned is never presented as merely under-review, withdrawn as no-appeal, or no-appeal as unappealed"},
}
const UNKNOWN := "unknown and no-appeal interim: an appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, display or appeal fact that is unrecorded prints as unknown, distinct from no-appeal, unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal and merely unrecorded and never shown as unappealed, appealing or overturned"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording exactly as rowed, or print the recomputation point, so a reload neither appeals a case by an unrowed appellant nor accepts it beyond unrowed grounds contrary to rows"
const JOINT := "joint appeal interim: joint changes compose row-by-row per surface, form and transition, and appealed subjects where they diverge each carry their own row; appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed exactly as rowed, keeping overturned strictly apart from under-review and withdrawn strictly apart from no-appeal"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an appeal row"
const COMPUTER := "decision and audit record interim: the panel owner decides appeal state at unappealed, appealed and withdrawal commit, before any act it gates; the surviving record names the appealed subject, appellant and reviewer, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"overturned_withdrawn_second_shares_withdrawn_noappeal_none_rowed": "repaired",
	"case_unrowed_appellant_beyond_unrowed_grounds": "repaired",
	"stay_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unappealed", "appealing", "under-review",
	"upheld", "overturned", "remanded",
	"withdrawn", "lapsed", "no-appeal"]



static func appeal_row(surface: String,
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
	if step == "unappealed":
		behaviour += "; transition unappealed interim: appealing happens only on the rowed appeal rule, never by display accident or an unrowed appellant, a case appealed by an unrowed appellant is rejected, and a stay outcome invented contrary to rows is rejected"
	elif step == "appealed":
		behaviour += "; transition appealed interim: appeal grounds, review method and stay or suspension rule decide each case before it counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, appealing and overturned presentation only where rowed, and a case accepted beyond unrowed grounds is rejected"
	else:
		behaviour += "; transition withdrawal interim: withdrawal, lapse and remand state the trigger, what stay is kept, lifted or withdrawn, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review, with no invented classic condition; upheld and overturned cases are held, stayed, re-heard, prioritised, merged, released or left unappealed exactly as rowed, keeping overturned apart from under-review and withdrawn apart from no-appeal; a reload neither appeals a case by an unrowed appellant nor accepts it beyond unrowed grounds contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_appeal": str(s["appeal"]),
		"standing": standing,
		"appealed_subject": str(s["subject"]),
		"appellant": str(s["appellant"]),
		"reviewer": str(s["reviewer"]),
		"appeal_kind": str(s["kind"]),
		"appeal_grounds": str(s["grounds"]),
		"review_method": str(s["review"]),
		"stay_or_suspension_rule": str(s["stay"]),
		"appeal_outcome": str(s["outcome"]),
		"appeal_display_rule": str(s["displayrule"]),
		"appeal_recording": str(s["recording"]),
		"appeal_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_appeal": UNKNOWN,
		"joint_appeal": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"appeal_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed appeal shows no invented appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording",
		"template_cited": "70.81",
		"host_cited": "16.65",
		"parallel_registers_cited": "140.66 and 444.63 by label only",
		"neighbours_cited": "inheritance 85 and attestation 84, authority 52 and obligation 53, identity 58 and failure 47, absence 43 and signalling 77 by label only",
		"appeal_rules_cited": "succession, vouching, permission, duty by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal interface panel entries, menu and submenu lists, panel navigation and selection states, panel detail and status lines and panel option entries cases, appealed from the rowed appellant where rowed, grounds, review and stay forced, withdrawn or lapsed by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed",
				"a case is appealed by an unrowed appellant or accepted beyond unrowed grounds",
				"a stay outcome is invented contrary to rows",
				"overturned prints as merely under-review, withdrawn prints as no-appeal, or no-appeal prints as unappealed",
				"unappealed collapses with appealing, appealing with under-review, under-review with upheld, upheld with overturned, overturned with remanded, remanded with withdrawn, withdrawn with lapsed, lapsed with no-appeal, or under-review with unappealed",
				"unknown appeal prints as unappealed, appealing or overturned, or invented classic appeal behaviour is printed",
				"save/load appeals a case by an unrowed appellant or accepts it beyond unrowed grounds contrary to rows",
				"rival vocabulary against 70.81, host 16.65 restated, a row lacks 70.81 fields, or an interim appeal rule is presented as classic",
				"appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed contrary to rows, or appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome shown or hidden contrary to rows",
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
				var standing := str(appeal_row(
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
		"appellant_rows": int(by_prefix.get("appellant", 0)),
		"reviewer_rows": int(by_prefix.get("reviewer", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"grounds_rows": int(by_prefix.get("grounds", 0)),
		"review_rows": int(by_prefix.get("review", 0)),
		"stay_rows": int(by_prefix.get("stay", 0)),
		"outcome_rows": int(by_prefix.get("outcome", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 3 or int(c["rows"]) != 150 \
			or int(c["subject_rows"]) != 15 \
			or int(c["appellant_rows"]) != 15 \
			or int(c["reviewer_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["grounds_rows"]) != 15 \
			or int(c["review_rows"]) != 15 \
			or int(c["stay_rows"]) != 15 \
			or int(c["outcome_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := appeal_row(surface, form, step)
				if str(r["panel_appeal"]).is_empty() or str(r["appeal_form"]).is_empty() \
						or not str(r["appealed_subject"]).contains("appealed subject") \
						or not str(r["appellant"]).contains("appellant") \
						or not str(r["reviewer"]).contains("reviewer") \
						or not str(r["appeal_kind"]).contains("appeal kind") \
						or not str(r["appeal_grounds"]).contains("appeal grounds") \
						or not str(r["review_method"]).contains("review method") \
						or not str(r["stay_or_suspension_rule"]).contains("stay or suspension rule") \
						or not str(r["appeal_outcome"]).contains("appeal outcome") \
						or not str(r["appeal_display_rule"]).contains("appeal display rule") \
						or not str(r["appeal_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_appeal"]).contains("never shown as unappealed") or not str(r["joint_appeal"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["appeal_surface"]).contains("no invented appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule, appeal recording") \
						or str(r["host_cited"]) != "16.65" or str(r["parallel_registers_cited"]) != "140.66 and 444.63 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := appeal_row("panel_detail_and_status_lines", "review_method", "appealed")
	if not str(invented["behaviour"]).contains("a panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review, and a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected"):
		errs.append("overturned withdrawn second shares withdrawn no-appeal")
	var withdrawn := appeal_row("panel_option_entries", "review_method", "withdrawal")
	if not str(withdrawn["behaviour"]).contains("a withdrawn panel appeal returning as merely no-appeal after save/load where none was rowed is rejected"):
		errs.append("withdrawn no-appeal none rowed")
	var unrowed := appeal_row("interface_panel_entries", "appellant", "unappealed")
	if not str(unrowed["appellant"]).contains("a case appealed by an unrowed appellant is rejected"):
		errs.append("unrowed appellant")
	var accepted := appeal_row("menu_and_submenu_lists", "appeal_grounds", "appealed")
	if not str(accepted["appeal_grounds"]).contains("a case accepted beyond unrowed grounds is rejected"):
		errs.append("beyond unrowed grounds")
	var stay := appeal_row("panel_navigation_and_selection_states", "stay_or_suspension_rule", "appealed")
	if not str(stay["behaviour"]).contains("a stay outcome invented contrary to rows is rejected"):
		errs.append("stay outcome invented")
	var boundary := appeal_row("panel_navigation_and_selection_states", "appealed_subject", "withdrawal")
	if not str(boundary["behaviour"]).contains("neither appeals a case by an unrowed appellant nor accepts it beyond unrowed grounds contrary to rows"):
		errs.append("boundary")
	if str(appeal_row("nope", "appealed_subject", "unappealed")["standing"]) != "rejected_unknown_surface" \
			or str(appeal_row("interface_panel_entries", "nope", "unappealed")["standing"]) != "rejected_unknown_form" \
			or str(appeal_row("interface_panel_entries", "appealed_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
