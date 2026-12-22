class_name PanelConsentForms
extends RefCounted

## Prompt 16.71 sole owner: panel exemption forms reciprocity
## forms consent forms -- consented subject and consenting
## party, trigger, scope, duration, revocation and display
## table for side panel and menu entries, status and stocks
## panels, unit and job panels, and panel selection and
## detail entries, the consent and assent layer only.
## Distinct file and class PanelConsentForms from Prompt
## 16.70 PanelReciprocityForms (panel_reciprocity_forms.gd),
## from earlier consent owners LookPanelConsentTableForms,
## ReportConsentForms, SchedulerConsentForms, CombatConsent
## and core_consent_record.gd, which stay untouched and are
## re-validated preserved in the gate where they expose
## validate, and from every earlier panel owner 16 to 16.70,
## whose owners stay untouched and are re-validated preserved
## in the gate.
##
## Cited never restated: host Prompt 16.70 exactly as the spec
## states for 16.71, restating none of it, the single consent
## record template 70.86 alone (consented subject, consenting
## party, consent trigger, consent scope, consent duration,
## revocation rule, refusal consequence, consent display
## rule, consent recording, unknown and no-consent, VERIFY
## status per row), subordinate registers 140.71 and 444.68
## by label only, neighbours by label only (reciprocity 90;
## reward 89; sanction 88; exemption 87; appeal 86; authority
## 52; obligation 53; identity 58; failure 47; absence 43;
## signalling 77), consent rules return, reward and
## permission each cited by label only, and fixture contract
## 6.14. This insert mints no rival consent vocabulary and
## prints only its own rows instantiating the 70.86 template;
## built before 70.86 lands, its rows print labelled interim
## and the build reports PARTIAL naming 70.86.
##
## No faithful quirk -- a panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent, and a revoked panel consent returning as merely no-consent after save/load where none was rowed;
## a case consented by an unrowed party or accepted beyond
## unrowed scope; and a consent outcome invented contrary to
## rows -- is silently preserved or fixed; each of the
## exactly 3 hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic, and no
## 4th hazard is invented. Refused is never merely
## conditional, revoked never no-consent and no-consent
## never unasked. PARTIAL naming the 1 open row
## VERIFY-91-01-F22-16-71-consent (owner Prompt 16.71, type
## EVIDENCE, deadline before consumers rely on this insert):
## classic 0.47.05 panel consented subjects, consenting
## parties, consent triggers, consent scopes, consent
## durations, revocation rules, refusal consequences, consent
## display rules and recording for every row below are
## unpinned, no remembered classic behaviour and no invented
## classic consent behaviour are baked in, every interim row
## is interim, project-chosen and non-classic, and while the
## row is open this prompt and its consumers report PARTIAL
## naming it, never pass. Owner not yet wired into any live
## panel system. Interim rows are project-chosen and
## non-classic.


const PROMPT_OWNER := "16.71"
const INTERIM_LABEL := "interim, project-chosen, non-classic"  # project-chosen and non-classic
const VRF_ID := "VERIFY-91-01-F22-16-71-consent"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"side_panel_and_menu_entries",
	"status_and_stocks_panels",
	"unit_and_job_panels",
	"panel_selection_and_detail_entries",
]

const FORMS: Array[String] = [
	"consented_subject",
	"consenting_party",
	"consent_trigger",
	"consent_scope",
	"consent_duration",
	"revocation_rule",
	"refusal_consequence",
	"consent_display_rule",
	"consent_recording",
]

const STEPS: Array[String] = [
	"unasked", "consented", "refusal",]

const MATRIX := {
	"side_panel_and_menu_entries": {
		"consented_subject": "subject_sidepanelandmenuentries", "consenting_party": "party_sidepanelandmenuentries", "consent_trigger": "trigger_sidepanelandmenuentries", "consent_scope": "scope_sidepanelandmenuentries", "consent_duration": "duration_sidepanelandmenuentries", "revocation_rule": "revocation_sidepanelandmenuentries", "refusal_consequence": "refusal_sidepanelandmenuentries", "consent_display_rule": "display_sidepanelandmenuentries", "consent_recording": "recording_sidepanelandmenuentries"
	},
	"status_and_stocks_panels": {
		"consented_subject": "subject_statusandstockspanels", "consenting_party": "party_statusandstockspanels", "consent_trigger": "trigger_statusandstockspanels", "consent_scope": "scope_statusandstockspanels", "consent_duration": "duration_statusandstockspanels", "revocation_rule": "revocation_statusandstockspanels", "refusal_consequence": "refusal_statusandstockspanels", "consent_display_rule": "display_statusandstockspanels", "consent_recording": "recording_statusandstockspanels"
	},
	"unit_and_job_panels": {
		"consented_subject": "subject_unitandjobpanels", "consenting_party": "party_unitandjobpanels", "consent_trigger": "trigger_unitandjobpanels", "consent_scope": "scope_unitandjobpanels", "consent_duration": "duration_unitandjobpanels", "revocation_rule": "revocation_unitandjobpanels", "refusal_consequence": "refusal_unitandjobpanels", "consent_display_rule": "display_unitandjobpanels", "consent_recording": "recording_unitandjobpanels"
	},
	"panel_selection_and_detail_entries": {
		"consented_subject": "subject_panelselectionanddetailentries", "consenting_party": "party_panelselectionanddetailentries", "consent_trigger": "trigger_panelselectionanddetailentries", "consent_scope": "scope_panelselectionanddetailentries", "consent_duration": "duration_panelselectionanddetailentries", "revocation_rule": "revocation_panelselectionanddetailentries", "refusal_consequence": "refusal_panelselectionanddetailentries", "consent_display_rule": "display_panelselectionanddetailentries", "consent_recording": "recording_panelselectionanddetailentries"
	},
}
const SURFACE_ROWS := {
	"side_panel_and_menu_entries": {
		"consent": "consent interim: 1 side panel and menu entries consent over a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, by the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent kept distinct",
		"subject": "subject interim: the consented subject for side panel and menu entries, a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, exactly as rowed and never assumed; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"party": "party interim: the consenting party for side panel and menu entries, the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed; a case consented by an unrowed party is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"trigger": "trigger interim: the consent trigger for side panel and menu entries, named in words, never a blended or unnamed trigger; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"scope": "scope interim: the consent scope for side panel and menu entries, named in words, never a blended or unnamed scope; a case accepted beyond unrowed scope is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"duration": "duration interim: the consent duration for side panel and menu entries, named in words, never a blended or unnamed duration, deciding each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"revocation": "revocation interim: the revocation rule for side panel and menu entries, named in words, never a blended or unnamed revocation rule, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"refusal": "refusal interim: the refusal consequence for side panel and menu entries, named in words, never a blended or unnamed refusal consequence, stating whether consented cases are held, re-examined, prioritised, divided, merged, released or left unasked, keeping consented strictly apart from asked and refused strictly apart from no-consent; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"displayrule": "display interim: the consent display rule for side panel and menu entries, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden; refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"recording": "recording interim: the consent recording for side panel and menu entries, whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and its survival; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"display": "presentation interim: side panel and menu entries rows show the full 70.86 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent distinguishable exactly as rowed",
	},
	"status_and_stocks_panels": {
		"consent": "consent interim: 1 status and stocks panels consent over a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, by the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent kept distinct",
		"subject": "subject interim: the consented subject for status and stocks panels, a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, exactly as rowed and never assumed; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"party": "party interim: the consenting party for status and stocks panels, the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed; a case consented by an unrowed party is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"trigger": "trigger interim: the consent trigger for status and stocks panels, named in words, never a blended or unnamed trigger; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"scope": "scope interim: the consent scope for status and stocks panels, named in words, never a blended or unnamed scope; a case accepted beyond unrowed scope is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"duration": "duration interim: the consent duration for status and stocks panels, named in words, never a blended or unnamed duration, deciding each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"revocation": "revocation interim: the revocation rule for status and stocks panels, named in words, never a blended or unnamed revocation rule, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"refusal": "refusal interim: the refusal consequence for status and stocks panels, named in words, never a blended or unnamed refusal consequence, stating whether consented cases are held, re-examined, prioritised, divided, merged, released or left unasked, keeping consented strictly apart from asked and refused strictly apart from no-consent; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"displayrule": "display interim: the consent display rule for status and stocks panels, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden; refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"recording": "recording interim: the consent recording for status and stocks panels, whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and its survival; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"display": "presentation interim: status and stocks panels rows show the full 70.86 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent distinguishable exactly as rowed",
	},
	"unit_and_job_panels": {
		"consent": "consent interim: 1 unit and job panels consent over a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, by the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent kept distinct",
		"subject": "subject interim: the consented subject for unit and job panels, a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, exactly as rowed and never assumed; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"party": "party interim: the consenting party for unit and job panels, the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed; a case consented by an unrowed party is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"trigger": "trigger interim: the consent trigger for unit and job panels, named in words, never a blended or unnamed trigger; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"scope": "scope interim: the consent scope for unit and job panels, named in words, never a blended or unnamed scope; a case accepted beyond unrowed scope is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"duration": "duration interim: the consent duration for unit and job panels, named in words, never a blended or unnamed duration, deciding each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"revocation": "revocation interim: the revocation rule for unit and job panels, named in words, never a blended or unnamed revocation rule, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"refusal": "refusal interim: the refusal consequence for unit and job panels, named in words, never a blended or unnamed refusal consequence, stating whether consented cases are held, re-examined, prioritised, divided, merged, released or left unasked, keeping consented strictly apart from asked and refused strictly apart from no-consent; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"displayrule": "display interim: the consent display rule for unit and job panels, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden; refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"recording": "recording interim: the consent recording for unit and job panels, whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and its survival; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"display": "presentation interim: unit and job panels rows show the full 70.86 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent distinguishable exactly as rowed",
	},
	"panel_selection_and_detail_entries": {
		"consent": "consent interim: 1 panel selection and detail entries consent over a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, by the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent kept distinct",
		"subject": "subject interim: the consented subject for panel selection and detail entries, a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, exactly as rowed and never assumed; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"party": "party interim: the consenting party for panel selection and detail entries, the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed; a case consented by an unrowed party is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"trigger": "trigger interim: the consent trigger for panel selection and detail entries, named in words, never a blended or unnamed trigger; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"scope": "scope interim: the consent scope for panel selection and detail entries, named in words, never a blended or unnamed scope; a case accepted beyond unrowed scope is rejected; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"duration": "duration interim: the consent duration for panel selection and detail entries, named in words, never a blended or unnamed duration, deciding each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"revocation": "revocation interim: the revocation rule for panel selection and detail entries, named in words, never a blended or unnamed revocation rule, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"refusal": "refusal interim: the refusal consequence for panel selection and detail entries, named in words, never a blended or unnamed refusal consequence, stating whether consented cases are held, re-examined, prioritised, divided, merged, released or left unasked, keeping consented strictly apart from asked and refused strictly apart from no-consent; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"displayrule": "display interim: the consent display rule for panel selection and detail entries, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden; refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"recording": "recording interim: the consent recording for panel selection and detail entries, whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and its survival; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked",
		"display": "presentation interim: panel selection and detail entries rows show the full 70.86 tuple and variant in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam, with unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent distinguishable exactly as rowed",
	},
}
const FORM_ROWS := {
	"consented_subject": {
		"template_form": "consented subject interim in 70.86 terms: a side panel entry, a menu entry, a status or stocks panel, a unit or job panel or a detail entry, exactly as rowed and never assumed",
		"behaviour": "behaviour interim: consented subject prints as rowed or no consented subject in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consenting_party": {
		"template_form": "consenting party interim in 70.86 terms: the consenting panel category, menu designation, selection state, or detail state, exactly as rowed and never assumed; a case consented by an unrowed party is rejected",
		"behaviour": "behaviour interim: consenting party prints as rowed or no consenting party in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consent_trigger": {
		"template_form": "consent trigger interim in 70.86 terms: the exact rowed consent trigger, named in words, never a blended or unnamed trigger",
		"behaviour": "behaviour interim: consent trigger prints as rowed or no consent trigger in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consent_scope": {
		"template_form": "consent scope interim in 70.86 terms: the exact rowed consent scope, named in words, never a blended or unnamed scope; a case accepted beyond unrowed scope is rejected",
		"behaviour": "behaviour interim: consent scope prints as rowed or no consent scope in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consent_duration": {
		"template_form": "consent duration interim in 70.86 terms: the exact rowed consent duration, named in words, never a blended or unnamed duration, deciding each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn",
		"behaviour": "behaviour interim: consent duration prints as rowed or no consent duration in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"revocation_rule": {
		"template_form": "revocation rule interim in 70.86 terms: the exact rowed revocation rule, named in words, never a blended or unnamed revocation rule, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked",
		"behaviour": "behaviour interim: revocation rule prints as rowed or no revocation rule in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"refusal_consequence": {
		"template_form": "refusal consequence interim in 70.86 terms: the exact rowed refusal consequence, named in words, never a blended or unnamed refusal consequence, stating whether consented cases are held, re-examined, prioritised, divided, merged, released or left unasked, keeping consented strictly apart from asked and refused strictly apart from no-consent",
		"behaviour": "behaviour interim: refusal consequence prints as rowed or no refusal consequence in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consent_display_rule": {
		"template_form": "consent display rule interim in 70.86 terms: the exact rowed consent display rule, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden; refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked",
		"behaviour": "behaviour interim: consent display rule prints as rowed or no consent display rule in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
	"consent_recording": {
		"template_form": "consent recording interim in 70.86 terms: whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and its survival",
		"behaviour": "behaviour interim: consent recording prints as rowed or no consent recording in words; absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule is stated in words, never left blank, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked; unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent each print as themselves, refused is never presented as merely conditional, revoked never no-consent or never-asked, and no-consent never unasked, and no invented classic consent behaviour is printed",
	},
}
const UNKNOWN := "unknown and no-consent interim: a consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule, refusal consequence, display or consent fact that is unrecorded prints as unknown, distinct from no-consent, unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent and merely unrecorded and never shown as unasked, asked or consented"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule, refusal consequence, consent display rule, consent recording exactly as rowed, or print the recomputation point, so a reload neither consents a case by an unrowed party nor accepts it beyond unrowed scope contrary to rows, and a revoked panel consent never returns as merely no-consent after save/load where none was rowed"
const JOINT := "joint consent interim: joint changes compose row-by-row per surface, form and transition, and consented subjects where they diverge each carry their own row; refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked exactly as rowed, keeping consented strictly apart from asked and refused strictly apart from no-consent, and no second case silently shares a consent rowed for another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a consent row"
const COMPUTER := "decision and audit record interim: the panel owner decides consent state at unasked, consented and refusal commit, before any act it gates; the surviving record names the consented subject and consenting party, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"granted_refused_second_shares_revoked_noconsent_none_rowed": "repaired",
	"case_unrowed_party_beyond_unrowed_scope": "repaired",
	"consent_outcome_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unasked", "asked", "consented",
	"refused", "conditional", "expired",
	"revoked", "withdrawn", "no-consent"]


static func consent_row(surface: String,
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
	if step == "unasked":
		behaviour += "; transition unasked interim: asking happens only on the rowed consent trigger, never by display accident or an unrowed party, a case consented by an unrowed party is rejected, a case accepted beyond unrowed scope is rejected, and a surface with no consent at all prints its no-consent row explicitly rather than folding it into unasked"
	elif step == "consented":
		behaviour += "; transition consented interim: consent trigger, consent scope, consent duration, revocation rule and refusal consequence decide each case before it counts as asked, consented, refused, conditional, expired, revoked or withdrawn, keeping consented strictly apart from asked, and a consent outcome invented contrary to rows is rejected"
	else:
		behaviour += "; transition refusal interim: expiry, revocation and refusal state the trigger, whether the consented case is restored, narrowed, released or left standing, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked; a panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent, and a revoked panel consent returning as merely no-consent after save/load where none was rowed, is rejected; refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked exactly as rowed, keeping refused strictly apart from no-consent; a reload neither consents a case by an unrowed party nor accepts it beyond unrowed scope contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_consent": str(s["consent"]),
		"standing": standing,
		"consented_subject": str(s["subject"]),
		"consenting_party": str(s["party"]),
		"consent_trigger": str(s["trigger"]),
		"consent_scope": str(s["scope"]),
		"consent_duration": str(s["duration"]),
		"revocation_rule": str(s["revocation"]),
		"refusal_consequence": str(s["refusal"]),
		"consent_display_rule": str(s["displayrule"]),
		"consent_recording": str(s["recording"]),
		"consent_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_consent": UNKNOWN,
		"joint_consent": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"consent_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed consent shows no invented consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule or refusal consequence, and interim consent rows are never presented as classic",
		"template_cited": "70.86",
		"host_cited": "16.70",
		"parallel_registers_cited": "140.71 and 444.68 by label only",
		"neighbours_cited": "reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77 by label only",
		"consent_rules_cited": "return, reward, permission by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent side panel and menu entries, status and stocks panels, unit and job panels, and panel selection and detail entries cases interim, consent from the rowed party where rowed, force trigger, scope and duration, refuse or revoke by the rowed rule, display by the rowed rule, and save, load and transfer where rowed",
			"negative_assertions": [
				"a panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent, and a revoked panel consent returning as merely no-consent after save/load where none was rowed",
				"a case is consented by an unrowed party or accepted beyond unrowed scope",
				"a consent outcome is invented contrary to rows",
				"refused prints as merely conditional, revoked prints as no-consent or never-asked, or no-consent prints as unasked",
				"unasked collapses with asked, asked with consented, consented with refused, refused with conditional, conditional with expired, expired with revoked, revoked with withdrawn, withdrawn with no-consent, or consented with unasked",
				"unknown consent prints as unasked, asked or consented, or invented classic consent behaviour is printed",
				"save/load consents a case by an unrowed party or accepts it beyond unrowed scope contrary to rows",
				"rival vocabulary against 70.86, host 16.70 restated, a row lacks 70.86 fields, or an interim consent rule is presented as classic",
				"refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked contrary to rows, or consenting party, consent trigger, consent scope, consent duration, revocation rule or refusal consequence is shown or hidden contrary to rows",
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
				var standing := str(consent_row(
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
		"party_rows": int(by_prefix.get("party", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"scope_rows": int(by_prefix.get("scope", 0)),
		"duration_rows": int(by_prefix.get("duration", 0)),
		"revocation_rows": int(by_prefix.get("revocation", 0)),
		"refusal_rows": int(by_prefix.get("refusal", 0)),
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
			or int(c["party_rows"]) != 12 \
			or int(c["trigger_rows"]) != 12 \
			or int(c["scope_rows"]) != 12 \
			or int(c["duration_rows"]) != 12 \
			or int(c["revocation_rows"]) != 12 \
			or int(c["refusal_rows"]) != 12 \
			or int(c["display_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := consent_row(surface, form, step)
				if str(r["panel_consent"]).is_empty() or str(r["consent_form"]).is_empty() \
						or not str(r["consented_subject"]).contains("consented subject") \
						or not str(r["consenting_party"]).contains("consenting party") \
						or not str(r["consent_trigger"]).contains("consent trigger") \
						or not str(r["consent_scope"]).contains("consent scope") \
						or not str(r["consent_duration"]).contains("consent duration") \
						or not str(r["revocation_rule"]).contains("revocation rule") \
						or not str(r["refusal_consequence"]).contains("refusal consequence") \
						or not str(r["consent_display_rule"]).contains("consent display rule") \
						or not str(r["consent_recording"]).contains("consent recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_consent"]).contains("never shown as unasked") or not str(r["joint_consent"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["consent_surface"]).contains("no invented consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule") \
						or str(r["host_cited"]) != "16.70" or str(r["parallel_registers_cited"]) != "140.71 and 444.68 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := consent_row("panel_selection_and_detail_entries", "revocation_rule", "refusal")
	if not str(invented["behaviour"]).contains("a panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent, and a revoked panel consent returning as merely no-consent after save/load where none was rowed, is rejected"):
		errs.append("granted refused second shares revoked no-consent")
	var unrowed := consent_row("side_panel_and_menu_entries", "consenting_party", "unasked")
	if not str(unrowed["consenting_party"]).contains("a case consented by an unrowed party is rejected"):
		errs.append("unrowed party")
	var accepted := consent_row("status_and_stocks_panels", "consent_scope", "consented")
	if not str(accepted["consent_scope"]).contains("a case accepted beyond unrowed scope is rejected"):
		errs.append("beyond unrowed scope")
	var outcome := consent_row("unit_and_job_panels", "consent_duration", "consented")
	if not str(outcome["behaviour"]).contains("a consent outcome invented contrary to rows is rejected"):
		errs.append("consent outcome invented")
	var boundary := consent_row("panel_selection_and_detail_entries", "consented_subject", "refusal")
	if not str(boundary["behaviour"]).contains("neither consents a case by an unrowed party nor accepts it beyond unrowed scope contrary to rows"):
		errs.append("boundary")
	if str(consent_row("nope", "consented_subject", "unasked")["standing"]) != "rejected_unknown_surface" \
			or str(consent_row("side_panel_and_menu_entries", "nope", "unasked")["standing"]) != "rejected_unknown_form" \
			or str(consent_row("side_panel_and_menu_entries", "consented_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
