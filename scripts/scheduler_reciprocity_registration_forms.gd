class_name SchedulerReciprocityRegistrationForms
extends RefCounted
## Prompt 14.105 sole owner: interim scheduler registration forms, registered subject, registrar, beneficiary, trigger, scope, identifier, duration, deregistration rule, display and recording. Cites host 14.104, neighbours attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.94, registers 140.79/444.76 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds; announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero registration/enrolment vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for regist/enrol stems); confirm/manager/mandate surfaces pinned as surfaces only, never as classic scheduler registration. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-278-01-F18-14-105-registration, spec VERIFY-99-01-F20-14-105-registration, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-278-01-F18-14-105-registration"
const SPEC_VERIFY := "VERIFY-99-01-F20-14-105-registration"
const GENUINE := {"menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "registered_subject_evidenced": false, "registrar_evidenced": false, "registration_beneficiary_evidenced": false, "registration_trigger_evidenced": false, "registration_scope_evidenced": false, "registration_identifier_evidenced": false, "registration_duration_evidenced": false, "deregistration_rule_evidenced": false, "registration_display_rule_evidenced": false, "registration_recording_evidenced": false}
const SURFACES := ["scheduled_jobs_and_orders", "manager_work_orders", "burrow_and_alert_schedules", "seasonal_and_repeating_entries", "queue_and_priority_lists"]
const REGISTRATION_FORMS := ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"]
const FORMS := ["registration_census", "registration_tuple", "registration_rule", "refusal_expiry_boundary", "hazard_labelling", "registration_surface"]
const VARIANTS := ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration"]
static func reachable(surface: String, registration_form: String) -> bool:
	if not SURFACES.has(surface) or not REGISTRATION_FORMS.has(registration_form):
		return false
	if surface == "seasonal_and_repeating_entries" and registration_form == "registration_identifier":
		return false
	if surface == "queue_and_priority_lists" and registration_form == "deregistration_rule":
		return false
	return true
const HAZARDS := {
	"void_shown_active_second_shares_registration": "repaired interim",
	"expired_returning_unregistered_after_reload": "repaired interim",
	"registered_by_unrowed_registrar_for_unrowed_beneficiary": "repaired interim",
	"registered_beyond_unrowed_scope_identifier_or_duration": "repaired interim",
	"registration_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"deregistered_presented_as_no_registration": "repaired interim",
	"no_registration_collapsed_into_unregistered": "repaired interim",
}
static func register_case(registrar_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, identifier_rowed: bool, within_scope: bool) -> String:
	if not registrar_rowed:
		return "registration_refused_no_rowed_registrar_nothing_registered_stated"
	if not beneficiary_rowed:
		return "registration_refused_no_rowed_beneficiary_nothing_registered_stated"
	if not trigger_rowed:
		return "registration_refused_no_rowed_trigger_nothing_registered_stated"
	if not scope_rowed:
		return "registration_refused_no_rowed_scope_nothing_registered_stated"
	if not identifier_rowed:
		return "registration_refused_no_rowed_identifier_nothing_registered_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_registered_or_no_registration"
	return "registered_rowed_registrar_beneficiary_trigger_scope_identifier_stated_never_offered_or_unregistered"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_registered"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_offered_stated_never_registered"
	match outcome:
		"registered":
			return "registered_rowed_duration_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_duration_stated_never_registered_or_void"
		"active":
			return "active_rowed_duration_stated_never_refused_or_registered"
		"refused":
			return "refused_rowed_duration_stated_never_expired_or_no_registration"
		"expired":
			return "expired_rowed_duration_stated_never_deregistered_or_no_registration"
		"deregistered":
			return "deregistered_rowed_duration_stated_never_void_or_no_registration"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_registration"
	return "offered_rowed_duration_stated_never_registered_or_unregistered"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "registered", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_registration"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["registered", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_deregistered_or_no_registration"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func deregister(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["registered", "conditional", "active"].has(state):
		return "deregistration_refused_state_" + state + "_stated_never_deregistered"
	if not rule_rowed:
		return "deregistration_refused_no_rowed_rule_case_held_stated_never_deregistered"
	return "deregistered_rowed_rule_stated_never_void_expired_or_no_registration"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["registered", "conditional", "active", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_deregistered_or_no_registration"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_registered_subject_absence_stated_never_blank"
		"no_registrar":
			return "no_registrar_absence_stated_nothing_registered"
		"no_beneficiary":
			return "no_registration_beneficiary_absence_stated_nothing_registered"
		"no_trigger":
			return "no_registration_trigger_absence_stated_nothing_registered"
		"no_scope":
			return "no_registration_scope_absence_stated_never_registered"
		"no_identifier":
			return "no_registration_identifier_absence_stated_never_registered"
		"no_duration":
			return "no_registration_duration_absence_stated_never_expired"
		"no_deregistration_rule":
			return "no_deregistration_rule_absence_stated_never_deregistered"
		"no_display_rule":
			return "no_registration_display_rule_absence_stated_never_shown"
		"no_registration":
			return "no_registration_surface_row_stated_never_unregistered"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unregistered":
			return "unregistered_stated_never_offered"
		"offered":
			return "offered_stated_never_registered"
		"registered":
			return "registered_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_deregistered"
		"deregistered":
			return "deregistered_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_registration"
		"no_registration":
			return "no_registration_stated_never_unregistered"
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
		"registration_census":
			behaviour = "every surface scheduled jobs and orders manager work orders burrow and alert schedules seasonal and repeating entries queue and priority lists crossed with unattested attested refused transition cited and every registration form in the 70.94 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, seasonal and repeating entries print no registration identifier of their own and queue and priority lists print no deregistration rule, unregistered offered registered conditional active refused expired deregistered void and no-registration variants distinct, absence stated never blank, no-registration row explicit never unregistered"
		"registration_tuple":
			behaviour = "the full 70.94 registration tuple prints per row interim citing template restating none, registered subject registrar registration beneficiary registration trigger registration scope registration identifier registration duration deregistration rule display rule recording, subjects individual scheduled entry work order schedule category queue figure standing scheduler list, registrars scheduler or queue list work-order entry burrow or alert schedule and beneficiaries scheduled job or order alert state queue or priority state exactly as rowed, neighbours attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"registration_rule":
			behaviour = "registration rows state interim what subject is registered by which registrar for which beneficiary on which trigger within which scope under which identifier and what duration and deregistration rule decide unregistered offered registered conditional active refused expired deregistered void, registered only where rowed never display accident or unrowed registrar beneficiary or identifier, whether registrar may register for another beneficiary, re-registration transfer to another registrar, removal replacement unavailability of registrar beneficiary registered subject and binding later cases stated, genuine menu confirm manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_expiry_boundary":
			behaviour = "refusal expiry deregistration void rows state interim trigger and refused rather than expired expired rather than deregistered deregistered rather than void active rather than conditional registered rather than merely offered, no invented classic condition, unregistered and no-registration proceed unregistered exactly as stated, unregistered apart from offered no-registration apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unregistered where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown active while second silently shares registration and expired returning merely unregistered after save load where no unregistered rowed and unrowed registrar beneficiary scope identifier or duration and registration outcome invented and void as merely conditional deregistered as no-registration no-registration as unregistered ruled repaired candidate project-chosen non-classic, genuine binds and announcements printed not ruled away"
		"registration_surface":
			behaviour = "each row states subject registrar beneficiary trigger scope identifier duration deregistration rule display recording full 70.94 tuple and variant interim, void distinguishable from conditional deregistered from no-registration no-registration from unregistered, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "registration_census": "registration census interim, five surfaces ten forms forty-eight reachable two impossible, none classic", "registration_tuple": "registration tuple interim citing 70.94, none classic", "registration_rule": "registration interim rowed registrar only, none classic", "refusal_expiry_boundary": "refusal expiry interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "registration_surface": "registration surface interim unknown never registered, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed registrar beneficiary trigger scope identifier duration deregistration rule invented void as conditional deregistered as no-registration no-registration as unregistered", "unknown_surface": "unknown surface interim represented unknown never registered unregistered or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown active second shares registration")
	if b: flags.append("expired returned unregistered after reload none rowed")
	if c: flags.append("registered by unrowed registrar for unrowed beneficiary")
	if d: flags.append("registered beyond unrowed scope identifier or duration")
	if e: flags.append("registration outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("deregistered presented as no-registration")
	if h: flags.append("no-registration collapsed into unregistered")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in REGISTRATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "registration_forms": REGISTRATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * REGISTRATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * REGISTRATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
