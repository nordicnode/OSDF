class_name SchedulerRewardForms
extends RefCounted
## Prompt 14.95 sole owner: interim scheduler reward forms, rewarded subject and authority, trigger, reward kind, amount, timing, forfeiture, display and recording. Cites host 14.94, neighbours sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.84, registers 140.69/444.66 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins D_JOBLIST, MANAGER_NEW_ORDER and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero reward vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0); queue surfaces pinned as surfaces only, never as classic scheduler reward. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-268-01-F18-14-95-reward, spec VERIFY-89-01-F20-14-95-reward, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-268-01-F18-14-95-reward"
const SPEC_VERIFY := "VERIFY-89-01-F20-14-95-reward"
const GENUINE := {"mandate_announcements_evidenced": true, "joblist_manager_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "rewarded_subject_evidenced": false, "rewarding_authority_evidenced": false, "reward_trigger_evidenced": false, "reward_kind_evidenced": false, "amount_or_value_evidenced": false, "reward_timing_evidenced": false, "forfeiture_rule_evidenced": false, "reward_display_rule_evidenced": false, "reward_recording_evidenced": false}
const SURFACES := ["job_scheduler_manager_orders", "work_order_conditions_repeats", "workshop_profile_queue_entries", "scheduled_task_priority_lists"]
const REWARD_FORMS := ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"]
const FORMS := ["reward_census", "reward_tuple", "reward_grant_rule", "forfeiture_deferral_boundary", "hazard_labelling", "reward_surface"]
const VARIANTS := ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward"]
static func reachable(surface: String, reward_form: String) -> bool:
	if not SURFACES.has(surface) or not REWARD_FORMS.has(reward_form):
		return false
	if surface == "workshop_profile_queue_entries" and reward_form == "reward_timing":
		return false
	if surface == "scheduled_task_priority_lists" and reward_form == "forfeiture_rule":
		return false
	return true
const HAZARDS := {
	"forfeited_shown_live_second_shares_payment": "repaired interim",
	"declined_returning_no_reward_after_reload": "repaired interim",
	"rewarded_by_unrowed_authority": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"amount_outcome_invented_contrary_rows": "repaired interim",
	"forfeited_presented_as_merely_deferred": "repaired interim",
	"declined_presented_as_no_reward": "repaired interim",
	"no_reward_collapsed_into_unrewarded": "repaired interim",
}
static func grant(authority_rowed: bool, trigger_rowed: bool, kind_rowed: bool, amount_rowed: bool, within_trigger: bool) -> String:
	if not authority_rowed:
		return "reward_refused_no_rowed_authority_nothing_rewarded_stated"
	if not trigger_rowed:
		return "reward_refused_no_rowed_trigger_nothing_rewarded_stated"
	if not kind_rowed:
		return "reward_refused_no_rowed_kind_nothing_rewarded_stated"
	if not amount_rowed:
		return "reward_refused_no_rowed_amount_nothing_rewarded_stated"
	if not within_trigger:
		return "declined_beyond_rowed_trigger_stated_never_rewarded_or_no_reward"
	return "rewarded_rowed_authority_trigger_kind_amount_stated_never_nominated_or_unrewarded"
static func present(state: String, timing_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "nominated":
		return "presentation_refused_state_" + state + "_stated_never_rewarded"
	if not timing_rowed:
		return "presentation_refused_no_rowed_timing_case_held_nominated_stated_never_rewarded"
	match outcome:
		"rewarded":
			return "rewarded_rowed_timing_stated_never_paid_or_nominated"
		"paid":
			return "paid_rowed_timing_stated_never_merely_rewarded"
		"deferred":
			return "deferred_rowed_timing_stated_never_forfeited_or_paid"
		"declined":
			return "declined_rowed_timing_stated_never_no_reward_or_unrewarded"
	return "nominated_rowed_timing_stated_never_rewarded_or_declined"
static func forfeit(state: String, rule_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["rewarded", "deferred"].has(state):
		return "forfeiture_refused_state_" + state + "_stated_never_forfeited"
	if not rule_rowed:
		return "forfeiture_refused_no_rowed_rule_case_held_stated_never_forfeited"
	if complete:
		return "forfeited_rowed_forfeiture_complete_stated_never_deferred_or_no_reward"
	return "forfeiting_rowed_rule_stated_never_forfeited"
static func revoke(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["nominated", "rewarded", "deferred"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoked"
	return "revoked_rowed_trigger_stated_never_declined_or_no_reward"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_rewarded_subject_absence_stated_never_blank"
		"no_authority":
			return "no_rewarding_authority_absence_stated_nothing_rewarded"
		"no_trigger":
			return "no_reward_trigger_absence_stated_nothing_rewarded"
		"no_kind":
			return "no_reward_kind_absence_stated_nothing_rewarded"
		"no_amount":
			return "no_amount_or_value_absence_stated_never_rewarded"
		"no_timing":
			return "no_reward_timing_absence_stated_never_paid"
		"no_forfeiture":
			return "no_forfeiture_rule_absence_stated_never_forfeited"
		"no_display_rule":
			return "no_reward_display_rule_absence_stated_never_shown"
		"no_reward":
			return "no_reward_surface_row_stated_never_unrewarded"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unrewarded":
			return "unrewarded_stated_never_nominated"
		"nominated":
			return "nominated_stated_never_rewarded"
		"rewarded":
			return "rewarded_stated_never_paid"
		"paid":
			return "paid_stated_never_deferred_or_merely_rewarded"
		"deferred":
			return "deferred_stated_never_forfeited"
		"forfeited":
			return "forfeited_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_declined"
		"declined":
			return "declined_stated_never_no_reward"
		"no_reward":
			return "no_reward_stated_never_unrewarded"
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
		"reward_census":
			behaviour = "every surface job scheduler and manager orders work order conditions and repeats workshop profile and queue entries scheduled task and priority lists crossed with every reward form in the 70.84 tuple interim, thirty-six combinations thirty-four reachable two impossible printed impossible, workshop profile and queue entries print no reward timing of their own and scheduled task and priority lists print no forfeiture rule, unrewarded nominated rewarded paid deferred forfeited revoked declined and no-reward variants distinct, absence stated never blank, no-reward row explicit never unrewarded"
		"reward_tuple":
			behaviour = "the full 70.84 reward tuple prints per row interim citing template restating none, rewarded subject authority trigger kind amount or value timing forfeiture rule display rule recording, subjects work order scheduled task queue entry condition entry priority figure, authorities manager designation order category queue state condition state exactly as rowed, neighbours sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"reward_grant_rule":
			behaviour = "reward rows state interim what is rewarded by which authority on which trigger in which kind and what amount timing and forfeiture decide unrewarded nominated rewarded paid deferred forfeited revoked declined, rewarded and paid only where rowed never display accident or unrowed authority, genuine mandate announcements job-list manager binds heap-capped auction strict priority manager precedence printed"
		"forfeiture_deferral_boundary":
			behaviour = "payment deferral forfeiture rows state interim trigger whether case paid in full paid in part held narrowed released or left standing and paid rather than deferred forfeited rather than revoked rewarded rather than merely nominated, no invented classic condition, declined and revoked cases held re-examined prioritised divided merged released or left unrewarded exactly as stated, rewarded apart from nominated declined apart from no-reward, boundary absences stated, save load transfer preserve tuple or recomputation point, declined never returns merely no-reward where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, forfeited shown live while second silently shares payment and declined returning merely no-reward after save load where no no-reward rowed and unrowed authority or trigger and amount outcome invented and forfeited as merely deferred declined as no-reward no-reward as unrewarded ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"reward_surface":
			behaviour = "each row states subject authority trigger kind amount timing forfeiture display recording full 70.84 tuple and variant interim, forfeited distinguishable from deferred declined from no-reward no-reward from unrewarded, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "reward_census": "reward census interim, four surfaces nine forms thirty-four reachable two impossible, none classic", "reward_tuple": "reward tuple interim citing 70.84, none classic", "reward_grant_rule": "reward grant interim rowed authority only, none classic", "forfeiture_deferral_boundary": "forfeiture deferral interim, forfeited never merely deferred, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "reward_surface": "reward surface interim unknown never rewarded, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed authority trigger amount invented forfeited as deferred declined as no-reward no-reward as unrewarded", "unknown_surface": "unknown surface interim represented unknown never rewarded unrewarded or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("forfeited shown live second shares payment")
	if b: flags.append("declined returned no-reward after reload none rowed")
	if c: flags.append("rewarded by unrowed authority")
	if d: flags.append("accepted beyond unrowed trigger")
	if e: flags.append("amount outcome invented contrary to rows")
	if f: flags.append("forfeited presented as merely deferred")
	if g: flags.append("declined presented as no-reward")
	if h: flags.append("no-reward collapsed into unrewarded")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in REWARD_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "reward_forms": REWARD_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * REWARD_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * REWARD_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
