class_name SchedulerReciprocityCustodyForms
extends RefCounted
## Prompt 14.103 sole owner: interim scheduler custody forms, held subject, custodian, depositor, trigger, scope, release condition, duration, display and recording. Cites host 14.102, neighbours waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.92, registers 140.77/444.74 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped interface pins MENU_CONFIRM, MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds; announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero custody vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for custod stem, escrow absent); custody/manager/mandate surfaces pinned as surfaces only, never as classic scheduler custody. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-276-01-F18-14-103-custody, spec VERIFY-97-02-F20-14-103-custody, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-276-01-F18-14-103-custody"
const SPEC_VERIFY := "VERIFY-97-02-F20-14-103-custody"
const GENUINE := {"menu_confirm_bind_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "held_subject_evidenced": false, "custodian_evidenced": false, "depositor_evidenced": false, "custody_trigger_evidenced": false, "custody_scope_evidenced": false, "release_condition_evidenced": false, "custody_duration_evidenced": false, "custody_display_rule_evidenced": false, "custody_recording_evidenced": false}
const SURFACES := ["job_task_scheduling_lists", "workshop_order_queues", "manager_order_entries", "hauling_labour_queues", "repeat_condition_settings"]
const CUSTODY_FORMS := ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"]
const FORMS := ["custody_census", "custody_tuple", "custody_deposit_rule", "refusal_release_boundary", "hazard_labelling", "custody_surface"]
const VARIANTS := ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody"]
static func reachable(surface: String, custody_form: String) -> bool:
	if not SURFACES.has(surface) or not CUSTODY_FORMS.has(custody_form):
		return false
	if surface == "repeat_condition_settings" and custody_form == "custody_duration":
		return false
	if surface == "hauling_labour_queues" and custody_form == "release_condition":
		return false
	return true
const HAZARDS := {
	"void_shown_active_second_shares_custody": "repaired interim",
	"released_returning_unheld_after_reload": "repaired interim",
	"held_by_unrowed_custodian_for_unrowed_depositor": "repaired interim",
	"held_beyond_unrowed_scope_or_custody_duration": "repaired interim",
	"custody_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"released_presented_as_no_custody": "repaired interim",
	"no_custody_collapsed_into_unheld": "repaired interim",
}
static func deposit_case(custodian_rowed: bool, depositor_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not custodian_rowed:
		return "custody_refused_no_rowed_custodian_nothing_held_stated"
	if not depositor_rowed:
		return "custody_refused_no_rowed_depositor_nothing_held_stated"
	if not trigger_rowed:
		return "custody_refused_no_rowed_trigger_nothing_held_stated"
	if not scope_rowed:
		return "custody_refused_no_rowed_scope_nothing_held_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_held_or_no_custody"
	return "held_rowed_custodian_depositor_trigger_scope_stated_never_offered_or_unheld"
static func present(state: String, release_condition_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_held"
	if not release_condition_rowed:
		return "presentation_refused_no_rowed_release_condition_case_held_offered_stated_never_held"
	match outcome:
		"held":
			return "held_rowed_release_condition_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_release_condition_stated_never_held_or_void"
		"active":
			return "active_rowed_release_condition_stated_never_refused_or_held"
		"refused":
			return "refused_rowed_release_condition_stated_never_released_or_no_custody"
		"released":
			return "released_rowed_release_condition_stated_never_reclaimed_or_no_custody"
		"reclaimed":
			return "reclaimed_rowed_release_condition_stated_never_void_or_no_custody"
		"void":
			return "void_rowed_release_condition_stated_never_conditional_or_no_custody"
	return "offered_rowed_release_condition_stated_never_held_or_unheld"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["offered", "held", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_released_void_or_no_custody"
static func release(state: String, condition_rowed: bool, met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["held", "conditional", "active"].has(state):
		return "release_refused_state_" + state + "_stated_never_released"
	if not condition_rowed:
		return "release_refused_no_rowed_release_condition_case_held_stated_never_released"
	if met:
		return "released_rowed_release_condition_met_stated_never_reclaimed_or_no_custody"
	return "standing_rowed_release_condition_unmet_stated_never_released"
static func reclaim(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["held", "conditional", "active"].has(state):
		return "reclaim_refused_state_" + state + "_stated_never_reclaimed"
	if not rule_rowed:
		return "reclaim_refused_no_rowed_rule_case_held_stated_never_reclaimed"
	return "reclaimed_rowed_rule_stated_never_void_released_or_no_custody"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["held", "conditional", "active", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_reclaimed_or_no_custody"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_held_subject_absence_stated_never_blank"
		"no_custodian":
			return "no_custodian_absence_stated_nothing_held"
		"no_depositor":
			return "no_depositor_absence_stated_nothing_held"
		"no_trigger":
			return "no_custody_trigger_absence_stated_nothing_held"
		"no_scope":
			return "no_custody_scope_absence_stated_never_held"
		"no_release_condition":
			return "no_release_condition_absence_stated_never_released"
		"no_custody_duration":
			return "no_custody_duration_absence_stated_never_held"
		"no_display_rule":
			return "no_custody_display_rule_absence_stated_never_shown"
		"no_custody":
			return "no_custody_surface_row_stated_never_unheld"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unheld":
			return "unheld_stated_never_offered"
		"offered":
			return "offered_stated_never_held"
		"held":
			return "held_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_void"
		"active":
			return "active_stated_never_refused"
		"refused":
			return "refused_stated_never_released"
		"released":
			return "released_stated_never_reclaimed"
		"reclaimed":
			return "reclaimed_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_custody"
		"no_custody":
			return "no_custody_stated_never_unheld"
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
		"custody_census":
			behaviour = "every surface job and task scheduling lists workshop order queues manager order entries hauling and labour assignment queues repeat and condition settings crossed with unwaived waived refused transition cited and every custody form in the 70.92 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, repeat and condition settings print no custody duration of their own and hauling and labour queues print no release condition, unheld offered held conditional active refused released reclaimed void and no-custody variants distinct, absence stated never blank, no-custody row explicit never unheld"
		"custody_tuple":
			behaviour = "the full 70.92 custody tuple prints per row interim citing template restating none, held subject custodian depositor custody trigger custody scope release condition custody duration display rule recording, subjects scheduled job entry workshop order manager order figure queue entry standing schedule list, custodians workshop or manager designation queue state labour category condition category and depositors original scheduler owner order designation assignment state repeat category exactly as rowed, neighbours waiver 96, ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"custody_deposit_rule":
			behaviour = "custody rows state interim what subject is held by which custodian for which depositor on which trigger within which scope and what release condition and custody duration decide unheld offered held conditional active refused released reclaimed void, held only where rowed never display accident or unrowed custodian or depositor, whether custodian may hold for another depositor, re-deposit transfer to another custodian, removal replacement unavailability of custodian depositor held subject and binding later cases stated, genuine menu confirm manager binds mandate announcements heap-capped auction strict priority manager precedence printed"
		"refusal_release_boundary":
			behaviour = "refusal release reclaim void rows state interim trigger and refused rather than released released rather than reclaimed reclaimed rather than void active rather than conditional held rather than merely offered, no invented classic condition, unheld and no-custody proceed without escrow exactly as stated, unheld apart from offered no-custody apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, released never returns merely unheld where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown active while second silently shares custody and released returning merely unheld after save load where no unheld rowed and unrowed custodian depositor scope or custody duration and custody outcome invented and void as merely conditional released as no-custody no-custody as unheld ruled repaired candidate project-chosen non-classic, genuine binds and announcements printed not ruled away"
		"custody_surface":
			behaviour = "each row states subject custodian depositor trigger scope release condition custody duration display recording full 70.92 tuple and variant interim, void distinguishable from conditional released from no-custody no-custody from unheld, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "custody_census": "custody census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "custody_tuple": "custody tuple interim citing 70.92, none classic", "custody_deposit_rule": "custody deposit interim rowed custodian only, none classic", "refusal_release_boundary": "refusal release interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "custody_surface": "custody surface interim unknown never held, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed custodian depositor trigger scope release condition custody duration invented void as conditional released as no-custody no-custody as unheld", "unknown_surface": "unknown surface interim represented unknown never held unheld or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown active second shares custody")
	if b: flags.append("released returned unheld after reload none rowed")
	if c: flags.append("held by unrowed custodian for unrowed depositor")
	if d: flags.append("held beyond unrowed scope or custody duration")
	if e: flags.append("custody outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("released presented as no-custody")
	if h: flags.append("no-custody collapsed into unheld")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CUSTODY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "custody_forms": CUSTODY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CUSTODY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CUSTODY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
