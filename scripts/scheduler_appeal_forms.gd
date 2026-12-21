class_name SchedulerAppealForms
extends RefCounted
## Prompt 14.92 sole owner: interim
## scheduler appeal forms, appealed
## subject, appellant and reviewer,
## appeal kind, grounds, review,
## stay, outcome, display and
## recording. Cites host 14.91,
## neighbours inheritance 85,
## attestation 84, authority 52,
## obligation 53, identity 58,
## failure 47, absence 43,
## signalling 77, template 70.81,
## registers 140.66/444.63 by
## label; none restated. No live
## consumers rewired, no screen
## changed, no visual debt.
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
## job-list x removes the worker;
## manager and queue surfaces are
## pinned as surfaces only, never
## as classic appeal. Zero appeal,
## appellant, reviewer, overturned
## or remanded vocabulary in
## genuine interface, d_init, init
## and announcements (grep
## 2026-12-20). Interim candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-265-01-F18-14-92-appeal,
## spec VERIFY-86-01-F20-14-92-appeal,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-265-01-F18-14-92-appeal"
const SPEC_VERIFY := "VERIFY-86-01-F20-14-92-appeal"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "appealed_subject_evidenced": false, "appellant_evidenced": false, "reviewer_evidenced": false, "appeal_kind_evidenced": false, "appeal_grounds_evidenced": false, "review_method_evidenced": false, "stay_suspension_rule_evidenced": false, "appeal_outcome_evidenced": false, "appeal_display_rule_evidenced": false, "appeal_recording_evidenced": false}
const SURFACES := ["job_task_scheduler_entries", "work_order_manager_lists", "priority_queue_entries", "scheduled_event_records", "scheduler_warning_status_lists"]
const APPEAL_FORMS := ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"]
const FORMS := ["appeal_census", "appeal_tuple", "appeal_review_rule", "stay_withdrawal_boundary", "hazard_labelling", "appeal_surface"]
const VARIANTS := ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal"]
static func reachable(surface: String, appeal_form: String) -> bool:
	if not SURFACES.has(surface) or not APPEAL_FORMS.has(appeal_form):
		return false
	if surface == "priority_queue_entries" and appeal_form == "stay_suspension_rule":
		return false
	if surface == "scheduler_warning_status_lists" and appeal_form == "review_method":
		return false
	return true
const HAZARDS := {
	"overturned_shown_withdrawn_second_shares_review": "repaired interim",
	"withdrawn_returning_no_appeal_after_reload": "repaired interim",
	"appealed_by_unrowed_appellant": "repaired interim",
	"accepted_beyond_unrowed_grounds": "repaired interim",
	"stay_outcome_invented_contrary_rows": "repaired interim",
	"overturned_presented_as_merely_under_review": "repaired interim",
	"withdrawn_presented_as_no_appeal": "repaired interim",
	"no_appeal_collapsed_into_unappealed": "repaired interim",
}
## Interim appeal: a case is
## appealed only by rowed
## appellant to rowed reviewer in
## rowed kind on rowed grounds;
## unmet refused stated, never
## appealed by display accident.
static func appeal(appellant_rowed: bool, reviewer_rowed: bool, kind_rowed: bool, grounds_rowed: bool, within_grounds: bool) -> String:
	if not appellant_rowed:
		return "appeal_refused_no_rowed_appellant_nothing_appealed_stated"
	if not reviewer_rowed:
		return "appeal_refused_no_rowed_reviewer_nothing_appealed_stated"
	if not kind_rowed:
		return "appeal_refused_no_rowed_kind_nothing_appealed_stated"
	if not grounds_rowed:
		return "appeal_refused_no_rowed_grounds_nothing_appealed_stated"
	if not within_grounds:
		return "refused_beyond_rowed_grounds_stated_never_appealed"
	return "appealing_rowed_appellant_reviewer_kind_grounds_stated_never_under_review_or_unappealed"
## Interim review presentation:
## only appealing cases enter
## review, only rowed review
## method decides upheld,
## overturned or remanded;
## overturned never merely
## under-review.
static func present(state: String, review_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "appealing":
		return "presentation_refused_state_" + state + "_stated_never_under_review"
	if not review_rowed:
		return "presentation_refused_no_rowed_review_case_held_appealing_stated_never_under_review"
	match outcome:
		"upheld":
			return "upheld_rowed_review_stated_never_overturned_or_under_review"
		"overturned":
			return "overturned_rowed_review_stated_never_merely_under_review"
		"remanded":
			return "remanded_rowed_review_stated_never_under_review_or_withdrawn"
	return "under_review_rowed_review_stated_never_upheld_or_overturned"
## Interim withdrawal/lapse: only
## appealing or under-review
## withdraws, only rowed trigger;
## floor withdrawn, never shown
## as no-appeal or unappealed.
## Lapsed apart from withdrawn.
static func withdraw(state: String, trigger_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["appealing", "under_review"].has(state):
		return "withdrawal_refused_state_" + state + "_stated_never_withdrawn"
	if not trigger_rowed:
		return "withdrawal_refused_no_rowed_trigger_case_held_stated_never_withdrawn"
	if complete:
		return "withdrawn_rowed_withdrawal_complete_stated_never_no_appeal_or_unappealed"
	return "withdrawing_rowed_trigger_stated_never_withdrawn"
static func lapse(state: String, lapse_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["appealing", "under_review"].has(state):
		return "lapse_refused_state_" + state + "_stated_never_lapsed"
	if not lapse_rowed:
		return "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed"
	return "lapsed_rowed_lapse_stated_never_withdrawn_or_no_appeal"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_appealed_subject_absence_stated_never_blank"
		"no_appellant":
			return "no_appellant_absence_stated_nothing_appealed"
		"no_reviewer":
			return "no_reviewer_absence_stated_nothing_appealed"
		"no_kind":
			return "no_appeal_kind_absence_stated_nothing_appealed"
		"no_grounds":
			return "no_appeal_grounds_absence_stated_never_appealed"
		"no_review":
			return "no_review_method_absence_stated_never_reviewed"
		"no_stay":
			return "no_stay_suspension_rule_absence_stated_never_stayed"
		"no_outcome":
			return "no_appeal_outcome_absence_stated_never_decided"
		"no_display_rule":
			return "no_appeal_display_rule_absence_stated_never_shown"
		"no_appeal":
			return "no_appeal_surface_row_stated_never_unappealed"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unappealed":
			return "unappealed_stated_never_appealing"
		"appealing":
			return "appealing_stated_never_under_review"
		"under_review":
			return "under_review_stated_never_upheld"
		"upheld":
			return "upheld_stated_never_overturned"
		"overturned":
			return "overturned_stated_never_remanded_or_merely_under_review"
		"remanded":
			return "remanded_stated_never_withdrawn"
		"withdrawn":
			return "withdrawn_stated_never_lapsed_or_no_appeal"
		"lapsed":
			return "lapsed_stated_never_no_appeal"
		"no_appeal":
			return "no_appeal_stated_never_unappealed"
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
		"appeal_census":
			behaviour = "every surface job and task scheduler entries work order and manager lists priority and queue entries scheduled event records and scheduler warning and status lists crossed with every appeal form in the 70.81 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, priority and queue entries print no stay or suspension rule of their own and scheduler warning and status lists print no review method, unappealed appealing under-review upheld overturned remanded withdrawn lapsed and no-appeal variants distinct, absence stated never blank, no-appeal row explicit never unappealed"
		"appeal_tuple":
			behaviour = "the full 70.81 appeal tuple prints per row interim citing template restating none, appealed subject appellant reviewer appeal kind grounds review method stay or suspension rule outcome display rule recording, subjects scheduler entry work order queue entry priority record event entry, appellants ordering entry scheduler category manager party queue request status record, reviewers reviewing manager entry work-order list queue surface priority category scheduler record exactly as rowed, neighbours inheritance attestation authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"appeal_review_rule":
			behaviour = "appeal and review rows state interim what is appealed by which appellant to which reviewer in which kind and what grounds review method and stay or suspension rule decide unappealed appealing under-review upheld overturned remanded withdrawn lapsed, appealing and overturned only where rowed never display accident or unrowed appellant, genuine job-list burrow manager binds heap-capped auction strict priority manager precedence printed"
		"stay_withdrawal_boundary":
			behaviour = "stay withdrawal rows state interim trigger what stay is kept lifted or withdrawn and withdrawn rather than appealing lapsed rather than withdrawn remanded rather than merely under-review, no invented classic condition, appealed cases held stayed re-heard prioritised merged released or left unappealed exactly as stated, overturned apart from under-review withdrawn apart from no-appeal, boundary absences stated, save load transform transfer preserve tuple or recomputation point, withdrawn never returns merely no-appeal where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, overturned shown for withdrawn case while second silently shares review and withdrawn returning merely no-appeal after save load where no no-appeal rowed and unrowed appellant or grounds and stay outcome invented and overturned as merely under-review withdrawn as no-appeal no-appeal as unappealed ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"appeal_surface":
			behaviour = "each row states subject appellant reviewer kind grounds review stay outcome display recording full 70.81 tuple and variant interim, overturned distinguishable from under-review withdrawn from no-appeal no-appeal from unappealed, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "appeal_census": "appeal census interim, five surfaces ten forms forty-eight reachable two impossible, none classic", "appeal_tuple": "appeal tuple interim citing 70.81, none classic", "appeal_review_rule": "appeal review interim rowed appellant only, none classic", "stay_withdrawal_boundary": "stay withdrawal interim, overturned never merely under-review, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "appeal_surface": "appeal surface interim unknown never appealed, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed appellant grounds stay invented overturned as under-review withdrawn as no-appeal no-appeal as unappealed", "unknown_surface": "unknown surface interim represented unknown never appealed unappealed or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("overturned shown withdrawn second shares review")
	if b: flags.append("withdrawn returned no-appeal after reload none rowed")
	if c: flags.append("appealed by unrowed appellant")
	if d: flags.append("accepted beyond unrowed grounds")
	if e: flags.append("stay outcome invented contrary to rows")
	if f: flags.append("overturned presented as merely under-review")
	if g: flags.append("withdrawn presented as no-appeal")
	if h: flags.append("no-appeal collapsed into unappealed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in APPEAL_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "appeal_forms": APPEAL_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * APPEAL_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * APPEAL_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
