class_name ReportConsentForms
extends RefCounted
## Prompt 13.74 sole owner: report consent forms.
## Host Prompt 13.73 cited, restated none; cites
## reciprocity 90, reward 89; sanction 88,
## exemption 87; appeal 86, authority 52;
## obligation 53, identity 58; failure 47,
## absence 43; signalling 77, 70.86 consent
## template, registers 140.71/444.68 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report consent rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero consent/assent/
## revok/withdraw tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three; the only refuse tokens are interface
## ORDERS_REFUSE_* standing-orders binds and
## STOCKPILE_REFUSE, none a report consent rule).
## No consented subject, consenting party, consent
## trigger, consent scope, consent duration,
## revocation rule, refusal consequence, consent
## display rule or consent recording rule is
## evidenced for reports, and no classic report
## consent behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-91-01-F19-13-74-consent,
## VERIFY-171-01-F18-13-74-consent, template 70.86.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-171-01-F18-13-74-consent"
const SPEC_VERIFY := "VERIFY-91-01-F19-13-74-consent"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "consented_subject_evidenced": false, "consenting_party_evidenced": false, "consent_trigger_evidenced": false, "consent_scope_evidenced": false, "consent_duration_evidenced": false, "revocation_rule_evidenced": false, "refusal_consequence_evidenced": false, "consent_display_rule_evidenced": false, "consent_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_reports", "report_filters_and_detail_panels", "unread_and_cleared_entries"]
const FORMS := ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"],
	"combat_and_hunting_reports": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "consent_display_rule", "consent_recording"],
	"report_filters_and_detail_panels": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "refusal_consequence", "consent_display_rule", "consent_recording"],
	"unread_and_cleared_entries": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule"],
}
const HAZARDS := {
	"granted_consent_displayed_refused_second_shares_consent": "repaired interim",
	"revoked_consent_returns_no_consent_after_reload_none_rowed": "repaired interim",
	"consented_unrowed_party": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"consent_outcome_invented_contrary_to_rows": "repaired interim",
	"no_consent_collapsed_unasked": "repaired interim",
}
## One census row interim: surface x consent form,
## full 70.86 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"consented_subject":
				behaviour = "the consented subject, a report entry, an announcement, a report filter, a detail panel, a cleared entry or no consented subject at all exactly as rowed and never assumed, is printed interim citing reciprocity (round 90) and reward (round 89), unasked distinct from asked, asked from consented, consented from refused, refused from conditional, conditional from expired, expired from revoked, revoked from withdrawn, withdrawn from no-consent, consented from unasked, absence of a consented subject, a consenting party, a consent trigger, a consent scope, a consent duration, a revocation rule, a refusal consequence or a consent display rule stated in words never left blank, a surface with no consent at all printing its no-consent row explicitly, a report list never displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent"
			"consenting_party":
				behaviour = "the consenting party, the consenting report category, filter designation, announcement state, panel category or no consenting party as rowed and never assumed, is printed interim citing sanction (round 88) and exemption (round 87), consent only from the rowed party, never by display accident, a case never consented by an unrowed party"
			"consent_trigger":
				behaviour = "the consent trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as asked or consented, a case never accepted beyond unrowed scope"
			"consent_scope":
				behaviour = "the consent scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and identity (round 58), asked, consented and conditional presentation only where rowed, refused never presented as merely conditional"
			"consent_duration":
				behaviour = "the consent duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), consent outcomes never invented contrary to rows, consented kept strictly apart from asked, refused strictly apart from no-consent"
			"revocation_rule":
				behaviour = "the revocation rule, what happens on expiry and withdrawal, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked are printed interim citing failure (round 47) and absence (round 43), whether the consented case is restored, narrowed, released or left standing stated"
			"refusal_consequence":
				behaviour = "the refusal consequence exactly as rowed is printed interim citing failure (round 47) and absence (round 43), refusal only on the rowed consequence, whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked stated"
			"consent_display_rule":
				behaviour = "the consent display rule is printed interim citing signalling (round 77), whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden, stated, no-consent never collapsed into unasked"
			"consent_recording":
				behaviour = "consent recording is printed interim citing sanction (round 88), whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event is recorded, where, and whether it survives save, load and transfer stated, no-consent never carrying a consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule or refusal consequence"
	return {"ok": true, "classic": false, "reachable": reachable, "consented_subject": "consented subject interim (report entry/announcement/report filter/detail panel/cleared entry/no consented subject as rowed), no consented subject stated in words where that is the ruling, unasked distinct from asked, consented from refused, refused from no-consent", "consenting_party": "consenting party interim (report category/filter designation/announcement state/panel category/no consenting party as rowed), no consenting party stated in words where that is the ruling, case never consented by an unrowed party", "consent_trigger": "consent trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never accepted beyond unrowed scope", "consent_scope": "consent scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, refused distinct from conditional", "consent_duration": "consent duration interim exactly as rowed, no duration stated in words where that is the ruling, consent outcomes never invented contrary to rows", "revocation_rule": "revocation rule interim, no revocation stated in words where that is the ruling, expired/revoked/refused/conditional/consented stated before counting", "refusal_consequence": "refusal consequence interim exactly as rowed, no consequence stated in words where that is the ruling, refusal only on the rowed consequence", "consent_display_rule": "consent display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-consent never collapsed into unasked", "consent_recording": "consent recording interim, no record stated in words where that is the ruling, no-consent never carrying a consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule or refusal consequence", "persistence": "persistence across save, load and transfer interim, consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule, refusal consequence and consent display state preserved or recomputation point printed, unasked/consented/refusal rowed transitions, a reload neither returning a revoked consent as merely no-consent where none was rowed nor displaying granted consent for a refused case, a contradicted row reopens its Check", "unknown_consent": "unknown consent interim, unknown represented unknown, never shown as unasked, asked, consented, refused, conditional, expired, revoked, withdrawn or no-consent, unrowed consent gets no invented party, scope or duration ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Consent assessment interim: granted for refused,
## revoked returning no-consent, unrowed party,
## beyond unrowed scope, invented outcome,
## no-consent collapsed flagged.
static func assess(granted_consent_displayed_refused_second_shares_consent: bool, revoked_consent_returns_no_consent_after_reload_none_rowed: bool, consented_unrowed_party: bool, accepted_beyond_unrowed_scope: bool, consent_outcome_invented_contrary_to_rows: bool, no_consent_collapsed_unasked: bool) -> Dictionary:
	var flags: Array = []
	if granted_consent_displayed_refused_second_shares_consent:
		flags.append("a report list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent")
	if revoked_consent_returns_no_consent_after_reload_none_rowed:
		flags.append("a revoked report consent returning as merely no-consent after save and load where no no-consent state was rowed")
	if consented_unrowed_party:
		flags.append("a case consented by an unrowed party")
	if accepted_beyond_unrowed_scope:
		flags.append("a case accepted beyond unrowed scope")
	if consent_outcome_invented_contrary_to_rows:
		flags.append("a consent outcome invented contrary to rows")
	if no_consent_collapsed_unasked:
		flags.append("no-consent collapsed into unasked")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
