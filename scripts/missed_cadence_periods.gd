class_name MissedCadencePeriods
extends RefCounted
## Prompt 14.22 sole owner: missed cadence periods
## under frame drop and FPS_CAP changes (extends 14.4).
## Cites 14.4 cadence table, 14.1 phase order, 14.2
## budgets, 14.6 deferral, 20.14 persisted timers,
## 70.13 absence intervals; none restated, no second
## table, clock or register. No live consumers rewired,
## no screen changed.
## Genuine evidence first: genuine 0.47.05 init.txt
## :91 FPS_CAP:100, :95 G_FPS_CAP:50, :89 FPS_CAP 0
## uncapped; interface.txt :32 FPS_UP and :34
## FPS_DOWN REPEAT_SLOW binds. Spec-pinned genuine
## enabler behaviour: simulation-frame debt bursts in
## order capped at fps*3 queued frames, wall-clock
## intervals clamped to 1000 ms (g_src/enabler.cpp
## :327,355,360 as cited in spec); skip and coalesce
## are non-classic divergences. Zero cadence, debt,
## burst or coalesce tokens in genuine interface,
## d_init, init and announcements text (grep verified
## 0 hits all four); internal cadence classes and
## periods inside mainloop() remain unevidenced.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-188-01-F18-14-22-missed-
## periods, spec VRF-14.22-missed-periods, deadline
## before 14.4 cadence consumers in final form.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-188-01-F18-14-22-missed-periods"
const SPEC_VERIFY := "VRF-14.22-missed-periods"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "fps_up_down_binds_evidenced": true, "burst_in_order_evidenced": true, "debt_cap_fps_times_3_evidenced": true, "interval_clamp_1000ms_evidenced": true, "internal_cadence_classes_evidenced": false, "cadence_periods_evidenced": false, "skip_classic_evidenced": false, "coalesce_classic_evidenced": false, "identical_hash_across_caps_classic_evidenced": false}
const SURFACES := ["simulation_frame_debt", "tick_start_cadences", "fortress_cadence_classes", "graphical_refresh", "deferred_cadence_work"]
const FORMS := ["missed_period_rule", "debt_cap", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling"]
const REACHABLE := {
	"simulation_frame_debt": ["missed_period_rule", "debt_cap", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling"],
	"tick_start_cadences": ["missed_period_rule", "debt_cap", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling"],
	"fortress_cadence_classes": ["missed_period_rule", "debt_cap", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling"],
	"graphical_refresh": ["missed_period_rule", "interval_clamp", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "assertable_surface", "divergence_labelling"],
	"deferred_cadence_work": ["missed_period_rule", "debt_cap", "debt_accounting", "fps_cap_interaction", "pause_step_fate", "deferral_fate", "assertable_surface", "divergence_labelling"],
}
const HAZARDS := {
	"debt_uncapped_or_over_cap": "repaired interim",
	"skip_or_coalesce_unlabelled": "repaired interim",
	"phase_drifts_after_dropped_frame": "repaired interim",
	"cadence_class_without_row": "repaired interim",
	"persisted_or_absence_reruled": "repaired interim",
	"hash_divergence_hidden": "repaired interim",
}
## Genuine debt cap interim: fps*3 queued frames.
static func debt_cap(fps: int) -> int:
	return fps * 3
## Genuine interval clamp interim: 1000 ms.
static func clamp_interval_ms(ms: int) -> int:
	return mini(ms, 1000)
## Burst firing interim: due periods fire in order
## up to the cap, whole ticks beyond dropped.
static func burst_fired(due: int, fps: int) -> int:
	return mini(due, debt_cap(fps))
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"missed_period_rule":
				behaviour = "missed periods fire in order burst-capped interim, the classic-conforming rule against genuine frame-debt behaviour, whole ticks beyond the debt cap dropped, skip and coalesce appearing only as printed divergences from classic never as open classic options, the full temporal tuple clock, period and phase offset cited to 14.4, boundary inclusivity, same-tick order, pause and FPS_CAP fate and this catch-up rule printed in one place"
			"debt_cap":
				behaviour = "the debt cap is fps times 3 queued frames interim per genuine enabler behaviour cited in the spec, debt never growing without bound and never exceeding that cap without a printed divergence ruling"
			"interval_clamp":
				behaviour = "wall-clock intervals are clamped to 1000 ms interim per genuine enabler behaviour cited in the spec, a stall beyond the clamp accruing no more than the clamped interval of debt"
			"debt_accounting":
				behaviour = "debt accrual and drain across ticks are printed interim, new periods elapsing while old debt drains joining the queue in order up to the cap, whole ticks beyond the cap dropped and counted, other cadence classes never starved past their 14.2 budgets"
			"fps_cap_interaction":
				behaviour = "FPS_CAP caps simulation frames per real second and G_FPS_CAP caps graphical refresh interim citing init FPS_CAP 100 and G_FPS_CAP 50 and interface FPS_UP and FPS_DOWN, neither multiplying ticks inside a frame, identical state hash across frame caps for the same tick count a project-chosen determinism requirement not a classic property, any class that cannot guarantee it named with its divergence stated"
			"pause_step_fate":
				behaviour = "paused time accrues no missed periods interim, stepping evaluates exactly the stepped tick's due classes in 14.1 phase order, no debt accruing across a pause and no class firing twice across the boundary"
			"deferral_fate":
				behaviour = "deferred work keeps its original due tick for ordering even when it executes late interim citing 14.6, persisted overdue timers cited to 20.14 and absence intervals to 70.13, neither re-ruled here"
			"assertable_surface":
				behaviour = "through 6.14 only, per-class due count, fired count, dropped-beyond-cap count, skipped or coalesced count on divergence rows only and outstanding debt are exposed interim so the Check reads the rule directly, no player-visible surface invented, cleanup stated, the negative assertion naming the fixture entity and string that must not appear in the play world, gamelog, legends or records"
			"divergence_labelling":
				behaviour = "skip and coalesce rows carry printed divergence labels interim, no debt carried on those rows and the next-fire tick recomputed from the 14.4 offset never from the late evaluation tick, phase never drifting permanently after one dropped frame"
	return {"ok": true, "classic": false, "reachable": reachable, "missed_period_rule": "missed period rule interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "debt_cap": "debt cap interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "interval_clamp": "interval clamp interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "debt_accounting": "debt accounting interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "fps_cap_interaction": "fps cap interaction interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "pause_step_fate": "pause step fate interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "deferral_fate": "deferral fate interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "assertable_surface": "assertable surface interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "divergence_labelling": "divergence labelling interim as rowed, burst-capped classic-conforming, skip and coalesce printed divergences only", "persistence": "persistence interim, outstanding debt and next-fire ticks preserved across save and load or recomputation point printed, a reload neither bursting twice nor dropping rowed debt silently, persisted overdue timers cited to 20.14", "unknown_cadence": "unknown cadence interim, unknown represented unknown, never shown as burst, skipped, coalesced or debt-free, unrowed class gets no invented missed-period ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(debt_uncapped_or_over_cap: bool, skip_or_coalesce_unlabelled: bool, phase_drifts_after_dropped_frame: bool, cadence_class_without_row: bool, persisted_or_absence_reruled: bool, hash_divergence_hidden: bool) -> Dictionary:
	var flags: Array = []
	if debt_uncapped_or_over_cap:
		flags.append("debt uncapped or exceeding the fps*3 queued-frame cap without a divergence ruling")
	if skip_or_coalesce_unlabelled:
		flags.append("skip or coalesce ruled without a printed divergence label")
	if phase_drifts_after_dropped_frame:
		flags.append("phase drifting after a dropped frame")
	if cadence_class_without_row:
		flags.append("a cadence class lacking a missed-period row")
	if persisted_or_absence_reruled:
		flags.append("persisted-timer or absence catch-up re-ruled here instead of cited")
	if hash_divergence_hidden:
		flags.append("frame-rate hash divergence hidden instead of named")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
