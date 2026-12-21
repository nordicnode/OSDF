class_name SchedulerReciprocityPetitionForms
extends RefCounted
## Prompt 14.111 sole owner: interim scheduler petition forms, petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration, display and recording. Cites host 14.110, neighbours veto 104, quorum 103, adjournment 102, summons 101, nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.100, registers 140.85/444.82 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins D_PETITIONS bind (key P, petition screen surface only, never scheduler petition), announcements pin PETITION_IGNORED, d_init pins accepted visitor petition leaving visitor cap. Research R15 pins petition kinds (residency/citizenship/artifact/parley/guild/temple etc, visitor/location surfaces only), R1 job auction every 100 ticks staggered heap cap 2000 priority 1-7 strict, R16 manager precedence 160. Scheduler petition vocabulary unevidenced in genuine scheduler surfaces; petition surfaces pinned as surfaces only, never as classic scheduler petition. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-284-01-F18-14-111-petition, spec VERIFY-105-01-F20-14-111-petition, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-284-01-F18-14-111-petition"
const SPEC_VERIFY := "VERIFY-105-01-F20-14-111-petition"
const GENUINE := {"petitions_bind_evidenced": true, "petition_ignored_announcement_evidenced": true, "visitor_petition_cap_evidenced": true, "petition_kinds_evidenced": true, "manager_order_binds_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "petition_subject_evidenced": false, "petitioner_evidenced": false, "petition_beneficiary_evidenced": false, "petition_trigger_evidenced": false, "petition_scope_evidenced": false, "grant_rule_evidenced": false, "petition_duration_evidenced": false, "petition_display_rule_evidenced": false, "petition_recording_evidenced": false}
const SURFACES := ["job_scheduler_queue_rows", "workshop_order_rows", "manager_order_rows", "hauling_task_priority_rows", "seasonal_schedule_rows"]
const PETITION_FORMS := ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"]
const FORMS := ["petition_census", "petition_tuple", "petition_rule", "grant_withdrawal_boundary", "hazard_labelling", "petition_surface"]
const VARIANTS := ["unpetitioned", "proposed", "petitioned", "conditional", "suspended", "granted", "expired", "void", "withdrawn", "no_petition"]
static func reachable(surface: String, petition_form: String) -> bool:
	if not SURFACES.has(surface) or not PETITION_FORMS.has(petition_form):
		return false
	if surface == "seasonal_schedule_rows" and petition_form == "grant_rule":
		return false
	if surface == "hauling_task_priority_rows" and petition_form == "petition_beneficiary":
		return false
	return true
const HAZARDS := {
	"granted_shown_void_petition_second_shares_petitioner": "repaired interim",
	"expired_returning_unpetitioned_after_reload": "repaired interim",
	"requested_by_unrowed_petitioner_for_unrowed_beneficiary": "repaired interim",
	"petitioned_beyond_unrowed_scope_grant_or_duration": "repaired interim",
	"petition_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"granted_presented_as_never_petitioned": "repaired interim",
	"no_petition_collapsed_into_unpetitioned": "repaired interim",
}
static func request_case(petitioner_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool, grant_rowed: bool) -> String:
	if not petitioner_rowed:
		return "petition_refused_no_rowed_petitioner_nothing_requested_stated"
	if not beneficiary_rowed:
		return "petition_refused_no_rowed_beneficiary_nothing_requested_stated"
	if not trigger_rowed:
		return "petition_refused_no_rowed_trigger_nothing_requested_stated"
	if not scope_rowed:
		return "petition_refused_no_rowed_scope_nothing_requested_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_petitioned_or_no_petition"
	if not grant_rowed:
		return "petition_refused_no_rowed_grant_rule_nothing_requested_stated"
	return "petitioned_rowed_petitioner_beneficiary_trigger_scope_grant_stated_never_proposed_or_unpetitioned"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_petitioned"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_petitioned"
	match outcome:
		"petitioned":
			return "petitioned_rowed_duration_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_duration_stated_never_petitioned_or_void"
		"suspended":
			return "suspended_rowed_duration_stated_never_granted_or_petitioned"
		"granted":
			return "granted_rowed_duration_stated_never_expired_or_no_petition"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_petition"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_petition"
		"withdrawn":
			return "withdrawn_rowed_duration_stated_never_petitioned_or_no_petition"
	return "proposed_rowed_duration_stated_never_petitioned_or_unpetitioned"
static func suspend(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "petitioned", "conditional"].has(state):
		return "suspension_refused_state_" + state + "_stated_never_suspended"
	if not rule_rowed:
		return "suspension_refused_no_rowed_rule_case_held_stated_never_suspended"
	return "suspended_rowed_rule_stated_never_granted_void_or_no_petition"
static func grant(state: String, grant_rowed: bool, grant_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["petitioned", "conditional", "suspended"].has(state):
		return "grant_refused_state_" + state + "_stated_never_granted"
	if not grant_rowed:
		return "grant_refused_no_rowed_grant_rule_case_held_stated_never_granted"
	if not grant_met:
		return "standing_rowed_grant_unmet_stated_never_granted"
	return "granted_rowed_grant_met_stated_never_unpetitioned_or_no_petition"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["petitioned", "conditional", "suspended"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_petition"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["petitioned", "conditional", "suspended"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_petition"
static func withdraw(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "petitioned", "conditional"].has(state):
		return "withdrawal_refused_state_" + state + "_stated_never_withdrawn"
	if not rule_rowed:
		return "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn"
	return "withdrawn_rowed_rule_stated_never_suspended_void_or_no_petition"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_petition_subject_absence_stated_never_blank"
		"no_petitioner":
			return "no_petitioner_absence_stated_nothing_requested"
		"no_beneficiary":
			return "no_petition_beneficiary_absence_stated_nothing_requested"
		"no_trigger":
			return "no_petition_trigger_absence_stated_nothing_requested"
		"no_scope":
			return "no_petition_scope_absence_stated_never_petitioned"
		"no_grant_rule":
			return "no_grant_rule_absence_stated_never_petitioned"
		"no_duration":
			return "no_petition_duration_absence_stated_never_expired"
		"no_display_rule":
			return "no_petition_display_rule_absence_stated_never_shown"
		"no_petition":
			return "no_petition_surface_row_stated_never_unpetitioned"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unpetitioned":
			return "unpetitioned_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_petitioned"
		"petitioned":
			return "petitioned_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_suspended_or_void"
		"suspended":
			return "suspended_stated_never_granted"
		"granted":
			return "granted_stated_never_expired_or_never_petitioned"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_petition"
		"withdrawn":
			return "withdrawn_stated_never_no_petition"
		"no_petition":
			return "no_petition_stated_never_unpetitioned"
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
		"petition_census":
			behaviour = "every surface job scheduler queue rows workshop order rows manager order rows hauling and task priority rows seasonal schedule rows crossed with unpetitioned petitioned granted transition cited and every petition form in the 70.100 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, seasonal schedule rows print no grant rule of their own and hauling priority rows print no separate petition beneficiary, unpetitioned proposed petitioned conditional suspended granted expired void withdrawn and no-petition variants distinct, absence stated never blank, no-petition row explicit never unpetitioned"
		"petition_tuple":
			behaviour = "the full 70.100 petition tuple prints per row interim citing template restating none, petition subject petitioner petition beneficiary petition trigger petition scope grant rule petition duration display rule recording, subjects individual scheduler entry scheduler category figure standing scheduler list scheduler total, petitioners scheduler designation scheduler list scheduler category, beneficiaries scheduler designation scheduler state original scheduler category exactly as rowed, neighbours veto quorum adjournment summons nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"petition_rule":
			behaviour = "petition rows state interim what subject can be petitioned for requested by which petitioner for which beneficiary on which trigger within which scope and what grant rule and duration decide unpetitioned proposed petitioned conditional suspended granted expired void withdrawn, petitioned only where rowed never display accident or unrowed petitioner or beneficiary, granted petition differing from withdrawn petition in scope grant rule or duration stated, removal unavailability of petitioner beneficiary petition subject and binding later cases stated, genuine petitions bind petition-ignored announcement visitor petition kinds heap-capped auction strict priority manager precedence printed"
		"grant_withdrawal_boundary":
			behaviour = "grant withdrawal expiry suspension void rows state interim trigger and granted rather than expired expired rather than void void rather than conditional suspended rather than withdrawn petitioned rather than merely proposed, no invented classic grant rule, unpetitioned and no-petition proceed without a petition exactly as stated, unpetitioned apart from proposed no-petition apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unpetitioned where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, granted shown whose rowed petition was void while second silently shares petitioner and expired returning merely unpetitioned after save load where no unpetitioned rowed and unrowed petitioner beneficiary scope grant rule or duration and petition outcome invented and void as merely conditional granted as never-petitioned no-petition as unpetitioned ruled repaired candidate project-chosen non-classic, genuine petitions bind printed not ruled away"
		"petition_surface":
			behaviour = "each row states subject petitioner beneficiary trigger scope grant duration display recording full 70.100 tuple and variant interim, void distinguishable from conditional granted from never-petitioned no-petition from unpetitioned, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "petition_census": "petition census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "petition_tuple": "petition tuple interim citing 70.100, none classic", "petition_rule": "petition interim rowed petitioner only, none classic", "grant_withdrawal_boundary": "grant withdrawal interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "petition_surface": "petition surface interim unknown never petitioned, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed petitioner beneficiary trigger scope grant duration invented void as conditional granted as never-petitioned no-petition as unpetitioned", "unknown_surface": "unknown surface interim represented unknown never petitioned unpetitioned or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("granted shown void petition second shares petitioner")
	if b: flags.append("expired returned unpetitioned after reload none rowed")
	if c: flags.append("requested by unrowed petitioner for unrowed beneficiary")
	if d: flags.append("petitioned beyond unrowed scope grant or duration")
	if e: flags.append("petition outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("granted presented as never-petitioned")
	if h: flags.append("no-petition collapsed into unpetitioned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in PETITION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "petition_forms": PETITION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * PETITION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * PETITION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
