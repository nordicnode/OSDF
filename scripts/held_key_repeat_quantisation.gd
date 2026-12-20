class_name HeldKeyRepeatQuantisation
extends RefCounted
## Prompt 14.23 sole owner: held-key repeat versus
## tick quantisation (extends 14.8). Cites 14.8 input
## quantisation, 22.7 repeat tuple, 14.14 pause
## transitions, 14.1 tick phase order, 26.7 macro
## recording; none restated, no rival register, no
## private repeat rate. No live consumers rewired,
## no screen changed.
## Genuine evidence first: genuine 0.47.05 init.txt
## :129 KEY_HOLD_MS:250, :133 KEY_REPEAT_MS:150,
## :137 KEY_REPEAT_ACCEL_LIMIT:8, :138
## KEY_REPEAT_ACCEL_START:10, :142 MACRO_MS:15;
## interface.txt per-binding REPEAT_NOT x1272,
## REPEAT_SLOW x271, REPEAT_FAST x36, CURSOR_UP
## :147 REPEAT_FAST, D_PAUSE :1055 REPEAT_NOT,
## STRING_A000 :2609 REPEAT_SLOW. Spec-pinned
## enabler behaviour: wall-clock repeat, three-
## simulation-tick first-repeat guard, repeats
## scheduled relative to current time, fresh non-
## repeating press does not cancel queued repeats
## (cancelling policy commented out g_src/
## enabler_input.cpp:680-700). Game-layer quantisation
## boundary, excess fate and pause consumption order
## unevidenced; per-tick normalisation only as a
## printed divergence, never classic.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-189-01-F18-14-23-repeat,
## spec VRF-14.23-repeat-quantisation, deadline
## before 14.8 input consumers in final form.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-189-01-F18-14-23-repeat"
const SPEC_VERIFY := "VRF-14.23-repeat-quantisation"
const KEY_HOLD_MS := 250
const KEY_REPEAT_MS := 150
const KEY_REPEAT_ACCEL_LIMIT := 8
const KEY_REPEAT_ACCEL_START := 10
const MACRO_MS := 15
const FIRST_REPEAT_GUARD_TICKS := 3
const GENUINE := {"key_hold_250_evidenced": true, "key_repeat_150_evidenced": true, "accel_limit_8_start_10_evidenced": true, "macro_ms_15_evidenced": true, "repeat_classes_evidenced": true, "cursor_fast_pause_not_string_slow_evidenced": true, "wall_clock_repeat_evidenced": true, "first_repeat_guard_evidenced": true, "fresh_press_no_cancel_evidenced": true, "quantisation_boundary_evidenced": false, "excess_fate_evidenced": false, "pause_consumption_order_evidenced": false, "per_tick_normalisation_classic_evidenced": false, "identical_stream_across_caps_classic_evidenced": false}
const SURFACES := ["movement_keys", "scrolling_keys", "text_field_keys", "menu_navigation_keys", "pause_and_step_keys"]
const FORMS := ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling"]
const REACHABLE := {
	"movement_keys": ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling"],
	"scrolling_keys": ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling"],
	"text_field_keys": ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling"],
	"menu_navigation_keys": ["repeat_rule", "repeat_class", "quantisation_boundary", "excess_fate", "pause_preemption", "held_through_pause", "frame_rate_cap_fate", "assertable_surface", "divergence_labelling"],
	"pause_and_step_keys": ["repeat_rule", "repeat_class", "quantisation_boundary", "pause_preemption", "frame_rate_cap_fate", "assertable_surface"],
}
const HAZARDS := {
	"wall_clock_removed_unlabelled": "repaired interim",
	"key_class_without_ruling": "repaired interim",
	"pause_order_implementer_chosen": "repaired interim",
	"private_repeat_rate_invented": "repaired interim",
	"queued_repeats_cancelled_silently": "repaired interim",
	"frame_rate_variance_hidden": "repaired interim",
}
## Genuine repeat schedule interim: first repeat at
## KEY_HOLD_MS, then every KEY_REPEAT_MS, delay
## shrinking after ACCEL_START toward ACCEL_LIMIT
## times faster; count due by a wall-clock time.
static func repeats_due(held_ms: int) -> int:
	if held_ms < KEY_HOLD_MS:
		return 0
	var count := 0
	var t := float(KEY_HOLD_MS)
	while t <= float(held_ms):
		count += 1
		var delay := float(KEY_REPEAT_MS)
		if count > KEY_REPEAT_ACCEL_START:
			delay = maxf(float(KEY_REPEAT_MS) / float(KEY_REPEAT_ACCEL_LIMIT), float(KEY_REPEAT_MS) - float(count - KEY_REPEAT_ACCEL_START) * 10.0)
		t += delay
	return count
## First-repeat guard interim: no repeat before
## three simulation ticks have elapsed.
static func first_repeat_allowed(ticks_since_press: int) -> bool:
	return ticks_since_press >= FIRST_REPEAT_GUARD_TICKS
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"repeat_rule":
				behaviour = "classic wall-clock repeat interim as the one ruled treatment for this key class, KEY_HOLD_MS 250 then KEY_REPEAT_MS 150 with acceleration limit 8 from repeat 10 and the three-simulation-tick first-repeat guard, per-tick counting or disabling simulation repeats appearing only under a printed divergence ruling naming VRF-14.23-repeat-quantisation, never presented as classic"
			"repeat_class":
				behaviour = "the binding's genuine REPEAT_NOT, REPEAT_SLOW or REPEAT_FAST class in interface.txt governs interim, movement cursor binds REPEAT_FAST, text STRING binds REPEAT_SLOW, D_PAUSE REPEAT_NOT, no per-surface clock invented and no private repeat rate before 22.7 lands"
			"quantisation_boundary":
				behaviour = "a repeat generated between tick boundaries belongs to the next tick interim citing 14.8, an input arriving exactly on the boundary counted in that tick inclusively, the maximum repeat inputs one tick may receive from one held key printed with the 14.8 queue bound cited not restated"
			"excess_fate":
				behaviour = "excess repeats beyond the printed per-tick maximum queue to the next tick interim within the 14.8 bound, overflow beyond that bound dropped and counted, never coalesced silently and never executed twice"
			"pause_preemption":
				behaviour = "a fresh pause press does not cancel queued repeats interim per the pinned enabler behaviour, queued repeats already in the tick execute in arrival order before the pause takes effect at the 14.14 transition, the game-layer order printed here and never implementer-chosen per screen"
			"held_through_pause":
				behaviour = "a key held through a pause keeps its wall-clock schedule interim but repeats generated while paused queue without executing into the paused simulation, on unpause they drain in order within the printed bound so holding through a pause never moves further by frame-rate-dependent amounts beyond the rowed queue"
			"frame_rate_cap_fate":
				behaviour = "under the classic ruling repeats are a function of wall time elapsed and per-binding class interim, repeats per tick therefore varying with frame rate exactly as genuine, identical tick-stamped streams across caps asserted only under a printed divergence, stepping with a key held producing the wall-clock repeats due and no invented per-tick count"
			"assertable_surface":
				behaviour = "through 6.14 only, the quantised input stream with each input marked fresh or repeat and stamped with its tick is exposed interim so the Check compares streams directly, no player-visible surface invented, cleanup stated, the negative assertion naming the fixture entity and string that must not appear in the play world, gamelog, legends or records"
			"divergence_labelling":
				behaviour = "per-tick normalisation, repeat disabling and identical-stream-across-caps rows carry printed divergence labels interim naming VRF-14.23-repeat-quantisation, macro recording under 26.7 inheriting the rowed variance stated, never repaired silently"
	return {"ok": true, "classic": false, "reachable": reachable, "repeat_rule": "repeat rule interim as rowed, classic wall-clock, per-tick only printed divergence", "repeat_class": "repeat class interim as rowed, classic wall-clock, per-tick only printed divergence", "quantisation_boundary": "quantisation boundary interim as rowed, classic wall-clock, per-tick only printed divergence", "excess_fate": "excess fate interim as rowed, classic wall-clock, per-tick only printed divergence", "pause_preemption": "pause preemption interim as rowed, classic wall-clock, per-tick only printed divergence", "held_through_pause": "held through pause interim as rowed, classic wall-clock, per-tick only printed divergence", "frame_rate_cap_fate": "frame rate cap fate interim as rowed, classic wall-clock, per-tick only printed divergence", "assertable_surface": "assertable surface interim as rowed, classic wall-clock, per-tick only printed divergence", "divergence_labelling": "divergence labelling interim as rowed, classic wall-clock, per-tick only printed divergence", "persistence": "persistence interim, held-key state and queued repeats do not survive save and load as phantom inputs, a reload neither replaying queued repeats nor inventing a fresh press", "unknown_key": "unknown key interim, unknown represented unknown, never shown as repeating, quantised or pause-safe, unrowed key class gets no invented repeat ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(wall_clock_removed_unlabelled: bool, key_class_without_ruling: bool, pause_order_implementer_chosen: bool, private_repeat_rate_invented: bool, queued_repeats_cancelled_silently: bool, frame_rate_variance_hidden: bool) -> Dictionary:
	var flags: Array = []
	if wall_clock_removed_unlabelled:
		flags.append("wall-clock repeat removed or per-tick-normalised without a printed divergence ruling")
	if key_class_without_ruling:
		flags.append("a key class lacking a repeat ruling")
	if pause_order_implementer_chosen:
		flags.append("pause preemption order against queued repeats implementer-chosen")
	if private_repeat_rate_invented:
		flags.append("a private repeat rate invented before 22.7 lands")
	if queued_repeats_cancelled_silently:
		flags.append("queued repeats cancelled by a fresh press contrary to pinned enabler behaviour")
	if frame_rate_variance_hidden:
		flags.append("frame-rate repeat variance hidden instead of printed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
