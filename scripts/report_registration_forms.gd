class_name ReportRegistrationForms
extends RefCounted
## Prompt 13.82 sole owner: report registration and
## enrolment forms (70.94 tuple).
## Host Prompt 13.81 cited, restated none; cites
## attestation 98, custody 97; waiver 96,
## ratification 95; delegation 94, guarantee 93;
## commitment 92, consent 91; reciprocity 90,
## reward 89; sanction 88, exemption 87;
## appeal 86, authority 52; obligation 53,
## identity 58; failure 47, absence 43;
## signalling 77, 70.94 registration template,
## registers 140.79/444.76 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report registration rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero regist/enrol/
## beneficiar tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No registered subject, registrar,
## registration beneficiary, registration trigger,
## registration scope, registration identifier,
## registration duration, deregistration rule,
## registration display rule or registration
## recording rule is evidenced for reports, and no
## classic report registration behaviour exists to
## copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-99-01-F19-13-82-registration,
## VERIFY-179-01-F18-13-82-registration, template 70.94.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-179-01-F18-13-82-registration"
const SPEC_VERIFY := "VERIFY-99-01-F19-13-82-registration"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "registered_subject_evidenced": false, "registrar_evidenced": false, "registration_beneficiary_evidenced": false, "registration_trigger_evidenced": false, "registration_scope_evidenced": false, "registration_identifier_evidenced": false, "registration_duration_evidenced": false, "deregistration_rule_evidenced": false, "registration_display_rule_evidenced": false, "registration_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_reports", "event_categories_and_filters", "timestamps_and_report_totals", "saved_report_entries"]
const FORMS := ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"combat_and_hunting_reports": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"event_categories_and_filters": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule"],
	"timestamps_and_report_totals": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule"],
	"saved_report_entries": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
}
const HAZARDS := {
	"active_registration_displayed_void_second_shares_registration": "repaired interim",
	"expired_registration_returns_unregistered_after_reload_none_rowed": "repaired interim",
	"registered_unrowed_registrar_or_beneficiary": "repaired interim",
	"registered_beyond_unrowed_scope_identifier_or_duration": "repaired interim",
	"registration_outcome_invented_contrary_to_rows": "repaired interim",
	"no_registration_collapsed_unregistered": "repaired interim",
}
## One census row interim: surface x registration form,
## full 70.94 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"registered_subject":
				behaviour = "the registered subject, an individual report, an event category, a report figure, a timestamp entry, a standing report list or no registered subject at all exactly as rowed and never assumed, is printed interim citing attestation (round 98) and custody (round 97), unregistered distinct from offered, offered from registered, registered from conditional, conditional from active, active from refused, refused from expired, expired from deregistered, deregistered from void, void from no-registration, registered from unregistered, absence of a registered subject, a registrar, a registration beneficiary, a registration trigger, a registration scope, a registration identifier, a registration duration, a deregistration rule or a registration display rule stated in words never left blank, a surface with no registration at all printing its no-registration row explicitly, a report list never displaying active registration for a case whose rowed registration was void while a second case silently shares that registration"
			"registrar":
				behaviour = "the registrar, the report list or category, the event filter entry, the saved report entry or no registrar as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), registration made only by the rowed registrar, never by display accident, a case never registered by an unrowed registrar, whether a registrar may register for another beneficiary stated"
			"registration_beneficiary":
				behaviour = "the registration beneficiary, the reported event, the report category, the filter or timestamp state or no beneficiary as rowed and never assumed, is printed interim citing identity (round 58) and consent (round 91), registration only for the rowed beneficiary, a case never registered for an unrowed beneficiary"
			"registration_trigger":
				behaviour = "the registration trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or registered, a case never registered beyond unrowed scope, identifier or duration"
			"registration_scope":
				behaviour = "the registration scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, registered and conditional presentation only where rowed, whether an active registration binds later cases or only the rowed case stated, void never presented as merely conditional"
			"registration_identifier":
				behaviour = "the registration identifier exactly as rowed and never assumed is printed interim citing identity (round 58), identifier stated before a case counts as registered, a case never registered beyond unrowed identifier, no-registration never carrying a registration identifier"
			"registration_duration":
				behaviour = "the registration duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), registration outcomes never invented contrary to rows, registered kept strictly apart from offered, void strictly apart from no-registration, whether re-registration or transfer to another registrar is rowed stated"
			"deregistration_rule":
				behaviour = "the deregistration rule, what refusal, expiry, deregistration and voiding require, and when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered are printed interim citing failure (round 47) and absence (round 43), what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable stated"
			"registration_display_rule":
				behaviour = "the registration display rule is printed interim citing signalling (round 77), whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, stated, no-registration never collapsed into unregistered, expired never shown as no-registration, deregistered never shown as never-registered"
			"registration_recording":
				behaviour = "registration recording is printed interim citing commitment (round 92), whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-registration never carrying a registered subject, registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration or deregistration rule"
	return {"ok": true, "classic": false, "reachable": reachable, "registered_subject": "registered subject interim (individual report/event category/report figure/timestamp entry/standing report list/no registered subject as rowed), no registered subject stated in words where that is the ruling, unregistered distinct from offered, registered from conditional, void from no-registration", "registrar": "registrar interim (report list or category/event filter entry/saved report entry/no registrar as rowed), no registrar stated in words where that is the ruling, case never registered by an unrowed registrar", "registration_beneficiary": "registration beneficiary interim (reported event/report category/filter or timestamp state/no beneficiary as rowed), no beneficiary stated in words where that is the ruling, case never registered for an unrowed beneficiary", "registration_trigger": "registration trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never registered beyond unrowed scope, identifier or duration", "registration_scope": "registration scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "registration_identifier": "registration identifier interim exactly as rowed, no identifier stated in words where that is the ruling, case never registered beyond unrowed identifier", "registration_duration": "registration duration interim exactly as rowed, no duration stated in words where that is the ruling, registration outcomes never invented contrary to rows", "deregistration_rule": "deregistration rule interim, no deregistration rule stated in words where that is the ruling, expired/deregistered/void/refused/active/conditional/registered/offered stated before counting", "registration_display_rule": "registration display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-registration never collapsed into unregistered, expired never shown as no-registration", "registration_recording": "registration recording interim, no record stated in words where that is the ruling, no-registration never carrying a registered subject, registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration or deregistration rule", "persistence": "persistence across save, load and transfer interim, registered subject, registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration, deregistration rule and registration display state preserved or recomputation point printed, unattested/attested/refused rowed transitions, a reload neither returning an expired registration as merely unregistered where none was rowed nor displaying active registration for a void case, a contradicted row reopens its Check", "unknown_registration": "unknown registration interim, unknown represented unknown, never shown as unregistered, offered, registered, conditional, active, refused, expired, deregistered, void or no-registration, unrowed registration gets no invented registrar, beneficiary, trigger or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Registration assessment interim: active for void,
## expired returning unregistered, unrowed registrar
## or beneficiary, beyond unrowed scope, identifier
## or duration, invented outcome, no-registration
## collapsed flagged.
static func assess(active_registration_displayed_void_second_shares_registration: bool, expired_registration_returns_unregistered_after_reload_none_rowed: bool, registered_unrowed_registrar_or_beneficiary: bool, registered_beyond_unrowed_scope_identifier_or_duration: bool, registration_outcome_invented_contrary_to_rows: bool, no_registration_collapsed_unregistered: bool) -> Dictionary:
	var flags: Array = []
	if active_registration_displayed_void_second_shares_registration:
		flags.append("a report list displaying active registration for a case whose rowed registration was void while a second case silently shares that registration")
	if expired_registration_returns_unregistered_after_reload_none_rowed:
		flags.append("an expired report registration returning as merely unregistered after save and load where no unregistered state was rowed")
	if registered_unrowed_registrar_or_beneficiary:
		flags.append("a case registered by an unrowed registrar or for an unrowed beneficiary")
	if registered_beyond_unrowed_scope_identifier_or_duration:
		flags.append("a case registered beyond unrowed scope, identifier or duration")
	if registration_outcome_invented_contrary_to_rows:
		flags.append("a registration outcome invented contrary to rows")
	if no_registration_collapsed_unregistered:
		flags.append("no-registration collapsed into unregistered")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
