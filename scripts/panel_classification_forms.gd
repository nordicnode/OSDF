class_name PanelClassificationForms
extends RefCounted

## Prompt 16.55 sole owner: panel classification forms --
## classified subject and class source, assignment,
## reclassification trigger, overlapping-class handling
## and display table for side panel, menu panel, status
## panel, list panel, detail panel and panel entry row
## surfaces, the classification and typing layer only.
## Distinct file and class PanelClassificationForms from
## Prompt 16.54 PanelNamingForms
## (panel_naming_forms.gd), from earlier classification
## owners LookPanelClassificationTableForms,
## ReportClassificationForms,
## SchedulerClassificationForms and CombatClassification,
## which stay untouched and are re-validated preserved in
## the gate where they expose validate, and from every
## earlier panel owner 16 to 16.54 named in those files
## and their predecessors, whose owners stay untouched
## and are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.54 exactly as the
## spec states for 16.55, the single classification
## record template 70.70 (classified subject, class
## source, class kind
## (single/multiple/overlapping/excluded/none), class
## assignment rule, reclassification trigger,
## overlapping-class handling, class display rule, class
## recording, unknown and no-class, VERIFY status per
## row), subordinate registers 140.55 and 444.52 by label
## only, neighbours by label only (naming 74 and
## partitioning 72 for label and division; equivalence 49
## and selection 50 for sameness and choice; granularity
## 63 and measurement 36 for class resolution and
## threshold basis; failure 47 and absence 43 for overlap
## and no-class handling; correspondence 62 for class
## mapping), and fixture contract 6.14. This insert mints
## no rival classification vocabulary and prints only its
## own rows instantiating the 70.70 template; built
## before 70.70 lands, its rows print labelled interim
## and the build reports PARTIAL naming 70.70.
##
## No faithful quirk -- a panel surface displaying an
## invented single class for a subject whose rowed class
## was multiple while an overlapping subject silently
## shares that class, and a reclassified subject
## reverting to its former class after save/load where
## the rowed trigger had already fired; a class assigned
## from an unrowed source or reclassified without its
## rowed trigger; and excluded invented contrary to rows
## -- is silently preserved or fixed; each of the exactly
## 3 hazards is ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and no 4th
## hazard is invented. PARTIAL naming the 1 open row
## VERIFY-75-01-F22-16-55-classification (owner Prompt
## 16.55, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel classified
## subjects, class sources, class kinds, class assignment
## rules, reclassification triggers, overlapping-class
## handling, class display rules and recording for every
## row below are unpinned, no remembered classic
## behaviour and no invented classic classification
## behaviour are baked in, every interim row is interim,
## project-chosen and non-classic, and while the row is
## open this prompt and its consumers report PARTIAL
## naming it, never pass. Owner not yet wired into any
## live panel system. Interim rows are project-chosen
## and non-classic.

const PROMPT_OWNER := "16.55"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-75-01-F22-16-55-classification"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel",
	"menu_panel",
	"status_panel",
	"list_panel",
	"detail_panel",
	"panel_entry_row",
]

const FORMS: Array[String] = [
	"classified_subject",
	"class_source",
	"class_kind",
	"class_assignment_rule",
	"reclassification_trigger",
	"overlapping_class_handling",
	"class_display_rule",
	"class_recording",
]

const STEPS: Array[String] = [
	"classify", "assign", "reclassify", "overlap",]

const MATRIX := {
	"side_panel": {
		"classified_subject": "subject_sidepanel", "class_source": "source_sidepanel", "class_kind": "kind_sidepanel", "class_assignment_rule": "assignment_sidepanel", "reclassification_trigger": "reclassification_sidepanel", "overlapping_class_handling": "overlapping_sidepanel", "class_display_rule": "display_sidepanel", "class_recording": "recording_sidepanel"
	},
	"menu_panel": {
		"classified_subject": "subject_menupanel", "class_source": "source_menupanel", "class_kind": "kind_menupanel", "class_assignment_rule": "assignment_menupanel", "reclassification_trigger": "reclassification_menupanel", "overlapping_class_handling": "overlapping_menupanel", "class_display_rule": "display_menupanel", "class_recording": "recording_menupanel"
	},
	"status_panel": {
		"classified_subject": "subject_statuspanel", "class_source": "source_statuspanel", "class_kind": "kind_statuspanel", "class_assignment_rule": "assignment_statuspanel", "reclassification_trigger": "reclassification_statuspanel", "overlapping_class_handling": "overlapping_statuspanel", "class_display_rule": "display_statuspanel", "class_recording": "recording_statuspanel"
	},
	"list_panel": {
		"classified_subject": "subject_listpanel", "class_source": "source_listpanel", "class_kind": "kind_listpanel", "class_assignment_rule": "assignment_listpanel", "reclassification_trigger": "reclassification_listpanel", "overlapping_class_handling": "overlapping_listpanel", "class_display_rule": "display_listpanel", "class_recording": "recording_listpanel"
	},
	"detail_panel": {
		"classified_subject": "subject_detailpanel", "class_source": "source_detailpanel", "class_kind": "kind_detailpanel", "class_assignment_rule": "assignment_detailpanel", "reclassification_trigger": "reclassification_detailpanel", "overlapping_class_handling": "overlapping_detailpanel", "class_display_rule": "display_detailpanel", "class_recording": "recording_detailpanel"
	},
	"panel_entry_row": {
		"classified_subject": "subject_panelentryrow", "class_source": "source_panelentryrow", "class_kind": "kind_panelentryrow", "class_assignment_rule": "assignment_panelentryrow", "reclassification_trigger": "reclassification_panelentryrow", "overlapping_class_handling": "overlapping_panelentryrow", "class_display_rule": "display_panelentryrow", "class_recording": "recording_panelentryrow"
	},
}
const SURFACE_ROWS := {
	"side_panel": {
		"classification": "classification interim: 1 side panel classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a panel classified among side panel surfaces by its rowed interface mode, overlapping classes handled only by the rowed overlapping-class handling and never by display accident",
		"subject": "subject interim: the classified subject for side panel, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for side panel, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for side panel, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for side panel, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for side panel, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for side panel, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for side panel, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for side panel, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: side panel states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
	"menu_panel": {
		"classification": "classification interim: 1 menu panel classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a menu entry classified among menu panel surfaces by its rowed panel definition, single or multiple only where rowed",
		"subject": "subject interim: the classified subject for menu panel, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for menu panel, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for menu panel, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for menu panel, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for menu panel, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for menu panel, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for menu panel, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for menu panel, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: menu panel states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
	"status_panel": {
		"classification": "classification interim: 1 status panel classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a status entry classified among status panel surfaces by its rowed selection state, reclassified only past its rowed reclassification trigger",
		"subject": "subject interim: the classified subject for status panel, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for status panel, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for status panel, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for status panel, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for status panel, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for status panel, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for status panel, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for status panel, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: status panel states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
	"list_panel": {
		"classification": "classification interim: 1 list panel classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a list row classified among list panel surfaces by its rowed displayed record, an overlapping subject never silently sharing an invented single class where the rowed class was multiple",
		"subject": "subject interim: the classified subject for list panel, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for list panel, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for list panel, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for list panel, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for list panel, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for list panel, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for list panel, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for list panel, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: list panel states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
	"detail_panel": {
		"classification": "classification interim: 1 detail panel classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a panel entry classified among detail panel surfaces by its rowed generated grouping, an excluded class never displayed as assigned contrary to rows",
		"subject": "subject interim: the classified subject for detail panel, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for detail panel, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for detail panel, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for detail panel, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for detail panel, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for detail panel, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for detail panel, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for detail panel, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: detail panel states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
	"panel_entry_row": {
		"classification": "classification interim: 1 panel entry row classification over a panel, a panel entry, a menu entry, a status entry or a list row, covering a panel entry classified among panel entry rows by its rowed interface mode, single, multiple, overlapping, excluded and none exactly as rowed and never blended",
		"subject": "subject interim: the classified subject for panel entry row, a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, prints as rowed, or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified",
		"source": "source interim: the class source for panel entry row, interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, prints as rowed, or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected",
		"kind": "kind interim: the class kind (single/multiple/overlapping/excluded/none) for panel entry row, single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, prints as rowed, or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"assignment": "assignment interim: the class assignment rule for panel entry row, the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, prints as rowed, or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected",
		"reclassification": "reclassification interim: the reclassification trigger for panel entry row, the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected",
		"overlapping": "overlapping interim: the overlapping-class handling for panel entry row, the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, prints as rowed, or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the class display rule for panel entry row, the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected",
		"recording": "recording interim: the class recording for panel entry row, whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected",
		"display": "classification display interim: panel entry row states classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, prints as rowed; overlapping is never presented as unclassified, reclassified never as single, and no-class never as unclassified"
	},
}
const FORM_ROWS := {
	"classified_subject": {
		"template_form": "classified subject interim in 70.70 terms: a panel, a panel entry, a menu entry, a status entry or a list row, exactly as rowed and never assumed, distinct from class source",
		"behaviour": "behaviour interim: classified subject prints as rowed or no classified subject in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a classified subject invented contrary to rows is rejected, and no-class is never presented as unclassified; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"class_source": {
		"template_form": "class source interim in 70.70 terms: interface mode, panel definition, selection state, displayed record or a generated grouping, exactly as rowed and never assumed, what assignment rule and reclassification trigger decide each class before it counts as single, multiple, overlapping or excluded, distinct from class kind (single/multiple/overlapping/excluded/none)",
		"behaviour": "behaviour interim: class source prints as rowed or no class source in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class assigned from an unrowed source is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"class_kind": {
		"template_form": "class kind (single/multiple/overlapping/excluded/none) interim in 70.70 terms: single, multiple, overlapping, excluded or none, exactly as rowed, never a blended or unnamed kind, single or multiple presentation only where rowed, at its rowed class resolution and with its rowed overlapping outcome, distinct from class assignment rule",
		"behaviour": "behaviour interim: class kind (single/multiple/overlapping/excluded/none) prints as rowed or no class kind (single/multiple/overlapping/excluded/none) in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; a class kind (single/multiple/overlapping/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"class_assignment_rule": {
		"template_form": "class assignment rule interim in 70.70 terms: the exact rowed class assignment rule deciding each class before it counts as single, multiple, overlapping or excluded, at its rowed class resolution, and no other rule, distinct from reclassification trigger",
		"behaviour": "behaviour interim: class assignment rule prints as rowed or no class assignment rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; assignment invented contrary to rows is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"reclassification_trigger": {
		"template_form": "reclassification trigger interim in 70.70 terms: the exact rowed reclassification trigger deciding reclassified classes, never by display accident or an unrowed source, and no other trigger, distinct from overlapping-class handling",
		"behaviour": "behaviour interim: reclassification trigger prints as rowed or no reclassification trigger in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; reclassified without its rowed trigger is rejected, and reclassified presented as single is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"overlapping_class_handling": {
		"template_form": "overlapping-class handling interim in 70.70 terms: the exact rowed overlapping-class handling, the point past which a further class counts as overlapping rather than merely unclassified, exactly as rowed, distinct from class display rule",
		"behaviour": "behaviour interim: overlapping-class handling prints as rowed or no overlapping-class handling in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; overlapping-class handling invented contrary to rows is rejected, and a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"class_display_rule": {
		"template_form": "class display rule interim in 70.70 terms: the exact rowed class display rule, whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, with no invented classic display rule, distinct from class recording",
		"behaviour": "behaviour interim: class display rule prints as rowed or no class display rule in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; display invented contrary to rows is rejected, and an excluded class displayed as assigned contrary to rows is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
	"class_recording": {
		"template_form": "class recording interim in 70.70 terms: whether each classify, assign, reclassify and overlap event is recorded, where, and whether it survives save/load and destruction, distinct from classified subject",
		"behaviour": "behaviour interim: class recording prints as rowed or no class recording in words; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified; classify, assign, reclassify or overlap recorded contrary to rows is rejected; unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class each print as themselves"},
}

const UNKNOWN := "unknown and no-class interim: a classified subject, class source, class kind, class assignment rule, reclassification trigger, overlapping, display or reclassified fact that is unrecorded prints as unknown classification, distinct from no-class, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and merely unrecorded, and is never shown as unclassified, classified or single; absence of a classified subject, a class source, an assignment rule, a reclassification trigger or an overlapping-class rule is stated in words, never left blank; a surface with no class at all prints its no-class row explicitly rather than omitting the surface or folding it into unclassified"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and class recording exactly as rowed, or print the recomputation point, so a reload neither assigns a class from an unrowed source nor reclassifies without its rowed trigger contrary to rows, and a reclassified subject never reverts to its former class after save/load where the rowed trigger had already fired"
const JOINT := "joint classification interim: joint changes compose row-by-row per surface, form and transition, and classified subjects where they diverge each carry their own row; overlapping classes are held, returned, merged, released, excluded or left unclassified exactly as rowed, and single or multiple presentation occurs only where rowed, at its rowed class resolution and with its rowed overlapping outcome"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a classification"
const COMPUTER := "decision and audit record interim: the panel owner decides classification state at classify, assign, reclassify and overlap commit, before any act it gates; the surviving record names the classified subject, class source and class assignment rule and can be audited from the record alone"
const HAZARDS := {
	"invented_single_multiple_overlapping_shares_reclassified_reverts_former": "repaired",
	"class_unrowed_source_reclassified_without_trigger": "repaired",
	"excluded_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unclassified",
	"classified",
	"single",
	"multiple",
	"overlapping",
	"reclassified",
	"excluded",
	"ambiguous",
	"no_class",]


static func classification_row(surface: String,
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
	if step == "classify":
		behaviour += "; transition classify interim: classification happens only on the rowed classification rule, never by display accident or an unrowed source, a class assigned from an unrowed source is rejected, and excluded invented contrary to rows is rejected"
	elif step == "assign":
		behaviour += "; transition assign interim: assignment decides each class before it counts as single, multiple, overlapping or excluded, a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected, and no-class collapsed into unclassified is rejected"
	elif step == "reclassify":
		behaviour += "; transition reclassify interim: the reclassified class is held, returned, merged, released, excluded or left unclassified exactly as rowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected, and reclassified without its rowed trigger is rejected"
	else:
		behaviour += "; transition overlap interim: overlapping-class handling happens only past the rowed point past which a further class counts as overlapping rather than merely unclassified, stating what is kept and what is discarded, overlapping presented as unclassified is rejected, and save/load neither assigns a class from an unrowed source nor reclassifies without its rowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_classification": str(s["classification"]),
		"standing": standing,
		"classified_subject": str(s["subject"]),
		"class_source": str(s["source"]),
		"class_kind": str(s["kind"]),
		"class_assignment_rule": str(s["assignment"]),
		"reclassification_trigger": str(s["reclassification"]),
		"overlapping_class_handling": str(s["overlapping"]),
		"class_display_rule": str(s["displayrule"]),
		"class_recording": str(s["recording"]),
		"classification_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_class": UNKNOWN,
		"joint_classification": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"classification_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed classification shows no invented classified subject, class source, class assignment rule, reclassification trigger or overlapping-class handling, where a row grants no surface no surface prints and that absence is stated in words",
		"template_cited": "70.70",
		"host_cited": "16.54",
		"parallel_registers_cited": "140.55 and 444.52 by label only",
		"neighbours_cited": "naming 74 and partitioning 72, equivalence 49 and selection 50, granularity 63 and measurement 36, failure 47 and absence 43, correspondence 62 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class side panel, menu panel, status panel, list panel, detail panel and panel entry row surfaces, assigning classes by the rowed source where rowed, overlaps forced, reclassification past rowed triggers, display by the rowed rule, and save, load and transfer where rowed, asserting classified subject, class source, class kind (single/multiple/overlapping/excluded/none), class assignment rule, reclassification trigger, overlapping-class handling, class display rule and class recording interim",
			"negative_assertions": [
				"a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired",
				"a class is assigned from an unrowed source or reclassified without its rowed trigger",
				"excluded is invented contrary to rows",
				"overlapping prints as unclassified, reclassified prints as single, or no-class prints as unclassified",
				"unclassified collapses with classified, classified with single, single with multiple, multiple with overlapping, overlapping with reclassified, reclassified with excluded, excluded with ambiguous, ambiguous with no-class, or overlapping with unclassified",
				"unknown classification prints as unclassified, classified or single, or invented classic classification behaviour is printed",
				"save/load assigns a class from an unrowed source or reclassifies without its rowed trigger contrary to rows",
				"rival vocabulary against 70.70, host 16.54 restated, a row lacks 70.70 fields, or an interim classification rule is presented as classic",
				"overlapping classes are held, returned, merged, released, excluded or left unclassified contrary to rows, or class source, class kind, assignment rule or reclassification trigger is shown or hidden contrary to rows",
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
				var standing := str(classification_row(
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
		"source_rows": int(by_prefix.get("source", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"assignment_rows": int(by_prefix.get("assignment", 0)),
		"reclassification_rows": int(by_prefix.get("reclassification", 0)),
		"overlapping_rows": int(by_prefix.get("overlapping", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 8 or int(c["steps"]) != 4 or int(c["rows"]) != 192 \
			or int(c["subject_rows"]) != 24 \
			or int(c["source_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["assignment_rows"]) != 24 \
			or int(c["reclassification_rows"]) != 24 \
			or int(c["overlapping_rows"]) != 24 \
			or int(c["display_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := classification_row(surface, form, step)
				if  \
						str(r["panel_classification"]).is_empty() or str(r["classification_form"]).is_empty() \
					or not str(r["classified_subject"]).contains("classified") \
					or not str(r["class_source"]).contains("class source") \
					or not str(r["class_kind"]).contains("kind") \
					or not str(r["class_assignment_rule"]).contains("class assignment rule") \
					or not str(r["reclassification_trigger"]).contains("reclassification trigger") \
					or not str(r["overlapping_class_handling"]).contains("overlapping-class handling") \
					or not str(r["class_display_rule"]).contains("class display rule") \
					or not str(r["class_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_class"]).contains("never shown as unclassified") or not str(r["joint_classification"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["classification_surface"]).contains("no invented classified subject, class source, class assignment rule, reclassification trigger or overlapping-class handling") or str(r["template_cited"]) != "70.70" \
						or str(r["host_cited"]) != "16.54" or str(r["parallel_registers_cited"]) != "140.55 and 444.52 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := classification_row("list_panel", "overlapping_class_handling", "assign")
	if not str(invented["behaviour"]).contains("a panel surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class, and a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected"):
		errs.append("invented single overlapping shares")
	var reverted := classification_row("side_panel", "reclassification_trigger", "reclassify")
	if not str(reverted["behaviour"]).contains("a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is rejected"):
		errs.append("reclassified reverts former")
	var unrowed := classification_row("side_panel", "class_source", "classify")
	if not str(unrowed["class_source"]).contains("a class assigned from an unrowed source is rejected"):
		errs.append("unrowed source")
	var notrigger := classification_row("menu_panel", "reclassification_trigger", "reclassify")
	if not str(notrigger["reclassification_trigger"]).contains("reclassified without its rowed trigger is rejected"):
		errs.append("reclassification trigger")
	var excluded := classification_row("detail_panel", "class_kind", "classify")
	if not str(excluded["behaviour"]).contains("excluded invented contrary to rows is rejected"):
		errs.append("excluded invented")
	var boundary := classification_row("panel_entry_row", "classified_subject", "overlap")
	if not str(boundary["behaviour"]).contains("neither assigns a class from an unrowed source nor reclassifies without its rowed trigger contrary to rows"):
		errs.append("boundary")
	if str(classification_row("nope", "classified_subject", "classify")["standing"]) != "rejected_unknown_surface" \
			or str(classification_row("side_panel", "nope", "classify")["standing"]) != "rejected_unknown_form" \
			or str(classification_row("side_panel", "classified_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

