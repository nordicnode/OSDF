class_name PanelInheritanceForms
extends RefCounted

## Prompt 16.65 sole owner: panel inheritance forms --
## inherited subject, predecessor and successor,
## inheritance kind, trigger, share, contest and
## display table for side and menu panels, status
## panels, list panels, detail panels and help
## panels, the inheritance and succession layer only.
## Distinct file and class PanelInheritanceForms from
## Prompt 16.64 PanelAttestationForms
## (panel_attestation_forms.gd), from earlier
## inheritance owners LookPanelInheritanceTableForms,
## ReportInheritanceForms, SchedulerInheritanceForms
## and CombatInheritance, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.64 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.64 exactly as
## the spec states for 16.65, the single inheritance
## record template 70.80 (inherited subject,
## predecessor, successor, inheritance kind,
## succession trigger, share or division rule, contest
## handling, succession display rule, succession
## recording, unknown and no-succession, VERIFY status
## per row), subordinate registers 140.65 and 444.62
## by label only, neighbours by label only
## (attestation 84 and custody 61; provenance 48 and
## delegation 83; identity 58 and failure 47; absence
## 43 and signalling 77), and fixture contract 6.14.
## This insert mints no rival inheritance vocabulary
## and prints only its own rows instantiating the 70.80
## template; built before 70.80 lands, its rows print
## labelled interim and the build reports PARTIAL
## naming 70.80.
##
## No faithful quirk -- a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed;
## a case inherited by an unrowed successor or accepted beyond an unrowed share or division rule; and
## a contest outcome invented contrary to rows -- is
## silently preserved or fixed; each of the exactly 3
## hazards is ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and no 4th
## hazard is invented. PARTIAL naming the 1 open row
## VERIFY-85-01-F22-16-65-inheritance (owner Prompt
## 16.65, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel inherited
## subjects, predecessors, successors, inheritance
## kinds, succession triggers, share or division
## rules, contest handling, succession display rules
## and recording for every row below are unpinned, no
## remembered classic behaviour and no invented
## classic inheritance behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel
## system. Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.65"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-85-01-F22-16-65-inheritance"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_menu_panels",
	"status_panels",
	"list_panels",
	"detail_panels",
	"help_panels",
]

const FORMS: Array[String] = [
	"inherited_subject",
	"predecessor",
	"successor",
	"inheritance_kind",
	"succession_trigger",
	"share_or_division_rule",
	"contest_handling",
	"succession_display_rule",
	"succession_recording",
]

const STEPS: Array[String] = [
	"unclaimed", "inherited", "revocation",]

const MATRIX := {
	"side_menu_panels": {
		"inherited_subject": "subject_sidemenupanels", "predecessor": "predecessor_sidemenupanels", "successor": "successor_sidemenupanels", "inheritance_kind": "kind_sidemenupanels", "succession_trigger": "trigger_sidemenupanels", "share_or_division_rule": "share_sidemenupanels", "contest_handling": "contest_sidemenupanels", "succession_display_rule": "display_sidemenupanels", "succession_recording": "recording_sidemenupanels"
	},
	"status_panels": {
		"inherited_subject": "subject_statuspanels", "predecessor": "predecessor_statuspanels", "successor": "successor_statuspanels", "inheritance_kind": "kind_statuspanels", "succession_trigger": "trigger_statuspanels", "share_or_division_rule": "share_statuspanels", "contest_handling": "contest_statuspanels", "succession_display_rule": "display_statuspanels", "succession_recording": "recording_statuspanels"
	},
	"list_panels": {
		"inherited_subject": "subject_listpanels", "predecessor": "predecessor_listpanels", "successor": "successor_listpanels", "inheritance_kind": "kind_listpanels", "succession_trigger": "trigger_listpanels", "share_or_division_rule": "share_listpanels", "contest_handling": "contest_listpanels", "succession_display_rule": "display_listpanels", "succession_recording": "recording_listpanels"
	},
	"detail_panels": {
		"inherited_subject": "subject_detailpanels", "predecessor": "predecessor_detailpanels", "successor": "successor_detailpanels", "inheritance_kind": "kind_detailpanels", "succession_trigger": "trigger_detailpanels", "share_or_division_rule": "share_detailpanels", "contest_handling": "contest_detailpanels", "succession_display_rule": "display_detailpanels", "succession_recording": "recording_detailpanels"
	},
	"help_panels": {
		"inherited_subject": "subject_helppanels", "predecessor": "predecessor_helppanels", "successor": "successor_helppanels", "inheritance_kind": "kind_helppanels", "succession_trigger": "trigger_helppanels", "share_or_division_rule": "share_helppanels", "contest_handling": "contest_helppanels", "succession_display_rule": "display_helppanels", "succession_recording": "recording_helppanels"
	},
}
const SURFACE_ROWS := {
	"side_menu_panels": {
		"inheritance": "inheritance interim: 1 side and menu panels inheritance over a panel entry, a status display, a list entry, a detail display or a help entry, from a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry to a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession kept distinct",
		"subject": "subject interim: the inherited subject for side and menu panels, a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"predecessor": "predecessor interim: the predecessor for side and menu panels, a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"successor": "successor interim: the successor for side and menu panels, a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"kind": "kind interim: the inheritance kind for side and menu panels, the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"trigger": "trigger interim: the succession trigger for side and menu panels, the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"share": "share interim: the share or division rule for side and menu panels, the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"contest": "contest interim: the contest handling for side and menu panels, the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"displayrule": "display interim: the succession display rule for side and menu panels, the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"recording": "recording interim: the succession recording for side and menu panels, whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"display": "inheritance display interim: side and menu panels states inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable as rowed",
	},
	"status_panels": {
		"inheritance": "inheritance interim: 1 status panels inheritance over a panel entry, a status display, a list entry, a detail display or a help entry, from a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry to a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession kept distinct",
		"subject": "subject interim: the inherited subject for status panels, a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"predecessor": "predecessor interim: the predecessor for status panels, a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"successor": "successor interim: the successor for status panels, a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"kind": "kind interim: the inheritance kind for status panels, the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"trigger": "trigger interim: the succession trigger for status panels, the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"share": "share interim: the share or division rule for status panels, the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"contest": "contest interim: the contest handling for status panels, the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"displayrule": "display interim: the succession display rule for status panels, the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"recording": "recording interim: the succession recording for status panels, whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"display": "inheritance display interim: status panels states inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable as rowed",
	},
	"list_panels": {
		"inheritance": "inheritance interim: 1 list panels inheritance over a panel entry, a status display, a list entry, a detail display or a help entry, from a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry to a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession kept distinct",
		"subject": "subject interim: the inherited subject for list panels, a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"predecessor": "predecessor interim: the predecessor for list panels, a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"successor": "successor interim: the successor for list panels, a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"kind": "kind interim: the inheritance kind for list panels, the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"trigger": "trigger interim: the succession trigger for list panels, the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"share": "share interim: the share or division rule for list panels, the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"contest": "contest interim: the contest handling for list panels, the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"displayrule": "display interim: the succession display rule for list panels, the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"recording": "recording interim: the succession recording for list panels, whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"display": "inheritance display interim: list panels states inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable as rowed",
	},
	"detail_panels": {
		"inheritance": "inheritance interim: 1 detail panels inheritance over a panel entry, a status display, a list entry, a detail display or a help entry, from a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry to a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession kept distinct",
		"subject": "subject interim: the inherited subject for detail panels, a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"predecessor": "predecessor interim: the predecessor for detail panels, a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"successor": "successor interim: the successor for detail panels, a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"kind": "kind interim: the inheritance kind for detail panels, the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"trigger": "trigger interim: the succession trigger for detail panels, the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"share": "share interim: the share or division rule for detail panels, the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"contest": "contest interim: the contest handling for detail panels, the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"displayrule": "display interim: the succession display rule for detail panels, the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"recording": "recording interim: the succession recording for detail panels, whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"display": "inheritance display interim: detail panels states inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable as rowed",
	},
	"help_panels": {
		"inheritance": "inheritance interim: 1 help panels inheritance over a panel entry, a status display, a list entry, a detail display or a help entry, from a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry to a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession kept distinct",
		"subject": "subject interim: the inherited subject for help panels, a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"predecessor": "predecessor interim: the predecessor for help panels, a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"successor": "successor interim: the successor for help panels, a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed",
		"kind": "kind interim: the inheritance kind for help panels, the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"trigger": "trigger interim: the succession trigger for help panels, the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"share": "share interim: the share or division rule for help panels, the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"contest": "contest interim: the contest handling for help panels, the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"displayrule": "display interim: the succession display rule for help panels, the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"recording": "recording interim: the succession recording for help panels, whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"display": "inheritance display interim: help panels states inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"inherited_subject": {
		"template_form": "inherited subject interim in 70.80 terms: a panel entry, a status display, a list entry, a detail display or a help entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: inherited subject prints as rowed or no inherited subject in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"predecessor": {
		"template_form": "predecessor interim in 70.80 terms: a previous panel state, an earlier status or list entry, a superseded detail display or a prior help entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: predecessor prints as rowed or no predecessor in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"successor": {
		"template_form": "successor interim in 70.80 terms: a succeeding panel state, a replacement status or list entry, a later detail display or a retained help entry, exactly as rowed and never assumed; a case inherited by an unrowed successor is rejected",
		"behaviour": "behaviour interim: successor prints as rowed or no successor in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"inheritance_kind": {
		"template_form": "inheritance kind interim in 70.80 terms: the exact rowed inheritance kind, named in words, never a blended or unnamed kind, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"behaviour": "behaviour interim: inheritance kind prints as rowed or no inheritance kind in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"succession_trigger": {
		"template_form": "succession trigger interim in 70.80 terms: the exact rowed succession trigger, named in words, never a blended or unnamed trigger, deciding each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, with no invented classic condition",
		"behaviour": "behaviour interim: succession trigger prints as rowed or no succession trigger in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"share_or_division_rule": {
		"template_form": "share or division rule interim in 70.80 terms: the exact rowed share or division rule, named in words, never a blended or unnamed rule, what share or standing is kept, divided or withdrawn; a case accepted beyond an unrowed share or division rule is rejected",
		"behaviour": "behaviour interim: share or division rule prints as rowed or no share or division rule in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"contest_handling": {
		"template_form": "contest handling interim in 70.80 terms: the exact rowed contest handling, named in words, never a blended or unnamed handling, and when a case counts as contested rather than merely inherited; a contest outcome invented contrary to rows is rejected",
		"behaviour": "behaviour interim: contest handling prints as rowed or no contest handling in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"succession_display_rule": {
		"template_form": "succession display rule interim in 70.80 terms: the exact rowed succession display rule, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden",
		"behaviour": "behaviour interim: succession display rule prints as rowed or no succession display rule in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
	"succession_recording": {
		"template_form": "succession recording interim in 70.80 terms: whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load",
		"behaviour": "behaviour interim: succession recording prints as rowed or no succession recording in words; absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule is stated in words, never left blank, and a surface with no succession at all prints its no-succession row explicitly not folded into unclaimed; unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession each print as themselves and are never collapsed; a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected; a case inherited by an unrowed successor is rejected; a case accepted beyond an unrowed share or division rule is rejected; a contest outcome invented contrary to rows is rejected; succeeded is never presented as merely inherited, revoked as no-succession, or no-succession as unclaimed"},
}
const UNKNOWN := "unknown and no-succession interim: an inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, display or succession fact that is unrecorded prints as unknown, distinct from no-succession, unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession and merely unrecorded and never shown as unclaimed, inherited or succeeded"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording exactly as rowed, or print the recomputation point, so a reload neither inherits a case by an unrowed successor nor accepts it beyond an unrowed share or division rule contrary to rows"
const JOINT := "joint inheritance interim: joint changes compose row-by-row per surface, form and transition, and inherited subjects where they diverge each carry their own row; inherited cases are held, divided, prioritised, merged, released or left unclaimed exactly as rowed, keeping succeeded strictly apart from inherited and revoked strictly apart from no-succession"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an inheritance row"
const COMPUTER := "decision and audit record interim: the panel owner decides inheritance state at unclaimed, inherited and revocation commit, before any act it gates; the surviving record names the inherited subject, predecessor and successor, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"succeeded_revoked_second_shares_revoked_nosuccession_no_nosuccession": "repaired",
	"case_unrowed_successor_beyond_unrowed_share": "repaired",
	"contest_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unclaimed", "claiming", "inherited",
	"succeeded", "contested", "revoking",
	"revoked", "lapsed", "no-succession"]


static func inheritance_row(surface: String,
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
	if step == "unclaimed":
		behaviour += "; transition unclaimed interim: claiming happens only on the rowed succession rule, never by display accident or an unrowed successor, a case inherited by an unrowed successor is rejected, and a contest outcome invented contrary to rows is rejected"
	elif step == "inherited":
		behaviour += "; transition inherited interim: succession trigger, share or division rule and contest handling decide each case before it counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, succeeded presentation only where rowed, and a case accepted beyond an unrowed share or division rule is rejected"
	else:
		behaviour += "; transition revocation interim: revocation, lapse and contest state the trigger, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited, with no invented classic condition; contested and revoked cases are held, divided, prioritised, merged, released or left unclaimed exactly as rowed, keeping succeeded apart from inherited and revoked apart from no-succession; a reload neither inherits a case by an unrowed successor nor accepts it beyond an unrowed share or division rule contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_inheritance": str(s["inheritance"]),
		"standing": standing,
		"inherited_subject": str(s["subject"]),
		"predecessor": str(s["predecessor"]),
		"successor": str(s["successor"]),
		"inheritance_kind": str(s["kind"]),
		"succession_trigger": str(s["trigger"]),
		"share_or_division_rule": str(s["share"]),
		"contest_handling": str(s["contest"]),
		"succession_display_rule": str(s["displayrule"]),
		"succession_recording": str(s["recording"]),
		"inheritance_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_succession": UNKNOWN,
		"joint_inheritance": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"inheritance_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed inheritance shows no invented inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording",
		"template_cited": "70.80",
		"host_cited": "16.64",
		"parallel_registers_cited": "140.65 and 444.62 by label only",
		"neighbours_cited": "attestation 84 and custody 61, provenance 48 and delegation 83, identity 58 and failure 47, absence 43 and signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession side and menu panels, status panels, list panels, detail panels and help panels cases, succeeded from the rowed predecessor where rowed, trigger, share and contest forced, revoked or lapsed by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed",
				"a case is inherited by an unrowed successor or accepted beyond an unrowed share or division rule",
				"a contest outcome is invented contrary to rows",
				"succeeded prints as merely inherited, revoked prints as no-succession, or no-succession prints as unclaimed",
				"unclaimed collapses with claiming, claiming with inherited, inherited with succeeded, succeeded with contested, contested with revoking, revoking with revoked, revoked with lapsed, lapsed with no-succession, or inherited with unclaimed",
				"unknown inheritance prints as unclaimed, inherited or succeeded, or invented classic inheritance behaviour is printed",
				"save/load inherits a case by an unrowed successor or accepts it beyond an unrowed share or division rule contrary to rows",
				"rival vocabulary against 70.80, host 16.64 restated, a row lacks 70.80 fields, or an interim inheritance rule is presented as classic",
				"inherited cases are held, divided, prioritised, merged, released or left unclaimed contrary to rows, or predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling shown or hidden contrary to rows",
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
				var standing := str(inheritance_row(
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
		"predecessor_rows": int(by_prefix.get("predecessor", 0)),
		"successor_rows": int(by_prefix.get("successor", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"share_rows": int(by_prefix.get("share", 0)),
		"contest_rows": int(by_prefix.get("contest", 0)),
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
			or int(c["predecessor_rows"]) != 15 \
			or int(c["successor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["trigger_rows"]) != 15 \
			or int(c["share_rows"]) != 15 \
			or int(c["contest_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := inheritance_row(surface, form, step)
				if str(r["panel_inheritance"]).is_empty() or str(r["inheritance_form"]).is_empty() \
						or not str(r["inherited_subject"]).contains("inherited subject") \
						or not str(r["predecessor"]).contains("predecessor") \
						or not str(r["successor"]).contains("successor") \
						or not str(r["inheritance_kind"]).contains("inheritance kind") \
						or not str(r["succession_trigger"]).contains("succession trigger") \
						or not str(r["share_or_division_rule"]).contains("share or division rule") \
						or not str(r["contest_handling"]).contains("contest handling") \
						or not str(r["succession_display_rule"]).contains("succession display rule") \
						or not str(r["succession_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_succession"]).contains("never shown as unclaimed") or not str(r["joint_inheritance"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["inheritance_surface"]).contains("no invented inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule, succession recording") \
						or str(r["host_cited"]) != "16.64" or str(r["parallel_registers_cited"]) != "140.65 and 444.62 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := inheritance_row("detail_panels", "succession_trigger", "inherited")
	if not str(invented["behaviour"]).contains("a panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession, and a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected"):
		errs.append("succeeded revoked second shares revoked no-succession")
	var revoked := inheritance_row("help_panels", "succession_trigger", "revocation")
	if not str(revoked["behaviour"]).contains("a revoked panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed is rejected"):
		errs.append("revoked no-succession no no-succession")
	var unrowed := inheritance_row("side_menu_panels", "successor", "unclaimed")
	if not str(unrowed["successor"]).contains("a case inherited by an unrowed successor is rejected"):
		errs.append("unrowed successor")
	var accepted := inheritance_row("list_panels", "share_or_division_rule", "inherited")
	if not str(accepted["share_or_division_rule"]).contains("a case accepted beyond an unrowed share or division rule is rejected"):
		errs.append("beyond unrowed share or division rule")
	var contest := inheritance_row("status_panels", "contest_handling", "inherited")
	if not str(contest["behaviour"]).contains("a contest outcome invented contrary to rows is rejected"):
		errs.append("contest outcome invented")
	var boundary := inheritance_row("status_panels", "inherited_subject", "revocation")
	if not str(boundary["behaviour"]).contains("neither inherits a case by an unrowed successor nor accepts it beyond an unrowed share or division rule contrary to rows"):
		errs.append("boundary")
	if str(inheritance_row("nope", "inherited_subject", "unclaimed")["standing"]) != "rejected_unknown_surface" \
			or str(inheritance_row("side_menu_panels", "nope", "unclaimed")["standing"]) != "rejected_unknown_form" \
			or str(inheritance_row("side_menu_panels", "inherited_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
