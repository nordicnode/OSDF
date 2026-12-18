class_name AnimatedGlyphs
extends RefCounted
## Prompt 4.6 sole owner: animated and in-progress glyph catalogue.
## Animation = glyph/colour alternation between pinned states on a pinned
## phase over discrete tiles/ticks. No smooth motion, interpolation,
## particles, alpha fades, progress bars or v50 sprites.
## Phase source ruled per family: tick-derived for every family
## (Round-10 r10-a-C5; Round-18: never wall-clock, never a simulation
## stream, never serialised into deterministic state; reset point = load
## tick, phase is a pure function of (family, tick)). Pausing freezes
## phase because the fortress tick does not advance; movie playback
## (Prompt 28.2 cites this) evaluates the same function at the movie tick.
## Phase step = floor(tick / period) mod state count, integer division
## truncating toward zero, offset 0 for every row
## (VRF-4.6-shared-phase-offset). Animation speed never scales with FPS.
## All periods/forms/thresholds are candidate/project-chosen/non-classic
## interims behind their own VRF-4.6-* row (owner 4.7, deadline before
## 4.7 sends, carry 14.4); PARTIAL while any row is open.
## Stored form: none. Phase is derived-from-tick; commit point n/a;
## exactly-once across save/load = same tick yields identical glyph.
const PERIOD := 10 # fortress ticks per step, phase ticks 0-9, offset 0
const CROP_STAGE_TICKS := 1200 # 1 fortress day per growth stage
# Colours are CP437 palette indices (BLACK0 BLUE1 GREEN2 CYAN3 RED4
# MAGENTA5 BROWN6 LGRAY7 DGRAY8 LBLUE9 LGREEN10 LCYAN11 LRED12
# LMAGENTA13 YELLOW14 WHITE15).
# Row: [family, look_name, states[[glyph,fg]...], period_ticks, vrf_id, start_stop]
const CATALOGUE: Array = [
 ["fluid_flow","flowing liquid",[["~",9]],0,"VRF-4.6-fluid-flow-glyph","depth 1-7 flowing; still = approx glyph, re-evaluated every 1 tick"],
 ["fire","fire",[["☼",12],["☼",14]],PERIOD,"VRF-4.6-fire-period","while tile burns"],
 ["magma","magma",[["≈",12],["~",4]],PERIOD,"VRF-4.6-magma-period","magma surface present"],
 ["smoke","smoke",[["░",8],["▒",8],["▓",8]],0,"VRF-4.6-smoke-density-thresholds","concentration > 0 percent"],
 ["mist","mist",[["░",15],["▒",15],["▓",15]],0,"VRF-4.6-mist-density-thresholds","concentration > 0 percent"],
 ["steam","steam",[["░",7],["▒",7],["▓",7]],0,"VRF-4.6-steam-density-thresholds","concentration > 0 percent"],
 ["dust","dust",[["░",6],["▒",6],["▓",6]],0,"VRF-4.6-dust-density-thresholds","concentration > 0 percent"],
 ["miasma","miasma",[["░",13],["▒",13],["▓",13]],0,"VRF-4.6-miasma-density-thresholds","concentration > 0 percent"],
 ["engraving","engraving in progress",[["╬",7],["┼",7]],PERIOD,"VRF-4.6-engraving-period","exactly while engraving job actively progresses"],
 ["construction_bridge","bridge under construction",[["o",6]],0,"VRF-4.6-construction-bridge-form","until job completes; suspended keeps form"],
 ["construction_well","well under construction",[["o",6]],0,"VRF-4.6-construction-well-form","until job completes; suspended keeps form"],
 ["construction_road","unfinished road",[["±",7]],0,"VRF-4.6-construction-road-form","until job completes; suspended keeps form"],
 ["farm_plot","farm plot",[["≈",6],["═",2]],0,"VRF-4.6-farm-plot-form","plot form before planting, planted form after"],
 ["crop_growth","growing crop",[["═",2],["\"",10],["♣",2]],CROP_STAGE_TICKS,"VRF-4.6-crop-growth-stage-period","planted; stage by crop age"],
 ["machinery_axle","turning axle",[["─",6],["═",6]],PERIOD,"VRF-4.6-machinery-axle-period","powered and working; unpowered = state 0"],
 ["machinery_water_wheel","turning water wheel",[["☼",6],["o",6]],PERIOD,"VRF-4.6-machinery-water-wheel-period","powered and working; unpowered = state 0"],
 ["machinery_windmill","turning windmill",[["X",6],["+",6]],PERIOD,"VRF-4.6-machinery-windmill-period","powered and working; unpowered = state 0"],
 ["machinery_millstone","turning millstone",[["o",7],["☼",7]],PERIOD,"VRF-4.6-machinery-millstone-period","powered and working; unpowered = state 0"],
 ["machinery_vertical_axle","turning vertical axle",[["o",6],["O",6]],PERIOD,"VRF-4.6-machinery-vertical-axle-period","powered and working; unpowered = state 0"],
 ["machinery_gear_assembly","turning gear assembly",[["☼",7],["o",7]],PERIOD,"VRF-4.6-machinery-gear-assembly-period","powered and working; unpowered = state 0"],
 ["machinery_screw_pump","working screw pump",[["÷",6],["%",6]],PERIOD,"VRF-4.6-machinery-screw-pump-period","powered and working, divide toward percent; unpowered = state 0"],
 ["projectile","projectile",[["|",15],["/",15],["-",15],["\\",15]],0,"VRF-4.6-projectile-direction-glyphs","in flight; glyph from travel direction every 1 tick"],
 ["seasonal_blossom","tree in blossom",[["♣",13]],0,"VRF-4.6-seasonal-tree-blossom","calendar/tree state, 1 state at a time"],
 ["seasonal_fruit","fruiting tree",[["♣",12]],0,"VRF-4.6-seasonal-tree-fruit","calendar/tree state, 1 state at a time"],
 ["seasonal_fallen_leaves","fallen leaves",[[".",6]],0,"VRF-4.6-seasonal-tree-fallen-leaves","beneath tree, calendar/tree state"],
 ["seasonal_withered","withered tree",[["♣",6]],0,"VRF-4.6-seasonal-tree-withered","calendar/tree state, 1 state at a time"],
 ["seasonal_dead","dead tree",[["♣",8]],0,"VRF-4.6-seasonal-tree-dead","calendar/tree state, 1 state at a time"],
 ["ice_wall","ice wall",[["█",11]],0,"VRF-4.6-ice-wall-form","1 form at a time, never white terrain"],
 ["ice_floor","ice floor",[[".",11]],0,"VRF-4.6-ice-floor-form","1 form at a time, never white terrain"],
 ["snow","snow",[["≈",15]],0,"VRF-4.6-snow-form","1 form at a time, never white terrain"],
]
const SHARED_PHASE_VRF := "VRF-4.6-shared-phase-offset"
const DENSITY_MEDIA: Array[String] = ["smoke","mist","steam","dust","miasma"]
const MACHINES: Array[String] = ["machinery_axle","machinery_water_wheel","machinery_windmill","machinery_millstone","machinery_vertical_axle","machinery_gear_assembly","machinery_screw_pump"]
static func row(family: String) -> Array:
	for r in CATALOGUE:
		if r[0] == family: return r
	return []
static func look_name(family: String) -> String:
	var r := row(family)
	return str(r[1]) if not r.is_empty() else ""
static func phase_step(tick: int, period: int, state_count: int) -> int:
	if period <= 0 or state_count <= 1: return 0
	var step := int(tick / period) # truncates toward zero
	return ((step % state_count) + state_count) % state_count
static func state_at(family: String, tick: int, active: bool = true) -> Array:
	# Inactive/stopped = pinned stopped state 0. Caller passes the fortress
	# tick; while paused the tick is frozen so phase is frozen.
	var r := row(family)
	if r.is_empty(): return []
	var states: Array = r[2]
	if not active: return states[0]
	return states[phase_step(tick, int(r[3]), states.size())]
static func fluid_glyph(depth: int, flowing: bool, show_flow_amounts: bool = false) -> String:
	# VRF-4.6-fluid-flow-glyph; shown depth digit replaces glyph (4.1), not animated away.
	if depth <= 0: return ""
	if show_flow_amounts: return str(clampi(depth, 1, 7))
	return "~" if flowing else "≈"
static func density_glyph(medium: String, concentration_pct: int) -> String:
	# Per-medium VRF-4.6-<medium>-density-thresholds; shade family, never alpha.
	if not DENSITY_MEDIA.has(medium): return ""
	if concentration_pct <= 0: return ""
	if concentration_pct <= 33: return "░"
	if concentration_pct <= 66: return "▒"
	return "▓"
static func engraving_glyph(tick: int, actively_progressing: bool) -> String:
	if not actively_progressing: return ""
	return str(state_at("engraving", tick)[0])
static func construction_glyph(kind: String, planted: bool = false, crop_age_ticks: int = 0) -> String:
	# Suspended/abandoned sites keep the in-progress form: no terrain revert,
	# and no hammer/hourglass/percentage/progress bar ever.
	match kind:
		"bridge": return "o"
		"well": return "o"
		"road": return "±"
		"farm_plot":
			if not planted: return "≈"
			var stage := clampi(int(crop_age_ticks / CROP_STAGE_TICKS), 0, 2)
			return str(row("crop_growth")[2][stage][0])
	return ""
static func machine_glyph(kind: String, tick: int, powered_and_working: bool) -> String:
	if not MACHINES.has(kind): return ""
	return str(state_at(kind, tick, powered_and_working)[0])
static func projectile_glyph(dx: int, dy: int) -> String:
	# 8 directions inclusive; diagonal never draws as horizontal dash.
	var sx := signi(dx); var sy := signi(dy)
	if sx == 0 and sy == 0: return "•"
	if sx == 0: return "|"
	if sy == 0: return "-"
	return "\\" if sx == sy else "/"
static func phase_rows() -> Array:
	# Round-10 load/pause/movie rows per family, all tick-derived.
	var out: Array = []
	for r in CATALOGUE:
		out.append({"family":r[0],"phase_source":"tick-derived","at_save":"derived from tick, not serialised","on_load":"same tick, identical glyph, no skip/double","paused":"frozen, tick does not advance","movie":"same function at movie tick (28.2 cites)"})
	return out
