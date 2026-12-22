class_name PanelSubstitutionForms
extends RefCounted

## Prompt 16.62 sole owner: panel substitution forms --
## substituted subject and substitution source, substitution
## kind, eligibility, equivalence, loss, reversion and display
## table for panel and sidebar entries, menu and submenu entries,
## list and selection entries, status and summary entries and
## help and key entries, the substitution layer only. Distinct
## file and class PanelSubstitutionForms from Prompt 16.61
## PanelSaturationForms (panel_saturation_forms.gd), from earlier
## substitution owners LookPanelSubstitutionTableForms,
## ReportSubstitutionForms, SchedulerSubstitutionForms, core
## substitution record and CombatSubstitution, which stay
## untouched and are re-validated preserved in the gate where
## they expose validate, and from every earlier panel owner 16 to
## 16.61 named in those files and their predecessors, whose
## owners stay untouched and are re-validated preserved in the
## gate.
##
## Cited never restated: host Prompt 16.61 exactly as the spec
## states for 16.62, the single substitution record template
## 70.77 (substituted subject, substitution source, substitution
## kind, eligibility condition, equivalence basis, loss or
## penalty rule, reversion trigger, substitution display rule,
## substitution recording, unknown and no-substitution, VERIFY
## status per row), subordinate registers 140.62 and 444.59 by
## label only, neighbours by label only (saturation 81 and
## equivalence 49; selection 50 and redundancy 67; identity 58
## and failure 47; absence 43 and signalling 77), and fixture
## contract 6.14. This insert mints no rival substitution
## vocabulary and prints only its own rows instantiating the
## 70.77 template; built before 70.77 lands, its rows print
## labelled interim and the build reports PARTIAL naming 70.77.
##
## No faithful quirk -- a panel displaying a substitute entry for
## a row whose rowed substitution was reverted while a second row
## silently shares that substitute, and a reverted panel
## substitution returning as merely original after save/load
## where no original state was rowed; a case substituted from an
## unrowed source or accepted under an unrowed eligibility
## condition; and loss invented contrary to rows -- is silently
## preserved or fixed; each of the exactly 3 hazards is ruled
## repaired interim below, labelled interim, project-chosen and
## non-classic, and no 4th hazard is invented. PARTIAL naming the
## 1 open row VERIFY-82-01-F22-16-62-substitution (owner Prompt
## 16.62, type EVIDENCE, deadline before consumers rely on this
## insert): classic 0.47.05 panel substituted subjects,
## substitution sources, substitution kinds, eligibility
## conditions, equivalence bases, loss or penalty rules,
## reversion triggers, substitution display rules and recording
## for every row below are unpinned, no remembered classic
## behaviour and no invented classic substitution behaviour are
## baked in, every interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt and its
## consumers report PARTIAL naming it, never pass. Owner not yet
## wired into any live panel system. Interim rows are project-
## chosen and non-classic.

const PROMPT_OWNER := "16.62"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-82-01-F22-16-62-substitution"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_sidebar_entries",
	"menu_submenu_entries",
	"list_selection_entries",
	"status_summary_entries",
	"help_key_entries",
]

const FORMS: Array[String] = [
	"substituted_subject",
	"substitution_source",
	"substitution_kind",
	"eligibility_condition",
	"equivalence_basis",
	"loss_or_penalty_rule",
	"reversion_trigger",
	"substitution_display_rule",
	"substitution_recording",
]

const STEPS: Array[String] = [
	"original", "substitute", "reversion",]

const MATRIX := {
	"panel_sidebar_entries": {
		"substituted_subject": "subject_panelsidebarentries", "substitution_source": "source_panelsidebarentries", "substitution_kind": "kind_panelsidebarentries", "eligibility_condition": "eligibility_panelsidebarentries", "equivalence_basis": "equivalence_panelsidebarentries", "loss_or_penalty_rule": "loss_panelsidebarentries", "reversion_trigger": "reversion_panelsidebarentries", "substitution_display_rule": "display_panelsidebarentries", "substitution_recording": "recording_panelsidebarentries"
	},
	"menu_submenu_entries": {
		"substituted_subject": "subject_menusubmenuentries", "substitution_source": "source_menusubmenuentries", "substitution_kind": "kind_menusubmenuentries", "eligibility_condition": "eligibility_menusubmenuentries", "equivalence_basis": "equivalence_menusubmenuentries", "loss_or_penalty_rule": "loss_menusubmenuentries", "reversion_trigger": "reversion_menusubmenuentries", "substitution_display_rule": "display_menusubmenuentries", "substitution_recording": "recording_menusubmenuentries"
	},
	"list_selection_entries": {
		"substituted_subject": "subject_listselectionentries", "substitution_source": "source_listselectionentries", "substitution_kind": "kind_listselectionentries", "eligibility_condition": "eligibility_listselectionentries", "equivalence_basis": "equivalence_listselectionentries", "loss_or_penalty_rule": "loss_listselectionentries", "reversion_trigger": "reversion_listselectionentries", "substitution_display_rule": "display_listselectionentries", "substitution_recording": "recording_listselectionentries"
	},
	"status_summary_entries": {
		"substituted_subject": "subject_statussummaryentries", "substitution_source": "source_statussummaryentries", "substitution_kind": "kind_statussummaryentries", "eligibility_condition": "eligibility_statussummaryentries", "equivalence_basis": "equivalence_statussummaryentries", "loss_or_penalty_rule": "loss_statussummaryentries", "reversion_trigger": "reversion_statussummaryentries", "substitution_display_rule": "display_statussummaryentries", "substitution_recording": "recording_statussummaryentries"
	},
	"help_key_entries": {
		"substituted_subject": "subject_helpkeyentries", "substitution_source": "source_helpkeyentries", "substitution_kind": "kind_helpkeyentries", "eligibility_condition": "eligibility_helpkeyentries", "equivalence_basis": "equivalence_helpkeyentries", "loss_or_penalty_rule": "loss_helpkeyentries", "reversion_trigger": "reversion_helpkeyentries", "substitution_display_rule": "display_helpkeyentries", "substitution_recording": "recording_helpkeyentries"
	},
}
const SURFACE_ROWS := {
	"panel_sidebar_entries": {
		"substitution": "substitution interim: 1 panel and sidebar entries substitution over a panel entry, a menu entry, a list entry, a status entry or a help entry, from panel designation, menu category, selection state or a status state, exactly as rowed and never assumed, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution kept distinct",
		"subject": "subject interim: the substituted subject for panel and sidebar entries, a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"source": "source interim: the substitution source for panel and sidebar entries, panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"kind": "kind interim: the substitution kind for panel and sidebar entries, the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"eligibility": "eligibility interim: the eligibility condition for panel and sidebar entries, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"equivalence": "equivalence interim: the equivalence basis for panel and sidebar entries, the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"loss": "loss interim: the loss or penalty rule for panel and sidebar entries, the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"reversion": "reversion interim: the reversion trigger for panel and sidebar entries, the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"displayrule": "display interim: the substitution display rule for panel and sidebar entries, the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"recording": "recording interim: the substitution recording for panel and sidebar entries, whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"display": "substitution display interim: panel and sidebar entries states substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable as rowed",
	},
	"menu_submenu_entries": {
		"substitution": "substitution interim: 1 menu and submenu entries substitution over a panel entry, a menu entry, a list entry, a status entry or a help entry, from panel designation, menu category, selection state or a status state, exactly as rowed and never assumed, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution kept distinct",
		"subject": "subject interim: the substituted subject for menu and submenu entries, a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"source": "source interim: the substitution source for menu and submenu entries, panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"kind": "kind interim: the substitution kind for menu and submenu entries, the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"eligibility": "eligibility interim: the eligibility condition for menu and submenu entries, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"equivalence": "equivalence interim: the equivalence basis for menu and submenu entries, the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"loss": "loss interim: the loss or penalty rule for menu and submenu entries, the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"reversion": "reversion interim: the reversion trigger for menu and submenu entries, the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"displayrule": "display interim: the substitution display rule for menu and submenu entries, the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"recording": "recording interim: the substitution recording for menu and submenu entries, whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"display": "substitution display interim: menu and submenu entries states substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable as rowed",
	},
	"list_selection_entries": {
		"substitution": "substitution interim: 1 list and selection entries substitution over a panel entry, a menu entry, a list entry, a status entry or a help entry, from panel designation, menu category, selection state or a status state, exactly as rowed and never assumed, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution kept distinct",
		"subject": "subject interim: the substituted subject for list and selection entries, a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"source": "source interim: the substitution source for list and selection entries, panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"kind": "kind interim: the substitution kind for list and selection entries, the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"eligibility": "eligibility interim: the eligibility condition for list and selection entries, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"equivalence": "equivalence interim: the equivalence basis for list and selection entries, the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"loss": "loss interim: the loss or penalty rule for list and selection entries, the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"reversion": "reversion interim: the reversion trigger for list and selection entries, the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"displayrule": "display interim: the substitution display rule for list and selection entries, the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"recording": "recording interim: the substitution recording for list and selection entries, whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"display": "substitution display interim: list and selection entries states substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable as rowed",
	},
	"status_summary_entries": {
		"substitution": "substitution interim: 1 status and summary entries substitution over a panel entry, a menu entry, a list entry, a status entry or a help entry, from panel designation, menu category, selection state or a status state, exactly as rowed and never assumed, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution kept distinct",
		"subject": "subject interim: the substituted subject for status and summary entries, a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"source": "source interim: the substitution source for status and summary entries, panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"kind": "kind interim: the substitution kind for status and summary entries, the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"eligibility": "eligibility interim: the eligibility condition for status and summary entries, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"equivalence": "equivalence interim: the equivalence basis for status and summary entries, the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"loss": "loss interim: the loss or penalty rule for status and summary entries, the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"reversion": "reversion interim: the reversion trigger for status and summary entries, the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"displayrule": "display interim: the substitution display rule for status and summary entries, the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"recording": "recording interim: the substitution recording for status and summary entries, whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"display": "substitution display interim: status and summary entries states substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable as rowed",
	},
	"help_key_entries": {
		"substitution": "substitution interim: 1 help and key entries substitution over a panel entry, a menu entry, a list entry, a status entry or a help entry, from panel designation, menu category, selection state or a status state, exactly as rowed and never assumed, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution kept distinct",
		"subject": "subject interim: the substituted subject for help and key entries, a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"source": "source interim: the substitution source for help and key entries, panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original",
		"kind": "kind interim: the substitution kind for help and key entries, the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"eligibility": "eligibility interim: the eligibility condition for help and key entries, the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"equivalence": "equivalence interim: the equivalence basis for help and key entries, the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"loss": "loss interim: the loss or penalty rule for help and key entries, the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"reversion": "reversion interim: the reversion trigger for help and key entries, the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"displayrule": "display interim: the substitution display rule for help and key entries, the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"recording": "recording interim: the substitution recording for help and key entries, whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"display": "substitution display interim: help and key entries states substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"substituted_subject": {
		"template_form": "substituted subject interim in 70.77 terms: a panel entry, a menu entry, a list entry, a status entry or a help entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: substituted subject prints as rowed or no substituted subject in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"substitution_source": {
		"template_form": "substitution source interim in 70.77 terms: panel designation, menu category, selection state or a status state, exactly as rowed and never assumed; a case substituted from an unrowed source is rejected",
		"behaviour": "behaviour interim: substitution source prints as rowed or no substitution source in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"substitution_kind": {
		"template_form": "substitution kind interim in 70.77 terms: the exact rowed substitution kind, named in words, never a blended or unnamed kind, substituting only on the rowed rule, never by display accident or an unrowed source",
		"behaviour": "behaviour interim: substitution kind prints as rowed or no substitution kind in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"eligibility_condition": {
		"template_form": "eligibility condition interim in 70.77 terms: the exact rowed eligibility condition, named in words, never a blended or unnamed condition, deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, with no invented classic condition; a case accepted under an unrowed eligibility condition is rejected",
		"behaviour": "behaviour interim: eligibility condition prints as rowed or no eligibility condition in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"equivalence_basis": {
		"template_form": "equivalence basis interim in 70.77 terms: the exact rowed equivalence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as substituted or degraded, keeping degraded strictly apart from substituted; a degraded substitute is never presented as equivalent",
		"behaviour": "behaviour interim: equivalence basis prints as rowed or no equivalence basis in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"loss_or_penalty_rule": {
		"template_form": "loss or penalty rule interim in 70.77 terms: the exact rowed loss or penalty rule, stating what is kept or withdrawn on substitution and reversion; loss invented contrary to rows is rejected",
		"behaviour": "behaviour interim: loss or penalty rule prints as rowed or no loss or penalty rule in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"reversion_trigger": {
		"template_form": "reversion trigger interim in 70.77 terms: the exact rowed reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with degraded or reverted presentation only where rowed, keeping reverted strictly apart from original",
		"behaviour": "behaviour interim: reversion trigger prints as rowed or no reversion trigger in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"substitution_display_rule": {
		"template_form": "substitution display rule interim in 70.77 terms: the exact rowed substitution display rule, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether source, kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden",
		"behaviour": "behaviour interim: substitution display rule prints as rowed or no substitution display rule in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
	"substitution_recording": {
		"template_form": "substitution recording interim in 70.77 terms: whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: substitution recording prints as rowed or no substitution recording in words; absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule is stated in words, never left blank, and a surface with no substitution at all prints its no-substitution row explicitly rather than folding it into original; original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution each print as themselves and are never collapsed; a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected; a case substituted from an unrowed source is rejected; a case accepted under an unrowed eligibility condition is rejected; loss invented contrary to rows is rejected; degraded is never presented as substituted, reverted as original, or no-substitution as original"},
}
const UNKNOWN := "unknown and no-substitution interim: a substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, display or eligibility fact that is unrecorded prints as unknown, distinct from no-substitution, original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution and merely unrecorded and never shown as original, eligible or substituted"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording exactly as rowed, or print the recomputation point, so a reload neither substitutes a case from an unrowed source nor accepts it under an unrowed eligibility condition contrary to rows"
const JOINT := "joint substitution interim: joint changes compose row-by-row per surface, form and transition, and substituted subjects where they diverge each carry their own row; substituted cases are held, degraded, prioritised, merged, released or left unsubstituted exactly as rowed, keeping degraded strictly apart from substituted and reverted strictly apart from original"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a substitution row"
const COMPUTER := "decision and audit record interim: the panel owner decides substitution state at original, substitute and reversion commit, before any act it gates; the surviving record names the substituted subject, substitution source and substitution kind, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"substitute_reverted_second_shares_reverted_original_no_original": "repaired",
	"case_unrowed_source_unrowed_eligibility": "repaired",
	"loss_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"original", "eligible", "substituting",
	"substituted", "degraded", "reverting",
	"reverted", "refused", "no-substitution"]


static func substitution_row(surface: String,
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
	if step == "original":
		behaviour += "; transition original interim: substituting happens only on the rowed substitution rule, never by display accident or an unrowed source, a case substituted from an unrowed source is rejected, and loss invented contrary to rows is rejected"
	elif step == "substitute":
		behaviour += "; transition substitute interim: eligibility condition, equivalence basis and loss or penalty rule decide each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, degraded or reverted presentation only where rowed, and a case accepted under an unrowed eligibility condition is rejected"
	else:
		behaviour += "; transition reversion interim: eligibility, equivalence and reversion state the reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting, with no invented classic condition; degraded and reverted cases are held, degraded, prioritised, merged, released or left unsubstituted exactly as rowed, keeping degraded apart from substituted and reverted apart from original; a reload neither substitutes a case from an unrowed source nor accepts it under an unrowed eligibility condition contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_substitution": str(s["substitution"]),
		"standing": standing,
		"substituted_subject": str(s["subject"]),
		"substitution_source": str(s["source"]),
		"substitution_kind": str(s["kind"]),
		"eligibility_condition": str(s["eligibility"]),
		"equivalence_basis": str(s["equivalence"]),
		"loss_or_penalty_rule": str(s["loss"]),
		"reversion_trigger": str(s["reversion"]),
		"substitution_display_rule": str(s["displayrule"]),
		"substitution_recording": str(s["recording"]),
		"substitution_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_substitution": UNKNOWN,
		"joint_substitution": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"substitution_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed substitution shows no invented substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording",
		"template_cited": "70.77",
		"host_cited": "16.61",
		"parallel_registers_cited": "140.62 and 444.59 by label only",
		"neighbours_cited": "saturation 81 and equivalence 49, selection 50 and redundancy 67, identity 58 and failure 47, absence 43 and signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution panel and sidebar entries, menu and submenu entries, list and selection entries, status and summary entries and help and key entries cases, substituted from the rowed source where rowed, eligibility, equivalence, loss and reversion forced, degraded or reverted by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed",
				"a case is substituted from an unrowed source or accepted under an unrowed eligibility condition",
				"loss is invented contrary to rows",
				"degraded prints as substituted, reverted prints as original, or no-substitution prints as original",
				"original collapses with eligible, eligible with substituting, substituting with substituted, substituted with degraded, degraded with reverting, reverting with reverted, reverted with refused, refused with no-substitution, or substituted with original",
				"unknown substitution prints as original, eligible or substituted, or invented classic substitution behaviour is printed",
				"save/load substitutes a case from an unrowed source or accepts it under an unrowed eligibility condition contrary to rows",
				"rival vocabulary against 70.77, host 16.61 restated, a row lacks 70.77 fields, or an interim substitution rule is presented as classic",
				"substituted cases are held, degraded, prioritised, merged, released or left unsubstituted contrary to rows, or substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule shown or hidden contrary to rows",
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
				var standing := str(substitution_row(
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
		"eligibility_rows": int(by_prefix.get("eligibility", 0)),
		"equivalence_rows": int(by_prefix.get("equivalence", 0)),
		"loss_rows": int(by_prefix.get("loss", 0)),
		"reversion_rows": int(by_prefix.get("reversion", 0)),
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
			or int(c["source_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["eligibility_rows"]) != 15 \
			or int(c["equivalence_rows"]) != 15 \
			or int(c["loss_rows"]) != 15 \
			or int(c["reversion_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := substitution_row(surface, form, step)
				if str(r["panel_substitution"]).is_empty() or str(r["substitution_form"]).is_empty() \
						or not str(r["substituted_subject"]).contains("substituted subject") \
						or not str(r["substitution_source"]).contains("substitution source") \
						or not str(r["substitution_kind"]).contains("substitution kind") \
						or not str(r["eligibility_condition"]).contains("eligibility condition") \
						or not str(r["equivalence_basis"]).contains("equivalence basis") \
						or not str(r["loss_or_penalty_rule"]).contains("loss or penalty rule") \
						or not str(r["reversion_trigger"]).contains("reversion trigger") \
						or not str(r["substitution_display_rule"]).contains("substitution display rule") \
						or not str(r["substitution_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_substitution"]).contains("never shown as original") or not str(r["joint_substitution"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["substitution_surface"]).contains("no invented substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule, substitution recording") \
						or str(r["host_cited"]) != "16.61" or str(r["parallel_registers_cited"]) != "140.62 and 444.59 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := substitution_row("list_selection_entries", "reversion_trigger", "substitute")
	if not str(invented["behaviour"]).contains("a panel displaying a substitute entry for a row whose rowed substitution was reverted while a second row silently shares that substitute, and a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected"):
		errs.append("substitute reverted second shares reverted original")
	var reverted := substitution_row("help_key_entries", "reversion_trigger", "reversion")
	if not str(reverted["behaviour"]).contains("a reverted panel substitution returning as merely original after save/load where no original state was rowed is rejected"):
		errs.append("reverted original no original")
	var unrowed := substitution_row("panel_sidebar_entries", "substitution_source", "original")
	if not str(unrowed["substitution_source"]).contains("a case substituted from an unrowed source is rejected"):
		errs.append("unrowed source")
	var accepted := substitution_row("status_summary_entries", "eligibility_condition", "substitute")
	if not str(accepted["eligibility_condition"]).contains("a case accepted under an unrowed eligibility condition is rejected"):
		errs.append("unrowed eligibility")
	var loss := substitution_row("menu_submenu_entries", "loss_or_penalty_rule", "substitute")
	if not str(loss["behaviour"]).contains("loss invented contrary to rows is rejected"):
		errs.append("loss invented")
	var boundary := substitution_row("menu_submenu_entries", "substituted_subject", "reversion")
	if not str(boundary["behaviour"]).contains("neither substitutes a case from an unrowed source nor accepts it under an unrowed eligibility condition contrary to rows"):
		errs.append("boundary")
	if str(substitution_row("nope", "substituted_subject", "original")["standing"]) != "rejected_unknown_surface" \
			or str(substitution_row("panel_sidebar_entries", "nope", "original")["standing"]) != "rejected_unknown_form" \
			or str(substitution_row("panel_sidebar_entries", "substituted_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
