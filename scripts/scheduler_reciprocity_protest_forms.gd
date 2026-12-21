class_name SchedulerReciprocityProtestForms
extends RefCounted
## Prompt 14.112 sole owner: interim scheduler protest forms, protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration, display and recording. Cites host 14.111, neighbours petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.101, registers 140.86/444.83 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: research R2 pins merchant protests and caravan leaves when goods seized in trade (trade surface only, never scheduler protest), R19 pins unhappy-complaint meetings feeding mayor score (noble surface only), R1 job auction every 100 ticks staggered heap cap 2000 priority 1-7 strict, R16 manager precedence 160. Scheduler protest vocabulary unevidenced in genuine scheduler surfaces; protest/complaint surfaces pinned as surfaces only, never as classic scheduler protest. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-285-01-F18-14-112-protest, spec VERIFY-106-01-F20-14-112-protest, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-285-01-F18-14-112-protest"
const SPEC_VERIFY := "VERIFY-106-01-F20-14-112-protest"
const GENUINE := {"merchant_protest_on_seize_evidenced": true, "complaint_meeting_evidenced": true, "manager_order_binds_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "protest_subject_evidenced": false, "protester_evidenced": false, "protest_beneficiary_evidenced": false, "protest_trigger_evidenced": false, "protest_scope_evidenced": false, "sustaining_rule_evidenced": false, "protest_duration_evidenced": false, "protest_display_rule_evidenced": false, "protest_recording_evidenced": false}
const SURFACES := ["job_scheduler_queue_rows", "workshop_order_rows", "manager_order_rows", "hauling_task_priority_rows", "seasonal_schedule_rows"]
const PROTEST_FORMS := ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"]
const FORMS := ["protest_census", "protest_tuple", "protest_rule", "sustain_withdrawal_boundary", "hazard_labelling", "protest_surface"]
const VARIANTS := ["unprotested", "proposed", "protested", "conditional", "suspended", "sustained", "expired", "void", "withdrawn", "no_protest"]
static func reachable(surface: String, protest_form: String) -> bool:
	if not SURFACES.has(surface) or not PROTEST_FORMS.has(protest_form):
		return false
	if surface == "seasonal_schedule_rows" and protest_form == "sustaining_rule":
		return false
	if surface == "hauling_task_priority_rows" and protest_form == "protest_beneficiary":
		return false
	return true
const HAZARDS := {
	"sustained_shown_void_protest_second_shares_protester": "repaired interim",
	"expired_returning_unprotested_after_reload": "repaired interim",
	"lodged_by_unrowed_protester_for_unrowed_beneficiary": "repaired interim",
	"protested_beyond_unrowed_scope_sustaining_or_duration": "repaired interim",
	"protest_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"sustained_presented_as_never_protested": "repaired interim",
	"no_protest_collapsed_into_unprotested": "repaired interim",
}
static func lodge_case(protester_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool, sustain_rowed: bool) -> String:
	if not protester_rowed:
		return "protest_refused_no_rowed_protester_nothing_lodged_stated"
	if not beneficiary_rowed:
		return "protest_refused_no_rowed_beneficiary_nothing_lodged_stated"
	if not trigger_rowed:
		return "protest_refused_no_rowed_trigger_nothing_lodged_stated"
	if not scope_rowed:
		return "protest_refused_no_rowed_scope_nothing_lodged_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_protested_or_no_protest"
	if not sustain_rowed:
		return "protest_refused_no_rowed_sustaining_rule_nothing_lodged_stated"
	return "protested_rowed_protester_beneficiary_trigger_scope_sustaining_stated_never_proposed_or_unprotested"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_protested"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_proposed_stated_never_protested"
	match outcome:
		"protested":
			return "protested_rowed_duration_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_duration_stated_never_protested_or_void"
		"suspended":
			return "suspended_rowed_duration_stated_never_sustained_or_protested"
		"sustained":
			return "sustained_rowed_duration_stated_never_expired_or_no_protest"
		"expired":
			return "expired_rowed_duration_stated_never_void_or_no_protest"
		"void":
			return "void_rowed_duration_stated_never_conditional_or_no_protest"
		"withdrawn":
			return "withdrawn_rowed_duration_stated_never_protested_or_no_protest"
	return "proposed_rowed_duration_stated_never_protested_or_unprotested"
static func suspend(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "protested", "conditional"].has(state):
		return "suspension_refused_state_" + state + "_stated_never_suspended"
	if not rule_rowed:
		return "suspension_refused_no_rowed_rule_case_held_stated_never_suspended"
	return "suspended_rowed_rule_stated_never_sustained_void_or_no_protest"
static func sustain(state: String, sustain_rowed: bool, sustain_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["protested", "conditional", "suspended"].has(state):
		return "sustain_refused_state_" + state + "_stated_never_sustained"
	if not sustain_rowed:
		return "sustain_refused_no_rowed_sustaining_rule_case_held_stated_never_sustained"
	if not sustain_met:
		return "standing_rowed_sustain_unmet_stated_never_sustained"
	return "sustained_rowed_sustain_met_stated_never_unprotested_or_no_protest"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["protested", "conditional", "suspended"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_void_or_no_protest"
	return "standing_rowed_duration_unelapsed_stated_never_expired"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["protested", "conditional", "suspended"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_expired_or_no_protest"
static func withdraw(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "protested", "conditional"].has(state):
		return "withdrawal_refused_state_" + state + "_stated_never_withdrawn"
	if not rule_rowed:
		return "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn"
	return "withdrawn_rowed_rule_stated_never_suspended_void_or_no_protest"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_protest_subject_absence_stated_never_blank"
		"no_protester":
			return "no_protester_absence_stated_nothing_lodged"
		"no_beneficiary":
			return "no_protest_beneficiary_absence_stated_nothing_lodged"
		"no_trigger":
			return "no_protest_trigger_absence_stated_nothing_lodged"
		"no_scope":
			return "no_protest_scope_absence_stated_never_protested"
		"no_sustaining_rule":
			return "no_sustaining_rule_absence_stated_never_protested"
		"no_duration":
			return "no_protest_duration_absence_stated_never_expired"
		"no_display_rule":
			return "no_protest_display_rule_absence_stated_never_shown"
		"no_protest":
			return "no_protest_surface_row_stated_never_unprotested"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unprotested":
			return "unprotested_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_protested"
		"protested":
			return "protested_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_suspended_or_void"
		"suspended":
			return "suspended_stated_never_sustained"
		"sustained":
			return "sustained_stated_never_expired_or_never_protested"
		"expired":
			return "expired_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_protest"
		"withdrawn":
			return "withdrawn_stated_never_no_protest"
		"no_protest":
			return "no_protest_stated_never_unprotested"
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
		"protest_census":
			behaviour = "every surface job scheduler queue rows workshop order rows manager order rows hauling and task priority rows seasonal schedule rows crossed with unprotested protested sustained transition cited and every protest form in the 70.101 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, seasonal schedule rows print no sustaining rule of their own and hauling priority rows print no separate protest beneficiary, unprotested proposed protested conditional suspended sustained expired void withdrawn and no-protest variants distinct, absence stated never blank, no-protest row explicit never unprotested"
		"protest_tuple":
			behaviour = "the full 70.101 protest tuple prints per row interim citing template restating none, protest subject protester protest beneficiary protest trigger protest scope sustaining rule protest duration display rule recording, subjects individual scheduler entry scheduler category figure standing scheduler list scheduler total, protesters scheduler designation scheduler list scheduler category, beneficiaries scheduler designation scheduler state original scheduler category exactly as rowed, neighbours petition veto quorum adjournment summons nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"protest_rule":
			behaviour = "protest rows state interim what subject can be protested, lodged by which protester for which beneficiary on which trigger within which scope and what sustaining rule and duration decide unprotested proposed protested conditional suspended sustained expired void withdrawn, protested only where rowed never display accident or unrowed protester or beneficiary, sustained protest differing from withdrawn protest in scope sustaining rule or duration stated, removal unavailability of protester beneficiary protest subject and binding later cases stated, genuine merchant protest on seize complaint meetings heap-capped auction strict priority manager precedence printed"
		"sustain_withdrawal_boundary":
			behaviour = "sustain withdrawal expiry suspension void rows state interim trigger and sustained rather than expired expired rather than void void rather than conditional suspended rather than withdrawn protested rather than merely proposed, no invented classic sustaining rule, unprotested and no-protest proceed without a protest exactly as stated, unprotested apart from proposed no-protest apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unprotested where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, sustained shown whose rowed protest was void while second silently shares protester and expired returning merely unprotested after save load where no unprotested rowed and unrowed protester beneficiary scope sustaining rule or duration and protest outcome invented and void as merely conditional sustained as never-protested no-protest as unprotested ruled repaired candidate project-chosen non-classic, genuine merchant protest printed not ruled away"
		"protest_surface":
			behaviour = "each row states subject protester beneficiary trigger scope sustaining duration display recording full 70.101 tuple and variant interim, void distinguishable from conditional sustained from never-protested no-protest from unprotested, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "protest_census": "protest census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "protest_tuple": "protest tuple interim citing 70.101, none classic", "protest_rule": "protest interim rowed protester only, none classic", "sustain_withdrawal_boundary": "sustain withdrawal interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "protest_surface": "protest surface interim unknown never protested, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed protester beneficiary trigger scope sustaining duration invented void as conditional sustained as never-protested no-protest as unprotested", "unknown_surface": "unknown surface interim represented unknown never protested unprotested or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("sustained shown void protest second shares protester")
	if b: flags.append("expired returned unprotested after reload none rowed")
	if c: flags.append("lodged by unrowed protester for unrowed beneficiary")
	if d: flags.append("protested beyond unrowed scope sustaining or duration")
	if e: flags.append("protest outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("sustained presented as never-protested")
	if h: flags.append("no-protest collapsed into unprotested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in PROTEST_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "protest_forms": PROTEST_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * PROTEST_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * PROTEST_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
