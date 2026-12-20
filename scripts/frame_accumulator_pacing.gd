class_name FrameAccumulatorPacing
extends RefCounted
## Prompt 14.42 sole owner: FPS/GFPS cap pacing
## arithmetic — float frame accumulators,
## measured-rate display rounding, accumulator
## clamps. Cites 14.7 FPS/GFPS measurement host,
## 14.22 missed cadence periods, 70.28
## measurement template, registers 140.16/444.13
## by label; none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: init.txt FPS:NO
## counter top-left, FPS_CAP:100, FPS_CAP 0
## uncapped, G_FPS_CAP:50, movies capped 100;
## interface.txt FPS_UP Equals / FPS_DOWN Minus
## REPEAT_SLOW. Spec-pinned genuine enabler
## behaviour: fractional remainders carried in
## float accumulators outstanding_frames /
## outstanding_gframes, interval clamped
## 1000 ms, outstanding gframes clamped 3,
## queued frames clamped fps*3, GFPS 0 becomes
## 50 while FPS 0 is uncapped, FPS counter
## truncating integer rounding display only and
## reporting configured cap while fewer than 50
## frame timings exist, FPS_UP/FPS_DOWN clearing
## timings. Zero outstanding, accumulator or
## clamp tokens in genuine interface, d_init,
## init and announcements text (grep verified).
## Unevidenced: exact achieved-rate error bound,
## measurement window, cap-change remainder
## fate, short-window bound. Interim rows
## candidate, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-208-01-F18-14-42-accumulators, spec
## VERIFY-36.21-measurement, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-208-01-F18-14-42-accumulators"
const SPEC_VERIFY := "VERIFY-36.21-measurement"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "fps_zero_uncapped_evidenced": true, "gfps_zero_becomes_50_evidenced": true, "float_accumulators_evidenced": true, "interval_clamp_1000ms_evidenced": true, "outstanding_gframes_clamp_3_evidenced": true, "queued_frames_clamp_fps_times_3_evidenced": true, "display_truncating_evidenced": true, "under_50_timings_cap_display_evidenced": true, "error_bound_evidenced": false, "measurement_window_evidenced": false, "cap_change_remainder_evidenced": false, "short_window_bound_evidenced": false}
const CAPS := ["fps", "gfps"]
const SITUATIONS := ["cap_binding", "cap_not_binding", "remainder_near_whole", "clamps_engaging", "display_at_cap", "cap_changed_mid_run"]
const SURFACES := ["fps_cap_binding", "fps_cap_not_binding", "fps_remainder_near_whole", "fps_clamps_engaging", "fps_display_at_cap", "fps_cap_changed_mid_run", "gfps_cap_binding", "gfps_cap_not_binding", "gfps_remainder_near_whole", "gfps_clamps_engaging", "gfps_display_at_cap", "gfps_cap_changed_mid_run"]
const FORMS := ["quantity_census", "measurement_tuple", "accumulator_arithmetic", "clamp_rows", "display_rounding", "evaluation_order", "cap_change_remainder", "hazard_labelling", "unevidenced_labelling"]
## Clamp rows reachable only where clamps engage,
## display rounding only binding/display rows,
## cap-change remainder only cap-change rows;
## neither cap inherits the other's accumulator,
## clamp, zero rule or rounding by default.
static func reachable(surface: String, form: String) -> bool:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return false
	if form == "clamp_rows":
		return surface.ends_with("clamps_engaging")
	if form == "display_rounding":
		return surface.ends_with("cap_binding") or surface.ends_with("display_at_cap")
	if form == "cap_change_remainder":
		return surface.ends_with("cap_changed_mid_run")
	return true
const HAZARDS := {
	"achieved_rate_off_cap_beyond_error": "repaired interim",
	"unprinted_clamp_loses_frames": "repaired interim",
	"display_rounding_treated_as_pacing": "repaired interim",
	"remainder_resets_on_cap_change": "repaired interim",
	"cap_inherits_other_accumulator": "repaired interim",
	"cap_reported_as_achieved_rate": "repaired interim",
}
## Effective cap: FPS 0 uncapped (-1), GFPS 0
## becomes 50; negative refused -2.
static func effective_cap(cap: int, is_gfx: bool) -> int:
	if cap < 0:
		return -2
	if cap == 0:
		return 50 if is_gfx else -1
	return cap
## Accumulator arithmetic interim instantiation
## of pinned enabler behaviour: interval clamped
## 1000 ms, elapsed scaled cap/1000 into
## fractional frames, remainder carried, whole
## frames due clamped fps*3 queued (sim) or 3
## outstanding (gfx), clamp loss signed printed.
static func accumulate(remainder: float, elapsed_ms: float, cap: int, is_gfx: bool) -> Dictionary:
	var eff := effective_cap(cap, is_gfx)
	if eff == -2 or elapsed_ms < 0.0 or remainder < 0.0 or remainder >= 1.0:
		return {"ok": false}
	if eff == -1:
		return {"ok": true, "uncapped": true, "frames_due": -1, "remainder": remainder, "clamp_loss": 0.0, "interval_clamped_ms": 0.0}
	var interval := minf(elapsed_ms, 1000.0)
	var interval_loss := (elapsed_ms - interval) * float(eff) / 1000.0
	var total := remainder + interval * float(eff) / 1000.0
	if is_gfx:
		var outstanding := minf(total, 3.0)
		var gdue := int(floor(outstanding + 0.000000001))
		return {"ok": true, "uncapped": false, "frames_due": gdue, "remainder": outstanding - float(gdue), "clamp_loss": -(interval_loss + (total - outstanding)), "interval_clamped_ms": elapsed_ms - interval}
	var whole := int(floor(total + 0.000000001))
	var due := mini(whole, eff * 3)
	var queue_loss := float(whole - due)
	return {"ok": true, "uncapped": false, "frames_due": due, "remainder": maxf(0.0, total - float(whole)), "clamp_loss": -(interval_loss + queue_loss), "interval_clamped_ms": elapsed_ms - interval}
## Measured rate pinned enabler arithmetic:
## timings queue trimmed while size > 50 and
## sum > 10000, calc = size * 1000 / sum in
## truncating integer division.
static func measured_rate(timings: int, sum_ms: int) -> int:
	if timings < 0 or sum_ms < 0:
		return -1
	if sum_ms == 0:
		return 0
	return timings * 1000 / sum_ms
## Display only: truncating integer rounding;
## fewer than 50 timings reports configured cap
## faithful-preserved, never pacing input.
static func display_rate(timings: int, measured: float, cap: int, is_gfx: bool) -> int:
	if timings < 0 or measured < 0.0:
		return -1
	if timings < 50:
		var eff := effective_cap(cap, is_gfx)
		return eff if eff > 0 else 0
	return int(measured)
## Cap change interim: remainder survives
## unconverted in fractional frames; resetting
## it is the repaired hazard.
static func cap_change_remainder(remainder: float, old_cap: int, new_cap: int) -> float:
	if remainder < 0.0 or remainder >= 1.0 or old_cap < 0 or new_cap < 0:
		return -1.0
	return remainder
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(surface, form)
	var behaviour := "impossible combination interim"
	if is_reachable:
		match form:
			"quantity_census":
				behaviour = "each cap crossed with each pacing situation prints its row interim, FPS and GFPS separately across cap binding, cap not binding, accumulator remainder near a whole frame, clamps engaging at 1000 ms interval and 3 outstanding gframes and fps times 3 queued frames, measured-rate display at or near the cap and cap changed mid-run, configured cap value, accumulator unit fractional frames and measured rate as display only never the pacing comparison, FPS 0 uncapped and GFPS 0 becoming 50, neither cap inheriting the other's accumulator clamp zero rule or display rounding by default"
			"measurement_tuple":
				behaviour = "the full 70.28 measurement tuple prints per row interim citing the template and restating none, quantity, internal unit fractional frames and float precision, display unit whole frames per second, conversion elapsed milliseconds times cap over 1000, truncating rounding at display only, remainder owner the cap's own accumulator, accumulation and signed error bound printed, consumer reading form and VERIFY row, achieved rate under a binding cap within the printed error over a long window"
			"accumulator_arithmetic":
				behaviour = "elapsed milliseconds scale by cap over 1000 into fractional frames in float accumulators outstanding_frames and outstanding_gframes interim instantiation of pinned enabler behaviour, remainder carried between frames so pacing averages to the configured rate with no whole-millisecond budget rounding, fractional remainder vanishing each frame a defect, boundary asserted at one step below and above every whole-frame threshold and over repeated cycles"
			"clamp_rows":
				behaviour = "each accumulator clamp prints as its own row interim, interval clamped 1000 ms, outstanding gframes clamped 3, queued frames clamped fps times 3, systematic frame loss at each clamp printed as a signed bound never discovered as a mysteriously wrong cap, an unprinted clamp losing frames a defect, clamp absence printed explicitly where a clamp does not apply to that cap"
			"display_rounding":
				behaviour = "measured-rate display rounds truncating to integer interim display only, never feeding pacing, the FPS counter reporting the configured cap as the rate while fewer than 50 frame timings exist including after FPS_UP or FPS_DOWN clears the timings faithful-preserved, no other surface reporting the cap as the achieved rate, display rounding mistaken for pacing a defect"
			"evaluation_order":
				behaviour = "elapsed time scales into the accumulators before frame dispatch interim, measured rate sampled for display only after dispatch, fractional remainder carrying between frames, frame dispatch near the cap following printed accumulator and clamp rules not measurement noise, no hysteresis invented for a measured-rate comparison classic does not make, short-window achieved rates deviating only inside the printed bound for that window length"
			"cap_change_remainder":
				behaviour = "changing the cap mid-run interim keeps accumulated fractional remainder unconverted in fractional frames, neither resetting nor converting it, remainder resetting on cap change ruled repaired, FPS_UP and FPS_DOWN clearing frame timings so the counter again reports the configured cap under 50 timings, the other cap's accumulator untouched by the change"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, achieved rate systematically off cap beyond the printed error, systematic frame loss at an unprinted accumulator clamp, measured-rate display rounding mistaken for pacing, remainder resetting on cap change, one cap inheriting the other's accumulator and cap reported as achieved rate each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, none silently preserved or fixed"
			"unevidenced_labelling":
				behaviour = "caps, zero rules, float accumulators, clamps and display forms pinned from init, interface and spec-cited enabler behaviour interim, exact achieved-rate error bound, measurement window, cap-change remainder fate and short-window bound unevidenced, zero outstanding accumulator or clamp tokens in genuine text, absence printing as absence and no remembered classic rounding rule baked in"
	return {"ok": true, "classic": false, "reachable": is_reachable, "quantity_census": "quantity census interim as rowed, two caps six situations, none classic", "measurement_tuple": "measurement tuple interim as rowed, citing 70.28, none classic", "accumulator_arithmetic": "accumulator arithmetic interim as rowed, fractional remainder carried, none classic", "clamp_rows": "clamp rows interim as rowed where reachable, signed loss printed, none classic", "display_rounding": "display rounding interim as rowed where reachable, truncating display only, none classic", "evaluation_order": "evaluation order interim as rowed, dispatch before display sample, none classic", "cap_change_remainder": "cap change remainder interim as rowed where reachable, survives unconverted, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, configured caps survive save and load, accumulator remainder and frame timings are session pacing state never saved as world state, a reload neither inventing remainder nor reporting cap as achieved rate beyond the under-50-timings row", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed cap or situation gets no invented accumulator clamp or rounding rule", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(off_cap: bool, unprinted_clamp: bool, rounding_as_pacing: bool, remainder_reset: bool, inherited_accumulator: bool, cap_as_achieved: bool) -> Dictionary:
	var flags: Array = []
	if off_cap:
		flags.append("achieved rate systematically off cap beyond printed error")
	if unprinted_clamp:
		flags.append("unprinted accumulator clamp systematically loses frames")
	if rounding_as_pacing:
		flags.append("measured-rate display rounding treated as pacing")
	if remainder_reset:
		flags.append("remainder resets on cap change")
	if inherited_accumulator:
		flags.append("cap inherits other cap accumulator")
	if cap_as_achieved:
		flags.append("configured cap reported as achieved rate")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 10, "unevidenced": 4, "label": LABEL, "verify": VERIFY}
