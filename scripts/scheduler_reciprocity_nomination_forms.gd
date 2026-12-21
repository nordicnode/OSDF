class_name SchedulerReciprocityNominationForms
extends RefCounted
## Prompt 14.106 sole owner: interim scheduler nomination forms, nominated subject, nominator, nominee, beneficiary, trigger, scope, term, withdrawal rule, display and recording. Cites host 14.105, neighbours registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.95, registers 140.80/444.77 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin ELECTION_RESULTS A_D:D_D (mayoral election results surface only, never scheduler nomination), MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero nomination vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for nominat stem); election/manager/mandate surfaces pinned as surfaces only, never as classic scheduler nomination. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-279-01-F18-14-106-nomination, spec VERIFY-100-01-F20-14-106-nomination, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-279-01-F18-14-106-nomination"
const SPEC_VERIFY := "VERIFY-100-01-F20-14-106-nomination"
const GENUINE := {"election_results_announcement_evidenced": true, "menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "nominated_subject_evidenced": false, "nominator_evidenced": false, "nominee_evidenced": false, "nomination_beneficiary_evidenced": false, "nomination_trigger_evidenced": false, "nomination_scope_evidenced": false, "nomination_term_evidenced": false, "withdrawal_rule_evidenced": false, "nomination_display_rule_evidenced": false, "nomination_recording_evidenced": false}
const SURFACES := ["job_and_labour_scheduling_lists", "workshop_order_queues", "manager_work_orders", "burrow_and_alert_schedules", "seasonal_and_repeat_orders"]
const NOMINATION_FORMS := ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"]
const FORMS := ["nomination_census", "nomination_tuple", "nomination_rule", "refusal_expiry_boundary", "hazard_labelling", "nomination_surface"]
const VARIANTS := ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination"]
static func reachable(surface: String, nomination_form: String) -> bool:
	if not SURFACES.has(surface) or not NOMINATION_FORMS.has(nomination_form):
		return false
	if surface == "seasonal_and_repeat_orders" and nomination_form == "withdrawal_rule":
		return false
	if surface == "workshop_order_queues" and nomination_form == "nominee":
		return false
	return true
const HAZARDS := {
	"void_shown_confirmed_second_shares_nominee": "repaired interim",
	"expired_returning_unnominated_after_reload": "repaired interim",
	"nominated_by_unrowed_nominator_for_unrowed_beneficiary": "repaired interim",
	"nominated_beyond_unrowed_scope_or_term": "repaired interim",
	"nomination_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"withdrawn_presented_as_no_nomination": "repaired interim",
	"no_nomination_collapsed_into_unnominated": "repaired interim",
}
static func nominate_case(nominator_rowed: bool, nominee_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not nominator_rowed:
		return "nomination_refused_no_rowed_nominator_nothing_nominated_stated"
	if not nominee_rowed:
		return "nomination_refused_no_rowed_nominee_nothing_nominated_stated"
	if not beneficiary_rowed:
		return "nomination_refused_no_rowed_beneficiary_nothing_nominated_stated"
	if not trigger_rowed:
		return "nomination_refused_no_rowed_trigger_nothing_nominated_stated"
	if not scope_rowed:
		return "nomination_refused_no_rowed_scope_nothing_nominated_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_nominated_or_no_nomination"
	return "nominated_rowed_nominator_nominee_beneficiary_trigger_scope_stated_never_proposed_or_unnominated"
static func present(state: String, term_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "proposed":
		return "presentation_refused_state_" + state + "_stated_never_nominated"
	if not term_rowed:
		return "presentation_refused_no_rowed_term_case_held_proposed_stated_never_nominated"
	match outcome:
		"nominated":
			return "nominated_rowed_term_stated_never_merely_proposed"
		"conditional":
			return "conditional_rowed_term_stated_never_nominated_or_void"
		"confirmed":
			return "confirmed_rowed_term_stated_never_refused_or_nominated"
		"refused":
			return "refused_rowed_term_stated_never_expired_or_no_nomination"
		"expired":
			return "expired_rowed_term_stated_never_withdrawn_or_no_nomination"
		"withdrawn":
			return "withdrawn_rowed_term_stated_never_void_or_no_nomination"
		"void":
			return "void_rowed_term_stated_never_conditional_or_no_nomination"
	return "proposed_rowed_term_stated_never_nominated_or_unnominated"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "nominated", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_nomination"
static func expire(state: String, term_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["nominated", "conditional", "confirmed"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not term_rowed:
		return "expiry_refused_no_rowed_term_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_term_elapsed_stated_never_withdrawn_or_no_nomination"
	return "standing_rowed_term_unelapsed_stated_never_expired"
static func withdraw(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["proposed", "nominated", "conditional", "confirmed"].has(state):
		return "withdrawal_refused_state_" + state + "_stated_never_withdrawn"
	if not rule_rowed:
		return "withdrawal_refused_no_rowed_rule_case_held_stated_never_withdrawn"
	return "withdrawn_rowed_rule_stated_never_void_expired_or_no_nomination"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["nominated", "conditional", "confirmed", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_withdrawn_or_no_nomination"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_nominated_subject_absence_stated_never_blank"
		"no_nominator":
			return "no_nominator_absence_stated_nothing_nominated"
		"no_nominee":
			return "no_nominee_absence_stated_nothing_nominated"
		"no_beneficiary":
			return "no_nomination_beneficiary_absence_stated_nothing_nominated"
		"no_trigger":
			return "no_nomination_trigger_absence_stated_nothing_nominated"
		"no_scope":
			return "no_nomination_scope_absence_stated_never_nominated"
		"no_term":
			return "no_nomination_term_absence_stated_never_expired"
		"no_withdrawal_rule":
			return "no_withdrawal_rule_absence_stated_never_withdrawn"
		"no_display_rule":
			return "no_nomination_display_rule_absence_stated_never_shown"
		"no_nomination":
			return "no_nomination_surface_row_stated_never_unnominated"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unnominated":
			return "unnominated_stated_never_proposed"
		"proposed":
			return "proposed_stated_never_nominated"
		"nominated":
			return "nominated_stated_never_conditional_or_merely_proposed"
		"conditional":
			return "conditional_stated_never_confirmed_or_void"
		"confirmed":
			return "confirmed_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_withdrawn"
		"withdrawn":
			return "withdrawn_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_nomination"
		"no_nomination":
			return "no_nomination_stated_never_unnominated"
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
		"nomination_census":
			behaviour = "every surface job and labour scheduling lists workshop order queues manager work orders burrow and alert schedules seasonal and repeat orders crossed with unnominated nominated refused transition cited and every nomination form in the 70.95 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, seasonal and repeat orders print no withdrawal rule of their own and workshop order queues print no separate nominee, unnominated proposed nominated conditional confirmed refused expired withdrawn void and no-nomination variants distinct, absence stated never blank, no-nomination row explicit never unnominated"
		"nomination_tuple":
			behaviour = "the full 70.95 nomination tuple prints per row interim citing template restating none, nominated subject nominator nominee nomination beneficiary nomination trigger nomination scope nomination term withdrawal rule display rule recording, subjects individual scheduled job work order entry queue figure labour listing standing schedule list, nominators workshop designation manager order list labour category, nominee named separately from nominated subject where rowed and beneficiaries original workshop schedule designation queue state exactly as rowed, neighbours registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"nomination_rule":
			behaviour = "nomination rows state interim what subject is nominated by which nominator naming which nominee for which beneficiary on which trigger within which scope and what term and withdrawal rule decide unnominated proposed nominated conditional confirmed refused expired withdrawn void, nominated only where rowed never display accident or unrowed nominator nominee or beneficiary, re-nomination renewal transfer to another nominator nominee beneficiary, removal unavailability of nominator nominee beneficiary nominated subject and binding later cases stated, genuine election results announcement menu confirm manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_expiry_boundary":
			behaviour = "refusal expiry withdrawal void rows state interim trigger and refused rather than expired expired rather than withdrawn withdrawn rather than void confirmed rather than conditional nominated rather than merely proposed, no invented classic condition, unnominated and no-nomination proceed unnominated exactly as stated, unnominated apart from proposed no-nomination apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unnominated where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown confirmed while second silently shares nominee and expired returning merely unnominated after save load where no unnominated rowed and unrowed nominator beneficiary scope or term and nomination outcome invented and void as merely conditional withdrawn as no-nomination no-nomination as unnominated ruled repaired candidate project-chosen non-classic, genuine announcement binds printed not ruled away"
		"nomination_surface":
			behaviour = "each row states subject nominator nominee beneficiary trigger scope term withdrawal rule display recording full 70.95 tuple and variant interim, void distinguishable from conditional withdrawn from no-nomination no-nomination from unnominated, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "nomination_census": "nomination census interim, five surfaces ten forms forty-eight reachable two impossible, none classic", "nomination_tuple": "nomination tuple interim citing 70.95, none classic", "nomination_rule": "nomination interim rowed nominator only, none classic", "refusal_expiry_boundary": "refusal expiry interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "nomination_surface": "nomination surface interim unknown never nominated, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed nominator nominee beneficiary trigger scope term withdrawal rule invented void as conditional withdrawn as no-nomination no-nomination as unnominated", "unknown_surface": "unknown surface interim represented unknown never nominated unnominated or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown confirmed second shares nominee")
	if b: flags.append("expired returned unnominated after reload none rowed")
	if c: flags.append("nominated by unrowed nominator for unrowed beneficiary")
	if d: flags.append("nominated beyond unrowed scope or term")
	if e: flags.append("nomination outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("withdrawn presented as no-nomination")
	if h: flags.append("no-nomination collapsed into unnominated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in NOMINATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "nomination_forms": NOMINATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * NOMINATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * NOMINATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
