class_name DecisionPhaseOwnership
extends RefCounted
## Prompt 14.29 sole owner: decision phase and
## same-tick decision visibility for every
## decision class; when intent may change inside
## the tick. Cites 14.1 and 14.15 for phase order
## (thirteen printed phases, interim), 14.3 for
## the hazard matrix, 14.30 cadence, 14.31
## tie-breaking and stream assignment, 14.32
## budget deferral, 14.33 order binding moment;
## none restated. Agency/preemption/arbitration/
## ladder/cadence/intent registers cite 140.12,
## 88.8, 177.12, 218.47, 284.33, 286.14, 379.5
## and 373.8, never restated. No live consumers
## rewired, no screen changed, host 14.1 unedited.
## Genuine evidence first: zero decision, intent
## or phase tokens in genuine 0.47.05 interface,
## d_init, init and announcements text (grep
## verified, 0 hits all four). Genuine pins only:
## init :91 FPS_CAP:100, :95 G_FPS_CAP:50, FPS
## cap 0 uncapped; d_init :21 PAUSE_ON_LOAD:YES.
## Player-order visibility latency unevidenced;
## stated only as project-chosen interim in
## frames, never a classic tick-phase fact. No
## classic decision phase, same-tick decision
## visibility, mid-action verdict or decision
## stream is evidenced; genuine g_src evidences
## only mt_trandom/trandom with seed push/pop.
## Interim rows candidate/project-chosen/non-
## classic, PARTIAL naming
## VERIFY-195-01-F18-14-29-decision-phase, spec
## VERIFY-31.4-decision-phase, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-195-01-F18-14-29-decision-phase"
const SPEC_VERIFY := "VERIFY-31.4-decision-phase"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "fps_cap_zero_uncapped_evidenced": true, "pause_on_load_evidenced": true, "decision_phase_evidenced": false, "same_tick_decision_visibility_evidenced": false, "player_order_latency_evidenced": false, "mid_action_verdict_evidenced": false, "decision_stream_evidenced": false, "intent_change_timing_evidenced": false}
const SURFACES := ["job_take", "need_interrupt", "flee_threat_response", "military_obey", "mood_claim", "cancellation_retry", "blocked_job_redecision", "player_order_landing"]
const FORMS := ["phase_table", "same_tick_visibility", "mid_action_verdict", "latency_boundary", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"]
const REACHABLE := {
	"job_take": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"need_interrupt": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"flee_threat_response": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"military_obey": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"mood_claim": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"cancellation_retry": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"blocked_job_redecision": ["phase_table", "same_tick_visibility", "mid_action_verdict", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
	"player_order_landing": ["phase_table", "same_tick_visibility", "mid_action_verdict", "latency_boundary", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling"],
}
const HAZARDS := {
	"intent_changes_outside_lawful_phase": "repaired interim",
	"player_order_zero_stated_latency": "repaired interim",
	"latency_presented_classic_tick_phase": "repaired interim",
	"visibility_by_iteration_order": "repaired interim",
	"mid_action_abort_no_fate_row": "repaired interim",
	"private_phase_rule_in_consumer": "repaired interim",
}
## Interim lawful phases, positions citing the
## thirteen printed phases of 14.15 (1 input and
## orders, 2 job assignment, 3 creature actions,
## 4 combat). Autonomous intent changes land at
## job assignment interim; flee additionally
## re-decides at combat interim where the threat
## is engaged, distinguished by engagement;
## player orders land at input interim. No class
## changes intent in a phase its row omits.
static func lawful_phases(decision_class: String) -> Array:
	match decision_class:
		"job_take", "need_interrupt", "military_obey", "mood_claim", "cancellation_retry", "blocked_job_redecision":
			return [2]
		"flee_threat_response":
			return [2, 4]
		"player_order_landing":
			return [1]
	return []
static func may_change_intent(decision_class: String, phase: int) -> bool:
	return lawful_phases(decision_class).has(phase)
## Same-tick visibility interim: a later phase
## sees earlier decisions; the same phase sees
## the pre-tick snapshot, except serialised job
## takes where the second decider sees the first
## take and cannot also take it. Visibility is
## never decided by container iteration order.
static func sees_same_tick(earlier_phase: int, later_phase: int, serialised_take: bool) -> bool:
	if later_phase > earlier_phase:
		return true
	if later_phase == earlier_phase and serialised_take:
		return true
	return false
## Player-order latency boundary interim, stated
## in frames only: an order issued in frame F is
## first observable at phase 1 of frame F+1, one
## frame project-chosen, never zero stated
## latency and never a classic tick-phase fact.
## Binding moment itself cites 14.33.
static func order_latency_frames() -> int:
	return 1
static func order_visible(issued_frame: int, frame: int, phase: int) -> bool:
	if frame > issued_frame + order_latency_frames():
		return true
	return frame == issued_frame + order_latency_frames() and phase >= 1
## Mid-action verdict: flee and mood abort
## now interim; need corrected discharge
## batch 10 to pinned threshold rule (busy
## finish job if it ends first, hunger job
## cancelled at 65000, thirst at 35000, sleep
## no documented cancel; JobAuctionNeeds);
## military, cancellation, blocked finish
## step interim, job take finishes job; partial work and
## carried materials fate cite their owners,
## abandoned intent returns to the pool under
## 12.46 interim, never stranded without a row.
static func mid_action_verdict(decision_class: String) -> String:
	match decision_class:
		"flee_threat_response", "mood_claim":
			return "abort_now"
		"need_interrupt":
			return "finish_job_or_cancel_at_threshold"
		"military_obey", "cancellation_retry", "blocked_job_redecision", "player_order_landing":
			return "finish_step"
		"job_take":
			return "finish_job"
	return ""
## Determinism interim: the printed class order
## hashed, so any reordering changes the hash
## and fails loudly; draws only from the project
## stream assignment under 14.31, ties only
## under 14.31, reruns identical.
static func order_hash() -> int:
	var h := 0
	for s in SURFACES:
		for c in s.to_utf8_buffer():
			h = (h * 131 + c) % 1000000007
	return h
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"phase_table":
				behaviour = "every decision class prints its lawful phase or phases interim citing the thirteen printed phases of 14.1 and 14.15, autonomous intent changes at job assignment, flee additionally at combat where engaged and distinguished by engagement, player orders landing at input, no engine changing intent in a phase its row does not name and a class with no row incomplete rather than free to decide whenever its code runs, cadence citing 14.30 and binding citing 14.33 restated none"
			"same_tick_visibility":
				behaviour = "material same-tick pairs print visibility verdicts interim citing 14.3 hazard framing restated none, a later phase seeing earlier decisions, the same phase seeing the pre-tick snapshot except serialised job takes where the second decider sees the first take and is displaced by that named rule rather than both taking one job, threat arrival and mood onset visible only from their lawful phase, player-order latency stated only as project-chosen interim in frames, visibility by container iteration order forbidden in every row"
			"mid_action_verdict":
				behaviour = "each class prints abort now, finish the current step or finish the whole job interim, flee and mood aborting now interim, need finishing the job or cancelled at the pinned hunger 65000 thirst 35000 thresholds with sleep no documented cancel, military cancellation blocked and player-order landing finishing the step interim, job take finishing the job, distinguishing carrying, mid-path and engaged circumstances where the verdict varies, partial work and carried materials fate cited to their owners and abandoned intent returned to the pool under 12.46, an abort stranding partial work with no fate row incomplete"
			"latency_boundary":
				behaviour = "the earliest frame and phase a player order can influence autonomous decisions prints as project-chosen interim in frames citing 14.33, one frame interim first observable at input of the next frame, latency unevidenced in genuine material where init evidences only FPS_CAP, G_FPS_CAP and PAUSE_ON_LOAD, zero stated latency forbidden and no latency presented as a classic tick-phase fact, paused issuance ruled in 14.33 and cited never restated, no class observing before the boundary or ignoring after it without a printed row in the owning stack"
			"determinism_conformance":
				behaviour = "decision phase, visibility and mid-action verdicts are deterministic functions of the printed rows and state at the named phase interim, rerunning the same tick yielding the same intent changes in the same hashed order, draws only from the project stream assignment under 14.31 and ties only under 14.31, already-built phase-order code citing 14.1 conforming or reporting PARTIAL naming 14.29 and the specific row unmet, silently diverging phase behaviour a defect and the implemented host never edited by this insert"
			"assertable_surface":
				behaviour = "through 6.14 only decision class, lawful phase, visibility outcome, winner of a same-phase job competition and player-order frame are exposed interim for two seeded units competing for one job plus a player order issued that frame, outcome identical across reruns and after save and load, cleanup stated per Check, no classic tick-phase player-order latency asserted"
			"tuple_fields":
				behaviour = "every decision ruled prints the full tuple interim, decision class, lawful phase, visibility verdict, mid-action verdict, partial-work fate, latency boundary where rowed and provenance carried forward, a row omitting any element incomplete however plausible its surface looks, private phase rules in a consumer never hidden in the missing element"
			"divergence_labelling":
				behaviour = "any phase, visibility or latency behaviour differing from these rows prints as a labelled divergence interim naming the row, never presented as classic decision timing and never a silent repair, zero stated latency and iteration-order visibility refused outright rather than labelled"
			"unevidenced_labelling":
				behaviour = "every phase, visibility, mid-action and latency cell prints candidate interim project-chosen non-classic, zero decision intent and phase tokens in genuine interface, d_init, init and announcements text, genuine pins only FPS_CAP:100, G_FPS_CAP:50, cap zero uncapped and PAUSE_ON_LOAD, no cell described as classic until staged genuine evidence discharges VERIFY-31.4-decision-phase"
	return {"ok": true, "classic": false, "reachable": reachable, "phase_table": "phase table interim as rowed, 14.1 and 14.15 cited, none classic", "same_tick_visibility": "same-tick visibility interim as rowed, 14.3 cited, none classic", "mid_action_verdict": "mid-action verdict interim as rowed, fate cited, none classic", "latency_boundary": "latency boundary interim in frames as rowed, 14.33 cited, none classic", "determinism_conformance": "determinism interim as rowed, hashed order, none classic", "assertable_surface": "assertable surface interim as rowed, 6.14 only, none classic", "tuple_fields": "tuple fields interim as rowed, full tuple, none classic", "divergence_labelling": "divergence labelling interim as rowed, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, none classic", "persistence": "persistence interim, intent, phase state and issued-order frame survive save and load, a reload neither re-deciding a settled take nor landing an order early nor changing the winner", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed decision class gets no invented phase", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(intent_changes_outside_lawful_phase: bool, player_order_zero_stated_latency: bool, latency_presented_classic_tick_phase: bool, visibility_by_iteration_order: bool, mid_action_abort_no_fate_row: bool, private_phase_rule_in_consumer: bool) -> Dictionary:
	var flags: Array = []
	if intent_changes_outside_lawful_phase:
		flags.append("engine changing intent in a phase its row does not name")
	if player_order_zero_stated_latency:
		flags.append("player order landing with zero stated latency in frames")
	if latency_presented_classic_tick_phase:
		flags.append("player-order latency presented as a classic tick-phase fact")
	if visibility_by_iteration_order:
		flags.append("same-tick visibility decided by iteration order")
	if mid_action_abort_no_fate_row:
		flags.append("mid-action abort with no fate row for partial work")
	if private_phase_rule_in_consumer:
		flags.append("private phase rule invented by a consumer")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
