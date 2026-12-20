class_name DecisionCadenceFamily
extends RefCounted
## Prompt 14.30 sole owner: decision cadence
## family, how often each decision class
## re-decides. Cites 14.29 phase, 14.31
## tie-breaking, 14.32 budget deferral, 14.33
## order acceptance, 14.4 boundary collisions,
## 14.21 per-unit phase derivation, 14.22 missed
## periods; none restated. Agency/preemption/
## arbitration/ladder/cadence/intent registers
## cite 140.12, 88.8, 177.12, 218.47, 284.33,
## 286.14, 379.5 and 373.8, never restated. No
## live consumers rewired, no screen changed.
## Genuine evidence first: zero rescan,
## decision-cadence, need-check, blocked-retest,
## stagger or thundering tokens in genuine
## 0.47.05 interface, d_init, init and
## announcements text (grep verified, 0 hits all
## four). IDLERS (d_init :236) and
## SET_LABOR_LISTS (d_init :240) are display and
## labour-list settings, never cadence evidence.
## Genuine pins only: init :91 FPS_CAP:100,
## :95 G_FPS_CAP:50, cap 0 uncapped. Idle
## re-scan, need re-evaluation and blocked-job
## retest cadences unevidenced, project-chosen,
## no classic period, trigger or stagger implied;
## synchrony, thundering herd, container-order
## arbitration and silent-clearing stranding are
## hypothetical project risks only, never classic
## options or failure modes. Interim rows
## candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-196-01-F18-14-30-cadence, spec
## VERIFY-31.5-decision-cadence, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-196-01-F18-14-30-cadence"
const SPEC_VERIFY := "VERIFY-31.5-decision-cadence"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "fps_cap_zero_uncapped_evidenced": true, "idlers_display_setting_evidenced": true, "idle_rescan_cadence_evidenced": false, "need_reevaluation_cadence_evidenced": false, "blocked_retest_cadence_evidenced": false, "stagger_rule_evidenced": false, "synchrony_behaviour_evidenced": false, "silent_clearing_behaviour_evidenced": false}
const SURFACES := ["idle_work_rescan", "need_reevaluation", "blocked_job_retest", "threat_redecision", "mood_claim_recheck", "cancellation_retry", "military_order_recheck"]
const FORMS := ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "need_check_asymmetry", "assertable_surface", "tuple_fields", "unevidenced_labelling"]
const REACHABLE := {
	"idle_work_rescan": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"need_reevaluation": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "need_check_asymmetry", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"blocked_job_retest": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"threat_redecision": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"mood_claim_recheck": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"cancellation_retry": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"military_order_recheck": ["cadence_table", "stagger_rule", "silent_clearing", "missed_periods", "boundary_collisions", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
}
const HAZARDS := {
	"all_units_same_tick_by_default": "repaired interim",
	"synchrony_presented_classic": "repaired interim",
	"cadence_presented_classic_or_idlers_cited": "repaired interim",
	"blocked_job_no_retest_path": "repaired interim",
	"class_neither_period_nor_trigger": "repaired interim",
	"collision_order_by_call_order": "repaired interim",
}
## Interim periods in ticks, project-chosen, no
## classic period implied. Threat, mood and
## military classes are event-advanced: the
## named event fires immediately and the period
## is only the backstop re-check.
static func period(decision_class: String) -> int:
	match decision_class:
		"idle_work_rescan":
			return 100
		"need_reevaluation":
			return 50
		"blocked_job_retest":
			return 200
		"threat_redecision":
			return 10
		"mood_claim_recheck":
			return 100
		"cancellation_retry":
			return 200
		"military_order_recheck":
			return 25
	return 0
static func event_trigger(decision_class: String) -> String:
	match decision_class:
		"threat_redecision":
			return "threat_perceived_or_cleared"
		"mood_claim_recheck":
			return "mood_onset_or_workshop_freed"
		"military_order_recheck":
			return "order_issued_or_changed"
	return ""
## Per-unit stagger interim citing 14.21
## derivation: offset from unit identity, phase
## survives save and load and job changes, is
## not re-derived on mood or military
## interruption, so next decision tick is
## unchanged by interruption. Synchrony ruled
## for no class interim.
static func phase_offset(unit_id: int, decision_class: String) -> int:
	var p := period(decision_class)
	if p <= 0:
		return -1
	return posmod(unit_id, p)
static func due(unit_id: int, decision_class: String, tick: int) -> bool:
	var p := period(decision_class)
	if p <= 0:
		return false
	return posmod(tick - phase_offset(unit_id, decision_class), p) == 0
## Silent clearing interim: a blocker clearing
## with no observed event is retested within
## one printed period, never beyond, and no
## blocked job waits short of player
## intervention only.
static func max_wait_after_clearing(decision_class: String) -> int:
	return period(decision_class)
## Missed periods interim citing 14.22 restated
## none: threat and military fire immediately
## on resumption, every other class coalesces
## with its next period, never burst-replaying
## every missed decision.
static func missed_period_rule(decision_class: String) -> String:
	match decision_class:
		"threat_redecision", "military_order_recheck":
			return "fire_immediately_on_resumption"
		"idle_work_rescan", "need_reevaluation", "blocked_job_retest", "mood_claim_recheck", "cancellation_retry":
			return "coalesce_with_next_period"
	return ""
## Boundary collisions interim citing 14.4
## restated none: printed order, never
## subsystem call order; an earlier decision
## defers a later co-due class to its next
## period rather than cancelling it outright;
## at most three decisions per unit per tick;
## equal-priority outcomes cite 14.31.
static func collision_order() -> Array:
	return ["threat_redecision", "military_order_recheck", "mood_claim_recheck", "need_reevaluation", "blocked_job_retest", "cancellation_retry", "idle_work_rescan"]
static func max_decisions_per_tick() -> int:
	return 3
## Need-check asymmetry interim, unevidenced
## project-chosen per state: on a job 50 ticks,
## idle 100, under military orders 25, in a
## mood suspended until mood ends (period 0,
## never interrupt gathering by scan accident;
## failure clock cites 12.26 restated none).
static func need_period(state: String) -> int:
	match state:
		"on_job":
			return 50
		"idle":
			return 100
		"military":
			return 25
		"mood":
			return 0
	return -1
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"cadence_table":
				behaviour = "every decision class prints period and offset or named event trigger or both interim, idle re-scan need re-evaluation and blocked-job retest unevidenced and project-chosen with no classic period trigger or stagger implied and IDLERS or SET_LABOR_LISTS never cited as cadence evidence, threat mood and military event-advanced with period backstop, each row naming its landing phase by citation to 14.29, a class with neither period nor trigger incomplete and private consumer periods forbidden"
			"stagger_rule":
				behaviour = "every class per-unit staggered interim by derivation citing 14.21 restated none, synchrony ruled for no class and all units re-deciding on one tick by default forbidden, synchrony thundering herd and container-order arbitration hypothetical project risks only never classic options or failure modes, phase surviving save load job change and mood or military interruption without re-derivation so the next decision tick is unchanged, contention ties only under 14.31"
			"silent_clearing":
				behaviour = "every blocked or waiting state retests within its printed period after the blocker clears silently interim, material delivered path opened or burrow lifted with no observed event included, purely event-driven stranding a hypothetical project risk only, a blocked job with no retest path short of player intervention forbidden unless printed as a labelled candidate row"
			"missed_periods":
				behaviour = "missed decision ticks cite 14.22 and are never restated, threat and military firing immediately on resumption interim and every other class coalescing with its next period, deferral under 14.32 and pause loss stated per class, never burst-replaying every missed decision and never silently dropping a safety re-decision"
			"boundary_collisions":
				behaviour = "co-due classes decide in printed order interim citing 14.4 restated none, threat military mood need blocked cancellation idle, never subsystem call order, an earlier decision deferring a later co-due class to its next period, at most three decisions per unit per tick, equal-priority outcomes citing 14.31 and observable consequence citing 16.11 restated none"
			"need_check_asymmetry":
				behaviour = "need re-evaluation cadence ruled per unit state interim unevidenced project-chosen, on a job fifty ticks idle one hundred under military orders twenty-five and in a mood suspended until the mood ends, no classic period trigger or stagger implied, a need interrupting only at job end a stated row never a scan-period accident, failure clock citing 12.26 restated none"
			"assertable_surface":
				behaviour = "through 6.14 only decision class period offset due tick and retest wait are exposed interim for a seeded idle population released onto one job pool and a silently cleared blocked job, decision ticks matching the stagger rows, no same-tick grab unless a printed synchrony row allows it, no unit waiting beyond its period after clearing, cleanup stated per Check, synchrony asserted only as hypothetical project risk"
			"tuple_fields":
				behaviour = "every cadence ruled prints the full tuple interim, decision class period or trigger offset stagger rule silent-clearing bound missed-period rule collision position and provenance carried forward, a row omitting any element incomplete however plausible its surface looks, private periods in a consumer never hidden in the missing element"
			"unevidenced_labelling":
				behaviour = "every period offset stagger and asymmetry cell prints candidate interim project-chosen non-classic, zero cadence tokens in genuine interface d_init init and announcements text, genuine pins only FPS_CAP:100 G_FPS_CAP:50 cap zero uncapped and IDLERS as display setting never cadence evidence, no cell described as classic until staged genuine evidence discharges VERIFY-31.5-decision-cadence"
	return {"ok": true, "classic": false, "reachable": reachable, "cadence_table": "cadence table interim as rowed, 14.29 cited, none classic", "stagger_rule": "stagger rule interim as rowed, 14.21 cited, none classic", "silent_clearing": "silent clearing interim as rowed, bounded wait, none classic", "missed_periods": "missed periods interim as rowed, 14.22 cited, none classic", "boundary_collisions": "boundary collisions interim as rowed, 14.4 cited, none classic", "need_check_asymmetry": "need-check asymmetry interim as rowed, per state, none classic", "assertable_surface": "assertable surface interim as rowed, 6.14 only, none classic", "tuple_fields": "tuple fields interim as rowed, full tuple, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, none classic", "persistence": "persistence interim, unit phase and next decision tick survive save and load, a reload neither synchronising the fortress onto one tick nor stranding a blocked job past its period", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed decision class gets no invented period", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(all_units_same_tick_by_default: bool, synchrony_presented_classic: bool, cadence_presented_classic_or_idlers_cited: bool, blocked_job_no_retest_path: bool, class_neither_period_nor_trigger: bool, collision_order_by_call_order: bool) -> Dictionary:
	var flags: Array = []
	if all_units_same_tick_by_default:
		flags.append("all units re-deciding on the same tick by default")
	if synchrony_presented_classic:
		flags.append("synchrony or thundering herd presented as classic")
	if cadence_presented_classic_or_idlers_cited:
		flags.append("cadence presented classic or IDLERS cited as evidence")
	if blocked_job_no_retest_path:
		flags.append("blocked job with no retest path")
	if class_neither_period_nor_trigger:
		flags.append("decision class with neither period nor trigger")
	if collision_order_by_call_order:
		flags.append("collision order decided by subsystem call order")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
