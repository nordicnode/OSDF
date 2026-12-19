class_name AnimationPhase
extends RefCounted
## Prompt 4.15 sole owner: randomness, distribution and
## seed layer Prompt 4.6 leaves unruled. Cites 4.6 glyph
## catalogue, 5.7 flashing phase, 24.4 tile variants,
## 70.30 randomness tuple, 1.3 notation, 140.18/444.15
## registers, 20.30 stream fate; none restated, no rival
## vocabulary minted.
## Genuine evidence (audit-b-4-6): one surface pinned in
## g_src/graphics.cpp:543-552 — macro REC shown when
## SDL_GetTicks()%1000>500, PLAY when <=500: global
## wall-clock phase, 1000ms period, no seed, no
## randomness, not preserved across load. That row is
## genuine-pinned. No genuine text/capture pins in-world
## phase assignment, distribution, seed stability or
## synchrony; FLASH/BLINK/ANIM absent from data/init.
## Every in-world row candidate interim project-chosen
## non-classic behind VERIFY-38.17-animation-phase.
## Live code already conforms to interim rows: 4.6
## tick-derived offset 0, main graphical-tick flash
## 50/50, draw_order placement X period 10. Macro
## REC/PLAY consumer not wired. PARTIAL.
const VERIFY_ROW := "VERIFY-38.17-animation-phase"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE := "genuine-pinned g_src/graphics.cpp:543-552"
const SURFACES := ["animated_glyph_family", "creature_status_flash",
	"stacked_creature_cycle", "placement_preview",
	"look_marker_flash", "macro_rec_play", "minimap",
	"menu_title_text"]
const UNITS := ["global", "per_entity", "per_tile", "per_class"]
# Interim assignment per surface; macro row genuine.
const ASSIGNMENT := {
	"animated_glyph_family": "global",
	"creature_status_flash": "global",
	"stacked_creature_cycle": "per_tile",
	"placement_preview": "global",
	"look_marker_flash": "global",
	"macro_rec_play": "global",
	"minimap": "none",
	"menu_title_text": "none",
}
const HAZARDS := [
	["lockstep_or_scatter_contrary_to_rows", "repaired-interim"],
	["phase_changes_across_redraw_load_tileset", "repaired-interim"],
	["animation_draws_touch_simulation_streams", "repaired-interim"],
	["phase_encodes_unrowed_state", "repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for s in SURFACES:
		for u in UNITS:
			rows.append(row(s, u))
	return rows

static func row(surface: String, unit: String) -> Dictionary:
	if not SURFACES.has(surface) or not UNITS.has(unit):
		return {}
	var assigned: String = ASSIGNMENT[surface]
	var impossible := ""
	if assigned == "none":
		impossible = "impossible: surface has no animation"
	elif unit != assigned:
		impossible = "impossible: interim assignment is " + assigned
	var genuine := surface == "macro_rec_play" and unit == "global"
	return {
		"outcome": "phase state shown for " + surface,
		"host": "4.6 cited, restated none",
		"family": surface,
		"support": _support(surface),
		"endpoints": "inclusive both ends, stated in support",
		"weights": "degenerate point mass; no random weighting",
		"seed_source": "none; no seed input",
		"stream_identity": "presentation-only; never a simulation stream",
		"roll_moment": "none; phase is a pure function, never rolled",
		"reroll_moment": "no reroll, stated in words",
		"continuity": _continuity(surface),
		"streak_bounds": "unbounded lockstep permitted, stated in words",
		"visible_internal_boundary": "phase carries no state beyond the rowed family/status state; seed/stream position never shown",
		"assignment": assigned,
		"distribution": "deterministic; distribution is a point mass on the function value",
		"seed_inputs": "entity not an input; tile coordinates " + ("input only as stacked set identity" if surface == "stacked_creature_cycle" else "not an input") + "; world seed not an input; surface identity input",
		"synchrony_bound": _synchrony(surface),
		"encodes_state": "excluded beyond rowed state; correlation with identity/progress excluded",
		"reduced_flashing": "no genuine option evidenced in data/init; none presented as classic",
		"impossible": impossible,
		"verify": VERIFY_ROW if not genuine else "discharged sub-row: macro REC/PLAY only",
		"label": GENUINE if genuine else INTERIM,
	}

static func _support(surface: String) -> String:
	match surface:
		"macro_rec_play":
			return "REC when wall_ms%1000 in [501,999], PLAY when in [0,500]"
		"creature_status_flash", "look_marker_flash":
			return "graphical_tick phase 0 normal / 1 swapped, 50 frames each"
		"placement_preview":
			return "tick%10 in [0,4] X shown, [5,9] hidden"
		"stacked_creature_cycle":
			return "index into stable-id ordered stack by tick phase"
		"animated_glyph_family":
			return "floor(tick/period) mod state_count, period cited 4.6"
		_:
			return "single static state; no animation"

static func _continuity(surface: String) -> String:
	if surface == "macro_rec_play":
		return "wall-clock; redraw/scroll/resize/pause preserve by clock, load does not preserve phase"
	if ASSIGNMENT[surface] == "none":
		return "static across redraw/scroll/resize/save/load/tileset/pause"
	return "pure function of tick: redraw/scroll/resize/tileset preserve; save/load same tick same phase; pause freezes tick so phase freezes; presentation never advances simulation stream"

static func _synchrony(surface: String) -> String:
	match surface:
		"animated_glyph_family":
			return "whole screen, siege or fluid body may flash in lockstep; neighbour correlation required by global phase (interim)"
		"stacked_creature_cycle":
			return "per-tile sets independent; neighbours uncorrelated permitted"
		"macro_rec_play":
			return "single indicator; synchrony not applicable"
		_:
			return "all instances share global phase; lockstep permitted (interim)"

# Pure phase functions. No RNG, no stream, no state.
static func macro_indicator(wall_ms: int, recording: bool,
		playing: bool) -> String:
	var phase := ((wall_ms % 1000) + 1000) % 1000
	if recording and phase > 500:
		return "REC"
	if playing and phase <= 500:
		return "PLAY"
	return ""

static func flash_swapped(graphical_tick: int) -> bool:
	return (graphical_tick / 50) % 2 == 1

static func placement_shown(tick: int) -> bool:
	return ((tick % 10) + 10) % 10 <= 4

static func family_phase(tick: int, period: int,
		state_count: int) -> int:
	if period <= 0 or state_count <= 1:
		return 0
	var step := int(tick / period)
	return ((step % state_count) + state_count) % state_count

# Stacked cycle: entering/leaving entities never shift
# others' identity order; index is tick-derived only.
static func stacked_index(tick: int, period: int,
		stack_size: int) -> int:
	if stack_size <= 0:
		return -1
	return family_phase(tick, period, stack_size)

static func hazards() -> Array:
	return HAZARDS.duplicate()
