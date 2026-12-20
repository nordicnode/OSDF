class_name DecisionDeferralBudget
extends RefCounted
## Prompt 14.32 sole owner: decision
## deferral under budget, stale intent,
## aging classes and degraded rules.
## Cites 14.29 decision phase, 14.30
## re-decision cadence, 14.31 equal-priority
## breakers, 14.33 order acceptance, 14.6
## deferral semantics, 14.17 aging rates and
## caps; none restated. Agency register and
## preemption legs cite 140.12 and 88.8,
## arbitration matrix 177.12, ladder and
## register 218.47 and 284.33, cadence
## register 286.14, intent record and ladder
## 379.5 and 373.8; never restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: zero budget,
## defer, stale, aging or starvation tokens
## in genuine 0.47.05 interface, d_init and
## announcements text and only an unrelated
## texture-averaging line in init (grep
## verified). The only shipped caps are the
## frame-rate caps FPS_CAP:100 and
## G_FPS_CAP:50 (init :91,95), which are not
## decision budgets. IDLERS:TOP (d_init :236)
## is a display setting, never deferral
## evidence. Whether classic has any decision
## budget or deferral analogue is unpinned;
## the budget below is project-invented and
## every row candidate, project-chosen and
## non-classic, PARTIAL naming
## VERIFY-198-01-F18-14-32-deferral, spec
## VERIFY-31.7-decision-deferral, deadline
## before consumers rely on this insert. No
## row may be described as reproducing
## classic deferral.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-198-01-F18-14-32-deferral"
const SPEC_VERIFY := "VERIFY-31.7-decision-deferral"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "idlers_display_setting_evidenced": true, "classic_decision_budget_evidenced": false, "classic_deferral_analogue_evidenced": false, "stale_intent_field_evidenced": false, "degraded_rule_evidenced": false, "aging_class_evidenced": false, "recovery_order_evidenced": false}
const SURFACES := ["idle_work_rescan", "need_interrupt", "flee_threat_response", "military_obey", "mood_claim", "cancellation_retry", "blocked_job_retest"]
const FORMS := ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"]
const REACHABLE := {
	"idle_work_rescan": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"need_interrupt": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"flee_threat_response": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"military_obey": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"mood_claim": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"cancellation_retry": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"],
	"blocked_job_retest": ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling"],
}
const HAZARDS := {
	"unbounded_stale_intent": "repaired interim",
	"safety_deferred_behind_routine_scans_unrowed": "repaired interim",
	"degraded_rule_simplifications_unprinted": "repaired interim",
	"row_presented_as_classic_deferral": "repaired interim",
	"decision_work_reclassified_to_evade_budget": "repaired interim",
	"consumer_private_deferral_policy": "repaired interim",
}
## Interim deferral verdict per class,
## project-chosen: safety classes flee and
## need collapse never inherit the routine
## default and decide by a named cheap
## degraded rule printed in full below;
## routine classes keep current intent and
## idle re-scan goes idle. No verdict
## reproduces classic deferral.
static func verdict(decision_class: String) -> String:
	match decision_class:
		"idle_work_rescan":
			return "go_idle"
		"need_interrupt":
			return "cancel_at_pinned_need_threshold"
		"flee_threat_response":
			return "degraded_rule_flee_directly_away_ignoring_path_quality"
		"military_obey", "mood_claim", "cancellation_retry", "blocked_job_retest":
			return "keep_current_intent"
	return ""
## Interim aging class and stale-age cap in
## ticks, project-chosen citing 14.17 rates
## and caps and 14.6 starvation semantics
## restated none: safety ages fastest,
## military and mood next, routine slowest.
## Unbounded stale intent is forbidden;
## beyond the cap deferral is no longer
## lawful and the decision must run.
static func aging_class(decision_class: String) -> String:
	match decision_class:
		"flee_threat_response", "need_interrupt":
			return "safety_fast"
		"military_obey", "mood_claim":
			return "priority_medium"
		"idle_work_rescan", "cancellation_retry", "blocked_job_retest":
			return "routine_slow"
	return ""
static func stale_age_cap(decision_class: String) -> int:
	match decision_class:
		"flee_threat_response":
			return 1
		"need_interrupt":
			return -1
		"military_obey":
			return 25
		"mood_claim":
			return 50
		"idle_work_rescan", "cancellation_retry", "blocked_job_retest":
			return 200
	return -1
## Pinned deferral bound discharge batch 10:
## hunger 65000, thirst 35000, sleep none
## documented (-1). No separate cap timer.
static func need_cancel_threshold(kind: String) -> int:
	match kind:
		"hunger": return 65000
		"thirst": return 35000
		"drowsiness": return -1
	return -1
static func may_defer(decision_class: String, stale_age: int) -> bool:
	var cap := stale_age_cap(decision_class)
	if cap < 0:
		return false
	return stale_age < cap
## At the cap the decision preempts budget
## from the named lower class interim; when
## even that is insufficient the lowest
## routine class yields and the player
## observes only the printed symptom, never
## a silent cap failure.
static func preempts_from(decision_class: String) -> String:
	match decision_class:
		"flee_threat_response", "need_interrupt":
			return "idle_work_rescan"
		"military_obey", "mood_claim":
			return "cancellation_retry"
		"idle_work_rescan", "cancellation_retry", "blocked_job_retest":
			return "own_class_oldest_first"
	return ""
## Interim stale-intent guards checked every
## tick outside the decision budget: target
## destroyed, path lethal, player order
## retracting intent citing 14.33, threat
## transition citing 12.44 each invalidate
## stale intent immediately regardless of
## budget for keep-intent classes, so no
## unit walks into danger on stale intent
## because fleeing sat behind routine scans.
static func guard_invalidates(decision_class: String, guard: String) -> bool:
	if verdict(decision_class) == "":
		return false
	return guard in ["target_destroyed", "path_lethal", "order_retracted", "threat_transition"]
## Interim accounting boundary: decision
## evaluation, path queries a decision
## triggers and tie-breaking draws citing
## 14.31 count against the budget;
## perception and intent-field updates
## citing 16.11 do not, so no subsystem
## evades deferral by reclassifying its
## decisions as simulation work. Classic
## shows no intent or stale-intent field.
static func counts_against_budget(work: String) -> bool:
	return work in ["decision_evaluation", "decision_path_query", "tie_break_draw"]
## Interim recovery order when budget
## returns: safety class first, then oldest
## stale decision, ties citing 14.31, capped
## per tick so recovery never re-decides the
## whole fortress in one tick recreating the
## herd 14.30 forbids. Deferral is never
## announced, only observable through unit
## behaviour, candidate interim ruling.
const RECOVERY_PER_TICK := 8
static func recovery_rank(decision_class: String) -> int:
	match aging_class(decision_class):
		"safety_fast":
			return 0
		"priority_medium":
			return 1
		"routine_slow":
			return 2
	return -1
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim, safety degraded rules are atomic cheap decisions with no partial computation to keep discard or resume"
	if reachable:
		match form:
			"deferral_verdict":
				behaviour = "verdict printed per class interim project-chosen, keep current intent go idle or a named cheap degraded rule printed in full including what information it ignores so its difference from the full decision is reviewable, safety classes fleeing and need collapse explicit and never inheriting the routine default, no verdict described as reproducing classic deferral while the budget is project-invented"
			"aging_class":
				behaviour = "aging classes printed interim citing 14.17 for rates and caps and 14.6 for starvation semantics restating neither, safety aging fastest priority next routine slowest, need military and mood never aging at the routine job-scan rate by default, every rate candidate project-chosen non-classic"
			"stale_age_cap":
				behaviour = "maximum stale-intent age printed per class interim beyond which deferral is no longer lawful and the decision must run preempting budget from the named lower class, unbounded stale intent forbidden in every row, at the cap when even preempted budget is insufficient the lowest routine class yields and the player observes only the printed symptom rather than the cap failing silently"
			"stale_intent_guards":
				behaviour = "guard conditions invalidate stale intent immediately regardless of budget interim, target destroyed path lethal player order retracting intent citing 14.33 and threat transition citing 12.44, guards checked every tick outside the decision budget distinguished from re-decisions inside it with each guard owner named by citation, a unit walking into danger on stale intent behind routine scans with no printed row authorising that ordering a defect"
			"accounting_boundary":
				behaviour = "work counting against the decision budget printed interim, decision evaluation path queries a decision triggers and tie-breaking draws citing 14.31 counting, perception and intent-field updates citing 16.11 not counting, no subsystem evading deferral rows by reclassifying decisions as simulation work nor starved by accounting it does not control, accounting changes behaviour changes requiring a row change here not a silent optimisation, classic showing no intent or stale-intent field"
			"partial_work_fate":
				behaviour = "partially computed decision kept discarded or resumed exactly as printed interim citing 14.6 partial-work semantics restated none, resumed work never re-deciding from changed state without the stale guards re-checked, partial fate never chosen privately by a consumer"
			"recovery_order":
				behaviour = "recovery order printed interim safety class first then oldest stale decision with ties citing 14.31, capped per tick so recovery never re-decides the whole fortress in one tick recreating the thundering herd 14.30 forbids, deferral never announced to the player and only observable through unit behaviour as a candidate interim ruling labelled project-chosen"
			"observable_symptom":
				behaviour = "observable symptom printed per class interim citing its owners, a unit visibly idle through classic surfaces No Job in the job list and the Idlers count or a blocked job awaiting retest, classic showing no intent or stale-intent field so any intent-field readout is a project surface labelled as such never presented as a classic field"
			"unevidenced_labelling":
				behaviour = "every verdict aging rate cap guard accounting and recovery row prints candidate interim project-chosen non-classic, zero budget or deferral tokens in genuine interface d_init and announcements text, genuine pins only FPS_CAP:100 and G_FPS_CAP:50 frame-rate caps which are not decision budgets and IDLERS display setting, no row described as classic until staged genuine evidence discharges VERIFY-31.7-decision-deferral, a pinned finding classic has no deferral an acceptable discharge making every row explicitly non-classic project policy"
	return {"ok": true, "classic": false, "reachable": reachable, "deferral_verdict": "deferral verdict interim as rowed, safety explicit, none classic", "aging_class": "aging class interim as rowed, 14.17 and 14.6 cited, none classic", "stale_age_cap": "stale-age cap interim as rowed, bounded always, none classic", "stale_intent_guards": "stale-intent guards interim as rowed, outside budget, none classic", "accounting_boundary": "accounting boundary interim as rowed, no reclassification, none classic", "partial_work_fate": "partial-work fate interim as rowed, 14.6 cited, none classic", "recovery_order": "recovery order interim as rowed, capped per tick, none classic", "observable_symptom": "observable symptom interim as rowed, classic surfaces only, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, none classic", "persistence": "persistence interim, stale age and deferred state survive save and load unchanged citing their persistence owner, a cap never reset silently by loading", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed decision class gets no invented verdict", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(unbounded_stale_intent: bool, safety_deferred_behind_routine_scans_unrowed: bool, degraded_rule_simplifications_unprinted: bool, row_presented_as_classic_deferral: bool, decision_work_reclassified_to_evade_budget: bool, consumer_private_deferral_policy: bool) -> Dictionary:
	var flags: Array = []
	if unbounded_stale_intent:
		flags.append("unbounded stale intent")
	if safety_deferred_behind_routine_scans_unrowed:
		flags.append("safety decision deferred behind routine scans unrowed")
	if degraded_rule_simplifications_unprinted:
		flags.append("degraded rule simplifications unprinted")
	if row_presented_as_classic_deferral:
		flags.append("row presented as classic deferral")
	if decision_work_reclassified_to_evade_budget:
		flags.append("decision work reclassified to evade budget")
	if consumer_private_deferral_policy:
		flags.append("consumer inventing a private deferral policy")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
