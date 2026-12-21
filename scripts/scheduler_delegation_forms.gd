class_name SchedulerDelegationForms
extends RefCounted
## Prompt 14.89 sole owner: interim
## scheduler delegation forms,
## delegated subject, delegator and
## delegate or proxy, delegation
## kind, scope of delegated power,
## revocation, accountability,
## display and recording.
## Cites host 14.88, neighbours
## substitution 82, authority 52,
## obligation 53, custody 61,
## identity 58, failure 47,
## absence 43, signalling 77,
## template 70.78, registers
## 140.63/444.60 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_BURROWS and
## MANAGER_NEW_ORDER; announcements
## pin CANCEL_JOB and QUOTA_FILLED
## A_D:D_D. Research R1 pins job
## auction every 100 ticks
## staggered, heap cap 2000,
## priority 1-7 strict. Research
## R16 pins manager precedence 160,
## manager binds 7, condition binds
## 11, standing-order binds 42, and
## job-list x removes the worker
## (x is not c cancel); burrow and
## manager surfaces are pinned as
## surfaces only, never as classic
## delegation. Zero delegation,
## delegator, delegate, proxy,
## proxied, revocation or
## accountability vocabulary is
## claimed for genuine scheduler
## behaviour. Interim candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-262-01-F18-14-89-delegation,
## spec VERIFY-83-01-F20-14-89-delegation,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-262-01-F18-14-89-delegation"
const SPEC_VERIFY := "VERIFY-83-01-F20-14-89-delegation"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "delegated_subject_evidenced": false, "delegator_evidenced": false, "delegate_or_proxy_evidenced": false, "delegation_kind_evidenced": false, "scope_of_delegated_power_evidenced": false, "revocation_trigger_evidenced": false, "accountability_rule_evidenced": false, "delegation_display_rule_evidenced": false, "delegation_recording_evidenced": false}
const SURFACES := ["scheduled_job_lists", "order_priority_totals", "workshop_hauling_queues", "repeat_entries", "cancellation_completion_lists"]
const DELEGATION_FORMS := ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"]
const FORMS := ["delegation_census", "delegation_tuple", "delegation_scope_rule", "revocation_accountability_boundary", "hazard_labelling", "delegation_surface"]
const VARIANTS := ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation"]
static func reachable(surface: String, delegation_form: String) -> bool:
	if not SURFACES.has(surface) or not DELEGATION_FORMS.has(delegation_form):
		return false
	if surface == "order_priority_totals" and delegation_form == "accountability_rule":
		return false
	if surface == "cancellation_completion_lists" and delegation_form == "scope_of_delegated_power":
		return false
	return true
const HAZARDS := {
	"delegate_shown_revoked_second_shares_delegate": "repaired interim",
	"revoked_returning_direct_after_reload_no_direct": "repaired interim",
	"delegated_by_unrowed_delegator": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"accountability_invented_contrary_rows": "repaired interim",
	"proxied_presented_as_direct": "repaired interim",
	"revoked_presented_as_no_delegation": "repaired interim",
	"no_delegation_collapsed_into_direct": "repaired interim",
}
## Interim delegation: a case is
## delegated only by rowed delegator
## to rowed delegate or proxy, in
## rowed kind within rowed scope;
## unmet scope refused stated,
## never delegated by accident.
static func delegate(delegator_rowed: bool, delegate_rowed: bool, kind_rowed: bool, within_scope: bool) -> String:
	if not delegator_rowed:
		return "delegation_refused_no_rowed_delegator_nothing_delegated_stated"
	if not delegate_rowed:
		return "delegation_refused_no_rowed_delegate_or_proxy_nothing_delegated_stated"
	if not kind_rowed:
		return "delegation_refused_no_rowed_kind_nothing_delegated_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_of_delegated_power_stated_never_delegated"
	return "delegated_rowed_delegator_delegate_kind_scope_stated_never_direct"
## Interim proxy/shared presentation:
## only delegated cases present as
## proxied or shared, only where
## rowed; proxied never direct,
## shared never proxied.
static func present(state: String, proxy_rowed: bool, shared_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "delegated":
		return "presentation_refused_state_" + state + "_stated_never_proxied"
	if shared_rowed:
		return "shared_rowed_sharing_stated_never_proxied_or_direct"
	if not proxy_rowed:
		return "presentation_refused_no_rowed_proxy_case_held_delegated_stated_never_direct"
	return "proxied_rowed_delegate_or_proxy_stated_never_direct"
## Interim revocation/expiry: only
## delegated, proxied, shared or
## revoking revokes, only rowed
## trigger; floor revoked, never
## shown as no-delegation or direct.
static func revoke(state: String, trigger_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "proxied", "shared", "revoking"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking"
	if complete:
		return "revoked_rowed_revocation_complete_stated_never_no_delegation_or_direct"
	return "revoking_rowed_trigger_stated_never_revoked"
static func expire(state: String, expiry_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["delegated", "proxied", "shared"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not expiry_rowed:
		return "expiry_refused_no_rowed_expiry_case_held_stated_never_expired"
	return "expired_rowed_expiry_stated_never_revoked_or_no_delegation"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_delegated_subject_absence_stated_never_blank"
		"no_delegator":
			return "no_delegator_absence_stated_nothing_delegated"
		"no_delegate":
			return "no_delegate_or_proxy_absence_stated_nothing_delegated"
		"no_kind":
			return "no_delegation_kind_absence_stated_nothing_delegated"
		"no_scope":
			return "no_scope_of_delegated_power_absence_stated_never_delegated"
		"no_revocation_trigger":
			return "no_revocation_trigger_absence_stated_never_revoked"
		"no_accountability":
			return "no_accountability_rule_absence_stated_never_invented"
		"no_display_rule":
			return "no_delegation_display_rule_absence_stated_never_shown"
		"no_delegation":
			return "no_delegation_surface_row_stated_never_direct"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"direct":
			return "direct_stated_never_delegated"
		"delegated":
			return "delegated_stated_never_proxied"
		"proxied":
			return "proxied_stated_never_shared_or_direct"
		"shared":
			return "shared_stated_never_revoking"
		"revoking":
			return "revoking_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_refused_or_no_delegation"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_no_delegation"
		"no_delegation":
			return "no_delegation_stated_never_direct"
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
		"delegation_census":
			behaviour = "every surface scheduled job lists order and priority totals workshop and hauling queues repeat entries and cancellation totals and completion lists crossed with every delegation form in the 70.78 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, order and priority totals print no accountability rule of their own and cancellation and completion lists print no scope of delegated power, direct delegated proxied shared revoking revoked refused expired and no-delegation variants distinct, absence stated never blank, no-delegation row explicit never direct"
		"delegation_tuple":
			behaviour = "the full 70.78 delegation tuple prints per row interim citing template restating none, delegated subject delegator delegate or proxy delegation kind scope of delegated power revocation trigger accountability rule display rule recording, subjects scheduled entry order queue figure repeat entry standing schedule list, delegators scheduler definition queue designation priority state repeat category exactly as rowed, neighbours substitution authority obligation custody identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"delegation_scope_rule":
			behaviour = "delegation and scope rows state interim what is delegated by which delegator to which delegate or proxy in which kind and what scope revocation trigger and accountability rule decide direct delegated proxied shared revoking revoked refused expired, delegating only rowed rule never display accident or unrowed delegator, proxied or shared only where rowed, genuine job-list burrow manager binds heap-capped auction strict priority manager precedence printed"
		"revocation_accountability_boundary":
			behaviour = "revocation accountability rows state interim revocation trigger what power is kept or withdrawn and revoked rather than revoking, no invented classic condition, delegated cases held shared prioritised merged released or left direct exactly as stated, proxied apart from direct revoked apart from no-delegation, boundary absences stated, save load transform transfer preserve tuple or recomputation point, revoked never returns merely direct where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, delegate shown for revoked case while second silently shares and revoked returning merely direct after save load where no direct rowed and unrowed delegator or scope and accountability invented and proxied as direct revoked as no-delegation no-delegation as direct ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"delegation_surface":
			behaviour = "each row states subject delegator delegate kind scope revocation accountability display recording full 70.78 tuple and variant interim, proxied distinguishable from direct revoked from no-delegation no-delegation from direct, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "delegation_census": "delegation census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "delegation_tuple": "delegation tuple interim citing 70.78, none classic", "delegation_scope_rule": "delegation scope interim rowed delegator only, none classic", "revocation_accountability_boundary": "revocation accountability interim, proxied never direct, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "delegation_surface": "delegation surface interim unknown never delegated, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed delegator scope invented accountability proxied as direct revoked as no-delegation no-delegation as direct", "unknown_surface": "unknown surface interim represented unknown never delegated direct or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("delegate shown revoked second shares delegate")
	if b: flags.append("revoked returned direct after reload no direct rowed")
	if c: flags.append("delegated by unrowed delegator")
	if d: flags.append("accepted beyond unrowed scope of delegated power")
	if e: flags.append("accountability invented contrary to rows")
	if f: flags.append("proxied presented as direct")
	if g: flags.append("revoked presented as no-delegation")
	if h: flags.append("no-delegation collapsed into direct")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in DELEGATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "delegation_forms": DELEGATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * DELEGATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * DELEGATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
