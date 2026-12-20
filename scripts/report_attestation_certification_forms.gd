class_name ReportAttestationCertificationForms
extends RefCounted
## Prompt 13.81 sole owner: report attestation and
## certification forms (70.93 tuple). Named distinctly
## from the 13.67 report_attestation_forms.gd owner,
## which is untouched.
## Host Prompt 13.80 cited, restated none; cites
## custody 97, waiver 96; ratification 95,
## delegation 94; guarantee 93, commitment 92;
## consent 91, reciprocity 90; reward 89,
## sanction 88; exemption 87, appeal 86;
## authority 52, obligation 53; identity 58,
## failure 47; absence 43, signalling 77,
## 70.93 attestation template, registers
## 140.78/444.75 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report attestation rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero attest/certif/
## beneficiar tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No attested subject, attester,
## attestation beneficiary, attestation trigger,
## attestation scope, attestation validity period,
## revocation rule, attestation display rule or
## attestation recording rule is evidenced for
## reports, and no classic report attestation
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-98-01-F19-13-81-attestation,
## VERIFY-178-01-F18-13-81-attestation, template 70.93.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-178-01-F18-13-81-attestation"
const SPEC_VERIFY := "VERIFY-98-01-F19-13-81-attestation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "attested_subject_evidenced": false, "attester_evidenced": false, "attestation_beneficiary_evidenced": false, "attestation_trigger_evidenced": false, "attestation_scope_evidenced": false, "attestation_validity_period_evidenced": false, "revocation_rule_evidenced": false, "attestation_display_rule_evidenced": false, "attestation_recording_evidenced": false}
const SURFACES := ["report_entries", "announcement_listings", "combat_and_hunting_reports", "dated_entries", "report_filters"]
const FORMS := ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_entries": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"announcement_listings": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"combat_and_hunting_reports": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"dated_entries": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule"],
	"report_filters": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule"],
}
const HAZARDS := {
	"active_attestation_displayed_void_second_shares_attestation": "repaired interim",
	"expired_attestation_returns_unattested_after_reload_none_rowed": "repaired interim",
	"attested_unrowed_attester_or_beneficiary": "repaired interim",
	"attested_beyond_unrowed_scope_or_validity_period": "repaired interim",
	"attestation_outcome_invented_contrary_to_rows": "repaired interim",
	"no_attestation_collapsed_unattested": "repaired interim",
}
## One census row interim: surface x attestation form,
## full 70.93 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"attested_subject":
				behaviour = "the attested subject, an individual report entry, an announcement listing, a dated entry, a report filter, a standing report list or no attested subject at all exactly as rowed and never assumed, is printed interim citing custody (round 97) and waiver (round 96), unattested distinct from offered, offered from attested, attested from conditional, conditional from active, active from refused, refused from expired, expired from revoked, revoked from void, void from no-attestation, attested from unattested, absence of an attested subject, an attester, an attestation beneficiary, an attestation trigger, an attestation scope, an attestation validity period, a revocation rule or an attestation display rule stated in words never left blank, a surface with no attestation at all printing its no-attestation row explicitly, a report list never displaying active attestation for a case whose rowed attestation was void while a second case silently shares that attestation"
			"attester":
				behaviour = "the attester, the report entry, the announcement listing, the report filter or no attester as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), attestation made only by the rowed attester, never by display accident, a case never attested by an unrowed attester, whether an attester may attest for another beneficiary stated"
			"attestation_beneficiary":
				behaviour = "the attestation beneficiary, the original report entry, the dated state, the report category or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), attestation only for the rowed beneficiary, a case never attested for an unrowed beneficiary"
			"attestation_trigger":
				behaviour = "the attestation trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or attested, a case never attested beyond unrowed scope or validity period"
			"attestation_scope":
				behaviour = "the attestation scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, attested and conditional presentation only where rowed, whether an active attestation binds later cases or only the rowed case stated, void never presented as merely conditional"
			"attestation_validity_period":
				behaviour = "the attestation validity period exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), attestation outcomes never invented contrary to rows, attested kept strictly apart from offered, void strictly apart from no-attestation, whether re-attestation or transfer to another attester is rowed stated"
			"revocation_rule":
				behaviour = "the revocation rule, what refusal, expiry, revocation and voiding require, and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered are printed interim citing failure (round 47) and absence (round 43), what happens when attester, beneficiary or attested subject is removed, replaced or unavailable stated"
			"attestation_display_rule":
				behaviour = "the attestation display rule is printed interim citing signalling (round 77), whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, stated, no-attestation never collapsed into unattested, expired never shown as no-attestation, revoked never shown as never-attested"
			"attestation_recording":
				behaviour = "attestation recording is printed interim citing commitment (round 92), whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-attestation never carrying an attested subject, attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period or revocation rule"
	return {"ok": true, "classic": false, "reachable": reachable, "attested_subject": "attested subject interim (individual report entry/announcement listing/dated entry/report filter/standing report list/no attested subject as rowed), no attested subject stated in words where that is the ruling, unattested distinct from offered, attested from conditional, void from no-attestation", "attester": "attester interim (report entry/announcement listing/report filter/no attester as rowed), no attester stated in words where that is the ruling, case never attested by an unrowed attester", "attestation_beneficiary": "attestation beneficiary interim (original report entry/dated state/report category/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never attested for an unrowed beneficiary", "attestation_trigger": "attestation trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never attested beyond unrowed scope or validity period", "attestation_scope": "attestation scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "attestation_validity_period": "attestation validity period interim exactly as rowed, no validity period stated in words where that is the ruling, attestation outcomes never invented contrary to rows", "revocation_rule": "revocation rule interim, no revocation rule stated in words where that is the ruling, expired/revoked/void/refused/active/conditional/attested/offered stated before counting", "attestation_display_rule": "attestation display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-attestation never collapsed into unattested, expired never shown as no-attestation", "attestation_recording": "attestation recording interim, no record stated in words where that is the ruling, no-attestation never carrying an attested subject, attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period or revocation rule", "persistence": "persistence across save, load and transfer interim, attested subject, attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period, revocation rule and attestation display state preserved or recomputation point printed, unheld/held/refused rowed transitions, a reload neither returning an expired attestation as merely unattested where none was rowed nor displaying active attestation for a void case, a contradicted row reopens its Check", "unknown_attestation": "unknown attestation interim, unknown represented unknown, never shown as unattested, offered, attested, conditional, active, refused, expired, revoked, void or no-attestation, unrowed attestation gets no invented attester, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Attestation assessment interim: active for void,
## expired returning unattested, unrowed attester or
## beneficiary, beyond unrowed scope or validity
## period, invented outcome, no-attestation
## collapsed flagged.
static func assess(active_attestation_displayed_void_second_shares_attestation: bool, expired_attestation_returns_unattested_after_reload_none_rowed: bool, attested_unrowed_attester_or_beneficiary: bool, attested_beyond_unrowed_scope_or_validity_period: bool, attestation_outcome_invented_contrary_to_rows: bool, no_attestation_collapsed_unattested: bool) -> Dictionary:
	var flags: Array = []
	if active_attestation_displayed_void_second_shares_attestation:
		flags.append("a report list displaying active attestation for a case whose rowed attestation was void while a second case silently shares that attestation")
	if expired_attestation_returns_unattested_after_reload_none_rowed:
		flags.append("an expired report attestation returning as merely unattested after save and load where no unattested state was rowed")
	if attested_unrowed_attester_or_beneficiary:
		flags.append("a case attested by an unrowed attester or for an unrowed beneficiary")
	if attested_beyond_unrowed_scope_or_validity_period:
		flags.append("a case attested beyond unrowed scope or validity period")
	if attestation_outcome_invented_contrary_to_rows:
		flags.append("an attestation outcome invented contrary to rows")
	if no_attestation_collapsed_unattested:
		flags.append("no-attestation collapsed into unattested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
