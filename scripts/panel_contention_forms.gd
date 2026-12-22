class_name PanelContentionForms
extends RefCounted

## Prompt 16.49 sole owner: panel contention
## forms -- contenders and contested claim,
## priority, arbitration, winner/loser,
## fairness and starvation table for main menu
## panel, designation menu, building menu, unit
## list panel, stockpile and settings panel,
## help panel and modal dialog, the contention
## and arbitration layer only. Distinct file
## and class PanelContentionForms from Prompt
## 16.48 PanelSynchronisationForms
## (panel_synchronisation_forms.gd) and every
## earlier panel owner 16 to 16.47 named in
## those files and their predecessors, whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier panel
## contention-form owner existed.
##
## Cited never restated: host Prompt 16.48
## exactly as the spec states for 16.49, the
## single contention record template 70.64
## (contending subjects, contested resource or
## claim, contention kind
## (exclusive/shared/queued/preemptive/none),
## claim strength or priority, arbitration
## rule, winner/loser outcome, queueing and
## fairness rule, starvation or deadlock
## handling, contention recording, unknown and
## no-contention, VERIFY status per row),
## subordinate registers 140.49 and 444.46 by
## label only, neighbours by label only
## (synchronisation 68 and dependency 60 for
## contenders and blocking; selection 50 and
## authority 52 for priority and arbitration;
## capacity 56 and obligation 53 for fairness
## and queueing; failure 47 and absence 43 for
## starvation and deadlock handling; provenance
## 48 for recording), and fixture contract
## 6.14. This insert mints no rival contention
## vocabulary and prints only its own rows
## instantiating the 70.64 template; built
## before 70.64 lands, its rows print labelled
## interim and the build reports PARTIAL naming
## 70.64.
##
## No faithful quirk -- a modal dialog
## preempting input with no rowed release,
## deadlocking the panel beneath it, and an
## underlying panel starved of keyboard and
## mouse claims forever after a rival panel
## opens; a winner declared by an unrowed
## arbitration rule or a contender counted
## without its rowed claim strength; and
## preemption invented contrary to rows -- is
## silently preserved or fixed; each of the
## exactly 3 hazards is ruled repaired interim
## below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented.
## PARTIAL naming the 1 open row
## VERIFY-69-01-F22-16-49-contention (owner
## Prompt 16.49, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 panel contending subjects, contested
## claims, contention kinds, claim strength,
## arbitration, winner/loser outcomes, queueing
## and fairness, starvation and deadlock
## handling and recording for every row below
## are unpinned, no remembered classic
## behaviour and no invented classic contention
## behaviour are baked in, every interim row is
## interim, project-chosen and non-classic, and
## while the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system. Interim rows are project-
## chosen and non-classic.

const PROMPT_OWNER := "16.49"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-69-01-F22-16-49-contention"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"main_menu_panel",
	"designation_menu",
	"building_menu",
	"unit_list_panel",
	"stockpile_settings_panel",
	"help_panel",
	"modal_dialog",
]

const FORMS: Array[String] = [
	"contending_subjects",
	"contested_resource_claim",
	"contention_kind",
	"claim_strength_priority",
	"arbitration_rule",
	"winner_loser_outcome",
	"queueing_fairness_rule",
	"starvation_deadlock_handling",
	"contention_recording",
]

const STEPS: Array[String] = [
	"claim", "contest", "arbitrate", "preempt", "release",]

const MATRIX := {
	"main_menu_panel": {
		"contending_subjects": "subjects_mainmenupanel", "contested_resource_claim": "resource_mainmenupanel", "contention_kind": "kind_mainmenupanel", "claim_strength_priority": "strength_mainmenupanel", "arbitration_rule": "arbitration_mainmenupanel", "winner_loser_outcome": "outcome_mainmenupanel", "queueing_fairness_rule": "fairness_mainmenupanel", "starvation_deadlock_handling": "handling_mainmenupanel", "contention_recording": "recording_mainmenupanel"
	},
	"designation_menu": {
		"contending_subjects": "subjects_designationmenu", "contested_resource_claim": "resource_designationmenu", "contention_kind": "kind_designationmenu", "claim_strength_priority": "strength_designationmenu", "arbitration_rule": "arbitration_designationmenu", "winner_loser_outcome": "outcome_designationmenu", "queueing_fairness_rule": "fairness_designationmenu", "starvation_deadlock_handling": "handling_designationmenu", "contention_recording": "recording_designationmenu"
	},
	"building_menu": {
		"contending_subjects": "subjects_buildingmenu", "contested_resource_claim": "resource_buildingmenu", "contention_kind": "kind_buildingmenu", "claim_strength_priority": "strength_buildingmenu", "arbitration_rule": "arbitration_buildingmenu", "winner_loser_outcome": "outcome_buildingmenu", "queueing_fairness_rule": "fairness_buildingmenu", "starvation_deadlock_handling": "handling_buildingmenu", "contention_recording": "recording_buildingmenu"
	},
	"unit_list_panel": {
		"contending_subjects": "subjects_unitlistpanel", "contested_resource_claim": "resource_unitlistpanel", "contention_kind": "kind_unitlistpanel", "claim_strength_priority": "strength_unitlistpanel", "arbitration_rule": "arbitration_unitlistpanel", "winner_loser_outcome": "outcome_unitlistpanel", "queueing_fairness_rule": "fairness_unitlistpanel", "starvation_deadlock_handling": "handling_unitlistpanel", "contention_recording": "recording_unitlistpanel"
	},
	"stockpile_settings_panel": {
		"contending_subjects": "subjects_stockpilesettingspanel", "contested_resource_claim": "resource_stockpilesettingspanel", "contention_kind": "kind_stockpilesettingspanel", "claim_strength_priority": "strength_stockpilesettingspanel", "arbitration_rule": "arbitration_stockpilesettingspanel", "winner_loser_outcome": "outcome_stockpilesettingspanel", "queueing_fairness_rule": "fairness_stockpilesettingspanel", "starvation_deadlock_handling": "handling_stockpilesettingspanel", "contention_recording": "recording_stockpilesettingspanel"
	},
	"help_panel": {
		"contending_subjects": "subjects_helppanel", "contested_resource_claim": "resource_helppanel", "contention_kind": "kind_helppanel", "claim_strength_priority": "strength_helppanel", "arbitration_rule": "arbitration_helppanel", "winner_loser_outcome": "outcome_helppanel", "queueing_fairness_rule": "fairness_helppanel", "starvation_deadlock_handling": "handling_helppanel", "contention_recording": "recording_helppanel"
	},
	"modal_dialog": {
		"contending_subjects": "subjects_modaldialog", "contested_resource_claim": "resource_modaldialog", "contention_kind": "kind_modaldialog", "claim_strength_priority": "strength_modaldialog", "arbitration_rule": "arbitration_modaldialog", "winner_loser_outcome": "outcome_modaldialog", "queueing_fairness_rule": "fairness_modaldialog", "starvation_deadlock_handling": "handling_modaldialog", "contention_recording": "recording_modaldialog"
	},
}
const SURFACE_ROWS := {
	"main_menu_panel": {
		"contention": "contention interim: 1 main menu panel contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a main menu panel and a rival panel contending for keyboard focus, decided only by the rowed arbitration rule, never by arrival order alone unless that is the rowed rule",
		"subjects": "subjects interim: the contending subjects for main menu panel, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for main menu panel, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for main menu panel, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for main menu panel, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for main menu panel, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for main menu panel, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for main menu panel, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for main menu panel, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for main menu panel, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: main menu panel states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"designation_menu": {
		"contention": "contention interim: 1 designation menu contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a designation menu and the underlying screen contending for mouse clicks, with the loser queued, retrying, abandoning or compensated exactly as rowed, queued kept apart from lost",
		"subjects": "subjects interim: the contending subjects for designation menu, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for designation menu, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for designation menu, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for designation menu, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for designation menu, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for designation menu, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for designation menu, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for designation menu, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for designation menu, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: designation menu states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"building_menu": {
		"contention": "contention interim: 1 building menu contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a building menu and a keyboard focus holder contending over placement input, preempting only where rowed, at the rowed cost and with the rowed restoration",
		"subjects": "subjects interim: the contending subjects for building menu, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for building menu, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for building menu, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for building menu, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for building menu, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for building menu, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for building menu, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for building menu, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for building menu, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: building menu states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"unit_list_panel": {
		"contention": "contention interim: 1 unit list panel contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a unit list panel and a mouse click target contending over selection, ageing or priority change while waiting exactly as rowed, past the rowed bound counted starved rather than merely queued",
		"subjects": "subjects interim: the contending subjects for unit list panel, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for unit list panel, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for unit list panel, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for unit list panel, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for unit list panel, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for unit list panel, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for unit list panel, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for unit list panel, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for unit list panel, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: unit list panel states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"stockpile_settings_panel": {
		"contention": "contention interim: 1 stockpile and settings panel contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a stockpile and settings panel and an open panel contending over settings input, a deadlock cycle detected or avoided and the yielding claim named exactly as rowed, starved kept apart from deadlocked",
		"subjects": "subjects interim: the contending subjects for stockpile and settings panel, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for stockpile and settings panel, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for stockpile and settings panel, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for stockpile and settings panel, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for stockpile and settings panel, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for stockpile and settings panel, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for stockpile and settings panel, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for stockpile and settings panel, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for stockpile and settings panel, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: stockpile and settings panel states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"help_panel": {
		"contention": "contention interim: 1 help panel contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a help panel and the underlying screen contending over keyboard and mouse claims, never starved of those claims forever after a rival panel opens",
		"subjects": "subjects interim: the contending subjects for help panel, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for help panel, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for help panel, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for help panel, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for help panel, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for help panel, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for help panel, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for help panel, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for help panel, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: help panel states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
	"modal_dialog": {
		"contention": "contention interim: 1 modal dialog contention over an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, covering a modal dialog preempting input only with its rowed release, never deadlocking the panel beneath it, and the underlying panel never starved forever",
		"subjects": "subjects interim: the contending subjects for modal dialog, an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, prints as rowed, or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested",
		"resource": "resource interim: the contested resource or claim for modal dialog, the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, prints as rowed, or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected",
		"kind": "kind interim: the contention kind (exclusive/shared/queued/preemptive/none) for modal dialog, exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, prints as rowed, or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention",
		"strength": "strength interim: the claim strength or priority for modal dialog, what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, prints as rowed, or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected",
		"arbitration": "arbitration interim: the arbitration rule for modal dialog, the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, prints as rowed, or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected",
		"outcome": "outcome interim: the winner/loser outcome for modal dialog, what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, prints as rowed, or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected",
		"fairness": "fairness interim: the queueing and fairness rule for modal dialog, queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, prints as rowed, or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed",
		"handling": "handling interim: the starvation or deadlock handling for modal dialog, the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, prints as rowed, or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected",
		"recording": "recording interim: the contention recording for modal dialog, whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected",
		"display": "contention display interim: modal dialog states contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention states are distinguishable, and whether claim strength or priority, arbitration rule and queueing and fairness rule are shown or hidden, prints as rowed; queued is never presented as lost, starved never as deadlocked, and no-contention never as uncontested"
	},
}
const FORM_ROWS := {
	"contending_subjects": {
		"template_form": "contending subjects interim in 70.64 terms: an open panel, a modal dialog, the underlying screen, a keyboard focus holder, or a mouse click target, exactly as rowed and never assumed, distinct from contested resource or claim",
		"behaviour": "behaviour interim: contending subjects prints as rowed or no contending subjects in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contending subject invented contrary to rows is rejected, and no-contention is never presented as uncontested; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"contested_resource_claim": {
		"template_form": "contested resource or claim interim in 70.64 terms: the rowed resource or claim the subjects contend over, such as keyboard focus, mouse clicks or panel input, exactly as rowed, distinct from contention kind (exclusive/shared/queued/preemptive/none)",
		"behaviour": "behaviour interim: contested resource or claim prints as rowed or no contested resource or claim in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contested resource or claim invented contrary to rows is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"contention_kind": {
		"template_form": "contention kind (exclusive/shared/queued/preemptive/none) interim in 70.64 terms: exclusive, shared, queued, preemptive or none, exactly as rowed, never a blended or unnamed kind, distinct from claim strength or priority",
		"behaviour": "behaviour interim: contention kind (exclusive/shared/queued/preemptive/none) prints as rowed or no contention kind (exclusive/shared/queued/preemptive/none) in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contention kind invented contrary to rows is rejected, and deadlock is never collapsed into no-contention; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"claim_strength_priority": {
		"template_form": "claim strength or priority interim in 70.64 terms: what claim strength or priority each contender carries before it counts as a contender, exactly as rowed, distinct from arbitration rule",
		"behaviour": "behaviour interim: claim strength or priority prints as rowed or no claim strength or priority in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a contender counted without its rowed claim strength is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"arbitration_rule": {
		"template_form": "arbitration rule interim in 70.64 terms: the exact rowed arbitration rule deciding rival claims, never arrival order alone unless that is the rowed rule, and no other rule, distinct from winner/loser outcome",
		"behaviour": "behaviour interim: arbitration rule prints as rowed or no arbitration rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a winner declared by an unrowed arbitration rule is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"winner_loser_outcome": {
		"template_form": "winner/loser outcome interim in 70.64 terms: what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated, keeping queued strictly apart from lost, exactly as rowed, distinct from queueing and fairness rule",
		"behaviour": "behaviour interim: winner/loser outcome prints as rowed or no winner/loser outcome in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; queued presented as lost is rejected, and a winner or loser outcome invented contrary to rows is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"queueing_fairness_rule": {
		"template_form": "queueing and fairness rule interim in 70.64 terms: queue ordering, ageing or priority change while waiting, and who may preempt whom, at what cost and with what restoration, exactly as rowed, distinct from starvation or deadlock handling",
		"behaviour": "behaviour interim: queueing and fairness rule prints as rowed or no queueing and fairness rule in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; preemption invented contrary to rows is rejected, and no preemption occurs where none is rowed; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"starvation_deadlock_handling": {
		"template_form": "starvation or deadlock handling interim in 70.64 terms: the starvation bound past which a contender counts as starved rather than merely queued, how a deadlock cycle is detected or avoided and which claim yields, keeping starved strictly apart from deadlocked, and a modal dialog preempting input only with its rowed release, exactly as rowed, distinct from contention recording",
		"behaviour": "behaviour interim: starvation or deadlock handling prints as rowed or no starvation or deadlock handling in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, and starved presented as deadlocked is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
	"contention_recording": {
		"template_form": "contention recording interim in 70.64 terms: whether each claim, arbitration, preemption, starvation and deadlock event is recorded, where, and whether it survives save/load and destruction, distinct from contending subjects",
		"behaviour": "behaviour interim: contention recording prints as rowed or no contention recording in words; absence of a contender, a contested claim, a priority or an arbitration rule is stated in words, never left blank; a surface with no contention at all prints its no-contention row explicitly rather than omitting the surface; claim, arbitration, preemption, starvation or deadlock recorded contrary to rows is rejected; uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention each print as themselves"},
}
const UNKNOWN := "unknown and no-contention interim: a contending subject, contested claim, contention kind, claim strength, arbitration, winner/loser, fairness, starvation or deadlock fact that is unrecorded prints unknown in words, distinct from no-contention, contested, queued, starved, deadlocked and merely unrecorded, and unknown contention is never shown as uncontested, won or queued"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve contending subjects, contested resource or claim, contention kind (exclusive/shared/queued/preemptive/none), claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule and starvation or deadlock handling exactly as rowed, or print the recomputation point, what is discarded or reseeded, so a reload neither declares a winner by an unrowed arbitration rule nor counts a contender without its rowed claim strength contrary to rows"
const JOINT := "joint contention interim: joint changes compose row-by-row per surface, form and transition, and contending subjects where they diverge each carry their own row; a loser queues, retries, abandons or is compensated exactly as rowed, and no ruling for 1 surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a contending pair"
const COMPUTER := "decision and audit record interim: the panel owner decides contention state at claim, contest, arbitrate, preempt and release commit, before any act it gates; the surviving record names the contending subjects, contested resource or claim, contention kind, claim strength, arbitration rule, winner/loser outcome, queueing and fairness rule and starvation or deadlock handling, so the decision can be audited from the record"
const HAZARDS := {
	"modal_preempts_no_release_deadlocks_beneath_underlying_starved_forever": "repaired",
	"winner_unrowed_arbitration_contender_without_claim_strength": "repaired",
	"preemption_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"uncontested",
	"contested",
	"won",
	"lost",
	"queued",
	"preempted",
	"starved",
	"deadlocked",
	"no_contention",]


static func contention_row(surface: String,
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
	if step == "claim":
		behaviour += "; transition claim interim: contenders claim only with their rowed claim strength or priority, a contender counted without its rowed claim strength is rejected, and absence of a contender is stated in words"
	elif step == "contest":
		behaviour += "; transition contest interim: rival claims contest only over the rowed contested resource or claim under the rowed contention kind, never a blended or unnamed kind, and no-contention collapsed into uncontested is rejected"
	elif step == "arbitrate":
		behaviour += "; transition arbitrate interim: rival claims are decided only by the rowed arbitration rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is rejected, and the loser queues, retries, abandons or is compensated exactly as rowed, queued presented as lost is rejected"
	elif step == "preempt":
		behaviour += "; transition preempt interim: preemption happens only where rowed, by the rowed contender, at the rowed cost and with the rowed restoration, preemption invented contrary to rows is rejected, and a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected"
	else:
		behaviour += "; transition release interim: the winner releases the contested claim exactly as rowed, an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected, starved presented as deadlocked is rejected, and save/load neither declares a winner by an unrowed arbitration rule nor counts a contender without its rowed claim strength contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_contention": str(s["contention"]),
		"standing": standing,
		"contention_form": str(f["template_form"]),
		"contending_subjects": str(s["subjects"]),
		"contested_resource_claim": str(s["resource"]),
		"contention_kind": str(s["kind"]),
		"claim_strength_priority": str(s["strength"]),
		"arbitration_rule": str(s["arbitration"]),
		"winner_loser_outcome": str(s["outcome"]),
		"queueing_fairness_rule": str(s["fairness"]),
		"starvation_deadlock_handling": str(s["handling"]),
		"contention_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_contention": UNKNOWN,
		"joint_contention": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"contention_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed contention shows no invented contender, contested claim, priority, arbitration rule or preemption, where a row grants no surface no surface prints in words, and no surface presents interim contention as classic",
		"template_cited": "70.64",
		"host_cited": "16.48",
		"parallel_registers_cited": "140.49 and 444.46 by label only",
		"neighbours_cited": "synchronisation 68 and dependency 60, selection 50 and authority 52, capacity 56 and obligation 53, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention main menu panel, designation menu, building menu, unit list panel, stockpile and settings panel, help panel and modal dialog cases; stage rival claimants where rowed, arbitrate on the rowed rule, preempt 1 holder where rowed, starve 1 contender past its rowed bound, and save, load and transfer where rowed",
			"negative_assertions": [
				"a modal dialog preempts input with no rowed release, deadlocks the panel beneath it, or an underlying panel is starved of keyboard and mouse claims forever after a rival panel opens",
				"a winner is declared by an unrowed arbitration rule or a contender is counted without its rowed claim strength",
				"preemption is invented contrary to rows",
				"queued prints as lost, starved prints as deadlocked, or no-contention prints as uncontested",
				"uncontested collapses with contested, contested with won, won with lost, lost with queued, queued with preempted, preempted with starved, starved with deadlocked, deadlocked with no-contention, or queued with starved",
				"unknown contention prints as uncontested, won or queued, or invented classic contention behaviour is printed",
				"save/load declares a winner by an unrowed arbitration rule or counts a contender without its rowed claim strength contrary to rows",
				"rival vocabulary against 70.64, host 16.48 restated, a row lacks 70.64 fields, or an interim contention rule is presented as classic",
				"a loser queues, retries, abandons or is compensated contrary to rows, or that choice is shown or hidden contrary to rows",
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
				var standing := str(contention_row(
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
		"subjects_rows": int(by_prefix.get("subjects", 0)),
		"resource_rows": int(by_prefix.get("resource", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"strength_rows": int(by_prefix.get("strength", 0)),
		"arbitration_rows": int(by_prefix.get("arbitration", 0)),
		"outcome_rows": int(by_prefix.get("outcome", 0)),
		"fairness_rows": int(by_prefix.get("fairness", 0)),
		"handling_rows": int(by_prefix.get("handling", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 7 or int(c["forms"]) != 9 or int(c["steps"]) != 5 or int(c["rows"]) != 315 \
			or int(c["subjects_rows"]) != 35 \
			or int(c["resource_rows"]) != 35 \
			or int(c["kind_rows"]) != 35 \
			or int(c["strength_rows"]) != 35 \
			or int(c["arbitration_rows"]) != 35 \
			or int(c["outcome_rows"]) != 35 \
			or int(c["fairness_rows"]) != 35 \
			or int(c["handling_rows"]) != 35 \
			or int(c["recording_rows"]) != 35 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := contention_row(surface, form, step)
				if  \
						str(r["panel_contention"]).is_empty() or str(r["contention_form"]).is_empty() \
					or not str(r["contending_subjects"]).contains("contending") \
					or not str(r["contested_resource_claim"]).contains("contested") \
					or not str(r["contention_kind"]).contains("kind") \
					or not str(r["claim_strength_priority"]).contains("strength") \
					or not str(r["arbitration_rule"]).contains("arbitration") \
					or not str(r["winner_loser_outcome"]).contains("winner") \
					or not str(r["queueing_fairness_rule"]).contains("fairness") \
					or not str(r["starvation_deadlock_handling"]).contains("starvation") \
					or not str(r["contention_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_contention"]).contains("never shown as uncontested") or not str(r["joint_contention"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["contention_surface"]).contains("no invented contender, contested claim, priority, arbitration rule or preemption") or str(r["template_cited"]) != "70.64" \
						or str(r["host_cited"]) != "16.48" or str(r["parallel_registers_cited"]) != "140.49 and 444.46 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var modal := contention_row("modal_dialog", "starvation_deadlock_handling", "preempt")
	if not str(modal["behaviour"]).contains("a modal dialog preempting input with no rowed release, deadlocking the panel beneath it, is rejected"):
		errs.append("modal")
	var starved_underlying := contention_row("help_panel", "starvation_deadlock_handling", "release")
	if not str(starved_underlying["behaviour"]).contains("an underlying panel starved of keyboard and mouse claims forever after a rival panel opens is rejected"):
		errs.append("starved underlying")
	var unrowed_arbitration := contention_row("main_menu_panel", "arbitration_rule", "arbitrate")
	if not str(unrowed_arbitration["arbitration_rule"]).contains("a winner declared by an unrowed arbitration rule is rejected"):
		errs.append("unrowed arbitration")
	var claim_strength := contention_row("building_menu", "claim_strength_priority", "claim")
	if not str(claim_strength["claim_strength_priority"]).contains("a contender counted without its rowed claim strength is rejected"):
		errs.append("claim strength")
	var invented_preemption := contention_row("designation_menu", "queueing_fairness_rule", "preempt")
	if not str(invented_preemption["queueing_fairness_rule"]).contains("preemption invented contrary to rows is rejected"):
		errs.append("invented preemption")
	var boundary := contention_row("stockpile_settings_panel", "contending_subjects", "release")
	if not str(boundary["behaviour"]).contains("neither declares a winner by an unrowed arbitration rule nor counts a contender without its rowed claim strength contrary to rows"):
		errs.append("boundary")
	if str(contention_row("nope", "contending_subjects", "claim")["standing"]) != "rejected_unknown_surface" \
			or str(contention_row("main_menu_panel", "nope", "claim")["standing"]) != "rejected_unknown_form" \
			or str(contention_row("main_menu_panel", "contending_subjects", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
