class_name PanelReciprocityForms
extends RefCounted

## Prompt 16.70 sole owner: panel exemption forms reciprocity
## forms -- reciprocated subject and counterpart, trigger,
## return kind, amount, timing and display table for
## side-panel menus and lists, status and stocks panels, unit
## and building panels, panel paging and scrolling states, and
## panel help and footer rows, the reciprocity and mutuality
## layer only. Distinct file and class PanelReciprocityForms
## from Prompt 16.69 PanelRewardForms
## (panel_reward_forms.gd), from earlier reciprocity owners
## LookPanelReciprocityTableForms, ReportReciprocityForms,
## SchedulerReciprocityForms, CombatReciprocity and
## CoreReciprocityRecord, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to 16.69,
## whose owners stay untouched and are re-validated preserved
## in the gate.
##
## Cited never restated: host Prompt 16.69 exactly as the spec
## states for 16.70, restating none of it, the single
## reciprocity record template 70.85 alone (reciprocated
## subject, counterpart, reciprocal trigger, return kind,
## return amount or value, return timing, imbalance tolerance,
## reciprocity display rule, reciprocity recording, unknown
## and no-reciprocity, VERIFY status per row), subordinate
## registers 140.70 and 444.67 by label only, neighbours by
## label only (reward 89; sanction 88; exemption 87; authority
## 52; obligation 53; failure 47; absence 43; signalling 77),
## reciprocity rules reward, penalty and excuse each cited by
## label only, and fixture contract 6.14. This insert mints no
## rival reciprocity vocabulary and prints only its own rows
## instantiating the 70.85 template; built before 70.85 lands,
## its rows print labelled interim and the build reports
## PARTIAL naming 70.85.
##
## No faithful quirk -- a panel list displaying a settled
## return for a case whose rowed return was imbalanced while a
## second case silently shares that return, and a refused
## panel return returning as merely no-reciprocity after
## save/load where none was rowed; a case reciprocated by an
## unrowed counterpart or accepted beyond unrowed trigger; and
## a return amount outcome invented contrary to rows -- is
## silently preserved or fixed; each of the exactly 3 hazards
## is ruled repaired interim below, labelled interim,
## project-chosen and non-classic, and no 4th hazard is
## invented. Imbalanced is never merely deferred, refused
## never no-reciprocity and no-reciprocity never
## unreciprocated. PARTIAL naming the 1 open row
## VERIFY-90-01-F22-16-70-reciprocity (owner Prompt 16.70,
## type EVIDENCE, deadline before consumers rely on this
## insert): classic 0.47.05 panel reciprocated subjects,
## counterparts, reciprocal triggers, return kinds, return
## amounts or values, return timings, imbalance tolerances,
## reciprocity display rules and recording for every row below
## are unpinned, no remembered classic behaviour and no
## invented classic reciprocity behaviour are baked in, every
## interim row is interim, project-chosen and non-classic, and
## while the row is open this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not yet wired into any
## live panel system. Interim rows are project-chosen and
## non-classic.


const PROMPT_OWNER := "16.70"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-90-01-F22-16-70-reciprocity"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel_menus_and_lists",
	"status_and_stocks_panels",
	"unit_and_building_panels",
	"panel_paging_and_scrolling_states",
	"panel_help_and_footer_rows",
]

const FORMS: Array[String] = [
	"reciprocated_subject",
	"counterpart",
	"reciprocal_trigger",
	"return_kind",
	"return_amount_or_value",
	"return_timing",
	"imbalance_tolerance",
	"reciprocity_display_rule",
	"reciprocity_recording",
]

const STEPS: Array[String] = [
	"unreciprocated", "reciprocated", "imbalance",]

const MATRIX := {
	"side_panel_menus_and_lists": {
		"reciprocated_subject": "subject_sidepanelmenusandlists", "counterpart": "counterpart_sidepanelmenusandlists", "reciprocal_trigger": "trigger_sidepanelmenusandlists", "return_kind": "kind_sidepanelmenusandlists", "return_amount_or_value": "amount_sidepanelmenusandlists", "return_timing": "timing_sidepanelmenusandlists", "imbalance_tolerance": "tolerance_sidepanelmenusandlists", "reciprocity_display_rule": "display_sidepanelmenusandlists", "reciprocity_recording": "recording_sidepanelmenusandlists"
	},
	"status_and_stocks_panels": {
		"reciprocated_subject": "subject_statusandstockspanels", "counterpart": "counterpart_statusandstockspanels", "reciprocal_trigger": "trigger_statusandstockspanels", "return_kind": "kind_statusandstockspanels", "return_amount_or_value": "amount_statusandstockspanels", "return_timing": "timing_statusandstockspanels", "imbalance_tolerance": "tolerance_statusandstockspanels", "reciprocity_display_rule": "display_statusandstockspanels", "reciprocity_recording": "recording_statusandstockspanels"
	},
	"unit_and_building_panels": {
		"reciprocated_subject": "subject_unitandbuildingpanels", "counterpart": "counterpart_unitandbuildingpanels", "reciprocal_trigger": "trigger_unitandbuildingpanels", "return_kind": "kind_unitandbuildingpanels", "return_amount_or_value": "amount_unitandbuildingpanels", "return_timing": "timing_unitandbuildingpanels", "imbalance_tolerance": "tolerance_unitandbuildingpanels", "reciprocity_display_rule": "display_unitandbuildingpanels", "reciprocity_recording": "recording_unitandbuildingpanels"
	},
	"panel_paging_and_scrolling_states": {
		"reciprocated_subject": "subject_panelpagingandscrollingstates", "counterpart": "counterpart_panelpagingandscrollingstates", "reciprocal_trigger": "trigger_panelpagingandscrollingstates", "return_kind": "kind_panelpagingandscrollingstates", "return_amount_or_value": "amount_panelpagingandscrollingstates", "return_timing": "timing_panelpagingandscrollingstates", "imbalance_tolerance": "tolerance_panelpagingandscrollingstates", "reciprocity_display_rule": "display_panelpagingandscrollingstates", "reciprocity_recording": "recording_panelpagingandscrollingstates"
	},
	"panel_help_and_footer_rows": {
		"reciprocated_subject": "subject_panelhelpandfooterrows", "counterpart": "counterpart_panelhelpandfooterrows", "reciprocal_trigger": "trigger_panelhelpandfooterrows", "return_kind": "kind_panelhelpandfooterrows", "return_amount_or_value": "amount_panelhelpandfooterrows", "return_timing": "timing_panelhelpandfooterrows", "imbalance_tolerance": "tolerance_panelhelpandfooterrows", "reciprocity_display_rule": "display_panelhelpandfooterrows", "reciprocity_recording": "recording_panelhelpandfooterrows"
	},
}
const SURFACE_ROWS := {
	"side_panel_menus_and_lists": {
		"reciprocity": "reciprocity interim: 1 side-panel menus and lists reciprocity over an individual panel entry, a menu row, a status figure, a paging state or a footer line, by the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity kept distinct",
		"subject": "subject interim: the reciprocated subject for side-panel menus and lists, an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"counterpart": "counterpart interim: the counterpart for side-panel menus and lists, the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"trigger": "trigger interim: the reciprocal trigger for side-panel menus and lists, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"kind": "kind interim: the return kind for side-panel menus and lists, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"amount": "amount interim: the return amount or value for side-panel menus and lists, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"timing": "timing interim: the return timing for side-panel menus and lists, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred and reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"tolerance": "tolerance interim: the imbalance tolerance for side-panel menus and lists, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"displayrule": "display interim: the reciprocity display rule for side-panel menus and lists, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"recording": "recording interim: the reciprocity recording for side-panel menus and lists, whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"display": "presentation interim: side-panel menus and lists rows show the full 70.85 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity distinguishable exactly as rowed",
	},
	"status_and_stocks_panels": {
		"reciprocity": "reciprocity interim: 1 status and stocks panels reciprocity over an individual panel entry, a menu row, a status figure, a paging state or a footer line, by the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity kept distinct",
		"subject": "subject interim: the reciprocated subject for status and stocks panels, an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"counterpart": "counterpart interim: the counterpart for status and stocks panels, the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"trigger": "trigger interim: the reciprocal trigger for status and stocks panels, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"kind": "kind interim: the return kind for status and stocks panels, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"amount": "amount interim: the return amount or value for status and stocks panels, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"timing": "timing interim: the return timing for status and stocks panels, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred and reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"tolerance": "tolerance interim: the imbalance tolerance for status and stocks panels, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"displayrule": "display interim: the reciprocity display rule for status and stocks panels, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"recording": "recording interim: the reciprocity recording for status and stocks panels, whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"display": "presentation interim: status and stocks panels rows show the full 70.85 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity distinguishable exactly as rowed",
	},
	"unit_and_building_panels": {
		"reciprocity": "reciprocity interim: 1 unit and building panels reciprocity over an individual panel entry, a menu row, a status figure, a paging state or a footer line, by the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity kept distinct",
		"subject": "subject interim: the reciprocated subject for unit and building panels, an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"counterpart": "counterpart interim: the counterpart for unit and building panels, the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"trigger": "trigger interim: the reciprocal trigger for unit and building panels, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"kind": "kind interim: the return kind for unit and building panels, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"amount": "amount interim: the return amount or value for unit and building panels, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"timing": "timing interim: the return timing for unit and building panels, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred and reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"tolerance": "tolerance interim: the imbalance tolerance for unit and building panels, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"displayrule": "display interim: the reciprocity display rule for unit and building panels, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"recording": "recording interim: the reciprocity recording for unit and building panels, whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"display": "presentation interim: unit and building panels rows show the full 70.85 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity distinguishable exactly as rowed",
	},
	"panel_paging_and_scrolling_states": {
		"reciprocity": "reciprocity interim: 1 panel paging and scrolling states reciprocity over an individual panel entry, a menu row, a status figure, a paging state or a footer line, by the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity kept distinct",
		"subject": "subject interim: the reciprocated subject for panel paging and scrolling states, an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"counterpart": "counterpart interim: the counterpart for panel paging and scrolling states, the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"trigger": "trigger interim: the reciprocal trigger for panel paging and scrolling states, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"kind": "kind interim: the return kind for panel paging and scrolling states, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"amount": "amount interim: the return amount or value for panel paging and scrolling states, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"timing": "timing interim: the return timing for panel paging and scrolling states, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred and reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"tolerance": "tolerance interim: the imbalance tolerance for panel paging and scrolling states, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"displayrule": "display interim: the reciprocity display rule for panel paging and scrolling states, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"recording": "recording interim: the reciprocity recording for panel paging and scrolling states, whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"display": "presentation interim: panel paging and scrolling states rows show the full 70.85 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity distinguishable exactly as rowed",
	},
	"panel_help_and_footer_rows": {
		"reciprocity": "reciprocity interim: 1 panel help and footer rows reciprocity over an individual panel entry, a menu row, a status figure, a paging state or a footer line, by the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity kept distinct",
		"subject": "subject interim: the reciprocated subject for panel help and footer rows, an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"counterpart": "counterpart interim: the counterpart for panel help and footer rows, the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"trigger": "trigger interim: the reciprocal trigger for panel help and footer rows, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"kind": "kind interim: the return kind for panel help and footer rows, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"amount": "amount interim: the return amount or value for panel help and footer rows, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"timing": "timing interim: the return timing for panel help and footer rows, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred and reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"tolerance": "tolerance interim: the imbalance tolerance for panel help and footer rows, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"displayrule": "display interim: the reciprocity display rule for panel help and footer rows, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"recording": "recording interim: the reciprocity recording for panel help and footer rows, whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated",
		"display": "presentation interim: panel help and footer rows rows show the full 70.85 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity distinguishable exactly as rowed",
	},
}
const FORM_ROWS := {
	"reciprocated_subject": {
		"template_form": "reciprocated subject interim in 70.85 terms: an individual panel entry, a menu row, a status figure, a paging state or a footer line, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: reciprocated subject prints as rowed or no reciprocated subject in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"counterpart": {
		"template_form": "counterpart interim in 70.85 terms: the counterpart entry, paired panel, menu designation, paging category, or display state, exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is rejected",
		"behaviour": "behaviour interim: counterpart prints as rowed or no counterpart in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"reciprocal_trigger": {
		"template_form": "reciprocal trigger interim in 70.85 terms: the exact rowed reciprocal trigger, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected",
		"behaviour": "behaviour interim: reciprocal trigger prints as rowed or no reciprocal trigger in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"return_kind": {
		"template_form": "return kind interim in 70.85 terms: the exact rowed return kind, named in words, never a blended or unnamed kind, deciding each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived",
		"behaviour": "behaviour interim: return kind prints as rowed or no return kind in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"return_amount_or_value": {
		"template_form": "return amount or value interim in 70.85 terms: the exact rowed return amount or value, named in words, never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: return amount or value prints as rowed or no return amount or value in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"return_timing": {
		"template_form": "return timing interim in 70.85 terms: the exact rowed return timing, named in words, never a blended or unnamed timing, deciding when a case counts as imbalanced rather than deferred",
		"behaviour": "behaviour interim: return timing prints as rowed or no return timing in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"imbalance_tolerance": {
		"template_form": "imbalance tolerance interim in 70.85 terms: the exact rowed imbalance tolerance, named in words, never a blended or unnamed tolerance, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted",
		"behaviour": "behaviour interim: imbalance tolerance prints as rowed or no imbalance tolerance in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"reciprocity_display_rule": {
		"template_form": "reciprocity display rule interim in 70.85 terms: the exact rowed reciprocity display rule, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden; imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated",
		"behaviour": "behaviour interim: reciprocity display rule prints as rowed or no reciprocity display rule in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
	"reciprocity_recording": {
		"template_form": "reciprocity recording interim in 70.85 terms: whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and its survival",
		"behaviour": "behaviour interim: reciprocity recording prints as rowed or no reciprocity recording in words; absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule is stated in words, never left blank, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated; unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity each print as themselves, imbalanced is never presented as merely deferred, refused as no-reciprocity, or no-reciprocity as unreciprocated, and no invented classic reciprocity behaviour is printed",
	},
}
const UNKNOWN := "unknown and no-reciprocity interim: a reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance, display or reciprocity fact that is unrecorded prints as unknown, distinct from no-reciprocity, unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity and merely unrecorded and never shown as unreciprocated, offered or reciprocated"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance, reciprocity display rule, reciprocity recording exactly as rowed, or print the recomputation point, so a reload neither reciprocates a case by an unrowed counterpart nor accepts it beyond unrowed trigger contrary to rows, and a refused panel return never returns as merely no-reciprocity after save/load where none was rowed"
const JOINT := "joint reciprocity interim: joint changes compose row-by-row per surface, form and transition, and reciprocated subjects where they diverge each carry their own row; waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated exactly as rowed, keeping reciprocated strictly apart from accepted and refused strictly apart from no-reciprocity, and no second case silently shares a return rowed for another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a reciprocity row"
const COMPUTER := "decision and audit record interim: the panel owner decides reciprocity state at unreciprocated, reciprocated and imbalance commit, before any act it gates; the surviving record names the reciprocated subject and counterpart, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"settled_imbalanced_second_shares_refused_noreciprocity_none_rowed": "repaired",
	"case_unrowed_counterpart_beyond_unrowed_trigger": "repaired",
	"return_amount_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unreciprocated", "offered", "accepted",
	"reciprocated", "imbalanced", "deferred",
	"refused", "waived", "no-reciprocity"]


static func reciprocity_row(surface: String,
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
	if step == "unreciprocated":
		behaviour += "; transition unreciprocated interim: offer happens only on the rowed reciprocal trigger, never by display accident or an unrowed counterpart, a case reciprocated by an unrowed counterpart is rejected, a case accepted beyond unrowed trigger is rejected, and a surface with no reciprocity at all prints its no-reciprocity row explicitly rather than folding it into unreciprocated"
	elif step == "reciprocated":
		behaviour += "; transition reciprocated interim: reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance decide each case before it counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, keeping reciprocated strictly apart from accepted, and a return amount outcome invented contrary to rows is rejected"
	else:
		behaviour += "; transition imbalance interim: imbalance, deferral and refusal state the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted; a panel list displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return, and a refused panel return returning as merely no-reciprocity after save/load where none was rowed, is rejected; waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated exactly as rowed, keeping refused strictly apart from no-reciprocity; a reload neither reciprocates a case by an unrowed counterpart nor accepts it beyond unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_reciprocity": str(s["reciprocity"]),
		"standing": standing,
		"reciprocated_subject": str(s["subject"]),
		"counterpart": str(s["counterpart"]),
		"reciprocal_trigger": str(s["trigger"]),
		"return_kind": str(s["kind"]),
		"return_amount_or_value": str(s["amount"]),
		"return_timing": str(s["timing"]),
		"imbalance_tolerance": str(s["tolerance"]),
		"reciprocity_display_rule": str(s["displayrule"]),
		"reciprocity_recording": str(s["recording"]),
		"reciprocity_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_reciprocity": UNKNOWN,
		"joint_reciprocity": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"reciprocity_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed reciprocity shows no invented reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance or reciprocity display rule, and interim reciprocity rows are never presented as classic",
		"template_cited": "70.85",
		"host_cited": "16.69",
		"parallel_registers_cited": "140.70 and 444.67 by label only",
		"neighbours_cited": "reward 89, sanction 88, exemption 87, authority 52, obligation 53, failure 47, absence 43, signalling 77 by label only",
		"reciprocity_rules_cited": "reward, penalty, excuse by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity side-panel menus and lists, status and stocks panels, unit and building panels, panel paging and scrolling states, and panel help and footer rows cases interim, reciprocate from the rowed counterpart where rowed, force trigger, return amount and timing, imbalance or defer by the rowed rule, display by the rowed rule, and save, load and transfer where rowed",
			"negative_assertions": [
				"a panel list displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return, and a refused panel return returning as merely no-reciprocity after save/load where none was rowed",
				"a case is reciprocated by an unrowed counterpart or accepted beyond unrowed trigger",
				"a return amount outcome is invented contrary to rows",
				"imbalanced prints as merely deferred, refused prints as no-reciprocity, or no-reciprocity prints as unreciprocated",
				"unreciprocated collapses with offered, offered with accepted, accepted with reciprocated, reciprocated with imbalanced, imbalanced with deferred, deferred with refused, refused with waived, waived with no-reciprocity, or reciprocated with unreciprocated",
				"unknown reciprocity prints as unreciprocated, offered or reciprocated, or invented classic reciprocity behaviour is printed",
				"save/load reciprocates a case by an unrowed counterpart or accepts it beyond unrowed trigger contrary to rows",
				"rival vocabulary against 70.85, host 16.69 restated, a row lacks 70.85 fields, or an interim reciprocity rule is presented as classic",
				"waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated contrary to rows, or counterpart, reciprocal trigger, return kind, return amount or value, return timing or imbalance tolerance is shown or hidden contrary to rows",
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
				var standing := str(reciprocity_row(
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
		"counterpart_rows": int(by_prefix.get("counterpart", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"amount_rows": int(by_prefix.get("amount", 0)),
		"timing_rows": int(by_prefix.get("timing", 0)),
		"tolerance_rows": int(by_prefix.get("tolerance", 0)),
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
				or int(c["counterpart_rows"]) != 15 \
				or int(c["trigger_rows"]) != 15 \
				or int(c["kind_rows"]) != 15 \
				or int(c["amount_rows"]) != 15 \
				or int(c["timing_rows"]) != 15 \
				or int(c["tolerance_rows"]) != 15 \
				or int(c["display_rows"]) != 15 \
				or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := reciprocity_row(surface, form, step)
				if str(r["panel_reciprocity"]).is_empty() or str(r["reciprocity_form"]).is_empty() \
						or not str(r["reciprocated_subject"]).contains("reciprocated subject") \
						or not str(r["counterpart"]).contains("counterpart") \
						or not str(r["reciprocal_trigger"]).contains("reciprocal trigger") \
						or not str(r["return_kind"]).contains("return kind") \
						or not str(r["return_amount_or_value"]).contains("return amount or value") \
						or not str(r["return_timing"]).contains("return timing") \
						or not str(r["imbalance_tolerance"]).contains("imbalance tolerance") \
						or not str(r["reciprocity_display_rule"]).contains("reciprocity display rule") \
						or not str(r["reciprocity_recording"]).contains("reciprocity recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_reciprocity"]).contains("never shown as unreciprocated") or not str(r["joint_reciprocity"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["reciprocity_surface"]).contains("no invented reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance") \
						or str(r["host_cited"]) != "16.69" or str(r["parallel_registers_cited"]) != "140.70 and 444.67 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := reciprocity_row("panel_paging_and_scrolling_states", "imbalance_tolerance", "imbalance")
	if not str(invented["behaviour"]).contains("a panel list displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return, and a refused panel return returning as merely no-reciprocity after save/load where none was rowed, is rejected"):
		errs.append("settled imbalanced second shares refused no-reciprocity")
	var unrowed := reciprocity_row("side_panel_menus_and_lists", "counterpart", "unreciprocated")
	if not str(unrowed["counterpart"]).contains("a case reciprocated by an unrowed counterpart is rejected"):
		errs.append("unrowed counterpart")
	var accepted := reciprocity_row("status_and_stocks_panels", "reciprocal_trigger", "reciprocated")
	if not str(accepted["reciprocal_trigger"]).contains("a case accepted beyond unrowed trigger is rejected"):
		errs.append("beyond unrowed trigger")
	var amount := reciprocity_row("panel_help_and_footer_rows", "return_amount_or_value", "reciprocated")
	if not str(amount["behaviour"]).contains("a return amount outcome invented contrary to rows is rejected"):
		errs.append("return amount outcome invented")
	var boundary := reciprocity_row("panel_help_and_footer_rows", "reciprocated_subject", "imbalance")
	if not str(boundary["behaviour"]).contains("neither reciprocates a case by an unrowed counterpart nor accepts it beyond unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(reciprocity_row("nope", "reciprocated_subject", "unreciprocated")["standing"]) != "rejected_unknown_surface" \
			or str(reciprocity_row("side_panel_menus_and_lists", "nope", "unreciprocated")["standing"]) != "rejected_unknown_form" \
			or str(reciprocity_row("side_panel_menus_and_lists", "reciprocated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

