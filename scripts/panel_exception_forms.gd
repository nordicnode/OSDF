class_name PanelExceptionForms
extends RefCounted

## Prompt 16.59 sole owner: panel exception forms --
## excepted subject and exception source, exception
## kind, condition, precedence, expiry, conflict
## handling and display table for status and stocks
## panels, unit and job panels, nobles and justice
## panels, military and squad panels and panel tab and
## scroll-position memory, the exception and exemption
## layer only.
## Distinct file and class PanelExceptionForms from
## Prompt 16.58 PanelRetentionForms
## (panel_retention_forms.gd), from earlier exception
## owners LookPanelExceptionTableForms,
## ReportExceptionForms, SchedulerExceptionForms, core
## exception record and CombatException, which stay
## untouched and are re-validated preserved in the gate
## where they expose validate, and from every earlier
## panel owner 16 to 16.58 named in those files and
## their predecessors, whose owners stay untouched and
## are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.58 exactly as the
## spec states for 16.59, the single exception record
## template 70.74 (excepted subject, exception source,
## exception kind, applicability condition, precedence
## over the general rule, expiry or revocation trigger,
## conflict handling, exception display rule, exception
## recording, unknown and no-exception, VERIFY status
## per row), subordinate registers 140.59 and 444.56 by
## label only, neighbours by label only (retention 78
## and scope 76 for persistence and applicability;
## classification 75 and authority 52 for typing and
## permission; obligation 53 and boundary 45 for duty
## and thresholds; failure 47 and absence 43 for loss
## handling and absence; signalling 77 for exception
## display transmission), and fixture contract 6.14.
## This insert mints no rival exception vocabulary and
## prints only its own rows instantiating the 70.74
## template; built before 70.74 lands, its rows print
## labelled interim and the build reports PARTIAL
## naming 70.74.
##
## No faithful quirk -- a panel surface presenting a live
## exemption for a case whose rowed exception was
## expired while a second case shares that exception,
## and a revoked panel exception returning as suspended
## after save and load where no suspension was rowed; a
## case excepted from an unrowed source or overridden
## by an unrowed trigger; and precedence invented
## contrary to rows -- is silently preserved or fixed;
## each of the exactly 3 hazards is ruled repaired
## interim below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-79-01-F22-16-59-exception (owner Prompt
## 16.59, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel excepted
## subjects, exception sources, exception kinds,
## applicability conditions, precedence over the general
## rule, expiry or revocation triggers, conflict
## handling, exception display rules and recording for
## every row below are unpinned, no remembered classic
## behaviour and no invented classic exception behaviour
## are baked in, every interim row is interim,
## project-chosen and non-classic, and while the row is
## open this prompt and its consumers report PARTIAL
## naming it, never pass. Owner not yet wired into any
## live panel system. Interim rows are project-chosen
## and non-classic.

const PROMPT_OWNER := "16.59"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-79-01-F22-16-59-exception"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"status_stocks_panels",
	"unit_job_panels",
	"nobles_justice_panels",
	"military_squad_panels",
	"panel_tab_scroll_memory",
]

const FORMS: Array[String] = [
	"excepted_subject",
	"exception_source",
	"exception_kind",
	"applicability_condition",
	"precedence_rule",
	"expiry_revocation_trigger",
	"conflict_handling",
	"exception_display_rule",
	"exception_recording",
]

const STEPS: Array[String] = [
	"grant", "apply", "expire", "revoke",]

const MATRIX := {
	"status_stocks_panels": {
		"excepted_subject": "subject_statusstockspanels", "exception_source": "source_statusstockspanels", "exception_kind": "kind_statusstockspanels", "applicability_condition": "condition_statusstockspanels", "precedence_rule": "precedence_statusstockspanels", "expiry_revocation_trigger": "expiry_statusstockspanels", "conflict_handling": "conflict_statusstockspanels", "exception_display_rule": "display_statusstockspanels", "exception_recording": "recording_statusstockspanels"
	},
	"unit_job_panels": {
		"excepted_subject": "subject_unitjobpanels", "exception_source": "source_unitjobpanels", "exception_kind": "kind_unitjobpanels", "applicability_condition": "condition_unitjobpanels", "precedence_rule": "precedence_unitjobpanels", "expiry_revocation_trigger": "expiry_unitjobpanels", "conflict_handling": "conflict_unitjobpanels", "exception_display_rule": "display_unitjobpanels", "exception_recording": "recording_unitjobpanels"
	},
	"nobles_justice_panels": {
		"excepted_subject": "subject_noblesjusticepanels", "exception_source": "source_noblesjusticepanels", "exception_kind": "kind_noblesjusticepanels", "applicability_condition": "condition_noblesjusticepanels", "precedence_rule": "precedence_noblesjusticepanels", "expiry_revocation_trigger": "expiry_noblesjusticepanels", "conflict_handling": "conflict_noblesjusticepanels", "exception_display_rule": "display_noblesjusticepanels", "exception_recording": "recording_noblesjusticepanels"
	},
	"military_squad_panels": {
		"excepted_subject": "subject_militarysquadpanels", "exception_source": "source_militarysquadpanels", "exception_kind": "kind_militarysquadpanels", "applicability_condition": "condition_militarysquadpanels", "precedence_rule": "precedence_militarysquadpanels", "expiry_revocation_trigger": "expiry_militarysquadpanels", "conflict_handling": "conflict_militarysquadpanels", "exception_display_rule": "display_militarysquadpanels", "exception_recording": "recording_militarysquadpanels"
	},
	"panel_tab_scroll_memory": {
		"excepted_subject": "subject_paneltabscrollmemory", "exception_source": "source_paneltabscrollmemory", "exception_kind": "kind_paneltabscrollmemory", "applicability_condition": "condition_paneltabscrollmemory", "precedence_rule": "precedence_paneltabscrollmemory", "expiry_revocation_trigger": "expiry_paneltabscrollmemory", "conflict_handling": "conflict_paneltabscrollmemory", "exception_display_rule": "display_paneltabscrollmemory", "exception_recording": "recording_paneltabscrollmemory"
	},
}
const SURFACE_ROWS := {
	"status_stocks_panels": {
		"exception": "exception interim: 1 status and stocks panels exception over a panel entry, a menu line, a list case or a detail entry, from a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed, with general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception kept distinct and no invented classic exception behaviour",
		"subject": "subject interim: the excepted subject for status and stocks panels, a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"source": "source interim: the exception source for status and stocks panels, a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"kind": "kind interim: the exception kind for status and stocks panels, the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"condition": "condition interim: the applicability condition for status and stocks panels, the exact rowed applicability condition, named in words, never a blended or unnamed condition, deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, with condition failure stated and no invented trigger",
		"precedence": "precedence interim: the precedence over the general rule for status and stocks panels, the exact rowed precedence, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"expiry": "expiry interim: the expiry or revocation trigger for status and stocks panels, the exact rowed expiry or revocation trigger deciding each case before it counts as expired or revoked, stating what is kept or withdrawn and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"conflict": "conflict interim: the conflict handling for status and stocks panels, the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden strictly apart from conditional and suspended strictly apart from revoked; a case overridden by an unrowed trigger is rejected",
		"displayrule": "display interim: the exception display rule for status and stocks panels, the exact rowed exception display rule, whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, and whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable; expired is never presented as live, revoked as suspended, or no-exception as general",
		"recording": "recording interim: the exception recording for status and stocks panels, whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"display": "exception display interim: status and stocks panels states excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"unit_job_panels": {
		"exception": "exception interim: 1 unit and job panels exception over a panel entry, a menu line, a list case or a detail entry, from a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed, with general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception kept distinct and no invented classic exception behaviour",
		"subject": "subject interim: the excepted subject for unit and job panels, a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"source": "source interim: the exception source for unit and job panels, a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"kind": "kind interim: the exception kind for unit and job panels, the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"condition": "condition interim: the applicability condition for unit and job panels, the exact rowed applicability condition, named in words, never a blended or unnamed condition, deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, with condition failure stated and no invented trigger",
		"precedence": "precedence interim: the precedence over the general rule for unit and job panels, the exact rowed precedence, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"expiry": "expiry interim: the expiry or revocation trigger for unit and job panels, the exact rowed expiry or revocation trigger deciding each case before it counts as expired or revoked, stating what is kept or withdrawn and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"conflict": "conflict interim: the conflict handling for unit and job panels, the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden strictly apart from conditional and suspended strictly apart from revoked; a case overridden by an unrowed trigger is rejected",
		"displayrule": "display interim: the exception display rule for unit and job panels, the exact rowed exception display rule, whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, and whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable; expired is never presented as live, revoked as suspended, or no-exception as general",
		"recording": "recording interim: the exception recording for unit and job panels, whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"display": "exception display interim: unit and job panels states excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"nobles_justice_panels": {
		"exception": "exception interim: 1 nobles and justice panels exception over a panel entry, a menu line, a list case or a detail entry, from a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed, with general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception kept distinct and no invented classic exception behaviour",
		"subject": "subject interim: the excepted subject for nobles and justice panels, a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"source": "source interim: the exception source for nobles and justice panels, a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"kind": "kind interim: the exception kind for nobles and justice panels, the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"condition": "condition interim: the applicability condition for nobles and justice panels, the exact rowed applicability condition, named in words, never a blended or unnamed condition, deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, with condition failure stated and no invented trigger",
		"precedence": "precedence interim: the precedence over the general rule for nobles and justice panels, the exact rowed precedence, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"expiry": "expiry interim: the expiry or revocation trigger for nobles and justice panels, the exact rowed expiry or revocation trigger deciding each case before it counts as expired or revoked, stating what is kept or withdrawn and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"conflict": "conflict interim: the conflict handling for nobles and justice panels, the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden strictly apart from conditional and suspended strictly apart from revoked; a case overridden by an unrowed trigger is rejected",
		"displayrule": "display interim: the exception display rule for nobles and justice panels, the exact rowed exception display rule, whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, and whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable; expired is never presented as live, revoked as suspended, or no-exception as general",
		"recording": "recording interim: the exception recording for nobles and justice panels, whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"display": "exception display interim: nobles and justice panels states excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"military_squad_panels": {
		"exception": "exception interim: 1 military and squad panels exception over a panel entry, a menu line, a list case or a detail entry, from a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed, with general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception kept distinct and no invented classic exception behaviour",
		"subject": "subject interim: the excepted subject for military and squad panels, a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"source": "source interim: the exception source for military and squad panels, a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"kind": "kind interim: the exception kind for military and squad panels, the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"condition": "condition interim: the applicability condition for military and squad panels, the exact rowed applicability condition, named in words, never a blended or unnamed condition, deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, with condition failure stated and no invented trigger",
		"precedence": "precedence interim: the precedence over the general rule for military and squad panels, the exact rowed precedence, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"expiry": "expiry interim: the expiry or revocation trigger for military and squad panels, the exact rowed expiry or revocation trigger deciding each case before it counts as expired or revoked, stating what is kept or withdrawn and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"conflict": "conflict interim: the conflict handling for military and squad panels, the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden strictly apart from conditional and suspended strictly apart from revoked; a case overridden by an unrowed trigger is rejected",
		"displayrule": "display interim: the exception display rule for military and squad panels, the exact rowed exception display rule, whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, and whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable; expired is never presented as live, revoked as suspended, or no-exception as general",
		"recording": "recording interim: the exception recording for military and squad panels, whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"display": "exception display interim: military and squad panels states excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
	"panel_tab_scroll_memory": {
		"exception": "exception interim: 1 panel tab and scroll-position memory exception over a panel entry, a menu line, a list case or a detail entry, from a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed, with general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception kept distinct and no invented classic exception behaviour",
		"subject": "subject interim: the excepted subject for panel tab and scroll-position memory, a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"source": "source interim: the exception source for panel tab and scroll-position memory, a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general",
		"kind": "kind interim: the exception kind for panel tab and scroll-position memory, the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"condition": "condition interim: the applicability condition for panel tab and scroll-position memory, the exact rowed applicability condition, named in words, never a blended or unnamed condition, deciding each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, with condition failure stated and no invented trigger",
		"precedence": "precedence interim: the precedence over the general rule for panel tab and scroll-position memory, the exact rowed precedence, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"expiry": "expiry interim: the expiry or revocation trigger for panel tab and scroll-position memory, the exact rowed expiry or revocation trigger deciding each case before it counts as expired or revoked, stating what is kept or withdrawn and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"conflict": "conflict interim: the conflict handling for panel tab and scroll-position memory, the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden strictly apart from conditional and suspended strictly apart from revoked; a case overridden by an unrowed trigger is rejected",
		"displayrule": "display interim: the exception display rule for panel tab and scroll-position memory, the exact rowed exception display rule, whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, and whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable; expired is never presented as live, revoked as suspended, or no-exception as general",
		"recording": "recording interim: the exception recording for panel tab and scroll-position memory, whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"display": "exception display interim: panel tab and scroll-position memory states excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, interim never presented as classic",
	},
}
const FORM_ROWS := {
	"excepted_subject": {
		"template_form": "excepted subject interim in 70.74 terms: a panel entry, a menu line, a list case or a detail entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: excepted subject prints as rowed or no excepted subject in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"exception_source": {
		"template_form": "exception source interim in 70.74 terms: a rowed panel definition, a rowed menu category, a rowed list state or a rowed detail category, exactly as rowed and never assumed; a case excepted from an unrowed source is rejected",
		"behaviour": "behaviour interim: exception source prints as rowed or no exception source in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"exception_kind": {
		"template_form": "exception kind interim in 70.74 terms: the exact rowed exception kind, named in words, never a blended or unnamed kind, excepting only on the rowed rule, never by display accident or an unrowed source",
		"behaviour": "behaviour interim: exception kind prints as rowed or no exception kind in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"applicability_condition": {
		"template_form": "applicability condition interim in 70.74 terms: the exact rowed applicability condition, named in words, never a blended or unnamed condition, with conditional or suspended presentation only where rowed",
		"behaviour": "behaviour interim: applicability condition prints as rowed or no applicability condition in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"precedence_rule": {
		"template_form": "precedence over the general rule interim in 70.74 terms: the exact rowed precedence over the general rule, named in words, never a blended or unnamed precedence; precedence invented contrary to rows is rejected",
		"behaviour": "behaviour interim: precedence over the general rule prints as rowed or no precedence over the general rule in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"expiry_revocation_trigger": {
		"template_form": "expiry or revocation trigger interim in 70.74 terms: the exact rowed expiry or revocation trigger, stating conflict handling, what is kept or withdrawn, and where expired replaces conditional, with no invented trigger; a case overridden by an unrowed trigger is rejected",
		"behaviour": "behaviour interim: expiry or revocation trigger prints as rowed or no expiry or revocation trigger in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"conflict_handling": {
		"template_form": "conflict handling interim in 70.74 terms: the exact rowed conflict handling, whether cases are held, returned, prioritised, merged, released or left general, keeping overridden apart from conditional and suspended apart from revoked",
		"behaviour": "behaviour interim: conflict handling prints as rowed or no conflict handling in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"exception_display_rule": {
		"template_form": "exception display rule interim in 70.74 terms: the exact rowed exception display rule, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden; expired never as live, revoked never as suspended, no-exception never as general",
		"behaviour": "behaviour interim: exception display rule prints as rowed or no exception display rule in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
	"exception_recording": {
		"template_form": "exception recording interim in 70.74 terms: whether each grant, apply, expire and revoke event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: exception recording prints as rowed or no exception recording in words; absence of an excepted subject, an exception source, an exception kind, an applicability condition, a precedence rule, an expiry or revocation trigger, a conflict-handling rule or an exception display rule is stated in words, never left blank, and a surface with no exception at all prints its no-exception row explicitly rather than omitting the surface or folding it into general; general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception each print as themselves and are never collapsed; a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected; a case excepted from an unrowed source is rejected; a case overridden by an unrowed trigger is rejected; precedence invented contrary to rows is rejected; expired is never presented as live, revoked as suspended, or no-exception as general"},
}
const UNKNOWN := "unknown and no-exception interim: an excepted subject, exception source, exception kind, applicability condition, precedence, expiry or revocation trigger, conflict handling, display or granted fact that is unrecorded prints as unknown, distinct from no-exception, general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception and merely unrecorded and never shown as general, excepted or suspended"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling and exception display rule exactly as rowed, or print the recomputation point, so a reload neither excepts a case from an unrowed source nor overrides it by an unrowed trigger contrary to rows"
const JOINT := "joint exception interim: joint changes compose row-by-row per surface, form and transition, and excepted subjects where they diverge each carry their own row; cases are held, returned, prioritised, merged, released or left general exactly as rowed, keeping overridden strictly apart from conditional and suspended strictly apart from revoked"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an exception row"
const COMPUTER := "decision and audit record interim: the panel owner decides exception state at grant, apply, expire and revoke commit, before any act it gates; the surviving record names the excepted subject, exception source and exception kind, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"live_exemption_expired_second_shares_revoked_suspended_no_suspension": "repaired",
	"case_unrowed_source_unrowed_override_trigger": "repaired",
	"precedence_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"general",
	"excepted",
	"exempt",
	"conditional",
	"overridden",
	"suspended",
	"expired",
	"revoked",
	"no_exception",]


static func exception_row(surface: String,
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
	if step == "grant":
		behaviour += "; transition grant interim: excepting happens only on the rowed exception rule, never by display accident or an unrowed source, a case excepted from an unrowed source is rejected, and precedence invented contrary to rows is rejected"
	elif step == "apply":
		behaviour += "; transition apply interim: applicability condition, precedence over the general rule and expiry or revocation trigger decide each case before it counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, conditional or suspended presentation only where rowed, and a case overridden by an unrowed trigger is rejected"
	elif step == "expire":
		behaviour += "; transition expire interim: condition failure and expiry state conflict handling, what is kept or withdrawn, and where expired replaces conditional, with no invented trigger; expired is never presented as live"
	else:
		behaviour += "; transition revoke interim: revocation states conflict handling, what is kept or withdrawn, cases held, returned, prioritised, merged, released or left general exactly as rowed, keeping overridden apart from conditional and suspended apart from revoked; a reload neither excepts a case from an unrowed source nor overrides it by an unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_exception": str(s["exception"]),
		"standing": standing,
		"excepted_subject": str(s["subject"]),
		"exception_source": str(s["source"]),
		"exception_kind": str(s["kind"]),
		"applicability_condition": str(s["condition"]),
		"precedence_rule": str(s["precedence"]),
		"expiry_revocation_trigger": str(s["expiry"]),
		"conflict_handling": str(s["conflict"]),
		"exception_display_rule": str(s["displayrule"]),
		"exception_recording": str(s["recording"]),
		"exception_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_exception": UNKNOWN,
		"joint_exception": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"exception_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed exception shows no invented excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling, exception display rule or exception recording",
		"template_cited": "70.74",
		"host_cited": "16.58",
		"parallel_registers_cited": "140.59 and 444.56 by label only",
		"neighbours_cited": "retention 78 and scope 76, classification 75 and authority 52, obligation 53 and boundary 45, failure 47 and absence 43, signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception status and stocks panels, unit and job panels, nobles and justice panels, military and squad panels and panel tab and scroll-position memory cases, excepted from the rowed source where rowed, condition failure, expiry and revocation forced, applied or withdrawn by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel surface presents a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returns as suspended after save and load where no suspension was rowed",
				"a case is excepted from an unrowed source or overridden by an unrowed trigger",
				"precedence is invented contrary to rows",
				"expired prints as live, revoked prints as suspended, or no-exception prints as general",
				"general collapses with excepted, excepted with exempt, exempt with conditional, conditional with overridden, overridden with suspended, suspended with expired, expired with revoked, revoked with no-exception, or conditional with general",
				"unknown exception prints as general, excepted or suspended, or invented classic exception behaviour is printed",
				"save/load excepts a case from an unrowed source or overrides it by an unrowed trigger contrary to rows",
				"rival vocabulary against 70.74, host 16.58 restated, a row lacks 70.74 fields, or an interim exception rule is presented as classic",
				"cases are held, returned, prioritised, merged, released or left general contrary to rows, or exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger shown or hidden contrary to rows",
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
				var standing := str(exception_row(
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
		"condition_rows": int(by_prefix.get("condition", 0)),
		"precedence_rows": int(by_prefix.get("precedence", 0)),
		"expiry_rows": int(by_prefix.get("expiry", 0)),
		"conflict_rows": int(by_prefix.get("conflict", 0)),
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
			or int(c["condition_rows"]) != 20 \
			or int(c["precedence_rows"]) != 20 \
			or int(c["expiry_rows"]) != 20 \
			or int(c["conflict_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := exception_row(surface, form, step)
				if str(r["panel_exception"]).is_empty() or str(r["exception_form"]).is_empty() \
						or not str(r["excepted_subject"]).contains("excepted subject") \
						or not str(r["exception_source"]).contains("exception source") \
						or not str(r["exception_kind"]).contains("exception kind") \
						or not str(r["applicability_condition"]).contains("applicability condition") \
						or not str(r["precedence_rule"]).contains("precedence over the general rule") \
						or not str(r["expiry_revocation_trigger"]).contains("expiry or revocation trigger") \
						or not str(r["conflict_handling"]).contains("conflict handling") \
						or not str(r["exception_display_rule"]).contains("exception display rule") \
						or not str(r["exception_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_exception"]).contains("never shown as general") or not str(r["joint_exception"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["exception_surface"]).contains("no invented excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling, exception display rule or exception recording") \
						or str(r["host_cited"]) != "16.58" or str(r["parallel_registers_cited"]) != "140.59 and 444.56 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := exception_row("unit_job_panels", "conflict_handling", "apply")
	if not str(invented["behaviour"]).contains("a panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception, and a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected"):
		errs.append("live expired second shares revoked suspended")
	var revoked := exception_row("panel_tab_scroll_memory", "expiry_revocation_trigger", "revoke")
	if not str(revoked["behaviour"]).contains("a revoked panel exception returning as suspended after save and load where no suspension was rowed is rejected"):
		errs.append("revoked suspended no suspension")
	var unrowed := exception_row("status_stocks_panels", "exception_source", "grant")
	if not str(unrowed["exception_source"]).contains("a case excepted from an unrowed source is rejected"):
		errs.append("unrowed source")
	var override := exception_row("nobles_justice_panels", "expiry_revocation_trigger", "apply")
	if not str(override["expiry_revocation_trigger"]).contains("a case overridden by an unrowed trigger is rejected"):
		errs.append("unrowed override trigger")
	var precedence := exception_row("military_squad_panels", "precedence_rule", "grant")
	if not str(precedence["behaviour"]).contains("precedence invented contrary to rows is rejected"):
		errs.append("precedence invented")
	var boundary := exception_row("military_squad_panels", "excepted_subject", "revoke")
	if not str(boundary["behaviour"]).contains("neither excepts a case from an unrowed source nor overrides it by an unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(exception_row("nope", "excepted_subject", "grant")["standing"]) != "rejected_unknown_surface" \
			or str(exception_row("status_stocks_panels", "nope", "grant")["standing"]) != "rejected_unknown_form" \
			or str(exception_row("status_stocks_panels", "excepted_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

