class_name SchedulerCommitmentForms
extends RefCounted
## Prompt 14.98 sole owner: interim scheduler commitment forms, committed subject and committing party, trigger, scope, duration, release rule, breach consequence, display and recording. Cites host 14.97, neighbours consent 91, reciprocity 90, authority 52, obligation 53, appeal 86, failure 47, absence 43, signalling 77, template 70.87, registers 140.72/444.69 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped announcements pin MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; interface pins MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MENU_CONFIRM and manager binds. Staged 14.48 genuine: mandate expiry sentencing justice-gated, beating only in samples, export carry-off crime exact. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Zero commitment or pledge vocabulary in genuine init text (grep 2026-12-21, all seven init files count 0 for both words); mandate/manager surfaces pinned as surfaces only, never as classic scheduler commitment. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-271-01-F18-14-98-commitment, spec VERIFY-92-01-F20-14-98-commitment, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-271-01-F18-14-98-commitment"
const SPEC_VERIFY := "VERIFY-92-01-F20-14-98-commitment"
const GENUINE := {"mandate_announcements_evidenced": true, "manager_conditions_confirm_binds_evidenced": true, "mandate_sentencing_justice_gated_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "committed_subject_evidenced": false, "committing_party_evidenced": false, "commitment_trigger_evidenced": false, "commitment_scope_evidenced": false, "commitment_duration_evidenced": false, "release_rule_evidenced": false, "breach_consequence_evidenced": false, "commitment_display_rule_evidenced": false, "commitment_recording_evidenced": false}
const SURFACES := ["job_schedule_entries", "order_queue_rows", "workshop_order_lists", "manager_order_entries", "scheduled_task_displays"]
const COMMITMENT_FORMS := ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"]
const FORMS := ["commitment_census", "commitment_tuple", "commitment_grant_rule", "expiry_release_boundary", "hazard_labelling", "commitment_surface"]
const VARIANTS := ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment"]
static func reachable(surface: String, commitment_form: String) -> bool:
	if not SURFACES.has(surface) or not COMMITMENT_FORMS.has(commitment_form):
		return false
	if surface == "scheduled_task_displays" and commitment_form == "breach_consequence":
		return false
	if surface == "order_queue_rows" and commitment_form == "commitment_duration":
		return false
	return true
const HAZARDS := {
	"breached_shown_fulfilled_second_shares_commitment": "repaired interim",
	"released_returning_uncommitted_after_reload": "repaired interim",
	"committed_by_unrowed_party": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"commitment_outcome_invented_contrary_rows": "repaired interim",
	"breached_presented_as_merely_conditional": "repaired interim",
	"released_presented_as_no_commitment": "repaired interim",
	"no_commitment_collapsed_into_uncommitted": "repaired interim",
}
static func commit(party_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not party_rowed:
		return "commitment_refused_no_rowed_party_nothing_committed_stated"
	if not trigger_rowed:
		return "commitment_refused_no_rowed_trigger_nothing_committed_stated"
	if not scope_rowed:
		return "commitment_refused_no_rowed_scope_nothing_committed_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_committed_or_no_commitment"
	return "committed_rowed_party_trigger_scope_stated_never_offered_or_uncommitted"
static func present(state: String, duration_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "offered":
		return "presentation_refused_state_" + state + "_stated_never_committed"
	if not duration_rowed:
		return "presentation_refused_no_rowed_duration_case_held_offered_stated_never_committed"
	match outcome:
		"committed":
			return "committed_rowed_duration_stated_never_merely_offered"
		"conditional":
			return "conditional_rowed_duration_stated_never_committed_or_breached"
		"active":
			return "active_rowed_duration_stated_never_fulfilled_or_committed"
		"fulfilled":
			return "fulfilled_rowed_duration_stated_never_merely_active_or_breached"
		"expired":
			return "expired_rowed_duration_stated_never_released_or_no_commitment"
		"released":
			return "released_rowed_duration_stated_never_expired_or_no_commitment"
		"breached":
			return "breached_rowed_duration_stated_never_conditional_or_no_commitment"
	return "offered_rowed_duration_stated_never_committed_or_uncommitted"
static func release(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["committed", "conditional", "active"].has(state):
		return "release_refused_state_" + state + "_stated_never_released"
	if not rule_rowed:
		return "release_refused_no_rowed_rule_case_held_stated_never_released"
	return "released_rowed_rule_stated_never_expired_breached_or_no_commitment"
static func breach(state: String, consequence_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["committed", "conditional", "active"].has(state):
		return "breach_refused_state_" + state + "_stated_never_breached"
	if not consequence_rowed:
		return "breach_refused_no_rowed_consequence_case_held_stated_never_breached"
	return "breached_rowed_consequence_stated_never_conditional_fulfilled_or_no_commitment"
static func expire(state: String, duration_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["committed", "conditional", "active"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not duration_rowed:
		return "expiry_refused_no_rowed_duration_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_duration_elapsed_stated_never_released_or_no_commitment"
	return "standing_rowed_duration_stated_never_expired"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_committed_subject_absence_stated_never_blank"
		"no_party":
			return "no_committing_party_absence_stated_nothing_committed"
		"no_trigger":
			return "no_commitment_trigger_absence_stated_nothing_committed"
		"no_scope":
			return "no_commitment_scope_absence_stated_nothing_committed"
		"no_duration":
			return "no_commitment_duration_absence_stated_never_committed"
		"no_release_rule":
			return "no_release_rule_absence_stated_never_released"
		"no_breach_consequence":
			return "no_breach_consequence_absence_stated_never_breached"
		"no_display_rule":
			return "no_commitment_display_rule_absence_stated_never_shown"
		"no_commitment":
			return "no_commitment_surface_row_stated_never_uncommitted"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"uncommitted":
			return "uncommitted_stated_never_offered"
		"offered":
			return "offered_stated_never_committed"
		"committed":
			return "committed_stated_never_conditional_or_merely_offered"
		"conditional":
			return "conditional_stated_never_active_or_breached"
		"active":
			return "active_stated_never_fulfilled"
		"fulfilled":
			return "fulfilled_stated_never_expired_or_breached"
		"expired":
			return "expired_stated_never_released"
		"released":
			return "released_stated_never_breached_or_no_commitment"
		"breached":
			return "breached_stated_never_conditional_or_no_commitment"
		"no_commitment":
			return "no_commitment_stated_never_uncommitted"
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
		"commitment_census":
			behaviour = "every surface job schedule entries order queue rows workshop order lists manager order entries scheduled task displays crossed with every commitment form in the 70.87 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, scheduled task displays print no breach consequence of their own and order queue rows print no commitment duration, uncommitted offered committed conditional active fulfilled expired released breached and no-commitment variants distinct, absence stated never blank, no-commitment row explicit never uncommitted"
		"commitment_tuple":
			behaviour = "the full 70.87 commitment tuple prints per row interim citing template restating none, committed subject committing party commitment trigger commitment scope commitment duration release rule breach consequence display rule recording, subjects job schedule entry order queue row workshop order entry manager order entry scheduled task display, parties committing schedule designation queue state order category task state exactly as rowed, neighbours consent reciprocity authority obligation appeal failure absence signalling cited by label, absent fields stated, variants distinct"
		"commitment_grant_rule":
			behaviour = "commitment rows state interim what subject is committed by which party on which trigger within which scope and what duration release rule and breach consequence decide uncommitted offered committed conditional active fulfilled expired released breached, committed only where rowed never display accident or unrowed party, genuine mandate announcements manager conditions confirm binds heap-capped auction strict priority manager precedence printed"
		"expiry_release_boundary":
			behaviour = "expiry release breach rows state interim trigger whether case restored narrowed released or left standing and expired rather than released breached rather than conditional fulfilled rather than merely active committed rather than merely offered, no invented classic condition, breached and released cases held re-examined prioritised divided merged released or left uncommitted exactly as stated, committed apart from offered breached apart from no-commitment, boundary absences stated, save load transfer preserve tuple or recomputation point, released never returns merely uncommitted where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, breached shown fulfilled while second silently shares commitment and released returning merely uncommitted after save load where no uncommitted rowed and unrowed party or scope and commitment outcome invented and breached as merely conditional released as no-commitment no-commitment as uncommitted ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"commitment_surface":
			behaviour = "each row states subject party trigger scope duration release rule breach consequence display recording full 70.87 tuple and variant interim, breached distinguishable from conditional released from no-commitment no-commitment from uncommitted, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "commitment_census": "commitment census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "commitment_tuple": "commitment tuple interim citing 70.87, none classic", "commitment_grant_rule": "commitment grant interim rowed party only, none classic", "expiry_release_boundary": "expiry release interim, breached never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "commitment_surface": "commitment surface interim unknown never committed, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed party trigger scope invented breached as conditional released as no-commitment no-commitment as uncommitted", "unknown_surface": "unknown surface interim represented unknown never committed uncommitted or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("breached shown fulfilled second shares commitment")
	if b: flags.append("released returned uncommitted after reload none rowed")
	if c: flags.append("committed by unrowed party")
	if d: flags.append("accepted beyond unrowed scope")
	if e: flags.append("commitment outcome invented contrary to rows")
	if f: flags.append("breached presented as merely conditional")
	if g: flags.append("released presented as no-commitment")
	if h: flags.append("no-commitment collapsed into uncommitted")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in COMMITMENT_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "commitment_forms": COMMITMENT_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * COMMITMENT_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * COMMITMENT_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
