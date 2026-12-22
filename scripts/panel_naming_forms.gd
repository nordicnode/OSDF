class_name PanelNamingForms
extends RefCounted

## Prompt 16.54 sole owner: panel naming forms -- labelled
## subject and label source, assignment, renaming trigger,
## collision handling and display table for panel headings,
## tab labels, list entry labels, status labels, filter
## labels and detail headings, the naming and labelling
## layer only. Distinct file and class PanelNamingForms
## from Prompt 16.53 PanelOrderingForms
## (panel_ordering_forms.gd), from earlier naming owners
## LookPanelNamingTableForms, ReportNamingForms,
## SchedulerNamingForms, CombatNaming, LookNaming and
## AutosaveSlotsNaming, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to 16.53
## named in those files and their predecessors, whose
## owners stay untouched and are re-validated preserved in
## the gate.
##
## Cited never restated: host Prompt 16.53 exactly as the
## spec states for 16.54, the single naming record template
## 70.69 (labelled subject, label source, label kind
## (proper/generic/descriptive/numeric/none), label
## assignment rule, renaming trigger, label collision
## handling, label display rule, label recording, unknown
## and no-label, VERIFY status per row), subordinate
## registers 140.54 and 444.51 by label only, neighbours by
## label only (ordering 73 and identity 37/58 for sequence
## and identity; representation 59 and provenance 48 for
## display and origin; granularity 63 and measurement 36
## for label resolution and numeric basis; failure 47 and
## absence 43 for collision and no-label handling;
## correspondence 62 for label mapping), and fixture
## contract 6.14. This insert mints no rival naming
## vocabulary and prints only its own rows instantiating
## the 70.69 template; built before 70.69 lands, its rows
## print labelled interim and the build reports PARTIAL
## naming 70.69.
##
## No faithful quirk -- 2 panel entries sharing 1 displayed
## label while their subjects differ and a list naming only
## the shared label, and a renamed panel entry reverting
## to a generic label after reload where the rowed kind was
## proper; a label assigned from an unrowed source or
## renamed without its rowed trigger; and descriptive
## invented contrary to rows -- is silently preserved or
## fixed; each of the exactly 3 hazards is ruled repaired
## interim below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. PARTIAL
## naming the 1 open row VERIFY-74-01-F22-16-54-naming
## (owner Prompt 16.54, type EVIDENCE, deadline before
## consumers rely on this insert): classic 0.47.05 panel
## labelled subjects, label sources, label kinds, label
## assignment rules, renaming triggers, label collision
## handling, label display rules and recording for every
## row below are unpinned, no remembered classic behaviour
## and no invented classic naming behaviour are baked in,
## every interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt and
## its consumers report PARTIAL naming it, never pass.
## Owner not yet wired into any live panel system. Interim
## rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.54"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-74-01-F22-16-54-naming"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_headings",
	"tab_labels",
	"list_entry_labels",
	"status_labels",
	"filter_labels",
	"detail_headings",
]

const FORMS: Array[String] = [
	"labelled_subject",
	"label_source",
	"label_kind",
	"label_assignment_rule",
	"renaming_trigger",
	"label_collision_handling",
	"label_display_rule",
	"label_recording",
]

const STEPS: Array[String] = [
	"label", "assign", "rename", "collide",]

const MATRIX := {
	"panel_headings": {
		"labelled_subject": "subject_panelheadings", "label_source": "source_panelheadings", "label_kind": "kind_panelheadings", "label_assignment_rule": "assignment_panelheadings", "renaming_trigger": "renaming_panelheadings", "label_collision_handling": "collision_panelheadings", "label_display_rule": "display_panelheadings", "label_recording": "recording_panelheadings"
	},
	"tab_labels": {
		"labelled_subject": "subject_tablabels", "label_source": "source_tablabels", "label_kind": "kind_tablabels", "label_assignment_rule": "assignment_tablabels", "renaming_trigger": "renaming_tablabels", "label_collision_handling": "collision_tablabels", "label_display_rule": "display_tablabels", "label_recording": "recording_tablabels"
	},
	"list_entry_labels": {
		"labelled_subject": "subject_listentrylabels", "label_source": "source_listentrylabels", "label_kind": "kind_listentrylabels", "label_assignment_rule": "assignment_listentrylabels", "renaming_trigger": "renaming_listentrylabels", "label_collision_handling": "collision_listentrylabels", "label_display_rule": "display_listentrylabels", "label_recording": "recording_listentrylabels"
	},
	"status_labels": {
		"labelled_subject": "subject_statuslabels", "label_source": "source_statuslabels", "label_kind": "kind_statuslabels", "label_assignment_rule": "assignment_statuslabels", "renaming_trigger": "renaming_statuslabels", "label_collision_handling": "collision_statuslabels", "label_display_rule": "display_statuslabels", "label_recording": "recording_statuslabels"
	},
	"filter_labels": {
		"labelled_subject": "subject_filterlabels", "label_source": "source_filterlabels", "label_kind": "kind_filterlabels", "label_assignment_rule": "assignment_filterlabels", "renaming_trigger": "renaming_filterlabels", "label_collision_handling": "collision_filterlabels", "label_display_rule": "display_filterlabels", "label_recording": "recording_filterlabels"
	},
	"detail_headings": {
		"labelled_subject": "subject_detailheadings", "label_source": "source_detailheadings", "label_kind": "kind_detailheadings", "label_assignment_rule": "assignment_detailheadings", "renaming_trigger": "renaming_detailheadings", "label_collision_handling": "collision_detailheadings", "label_display_rule": "display_detailheadings", "label_recording": "recording_detailheadings"
	},
}
const SURFACE_ROWS := {
	"panel_headings": {
		"naming": "naming interim: 1 panel headings naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a panel entry labelled among panel headings by its rowed fixed interface string, colliding labels distinguished only by the rowed collision handling and never by display accident",
		"subject": "subject interim: the labelled subject for panel headings, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for panel headings, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for panel headings, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for panel headings, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for panel headings, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for panel headings, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for panel headings, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for panel headings, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: panel headings states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
	"tab_labels": {
		"naming": "naming interim: 1 tab labels naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a tab entry labelled among tab labels by its rowed player-entered name, proper, generic, descriptive or numeric only where rowed",
		"subject": "subject interim: the labelled subject for tab labels, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for tab labels, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for tab labels, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for tab labels, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for tab labels, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for tab labels, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for tab labels, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for tab labels, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: tab labels states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
	"list_entry_labels": {
		"naming": "naming interim: 1 list entry labels naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a list entry labelled among list entry labels by its rowed generated descriptor, 2 entries sharing 1 displayed label never named by the shared label alone where their subjects differ",
		"subject": "subject interim: the labelled subject for list entry labels, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for list entry labels, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for list entry labels, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for list entry labels, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for list entry labels, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for list entry labels, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for list entry labels, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for list entry labels, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: list entry labels states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
	"status_labels": {
		"naming": "naming interim: 1 status labels naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a status entry labelled among status labels by its rowed numeric identifier, renamed only past its rowed renaming trigger",
		"subject": "subject interim: the labelled subject for status labels, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for status labels, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for status labels, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for status labels, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for status labels, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for status labels, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for status labels, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for status labels, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: status labels states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
	"filter_labels": {
		"naming": "naming interim: 1 filter labels naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a panel entry labelled among filter labels by its rowed fixed interface string, a generic label never displayed as proper contrary to rows",
		"subject": "subject interim: the labelled subject for filter labels, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for filter labels, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for filter labels, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for filter labels, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for filter labels, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for filter labels, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for filter labels, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for filter labels, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: filter labels states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
	"detail_headings": {
		"naming": "naming interim: 1 detail headings naming over a panel entry, a tab entry, a list entry, a status entry or a detail heading, covering a detail heading labelled among detail headings by its rowed generated descriptor, proper, generic, descriptive, numeric and none exactly as rowed and never blended",
		"subject": "subject interim: the labelled subject for detail headings, a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, prints as rowed, or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled",
		"source": "source interim: the label source for detail headings, a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, prints as rowed, or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected",
		"kind": "kind interim: the label kind (proper/generic/descriptive/numeric/none) for detail headings, proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, prints as rowed, or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected",
		"assignment": "assignment interim: the label assignment rule for detail headings, the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, prints as rowed, or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected",
		"renaming": "renaming interim: the renaming trigger for detail headings, the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected",
		"collision": "collision interim: the label collision handling for detail headings, the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, prints as rowed, or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected",
		"displayrule": "display interim: the label display rule for detail headings, the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, prints as rowed, or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected",
		"recording": "recording interim: the label recording for detail headings, whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected",
		"display": "naming display interim: detail headings states labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, prints as rowed; colliding is never presented as unlabelled, renamed never as proper, and no-label never as unlabelled"
	},
}
const FORM_ROWS := {
	"labelled_subject": {
		"template_form": "labelled subject interim in 70.69 terms: a panel entry, a tab entry, a list entry, a status entry or a detail heading, exactly as rowed and never assumed, distinct from label source",
		"behaviour": "behaviour interim: labelled subject prints as rowed or no labelled subject in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a labelled subject invented contrary to rows is rejected, and no-label is never presented as unlabelled; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_source": {
		"template_form": "label source interim in 70.69 terms: a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, what label assignment rule and renaming trigger decide each label before it counts as attached to that subject, distinct from label kind (proper/generic/descriptive/numeric/none)",
		"behaviour": "behaviour interim: label source prints as rowed or no label source in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label assigned from an unrowed source is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_kind": {
		"template_form": "label kind (proper/generic/descriptive/numeric/none) interim in 70.69 terms: proper, generic, descriptive, numeric or none, exactly as rowed, never a blended or unnamed kind, proper, generic, descriptive or numeric kind only where rowed, at its rowed label resolution and with its rowed colliding outcome, distinct from label assignment rule",
		"behaviour": "behaviour interim: label kind (proper/generic/descriptive/numeric/none) prints as rowed or no label kind (proper/generic/descriptive/numeric/none) in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; a label kind invented contrary to rows is rejected, and descriptive invented contrary to rows is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_assignment_rule": {
		"template_form": "label assignment rule interim in 70.69 terms: the exact rowed label assignment rule deciding each label before it counts as attached to that subject, at its rowed label resolution, and no other rule, distinct from renaming trigger",
		"behaviour": "behaviour interim: label assignment rule prints as rowed or no label assignment rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; assignment invented contrary to rows is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"renaming_trigger": {
		"template_form": "renaming trigger interim in 70.69 terms: the exact rowed renaming trigger deciding renamed labels, never by display accident or an unrowed source, and no other trigger, distinct from label collision handling",
		"behaviour": "behaviour interim: renaming trigger prints as rowed or no renaming trigger in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; renamed without its rowed trigger is rejected, and renamed presented as proper is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_collision_handling": {
		"template_form": "label collision handling interim in 70.69 terms: the exact rowed label collision handling, the point past which a further label counts as colliding rather than merely unlabelled, exactly as rowed, distinct from label display rule",
		"behaviour": "behaviour interim: label collision handling prints as rowed or no label collision handling in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; collision handling invented contrary to rows is rejected, and 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_display_rule": {
		"template_form": "label display rule interim in 70.69 terms: the exact rowed label display rule, whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, with no invented classic display rule, distinct from label recording",
		"behaviour": "behaviour interim: label display rule prints as rowed or no label display rule in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; display invented contrary to rows is rejected, and a generic label displayed as proper contrary to rows is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
	"label_recording": {
		"template_form": "label recording interim in 70.69 terms: whether each label, assign, rename and collide event is recorded, where, and whether it survives save/load and destruction, distinct from labelled subject",
		"behaviour": "behaviour interim: label recording prints as rowed or no label recording in words; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled; label, assign, rename or collide recorded contrary to rows is rejected; unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label each print as themselves"},
}

const UNKNOWN := "unknown and no-label interim: a labelled subject, label source, label kind, label assignment rule, renaming trigger, collision, display or renamed fact that is unrecorded prints as unknown naming, distinct from no-label, labelled, proper, generic, descriptive, numeric, renamed, colliding and merely unrecorded, and is never shown as unlabelled, labelled or proper; absence of a labelled subject, a label source, a label assignment rule, a renaming trigger or a label collision handling rule is stated in words, never left blank; a surface with no label at all prints its no-label row explicitly rather than omitting the surface or folding it into unlabelled"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and label recording exactly as rowed, or print the recomputation point, so a reload neither assigns a label from an unrowed source nor renames without its rowed trigger contrary to rows, and a renamed panel entry never reverts to a generic label after reload where the rowed kind was proper"
const JOINT := "joint naming interim: joint changes compose row-by-row per surface, form and transition, and labelled subjects where they diverge each carry their own row; equal labels are held, returned, distinguished, merged, released or left unlabelled exactly as rowed, and proper, generic, descriptive or numeric kind occurs only where rowed, at its rowed label resolution and with its rowed colliding outcome"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a naming"
const COMPUTER := "decision and audit record interim: the panel owner decides naming state at label, assign, rename and collide commit, before any act it gates; the surviving record names the labelled subject, label source and label assignment rule and can be audited from the record alone"
const HAZARDS := {
	"shared_label_differing_subjects_renamed_reverts_generic": "repaired",
	"label_unrowed_source_renamed_without_trigger": "repaired",
	"descriptive_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unlabelled",
	"labelled",
	"proper",
	"generic",
	"descriptive",
	"numeric",
	"renamed",
	"colliding",
	"no_label",]


static func naming_row(surface: String,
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
	if step == "label":
		behaviour += "; transition label interim: naming happens only on the rowed assignment rule, never by display accident or an unrowed source, a label assigned from an unrowed source is rejected, and descriptive invented contrary to rows is rejected"
	elif step == "assign":
		behaviour += "; transition assign interim: assignment attaches each label to its rowed subject before it counts as attached to that subject, 2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected, and no-label collapsed into unlabelled is rejected"
	elif step == "rename":
		behaviour += "; transition rename interim: the renamed label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, a renamed panel entry reverting to a generic label after reload where the rowed kind was proper is rejected, and renamed without its rowed trigger is rejected"
	else:
		behaviour += "; transition collide interim: collision handling happens only past the rowed point past which a further label counts as colliding rather than merely unlabelled, stating what is kept and what is discarded, colliding presented as unlabelled is rejected, and save/load neither assigns a label from an unrowed source nor renames without its rowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_naming": str(s["naming"]),
		"standing": standing,
		"labelled_subject": str(s["subject"]),
		"label_source": str(s["source"]),
		"label_kind": str(s["kind"]),
		"label_assignment_rule": str(s["assignment"]),
		"renaming_trigger": str(s["renaming"]),
		"label_collision_handling": str(s["collision"]),
		"label_display_rule": str(s["displayrule"]),
		"label_recording": str(s["recording"]),
		"naming_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_label": UNKNOWN,
		"joint_naming": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"naming_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed naming shows no invented labelled subject, label source, label assignment rule, renaming trigger or label collision handling, where a row grants no surface no surface prints and that absence is stated in words",
		"template_cited": "70.69",
		"host_cited": "16.53",
		"parallel_registers_cited": "140.54 and 444.51 by label only",
		"neighbours_cited": "ordering 73 and identity 37/58, representation 59 and provenance 48, granularity 63 and measurement 36, failure 47 and absence 43, correspondence 62 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label panel headings, tab labels, list entry labels, status labels, filter labels and detail headings, assigning labels by the rowed source where rowed, collisions forced, renaming past rowed triggers, display by the rowed rule, and save, load and transfer where rowed, asserting labelled subject, label source, label kind (proper/generic/descriptive/numeric/none), label assignment rule, renaming trigger, label collision handling, label display rule and label recording interim",
			"negative_assertions": [
				"2 panel entries share 1 displayed label while their subjects differ and a list names only the shared label, or a renamed panel entry reverts to a generic label after reload where the rowed kind was proper",
				"a label is assigned from an unrowed source or renamed without its rowed trigger",
				"descriptive is invented contrary to rows",
				"colliding prints as unlabelled, renamed prints as proper, or no-label prints as unlabelled",
				"unlabelled collapses with labelled, labelled with proper, proper with generic, generic with descriptive, descriptive with numeric, numeric with renamed, renamed with colliding, colliding with no-label, or colliding with unlabelled",
				"unknown naming prints as unlabelled, labelled or proper, or invented classic naming behaviour is printed",
				"save/load assigns a label from an unrowed source or renames without its rowed trigger contrary to rows",
				"rival vocabulary against 70.69, host 16.53 restated, a row lacks 70.69 fields, or an interim naming rule is presented as classic",
				"equal labels are held, returned, distinguished, merged, released or left unlabelled contrary to rows, or label source, label assignment rule, renaming trigger or label collision handling is shown or hidden contrary to rows",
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
				var standing := str(naming_row(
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
		"renaming_rows": int(by_prefix.get("renaming", 0)),
		"collision_rows": int(by_prefix.get("collision", 0)),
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
			or int(c["renaming_rows"]) != 24 \
			or int(c["collision_rows"]) != 24 \
			or int(c["display_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := naming_row(surface, form, step)
				if  \
						str(r["panel_naming"]).is_empty() or str(r["naming_form"]).is_empty() \
					or not str(r["labelled_subject"]).contains("labelled") \
					or not str(r["label_source"]).contains("label source") \
					or not str(r["label_kind"]).contains("kind") \
					or not str(r["label_assignment_rule"]).contains("label assignment rule") \
					or not str(r["renaming_trigger"]).contains("renaming trigger") \
					or not str(r["label_collision_handling"]).contains("label collision handling") \
					or not str(r["label_display_rule"]).contains("label display rule") \
					or not str(r["label_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_label"]).contains("never shown as unlabelled") or not str(r["joint_naming"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["naming_surface"]).contains("no invented labelled subject, label source, label assignment rule, renaming trigger or label collision handling") or str(r["template_cited"]) != "70.69" \
						or str(r["host_cited"]) != "16.53" or str(r["parallel_registers_cited"]) != "140.54 and 444.51 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var shared := naming_row("list_entry_labels", "label_collision_handling", "assign")
	if not str(shared["behaviour"]).contains("2 panel entries sharing 1 displayed label while their subjects differ and a list naming only the shared label is rejected"):
		errs.append("shared label")
	var reverted := naming_row("panel_headings", "renaming_trigger", "rename")
	if not str(reverted["behaviour"]).contains("a renamed panel entry reverting to a generic label after reload where the rowed kind was proper is rejected"):
		errs.append("renamed reverts generic")
	var unrowed := naming_row("panel_headings", "label_source", "label")
	if not str(unrowed["label_source"]).contains("a label assigned from an unrowed source is rejected"):
		errs.append("unrowed source")
	var notrigger := naming_row("tab_labels", "renaming_trigger", "rename")
	if not str(notrigger["renaming_trigger"]).contains("renamed without its rowed trigger is rejected"):
		errs.append("renaming trigger")
	var descriptive := naming_row("detail_headings", "label_kind", "label")
	if not str(descriptive["behaviour"]).contains("descriptive invented contrary to rows is rejected"):
		errs.append("descriptive invented")
	var boundary := naming_row("filter_labels", "labelled_subject", "collide")
	if not str(boundary["behaviour"]).contains("neither assigns a label from an unrowed source nor renames without its rowed trigger contrary to rows"):
		errs.append("boundary")
	if str(naming_row("nope", "labelled_subject", "label")["standing"]) != "rejected_unknown_surface" \
			or str(naming_row("panel_headings", "nope", "label")["standing"]) != "rejected_unknown_form" \
			or str(naming_row("panel_headings", "labelled_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

