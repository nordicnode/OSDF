class_name FpsMeasurement
extends RefCounted
## Prompt 14.7 sole owner FPS/GFPS measurement + cap edges.
## Pinned genuine 0.47.05 init.txt: "Change this to YES if you want to see
## an FPS counter at the top left. [FPS:NO] ... You may set FPS_CAP to 0
## to make it uncapped. [FPS_CAP:100] ... [G_FPS_CAP:50]"
const WINDOW_MS := 1000 # interim VRF-14.7-fps/gfps-averaging-window
const DEFAULT_SIM_CAP := 100
const DEFAULT_GFX_CAP := 50
const CAP_STEP := 10 # interim VRF-14.7-cap-step
const CAP_MIN := 1 # interim VRF-14.7-cap-bounds
const CAP_MAX := 1000
var _ticks: Array[int] = []
var _frames: Array[int] = []
var paused := false
func record_tick(now_ms: int) -> void: _ticks.append(now_ms)
func record_frame(now_ms: int) -> void: _frames.append(now_ms)
func _rate(events: Array[int], now_ms: int) -> int:
	var n := 0
	for t in events:
		if t > now_ms - WINDOW_MS and t <= now_ms: n += 1
	return int(floor(float(n) * 1000.0 / float(WINDOW_MS))) # floor interim VRF-14.7-counter-rounding
func sim_fps(now_ms: int) -> int: return 0 if paused else _rate(_ticks, now_ms)
func gfx_fps(now_ms: int) -> int: return _rate(_frames, now_ms)
func set_paused(p: bool, now_ms: int) -> void:
	paused = p
	if not p: _ticks.clear() # resume discards paused interval, no spike/decay
static func counter_text(sim: int, gfx: int) -> String:
	return "%d (%d)" % [maxi(sim,0), maxi(gfx,0)] # interim format VRF-14.7-fps-format, top-left pinned
static func adjust_cap(cap: int, dir: int) -> int:
	if cap <= 0: return CAP_MAX if dir < 0 else 0
	return clampi(cap + dir * CAP_STEP, CAP_MIN, CAP_MAX) # never 0 via keys, clamp bounds
static func parse_cap(val: String, is_gfx: bool) -> Dictionary:
	var def := DEFAULT_GFX_CAP if is_gfx else DEFAULT_SIM_CAP
	var token := "G_FPS_CAP" if is_gfx else "FPS_CAP"
	if not val.strip_edges().is_valid_int():
		return {"value": def, "error": "Invalid %s value '%s': fallback %d" % [token, val, def]}
	var v := int(val.strip_edges())
	if v < 0 or v > CAP_MAX:
		return {"value": def, "error": "Invalid %s value '%s': fallback %d" % [token, val, def]}
	if is_gfx and v == 0:
		return {"value": 50, "error": ""} # interim VRF-14.7-g-fps-cap-zero behaves 50, uncapped carried not shipped
	return {"value": v, "error": ""} # sim 0 uncapped pinned
static func recovery_levers() -> Array:
	return [
		{"lever":"geld/slaughter cats","applies":"live","verify":"VRF-14.7-verify-1"},
		{"lever":"atom-smash refuse","applies":"live","verify":"VRF-14.7-verify-2"},
		{"lever":"seal caverns","applies":"live","verify":"VRF-14.7-verify-3"},
		{"lever":"traffic-designate main halls","applies":"live","verify":"VRF-14.7-verify-4"},
		{"lever":"forbid outside items","applies":"live","verify":"VRF-14.7-verify-5"},
		{"lever":"cap population","applies":"live","verify":"VRF-14.7-verify-6"},
		{"lever":"edit init.txt and restart","applies":"restart-only","verify":"by construction"}]
# Input polling not gated to presented frames; latency bound one poll interval.
# Flashing driver: presented frame interim, pauses freeze sim flashing.
const INPUT_LATENCY_BOUND_MS := 16
const FLASH_DRIVER := "presented-frame-interim"
