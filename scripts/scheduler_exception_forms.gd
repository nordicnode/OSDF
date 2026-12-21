class_name SchedulerExceptionForms
extends RefCounted
## Prompt 14.85 sole owner: interim
## scheduler exception forms,
## excepted subject and source,
## kind, condition, precedence,
## expiry, conflict handling
## and display.
## Cites host 14.84, neighbours
## 14.46/14.47, template 70.74,
## registers 140.59/444.56 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_BURROWS, MANAGER_NEW_ORDER
## and ORDERS_EXCEPTIONS, so job,
## burrow, order and standing-order
## exception surfaces are evidenced
## in outline; announcements pin
## CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero exemption, precedence,
## revocation or conditional
## vocabulary in genuine
## interface, d_init, init and
## announcements text beyond the
## ORDERS_EXCEPTIONS bind (grep
## verified 2026-12-20).
## No classic scheduler excepted
## subject, exception source,
## kind, applicability condition,
## precedence rule, expiry or
## revocation trigger, conflict
## handling, display rule or
## recording evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-258-01-F18-14-85-exception,
## spec VERIFY-79-01-F20-14-85-exception,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-258-01-F18-14-85-exception"
const SPEC_VERIFY := "VERIFY-79-01-F20-14-85-exception"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "orders_exceptions_bind_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_evidenced": true, "excepted_subject_evidenced": false, "exception_source_evidenced": false, "exception_kind_evidenced": false, "applicability_condition_evidenced": false, "precedence_rule_evidenced": false, "expiry_revocation_trigger_evidenced": false, "conflict_handling_evidenced": false, "display_rule_evidenced": false, "exception_recording_evidenced": false}
const SURFACES := ["job_task_queues", "workshop_order_lists", "manager_order_totals", "standing_order_exceptions", "pending_suspended_task_displays"]
const EXCEPTION_FORMS := ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"]
const FORMS := ["exception_census", "exception_tuple", "grant_apply_rule", "precedence_conflict_boundary", "hazard_labelling", "exception_surface"]
const VARIANTS := ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception"]
static func reachable(surface: String, exception_form: String) -> bool:
	if not SURFACES.has(surface) or not EXCEPTION_FORMS.has(exception_form):
		return false
	if surface == "manager_order_totals" and exception_form == "conflict_handling":
		return false
	if surface == "pending_suspended_task_displays" and exception_form == "precedence_over_general_rule":
		return false
	return true
const HAZARDS := {
	"expired_live_second_shares_exception": "repaired interim",
	"revoked_suspended_after_reload_no_suspension": "repaired interim",
	"excepted_from_unrowed_source": "repaired interim",
	"overridden_by_unrowed_trigger": "repaired interim",
	"precedence_invented_contrary_rows": "repaired interim",
	"expired_presented_as_live": "repaired interim",
	"revoked_presented_as_suspended": "repaired interim",
	"no_exception_collapsed_into_general": "repaired interim",
}
## Interim granting: a case is
## excepted only from the rowed
## source with the rowed kind
## under the rowed applicability
## condition; unrowed source,
## kind or condition refused with
## nothing excepted, never by
## display accident.
static func grant(source_rowed: bool, kind_rowed: bool, condition_rowed: bool) -> String:
	if not source_rowed:
		return "grant_refused_no_rowed_source_nothing_excepted_stated"
	if not kind_rowed:
		return "grant_refused_no_rowed_kind_nothing_excepted_stated"
	if not condition_rowed:
		return "grant_refused_no_rowed_condition_nothing_excepted_stated"
	return "excepted_rowed_source_kind_condition_stated_never_exempt"
## Interim applying: only an
## excepted or conditional case
## applies, only while its rowed
## condition holds; condition
## failure leaves it conditional
## stated, never excepted, and
## expired or revoked never apply.
static func apply_exception(state: String, condition_met: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["excepted", "conditional"].has(state):
		return "apply_refused_state_" + state + "_stated_never_excepted"
	if not condition_met:
		return "conditional_condition_unmet_stated_never_excepted"
	return "excepted_condition_met_stated_never_general"
## Interim precedence: the
## exception overrides the
## general rule only where its
## precedence is rowed; unrowed
## precedence leaves the general
## rule standing stated, never
## an invented override.
static func precedence(precedence_rowed: bool, exception_applies: bool) -> String:
	if not precedence_rowed:
		return "general_rule_stands_no_rowed_precedence_stated_never_overridden"
	if not exception_applies:
		return "general_rule_stands_exception_not_applicable_stated_never_overridden"
	return "overridden_rowed_precedence_stated_never_conditional"
## Interim expiry and revocation:
## expiry only on the rowed
## trigger, revocation only on
## the rowed trigger; expired
## never live, revoked never
## suspended, neither re-grants.
static func expire(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not trigger_rowed:
		return "expiry_refused_no_rowed_trigger_case_held_stated_never_expired"
	if not ["excepted", "exempt", "conditional", "overridden", "suspended"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	return "expired_rowed_trigger_stated_never_live"
static func revoke(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked"
	if not ["excepted", "exempt", "conditional", "overridden", "suspended"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	return "revoked_rowed_trigger_stated_never_suspended"
## Interim conflict: two rowed
## exceptions claiming one case
## resolve only by the rowed
## conflict rule; no rule rowed
## holds the case conditional
## stated, never silently excepted.
static func conflict(conflict_rule_rowed: bool, first_precedes: bool) -> String:
	if not conflict_rule_rowed:
		return "conditional_conflict_unresolved_held_stated_never_excepted"
	if first_precedes:
		return "excepted_first_rowed_conflict_rule_stated_never_general"
	return "excepted_second_rowed_conflict_rule_stated_never_general"
## Interim boundary rows: absence
## of a subject, a source, a
## kind, a condition, a
## precedence rule, an expiry or
## revocation trigger or a
## conflict rule is stated in
## words, never blank, and a
## surface with no exception
## prints its no-exception row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_excepted_subject_absence_stated_never_blank"
		"no_source":
			return "no_exception_source_absence_stated_nothing_excepted"
		"no_kind":
			return "no_exception_kind_absence_stated_nothing_excepted"
		"no_condition":
			return "no_applicability_condition_absence_stated_nothing_excepted"
		"no_precedence":
			return "no_precedence_rule_absence_stated_general_rule_stands"
		"no_expiry_trigger":
			return "no_expiry_revocation_trigger_absence_stated_never_expired"
		"no_conflict_rule":
			return "no_conflict_handling_absence_stated_case_held_conditional"
		"no_exception":
			return "no_exception_surface_row_stated_never_general"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"general":
			return "general_stated_never_excepted"
		"excepted":
			return "excepted_stated_never_exempt"
		"exempt":
			return "exempt_stated_never_conditional"
		"conditional":
			return "conditional_stated_never_overridden"
		"overridden":
			return "overridden_stated_never_suspended"
		"suspended":
			return "suspended_stated_never_expired"
		"expired":
			return "expired_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_no_exception"
		"no_exception":
			return "no_exception_stated_never_general"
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
		"exception_census":
			behaviour = "every surface job and task queues workshop order lists manager order totals standing order exceptions and pending and suspended task displays crossed with every exception form in the 70.74 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, manager order totals print no conflict handling of their own and pending and suspended task displays print no precedence over the general rule, general excepted exempt conditional overridden suspended expired revoked and no-exception variants kept distinct, no row inherits another fields and absence of an excepted subject an exception source an exception kind an applicability condition a precedence rule an expiry or revocation trigger or a conflict handling rule is stated never blank, a surface with no exception prints its no-exception row explicitly"
		"exception_tuple":
			behaviour = "the full 70.74 exception tuple prints per row interim citing the template and restating none, excepted subject exception source exception kind applicability condition precedence over the general rule expiry or revocation trigger conflict handling exception display rule and exception recording, excepted subjects a scheduled case a job-order entry a timing case or a queue entry and exception sources a rowed scheduler definition a rowed order category a rowed timing state or a rowed queue category exactly as rowed, kind condition and precedence stated exactly as rowed never blended or unnamed, neighbours retention scope classification authority obligation boundary failure absence and signalling cited by label, absent fields stated in words, general distinct from excepted excepted from exempt exempt from conditional conditional from overridden overridden from suspended suspended from expired expired from revoked revoked from no-exception conditional from general"
		"grant_apply_rule":
			behaviour = "granting and applying rows state interim what subject is excepted from which exception source with which exception kind and what applicability condition precedence over the general rule and expiry or revocation trigger decide the case before it counts as excepted exempt conditional overridden suspended expired or revoked, excepting only on the rowed exception rule never by display accident or an unrowed source, conditional or suspended presentation only where rowed at its rowed kind with its rowed condition outcome, genuine job-list burrow manager and standing-order exceptions binds and the heap-capped auction with strict designation priority printed with these rows"
		"precedence_conflict_boundary":
			behaviour = "precedence conflict expiry and revocation rows state interim the conflict handling what is kept what is withdrawn and where expired replaces conditional with no invented classic trigger, overridden and suspended cases are held returned prioritised merged released or left general exactly as stated keeping overridden strictly apart from conditional and suspended strictly apart from revoked, boundary rows state no subject no source no kind no condition no precedence no expiry trigger no conflict rule and no exception in words never blank, save load transform and transfer preserve subject source kind condition precedence expiry conflict display and recording or print the recomputation point so a revoked exception never returns as suspended where no suspension was rowed"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a scheduler surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception and a revoked scheduler exception returning as suspended after save load where no suspension was rowed and a case excepted from an unrowed source or overridden by an unrowed trigger and precedence invented contrary to rows and expired presented as live and revoked presented as suspended and no-exception collapsed into general are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no exception form collapsed and no quirk silently preserved fixed or presented as classic"
		"exception_surface":
			behaviour = "each row states the subject source kind condition precedence expiry conflict handling display rule or recording flag the full 70.74 tuple and general excepted exempt conditional overridden suspended expired revoked or no-exception state interim where the row grants a surface, expired is distinguishable from live revoked from suspended and no-exception from general, unrowed exception shows no invented exemption, general shows general excepted shows excepted exempt shows exempt conditional shows conditional overridden shows overridden suspended shows suspended expired shows expired revoked shows revoked no-exception shows no-exception unknown shows unknown, no surface presents interim as classic expired as live revoked as suspended or no-exception as general, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "exception_census": "exception census interim as rowed, five surfaces nine exception forms forty-three reachable two impossible, none classic", "exception_tuple": "exception tuple interim as rowed, citing 70.74, none classic", "grant_apply_rule": "grant and apply interim as rowed, rowed source only, none classic", "precedence_conflict_boundary": "precedence conflict and boundary interim as rowed, expired never live, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "exception_surface": "exception surface interim as rowed, unknown never excepted, none classic", "persistence": "persistence interim, subject source kind condition precedence expiry conflict display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, unrowed override trigger, invented precedence, expired shown live, revoked as suspended, or no-exception as general", "unknown_surface": "unknown surface interim, unknown exception represented unknown, never shown as excepted general or classic, unrowed exception gets no invented exemption", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(expired_live_second: bool, revoked_suspended_reload: bool, unrowed_source: bool, unrowed_override: bool, precedence_invented: bool, expired_live: bool, revoked_suspended: bool, no_exception_general: bool) -> Dictionary:
	var flags: Array = []
	if expired_live_second:
		flags.append("expired shown live second shares exception")
	if revoked_suspended_reload:
		flags.append("revoked returned suspended after reload no suspension rowed")
	if unrowed_source:
		flags.append("excepted from unrowed source")
	if unrowed_override:
		flags.append("overridden by unrowed trigger")
	if precedence_invented:
		flags.append("precedence invented contrary to rows")
	if expired_live:
		flags.append("expired presented as live")
	if revoked_suspended:
		flags.append("revoked presented as suspended")
	if no_exception_general:
		flags.append("no-exception collapsed into general")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in EXCEPTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "exception_forms": EXCEPTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * EXCEPTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * EXCEPTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
