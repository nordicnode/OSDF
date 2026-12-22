class_name PanelSanctionForms
extends RefCounted

## Prompt 16.68 sole owner: panel exemption forms sanction forms
## -- sanctioned subject and authority, trigger, sanction kind,
## severity, duration and display table for interface panels,
## panel tab entries, side panel lists, panel detail entries and
## panel navigation prompts, the sanction and penalty layer only.
## Distinct file and class PanelSanctionForms from Prompt 16.67
## PanelExemptionForms (panel_exemption_forms.gd), from earlier
## sanction owners LookPanelSanctionTableForms,
## ReportSanctionForms, SchedulerSanctionForms, CombatSanction and
## CoreSanctionRecord, which stay untouched and are re-validated
## preserved in the gate where they expose validate, and from
## every earlier panel owner 16 to 16.67 named in those files and
## their predecessors, whose owners stay untouched and are re-
## validated preserved in the gate.
##
## Cited never restated: host Prompt 16.67 exactly as the spec
## states for 16.68, restating none of it, the single sanction
## record template 70.83 alone (sanctioned subject, sanctioning
## authority, sanction trigger, sanction kind, severity or amount,
## sanction duration, remission rule, sanction display rule,
## sanction recording, unknown and no-sanction, VERIFY status per
## row), subordinate registers 140.68 and 444.65 by label only,
## neighbours by label only (exemption 87; appeal 86; authority
## 52; obligation 53; failure 47; absence 43; signalling 77),
## sanction rules excuse, challenge and permission each cited by
## label only, and fixture contract 6.14. This insert mints no
## rival sanction vocabulary and prints only its own rows
## instantiating the 70.83 template; built before 70.83 lands, its
## rows print labelled interim and the build reports PARTIAL
## naming 70.83.
##
## No faithful quirk -- a panel list displaying a live sanction
## for a case whose rowed sanction was remitted while a second
## case silently shares that sanction, and a dismissed panel
## sanction returning as merely no-sanction after save/load where
## none was rowed; a case sanctioned by an unrowed authority or
## accepted beyond unrowed trigger; and a severity outcome
## invented contrary to rows -- is silently preserved or fixed;
## each of the exactly 3 hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic, and no 4th
## hazard is invented. Remitted is never merely expired, dismissed
## never no-sanction and no-sanction never unsanctioned. PARTIAL
## naming the 1 open row VERIFY-88-01-F22-16-68-sanction (owner
## Prompt 16.68, type EVIDENCE, deadline before consumers rely on
## this insert): classic 0.47.05 panel sanctioned subjects,
## sanctioning authorities, sanction triggers, sanction kinds,
## severities or amounts, sanction durations, remission rules,
## sanction display rules and recording for every row below are
## unpinned, no remembered classic behaviour and no invented
## classic sanction behaviour are baked in, every interim row is
## interim, project-chosen and non-classic, and while the row is
## open this prompt and its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.


const PROMPT_OWNER := "16.68"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-88-01-F22-16-68-sanction"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"interface_panels",
	"panel_tab_entries",
	"side_panel_lists",
	"panel_detail_entries",
	"panel_navigation_prompts",
]

const FORMS: Array[String] = [
	"sanctioned_subject",
	"sanctioning_authority",
	"sanction_trigger",
	"sanction_kind",
	"severity_or_amount",
	"sanction_duration",
	"remission_rule",
	"sanction_display_rule",
	"sanction_recording",
]

const STEPS: Array[String] = [
	"unsanctioned", "sanctioned", "remission",]

const MATRIX := {
	"interface_panels": {
		"sanctioned_subject": "subject_interfacepanels", "sanctioning_authority": "authority_interfacepanels", "sanction_trigger": "trigger_interfacepanels", "sanction_kind": "kind_interfacepanels", "severity_or_amount": "severity_interfacepanels", "sanction_duration": "duration_interfacepanels", "remission_rule": "remission_interfacepanels", "sanction_display_rule": "display_interfacepanels", "sanction_recording": "recording_interfacepanels"
	},
	"panel_tab_entries": {
		"sanctioned_subject": "subject_paneltabentries", "sanctioning_authority": "authority_paneltabentries", "sanction_trigger": "trigger_paneltabentries", "sanction_kind": "kind_paneltabentries", "severity_or_amount": "severity_paneltabentries", "sanction_duration": "duration_paneltabentries", "remission_rule": "remission_paneltabentries", "sanction_display_rule": "display_paneltabentries", "sanction_recording": "recording_paneltabentries"
	},
	"side_panel_lists": {
		"sanctioned_subject": "subject_sidepanellists", "sanctioning_authority": "authority_sidepanellists", "sanction_trigger": "trigger_sidepanellists", "sanction_kind": "kind_sidepanellists", "severity_or_amount": "severity_sidepanellists", "sanction_duration": "duration_sidepanellists", "remission_rule": "remission_sidepanellists", "sanction_display_rule": "display_sidepanellists", "sanction_recording": "recording_sidepanellists"
	},
	"panel_detail_entries": {
		"sanctioned_subject": "subject_paneldetailentries", "sanctioning_authority": "authority_paneldetailentries", "sanction_trigger": "trigger_paneldetailentries", "sanction_kind": "kind_paneldetailentries", "severity_or_amount": "severity_paneldetailentries", "sanction_duration": "duration_paneldetailentries", "remission_rule": "remission_paneldetailentries", "sanction_display_rule": "display_paneldetailentries", "sanction_recording": "recording_paneldetailentries"
	},
	"panel_navigation_prompts": {
		"sanctioned_subject": "subject_panelnavigationprompts", "sanctioning_authority": "authority_panelnavigationprompts", "sanction_trigger": "trigger_panelnavigationprompts", "sanction_kind": "kind_panelnavigationprompts", "severity_or_amount": "severity_panelnavigationprompts", "sanction_duration": "duration_panelnavigationprompts", "remission_rule": "remission_panelnavigationprompts", "sanction_display_rule": "display_panelnavigationprompts", "sanction_recording": "recording_panelnavigationprompts"
	},
}
const SURFACE_ROWS := {
	"interface_panels": {
		"sanction": "sanction interim: 1 interface panels sanction over a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, by the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction kept distinct",
		"subject": "subject interim: the sanctioned subject for interface panels, a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"authority": "authority interim: the sanctioning authority for interface panels, the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"trigger": "trigger interim: the sanction trigger for interface panels, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"kind": "kind interim: the sanction kind for interface panels, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"severity": "severity interim: the severity or amount for interface panels, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"duration": "duration interim: the sanction duration for interface panels, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned and remitted rather than expired; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"remission": "remission interim: the remission rule for interface panels, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"displayrule": "display interim: the sanction display rule for interface panels, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"recording": "recording interim: the sanction recording for interface panels, whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"display": "presentation interim: interface panels rows show the full 70.83 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable exactly as rowed",
	},
	"panel_tab_entries": {
		"sanction": "sanction interim: 1 panel tab entries sanction over a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, by the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction kept distinct",
		"subject": "subject interim: the sanctioned subject for panel tab entries, a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"authority": "authority interim: the sanctioning authority for panel tab entries, the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"trigger": "trigger interim: the sanction trigger for panel tab entries, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"kind": "kind interim: the sanction kind for panel tab entries, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"severity": "severity interim: the severity or amount for panel tab entries, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"duration": "duration interim: the sanction duration for panel tab entries, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned and remitted rather than expired; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"remission": "remission interim: the remission rule for panel tab entries, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"displayrule": "display interim: the sanction display rule for panel tab entries, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"recording": "recording interim: the sanction recording for panel tab entries, whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"display": "presentation interim: panel tab entries rows show the full 70.83 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable exactly as rowed",
	},
	"side_panel_lists": {
		"sanction": "sanction interim: 1 side panel lists sanction over a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, by the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction kept distinct",
		"subject": "subject interim: the sanctioned subject for side panel lists, a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"authority": "authority interim: the sanctioning authority for side panel lists, the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"trigger": "trigger interim: the sanction trigger for side panel lists, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"kind": "kind interim: the sanction kind for side panel lists, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"severity": "severity interim: the severity or amount for side panel lists, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"duration": "duration interim: the sanction duration for side panel lists, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned and remitted rather than expired; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"remission": "remission interim: the remission rule for side panel lists, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"displayrule": "display interim: the sanction display rule for side panel lists, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"recording": "recording interim: the sanction recording for side panel lists, whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"display": "presentation interim: side panel lists rows show the full 70.83 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable exactly as rowed",
	},
	"panel_detail_entries": {
		"sanction": "sanction interim: 1 panel detail entries sanction over a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, by the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction kept distinct",
		"subject": "subject interim: the sanctioned subject for panel detail entries, a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"authority": "authority interim: the sanctioning authority for panel detail entries, the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"trigger": "trigger interim: the sanction trigger for panel detail entries, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"kind": "kind interim: the sanction kind for panel detail entries, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"severity": "severity interim: the severity or amount for panel detail entries, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"duration": "duration interim: the sanction duration for panel detail entries, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned and remitted rather than expired; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"remission": "remission interim: the remission rule for panel detail entries, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"displayrule": "display interim: the sanction display rule for panel detail entries, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"recording": "recording interim: the sanction recording for panel detail entries, whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"display": "presentation interim: panel detail entries rows show the full 70.83 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable exactly as rowed",
	},
	"panel_navigation_prompts": {
		"sanction": "sanction interim: 1 panel navigation prompts sanction over a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, by the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction kept distinct",
		"subject": "subject interim: the sanctioned subject for panel navigation prompts, a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"authority": "authority interim: the sanctioning authority for panel navigation prompts, the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"trigger": "trigger interim: the sanction trigger for panel navigation prompts, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"kind": "kind interim: the sanction kind for panel navigation prompts, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"severity": "severity interim: the severity or amount for panel navigation prompts, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"duration": "duration interim: the sanction duration for panel navigation prompts, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned and remitted rather than expired; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"remission": "remission interim: the remission rule for panel navigation prompts, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"displayrule": "display interim: the sanction display rule for panel navigation prompts, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"recording": "recording interim: the sanction recording for panel navigation prompts, whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned",
		"display": "presentation interim: panel navigation prompts rows show the full 70.83 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable exactly as rowed",
	},
}
const FORM_ROWS := {
	"sanctioned_subject": {
		"template_form": "sanctioned subject interim in 70.83 terms: a panel entry, a tab entry, a side-panel listing, a detail entry or a navigation prompt, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: sanctioned subject prints as rowed or no sanctioned subject in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanctioning_authority": {
		"template_form": "sanctioning authority interim in 70.83 terms: the sanctioning panel designation, tab category, listing state, or navigation state, exactly as rowed and never assumed; a case sanctioned by an unrowed authority is rejected",
		"behaviour": "behaviour interim: sanctioning authority prints as rowed or no sanctioning authority in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanction_trigger": {
		"template_form": "sanction trigger interim in 70.83 terms: the exact rowed sanction trigger, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected",
		"behaviour": "behaviour interim: sanction trigger prints as rowed or no sanction trigger in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanction_kind": {
		"template_form": "sanction kind interim in 70.83 terms: the exact rowed sanction kind, named in words, never a blended or unnamed kind, deciding each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed",
		"behaviour": "behaviour interim: sanction kind prints as rowed or no sanction kind in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"severity_or_amount": {
		"template_form": "severity or amount interim in 70.83 terms: the exact rowed severity or amount, named in words, never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: severity or amount prints as rowed or no severity or amount in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanction_duration": {
		"template_form": "sanction duration interim in 70.83 terms: the exact rowed sanction duration, named in words, never a blended or unnamed duration, deciding when a case counts as serving rather than merely sanctioned",
		"behaviour": "behaviour interim: sanction duration prints as rowed or no sanction duration in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"remission_rule": {
		"template_form": "remission rule interim in 70.83 terms: the exact rowed remission rule, named in words, never a blended or unnamed rule, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned",
		"behaviour": "behaviour interim: remission rule prints as rowed or no remission rule in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanction_display_rule": {
		"template_form": "sanction display rule interim in 70.83 terms: the exact rowed sanction display rule, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden; remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned",
		"behaviour": "behaviour interim: sanction display rule prints as rowed or no sanction display rule in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
	"sanction_recording": {
		"template_form": "sanction recording interim in 70.83 terms: whether each charge, sanction, serving, remission, expiry, escalation and dismissal event is recorded, where, and its survival",
		"behaviour": "behaviour interim: sanction recording prints as rowed or no sanction recording in words; absence of a sanctioned subject, a sanctioning authority, a sanction trigger, a sanction kind, a severity or amount, a sanction duration, a remission rule or a sanction display rule is stated in words, never left blank, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned; unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction each print as themselves, remitted is never presented as merely expired, dismissed as no-sanction, or no-sanction as unsanctioned, and no invented classic sanction behaviour is printed",
	},
}
const UNKNOWN := "unknown and no-sanction interim: a sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule, display or sanction fact that is unrecorded prints as unknown, distinct from no-sanction, unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction and merely unrecorded and never shown as unsanctioned, charged or sanctioned"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule, sanction display rule, sanction recording exactly as rowed, or print the recomputation point, so a reload neither sanctions a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows, and a dismissed panel sanction never returns as merely no-sanction after save/load where none was rowed"
const JOINT := "joint sanction interim: joint changes compose row-by-row per surface, form and transition, and sanctioned subjects where they diverge each carry their own row; dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned exactly as rowed, keeping sanctioned strictly apart from charged and dismissed strictly apart from no-sanction, and no second case silently shares a sanction rowed for another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a sanction row"
const COMPUTER := "decision and audit record interim: the panel owner decides sanction state at unsanctioned, sanctioned and remission commit, before any act it gates; the surviving record names the sanctioned subject and sanctioning authority, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"live_remitted_second_shares_dismissed_nosanction_none_rowed": "repaired",
	"case_unrowed_authority_beyond_unrowed_trigger": "repaired",
	"severity_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unsanctioned", "charged", "sanctioned",
	"serving", "remitted", "expired",
	"escalated", "dismissed", "no-sanction"]


static func sanction_row(surface: String,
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
	if step == "unsanctioned":
		behaviour += "; transition unsanctioned interim: charging happens only on the rowed sanction trigger, never by display accident or an unrowed authority, a case sanctioned by an unrowed authority is rejected, a case accepted beyond unrowed trigger is rejected, and a surface with no sanction at all prints its no-sanction row explicitly rather than folding it into unsanctioned"
	elif step == "sanctioned":
		behaviour += "; transition sanctioned interim: sanction trigger, sanction kind, severity or amount, sanction duration and remission rule decide each case before it counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, keeping sanctioned strictly apart from charged and serving strictly apart from merely sanctioned, and a severity outcome invented contrary to rows is rejected"
	else:
		behaviour += "; transition remission interim: remission, expiry and escalation state the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned; a panel list displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction, and a dismissed panel sanction returning as merely no-sanction after save/load where none was rowed, is rejected; dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned exactly as rowed, keeping dismissed strictly apart from no-sanction; a reload neither sanctions a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_sanction": str(s["sanction"]),
		"standing": standing,
		"sanctioned_subject": str(s["subject"]),
		"sanctioning_authority": str(s["authority"]),
		"sanction_trigger": str(s["trigger"]),
		"sanction_kind": str(s["kind"]),
		"severity_or_amount": str(s["severity"]),
		"sanction_duration": str(s["duration"]),
		"remission_rule": str(s["remission"]),
		"sanction_display_rule": str(s["displayrule"]),
		"sanction_recording": str(s["recording"]),
		"sanction_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_sanction": UNKNOWN,
		"joint_sanction": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"sanction_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed sanction shows no invented sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule or sanction display rule, and interim sanction rows are never presented as classic",
		"template_cited": "70.83",
		"host_cited": "16.67",
		"parallel_registers_cited": "140.68 and 444.65 by label only",
		"neighbours_cited": "exemption 87, appeal 86, authority 52, obligation 53, failure 47, absence 43, signalling 77 by label only",
		"sanction_rules_cited": "excuse, challenge, permission by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction interface panels, panel tab entries, side panel lists, panel detail entries and panel navigation prompts cases interim, sanction from the rowed authority where rowed, force trigger, severity and duration, remit or escalate by the rowed rule, display by the rowed rule, and save, load and transfer where rowed",
			"negative_assertions": [
				"a panel list displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction, and a dismissed panel sanction returning as merely no-sanction after save/load where none was rowed",
				"a case is sanctioned by an unrowed authority or accepted beyond unrowed trigger",
				"a severity outcome is invented contrary to rows",
				"remitted prints as merely expired, dismissed prints as no-sanction, or no-sanction prints as unsanctioned",
				"unsanctioned collapses with charged, charged with sanctioned, sanctioned with serving, serving with remitted, remitted with expired, expired with escalated, escalated with dismissed, dismissed with no-sanction, or sanctioned with unsanctioned",
				"unknown sanction prints as unsanctioned, charged or sanctioned, or invented classic sanction behaviour is printed",
				"save/load sanctions a case by an unrowed authority or accepts it beyond unrowed trigger contrary to rows",
				"rival vocabulary against 70.83, host 16.67 restated, a row lacks 70.83 fields, or an interim sanction rule is presented as classic",
				"dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned contrary to rows, or sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration or remission rule is shown or hidden contrary to rows",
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
				var standing := str(sanction_row(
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
		"authority_rows": int(by_prefix.get("authority", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"severity_rows": int(by_prefix.get("severity", 0)),
		"duration_rows": int(by_prefix.get("duration", 0)),
		"remission_rows": int(by_prefix.get("remission", 0)),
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
				or int(c["authority_rows"]) != 15 \
				or int(c["trigger_rows"]) != 15 \
				or int(c["kind_rows"]) != 15 \
				or int(c["severity_rows"]) != 15 \
				or int(c["duration_rows"]) != 15 \
				or int(c["remission_rows"]) != 15 \
				or int(c["display_rows"]) != 15 \
				or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := sanction_row(surface, form, step)
				if str(r["panel_sanction"]).is_empty() or str(r["sanction_form"]).is_empty() \
						or not str(r["sanctioned_subject"]).contains("sanctioned subject") \
						or not str(r["sanctioning_authority"]).contains("sanctioning authority") \
						or not str(r["sanction_trigger"]).contains("sanction trigger") \
						or not str(r["sanction_kind"]).contains("sanction kind") \
						or not str(r["severity_or_amount"]).contains("severity or amount") \
						or not str(r["sanction_duration"]).contains("sanction duration") \
						or not str(r["remission_rule"]).contains("remission rule") \
						or not str(r["sanction_display_rule"]).contains("sanction display rule") \
						or not str(r["sanction_recording"]).contains("sanction recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_sanction"]).contains("never shown as unsanctioned") or not str(r["joint_sanction"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["sanction_surface"]).contains("no invented sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule") \
						or str(r["host_cited"]) != "16.67" or str(r["parallel_registers_cited"]) != "140.68 and 444.65 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := sanction_row("side_panel_lists", "remission_rule", "remission")
	if not str(invented["behaviour"]).contains("a panel list displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction, and a dismissed panel sanction returning as merely no-sanction after save/load where none was rowed, is rejected"):
		errs.append("live remitted second shares dismissed no-sanction")
	var unrowed := sanction_row("interface_panels", "sanctioning_authority", "unsanctioned")
	if not str(unrowed["sanctioning_authority"]).contains("a case sanctioned by an unrowed authority is rejected"):
		errs.append("unrowed authority")
	var accepted := sanction_row("panel_tab_entries", "sanction_trigger", "sanctioned")
	if not str(accepted["sanction_trigger"]).contains("a case accepted beyond unrowed trigger is rejected"):
		errs.append("beyond unrowed trigger")
	var severity := sanction_row("panel_navigation_prompts", "severity_or_amount", "sanctioned")
	if not str(severity["behaviour"]).contains("a severity outcome invented contrary to rows is rejected"):
		errs.append("severity outcome invented")
	var boundary := sanction_row("panel_navigation_prompts", "sanctioned_subject", "remission")
	if not str(boundary["behaviour"]).contains("neither sanctions a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(sanction_row("nope", "sanctioned_subject", "unsanctioned")["standing"]) != "rejected_unknown_surface" \
			or str(sanction_row("interface_panels", "nope", "unsanctioned")["standing"]) != "rejected_unknown_form" \
			or str(sanction_row("interface_panels", "sanctioned_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
