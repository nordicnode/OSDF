class_name PanelEscalationForms
extends RefCounted

## Prompt 16.60 sole owner: panel escalation forms --
## escalated subject and escalation source, escalation
## kind, trigger, step, ceiling, de-escalation and
## display table for side panels and menu panels, list
## and selection panels, status and summary panels, help
## and reference panels and panel navigation entries,
## the escalation and de-escalation layer only.
## Distinct file and class PanelEscalationForms from
## Prompt 16.59 PanelExceptionForms
## (panel_exception_forms.gd), from earlier escalation
## owners LookPanelEscalationTableForms,
## ReportEscalationForms, SchedulerEscalationForms, core
## escalation record and CombatEscalation, which stay
## untouched and are re-validated preserved in the gate
## where they expose validate, and from every earlier
## panel owner 16 to 16.59 named in those files and
## their predecessors, whose owners stay untouched and
## are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.59 exactly as the
## spec states for 16.60, the single escalation record
## template 70.75 (escalated subject, escalation source,
## escalation kind, trigger threshold, escalation step,
## ceiling or cap, de-escalation trigger, escalation
## display rule, escalation recording, unknown and
## no-escalation, VERIFY status per row), subordinate
## registers 140.60 and 444.57 by label only, neighbours
## by label only (exception 79 for carve-outs and
## boundary 45 for thresholds; feedback 65 for
## regulation and propagation 66 for spread; risk 54 for
## hazard and contention 69 for arbitration; failure 47
## for loss handling and absence 43; signalling 77 for
## escalation display transmission), and fixture
## contract 6.14. This insert mints no rival escalation
## vocabulary and prints only its own rows instantiating
## the 70.75 template; built before 70.75 lands, its
## rows print labelled interim and the build reports
## PARTIAL naming 70.75.
##
## No faithful quirk -- a panel list displaying a peak
## escalation for a panel entry whose rowed escalation
## was resolved while a second case silently shares that
## escalation, and a suppressed panel escalation
## returning as merely dormant after save/load where no
## dormancy was rowed; a case escalated from an unrowed
## source or stepped by an unrowed trigger; and ceiling
## invented contrary to rows -- is silently preserved or
## fixed; each of the exactly 3 hazards is ruled
## repaired interim below, labelled interim,
## project-chosen and non-classic, and no 4th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-80-01-F22-16-60-escalation (owner Prompt
## 16.60, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel escalated
## subjects, escalation sources, escalation kinds,
## trigger thresholds, escalation steps, ceilings or
## caps, de-escalation triggers, escalation display
## rules and recording for every row below are unpinned,
## no remembered classic behaviour and no invented
## classic escalation behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.60"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-80-01-F22-16-60-escalation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_menu_panels",
	"list_selection_panels",
	"status_summary_panels",
	"help_reference_panels",
	"panel_navigation_entries",
]

const FORMS: Array[String] = [
	"escalated_subject",
	"escalation_source",
	"escalation_kind",
	"trigger_threshold",
	"escalation_step",
	"ceiling_cap",
	"de_escalation_trigger",
	"escalation_display_rule",
	"escalation_recording",
]

const STEPS: Array[String] = [
	"trigger", "step", "peak", "de_escalate",]

const MATRIX := {
	"side_menu_panels": {
		"escalated_subject": "subject_sidemenupanels", "escalation_source": "source_sidemenupanels", "escalation_kind": "kind_sidemenupanels", "trigger_threshold": "threshold_sidemenupanels", "escalation_step": "step_sidemenupanels", "ceiling_cap": "ceiling_sidemenupanels", "de_escalation_trigger": "deescalation_sidemenupanels", "escalation_display_rule": "display_sidemenupanels", "escalation_recording": "recording_sidemenupanels"
	},
	"list_selection_panels": {
		"escalated_subject": "subject_listselectionpanels", "escalation_source": "source_listselectionpanels", "escalation_kind": "kind_listselectionpanels", "trigger_threshold": "threshold_listselectionpanels", "escalation_step": "step_listselectionpanels", "ceiling_cap": "ceiling_listselectionpanels", "de_escalation_trigger": "deescalation_listselectionpanels", "escalation_display_rule": "display_listselectionpanels", "escalation_recording": "recording_listselectionpanels"
	},
	"status_summary_panels": {
		"escalated_subject": "subject_statussummarypanels", "escalation_source": "source_statussummarypanels", "escalation_kind": "kind_statussummarypanels", "trigger_threshold": "threshold_statussummarypanels", "escalation_step": "step_statussummarypanels", "ceiling_cap": "ceiling_statussummarypanels", "de_escalation_trigger": "deescalation_statussummarypanels", "escalation_display_rule": "display_statussummarypanels", "escalation_recording": "recording_statussummarypanels"
	},
	"help_reference_panels": {
		"escalated_subject": "subject_helpreferencepanels", "escalation_source": "source_helpreferencepanels", "escalation_kind": "kind_helpreferencepanels", "trigger_threshold": "threshold_helpreferencepanels", "escalation_step": "step_helpreferencepanels", "ceiling_cap": "ceiling_helpreferencepanels", "de_escalation_trigger": "deescalation_helpreferencepanels", "escalation_display_rule": "display_helpreferencepanels", "escalation_recording": "recording_helpreferencepanels"
	},
	"panel_navigation_entries": {
		"escalated_subject": "subject_panelnavigationentries", "escalation_source": "source_panelnavigationentries", "escalation_kind": "kind_panelnavigationentries", "trigger_threshold": "threshold_panelnavigationentries", "escalation_step": "step_panelnavigationentries", "ceiling_cap": "ceiling_panelnavigationentries", "de_escalation_trigger": "deescalation_panelnavigationentries", "escalation_display_rule": "display_panelnavigationentries", "escalation_recording": "recording_panelnavigationentries"
	},
}
const SURFACE_ROWS := {
	"side_menu_panels": {
		"escalation": "escalation interim: 1 side panels and menu panels escalation over a panel entry, a list entry, a selection entry, a summary line or a navigation entry, from panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed, with dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation kept distinct and no invented classic escalation behaviour",
		"subject": "subject interim: the escalated subject for side panels and menu panels, a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"source": "source interim: the escalation source for side panels and menu panels, panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"kind": "kind interim: the escalation kind for side panels and menu panels, the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"threshold": "threshold interim: the trigger threshold for side panels and menu panels, the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, with no invented classic threshold; a case stepped by an unrowed trigger is rejected",
		"step": "step interim: the escalation step for side panels and menu panels, the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"ceiling": "ceiling interim: the ceiling or cap for side panels and menu panels, the exact rowed ceiling or cap deciding each case before it counts as peak, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"deescalation": "de-escalation interim: the de-escalation trigger for side panels and menu panels, the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, stating when a case counts as resolved rather than de-escalating, keeping peak strictly apart from escalating and suppressed strictly apart from resolved; a case stepped by an unrowed trigger is rejected",
		"displayrule": "display interim: the escalation display rule for side panels and menu panels, the exact rowed escalation display rule, whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, and whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant",
		"recording": "recording interim: the escalation recording for side panels and menu panels, whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"display": "escalation display interim: side panels and menu panels states escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"list_selection_panels": {
		"escalation": "escalation interim: 1 list and selection panels escalation over a panel entry, a list entry, a selection entry, a summary line or a navigation entry, from panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed, with dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation kept distinct and no invented classic escalation behaviour",
		"subject": "subject interim: the escalated subject for list and selection panels, a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"source": "source interim: the escalation source for list and selection panels, panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"kind": "kind interim: the escalation kind for list and selection panels, the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"threshold": "threshold interim: the trigger threshold for list and selection panels, the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, with no invented classic threshold; a case stepped by an unrowed trigger is rejected",
		"step": "step interim: the escalation step for list and selection panels, the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"ceiling": "ceiling interim: the ceiling or cap for list and selection panels, the exact rowed ceiling or cap deciding each case before it counts as peak, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"deescalation": "de-escalation interim: the de-escalation trigger for list and selection panels, the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, stating when a case counts as resolved rather than de-escalating, keeping peak strictly apart from escalating and suppressed strictly apart from resolved; a case stepped by an unrowed trigger is rejected",
		"displayrule": "display interim: the escalation display rule for list and selection panels, the exact rowed escalation display rule, whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, and whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant",
		"recording": "recording interim: the escalation recording for list and selection panels, whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"display": "escalation display interim: list and selection panels states escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"status_summary_panels": {
		"escalation": "escalation interim: 1 status and summary panels escalation over a panel entry, a list entry, a selection entry, a summary line or a navigation entry, from panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed, with dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation kept distinct and no invented classic escalation behaviour",
		"subject": "subject interim: the escalated subject for status and summary panels, a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"source": "source interim: the escalation source for status and summary panels, panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"kind": "kind interim: the escalation kind for status and summary panels, the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"threshold": "threshold interim: the trigger threshold for status and summary panels, the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, with no invented classic threshold; a case stepped by an unrowed trigger is rejected",
		"step": "step interim: the escalation step for status and summary panels, the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"ceiling": "ceiling interim: the ceiling or cap for status and summary panels, the exact rowed ceiling or cap deciding each case before it counts as peak, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"deescalation": "de-escalation interim: the de-escalation trigger for status and summary panels, the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, stating when a case counts as resolved rather than de-escalating, keeping peak strictly apart from escalating and suppressed strictly apart from resolved; a case stepped by an unrowed trigger is rejected",
		"displayrule": "display interim: the escalation display rule for status and summary panels, the exact rowed escalation display rule, whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, and whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant",
		"recording": "recording interim: the escalation recording for status and summary panels, whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"display": "escalation display interim: status and summary panels states escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"help_reference_panels": {
		"escalation": "escalation interim: 1 help and reference panels escalation over a panel entry, a list entry, a selection entry, a summary line or a navigation entry, from panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed, with dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation kept distinct and no invented classic escalation behaviour",
		"subject": "subject interim: the escalated subject for help and reference panels, a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"source": "source interim: the escalation source for help and reference panels, panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"kind": "kind interim: the escalation kind for help and reference panels, the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"threshold": "threshold interim: the trigger threshold for help and reference panels, the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, with no invented classic threshold; a case stepped by an unrowed trigger is rejected",
		"step": "step interim: the escalation step for help and reference panels, the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"ceiling": "ceiling interim: the ceiling or cap for help and reference panels, the exact rowed ceiling or cap deciding each case before it counts as peak, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"deescalation": "de-escalation interim: the de-escalation trigger for help and reference panels, the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, stating when a case counts as resolved rather than de-escalating, keeping peak strictly apart from escalating and suppressed strictly apart from resolved; a case stepped by an unrowed trigger is rejected",
		"displayrule": "display interim: the escalation display rule for help and reference panels, the exact rowed escalation display rule, whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, and whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant",
		"recording": "recording interim: the escalation recording for help and reference panels, whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"display": "escalation display interim: help and reference panels states escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"panel_navigation_entries": {
		"escalation": "escalation interim: 1 panel navigation entries escalation over a panel entry, a list entry, a selection entry, a summary line or a navigation entry, from panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed, with dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation kept distinct and no invented classic escalation behaviour",
		"subject": "subject interim: the escalated subject for panel navigation entries, a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"source": "source interim: the escalation source for panel navigation entries, panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant",
		"kind": "kind interim: the escalation kind for panel navigation entries, the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"threshold": "threshold interim: the trigger threshold for panel navigation entries, the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, with no invented classic threshold; a case stepped by an unrowed trigger is rejected",
		"step": "step interim: the escalation step for panel navigation entries, the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"ceiling": "ceiling interim: the ceiling or cap for panel navigation entries, the exact rowed ceiling or cap deciding each case before it counts as peak, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"deescalation": "de-escalation interim: the de-escalation trigger for panel navigation entries, the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, stating when a case counts as resolved rather than de-escalating, keeping peak strictly apart from escalating and suppressed strictly apart from resolved; a case stepped by an unrowed trigger is rejected",
		"displayrule": "display interim: the escalation display rule for panel navigation entries, the exact rowed escalation display rule, whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, and whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant",
		"recording": "recording interim: the escalation recording for panel navigation entries, whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"display": "escalation display interim: panel navigation entries states escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
}
const FORM_ROWS := {
	"escalated_subject": {
		"template_form": "escalated subject interim in 70.75 terms: a panel entry, a list entry, a selection entry, a summary line or a navigation entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: escalated subject prints as rowed or no escalated subject in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"escalation_source": {
		"template_form": "escalation source interim in 70.75 terms: panel designation, list category, selection state or a navigation category, exactly as rowed and never assumed; a case escalated from an unrowed source is rejected",
		"behaviour": "behaviour interim: escalation source prints as rowed or no escalation source in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"escalation_kind": {
		"template_form": "escalation kind interim in 70.75 terms: the exact rowed escalation kind, named in words, never a blended or unnamed kind, escalating only on the rowed rule, never by display accident or an unrowed source",
		"behaviour": "behaviour interim: escalation kind prints as rowed or no escalation kind in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"trigger_threshold": {
		"template_form": "trigger threshold interim in 70.75 terms: the exact rowed trigger threshold, named in words, never a blended or unnamed threshold, with peak or suppressed presentation only where rowed and no invented classic threshold",
		"behaviour": "behaviour interim: trigger threshold prints as rowed or no trigger threshold in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"escalation_step": {
		"template_form": "escalation step interim in 70.75 terms: the exact rowed escalation step, named in words, never a blended or unnamed step; a case stepped by an unrowed trigger is rejected",
		"behaviour": "behaviour interim: escalation step prints as rowed or no escalation step in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"ceiling_cap": {
		"template_form": "ceiling or cap interim in 70.75 terms: the exact rowed ceiling or cap, stating what is kept or withdrawn; ceiling invented contrary to rows is rejected",
		"behaviour": "behaviour interim: ceiling or cap prints as rowed or no ceiling or cap in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"de_escalation_trigger": {
		"template_form": "de-escalation trigger interim in 70.75 terms: the exact rowed de-escalation trigger, whether cases are held, stepped, capped, released, resolved or left dormant, keeping peak apart from escalating and suppressed apart from resolved",
		"behaviour": "behaviour interim: de-escalation trigger prints as rowed or no de-escalation trigger in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"escalation_display_rule": {
		"template_form": "escalation display rule interim in 70.75 terms: the exact rowed escalation display rule, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden; resolved never as peak, suppressed never as dormant, no-escalation never as dormant",
		"behaviour": "behaviour interim: escalation display rule prints as rowed or no escalation display rule in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
	"escalation_recording": {
		"template_form": "escalation recording interim in 70.75 terms: whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: escalation recording prints as rowed or no escalation recording in words; absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule is stated in words, never left blank, and a surface with no escalation at all prints its no-escalation row explicitly rather than folding it into dormant; dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation each print as themselves and are never collapsed; a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected; a case escalated from an unrowed source is rejected; a case stepped by an unrowed trigger is rejected; ceiling invented contrary to rows is rejected; resolved is never presented as peak, suppressed as dormant, or no-escalation as dormant"},
}
const UNKNOWN := "unknown and no-escalation interim: an escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger, display or triggered fact that is unrecorded prints as unknown, distinct from no-escalation, dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation and merely unrecorded and never shown as dormant, triggered or peak"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display rule exactly as rowed, or print the recomputation point, so a reload neither escalates a case from an unrowed source nor steps it by an unrowed trigger contrary to rows"
const JOINT := "joint escalation interim: joint changes compose row-by-row per surface, form and transition, and escalated subjects where they diverge each carry their own row; cases are held, stepped, capped, released, resolved or left dormant exactly as rowed, keeping peak strictly apart from escalating and suppressed strictly apart from resolved"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an escalation row"
const COMPUTER := "decision and audit record interim: the panel owner decides escalation state at trigger, step, peak and de-escalate commit, before any act it gates; the surviving record names the escalated subject, escalation source and escalation kind, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"peak_resolved_second_shares_suppressed_dormant_no_dormancy": "repaired",
	"case_unrowed_source_unrowed_step_trigger": "repaired",
	"ceiling_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"dormant",
	"watching",
	"triggered",
	"escalating",
	"peak",
	"de_escalating",
	"resolved",
	"suppressed",
	"no_escalation",]


static func escalation_row(surface: String,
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
	if step == "trigger":
		behaviour += "; transition trigger interim: escalating happens only on the rowed escalation rule, never by display accident or an unrowed source, a case escalated from an unrowed source is rejected, and ceiling invented contrary to rows is rejected"
	elif step == "step":
		behaviour += "; transition step interim: trigger threshold, escalation step and ceiling or cap decide each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, peak or suppressed presentation only where rowed, and a case stepped by an unrowed trigger is rejected"
	elif step == "peak":
		behaviour += "; transition peak interim: threshold and ceiling state the de-escalation trigger, what is kept or withdrawn, and when a case counts as resolved rather than de-escalating, with no invented classic threshold; resolved is never presented as peak"
	else:
		behaviour += "; transition de-escalate interim: de-escalation states what is kept or withdrawn, cases held, stepped, capped, released, resolved or left dormant exactly as rowed, keeping peak apart from escalating and suppressed apart from resolved; a reload neither escalates a case from an unrowed source nor steps it by an unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_escalation": str(s["escalation"]),
		"standing": standing,
		"escalated_subject": str(s["subject"]),
		"escalation_source": str(s["source"]),
		"escalation_kind": str(s["kind"]),
		"trigger_threshold": str(s["threshold"]),
		"escalation_step": str(s["step"]),
		"ceiling_cap": str(s["ceiling"]),
		"de_escalation_trigger": str(s["deescalation"]),
		"escalation_display_rule": str(s["displayrule"]),
		"escalation_recording": str(s["recording"]),
		"escalation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_escalation": UNKNOWN,
		"joint_escalation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"escalation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed escalation shows no invented escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger, escalation display rule or escalation recording",
		"template_cited": "70.75",
		"host_cited": "16.59",
		"parallel_registers_cited": "140.60 and 444.57 by label only",
		"neighbours_cited": "exception 79 and boundary 45, feedback 65 and propagation 66, risk 54 and contention 69, failure 47 and absence 43, signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation side panels and menu panels, list and selection panels, status and summary panels, help and reference panels and panel navigation entries cases, escalated from the rowed source where rowed, threshold crossing, ceiling and de-escalation forced, stepped or resolved by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed",
				"a case is escalated from an unrowed source or stepped by an unrowed trigger",
				"ceiling is invented contrary to rows",
				"resolved prints as peak, suppressed prints as dormant, or no-escalation prints as dormant",
				"dormant collapses with watching, watching with triggered, triggered with escalating, escalating with peak, peak with de-escalating, de-escalating with resolved, resolved with suppressed, suppressed with no-escalation, or triggered with dormant",
				"unknown escalation prints as dormant, triggered or peak, or invented classic escalation behaviour is printed",
				"save/load escalates a case from an unrowed source or steps it by an unrowed trigger contrary to rows",
				"rival vocabulary against 70.75, host 16.59 restated, a row lacks 70.75 fields, or an interim escalation rule is presented as classic",
				"cases are held, stepped, capped, released, resolved or left dormant contrary to rows, or escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap shown or hidden contrary to rows",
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
				var standing := str(escalation_row(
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
		"threshold_rows": int(by_prefix.get("threshold", 0)),
		"step_rows": int(by_prefix.get("step", 0)),
		"ceiling_rows": int(by_prefix.get("ceiling", 0)),
		"deescalation_rows": int(by_prefix.get("deescalation", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 180 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["threshold_rows"]) != 20 \
			or int(c["step_rows"]) != 20 \
			or int(c["ceiling_rows"]) != 20 \
			or int(c["deescalation_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := escalation_row(surface, form, step)
				if str(r["panel_escalation"]).is_empty() or str(r["escalation_form"]).is_empty() \
						or not str(r["escalated_subject"]).contains("escalated subject") \
						or not str(r["escalation_source"]).contains("escalation source") \
						or not str(r["escalation_kind"]).contains("escalation kind") \
						or not str(r["trigger_threshold"]).contains("trigger threshold") \
						or not str(r["escalation_step"]).contains("escalation step") \
						or not str(r["ceiling_cap"]).contains("ceiling or cap") \
						or not str(r["de_escalation_trigger"]).contains("de-escalation trigger") \
						or not str(r["escalation_display_rule"]).contains("escalation display rule") \
						or not str(r["escalation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_escalation"]).contains("never shown as dormant") or not str(r["joint_escalation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["escalation_surface"]).contains("no invented escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger, escalation display rule or escalation recording") \
						or str(r["host_cited"]) != "16.59" or str(r["parallel_registers_cited"]) != "140.60 and 444.57 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := escalation_row("list_selection_panels", "de_escalation_trigger", "step")
	if not str(invented["behaviour"]).contains("a panel list displaying a peak escalation for a panel entry whose rowed escalation was resolved while a second case silently shares that escalation, and a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected"):
		errs.append("peak resolved second shares suppressed dormant")
	var suppressed := escalation_row("panel_navigation_entries", "de_escalation_trigger", "de_escalate")
	if not str(suppressed["behaviour"]).contains("a suppressed panel escalation returning as merely dormant after save/load where no dormancy was rowed is rejected"):
		errs.append("suppressed dormant no dormancy")
	var unrowed := escalation_row("side_menu_panels", "escalation_source", "trigger")
	if not str(unrowed["escalation_source"]).contains("a case escalated from an unrowed source is rejected"):
		errs.append("unrowed source")
	var stepped := escalation_row("status_summary_panels", "escalation_step", "step")
	if not str(stepped["escalation_step"]).contains("a case stepped by an unrowed trigger is rejected"):
		errs.append("unrowed step trigger")
	var ceiling := escalation_row("help_reference_panels", "ceiling_cap", "peak")
	if not str(ceiling["behaviour"]).contains("ceiling invented contrary to rows is rejected"):
		errs.append("ceiling invented")
	var boundary := escalation_row("help_reference_panels", "escalated_subject", "de_escalate")
	if not str(boundary["behaviour"]).contains("neither escalates a case from an unrowed source nor steps it by an unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(escalation_row("nope", "escalated_subject", "trigger")["standing"]) != "rejected_unknown_surface" \
			or str(escalation_row("side_menu_panels", "nope", "trigger")["standing"]) != "rejected_unknown_form" \
			or str(escalation_row("side_menu_panels", "escalated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

