extends RefCounted
## Prompt 11.10 sole owner: FPS display measurement definition — what
## the number means. Host Prompt 11.7 cited, never restated; GFPS
## distinction and caps cited from Prompt 14.7, never restated.
## Template 70.28 cited, never redefined (70.28 not landed);
## registers 140.16/444.13 by label only. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-36.20-measurement"]
const GENUINE := {
	"fps_counter_top_left_opt_in_default_off": true,
	"fps_is_simulation_frames_cap_100": true,
	"g_fps_is_graphical_refresh_cap_50": true,
	"averaging_window_evidenced": false,
	"rounding_direction_evidenced": false,
	"update_cadence_evidenced": false,
	"pause_behaviour_evidenced": false,
}
## Genuine pins (init.txt): "Change this to YES if you want to see an
## FPS counter at the top left. [FPS:NO]"; FPS_CAP:100 "A frame in
## this case is not graphical but related to the movement speed of a
## creature"; G_FPS_CAP:50 "maximum graphical frame refresh rate".
## Window, statistic, rounding, cadence and pause fate unevidenced.
const RATES := ["fps", "g_fps"]
const SITUATIONS := ["steady_integer", "fractional_boundary",
	"sudden_change", "paused_sim_rendering",
	"render_stalled_ticks_continue"]
const QUANTITY := {"fps": "simulation ticks per wall-second",
	"g_fps": "render frames per wall-second"}
const CAP_TOKEN := {"fps": "FPS_CAP", "g_fps": "G_FPS_CAP"}
const CAP_DEFAULT := {"fps": 100, "g_fps": 50}
## Interim measurement definition, labelled non-classic: sliding
## 1000 ms window (14.7 interim cited), statistic = event count in
## window, display = floor, update on every presented frame query,
## cap logic reads the internal rate, never the rounded display.
const WINDOW_MS := 1000
const ROUNDING := "floor"
const CADENCE := "every presented frame query, interim"
const ERROR_BOUND := "display within [0,1) below internal rate"

static func census() -> Array:
	var rows := []
	for r in RATES:
		for s in SITUATIONS:
			rows.append(table_row(r, s))
	return rows

static func table_row(rate: String, situation: String) -> Dictionary:
	if rate not in RATES or situation not in SITUATIONS:
		return {"ok": false, "reason": "unknown rate or situation"}
	var pause_fate := "n/a"
	if situation == "paused_sim_rendering":
		pause_fate = "display 0 while paused, window discarded on " \
			+ "resume, interim" if rate == "fps" else \
			"continues measuring render frames, interim"
	elif situation == "render_stalled_ticks_continue":
		pause_fate = "continues measuring ticks, interim" \
			if rate == "fps" else \
			"decays to 0 as the window slides past last frame, interim"
	return {
		"ok": true, "rate": rate, "situation": situation,
		"label": LABEL, "verify": VERIFY_ROWS[0],
		"quantity": QUANTITY[rate],
		"tuple": "70.28 quantity/internal unit+precision/display " \
			+ "unit/conversion exact rational/rounding point+" \
			+ "direction/remainder owner/accumulation+error " \
			+ "bound/consumer reading form/VERIFY row",
		"window": "sliding %d ms, interim" % WINDOW_MS,
		"statistic": "event count in window per wall-second",
		"rounding": ROUNDING + " at display only, interim",
		"cadence": CADENCE,
		"cap_reads": "internal rate, never displayed integer",
		"cap_token": CAP_TOKEN[rate],
		"cap_default": CAP_DEFAULT[rate],
		"error_bound": ERROR_BOUND,
		"pause_fate": pause_fate,
		"hazards": "repaired-interim: display disagreeing with " \
			+ "printed window/statistic, cap keyed to rounded " \
			+ "display unprinted, fps/g_fps conflated, pause " \
			+ "behaviour differing unprinted",
		"host": "11.7 cited never restated; 14.7 cited",
	}

## Internal rate: events in (now-WINDOW_MS, now], per wall-second.
static func internal_rate(events: Array, now_ms: int) -> float:
	var n := 0
	for t in events:
		if int(t) > now_ms - WINDOW_MS and int(t) <= now_ms:
			n += 1
	return float(n) * 1000.0 / float(WINDOW_MS)

## Rate from a count over an arbitrary span, for boundary auditing.
static func rate_from_count(count: int, span_ms: int) -> float:
	if span_ms <= 0:
		return -1.0
	return float(count) * 1000.0 / float(span_ms)

## Displayed integer: floor of internal, display-only, no feedback.
static func display_int(internal: float) -> int:
	return maxi(0, int(floor(internal)))

## Cap verdict reads internal rate. Cap 0 = uncapped (sim, pinned).
static func cap_reached(internal: float, cap: int) -> bool:
	if cap <= 0:
		return false
	return internal >= float(cap)

## Pause/stall fates per printed rows.
static func figure(rate: String, events: Array, now_ms: int,
		paused: bool) -> Dictionary:
	if rate not in RATES:
		return {"ok": false, "reason": "unknown rate"}
	if rate == "fps" and paused:
		return {"ok": true, "internal": 0.0, "display": 0}
	var internal := internal_rate(events, now_ms)
	return {"ok": true, "internal": internal,
		"display": display_int(internal)}
