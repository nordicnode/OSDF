class_name SchedulerConsentForms
extends RefCounted
## Prompt 14.97 sole owner: interim scheduler consent forms, consented subject and consenting party, trigger, scope, duration, revocation, refusal consequence, display and recording. Cites host 14.96, neighbours reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.86, registers 140.71/444.68 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MENU_CONFIRM and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero consent vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0); manager surfaces pinned as surfaces only, never as classic scheduler consent. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-270-01-F18-14-97-consent, spec VERIFY-91-01-F20-14-97-consent, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-270-01-F18-14-97-consent"
const SPEC_VERIFY := "VERIFY-91-01-F20-14-97-consent"
const GENUINE := {"mandate_announcements_evidenced": true, "manager_conditions_confirm_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "consented_subject_evidenced": false, "consenting_party_evidenced": false, "consent_trigger_evidenced": false, "consent_scope_evidenced": false, "consent_duration_evidenced": false, "revocation_rule_evidenced": false, "refusal_consequence_evidenced": false, "consent_display_rule_evidenced": false, "consent_recording_evidenced": false}
const SURFACES := ["work_order_manager_entries", "repeating_order_lists", "condition_quantity_entries", "cancellation_confirmations"]
const CONSENT_FORMS := ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"]
const FORMS := ["consent_census", "consent_tuple", "consent_grant_rule", "expiry_revocation_boundary", "hazard_labelling", "consent_surface"]
const VARIANTS := ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent"]
static func reachable(surface: String, consent_form: String) -> bool:
	if not SURFACES.has(surface) or not CONSENT_FORMS.has(consent_form):
		return false
	if surface == "cancellation_confirmations" and consent_form == "consent_duration":
		return false
	if surface == "condition_quantity_entries" and consent_form == "refusal_consequence":
		return false
	return true
const HAZARDS := {
	"refused_shown_granted_second_shares_consent": "repaired interim",
	"revoked_returning_no_consent_after_reload": "repaired interim",
	"consented_by_unrowed_party": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"consent_outcome_invented_contrary_rows": "repaired interim",
	"refused_presented_as_merely_conditional": "repaired interim",
	"revoked_presented_as_no_consent": "repaired interim",
	"no_consent_collapsed_into_unasked": "repaired interim",
}
static func consent(party_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not party_rowed:
		return "consent_refused_no_rowed_party_nothing_consented_stated"
	if not trigger_rowed:
		return "consent_refused_no_rowed_trigger_nothing_consented_stated"
	if not scope_rowed:
		return "consent_refused_no_rowed_scope_nothing_consented_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_consented_or_no_consent"
	return "consented_rowed_party_trigger_scope_stated_never_asked_or_unasked"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "asked":
		return "presentation_refused_state_" + state + "_stated_never_consented"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_asked_stated_never_consented"
	match outcome:
		"consented":
			return "consented_rowed_duration_stated_never_merely_asked"
		"refused":
			return "refused_rowed_duration_stated_never_conditional_or_no_consent"
		"conditional":
			return "conditional_rowed_duration_stated_never_consented_or_refused"
		"expired":
			return "expired_rowed_duration_stated_never_revoked_or_no_consent"
		"revoked":
			return "revoked_rowed_duration_stated_never_withdrawn_or_no_consent"
		"withdrawn":
			return "withdrawn_rowed_duration_stated_never_revoked_or_no_consent"
	return "asked_rowed_duration_stated_never_consented_or_refused"
static func revoke(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["consented", "conditional"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not rule_rowed:
		return "revocation_refused_no_rowed_rule_case_held_stated_never_revoked"
	return "revoked_rowed_rule_stated_never_expired_withdrawn_or_no_consent"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["consented", "conditional"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_revoked_or_no_consent"
	return "standing_rowed_duration_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_consented_subject_absence_stated_never_blank"
		"no_party":
			return "no_consenting_party_absence_stated_nothing_consented"
		"no_trigger":
			return "no_consent_trigger_absence_stated_nothing_consented"
		"no_scope":
			return "no_consent_scope_absence_stated_nothing_consented"
		"no_duration":
			return "no_consent_duration_absence_stated_never_consented"
		"no_revocation_rule":
			return "no_revocation_rule_absence_stated_never_revoked"
		"no_refusal_consequence":
			return "no_refusal_consequence_absence_stated_never_refused"
		"no_display_rule":
			return "no_consent_display_rule_absence_stated_never_shown"
		"no_consent":
			return "no_consent_surface_row_stated_never_unasked"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unasked":
			return "unasked_stated_never_asked"
		"asked":
			return "asked_stated_never_consented"
		"consented":
			return "consented_stated_never_refused_or_merely_asked"
		"refused":
			return "refused_stated_never_conditional_or_no_consent"
		"conditional":
			return "conditional_stated_never_expired"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_withdrawn_or_no_consent"
		"withdrawn":
			return "withdrawn_stated_never_no_consent"
		"no_consent":
			return "no_consent_stated_never_unasked"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"consent_census":
			behaviour = "every surface work order and manager entries repeating order lists condition and quantity entries cancellation confirmations crossed with every consent form in the 70.86 tuple interim, thirty-six combinations thirty-four reachable two impossible printed impossible, cancellation confirmations print no consent duration of their own and condition and quantity entries print no refusal consequence, unasked asked consented refused conditional expired revoked withdrawn and no-consent variants distinct, absence stated never blank, no-consent row explicit never unasked"
		"consent_tuple":
			behaviour = "the full 70.86 consent tuple prints per row interim citing template restating none, consented subject consenting party consent trigger consent scope consent duration revocation rule refusal consequence display rule recording, subjects work order manager entry repeating order condition entry cancellation confirmation, parties consenting manager designation order category condition state confirmation state exactly as rowed, neighbours reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"consent_grant_rule":
			behaviour = "consent rows state interim what subject is consented to by which party on which trigger within which scope and what duration revocation rule and refusal consequence decide unasked asked consented refused conditional expired revoked withdrawn, consented only where rowed never display accident or unrowed party, genuine mandate announcements manager conditions confirm binds heap-capped auction strict priority manager precedence printed"
		"expiry_revocation_boundary":
			behaviour = "expiry revocation refusal rows state interim trigger whether case restored narrowed released or left standing and expired rather than revoked refused rather than conditional consented rather than merely asked, no invented classic condition, refused and revoked cases held re-examined prioritised divided merged released or left unasked exactly as stated, consented apart from asked refused apart from no-consent, boundary absences stated, save load transfer preserve tuple or recomputation point, revoked never returns merely no-consent where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, refused shown granted while second silently shares consent and revoked returning merely no-consent after save load where no no-consent rowed and unrowed party or scope and consent outcome invented and refused as merely conditional revoked as no-consent no-consent as unasked ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"consent_surface":
			behaviour = "each row states subject party trigger scope duration revocation rule refusal consequence display recording full 70.86 tuple and variant interim, refused distinguishable from conditional revoked from no-consent no-consent from unasked, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "consent_census": "consent census interim, four surfaces nine forms thirty-four reachable two impossible, none classic", "consent_tuple": "consent tuple interim citing 70.86, none classic", "consent_grant_rule": "consent grant interim rowed party only, none classic", "expiry_revocation_boundary": "expiry revocation interim, refused never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "consent_surface": "consent surface interim unknown never consented, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed party trigger scope invented refused as conditional revoked as no-consent no-consent as unasked", "unknown_surface": "unknown surface interim represented unknown never consented unasked or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("refused shown granted second shares consent")
	if b: flags.append("revoked returned no-consent after reload none rowed")
	if c: flags.append("consented by unrowed party")
	if d: flags.append("accepted beyond unrowed scope")
	if e: flags.append("consent outcome invented contrary to rows")
	if f: flags.append("refused presented as merely conditional")
	if g: flags.append("revoked presented as no-consent")
	if h: flags.append("no-consent collapsed into unasked")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CONSENT_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "consent_forms": CONSENT_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CONSENT_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CONSENT_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
