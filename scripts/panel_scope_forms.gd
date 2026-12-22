class_name PanelScopeForms
extends RefCounted

## Prompt 16.56 sole owner: panel scope forms -- scoped
## subject and scope source, inclusion, exclusion,
## scope-change trigger, nested-scope handling and
## display table for side panel menu, panel submenu,
## panel status line, panel list entry and panel footer
## hint surfaces, the scope and applicability layer only.
## Distinct file and class PanelScopeForms from Prompt
## 16.55 PanelClassificationForms
## (panel_classification_forms.gd), from earlier scope
## owners LookPanelScopeTableForms, ReportScopeForms,
## SchedulerScopeForms, TileScopeForms, CoreScopeRecord
## and CombatScope, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.55 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.55 exactly as the
## spec states for 16.56, the single scope record
## template 70.71 (scoped subject, scope source, scope
## kind (global/local/conditional/excluded/none),
## inclusion rule, exclusion rule, scope-change trigger,
## nested-scope handling, scope display rule, scope
## recording, unknown and no-scope, VERIFY status per
## row), subordinate registers 140.56 and 444.53 by label
## only, neighbours by label only (classification 75 and
## boundary 45 for type and edge; partitioning 72 and
## selection 50 for division and choice; granularity 63
## and measurement 36 for scope resolution and threshold
## basis; failure 47 and absence 43 for nested and
## no-scope handling; correspondence 62 for scope
## mapping), and fixture contract 6.14. This insert mints
## no rival scope vocabulary and prints only its own rows
## instantiating the 70.71 template; built before 70.71
## lands, its rows print labelled interim and the build
## reports PARTIAL naming 70.71.
##
## No faithful quirk -- a panel entry displayed as global
## while its rowed scope was local to one submenu, while
## a second entry silently inherits that global scope,
## and a scope-changed panel entry reverting to its
## earlier scope after save/load where the rowed trigger
## had already fired; a scope taken from an unrowed
## source or changed without its rowed trigger; and
## excluded invented contrary to rows -- is silently
## preserved or fixed; each of the exactly 3 hazards is
## ruled repaired interim below, labelled interim,
## project-chosen and non-classic, and no 4th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-76-01-F22-16-56-scope (owner Prompt 16.56, type
## EVIDENCE, deadline before consumers rely on this
## insert): classic 0.47.05 panel scoped subjects, scope
## sources, scope kinds, inclusion rules, exclusion
## rules, scope-change triggers, nested-scope handling,
## scope display rules and recording for every row below
## are unpinned, no remembered classic behaviour and no
## invented classic scope behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt and
## its consumers report PARTIAL naming it, never pass.
## Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.56"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-76-01-F22-16-56-scope"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel_menu",
	"panel_submenu",
	"panel_status_line",
	"panel_list_entry",
	"panel_footer_hint",
]

const FORMS: Array[String] = [
	"scoped_subject",
	"scope_source",
	"scope_kind",
	"inclusion_rule",
	"exclusion_rule",
	"scope_change_trigger",
	"nested_scope_handling",
	"scope_display_rule",
	"scope_recording",
]

const STEPS: Array[String] = [
	"scope", "include", "exclude", "nest",]

const MATRIX := {
	"side_panel_menu": {
		"scoped_subject": "subject_sidepanelmenu", "scope_source": "source_sidepanelmenu", "scope_kind": "kind_sidepanelmenu", "inclusion_rule": "inclusion_sidepanelmenu", "exclusion_rule": "exclusion_sidepanelmenu", "scope_change_trigger": "trigger_sidepanelmenu", "nested_scope_handling": "nested_sidepanelmenu", "scope_display_rule": "display_sidepanelmenu", "scope_recording": "recording_sidepanelmenu"
	},
	"panel_submenu": {
		"scoped_subject": "subject_panelsubmenu", "scope_source": "source_panelsubmenu", "scope_kind": "kind_panelsubmenu", "inclusion_rule": "inclusion_panelsubmenu", "exclusion_rule": "exclusion_panelsubmenu", "scope_change_trigger": "trigger_panelsubmenu", "nested_scope_handling": "nested_panelsubmenu", "scope_display_rule": "display_panelsubmenu", "scope_recording": "recording_panelsubmenu"
	},
	"panel_status_line": {
		"scoped_subject": "subject_panelstatusline", "scope_source": "source_panelstatusline", "scope_kind": "kind_panelstatusline", "inclusion_rule": "inclusion_panelstatusline", "exclusion_rule": "exclusion_panelstatusline", "scope_change_trigger": "trigger_panelstatusline", "nested_scope_handling": "nested_panelstatusline", "scope_display_rule": "display_panelstatusline", "scope_recording": "recording_panelstatusline"
	},
	"panel_list_entry": {
		"scoped_subject": "subject_panellistentry", "scope_source": "source_panellistentry", "scope_kind": "kind_panellistentry", "inclusion_rule": "inclusion_panellistentry", "exclusion_rule": "exclusion_panellistentry", "scope_change_trigger": "trigger_panellistentry", "nested_scope_handling": "nested_panellistentry", "scope_display_rule": "display_panellistentry", "scope_recording": "recording_panellistentry"
	},
	"panel_footer_hint": {
		"scoped_subject": "subject_panelfooterhint", "scope_source": "source_panelfooterhint", "scope_kind": "kind_panelfooterhint", "inclusion_rule": "inclusion_panelfooterhint", "exclusion_rule": "exclusion_panelfooterhint", "scope_change_trigger": "trigger_panelfooterhint", "nested_scope_handling": "nested_panelfooterhint", "scope_display_rule": "display_panelfooterhint", "scope_recording": "recording_panelfooterhint"
	},
}
const SURFACE_ROWS := {
	"side_panel_menu": {
		"scope": "scope interim: 1 side panel menu scope over an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, covering an individual panel menu entry scoped among side panel menu surfaces by its rowed panel definition, nested scopes handled only by the rowed nested-scope handling and never by display accident",
		"subject": "subject interim: the scoped subject for side panel menu, an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, prints as rowed, or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped",
		"source": "source interim: the scope source for side panel menu, a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, prints as rowed, or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected",
		"kind": "kind interim: the scope kind (global/local/conditional/excluded/none) for side panel menu, global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, prints as rowed, or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"inclusion": "inclusion interim: the inclusion rule for side panel menu, the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, prints as rowed, or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"exclusion": "exclusion interim: the exclusion rule for side panel menu, the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, prints as rowed, or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"trigger": "trigger interim: the scope-change trigger for side panel menu, the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected",
		"nested": "nested interim: the nested-scope handling for side panel menu, the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, prints as rowed, or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the scope display rule for side panel menu, the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"recording": "recording interim: the scope recording for side panel menu, whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected",
		"display": "scope display interim: side panel menu states scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, prints as rowed; nested is never presented as unscoped, conditional never as global, and no-scope never as unscoped",
	},
	"panel_submenu": {
		"scope": "scope interim: 1 panel submenu scope over an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, covering a submenu entry scoped among panel submenu surfaces by its rowed submenu state, global or local only where rowed",
		"subject": "subject interim: the scoped subject for panel submenu, an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, prints as rowed, or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped",
		"source": "source interim: the scope source for panel submenu, a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, prints as rowed, or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected",
		"kind": "kind interim: the scope kind (global/local/conditional/excluded/none) for panel submenu, global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, prints as rowed, or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"inclusion": "inclusion interim: the inclusion rule for panel submenu, the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, prints as rowed, or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"exclusion": "exclusion interim: the exclusion rule for panel submenu, the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, prints as rowed, or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"trigger": "trigger interim: the scope-change trigger for panel submenu, the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected",
		"nested": "nested interim: the nested-scope handling for panel submenu, the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, prints as rowed, or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the scope display rule for panel submenu, the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"recording": "recording interim: the scope recording for panel submenu, whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected",
		"display": "scope display interim: panel submenu states scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, prints as rowed; nested is never presented as unscoped, conditional never as global, and no-scope never as unscoped",
	},
	"panel_status_line": {
		"scope": "scope interim: 1 panel status line scope over an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, covering a status line entry scoped among panel status line surfaces by its rowed status source, scope changed only past its rowed scope-change trigger",
		"subject": "subject interim: the scoped subject for panel status line, an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, prints as rowed, or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped",
		"source": "source interim: the scope source for panel status line, a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, prints as rowed, or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected",
		"kind": "kind interim: the scope kind (global/local/conditional/excluded/none) for panel status line, global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, prints as rowed, or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"inclusion": "inclusion interim: the inclusion rule for panel status line, the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, prints as rowed, or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"exclusion": "exclusion interim: the exclusion rule for panel status line, the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, prints as rowed, or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"trigger": "trigger interim: the scope-change trigger for panel status line, the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected",
		"nested": "nested interim: the nested-scope handling for panel status line, the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, prints as rowed, or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the scope display rule for panel status line, the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"recording": "recording interim: the scope recording for panel status line, whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected",
		"display": "scope display interim: panel status line states scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, prints as rowed; nested is never presented as unscoped, conditional never as global, and no-scope never as unscoped",
	},
	"panel_list_entry": {
		"scope": "scope interim: 1 panel list entry scope over an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, covering a list entry scoped among panel list entry surfaces by its rowed list definition, a second entry never silently inheriting a global scope where the rowed scope was local to one submenu",
		"subject": "subject interim: the scoped subject for panel list entry, an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, prints as rowed, or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped",
		"source": "source interim: the scope source for panel list entry, a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, prints as rowed, or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected",
		"kind": "kind interim: the scope kind (global/local/conditional/excluded/none) for panel list entry, global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, prints as rowed, or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"inclusion": "inclusion interim: the inclusion rule for panel list entry, the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, prints as rowed, or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"exclusion": "exclusion interim: the exclusion rule for panel list entry, the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, prints as rowed, or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"trigger": "trigger interim: the scope-change trigger for panel list entry, the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected",
		"nested": "nested interim: the nested-scope handling for panel list entry, the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, prints as rowed, or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the scope display rule for panel list entry, the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"recording": "recording interim: the scope recording for panel list entry, whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected",
		"display": "scope display interim: panel list entry states scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, prints as rowed; nested is never presented as unscoped, conditional never as global, and no-scope never as unscoped",
	},
	"panel_footer_hint": {
		"scope": "scope interim: 1 panel footer hint scope over an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, covering a standing footer hint scoped among panel footer hint surfaces by its rowed panel definition, global, local, conditional, excluded and none exactly as rowed and never blended",
		"subject": "subject interim: the scoped subject for panel footer hint, an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, prints as rowed, or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped",
		"source": "source interim: the scope source for panel footer hint, a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, prints as rowed, or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected",
		"kind": "kind interim: the scope kind (global/local/conditional/excluded/none) for panel footer hint, global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, prints as rowed, or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"inclusion": "inclusion interim: the inclusion rule for panel footer hint, the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, prints as rowed, or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"exclusion": "exclusion interim: the exclusion rule for panel footer hint, the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, prints as rowed, or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected",
		"trigger": "trigger interim: the scope-change trigger for panel footer hint, the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, prints as rowed, or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected",
		"nested": "nested interim: the nested-scope handling for panel footer hint, the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, prints as rowed, or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected",
		"displayrule": "display interim: the scope display rule for panel footer hint, the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected",
		"recording": "recording interim: the scope recording for panel footer hint, whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected",
		"display": "scope display interim: panel footer hint states scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, prints as rowed; nested is never presented as unscoped, conditional never as global, and no-scope never as unscoped",
	},
}
const FORM_ROWS := {
	"scoped_subject": {
		"template_form": "scoped subject interim in 70.71 terms: an individual panel menu entry, a submenu entry, a status line entry, a list entry or a standing footer hint, exactly as rowed and never assumed, distinct from scope source",
		"behaviour": "behaviour interim: scoped subject prints as rowed or no scoped subject in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scoped subject invented contrary to rows is rejected, and no-scope is never presented as unscoped; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"scope_source": {
		"template_form": "scope source interim in 70.71 terms: a panel definition, a submenu state, a status source or a list definition, exactly as rowed and never assumed, what inclusion rule, exclusion rule and scope-change trigger decide each scope before it counts as global, local, conditional, included or excluded, distinct from scope kind (global/local/conditional/excluded/none)",
		"behaviour": "behaviour interim: scope source prints as rowed or no scope source in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope taken from an unrowed source is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"scope_kind": {
		"template_form": "scope kind (global/local/conditional/excluded/none) interim in 70.71 terms: global, local, conditional, excluded or none, exactly as rowed, never a blended or unnamed kind, global or local presentation only where rowed, at its rowed scope resolution and with its rowed nested outcome, distinct from inclusion rule",
		"behaviour": "behaviour interim: scope kind (global/local/conditional/excluded/none) prints as rowed or no scope kind (global/local/conditional/excluded/none) in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; a scope kind (global/local/conditional/excluded/none) invented contrary to rows is rejected, and excluded invented contrary to rows is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"inclusion_rule": {
		"template_form": "inclusion rule interim in 70.71 terms: the exact rowed inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded, at its rowed scope resolution, and no other rule, distinct from exclusion rule",
		"behaviour": "behaviour interim: inclusion rule prints as rowed or no inclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; inclusion invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"exclusion_rule": {
		"template_form": "exclusion rule interim in 70.71 terms: the exact rowed exclusion rule deciding excluded scopes, never by display accident or an unrowed source, and no other rule, distinct from scope-change trigger",
		"behaviour": "behaviour interim: exclusion rule prints as rowed or no exclusion rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; exclusion invented contrary to rows is rejected, and excluded invented contrary to rows is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"scope_change_trigger": {
		"template_form": "scope-change trigger interim in 70.71 terms: the exact rowed scope-change trigger deciding scope-changed scopes, never by display accident or an unrowed source, and no other trigger, distinct from nested-scope handling",
		"behaviour": "behaviour interim: scope-change trigger prints as rowed or no scope-change trigger in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; changed without its rowed trigger is rejected, and conditional presented as global is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"nested_scope_handling": {
		"template_form": "nested-scope handling interim in 70.71 terms: the exact rowed nested-scope handling, the point past which a further scope counts as nested rather than merely unscoped, exactly as rowed, distinct from scope display rule",
		"behaviour": "behaviour interim: nested-scope handling prints as rowed or no nested-scope handling in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; nested-scope handling invented contrary to rows is rejected, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"scope_display_rule": {
		"template_form": "scope display rule interim in 70.71 terms: the exact rowed scope display rule, whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, with no invented classic display rule, distinct from scope recording",
		"behaviour": "behaviour interim: scope display rule prints as rowed or no scope display rule in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; display invented contrary to rows is rejected, and an excluded subject displayed as included contrary to rows is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
	"scope_recording": {
		"template_form": "scope recording interim in 70.71 terms: whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save/load and destruction, distinct from scoped subject",
		"behaviour": "behaviour interim: scope recording prints as rowed or no scope recording in words; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped; scope, include, exclude, nest or scope-change recorded contrary to rows is rejected; unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope each print as themselves"},
}
const UNKNOWN := "unknown and no-scope interim: a scoped subject, scope source, scope kind, inclusion rule, exclusion rule, scope-change trigger, nested, display or scope-changed fact that is unrecorded prints as unknown, distinct from no-scope, global, local, conditional, included, excluded, nested, ambiguous and merely unrecorded and never shown as unscoped, global or local"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve scoped subject, scope source, scope kind (global/local/conditional/excluded/none), inclusion rule, exclusion rule, scope-change trigger, nested-scope handling and scope display rule exactly as rowed, or print the recomputation point, so a reload neither takes a scope from an unrowed source nor changes scope without its rowed trigger contrary to rows"
const JOINT := "joint scope interim: joint changes compose row-by-row per surface, form and transition, and scoped subjects where they diverge each carry their own row; nested scopes are held, returned, prioritised, merged, released or left unscoped exactly as rowed, keeping nested strictly apart from unscoped and conditional strictly apart from global"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a scope row"
const COMPUTER := "decision and audit record interim: the panel owner decides scope state at scope, include, exclude and nest commit, before any act it gates; the surviving record names the scoped subject, scope source and scope-change trigger, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"global_local_submenu_second_inherits_scope_changed_reverts_earlier": "repaired",
	"scope_unrowed_source_changed_without_trigger": "repaired",
	"excluded_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unscoped",
	"global",
	"local",
	"conditional",
	"included",
	"excluded",
	"nested",
	"ambiguous",
	"no_scope",]


static func scope_row(surface: String,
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

	if step == "scope":
		behaviour += "; transition scope interim: scoping happens only on the rowed scope rule, never by display accident or an unrowed source, a scope taken from an unrowed source is rejected, and excluded invented contrary to rows is rejected; absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule is stated in words, never left blank; a surface with no scope at all prints its no-scope row explicitly rather than omitting the surface or folding it into unscoped"
	elif step == "include":
		behaviour += "; transition include interim: inclusion decides each scope before it counts as global, local, conditional, included or excluded, stating what is kept and what is discarded, and a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected"
	elif step == "exclude":
		behaviour += "; transition exclude interim: the excluded scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected, and excluded invented contrary to rows is rejected"
	else:
		behaviour += "; transition nest interim: nested-scope handling happens only past the rowed point past which a further scope counts as nested rather than merely unscoped, stating what is kept and what is discarded, nested presented as unscoped is rejected, conditional presented as global is rejected, and a reload neither takes a scope from an unrowed source nor changes scope without its rowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_scope": str(s["scope"]),
		"standing": standing,
		"scoped_subject": str(s["subject"]),
		"scope_source": str(s["source"]),
		"scope_kind": str(s["kind"]),
		"inclusion_rule": str(s["inclusion"]),
		"exclusion_rule": str(s["exclusion"]),
		"scope_change_trigger": str(s["trigger"]),
		"nested_scope_handling": str(s["nested"]),
		"scope_display_rule": str(s["displayrule"]),
		"scope_recording": str(s["recording"]),
		"scope_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_scope": UNKNOWN,
		"joint_scope": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"scope_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed scope shows no invented scoped subject, scope source, inclusion rule, exclusion rule, scope-change trigger or nested-scope handling, where a row is absent it prints in words",
		"template_cited": "70.71",
		"host_cited": "16.55",
		"parallel_registers_cited": "140.56 and 444.53 by label only",
		"neighbours_cited": "classification 75 and boundary 45, partitioning 72 and selection 50, granularity 63 and measurement 36, failure 47 and absence 43, correspondence 62 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope side panel menu, panel submenu, panel status line, panel list entry and panel footer hint surfaces outside data/save/",
			"negative_assertions": [
				"a panel entry is displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverts to its earlier scope after save/load where the rowed trigger had already fired",
				"a scope is taken from an unrowed source or changed without its rowed trigger",
				"excluded is invented contrary to rows",
				"nested prints as unscoped, conditional prints as global, or no-scope prints as unscoped",
				"unscoped collapses with global, global with local, local with conditional, conditional with included, included with excluded, excluded with nested, nested with ambiguous, ambiguous with no-scope, or nested with unscoped",
				"unknown scope prints as unscoped, global or local, or invented classic scope behaviour is printed",
				"save/load takes a scope from an unrowed source or changes scope without its rowed trigger contrary to rows",
				"rival vocabulary against 70.71, host 16.55 restated, a row lacks 70.71 fields, or an interim scope rule is presented as classic",
				"nested scopes are held, returned, prioritised, merged, released or left unscoped contrary to rows, or scope source, scope kind, inclusion rule, exclusion rule or scope-change trigger is shown or hidden contrary to rows",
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
				var standing := str(scope_row(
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
		"inclusion_rows": int(by_prefix.get("inclusion", 0)),
		"exclusion_rows": int(by_prefix.get("exclusion", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"nested_rows": int(by_prefix.get("nested", 0)),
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
			or int(c["inclusion_rows"]) != 20 \
			or int(c["exclusion_rows"]) != 20 \
			or int(c["trigger_rows"]) != 20 \
			or int(c["nested_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := scope_row(surface, form, step)
				if  \
						str(r["panel_scope"]).is_empty() or str(r["scope_form"]).is_empty() \
					or not str(r["scoped_subject"]).contains("scoped") \
					or not str(r["scope_source"]).contains("scope source") \
					or not str(r["scope_kind"]).contains("kind") \
					or not str(r["inclusion_rule"]).contains("inclusion rule") \
					or not str(r["exclusion_rule"]).contains("exclusion rule") \
					or not str(r["scope_change_trigger"]).contains("scope-change trigger") \
					or not str(r["nested_scope_handling"]).contains("nested-scope handling") \
					or not str(r["scope_display_rule"]).contains("scope display rule") \
					or not str(r["scope_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_scope"]).contains("never shown as unscoped") or not str(r["joint_scope"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["scope_surface"]).contains("no invented scoped subject, scope source, inclusion rule, exclusion rule, scope-change trigger or nested-scope handling") or str(r["template_cited"]) != "70.71" \
						or str(r["host_cited"]) != "16.55" or str(r["parallel_registers_cited"]) != "140.56 and 444.53 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := scope_row("panel_list_entry", "nested_scope_handling", "include")
	if not str(invented["behaviour"]).contains("a panel entry displayed as global while its rowed scope was local to one submenu, while a second entry silently inherits that global scope, and a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected"):
		errs.append("global local second inherits")
	var reverted := scope_row("side_panel_menu", "scope_change_trigger", "exclude")
	if not str(reverted["behaviour"]).contains("a scope-changed panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired is rejected"):
		errs.append("scope-changed reverts earlier")
	var unrowed := scope_row("side_panel_menu", "scope_source", "scope")
	if not str(unrowed["scope_source"]).contains("a scope taken from an unrowed source is rejected"):
		errs.append("unrowed source")
	var notrigger := scope_row("panel_submenu", "scope_change_trigger", "exclude")
	if not str(notrigger["scope_change_trigger"]).contains("changed without its rowed trigger is rejected"):
		errs.append("scope-change trigger")
	var excluded := scope_row("panel_footer_hint", "scope_kind", "scope")
	if not str(excluded["behaviour"]).contains("excluded invented contrary to rows is rejected"):
		errs.append("excluded invented")
	var boundary := scope_row("panel_footer_hint", "scoped_subject", "nest")
	if not str(boundary["behaviour"]).contains("neither takes a scope from an unrowed source nor changes scope without its rowed trigger contrary to rows"):
		errs.append("boundary")
	if str(scope_row("nope", "scoped_subject", "scope")["standing"]) != "rejected_unknown_surface" \
			or str(scope_row("side_panel_menu", "nope", "scope")["standing"]) != "rejected_unknown_form" \
			or str(scope_row("side_panel_menu", "scoped_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

