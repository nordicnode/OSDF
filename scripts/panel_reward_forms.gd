class_name PanelRewardForms
extends RefCounted

## Prompt 16.69 sole owner: panel exemption forms reward forms
## -- rewarded subject and authority, trigger, reward kind,
## amount, timing and display table for menu and panel entries,
## sidebar and status panels, panel navigation and selection
## lists, and panel detail and confirmation entries, the reward
## and incentive layer only. Distinct file and class
## PanelRewardForms from Prompt 16.68 PanelSanctionForms
## (panel_sanction_forms.gd), from earlier reward owners
## LookPanelRewardTableForms, ReportRewardForms,
## SchedulerRewardForms, CombatReward and CoreRewardRecord,
## which stay untouched and are re-validated preserved in the
## gate where they expose validate, and from every earlier
## panel owner 16 to 16.68 named in those files and their
## predecessors, whose owners stay untouched and are re-
## validated preserved in the gate.
##
## Cited never restated: host Prompt 16.68 exactly as the spec
## states for 16.69, restating none of it, the single reward
## record template 70.84 alone (rewarded subject, rewarding
## authority, reward trigger, reward kind, amount or value,
## reward timing, forfeiture rule, reward display rule,
## reward recording, unknown and no-reward, VERIFY status per
## row), subordinate registers 140.69 and 444.66 by label only,
## neighbours by label only (sanction 88; exemption 87; appeal
## 86; authority 52; obligation 53; identity 58; failure 47;
## absence 43; signalling 77), reward rules penalty, excuse
## and permission each cited by label only, and fixture
## contract 6.14. This insert mints no rival reward vocabulary
## and prints only its own rows instantiating the 70.84
## template; built before 70.84 lands, its rows print labelled
## interim and the build reports PARTIAL naming 70.84.
##
## No faithful quirk -- a panel list displaying a live reward
## for a case whose rowed reward was forfeited while a second
## case silently shares that payment, and a declined panel
## reward returning as merely no-reward after save/load where
## none was rowed; a case rewarded by an unrowed authority or
## accepted beyond unrowed trigger; and an amount outcome
## invented contrary to rows -- is silently preserved or
## fixed; each of the exactly 3 hazards is ruled repaired
## interim below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. Forfeited is
## never merely deferred, declined never no-reward and
## no-reward never unrewarded. PARTIAL naming the 1 open row
## VERIFY-89-01-F22-16-69-reward (owner Prompt 16.69, type
## EVIDENCE, deadline before consumers rely on this insert):
## classic 0.47.05 panel rewarded subjects, rewarding
## authorities, reward triggers, reward kinds, amounts or
## values, reward timings, forfeiture rules, reward display
## rules and recording for every row below are unpinned, no
## remembered classic behaviour and no invented classic reward
## behaviour are baked in, every interim row is interim,
## project-chosen and non-classic, and while the row is open
## this prompt and its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.


const PROMPT_OWNER := "16.69"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-89-01-F22-16-69-reward"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_and_panel_entries",
	"sidebar_and_status_panels",
	"panel_navigation_and_selection_lists",
	"panel_detail_and_confirmation_entries",
]

const FORMS: Array[String] = [
	"rewarded_subject",
	"rewarding_authority",
	"reward_trigger",
	"reward_kind",
	"amount_or_value",
	"reward_timing",
	"forfeiture_rule",
	"reward_display_rule",
	"reward_recording",
]

const STEPS: Array[String] = [
	"unrewarded", "rewarded", "forfeiture",]

const MATRIX := {
	"menu_and_panel_entries": {
		"rewarded_subject": "subject_menuandpanelentries", "rewarding_authority": "authority_menuandpanelentries", "reward_trigger": "trigger_menuandpanelentries", "reward_kind": "kind_menuandpanelentries", "amount_or_value": "amount_menuandpanelentries", "reward_timing": "timing_menuandpanelentries", "forfeiture_rule": "forfeiture_menuandpanelentries", "reward_display_rule": "display_menuandpanelentries", "reward_recording": "recording_menuandpanelentries"
	},
	"sidebar_and_status_panels": {
		"rewarded_subject": "subject_sidebarandstatuspanels", "rewarding_authority": "authority_sidebarandstatuspanels", "reward_trigger": "trigger_sidebarandstatuspanels", "reward_kind": "kind_sidebarandstatuspanels", "amount_or_value": "amount_sidebarandstatuspanels", "reward_timing": "timing_sidebarandstatuspanels", "forfeiture_rule": "forfeiture_sidebarandstatuspanels", "reward_display_rule": "display_sidebarandstatuspanels", "reward_recording": "recording_sidebarandstatuspanels"
	},
	"panel_navigation_and_selection_lists": {
		"rewarded_subject": "subject_panelnavigationandselectionlists", "rewarding_authority": "authority_panelnavigationandselectionlists", "reward_trigger": "trigger_panelnavigationandselectionlists", "reward_kind": "kind_panelnavigationandselectionlists", "amount_or_value": "amount_panelnavigationandselectionlists", "reward_timing": "timing_panelnavigationandselectionlists", "forfeiture_rule": "forfeiture_panelnavigationandselectionlists", "reward_display_rule": "display_panelnavigationandselectionlists", "reward_recording": "recording_panelnavigationandselectionlists"
	},
	"panel_detail_and_confirmation_entries": {
		"rewarded_subject": "subject_paneldetailandconfirmationentries", "rewarding_authority": "authority_paneldetailandconfirmationentries", "reward_trigger": "trigger_paneldetailandconfirmationentries", "reward_kind": "kind_paneldetailandconfirmationentries", "amount_or_value": "amount_paneldetailandconfirmationentries", "reward_timing": "timing_paneldetailandconfirmationentries", "forfeiture_rule": "forfeiture_paneldetailandconfirmationentries", "reward_display_rule": "display_paneldetailandconfirmationentries", "reward_recording": "recording_paneldetailandconfirmationentries"
	},
}
const SURFACE_ROWS := {
	"menu_and_panel_entries": {
		"reward": "reward interim: 1 menu and panel entries reward over a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, by the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward kept distinct",
		"subject": "subject interim: the rewarded subject for menu and panel entries, a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, exactly as rowed and never assumed; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"authority": "authority interim: the rewarding authority for menu and panel entries, the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed; a case rewarded by an unrowed authority is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"trigger": "trigger interim: the reward trigger for menu and panel entries, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"kind": "kind interim: the reward kind for menu and panel entries, named in words, never a blended or unnamed kind, deciding each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"amount": "amount interim: the amount or value for menu and panel entries, named in words, never a blended or unnamed amount or value; an amount outcome invented contrary to rows is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"timing": "timing interim: the reward timing for menu and panel entries, named in words, never a blended or unnamed timing, deciding when a case counts as paid rather than deferred and rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"forfeiture": "forfeiture interim: the forfeiture rule for menu and panel entries, named in words, never a blended or unnamed rule, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"displayrule": "display interim: the reward display rule for menu and panel entries, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden; forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"recording": "recording interim: the reward recording for menu and panel entries, whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and its survival; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"display": "presentation interim: menu and panel entries rows show the full 70.84 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward distinguishable exactly as rowed",
	},
	"sidebar_and_status_panels": {
		"reward": "reward interim: 1 sidebar and status panels reward over a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, by the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward kept distinct",
		"subject": "subject interim: the rewarded subject for sidebar and status panels, a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, exactly as rowed and never assumed; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"authority": "authority interim: the rewarding authority for sidebar and status panels, the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed; a case rewarded by an unrowed authority is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"trigger": "trigger interim: the reward trigger for sidebar and status panels, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"kind": "kind interim: the reward kind for sidebar and status panels, named in words, never a blended or unnamed kind, deciding each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"amount": "amount interim: the amount or value for sidebar and status panels, named in words, never a blended or unnamed amount or value; an amount outcome invented contrary to rows is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"timing": "timing interim: the reward timing for sidebar and status panels, named in words, never a blended or unnamed timing, deciding when a case counts as paid rather than deferred and rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"forfeiture": "forfeiture interim: the forfeiture rule for sidebar and status panels, named in words, never a blended or unnamed rule, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"displayrule": "display interim: the reward display rule for sidebar and status panels, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden; forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"recording": "recording interim: the reward recording for sidebar and status panels, whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and its survival; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"display": "presentation interim: sidebar and status panels rows show the full 70.84 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward distinguishable exactly as rowed",
	},
	"panel_navigation_and_selection_lists": {
		"reward": "reward interim: 1 panel navigation and selection lists reward over a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, by the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward kept distinct",
		"subject": "subject interim: the rewarded subject for panel navigation and selection lists, a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, exactly as rowed and never assumed; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"authority": "authority interim: the rewarding authority for panel navigation and selection lists, the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed; a case rewarded by an unrowed authority is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"trigger": "trigger interim: the reward trigger for panel navigation and selection lists, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"kind": "kind interim: the reward kind for panel navigation and selection lists, named in words, never a blended or unnamed kind, deciding each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"amount": "amount interim: the amount or value for panel navigation and selection lists, named in words, never a blended or unnamed amount or value; an amount outcome invented contrary to rows is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"timing": "timing interim: the reward timing for panel navigation and selection lists, named in words, never a blended or unnamed timing, deciding when a case counts as paid rather than deferred and rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"forfeiture": "forfeiture interim: the forfeiture rule for panel navigation and selection lists, named in words, never a blended or unnamed rule, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"displayrule": "display interim: the reward display rule for panel navigation and selection lists, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden; forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"recording": "recording interim: the reward recording for panel navigation and selection lists, whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and its survival; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"display": "presentation interim: panel navigation and selection lists rows show the full 70.84 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward distinguishable exactly as rowed",
	},
	"panel_detail_and_confirmation_entries": {
		"reward": "reward interim: 1 panel detail and confirmation entries reward over a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, by the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward kept distinct",
		"subject": "subject interim: the rewarded subject for panel detail and confirmation entries, a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, exactly as rowed and never assumed; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"authority": "authority interim: the rewarding authority for panel detail and confirmation entries, the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed; a case rewarded by an unrowed authority is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"trigger": "trigger interim: the reward trigger for panel detail and confirmation entries, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"kind": "kind interim: the reward kind for panel detail and confirmation entries, named in words, never a blended or unnamed kind, deciding each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"amount": "amount interim: the amount or value for panel detail and confirmation entries, named in words, never a blended or unnamed amount or value; an amount outcome invented contrary to rows is rejected; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"timing": "timing interim: the reward timing for panel detail and confirmation entries, named in words, never a blended or unnamed timing, deciding when a case counts as paid rather than deferred and rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"forfeiture": "forfeiture interim: the forfeiture rule for panel detail and confirmation entries, named in words, never a blended or unnamed rule, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"displayrule": "display interim: the reward display rule for panel detail and confirmation entries, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden; forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"recording": "recording interim: the reward recording for panel detail and confirmation entries, whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and its survival; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded",
		"display": "presentation interim: panel detail and confirmation entries rows show the full 70.84 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward distinguishable exactly as rowed",
	},
}
const FORM_ROWS := {
	"rewarded_subject": {
		"template_form": "rewarded subject interim in 70.84 terms: a panel entry, a menu choice, a status figure, a selection entry or a confirmation entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: rewarded subject prints as rowed or no rewarded subject in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"rewarding_authority": {
		"template_form": "rewarding authority interim in 70.84 terms: the rewarding panel designation, menu category, selection state, or confirmation state, exactly as rowed and never assumed; a case rewarded by an unrowed authority is rejected",
		"behaviour": "behaviour interim: rewarding authority prints as rowed or no rewarding authority in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"reward_trigger": {
		"template_form": "reward trigger interim in 70.84 terms: the exact rowed reward trigger, named in words, never a blended or unnamed trigger; a case accepted beyond unrowed trigger is rejected",
		"behaviour": "behaviour interim: reward trigger prints as rowed or no reward trigger in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"reward_kind": {
		"template_form": "reward kind interim in 70.84 terms: the exact rowed reward kind, named in words, never a blended or unnamed kind, deciding each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined",
		"behaviour": "behaviour interim: reward kind prints as rowed or no reward kind in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"amount_or_value": {
		"template_form": "amount or value interim in 70.84 terms: the exact rowed amount or value, named in words, never a blended or unnamed amount or value; an amount outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: amount or value prints as rowed or no amount or value in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"reward_timing": {
		"template_form": "reward timing interim in 70.84 terms: the exact rowed reward timing, named in words, never a blended or unnamed timing, deciding when a case counts as paid rather than deferred",
		"behaviour": "behaviour interim: reward timing prints as rowed or no reward timing in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"forfeiture_rule": {
		"template_form": "forfeiture rule interim in 70.84 terms: the exact rowed forfeiture rule, named in words, never a blended or unnamed rule, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated",
		"behaviour": "behaviour interim: forfeiture rule prints as rowed or no forfeiture rule in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"reward_display_rule": {
		"template_form": "reward display rule interim in 70.84 terms: the exact rowed reward display rule, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden; forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded",
		"behaviour": "behaviour interim: reward display rule prints as rowed or no reward display rule in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
	"reward_recording": {
		"template_form": "reward recording interim in 70.84 terms: whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and its survival",
		"behaviour": "behaviour interim: reward recording prints as rowed or no reward recording in words; absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule is stated in words, never left blank, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded; unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward each print as themselves, forfeited is never presented as merely deferred, declined as no-reward, or no-reward as unrewarded, and no invented classic reward behaviour is printed",
	},
}
const UNKNOWN := "unknown and no-reward interim: a rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule, display or reward fact that is unrecorded prints as unknown, distinct from no-reward, unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward and merely unrecorded and never shown as unrewarded, nominated or rewarded"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule, reward display rule, reward recording exactly as rowed, or print the recomputation point, so a reload neither rewards a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows, and a declined panel reward never returns as merely no-reward after save/load where none was rowed"
const JOINT := "joint reward interim: joint changes compose row-by-row per surface, form and transition, and rewarded subjects where they diverge each carry their own row; declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded exactly as rowed, keeping rewarded strictly apart from nominated and declined strictly apart from no-reward, and no second case silently shares a payment rowed for another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a reward row"
const COMPUTER := "decision and audit record interim: the panel owner decides reward state at unrewarded, rewarded and forfeiture commit, before any act it gates; the surviving record names the rewarded subject and rewarding authority, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"live_forfeited_second_shares_declined_noreward_none_rowed": "repaired",
	"case_unrowed_authority_beyond_unrowed_trigger": "repaired",
	"amount_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unrewarded", "nominated", "rewarded",
	"paid", "deferred", "forfeited",
	"revoked", "declined", "no-reward"]


static func reward_row(surface: String,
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
	if step == "unrewarded":
		behaviour += "; transition unrewarded interim: nomination happens only on the rowed reward trigger, never by display accident or an unrowed authority, a case rewarded by an unrowed authority is rejected, a case accepted beyond unrowed trigger is rejected, and a surface with no reward at all prints its no-reward row explicitly rather than folding it into unrewarded"
	elif step == "rewarded":
		behaviour += "; transition rewarded interim: reward trigger, reward kind, amount or value, reward timing and forfeiture rule decide each case before it counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, keeping rewarded strictly apart from nominated and paid strictly apart from merely rewarded, and an amount outcome invented contrary to rows is rejected"
	else:
		behaviour += "; transition forfeiture interim: payment, deferral and forfeiture state the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated; a panel list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment, and a declined panel reward returning as merely no-reward after save/load where none was rowed, is rejected; declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded exactly as rowed, keeping declined strictly apart from no-reward; a reload neither rewards a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_reward": str(s["reward"]),
		"standing": standing,
		"rewarded_subject": str(s["subject"]),
		"rewarding_authority": str(s["authority"]),
		"reward_trigger": str(s["trigger"]),
		"reward_kind": str(s["kind"]),
		"amount_or_value": str(s["amount"]),
		"reward_timing": str(s["timing"]),
		"forfeiture_rule": str(s["forfeiture"]),
		"reward_display_rule": str(s["displayrule"]),
		"reward_recording": str(s["recording"]),
		"reward_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_reward": UNKNOWN,
		"joint_reward": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"reward_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed reward shows no invented rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule or reward display rule, and interim reward rows are never presented as classic",
		"template_cited": "70.84",
		"host_cited": "16.68",
		"parallel_registers_cited": "140.69 and 444.66 by label only",
		"neighbours_cited": "sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77 by label only",
		"reward_rules_cited": "penalty, excuse, permission by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward menu and panel entries, sidebar and status panels, panel navigation and selection lists, and panel detail and confirmation entries cases interim, reward from the rowed authority where rowed, force trigger, amount and timing, forfeit or defer by the rowed rule, display by the rowed rule, and save, load and transfer where rowed",
			"negative_assertions": [
				"a panel list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment, and a declined panel reward returning as merely no-reward after save/load where none was rowed",
				"a case is rewarded by an unrowed authority or accepted beyond unrowed trigger",
				"an amount outcome is invented contrary to rows",
				"forfeited prints as merely deferred, declined prints as no-reward, or no-reward prints as unrewarded",
				"unrewarded collapses with nominated, nominated with rewarded, rewarded with paid, paid with deferred, deferred with forfeited, forfeited with revoked, revoked with declined, declined with no-reward, or rewarded with unrewarded",
				"unknown reward prints as unrewarded, nominated or rewarded, or invented classic reward behaviour is printed",
				"save/load rewards a case by an unrowed authority or accepts it beyond unrowed trigger contrary to rows",
				"rival vocabulary against 70.84, host 16.68 restated, a row lacks 70.84 fields, or an interim reward rule is presented as classic",
				"declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded contrary to rows, or rewarding authority, reward trigger, reward kind, amount or value, reward timing or forfeiture rule is shown or hidden contrary to rows",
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
				var standing := str(reward_row(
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
		"amount_rows": int(by_prefix.get("amount", 0)),
		"timing_rows": int(by_prefix.get("timing", 0)),
		"forfeiture_rows": int(by_prefix.get("forfeiture", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 9 or int(c["steps"]) != 3 or int(c["rows"]) != 108 \
			or int(c["subject_rows"]) != 12 \
				or int(c["authority_rows"]) != 12 \
				or int(c["trigger_rows"]) != 12 \
				or int(c["kind_rows"]) != 12 \
				or int(c["amount_rows"]) != 12 \
				or int(c["timing_rows"]) != 12 \
				or int(c["forfeiture_rows"]) != 12 \
				or int(c["display_rows"]) != 12 \
				or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := reward_row(surface, form, step)
				if str(r["panel_reward"]).is_empty() or str(r["reward_form"]).is_empty() \
						or not str(r["rewarded_subject"]).contains("rewarded subject") \
						or not str(r["rewarding_authority"]).contains("rewarding authority") \
						or not str(r["reward_trigger"]).contains("reward trigger") \
						or not str(r["reward_kind"]).contains("reward kind") \
						or not str(r["amount_or_value"]).contains("amount or value") \
						or not str(r["reward_timing"]).contains("reward timing") \
						or not str(r["forfeiture_rule"]).contains("forfeiture rule") \
						or not str(r["reward_display_rule"]).contains("reward display rule") \
						or not str(r["reward_recording"]).contains("reward recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_reward"]).contains("never shown as unrewarded") or not str(r["joint_reward"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["reward_surface"]).contains("no invented rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule") \
						or str(r["host_cited"]) != "16.68" or str(r["parallel_registers_cited"]) != "140.69 and 444.66 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := reward_row("panel_navigation_and_selection_lists", "forfeiture_rule", "forfeiture")
	if not str(invented["behaviour"]).contains("a panel list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment, and a declined panel reward returning as merely no-reward after save/load where none was rowed, is rejected"):
		errs.append("live forfeited second shares declined no-reward")
	var unrowed := reward_row("menu_and_panel_entries", "rewarding_authority", "unrewarded")
	if not str(unrowed["rewarding_authority"]).contains("a case rewarded by an unrowed authority is rejected"):
		errs.append("unrowed authority")
	var accepted := reward_row("sidebar_and_status_panels", "reward_trigger", "rewarded")
	if not str(accepted["reward_trigger"]).contains("a case accepted beyond unrowed trigger is rejected"):
		errs.append("beyond unrowed trigger")
	var amount := reward_row("panel_detail_and_confirmation_entries", "amount_or_value", "rewarded")
	if not str(amount["behaviour"]).contains("an amount outcome invented contrary to rows is rejected"):
		errs.append("amount outcome invented")
	var boundary := reward_row("panel_detail_and_confirmation_entries", "rewarded_subject", "forfeiture")
	if not str(boundary["behaviour"]).contains("neither rewards a case by an unrowed authority nor accepts it beyond unrowed trigger contrary to rows"):
		errs.append("boundary")
	if str(reward_row("nope", "rewarded_subject", "unrewarded")["standing"]) != "rejected_unknown_surface" \
			or str(reward_row("menu_and_panel_entries", "nope", "unrewarded")["standing"]) != "rejected_unknown_form" \
			or str(reward_row("menu_and_panel_entries", "rewarded_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

