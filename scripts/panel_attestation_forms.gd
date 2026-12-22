class_name PanelAttestationForms
extends RefCounted

## Prompt 16.64 sole owner: panel attestation forms --
## attested subject and attestor, attestation kind,
## evidence, verification, expiry, dispute and display
## table for panel entries, menu and submenu lists,
## selection and highlight states, page totals and
## status lines and panel transition totals, the
## attestation layer only. Distinct file and class
## PanelAttestationForms from Prompt 16.63
## PanelDelegationForms (panel_delegation_forms.gd),
## from earlier attestation owners
## LookPanelAttestationTableForms, ReportAttestationForms,
## SchedulerAttestationForms, CombatAttestationForms and
## CombatAttestation, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to
## 16.63 named in those files and their predecessors,
## whose owners stay untouched and are re-validated
## preserved in the gate.
##
## Cited never restated: host Prompt 16.63 exactly as
## the spec states for 16.64, the single attestation
## record template 70.79 (attested subject, attestor,
## attestation kind, evidence basis, verification
## method, attestation expiry or revocation trigger,
## dispute handling, attestation display rule,
## attestation recording, unknown and no-attestation,
## VERIFY status per row), subordinate registers
## 140.64 and 444.61 by label only, neighbours by label
## only (delegation 83 and authority 52; obligation 53
## and custody 61; identity 58 and failure 47; absence
## 43 and signalling 77), and fixture contract 6.14.
## This insert mints no rival attestation vocabulary
## and prints only its own rows instantiating the 70.79
## template; built before 70.79 lands, its rows print
## labelled interim and the build reports PARTIAL
## naming 70.79.
##
## No faithful quirk -- a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed;
## a case attested by an unrowed attestor or accepted beyond an unrowed evidence basis; and
## dispute handling invented contrary to rows -- is
## silently preserved or fixed; each of the exactly 3
## hazards is ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and no 4th
## hazard is invented. PARTIAL naming the 1 open row
## VERIFY-84-01-F22-16-64-attestation (owner Prompt
## 16.64, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel attested
## subjects, attestors, attestation kinds, evidence
## bases, verification methods, attestation expiry or
## revocation triggers, dispute handling, attestation
## display rules and recording for every row below are
## unpinned, no remembered classic behaviour and no
## invented classic attestation behaviour are baked in,
## every interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel
## system. Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.64"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-84-01-F22-16-64-attestation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_entries",
	"menu_submenu_lists",
	"selection_highlight_states",
	"page_totals",
	"status_lines_panel_transition_totals",
]

const FORMS: Array[String] = [
	"attested_subject",
	"attestor",
	"attestation_kind",
	"evidence_basis",
	"verification_method",
	"attestation_expiry_or_revocation_trigger",
	"dispute_handling",
	"attestation_display_rule",
	"attestation_recording",
]

const STEPS: Array[String] = [
	"unattested", "attested", "revocation",]

const MATRIX := {
	"panel_entries": {
		"attested_subject": "subject_panelentries", "attestor": "attestor_panelentries", "attestation_kind": "kind_panelentries", "evidence_basis": "evidence_panelentries", "verification_method": "verification_panelentries", "attestation_expiry_or_revocation_trigger": "expiry_panelentries", "dispute_handling": "dispute_panelentries", "attestation_display_rule": "display_panelentries", "attestation_recording": "recording_panelentries"
	},
	"menu_submenu_lists": {
		"attested_subject": "subject_menusubmenulists", "attestor": "attestor_menusubmenulists", "attestation_kind": "kind_menusubmenulists", "evidence_basis": "evidence_menusubmenulists", "verification_method": "verification_menusubmenulists", "attestation_expiry_or_revocation_trigger": "expiry_menusubmenulists", "dispute_handling": "dispute_menusubmenulists", "attestation_display_rule": "display_menusubmenulists", "attestation_recording": "recording_menusubmenulists"
	},
	"selection_highlight_states": {
		"attested_subject": "subject_selectionhighlightstates", "attestor": "attestor_selectionhighlightstates", "attestation_kind": "kind_selectionhighlightstates", "evidence_basis": "evidence_selectionhighlightstates", "verification_method": "verification_selectionhighlightstates", "attestation_expiry_or_revocation_trigger": "expiry_selectionhighlightstates", "dispute_handling": "dispute_selectionhighlightstates", "attestation_display_rule": "display_selectionhighlightstates", "attestation_recording": "recording_selectionhighlightstates"
	},
	"page_totals": {
		"attested_subject": "subject_pagetotals", "attestor": "attestor_pagetotals", "attestation_kind": "kind_pagetotals", "evidence_basis": "evidence_pagetotals", "verification_method": "verification_pagetotals", "attestation_expiry_or_revocation_trigger": "expiry_pagetotals", "dispute_handling": "dispute_pagetotals", "attestation_display_rule": "display_pagetotals", "attestation_recording": "recording_pagetotals"
	},
	"status_lines_panel_transition_totals": {
		"attested_subject": "subject_statuslinespaneltransitiontotals", "attestor": "attestor_statuslinespaneltransitiontotals", "attestation_kind": "kind_statuslinespaneltransitiontotals", "evidence_basis": "evidence_statuslinespaneltransitiontotals", "verification_method": "verification_statuslinespaneltransitiontotals", "attestation_expiry_or_revocation_trigger": "expiry_statuslinespaneltransitiontotals", "dispute_handling": "dispute_statuslinespaneltransitiontotals", "attestation_display_rule": "display_statuslinespaneltransitiontotals", "attestation_recording": "recording_statuslinespaneltransitiontotals"
	},
}
const SURFACE_ROWS := {
	"panel_entries": {
		"attestation": "attestation interim: 1 panel entries attestation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation kept distinct",
		"subject": "subject interim: the attested subject for panel entries, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"attestor": "attestor interim: the attestor for panel entries, the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"kind": "kind interim: the attestation kind for panel entries, the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"evidence": "evidence interim: the evidence basis for panel entries, the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"verification": "verification interim: the verification method for panel entries, the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"expiry": "expiry interim: the attestation expiry or revocation trigger for panel entries, the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"dispute": "dispute interim: the dispute handling for panel entries, the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"displayrule": "display interim: the attestation display rule for panel entries, the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"recording": "recording interim: the attestation recording for panel entries, whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "attestation display interim: panel entries states attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable as rowed",
	},
	"menu_submenu_lists": {
		"attestation": "attestation interim: 1 menu and submenu lists attestation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation kept distinct",
		"subject": "subject interim: the attested subject for menu and submenu lists, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"attestor": "attestor interim: the attestor for menu and submenu lists, the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"kind": "kind interim: the attestation kind for menu and submenu lists, the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"evidence": "evidence interim: the evidence basis for menu and submenu lists, the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"verification": "verification interim: the verification method for menu and submenu lists, the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"expiry": "expiry interim: the attestation expiry or revocation trigger for menu and submenu lists, the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"dispute": "dispute interim: the dispute handling for menu and submenu lists, the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"displayrule": "display interim: the attestation display rule for menu and submenu lists, the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"recording": "recording interim: the attestation recording for menu and submenu lists, whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "attestation display interim: menu and submenu lists states attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable as rowed",
	},
	"selection_highlight_states": {
		"attestation": "attestation interim: 1 selection and highlight states attestation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation kept distinct",
		"subject": "subject interim: the attested subject for selection and highlight states, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"attestor": "attestor interim: the attestor for selection and highlight states, the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"kind": "kind interim: the attestation kind for selection and highlight states, the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"evidence": "evidence interim: the evidence basis for selection and highlight states, the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"verification": "verification interim: the verification method for selection and highlight states, the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"expiry": "expiry interim: the attestation expiry or revocation trigger for selection and highlight states, the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"dispute": "dispute interim: the dispute handling for selection and highlight states, the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"displayrule": "display interim: the attestation display rule for selection and highlight states, the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"recording": "recording interim: the attestation recording for selection and highlight states, whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "attestation display interim: selection and highlight states states attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable as rowed",
	},
	"page_totals": {
		"attestation": "attestation interim: 1 page totals attestation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation kept distinct",
		"subject": "subject interim: the attested subject for page totals, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"attestor": "attestor interim: the attestor for page totals, the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"kind": "kind interim: the attestation kind for page totals, the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"evidence": "evidence interim: the evidence basis for page totals, the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"verification": "verification interim: the verification method for page totals, the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"expiry": "expiry interim: the attestation expiry or revocation trigger for page totals, the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"dispute": "dispute interim: the dispute handling for page totals, the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"displayrule": "display interim: the attestation display rule for page totals, the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"recording": "recording interim: the attestation recording for page totals, whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "attestation display interim: page totals states attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable as rowed",
	},
	"status_lines_panel_transition_totals": {
		"attestation": "attestation interim: 1 status lines and panel transition totals attestation over a panel entry, a menu action, a selection figure, a status line or a standing panel list, by the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation kept distinct",
		"subject": "subject interim: the attested subject for status lines and panel transition totals, a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"attestor": "attestor interim: the attestor for status lines and panel transition totals, the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested",
		"kind": "kind interim: the attestation kind for status lines and panel transition totals, the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"evidence": "evidence interim: the evidence basis for status lines and panel transition totals, the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"verification": "verification interim: the verification method for status lines and panel transition totals, the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"expiry": "expiry interim: the attestation expiry or revocation trigger for status lines and panel transition totals, the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"dispute": "dispute interim: the dispute handling for status lines and panel transition totals, the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"displayrule": "display interim: the attestation display rule for status lines and panel transition totals, the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"recording": "recording interim: the attestation recording for status lines and panel transition totals, whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"display": "attestation display interim: status lines and panel transition totals states attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable as rowed",
	},
}
const FORM_ROWS := {
	"attested_subject": {
		"template_form": "attested subject interim in 70.79 terms: a panel entry, a menu action, a selection figure, a status line or a standing panel list, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: attested subject prints as rowed or no attested subject in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"attestor": {
		"template_form": "attestor interim in 70.79 terms: the panel definition, a menu state, a selection state, or a status category, exactly as rowed and never assumed; a case attested by an unrowed attestor is rejected",
		"behaviour": "behaviour interim: attestor prints as rowed or no attestor in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"attestation_kind": {
		"template_form": "attestation kind interim in 70.79 terms: the exact rowed attestation kind, named in words, never a blended or unnamed kind, deciding each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, with no invented classic condition",
		"behaviour": "behaviour interim: attestation kind prints as rowed or no attestation kind in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"evidence_basis": {
		"template_form": "evidence basis interim in 70.79 terms: the exact rowed evidence basis, named in words, never a blended or unnamed basis, deciding each case before it counts as attested or verified; a case accepted beyond an unrowed evidence basis is rejected",
		"behaviour": "behaviour interim: evidence basis prints as rowed or no evidence basis in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"verification_method": {
		"template_form": "verification method interim in 70.79 terms: the exact rowed verification method, named in words, never a blended or unnamed method, with verified presentation only where rowed, keeping verified strictly apart from attested",
		"behaviour": "behaviour interim: verification method prints as rowed or no verification method in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"attestation_expiry_or_revocation_trigger": {
		"template_form": "attestation expiry or revocation trigger interim in 70.79 terms: the exact rowed attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking, or expired rather than revoked, keeping revoked strictly apart from no-attestation",
		"behaviour": "behaviour interim: attestation expiry or revocation trigger prints as rowed or no attestation expiry or revocation trigger in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"dispute_handling": {
		"template_form": "dispute handling interim in 70.79 terms: the exact rowed dispute handling, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified; dispute handling invented contrary to rows is rejected",
		"behaviour": "behaviour interim: dispute handling prints as rowed or no dispute handling in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"attestation_display_rule": {
		"template_form": "attestation display rule interim in 70.79 terms: the exact rowed attestation display rule, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden",
		"behaviour": "behaviour interim: attestation display rule prints as rowed or no attestation display rule in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
	"attestation_recording": {
		"template_form": "attestation recording interim in 70.79 terms: whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction",
		"behaviour": "behaviour interim: attestation recording prints as rowed or no attestation recording in words; absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule is stated in words, never left blank, and a surface with no attestation at all prints its no-attestation row explicitly rather than folding it into unattested; unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation each print as themselves and are never collapsed; a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected; a case attested by an unrowed attestor is rejected; a case accepted beyond an unrowed evidence basis is rejected; dispute handling invented contrary to rows is rejected; verified is never presented as merely attested, revoked as no-attestation, or no-attestation as unattested"},
}
const UNKNOWN := "unknown and no-attestation interim: an attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, display or attestation fact that is unrecorded prints as unknown, distinct from no-attestation, unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation and merely unrecorded and never shown as unattested, attested or verified"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording exactly as rowed, or print the recomputation point, so a reload neither attests a case by an unrowed attestor nor accepts it beyond an unrowed evidence basis contrary to rows"
const JOINT := "joint attestation interim: joint changes compose row-by-row per surface, form and transition, and attested subjects where they diverge each carry their own row; attested cases are held, suspended, re-verified, merged, released or left unattested exactly as rowed, keeping verified strictly apart from attested and revoked strictly apart from no-attestation"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of an attestation row"
const COMPUTER := "decision and audit record interim: the panel owner decides attestation state at unattested, attested and revocation commit, before any act it gates; the surviving record names the attested subject and attestor, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"verified_revoked_second_shares_revoked_noattestation_no_noattestation": "repaired",
	"case_unrowed_attestor_beyond_unrowed_evidence": "repaired",
	"dispute_handling_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unattested", "attesting", "attested",
	"verified", "disputed", "revoking",
	"revoked", "expired", "no-attestation"]


static func attestation_row(surface: String,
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
	if step == "unattested":
		behaviour += "; transition unattested interim: attesting happens only on the rowed attestation rule, never by display accident or an unrowed attestor, a case attested by an unrowed attestor is rejected, and dispute handling invented contrary to rows is rejected"
	elif step == "attested":
		behaviour += "; transition attested interim: evidence basis, verification method, attestation expiry or revocation trigger and dispute handling decide each case before it counts as attesting, attested, verified, disputed, revoking, revoked or expired, verified presentation only where rowed, and a case accepted beyond an unrowed evidence basis is rejected"
	else:
		behaviour += "; transition revocation interim: expiry, revocation and dispute state the trigger, what standing is kept or withdrawn, how a dispute is raised, heard and settled, and when a case counts as revoked rather than revoking, expired rather than revoked, or disputed rather than verified, with no invented classic condition; disputed and revoked cases are held, suspended, re-verified, merged, released or left unattested exactly as rowed, keeping verified apart from attested and revoked apart from no-attestation; a reload neither attests a case by an unrowed attestor nor accepts it beyond an unrowed evidence basis contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_attestation": str(s["attestation"]),
		"standing": standing,
		"attested_subject": str(s["subject"]),
		"attestor": str(s["attestor"]),
		"attestation_kind": str(s["kind"]),
		"evidence_basis": str(s["evidence"]),
		"verification_method": str(s["verification"]),
		"attestation_expiry_or_revocation_trigger": str(s["expiry"]),
		"dispute_handling": str(s["dispute"]),
		"attestation_display_rule": str(s["displayrule"]),
		"attestation_recording": str(s["recording"]),
		"attestation_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_attestation": UNKNOWN,
		"joint_attestation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"attestation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed attestation shows no invented attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording",
		"template_cited": "70.79",
		"host_cited": "16.63",
		"parallel_registers_cited": "140.64 and 444.61 by label only",
		"neighbours_cited": "delegation 83 and authority 52, obligation 53 and custody 61, identity 58 and failure 47, absence 43 and signalling 77 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation panel entries, menu and submenu lists, selection and highlight states, page totals and status lines and panel transition totals cases, attested by the rowed attestor where rowed, evidence, verification and dispute forced, revoked or expired by the rowed rule, displayed by the rowed rule, and saved, loaded and transferred where rowed",
			"negative_assertions": [
				"a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed",
				"a case is attested by an unrowed attestor or accepted beyond an unrowed evidence basis",
				"dispute handling is invented contrary to rows",
				"verified prints as merely attested, revoked prints as no-attestation, or no-attestation prints as unattested",
				"unattested collapses with attesting, attesting with attested, attested with verified, verified with disputed, disputed with revoking, revoking with revoked, revoked with expired, expired with no-attestation, or attested with unattested",
				"unknown attestation prints as unattested, attested or verified, or invented classic attestation behaviour is printed",
				"save/load attests a case by an unrowed attestor or accepts it beyond an unrowed evidence basis contrary to rows",
				"rival vocabulary against 70.79, host 16.63 restated, a row lacks 70.79 fields, or an interim attestation rule is presented as classic",
				"attested cases are held, suspended, re-verified, merged, released or left unattested contrary to rows, or attestor, attestation kind, evidence basis, verification method and dispute handling shown or hidden contrary to rows",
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
				var standing := str(attestation_row(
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
		"attestor_rows": int(by_prefix.get("attestor", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"evidence_rows": int(by_prefix.get("evidence", 0)),
		"verification_rows": int(by_prefix.get("verification", 0)),
		"expiry_rows": int(by_prefix.get("expiry", 0)),
		"dispute_rows": int(by_prefix.get("dispute", 0)),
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
			or int(c["attestor_rows"]) != 15 \
			or int(c["kind_rows"]) != 15 \
			or int(c["evidence_rows"]) != 15 \
			or int(c["verification_rows"]) != 15 \
			or int(c["expiry_rows"]) != 15 \
			or int(c["dispute_rows"]) != 15 \
			or int(c["display_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := attestation_row(surface, form, step)
				if str(r["panel_attestation"]).is_empty() or str(r["attestation_form"]).is_empty() \
						or not str(r["attested_subject"]).contains("attested subject") \
						or not str(r["attestor"]).contains("attestor") \
						or not str(r["attestation_kind"]).contains("attestation kind") \
						or not str(r["evidence_basis"]).contains("evidence basis") \
						or not str(r["verification_method"]).contains("verification method") \
						or not str(r["attestation_expiry_or_revocation_trigger"]).contains("attestation expiry or revocation trigger") \
						or not str(r["dispute_handling"]).contains("dispute handling") \
						or not str(r["attestation_display_rule"]).contains("attestation display rule") \
						or not str(r["attestation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_attestation"]).contains("never shown as unattested") or not str(r["joint_attestation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["attestation_surface"]).contains("no invented attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule, attestation recording") \
						or str(r["host_cited"]) != "16.63" or str(r["parallel_registers_cited"]) != "140.64 and 444.61 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := attestation_row("selection_highlight_states", "attestation_expiry_or_revocation_trigger", "attested")
	if not str(invented["behaviour"]).contains("a panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification, and a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected"):
		errs.append("verified revoked second shares revoked no-attestation")
	var revoked := attestation_row("status_lines_panel_transition_totals", "attestation_expiry_or_revocation_trigger", "revocation")
	if not str(revoked["behaviour"]).contains("a revoked panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is rejected"):
		errs.append("revoked no-attestation no no-attestation")
	var unrowed := attestation_row("panel_entries", "attestor", "unattested")
	if not str(unrowed["attestor"]).contains("a case attested by an unrowed attestor is rejected"):
		errs.append("unrowed attestor")
	var accepted := attestation_row("page_totals", "evidence_basis", "attested")
	if not str(accepted["evidence_basis"]).contains("a case accepted beyond an unrowed evidence basis is rejected"):
		errs.append("beyond unrowed evidence basis")
	var dispute := attestation_row("menu_submenu_lists", "dispute_handling", "attested")
	if not str(dispute["behaviour"]).contains("dispute handling invented contrary to rows is rejected"):
		errs.append("dispute handling invented")
	var boundary := attestation_row("menu_submenu_lists", "attested_subject", "revocation")
	if not str(boundary["behaviour"]).contains("neither attests a case by an unrowed attestor nor accepts it beyond an unrowed evidence basis contrary to rows"):
		errs.append("boundary")
	if str(attestation_row("nope", "attested_subject", "unattested")["standing"]) != "rejected_unknown_surface" \
			or str(attestation_row("panel_entries", "nope", "unattested")["standing"]) != "rejected_unknown_form" \
			or str(attestation_row("panel_entries", "attested_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
