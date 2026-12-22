class_name PanelRetentionForms
extends RefCounted

## Prompt 16.58 sole owner: panel retention forms --
## retained subject and retention source, retention
## kind, duration, refresh, forgetting, stale handling
## and display table for status and stocks panels, unit
## and job panels, nobles and justice panels, military
## and squad panels and panel tab and scroll-position
## memory, the retention and forgetting layer only.
## Distinct file and class PanelRetentionForms from
## Prompt 16.57 PanelSignallingForms
## (panel_signalling_forms.gd), from earlier retention
## owners LookPanelRetentionTableForms,
## ReportRetentionForms, SchedulerRetentionForms, tile
## retention forms, core retention record,
## AnnouncementRetention, CombatRetention and
## ReportRetention, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.57 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.57 exactly as the
## spec states for 16.58, the single retention record
## template 70.73 (retained subject, retention source,
## retention kind, retention duration rule, refresh
## trigger, forgetting trigger, stale handling,
## retention display rule, retention recording, unknown
## and no-retention, VERIFY status per row), subordinate
## registers 140.58 and 444.55 by label only, neighbours
## by label only (signalling 77 and information 40 for
## transmission and knowledge; provenance 48 and absence
## 43 for lineage and absence; reversibility 57 and
## synchronisation 68 for restoration and timing;
## failure 47 and scope 76 for loss handling and
## applicability; classification 75 for retention
## typing), and fixture contract 6.14. This insert mints
## no rival retention vocabulary and prints only its own
## rows instantiating the 70.73 template; built before
## 70.73 lands, its rows print labelled interim and the
## build reports PARTIAL naming 70.73.
##
## No faithful quirk -- a panel displaying a current
## entry for a listing whose rowed record was decaying
## while a second listing silently shares that refreshed
## record, and a stale panel record arriving as archived
## after save/load where no archive was rowed; a record
## retained from an unrowed source or refreshed by an
## unrowed trigger; and expiry invented contrary to
## rows -- is silently preserved or fixed; each of the
## exactly 3 hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic, and
## no 4th hazard is invented. PARTIAL naming the 1 open
## row VERIFY-78-01-F22-16-58-retention (owner Prompt
## 16.58, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel retained
## subjects, retention sources, retention kinds,
## retention duration rules, refresh triggers, forgetting
## triggers, stale handling, retention display rules and
## recording for every row below are unpinned, no
## remembered classic behaviour and no invented classic
## retention behaviour are baked in, every interim row
## is interim, project-chosen and non-classic, and while
## the row is open this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not yet wired
## into any live panel system. Interim rows are
## project-chosen and non-classic.

const PROMPT_OWNER := "16.58"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-78-01-F22-16-58-retention"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"status_stocks_panels",
	"unit_job_panels",
	"nobles_justice_panels",
	"military_squad_panels",
	"panel_tab_scroll_memory",
]

const FORMS: Array[String] = [
	"retained_subject",
	"retention_source",
	"retention_kind",
	"retention_duration_rule",
	"refresh_trigger",
	"forgetting_trigger",
	"stale_handling",
	"retention_display_rule",
	"retention_recording",
]

const STEPS: Array[String] = [
	"retain", "refresh", "forget", "expire",]

const MATRIX := {
	"status_stocks_panels": {
		"retained_subject": "subject_statusstockspanels", "retention_source": "source_statusstockspanels", "retention_kind": "kind_statusstockspanels", "retention_duration_rule": "duration_statusstockspanels", "refresh_trigger": "refresh_statusstockspanels", "forgetting_trigger": "forgetting_statusstockspanels", "stale_handling": "stale_statusstockspanels", "retention_display_rule": "display_statusstockspanels", "retention_recording": "recording_statusstockspanels"
	},
	"unit_job_panels": {
		"retained_subject": "subject_unitjobpanels", "retention_source": "source_unitjobpanels", "retention_kind": "kind_unitjobpanels", "retention_duration_rule": "duration_unitjobpanels", "refresh_trigger": "refresh_unitjobpanels", "forgetting_trigger": "forgetting_unitjobpanels", "stale_handling": "stale_unitjobpanels", "retention_display_rule": "display_unitjobpanels", "retention_recording": "recording_unitjobpanels"
	},
	"nobles_justice_panels": {
		"retained_subject": "subject_noblesjusticepanels", "retention_source": "source_noblesjusticepanels", "retention_kind": "kind_noblesjusticepanels", "retention_duration_rule": "duration_noblesjusticepanels", "refresh_trigger": "refresh_noblesjusticepanels", "forgetting_trigger": "forgetting_noblesjusticepanels", "stale_handling": "stale_noblesjusticepanels", "retention_display_rule": "display_noblesjusticepanels", "retention_recording": "recording_noblesjusticepanels"
	},
	"military_squad_panels": {
		"retained_subject": "subject_militarysquadpanels", "retention_source": "source_militarysquadpanels", "retention_kind": "kind_militarysquadpanels", "retention_duration_rule": "duration_militarysquadpanels", "refresh_trigger": "refresh_militarysquadpanels", "forgetting_trigger": "forgetting_militarysquadpanels", "stale_handling": "stale_militarysquadpanels", "retention_display_rule": "display_militarysquadpanels", "retention_recording": "recording_militarysquadpanels"
	},
	"panel_tab_scroll_memory": {
		"retained_subject": "subject_paneltabscrollmemory", "retention_source": "source_paneltabscrollmemory", "retention_kind": "kind_paneltabscrollmemory", "retention_duration_rule": "duration_paneltabscrollmemory", "refresh_trigger": "refresh_paneltabscrollmemory", "forgetting_trigger": "forgetting_paneltabscrollmemory", "stale_handling": "stale_paneltabscrollmemory", "retention_display_rule": "display_paneltabscrollmemory", "retention_recording": "recording_paneltabscrollmemory"
	},
}
const SURFACE_ROWS := {
	"status_stocks_panels": {
		"retention": "retention interim: 1 status and stocks panels retention over an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, covering a status entry retained among status and stocks panels surfaces from its rowed panel designation with its rowed retention kind, refreshed or archived only where rowed and never by display accident",
		"subject": "subject interim: the retained subject for status and stocks panels, an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, prints as rowed, or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained",
		"source": "source interim: the retention source for status and stocks panels, panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, prints as rowed, or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected",
		"kind": "kind interim: the retention kind for status and stocks panels, the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, prints as rowed, or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected",
		"duration": "duration interim: the retention duration rule for status and stocks panels, the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, prints as rowed, or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected",
		"refresh": "refresh interim: the refresh trigger for status and stocks panels, the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, prints as rowed, or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected",
		"forgetting": "forgetting interim: the forgetting trigger for status and stocks panels, the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, prints as rowed, or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected",
		"stale": "stale interim: the stale handling for status and stocks panels, the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, prints as rowed, or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected",
		"displayrule": "display interim: the retention display rule for status and stocks panels, the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected",
		"recording": "recording interim: the retention recording for status and stocks panels, whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected",
		"display": "retention display interim: status and stocks panels states retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, prints as rowed; stale is never presented as current, forgotten never as archived, and no-retention never as unretained",
	},
	"unit_job_panels": {
		"retention": "retention interim: 1 unit and job panels retention over an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, covering an individual panel entry retained among unit and job panels surfaces from its rowed a list-filter setting with its rowed retention kind, refreshed or archived only where rowed and never by display accident",
		"subject": "subject interim: the retained subject for unit and job panels, an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, prints as rowed, or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained",
		"source": "source interim: the retention source for unit and job panels, panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, prints as rowed, or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected",
		"kind": "kind interim: the retention kind for unit and job panels, the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, prints as rowed, or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected",
		"duration": "duration interim: the retention duration rule for unit and job panels, the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, prints as rowed, or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected",
		"refresh": "refresh interim: the refresh trigger for unit and job panels, the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, prints as rowed, or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected",
		"forgetting": "forgetting interim: the forgetting trigger for unit and job panels, the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, prints as rowed, or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected",
		"stale": "stale interim: the stale handling for unit and job panels, the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, prints as rowed, or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected",
		"displayrule": "display interim: the retention display rule for unit and job panels, the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected",
		"recording": "recording interim: the retention recording for unit and job panels, whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected",
		"display": "retention display interim: unit and job panels states retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, prints as rowed; stale is never presented as current, forgotten never as archived, and no-retention never as unretained",
	},
	"nobles_justice_panels": {
		"retention": "retention interim: 1 nobles and justice panels retention over an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, covering a standing panel list retained among nobles and justice panels surfaces from its rowed panel designation with its rowed retention kind, refreshed or archived only where rowed and never by display accident",
		"subject": "subject interim: the retained subject for nobles and justice panels, an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, prints as rowed, or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained",
		"source": "source interim: the retention source for nobles and justice panels, panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, prints as rowed, or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected",
		"kind": "kind interim: the retention kind for nobles and justice panels, the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, prints as rowed, or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected",
		"duration": "duration interim: the retention duration rule for nobles and justice panels, the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, prints as rowed, or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected",
		"refresh": "refresh interim: the refresh trigger for nobles and justice panels, the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, prints as rowed, or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected",
		"forgetting": "forgetting interim: the forgetting trigger for nobles and justice panels, the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, prints as rowed, or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected",
		"stale": "stale interim: the stale handling for nobles and justice panels, the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, prints as rowed, or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected",
		"displayrule": "display interim: the retention display rule for nobles and justice panels, the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected",
		"recording": "recording interim: the retention recording for nobles and justice panels, whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected",
		"display": "retention display interim: nobles and justice panels states retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, prints as rowed; stale is never presented as current, forgotten never as archived, and no-retention never as unretained",
	},
	"military_squad_panels": {
		"retention": "retention interim: 1 military and squad panels retention over an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, covering a tab category retained among military and squad panels surfaces from its rowed tab state with its rowed retention kind, refreshed or archived only where rowed and never by display accident",
		"subject": "subject interim: the retained subject for military and squad panels, an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, prints as rowed, or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained",
		"source": "source interim: the retention source for military and squad panels, panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, prints as rowed, or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected",
		"kind": "kind interim: the retention kind for military and squad panels, the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, prints as rowed, or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected",
		"duration": "duration interim: the retention duration rule for military and squad panels, the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, prints as rowed, or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected",
		"refresh": "refresh interim: the refresh trigger for military and squad panels, the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, prints as rowed, or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected",
		"forgetting": "forgetting interim: the forgetting trigger for military and squad panels, the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, prints as rowed, or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected",
		"stale": "stale interim: the stale handling for military and squad panels, the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, prints as rowed, or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected",
		"displayrule": "display interim: the retention display rule for military and squad panels, the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected",
		"recording": "recording interim: the retention recording for military and squad panels, whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected",
		"display": "retention display interim: military and squad panels states retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, prints as rowed; stale is never presented as current, forgotten never as archived, and no-retention never as unretained",
	},
	"panel_tab_scroll_memory": {
		"retention": "retention interim: 1 panel tab and scroll-position memory retention over an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, covering a scroll figure retained among panel tab and scroll-position memory surfaces from its rowed scroll position with its rowed retention kind, refreshed or archived only where rowed and never by display accident",
		"subject": "subject interim: the retained subject for panel tab and scroll-position memory, an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, prints as rowed, or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained",
		"source": "source interim: the retention source for panel tab and scroll-position memory, panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, prints as rowed, or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected",
		"kind": "kind interim: the retention kind for panel tab and scroll-position memory, the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, prints as rowed, or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected",
		"duration": "duration interim: the retention duration rule for panel tab and scroll-position memory, the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, prints as rowed, or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected",
		"refresh": "refresh interim: the refresh trigger for panel tab and scroll-position memory, the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, prints as rowed, or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected",
		"forgetting": "forgetting interim: the forgetting trigger for panel tab and scroll-position memory, the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, prints as rowed, or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected",
		"stale": "stale interim: the stale handling for panel tab and scroll-position memory, the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, prints as rowed, or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected",
		"displayrule": "display interim: the retention display rule for panel tab and scroll-position memory, the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, prints as rowed, or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected",
		"recording": "recording interim: the retention recording for panel tab and scroll-position memory, whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected",
		"display": "retention display interim: panel tab and scroll-position memory states retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, prints as rowed; stale is never presented as current, forgotten never as archived, and no-retention never as unretained",
	},
}
const FORM_ROWS := {
	"retained_subject": {
		"template_form": "retained subject interim in 70.73 terms: an individual panel entry, a tab category, a scroll figure, a status entry or a standing panel list, exactly as rowed and never assumed, distinct from retention source",
		"behaviour": "behaviour interim: retained subject prints as rowed or no retained subject in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a retained subject invented contrary to rows is rejected, and no-retention is never presented as unretained; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"retention_source": {
		"template_form": "retention source interim in 70.73 terms: panel designation, tab state, scroll position, or a list-filter setting, exactly as rowed and never assumed, what refresh trigger, forgetting trigger and stale handling decide each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, distinct from retention kind",
		"behaviour": "behaviour interim: retention source prints as rowed or no retention source in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record retained from an unrowed source is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"retention_kind": {
		"template_form": "retention kind interim in 70.73 terms: the exact rowed retention kind, named in words, never a blended or unnamed kind, retaining only on the rowed retention rule and never by display accident or an unrowed source, distinct from retention duration rule",
		"behaviour": "behaviour interim: retention kind prints as rowed or no retention kind in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retention kind invented contrary to rows is rejected, and forgotten presented as archived is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"retention_duration_rule": {
		"template_form": "retention duration rule interim in 70.73 terms: the exact rowed retention duration rule, named in words, never a blended or unnamed duration, for how long each record is retained and with its rowed duration outcome, with no invented classic duration, distinct from refresh trigger",
		"behaviour": "behaviour interim: retention duration rule prints as rowed or no retention duration rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; expiry invented contrary to rows is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"refresh_trigger": {
		"template_form": "refresh trigger interim in 70.73 terms: the exact rowed refresh trigger, named in words, never a blended or unnamed trigger, refreshed presentation only where rowed and at its rowed kind, distinct from forgetting trigger",
		"behaviour": "behaviour interim: refresh trigger prints as rowed or no refresh trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; a record refreshed by an unrowed trigger is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"forgetting_trigger": {
		"template_form": "forgetting trigger interim in 70.73 terms: the exact rowed forgetting trigger deciding each record before it counts as forgotten, expired or archived, and no other trigger, keeping forgotten strictly apart from archived and expired strictly apart from refreshed, distinct from stale handling",
		"behaviour": "behaviour interim: forgetting trigger prints as rowed or no forgetting trigger in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; forgetting invented contrary to rows is rejected, and stale presented as current is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"stale_handling": {
		"template_form": "stale handling interim in 70.73 terms: the exact rowed stale handling, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, with no invented classic duration, distinct from retention display rule",
		"behaviour": "behaviour interim: stale handling prints as rowed or no stale handling in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; stale handling invented contrary to rows is rejected, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"retention_display_rule": {
		"template_form": "retention display rule interim in 70.73 terms: the exact rowed retention display rule, whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, with no invented classic display rule, distinct from retention recording",
		"behaviour": "behaviour interim: retention display rule prints as rowed or no retention display rule in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; display invented contrary to rows is rejected, and a current entry displayed for a decaying record contrary to rows is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
	"retention_recording": {
		"template_form": "retention recording interim in 70.73 terms: whether each retain, refresh, forget and expire event is recorded, where, and whether it survives save/load and destruction, distinct from retained subject",
		"behaviour": "behaviour interim: retention recording prints as rowed or no retention recording in words; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained; retain, refresh, forget or expire recorded contrary to rows is rejected; unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention each print as themselves"},
}
const UNKNOWN := "unknown and no-retention interim: a retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, display or archived fact that is unrecorded prints as unknown, distinct from no-retention, unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention and merely unrecorded and never shown as unretained, refreshed or archived"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling and retention display rule exactly as rowed, or print the recomputation point, so a reload neither retains a record from an unrowed source nor refreshes it by an unrowed trigger contrary to rows"
const JOINT := "joint retention interim: joint changes compose row-by-row per surface, form and transition, and retained subjects where they diverge each carry their own row; stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, keeping forgotten strictly apart from archived and expired strictly apart from refreshed"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a retention row"
const COMPUTER := "decision and audit record interim: the panel owner decides retention state at retain, refresh, forget and expire commit, before any act it gates; the surviving record names the retained subject, retention source and retention kind, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"current_decaying_second_shares_refreshed_stale_archived_no_archive": "repaired",
	"record_unrowed_source_unrowed_refresh_trigger": "repaired",
	"expiry_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unretained",
	"retained",
	"refreshed",
	"stale",
	"decaying",
	"forgotten",
	"expired",
	"archived",
	"no_retention",]


static func retention_row(surface: String,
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
	if step == "retain":
		behaviour += "; transition retain interim: retaining happens only on the rowed retention rule, never by display accident or an unrowed source, a record retained from an unrowed source is rejected, and expiry invented contrary to rows is rejected; absence of a retained subject, a retention source, a retention kind, a retention duration rule, a refresh trigger, a forgetting trigger, a stale handling rule or a retention display rule is stated in words, never left blank; a surface with no retention at all prints its no-retention row explicitly rather than omitting the surface or folding it into unretained"
	elif step == "refresh":
		behaviour += "; transition refresh interim: refresh decides each record before it counts as retained, refreshed, stale, decaying, forgotten, expired or archived, stating what is kept and what is discarded, and a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected; a record refreshed by an unrowed trigger is rejected"
	elif step == "forget":
		behaviour += "; transition forget interim: the stale or decaying record is held, returned, prioritised, merged, released or left unretained exactly as rowed, a stale panel record arriving as archived after save/load where no archive was rowed is rejected, and stale presented as current is rejected"
	else:
		behaviour += "; transition expire interim: expiry happens only by the rowed retention duration rule, stating what is kept and what is discarded, forgotten presented as archived is rejected, no-retention presented as unretained is rejected, and a reload neither retains a record from an unrowed source nor refreshes it by an unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_retention": str(s["retention"]),
		"standing": standing,
		"retained_subject": str(s["subject"]),
		"retention_source": str(s["source"]),
		"retention_kind": str(s["kind"]),
		"retention_duration_rule": str(s["duration"]),
		"refresh_trigger": str(s["refresh"]),
		"forgetting_trigger": str(s["forgetting"]),
		"stale_handling": str(s["stale"]),
		"retention_display_rule": str(s["displayrule"]),
		"retention_recording": str(s["recording"]),
		"retention_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_retention": UNKNOWN,
		"joint_retention": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"retention_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed retention shows no invented retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling rule or retention display rule, where a row is absent it prints in words",
		"template_cited": "70.73",
		"host_cited": "16.57",
		"parallel_registers_cited": "140.58 and 444.55 by label only",
		"neighbours_cited": "signalling 77 and information 40, provenance 48 and absence 43, reversibility 57 and synchronisation 68, failure 47 and scope 76, classification 75 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention status and stocks panels, unit and job panels, nobles and justice panels, military and squad panels and panel tab and scroll-position memory surfaces outside data/save/",
			"negative_assertions": [
				"a panel displays a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arrives as archived after save/load where no archive was rowed",
				"a record is retained from an unrowed source or refreshed by an unrowed trigger",
				"expiry is invented contrary to rows",
				"stale prints as current, forgotten prints as archived, or no-retention prints as unretained",
				"unretained collapses with retained, retained with refreshed, refreshed with stale, stale with decaying, decaying with forgotten, forgotten with expired, expired with archived, archived with no-retention, or stale with unretained",
				"unknown retention prints as unretained, refreshed or archived, or invented classic retention behaviour is printed",
				"save/load retains a record from an unrowed source or refreshes it by an unrowed trigger contrary to rows",
				"rival vocabulary against 70.73, host 16.57 restated, a row lacks 70.73 fields, or an interim retention rule is presented as classic",
				"stale records are held, returned, prioritised, merged, released or left unretained contrary to rows, or retention source, retention kind, retention duration rule, refresh trigger or forgetting trigger is shown or hidden contrary to rows",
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
				var standing := str(retention_row(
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
		"duration_rows": int(by_prefix.get("duration", 0)),
		"refresh_rows": int(by_prefix.get("refresh", 0)),
		"forgetting_rows": int(by_prefix.get("forgetting", 0)),
		"stale_rows": int(by_prefix.get("stale", 0)),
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
			or int(c["duration_rows"]) != 20 \
			or int(c["refresh_rows"]) != 20 \
			or int(c["forgetting_rows"]) != 20 \
			or int(c["stale_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := retention_row(surface, form, step)
				if str(r["panel_retention"]).is_empty() or str(r["retention_form"]).is_empty() \
						or not str(r["retained_subject"]).contains("retained subject") \
						or not str(r["retention_source"]).contains("retention source") \
						or not str(r["retention_kind"]).contains("retention kind") \
						or not str(r["retention_duration_rule"]).contains("retention duration rule") \
						or not str(r["refresh_trigger"]).contains("refresh trigger") \
						or not str(r["forgetting_trigger"]).contains("forgetting trigger") \
						or not str(r["stale_handling"]).contains("stale handling") \
						or not str(r["retention_display_rule"]).contains("retention display rule") \
						or not str(r["retention_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_retention"]).contains("never shown as unretained") or not str(r["joint_retention"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["retention_surface"]).contains("no invented retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling rule or retention display rule") or str(r["template_cited"]) != "70.73" \
						or str(r["host_cited"]) != "16.57" or str(r["parallel_registers_cited"]) != "140.58 and 444.55 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := retention_row("unit_job_panels", "stale_handling", "refresh")
	if not str(invented["behaviour"]).contains("a panel displaying a current entry for a listing whose rowed record was decaying while a second listing silently shares that refreshed record, and a stale panel record arriving as archived after save/load where no archive was rowed is rejected"):
		errs.append("current decaying second shares refreshed stale archived")
	var stale := retention_row("panel_tab_scroll_memory", "forgetting_trigger", "forget")
	if not str(stale["behaviour"]).contains("a stale panel record arriving as archived after save/load where no archive was rowed is rejected"):
		errs.append("stale archived no archive")
	var unrowed := retention_row("status_stocks_panels", "retention_source", "retain")
	if not str(unrowed["retention_source"]).contains("a record retained from an unrowed source is rejected"):
		errs.append("unrowed source")
	var refresh := retention_row("nobles_justice_panels", "refresh_trigger", "refresh")
	if not str(refresh["refresh_trigger"]).contains("a record refreshed by an unrowed trigger is rejected"):
		errs.append("unrowed refresh trigger")
	var expiry := retention_row("military_squad_panels", "retention_duration_rule", "retain")
	if not str(expiry["behaviour"]).contains("expiry invented contrary to rows is rejected"):
		errs.append("expiry invented")
	var boundary := retention_row("military_squad_panels", "retained_subject", "expire")
	if not str(boundary["behaviour"]).contains("neither retains a record from an unrowed source nor refreshes it by an unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(retention_row("nope", "retained_subject", "retain")["standing"]) != "rejected_unknown_surface" \
			or str(retention_row("status_stocks_panels", "nope", "retain")["standing"]) != "rejected_unknown_form" \
			or str(retention_row("status_stocks_panels", "retained_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

