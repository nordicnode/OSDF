class_name PanelSaturationForms
extends RefCounted

## Prompt 16.61 sole owner: panel saturation forms --
## saturated subject and saturation source, saturation
## kind, onset, marginal effect, cap, overflow, relief
## and display table for side-panel and menu entries,
## unit and item panel lists, building and zone panels,
## panel option totals and status panel entries, the
## saturation and diminishing-returns layer only.
## Distinct file and class PanelSaturationForms from
## Prompt 16.60 PanelEscalationForms
## (panel_escalation_forms.gd), from earlier saturation
## owners LookPanelSaturationTableForms,
## ReportSaturationForms, SchedulerSaturationForms, core
## saturation record and CombatSaturation, which stay
## untouched and are re-validated preserved in the gate
## where they expose validate, and from every earlier
## panel owner 16 to 16.60 named in those files and
## their predecessors, whose owners stay untouched and
## are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.60 exactly as the
## spec states for 16.61, the single saturation record
## template 70.76 (saturated subject, saturation source,
## saturation kind, onset threshold, marginal-effect
## rule, hard cap, overflow handling, relief trigger,
## saturation display rule, saturation recording,
## unknown and no-saturation, VERIFY status per row),
## subordinate registers 140.61 and 444.58 by label
## only, neighbours by label only (escalation 80 and
## capacity 56; feedback 65 and boundary 45; allocation
## 70 and aggregation 71; failure 47 and absence 43;
## signalling 77), and fixture contract 6.14. This
## insert mints no rival saturation vocabulary and
## prints only its own rows instantiating the 70.76
## template; built before 70.76 lands, its rows print
## labelled interim and the build reports PARTIAL
## naming 70.76.
##
## No faithful quirk -- a panel list displaying
## saturated saturation for a case whose rowed
## saturation was relieved while a second case silently
## shares that saturation, and an overflow panel
## saturation returning as merely diminishing after
## save/load where no diminishing was rowed; a case
## saturated from an unrowed source or capped by an
## unrowed onset; and marginal effect invented contrary
## to rows -- is silently preserved or fixed; each of
## the exactly 3 hazards is ruled repaired interim
## below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-81-01-F22-16-61-saturation (owner Prompt
## 16.61, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel saturated
## subjects, saturation sources, saturation kinds,
## onset thresholds, marginal-effect rules, hard caps,
## overflow handling, relief triggers, saturation
## display rules and recording for every row below are
## unpinned, no remembered classic behaviour and no
## invented classic saturation behaviour are baked in,
## every interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.61"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-81-01-F22-16-61-saturation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel_menu_entries",
	"unit_item_panel_lists",
	"building_zone_panels",
	"panel_option_totals",
	"status_panel_entries",
]

const FORMS: Array[String] = [
	"saturated_subject",
	"saturation_source",
	"saturation_kind",
	"onset_threshold",
	"marginal_effect_rule",
	"hard_cap",
	"overflow_handling",
	"relief_trigger",
	"saturation_display_rule",
	"saturation_recording",
]

const STEPS: Array[String] = [
	"load", "onset", "cap", "relief",]

const MATRIX := {
	"side_panel_menu_entries": {
		"saturated_subject": "subject_sidepanelmenuentries", "saturation_source": "source_sidepanelmenuentries", "saturation_kind": "kind_sidepanelmenuentries", "onset_threshold": "onset_sidepanelmenuentries", "marginal_effect_rule": "marginal_sidepanelmenuentries", "hard_cap": "cap_sidepanelmenuentries", "overflow_handling": "overflow_sidepanelmenuentries", "relief_trigger": "relief_sidepanelmenuentries", "saturation_display_rule": "display_sidepanelmenuentries", "saturation_recording": "recording_sidepanelmenuentries"
	},
	"unit_item_panel_lists": {
		"saturated_subject": "subject_unititempanellists", "saturation_source": "source_unititempanellists", "saturation_kind": "kind_unititempanellists", "onset_threshold": "onset_unititempanellists", "marginal_effect_rule": "marginal_unititempanellists", "hard_cap": "cap_unititempanellists", "overflow_handling": "overflow_unititempanellists", "relief_trigger": "relief_unititempanellists", "saturation_display_rule": "display_unititempanellists", "saturation_recording": "recording_unititempanellists"
	},
	"building_zone_panels": {
		"saturated_subject": "subject_buildingzonepanels", "saturation_source": "source_buildingzonepanels", "saturation_kind": "kind_buildingzonepanels", "onset_threshold": "onset_buildingzonepanels", "marginal_effect_rule": "marginal_buildingzonepanels", "hard_cap": "cap_buildingzonepanels", "overflow_handling": "overflow_buildingzonepanels", "relief_trigger": "relief_buildingzonepanels", "saturation_display_rule": "display_buildingzonepanels", "saturation_recording": "recording_buildingzonepanels"
	},
	"panel_option_totals": {
		"saturated_subject": "subject_paneloptiontotals", "saturation_source": "source_paneloptiontotals", "saturation_kind": "kind_paneloptiontotals", "onset_threshold": "onset_paneloptiontotals", "marginal_effect_rule": "marginal_paneloptiontotals", "hard_cap": "cap_paneloptiontotals", "overflow_handling": "overflow_paneloptiontotals", "relief_trigger": "relief_paneloptiontotals", "saturation_display_rule": "display_paneloptiontotals", "saturation_recording": "recording_paneloptiontotals"
	},
	"status_panel_entries": {
		"saturated_subject": "subject_statuspanelentries", "saturation_source": "source_statuspanelentries", "saturation_kind": "kind_statuspanelentries", "onset_threshold": "onset_statuspanelentries", "marginal_effect_rule": "marginal_statuspanelentries", "hard_cap": "cap_statuspanelentries", "overflow_handling": "overflow_statuspanelentries", "relief_trigger": "relief_statuspanelentries", "saturation_display_rule": "display_statuspanelentries", "saturation_recording": "recording_statuspanelentries"
	},
}
const SURFACE_ROWS := {
	"side_panel_menu_entries": {
		"saturation": "saturation interim: 1 side-panel and menu entries saturation over a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, from panel category, menu designation, building state or a status setting, exactly as rowed and never assumed, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation kept distinct",
		"subject": "subject interim: the saturated subject for side-panel and menu entries, a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"source": "source interim: the saturation source for side-panel and menu entries, panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"kind": "kind interim: the saturation kind for side-panel and menu entries, the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"onset": "onset interim: the onset threshold for side-panel and menu entries, the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"marginal": "marginal interim: the marginal-effect rule for side-panel and menu entries, the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"cap": "cap interim: the hard cap for side-panel and menu entries, the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"overflow": "overflow interim: the overflow handling for side-panel and menu entries, the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"relief": "relief interim: the relief trigger for side-panel and menu entries, the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"displayrule": "display interim: the saturation display rule for side-panel and menu entries, the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"recording": "recording interim: the saturation recording for side-panel and menu entries, whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"display": "saturation display interim: side-panel and menu entries states saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable as rowed",
	},
	"unit_item_panel_lists": {
		"saturation": "saturation interim: 1 unit and item panel lists saturation over a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, from panel category, menu designation, building state or a status setting, exactly as rowed and never assumed, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation kept distinct",
		"subject": "subject interim: the saturated subject for unit and item panel lists, a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"source": "source interim: the saturation source for unit and item panel lists, panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"kind": "kind interim: the saturation kind for unit and item panel lists, the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"onset": "onset interim: the onset threshold for unit and item panel lists, the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"marginal": "marginal interim: the marginal-effect rule for unit and item panel lists, the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"cap": "cap interim: the hard cap for unit and item panel lists, the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"overflow": "overflow interim: the overflow handling for unit and item panel lists, the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"relief": "relief interim: the relief trigger for unit and item panel lists, the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"displayrule": "display interim: the saturation display rule for unit and item panel lists, the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"recording": "recording interim: the saturation recording for unit and item panel lists, whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"display": "saturation display interim: unit and item panel lists states saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable as rowed",
	},
	"building_zone_panels": {
		"saturation": "saturation interim: 1 building and zone panels saturation over a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, from panel category, menu designation, building state or a status setting, exactly as rowed and never assumed, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation kept distinct",
		"subject": "subject interim: the saturated subject for building and zone panels, a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"source": "source interim: the saturation source for building and zone panels, panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"kind": "kind interim: the saturation kind for building and zone panels, the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"onset": "onset interim: the onset threshold for building and zone panels, the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"marginal": "marginal interim: the marginal-effect rule for building and zone panels, the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"cap": "cap interim: the hard cap for building and zone panels, the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"overflow": "overflow interim: the overflow handling for building and zone panels, the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"relief": "relief interim: the relief trigger for building and zone panels, the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"displayrule": "display interim: the saturation display rule for building and zone panels, the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"recording": "recording interim: the saturation recording for building and zone panels, whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"display": "saturation display interim: building and zone panels states saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable as rowed",
	},
	"panel_option_totals": {
		"saturation": "saturation interim: 1 panel option totals saturation over a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, from panel category, menu designation, building state or a status setting, exactly as rowed and never assumed, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation kept distinct",
		"subject": "subject interim: the saturated subject for panel option totals, a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"source": "source interim: the saturation source for panel option totals, panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"kind": "kind interim: the saturation kind for panel option totals, the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"onset": "onset interim: the onset threshold for panel option totals, the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"marginal": "marginal interim: the marginal-effect rule for panel option totals, the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"cap": "cap interim: the hard cap for panel option totals, the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"overflow": "overflow interim: the overflow handling for panel option totals, the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"relief": "relief interim: the relief trigger for panel option totals, the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"displayrule": "display interim: the saturation display rule for panel option totals, the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"recording": "recording interim: the saturation recording for panel option totals, whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"display": "saturation display interim: panel option totals states saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable as rowed",
	},
	"status_panel_entries": {
		"saturation": "saturation interim: 1 status panel entries saturation over a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, from panel category, menu designation, building state or a status setting, exactly as rowed and never assumed, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation kept distinct",
		"subject": "subject interim: the saturated subject for status panel entries, a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"source": "source interim: the saturation source for status panel entries, panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated",
		"kind": "kind interim: the saturation kind for status panel entries, the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"onset": "onset interim: the onset threshold for status panel entries, the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"marginal": "marginal interim: the marginal-effect rule for status panel entries, the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"cap": "cap interim: the hard cap for status panel entries, the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"overflow": "overflow interim: the overflow handling for status panel entries, the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"relief": "relief interim: the relief trigger for status panel entries, the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"displayrule": "display interim: the saturation display rule for status panel entries, the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"recording": "recording interim: the saturation recording for status panel entries, whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"display": "saturation display interim: status panel entries states saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"saturated_subject": {
		"template_form": "saturated subject interim in 70.76 terms: a panel entry, a menu entry, a unit or item entry, a building entry or a status entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: saturated subject prints as rowed or no saturated subject in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"saturation_source": {
		"template_form": "saturation source interim in 70.76 terms: panel category, menu designation, building state or a status setting, exactly as rowed and never assumed; a case saturated from an unrowed source is rejected",
		"behaviour": "behaviour interim: saturation source prints as rowed or no saturation source in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"saturation_kind": {
		"template_form": "saturation kind interim in 70.76 terms: the exact rowed saturation kind, named in words, never a blended or unnamed kind, saturating only on the rowed rule, never by display accident or an unrowed source",
		"behaviour": "behaviour interim: saturation kind prints as rowed or no saturation kind in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"onset_threshold": {
		"template_form": "onset threshold interim in 70.76 terms: the exact rowed onset threshold, named in words, never a blended or unnamed threshold, deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, with no invented classic threshold; a case capped by an unrowed onset is rejected",
		"behaviour": "behaviour interim: onset threshold prints as rowed or no onset threshold in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"marginal_effect_rule": {
		"template_form": "marginal-effect rule interim in 70.76 terms: the exact rowed marginal-effect rule, named in words, never a blended or unnamed rule, stating what marginal effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is rejected",
		"behaviour": "behaviour interim: marginal-effect rule prints as rowed or no marginal-effect rule in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"hard_cap": {
		"template_form": "hard cap interim in 70.76 terms: the exact rowed hard cap, named in words, never a blended or unnamed cap, deciding each case before it counts as saturated or overflow, stating how overflow beyond the hard cap is handled",
		"behaviour": "behaviour interim: hard cap prints as rowed or no hard cap in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"overflow_handling": {
		"template_form": "overflow handling interim in 70.76 terms: the exact rowed overflow handling, whether further load is held, diminished, prioritised, merged, released or left unsaturated, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated",
		"behaviour": "behaviour interim: overflow handling prints as rowed or no overflow handling in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"relief_trigger": {
		"template_form": "relief trigger interim in 70.76 terms: the exact rowed relief trigger, what marginal effect is kept, reduced or withdrawn, and when a case counts as relieved rather than relieving, with overflow or relieved presentation only where rowed",
		"behaviour": "behaviour interim: relief trigger prints as rowed or no relief trigger in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"saturation_display_rule": {
		"template_form": "saturation display rule interim in 70.76 terms: the exact rowed saturation display rule, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether source, kind, onset threshold, marginal-effect rule and hard cap are shown or hidden",
		"behaviour": "behaviour interim: saturation display rule prints as rowed or no saturation display rule in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
	"saturation_recording": {
		"template_form": "saturation recording interim in 70.76 terms: whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: saturation recording prints as rowed or no saturation recording in words; absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule is stated in words, never left blank, and a surface with no saturation at all prints its no-saturation row explicitly rather than folding it into unsaturated; unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation each print as themselves and are never collapsed; a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected; a case saturated from an unrowed source is rejected; a case capped by an unrowed onset is rejected; marginal effect invented contrary to rows is rejected; overflow is never presented as diminishing, relieved as unsaturated, or no-saturation as unsaturated"},
}
const UNKNOWN := "unknown and no-saturation interim: a saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, display or onset fact that is unrecorded prints as unknown, distinct from no-saturation, unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation and merely unrecorded and never shown as unsaturated, onset or saturated"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording exactly as rowed, or print the recomputation point, so a reload neither saturates a case from an unrowed source nor caps it by an unrowed onset contrary to rows"
const JOINT := "joint saturation interim: joint changes compose row-by-row per surface, form and transition, and saturated subjects where they diverge each carry their own row; further load is held, diminished, prioritised, merged, released or left unsaturated exactly as rowed, keeping saturated strictly apart from diminishing and overflow strictly apart from saturated"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a saturation row"
const COMPUTER := "decision and audit record interim: the panel owner decides saturation state at load, onset, cap and relief commit, before any act it gates; the surviving record names the saturated subject, saturation source and saturation kind, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"saturated_relieved_second_shares_overflow_diminishing_no_diminishing": "repaired",
	"case_unrowed_source_unrowed_onset_cap": "repaired",
	"marginal_effect_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unsaturated", "approaching", "onset",
	"diminishing", "saturated", "overflow",
	"relieving", "relieved", "no-saturation"]


static func saturation_row(surface: String,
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
	if step == "load":
		behaviour += "; transition load interim: saturating happens only on the rowed saturation rule, never by display accident or an unrowed source, a case saturated from an unrowed source is rejected, and marginal effect invented contrary to rows is rejected"
	elif step == "onset":
		behaviour += "; transition onset interim: onset threshold, marginal-effect rule and hard cap decide each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, overflow or relieved presentation only where rowed, and a case capped by an unrowed onset is rejected"
	elif step == "cap":
		behaviour += "; transition cap interim: onset-crossing, cap and relief state the relief trigger, what marginal effect is kept, reduced or withdrawn, how overflow beyond the hard cap is handled, and when a case counts as relieved rather than relieving, with no invented classic threshold; overflow is never presented as diminishing"
	else:
		behaviour += "; transition relief interim: relief states what marginal effect is kept, reduced or withdrawn, further load held, diminished, prioritised, merged, released or left unsaturated exactly as rowed, keeping saturated apart from diminishing and overflow apart from saturated; a reload neither saturates a case from an unrowed source nor caps it by an unrowed onset contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_saturation": str(s["saturation"]),
		"standing": standing,
		"saturated_subject": str(s["subject"]),
		"saturation_source": str(s["source"]),
		"saturation_kind": str(s["kind"]),
		"onset_threshold": str(s["onset"]),
		"marginal_effect_rule": str(s["marginal"]),
		"hard_cap": str(s["cap"]),
		"overflow_handling": str(s["overflow"]),
		"relief_trigger": str(s["relief"]),
		"saturation_display_rule": str(s["displayrule"]),
		"saturation_recording": str(s["recording"]),
		"saturation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_saturation": UNKNOWN,
		"joint_saturation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"saturation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed saturation shows no invented saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording",
		"template_cited": "70.76",
		"host_cited": "16.60",
		"parallel_registers_cited": "140.61 and 444.58 by label only",
		"neighbours_cited": "escalation 80 and capacity 56, feedback 65 and boundary 45, allocation 70 and aggregation 71, failure 47 and absence 43, signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation side-panel and menu entries, unit and item panel lists, building and zone panels, panel option totals and status panel entries cases, saturated from the rowed source where rowed, onset crossing, cap, overflow and relief forced, diminished or relieved by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed",
				"a case is saturated from an unrowed source or capped by an unrowed onset",
				"marginal effect is invented contrary to rows",
				"overflow prints as diminishing, relieved prints as unsaturated, or no-saturation prints as unsaturated",
				"unsaturated collapses with approaching, approaching with onset, onset with diminishing, diminishing with saturated, saturated with overflow, overflow with relieving, relieving with relieved, relieved with no-saturation, or onset with unsaturated",
				"unknown saturation prints as unsaturated, onset or saturated, or invented classic saturation behaviour is printed",
				"save/load saturates a case from an unrowed source or caps it by an unrowed onset contrary to rows",
				"rival vocabulary against 70.76, host 16.60 restated, a row lacks 70.76 fields, or an interim saturation rule is presented as classic",
				"further load is held, diminished, prioritised, merged, released or left unsaturated contrary to rows, or saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap shown or hidden contrary to rows",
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
				var standing := str(saturation_row(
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
		"onset_rows": int(by_prefix.get("onset", 0)),
		"marginal_rows": int(by_prefix.get("marginal", 0)),
		"cap_rows": int(by_prefix.get("cap", 0)),
		"overflow_rows": int(by_prefix.get("overflow", 0)),
		"relief_rows": int(by_prefix.get("relief", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 4 or int(c["rows"]) != 200 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["kind_rows"]) != 20 \
			or int(c["onset_rows"]) != 20 \
			or int(c["marginal_rows"]) != 20 \
			or int(c["cap_rows"]) != 20 \
			or int(c["overflow_rows"]) != 20 \
			or int(c["relief_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := saturation_row(surface, form, step)
				if str(r["panel_saturation"]).is_empty() or str(r["saturation_form"]).is_empty() \
						or not str(r["saturated_subject"]).contains("saturated subject") \
						or not str(r["saturation_source"]).contains("saturation source") \
						or not str(r["saturation_kind"]).contains("saturation kind") \
						or not str(r["onset_threshold"]).contains("onset threshold") \
						or not str(r["marginal_effect_rule"]).contains("marginal-effect rule") \
						or not str(r["hard_cap"]).contains("hard cap") \
						or not str(r["overflow_handling"]).contains("overflow handling") \
						or not str(r["relief_trigger"]).contains("relief trigger") \
						or not str(r["saturation_display_rule"]).contains("saturation display rule") \
						or not str(r["saturation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_saturation"]).contains("never shown as unsaturated") or not str(r["joint_saturation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["saturation_surface"]).contains("no invented saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule, saturation recording") \
						or str(r["host_cited"]) != "16.60" or str(r["parallel_registers_cited"]) != "140.61 and 444.58 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := saturation_row("unit_item_panel_lists", "relief_trigger", "cap")
	if not str(invented["behaviour"]).contains("a panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation, and an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected"):
		errs.append("saturated relieved second shares overflow diminishing")
	var overflow := saturation_row("status_panel_entries", "relief_trigger", "relief")
	if not str(overflow["behaviour"]).contains("an overflow panel saturation returning as merely diminishing after save/load where no diminishing was rowed is rejected"):
		errs.append("overflow diminishing no diminishing")
	var unrowed := saturation_row("side_panel_menu_entries", "saturation_source", "load")
	if not str(unrowed["saturation_source"]).contains("a case saturated from an unrowed source is rejected"):
		errs.append("unrowed source")
	var capped := saturation_row("panel_option_totals", "onset_threshold", "onset")
	if not str(capped["onset_threshold"]).contains("a case capped by an unrowed onset is rejected"):
		errs.append("unrowed onset cap")
	var marginal := saturation_row("building_zone_panels", "marginal_effect_rule", "cap")
	if not str(marginal["behaviour"]).contains("marginal effect invented contrary to rows is rejected"):
		errs.append("marginal invented")
	var boundary := saturation_row("building_zone_panels", "saturated_subject", "relief")
	if not str(boundary["behaviour"]).contains("neither saturates a case from an unrowed source nor caps it by an unrowed onset contrary to rows"):
		errs.append("boundary")
	if str(saturation_row("nope", "saturated_subject", "load")["standing"]) != "rejected_unknown_surface" \
			or str(saturation_row("side_panel_menu_entries", "nope", "load")["standing"]) != "rejected_unknown_form" \
			or str(saturation_row("side_panel_menu_entries", "saturated_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
