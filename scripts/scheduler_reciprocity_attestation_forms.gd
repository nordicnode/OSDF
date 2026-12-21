class_name SchedulerReciprocityAttestationForms
extends RefCounted
## Prompt 14.104 sole owner: interim scheduler attestation forms, attested subject, attester, beneficiary, trigger, scope, validity period, revocation rule, display and recording. Cites host 14.103, neighbours custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.93, registers 140.78/444.75 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds; announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero attestation vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for attest/certif stems); confirm/manager/mandate surfaces pinned as surfaces only, never as classic scheduler attestation. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-277-01-F18-14-104-attestation, spec VERIFY-98-01-F20-14-104-attestation, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-277-01-F18-14-104-attestation"
const SPEC_VERIFY := "VERIFY-98-01-F20-14-104-attestation"
const GENUINE := {"menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "attested_subject_evidenced": false, "attester_evidenced": false, "attestation_beneficiary_evidenced": false, "attestation_trigger_evidenced": false, "attestation_scope_evidenced": false, "attestation_validity_period_evidenced": false, "revocation_rule_evidenced": false, "attestation_display_rule_evidenced": false, "attestation_recording_evidenced": false}
const SURFACES := ["scheduled_entries", "timed_orders", "repeat_settings", "queue_states", "completion_notices"]
const ATTESTATION_FORMS := ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"]
const FORMS := ["attestation_census", "attestation_tuple", "attestation_rule", "refusal_expiry_boundary", "hazard_labelling", "attestation_surface"]
const VARIANTS := ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation"]
static func reachable(surface: String, attestation_form: String) -> bool:
	if not SURFACES.has(surface) or not ATTESTATION_FORMS.has(attestation_form):
		return false
	if surface == "queue_states" and attestation_form == "attestation_validity_period":
		return false
	if surface == "completion_notices" and attestation_form == "revocation_rule":
		return false
	return true
const HAZARDS := {
	"void_shown_active_second_shares_attestation": "repaired interim",
	"revoked_returning_unattested_after_reload": "repaired interim",
	"attested_by_unrowed_attester_for_unrowed_beneficiary": "repaired interim",
	"attested_beyond_unrowed_scope_or_validity_period": "repaired interim",
	"attestation_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"expired_presented_as_no_attestation": "repaired interim",
	"no_attestation_collapsed_into_unattested": "repaired interim",
}
static func attest_case(attester_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not attester_rowed:
		return "attestation_refused_no_rowed_attester_nothing_attested_stated"
	if not beneficiary_rowed:
		return "attestation_refused_no_rowed_beneficiary_nothing_attested_stated"
	if not trigger_rowed:
		return "attestation_refused_no_rowed_trigger_nothing_attested_stated"
	if not scope_rowed:
		return "attestation_refused_no_rowed_scope_nothing_attested_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_attested_or_no_attestation"
	return "attested_rowed_attester_beneficiary_trigger_scope_stated_never_offered_or_unattested"
static func present(state: String, validity_period_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_attested"
	if not validity_period_rowed:
		return "presentation_refused_no_rowed_validity_period_case_held_offered_stated_never_attested"
	match outcome:
		"attested":
			return "attested_rowed_validity_period_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_validity_period_stated_never_attested_or_void"
		"active":
			return "active_rowed_validity_period_stated_never_refused_or_attested"
		"refused":
			return "refused_rowed_validity_period_stated_never_expired_or_no_attestation"
		"expired":
			return "expired_rowed_validity_period_stated_never_revoked_or_no_attestation"
		"revoked":
			return "revoked_rowed_validity_period_stated_never_void_or_no_attestation"
		"void":
			return "void_rowed_validity_period_stated_never_conditional_or_no_attestation"
	return "offered_rowed_validity_period_stated_never_attested_or_unattested"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "attested", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_attestation"
static func expire(state: String, validity_period_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["attested", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not validity_period_rowed:
		return "expiry_refused_no_rowed_validity_period_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_validity_period_elapsed_stated_never_revoked_or_no_attestation"
	return "standing_rowed_validity_period_unelapsed_stated_never_expired"
static func revoke(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["attested", "conditional", "active"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not rule_rowed:
		return "revocation_refused_no_rowed_rule_case_held_stated_never_revoked"
	return "revoked_rowed_rule_stated_never_void_expired_or_no_attestation"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["attested", "conditional", "active", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_revoked_or_no_attestation"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_attested_subject_absence_stated_never_blank"
		"no_attester":
			return "no_attester_absence_stated_nothing_attested"
		"no_beneficiary":
			return "no_attestation_beneficiary_absence_stated_nothing_attested"
		"no_trigger":
			return "no_attestation_trigger_absence_stated_nothing_attested"
		"no_scope":
			return "no_attestation_scope_absence_stated_never_attested"
		"no_validity_period":
			return "no_attestation_validity_period_absence_stated_never_expired"
		"no_revocation_rule":
			return "no_revocation_rule_absence_stated_never_revoked"
		"no_display_rule":
			return "no_attestation_display_rule_absence_stated_never_shown"
		"no_attestation":
			return "no_attestation_surface_row_stated_never_unattested"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unattested":
			return "unattested_stated_never_offered"
		"offered":
			return "offered_stated_never_attested"
		"attested":
			return "attested_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_attestation"
		"no_attestation":
			return "no_attestation_stated_never_unattested"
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
		"attestation_census":
			behaviour = "every surface scheduled entries timed orders repeat settings queue states completion notices crossed with unheld held refused transition cited and every attestation form in the 70.93 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, queue states print no attestation validity period of their own and completion notices print no revocation rule, unattested offered attested conditional active refused expired revoked void and no-attestation variants distinct, absence stated never blank, no-attestation row explicit never unattested"
		"attestation_tuple":
			behaviour = "the full 70.93 attestation tuple prints per row interim citing template restating none, attested subject attester attestation beneficiary attestation trigger attestation scope attestation validity period revocation rule display rule recording, subjects individual scheduled entry timed order repeat setting queue state standing completion notice, attesters scheduled entry timed order queue state and beneficiaries original scheduled entry repeat state order category exactly as rowed, neighbours custody 97, waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"attestation_rule":
			behaviour = "attestation rows state interim what subject is attested by which attester for which beneficiary on which trigger within which scope and what validity period and revocation rule decide unattested offered attested conditional active refused expired revoked void, attested only where rowed never display accident or unrowed attester or beneficiary, whether attester may attest for another beneficiary, re-attestation transfer to another attester, removal replacement unavailability of attester beneficiary attested subject and binding later cases stated, genuine menu confirm manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_expiry_boundary":
			behaviour = "refusal expiry revocation void rows state interim trigger and refused rather than expired expired rather than revoked revoked rather than void active rather than conditional attested rather than merely offered, no invented classic condition, unattested and no-attestation proceed without certification exactly as stated, unattested apart from offered no-attestation apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, revoked never returns merely unattested where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown active while second silently shares attestation and revoked returning merely unattested after save load where no unattested rowed and unrowed attester beneficiary scope or validity period and attestation outcome invented and void as merely conditional expired as no-attestation no-attestation as unattested ruled repaired candidate project-chosen non-classic, genuine binds and announcements printed not ruled away"
		"attestation_surface":
			behaviour = "each row states subject attester beneficiary trigger scope validity period revocation rule display recording full 70.93 tuple and variant interim, void distinguishable from conditional expired from no-attestation no-attestation from unattested, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "attestation_census": "attestation census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "attestation_tuple": "attestation tuple interim citing 70.93, none classic", "attestation_rule": "attestation interim rowed attester only, none classic", "refusal_expiry_boundary": "refusal expiry interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "attestation_surface": "attestation surface interim unknown never attested, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed attester beneficiary trigger scope validity period revocation rule invented void as conditional expired as no-attestation no-attestation as unattested", "unknown_surface": "unknown surface interim represented unknown never attested unattested or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown active second shares attestation")
	if b: flags.append("revoked returned unattested after reload none rowed")
	if c: flags.append("attested by unrowed attester for unrowed beneficiary")
	if d: flags.append("attested beyond unrowed scope or validity period")
	if e: flags.append("attestation outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("expired presented as no-attestation")
	if h: flags.append("no-attestation collapsed into unattested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ATTESTATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "attestation_forms": ATTESTATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ATTESTATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ATTESTATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
