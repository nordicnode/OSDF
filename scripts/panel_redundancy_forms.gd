class_name PanelRedundancyForms
extends RefCounted

## Prompt 16.47 sole owner: panel
## redundancy forms -- primary and
## backup, equivalence, activation,
## switchover, degradation and
## restoration table for main menu
## panel, status and stocks panels,
## unit and building panels,
## designation menus, help text panels
## and panel scrolling and exit, the
## redundancy/substitution/fallback
## layer only. Distinct file and class
## PanelRedundancyForms from Prompt
## 16.46 PanelPropagationForms
## (panel_propagation_forms.gd) and
## every earlier panel owner 16 to
## 16.45 named in those files and
## their predecessors, whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier
## panel redundancy-form owner
## existed.
##
## Cited never restated: host Prompt
## 16.46 exactly as the spec states for
## 16.47, the single redundancy record
## template 70.62 (primary subject,
## backup/substitute subject,
## redundancy kind
## (duplicate/standby/substitute/
## degraded-mode/none), equivalence
## requirement, activation trigger,
## switchover rule and cost, degraded
## capability while on backup,
## restoration/return-to-primary rule,
## redundancy recording, unknown and
## no-backup, VERIFY status per row),
## subordinate registers 140.47 and
## 444.44 by label only, neighbours by
## label only (failure 47 and
## dependency 60 for activation;
## equivalence 49 and custody 61 for
## equivalence; cost 55 and
## interruption 64 for switchover;
## capacity 56 and granularity 63 for
## degradation; lifecycle 41 and
## reversibility 57 for restoration;
## provenance 48 for recording;
## propagation 66 for host
## succession), and fixture contract
## 6.14. This insert mints no rival
## redundancy vocabulary and prints
## only its own rows instantiating the
## 70.62 template; built before 70.62
## lands, its rows print labelled
## interim and the build reports
## PARTIAL naming 70.62.
##
## No faithful quirk -- 2 panels both
## accepting input for 1 keypress, and
## a degraded abbreviated panel
## presented as the full primary
## panel; backup activated from an
## unrowed trigger or an ineligible
## substitute accepted; switchover
## cost silently invented contrary to
## rows; restoration collapsed into
## switchover so return to primary
## happens instantly and free -- is
## silently preserved or fixed; each
## of the exactly 4 hazards is ruled
## repaired interim below, labelled
## interim, project-chosen and non-
## classic, and no 5th hazard is
## invented. PARTIAL naming the 1 open
## row
## VERIFY-67-01-F22-16-47-redundancy
## (owner Prompt 16.47, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## primary subjects, backup subjects,
## redundancy kinds, equivalence,
## activation, switchover,
## degradation, restoration and
## recording for every row below are
## unpinned, no remembered classic
## behaviour and no invented classic
## redundancy behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt
## and its consumers report PARTIAL
## naming it, never pass. Owner not yet
## wired into any live panel system.
## Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.47"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-67-01-F22-16-47-redundancy"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"main_menu_panel",
	"status_stocks_panels",
	"unit_building_panels",
	"designation_menus",
	"help_text_panels",
	"panel_scrolling_exit",]

const FORMS: Array[String] = [
	"primary_subject",
	"backup_substitute_subject",
	"redundancy_kind",
	"equivalence_requirement",
	"activation_trigger",
	"switchover_rule_cost",
	"degraded_capability",
	"restoration_rule",
	"redundancy_recording",]

const STEPS: Array[String] = [
	"primary",
	"backup",
	"switchover",
	"restore",]

const MATRIX := {
	"main_menu_panel": {
		"primary_subject": "primary_mainmenu", "backup_substitute_subject": "backup_mainmenu", "redundancy_kind": "kind_mainmenu", "equivalence_requirement": "equivalence_mainmenu", "activation_trigger": "activation_mainmenu", "switchover_rule_cost": "switchover_mainmenu", "degraded_capability": "degraded_mainmenu", "restoration_rule": "restoration_mainmenu", "redundancy_recording": "recording_mainmenu"
	},
	"status_stocks_panels": {
		"primary_subject": "primary_statusstocks", "backup_substitute_subject": "backup_statusstocks", "redundancy_kind": "kind_statusstocks", "equivalence_requirement": "equivalence_statusstocks", "activation_trigger": "activation_statusstocks", "switchover_rule_cost": "switchover_statusstocks", "degraded_capability": "degraded_statusstocks", "restoration_rule": "restoration_statusstocks", "redundancy_recording": "recording_statusstocks"
	},
	"unit_building_panels": {
		"primary_subject": "primary_unitbuilding", "backup_substitute_subject": "backup_unitbuilding", "redundancy_kind": "kind_unitbuilding", "equivalence_requirement": "equivalence_unitbuilding", "activation_trigger": "activation_unitbuilding", "switchover_rule_cost": "switchover_unitbuilding", "degraded_capability": "degraded_unitbuilding", "restoration_rule": "restoration_unitbuilding", "redundancy_recording": "recording_unitbuilding"
	},
	"designation_menus": {
		"primary_subject": "primary_designation", "backup_substitute_subject": "backup_designation", "redundancy_kind": "kind_designation", "equivalence_requirement": "equivalence_designation", "activation_trigger": "activation_designation", "switchover_rule_cost": "switchover_designation", "degraded_capability": "degraded_designation", "restoration_rule": "restoration_designation", "redundancy_recording": "recording_designation"
	},
	"help_text_panels": {
		"primary_subject": "primary_helptext", "backup_substitute_subject": "backup_helptext", "redundancy_kind": "kind_helptext", "equivalence_requirement": "equivalence_helptext", "activation_trigger": "activation_helptext", "switchover_rule_cost": "switchover_helptext", "degraded_capability": "degraded_helptext", "restoration_rule": "restoration_helptext", "redundancy_recording": "recording_helptext"
	},
	"panel_scrolling_exit": {
		"primary_subject": "primary_scrollingexit", "backup_substitute_subject": "backup_scrollingexit", "redundancy_kind": "kind_scrollingexit", "equivalence_requirement": "equivalence_scrollingexit", "activation_trigger": "activation_scrollingexit", "switchover_rule_cost": "switchover_scrollingexit", "degraded_capability": "degraded_scrollingexit", "restoration_rule": "restoration_scrollingexit", "redundancy_recording": "recording_scrollingexit"
	},
}
const SURFACE_ROWS := {
	"main_menu_panel": {
		"redundancy": "redundancy interim: 1 main menu panel redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary main menu panel route becoming unavailable while a rowed substitute panel shows reduced information, never 2 panels both accepting input for 1 keypress",
		"primary": "primary interim: the primary subject for main menu panel, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for main menu panel, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for main menu panel, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for main menu panel, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for main menu panel, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for main menu panel, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for main menu panel, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for main menu panel, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for main menu panel, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: main menu panel states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
	"status_stocks_panels": {
		"redundancy": "redundancy interim: 1 status and stocks panels redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary status or stocks panel route becoming unavailable while a rowed substitute panel shows reduced information, never a degraded abbreviated panel presented as the full primary panel",
		"primary": "primary interim: the primary subject for status and stocks panels, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for status and stocks panels, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for status and stocks panels, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for status and stocks panels, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for status and stocks panels, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for status and stocks panels, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for status and stocks panels, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for status and stocks panels, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for status and stocks panels, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: status and stocks panels states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
	"unit_building_panels": {
		"redundancy": "redundancy interim: 1 unit and building panels redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary unit or building panel route becoming unavailable while a rowed substitute panel shows reduced information, with an ineligible substitute refused",
		"primary": "primary interim: the primary subject for unit and building panels, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for unit and building panels, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for unit and building panels, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for unit and building panels, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for unit and building panels, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for unit and building panels, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for unit and building panels, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for unit and building panels, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for unit and building panels, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: unit and building panels states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
	"designation_menus": {
		"redundancy": "redundancy interim: 1 designation menus redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary designation menu route becoming unavailable while a fallback key route activates only on its rowed trigger",
		"primary": "primary interim: the primary subject for designation menus, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for designation menus, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for designation menus, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for designation menus, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for designation menus, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for designation menus, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for designation menus, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for designation menus, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for designation menus, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: designation menus states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
	"help_text_panels": {
		"redundancy": "redundancy interim: 1 help text panels redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary help text panel route becoming unavailable while a standby help route activates only on its rowed trigger",
		"primary": "primary interim: the primary subject for help text panels, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for help text panels, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for help text panels, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for help text panels, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for help text panels, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for help text panels, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for help text panels, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for help text panels, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for help text panels, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: help text panels states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
	"panel_scrolling_exit": {
		"redundancy": "redundancy interim: 1 panel scrolling and exit redundancy over a primary panel or menu route, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, covering a primary panel scrolling and exit route becoming unavailable while a fallback key route activates only on its rowed trigger, and the primary returning only under its restoration row",
		"primary": "primary interim: the primary subject for panel scrolling and exit, a primary panel or menu route, exactly as rowed and never assumed, prints as rowed, or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"backup": "backup interim: the backup/substitute subject for panel scrolling and exit, a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, prints as rowed, or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected",
		"kind": "kind interim: the redundancy kind (duplicate/standby/substitute/degraded-mode/none) for panel scrolling and exit, duplicate, standby, substitute, degraded-mode or none, exactly as rowed, prints as rowed, or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected",
		"equivalence": "equivalence interim: the equivalence requirement for panel scrolling and exit, what a substitute must match to be eligible, exactly as rowed, prints as rowed, or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected",
		"activation": "activation interim: the activation trigger for panel scrolling and exit, the rowed trigger that activates the backup or substitute, and no other trigger, prints as rowed, or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected",
		"switchover": "switchover interim: the switchover rule and cost for panel scrolling and exit, the rowed switchover rule and its rowed cost, with no invented classic cost, prints as rowed, or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover",
		"degraded": "degraded interim: the degraded capability while on backup for panel scrolling and exit, precisely what capability is reduced while on backup, kept strictly apart from full primary capability, prints as rowed, or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected",
		"restoration": "restoration interim: the restoration/return-to-primary rule for panel scrolling and exit, how and when return to primary happens, as its own transition never collapsed into switchover, prints as rowed, or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected",
		"recording": "recording interim: the redundancy recording for panel scrolling and exit, whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected",
		"display": "redundancy display interim: panel scrolling and exit states primary subject, backup/substitute subject, redundancy kind (duplicate/standby/substitute/degraded-mode/none), equivalence requirement, activation trigger, switchover rule and cost, degraded capability while on backup, restoration/return-to-primary rule and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute states are distinguishable, and whether equivalence, trigger, cost and degradation are shown or hidden, prints as rowed; degraded is never presented as full capability, no-backup never as backup-unavailable, and contested-substitute never as settled"
	},
}
const FORM_ROWS := {
	"primary_subject": {
		"template_form": "primary subject interim in 70.62 terms: a primary panel or menu route, exactly as rowed and never assumed, distinct from backup/substitute subject",
		"behaviour": "behaviour interim: primary subject prints as rowed or no primary subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; two panels both accepting input for one keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"backup_substitute_subject": {
		"template_form": "backup/substitute subject interim in 70.62 terms: a substitute panel, a standby help route, a degraded abbreviated panel, or a fallback key route, exactly as rowed and never assumed, distinct from redundancy kind",
		"behaviour": "behaviour interim: backup/substitute subject prints as rowed or no backup/substitute subject in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"redundancy_kind": {
		"template_form": "redundancy kind (duplicate/standby/substitute/degraded-mode/none) interim in 70.62 terms: duplicate, standby, substitute, degraded-mode or none, exactly as rowed, distinct from equivalence requirement",
		"behaviour": "behaviour interim: redundancy kind (duplicate/standby/substitute/degraded-mode/none) prints as rowed or no redundancy kind (duplicate/standby/substitute/degraded-mode/none) in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; no-backup is never presented as backup-unavailable, and a redundancy kind invented contrary to rows is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"equivalence_requirement": {
		"template_form": "equivalence requirement interim in 70.62 terms: what a substitute must match to be eligible, exactly as rowed, distinct from activation trigger",
		"behaviour": "behaviour interim: equivalence requirement prints as rowed or no equivalence requirement in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; an ineligible substitute accepted is rejected, and equivalence waived contrary to rows is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"activation_trigger": {
		"template_form": "activation trigger interim in 70.62 terms: the rowed trigger that activates the backup or substitute, and no other trigger, distinct from switchover rule and cost",
		"behaviour": "behaviour interim: activation trigger prints as rowed or no activation trigger in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; backup activated from an unrowed trigger is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"switchover_rule_cost": {
		"template_form": "switchover rule and cost interim in 70.62 terms: the rowed switchover rule and its rowed cost, with no invented classic cost, distinct from degraded capability while on backup",
		"behaviour": "behaviour interim: switchover rule and cost prints as rowed or no switchover rule and cost in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; switchover cost silently invented contrary to rows is rejected, and restoration is never collapsed into switchover; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"degraded_capability": {
		"template_form": "degraded capability while on backup interim in 70.62 terms: precisely what capability is reduced while on backup, kept strictly apart from full primary capability, distinct from restoration/return-to-primary rule",
		"behaviour": "behaviour interim: degraded capability while on backup prints as rowed or no degraded capability while on backup in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; degraded presented as full capability is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"restoration_rule": {
		"template_form": "restoration/return-to-primary rule interim in 70.62 terms: how and when return to primary happens, as its own transition never collapsed into switchover, distinct from redundancy recording",
		"behaviour": "behaviour interim: restoration/return-to-primary rule prints as rowed or no restoration/return-to-primary rule in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; restoration collapsed into switchover so return to primary happens instantly and free is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
	"redundancy_recording": {
		"template_form": "redundancy recording interim in 70.62 terms: whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save/load and destruction, distinct from primary subject",
		"behaviour": "behaviour interim: redundancy recording prints as rowed or no redundancy recording in words; absence of a backup, an equivalence path or a restoration path is stated in words, never left blank; a surface with no backup prints its no-backup row explicitly rather than omitting the surface; activation, switchover, degradation or restoration recorded contrary to rows is rejected; primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute each print as themselves"},
}
const UNKNOWN := "unknown and no-backup interim: a primary subject, backup subject, redundancy kind, equivalence, activation, switchover, degradation or restoration fact that is unrecorded prints unknown in words, distinct from no-backup, backup-unavailable, degraded, failed-over, restored and merely unrecorded, and unknown redundancy is never shown as primary-active, backup-active or restored"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve primary subject, backup/substitute subject, redundancy kind, equivalence requirement, activation trigger, switchover rule and cost, degraded capability and restoration rule exactly as rowed, or print the recomputation point, what is discarded or reseeded, so a reload neither activates a backup from an unrowed trigger nor restores to primary instantly and free contrary to rows"
const JOINT := "joint redundancy interim: joint changes compose row-by-row per surface, form and transition, and primary and backup subjects, or competing substitutes, where they diverge each carry their own row; contested-substitute rows state how competing substitutes are resolved or left contested, never presented as settled, and no ruling for 1 surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a primary and backup pair"
const COMPUTER := "decision and audit record interim: the panel owner decides redundancy state at primary, backup, switchover and restore commit, before any act it gates; the surviving record names the primary subject, backup/substitute subject, redundancy kind, equivalence, trigger, cost, degradation and restoration, so the decision can be audited from the record"
const HAZARDS := {
	"two_panels_both_accept_input_one_keypress_degraded_presented_full_primary": "repaired",
	"backup_activated_unrowed_trigger_ineligible_substitute_accepted": "repaired",
	"switchover_cost_silently_invented_contrary_rows": "repaired",
	"restoration_collapsed_switchover_return_instant_free": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"primary_active",
	"backup_active",
	"substituted",
	"degraded",
	"failed_over",
	"restored",
	"no_backup",
	"backup_unavailable",
	"contested_substitute",]


static func redundancy_row(surface: String,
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
	if step == "primary":
		behaviour += "; transition primary interim: the primary panel or menu route is active as rowed, 2 panels both accepting input for 1 keypress is rejected, and a degraded abbreviated panel presented as the full primary panel is rejected"
	elif step == "backup":
		behaviour += "; transition backup interim: the backup or substitute activates only on its rowed activation trigger and only if it meets the rowed equivalence requirement, backup activated from an unrowed trigger is rejected, and an ineligible substitute accepted is rejected"
	elif step == "switchover":
		behaviour += "; transition switchover interim: switchover follows the rowed rule at the rowed cost with degraded capability stated precisely while on backup, switchover cost silently invented contrary to rows is rejected, and degraded presented as full capability is rejected"
	else:
		behaviour += "; transition restore interim: restoration returns to primary only under its own restoration row, restoration collapsed into switchover so return to primary happens instantly and free is rejected, and save/load neither activates a backup from an unrowed trigger nor restores instantly and free contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_redundancy": str(s["redundancy"]),
		"standing": standing,
		"redundancy_form": str(f["template_form"]),
		"primary_subject": str(s["primary"]),
		"backup_substitute_subject": str(s["backup"]),
		"redundancy_kind": str(s["kind"]),
		"equivalence_requirement": str(s["equivalence"]),
		"activation_trigger": str(s["activation"]),
		"switchover_rule_cost": str(s["switchover"]),
		"degraded_capability": str(s["degraded"]),
		"restoration_rule": str(s["restoration"]),
		"redundancy_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_backup": UNKNOWN,
		"joint_redundancy": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"redundancy_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed redundancy shows no invented backup, trigger, cost or equivalence, where a row grants no surface no surface prints in words, and no surface presents interim redundancy as classic",
		"template_cited": "70.62",
		"host_cited": "16.46",
		"parallel_registers_cited": "140.47 and 444.44 by label only",
		"neighbours_cited": "failure 47 and dependency 60, equivalence 49 and custody 61, cost 55 and interruption 64, capacity 56 and granularity 63, lifecycle 41 and reversibility 57, provenance 48, propagation 66 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute main menu panel, status and stocks panels, unit and building panels, designation menus, help text panels and panel scrolling and exit cases; disable the primary where rowed, observe activation, equivalence refusal, switchover cost and degraded capability, restore the primary where rowed, and save, load and transfer where rowed",
			"negative_assertions": [
				"2 panels both accept input for 1 keypress, or a degraded abbreviated panel is presented as the full primary panel",
				"backup activates from an unrowed trigger or an ineligible substitute is accepted",
				"switchover cost is silently invented contrary to rows",
				"restoration collapses into switchover so return to primary happens instantly and free",
				"degraded prints as full capability, no-backup prints as backup-unavailable, or contested-substitute prints as settled",
				"primary-active collapses with backup-active, backup-active with substituted, substituted with degraded, degraded with failed-over, failed-over with restored, restored with no-backup, no-backup with backup-unavailable, backup-unavailable with contested-substitute, or degraded with primary-active",
				"unknown redundancy prints as primary-active, backup-active or restored, or invented classic redundancy behaviour is printed",
				"save/load activates a backup from an unrowed trigger or restores to primary instantly and free contrary to rows",
				"rival vocabulary against 70.62, host 16.46 restated, a row lacks 70.62 fields, or an interim redundancy rule is presented as classic",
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
				var standing := str(redundancy_row(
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
		"primary_rows": int(by_prefix.get("primary", 0)),
		"backup_rows": int(by_prefix.get("backup", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"equivalence_rows": int(by_prefix.get("equivalence", 0)),
		"activation_rows": int(by_prefix.get("activation", 0)),
		"switchover_rows": int(by_prefix.get("switchover", 0)),
		"degraded_rows": int(by_prefix.get("degraded", 0)),
		"restoration_rows": int(by_prefix.get("restoration", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["primary_rows"]) != 24 \
			or int(c["backup_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["equivalence_rows"]) != 24 \
			or int(c["activation_rows"]) != 24 \
			or int(c["switchover_rows"]) != 24 \
			or int(c["degraded_rows"]) != 24 \
			or int(c["restoration_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := redundancy_row(surface, form, step)
				if  \
						str(r["panel_redundancy"]).is_empty() or str(r["redundancy_form"]).is_empty() \
					or not str(r["primary_subject"]).contains("primary") \
					or not str(r["backup_substitute_subject"]).contains("backup") \
					or not str(r["redundancy_kind"]).contains("kind") \
					or not str(r["equivalence_requirement"]).contains("equivalence") \
					or not str(r["activation_trigger"]).contains("activation") \
					or not str(r["switchover_rule_cost"]).contains("switchover") \
					or not str(r["degraded_capability"]).contains("degraded") \
					or not str(r["restoration_rule"]).contains("restoration") \
					or not str(r["redundancy_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_backup"]).contains("never shown as primary-active") or not str(r["joint_redundancy"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["redundancy_surface"]).contains("no invented backup, trigger, cost or equivalence") or str(r["template_cited"]) != "70.62" \
						or str(r["host_cited"]) != "16.46" or str(r["parallel_registers_cited"]) != "140.47 and 444.44 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var dual := redundancy_row("main_menu_panel", "primary_subject", "primary")
	if not str(dual["primary_subject"]).contains("two panels both accepting input for one keypress is rejected"):
		errs.append("dual input")
	var degraded_full := redundancy_row("status_stocks_panels", "degraded_capability", "switchover")
	if not str(degraded_full["degraded_capability"]).contains("a degraded abbreviated panel presented as the full primary panel is rejected"):
		errs.append("degraded as full")
	var unrowed := redundancy_row("designation_menus", "activation_trigger", "backup")
	if not str(unrowed["activation_trigger"]).contains("backup activated from an unrowed trigger is rejected"):
		errs.append("unrowed trigger")
	var ineligible := redundancy_row("unit_building_panels", "equivalence_requirement", "backup")
	if not str(ineligible["equivalence_requirement"]).contains("an ineligible substitute accepted is rejected"):
		errs.append("ineligible substitute")
	var cost := redundancy_row("help_text_panels", "switchover_rule_cost", "switchover")
	if not str(cost["switchover_rule_cost"]).contains("switchover cost silently invented contrary to rows is rejected"):
		errs.append("invented cost")
	var restore := redundancy_row("panel_scrolling_exit", "restoration_rule", "restore")
	if not str(restore["restoration_rule"]).contains("restoration collapsed into switchover so return to primary happens instantly and free is rejected"):
		errs.append("restoration collapsed")
	var boundary := redundancy_row("panel_scrolling_exit", "primary_subject", "restore")
	if not str(boundary["behaviour"]).contains("neither activates a backup from an unrowed trigger nor restores instantly and free contrary to rows"):
		errs.append("boundary redundancy")
	if str(redundancy_row("nope", "primary_subject", "primary")["standing"]) != "rejected_unknown_surface" \
			or str(redundancy_row("main_menu_panel", "nope", "primary")["standing"]) != "rejected_unknown_form" \
			or str(redundancy_row("main_menu_panel", "primary_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

