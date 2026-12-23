class_name FlashingStatePrecedence
extends RefCounted
## Prompt 5.8 sole owner: flashing-state
## precedence, extending 5.6 entitlement and
## 5.7 phase/encoding, cited never restated.
## Template cited Prompt 70.27, parallel
## registers 140.15/444.12 by label only.
## Genuine evidence (audit-b-4-6): classic cell
## is character/foreground/background/bold
## (g_src/graphics.h:24), so two claimant
## colours cannot blend in one cell; winner
## suppresses, alternates over time, or is
## replaced by a printed third palette colour.
## No genuine text/capture ranks mood, distress,
## military alert, profession or legendary
## flashing: every rank/period/cap row candidate
## interim project-chosen non-classic behind
## VERIFY-35.17-precedence. Live consumer:
## CreatureTable.resolve_creature_visual cites
## distress_entitled and the pinned ch=25 colour
## below (2026-12-22 live wiring); rank, period
## and cap stay interim. PARTIAL.
## Measured genuine distress evidence (2026-12-22,
## sequential-48 v15 and v22 held crossings, v18
## onset, v14/v19/v20/v21 absence, threshold
## probes): distress glyph ch=25 is absent
## stationary below stress 10000, present and
## recurring in runs at/above 10000, alternating
## with identity glyph ch=1. Witness 5407,
## baseline tick 101323, stress 286, hunger 1551,
## identified cell readTile(13,13) dx=+1,dy=+1,
## rendered screen x=12,y=12. Mood -1, rating 2
## and legendary false in every poll of both held
## runs, so distress rank against mood/legendary
## is unconfounded but also unproven; rank,
## period and cap stay interim. PARTIAL.
const VERIFY_ROW := "VERIFY-35.17-precedence"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
## Interim total order, highest first.
const CLAIMANTS := [
	"mood", "distress", "military_alert",
	"legendary", "profession",
]
const RANK := {
	"mood": 50, "distress": 40,
	"military_alert": 30, "legendary": 20,
	"profession": 10,
}
## Transient claimants may preempt persistent
## identity only up to this printed cap (ticks,
## interim); persistent identity then resumes
## in alternation, never permanently hidden.
const TRANSIENT := ["mood", "distress",
	"military_alert"]
const PREEMPT_CAP_TICKS := 200
const ALTERNATE_PERIOD_TICKS := 20
const STACKING_CEILING := 1
const HAZARDS := [
	["winner_depends_on_acquisition_or_check_order",
		"repaired-interim"],
	["transient_flash_permanently_hides_profession",
		"repaired-interim"],
	["alternation_with_no_printed_period",
		"repaired-interim"],
	["colour_blend_in_one_cell", "repaired-interim"],
]

## Measured distress threshold and glyphs.
const DISTRESS_STRESS_THRESHOLD := 10000
const DISTRESS_GLYPH := 25
const IDENTITY_GLYPH := 1
## Pinned genuine ch=25 cell colour, recorded by
## the DFHack sampler readTile(13,13) in the
## corrected stressed, threshold-10000 and held
## runs: foreground 4, background 0, bold true
## in every ch=25 sample (1855 of 1855 in the
## threshold-10000 run, 299 of 2001 held).
## Bold brightens slot 4 to its bright pair, so
## the displayed colour is slot 12 LRED
## (255,0,0) on slot 0 BLACK; OSDF cells carry
## no bold bit, so the live renderer uses the
## display slot directly. Not slot 4 dark red
## (128,0,0): that shade in genuine captures is
## other status/minimap cells, unattributed.
const DISTRESS_FG := 4
const DISTRESS_BG := 0
const DISTRESS_BOLD := true
const DISTRESS_DISPLAY_FG := 12
const DISTRESS_DISPLAY_BG := 0
## Measured genuine distress duty cycle
## (2026-12-22 corrected stressed-only run,
## stress 20000, sampler span 2000 game ticks,
## 2002 samples): identity ch=1 for 40 ticks
## then distress ch=25 for 20 ticks, a repeated
## 60 tick succession, 14 clean 40/20 cycles,
## for example ch=1 ticks 101954 to 101993
## then ch=25 101994 to 102013. Combined
## legendary plus stressed kept the same outer
## 40/20 succession (14 clean moving cycles, 15
## across the run) with the legendary phase
## inside the identity windows, so distress
## duty is its own cycle and does not suppress
## or get suppressed by legendary phase.
## Held stress 10000: ch=25 in 299 of 2001
## samples, 19 runs, 10 exact-20 runs,
## adjacencies ch1 to ch25 4 and ch25 to ch1
## 6. Paused display frames in the combined
## run also showed ch=25 runs of 20 frames and
## identity runs of 40 frames (22 bold true
## plus 18 bold false), so the 40/20 proportion
## is implemented in OSDF graphical ticks.
## PARTIAL bound: sampler runs are measured in
## game ticks and samples, and the exact phase
## origin and graphical-frame to game-tick
## mapping at every simulation speed are not
## proven; the implemented bound is identity
## shown twice as long as distress, 40 then 20
## graphical ticks, recurring. Rank, alternate
## period 20 and preemption cap 200 above stay
## interim and are not this duty cycle.
const DISTRESS_IDENTITY_TICKS := 40
const DISTRESS_TICKS := 20
const DISTRESS_CYCLE_TICKS := 60
const MEASURED_DUTY := {
	"stressed_stress": 20000,
	"identity_ticks": 40, "distress_ticks": 20,
	"cycle_ticks": 60, "clean_cycles": 14,
	"combined_clean_cycles_moving": 14,
	"combined_clean_cycles_total": 15,
	"held_stress": 10000, "held_ch25": 299,
	"held_total": 2001, "held_runs": 19,
	"held_exact_20_runs": 10,
	"held_adj_1_to_25": 4,
	"held_adj_25_to_1": 6,
}
## Measured genuine legendary phase (2026-12-22
## corrected legendary-only run, rating 15, stress
## unchanged 286, sampler span 2000 ticks, 2002
## samples): ch=1 in 1937 of 2002, ch=25 in 0,
## identity foreground 7 background 0 bold false
## (grey, display slot 7) for 66 to 70 ticks then
## bold true (white, display slot 15) for 32 to
## 34 ticks, roughly 100 tick cycles, more than
## 10 full cycles; clean examples bold false
## 101891 to 101960 then bold true 101961 to
## 101994, and bold false 102995 to 103059 then
## bold true 103060 to 103093. Combined rating
## 15 plus stress 20000 kept the outer 40/20
## succession (14 clean moving cycles, 15 total)
## with legendary slices inside the 40 tick
## identity blocks, in order over each roughly
## 300 tick recurrence: 20 bold true plus 20 bold
## false, 26 bold false plus 14 bold true, 40
## bold false, 6 bold false plus 34 bold true, 40
## bold false (for example blocks starting ticks
## 102008, 102068, 102128, 102188, 102248).
## Moving combined ch=1 was foreground 7
## background 0 in all 1072 samples, bold false
## 709, bold true 363; ch=25 foreground 4
## background 0 bold true in all 574. A 66 grey /
## 34 white legendary cycle of 100 ticks, offset
## so white runs graphical ticks 86 to 119 of
## each 100, reproduces all 5 combined slices
## exactly against the 40/20 distress cycle and
## sits inside the measured alone ranges (66 in
## 66 to 70, 34 in 32 to 34). Implemented in
## graphical ticks with the same PARTIAL bound as
## distress duty: relative phase between the 2
## cycles is measured, absolute phase origin and
## graphical-frame to game-tick mapping at every
## speed are not proven. Profession colour is not
## the moving legendary substrate: genuine moving
## identity was foreground 7 in every sample.
const LEGENDARY_GREY_TICKS := 66
const LEGENDARY_WHITE_TICKS := 34
const LEGENDARY_CYCLE_TICKS := 100
const LEGENDARY_FG := 7
const LEGENDARY_BG := 0
const LEGENDARY_GREY_BOLD := false
const LEGENDARY_WHITE_BOLD := true
const LEGENDARY_GREY_DISPLAY_FG := 7
const LEGENDARY_WHITE_DISPLAY_FG := 15
const LEGENDARY_DISPLAY_BG := 0
const MEASURED_LEGENDARY := {
	"alone_ch1": 1937, "alone_total": 2002,
	"alone_ch25": 0, "alone_stress": 286,
	"grey_min": 66, "grey_max": 70,
	"white_min": 32, "white_max": 34,
	"combined_clean_moving": 14,
	"combined_clean_total": 15,
	"combined_moving_ch1": 1072,
	"combined_moving_bold_false": 709,
	"combined_moving_bold_true": 363,
	"combined_ch25": 574,
	"combined_slice_grey_white": [
		[20, 20], [26, 14], [40, 0],
		[6, 34], [40, 0],
	],
}
## Measured genuine on-fire succession
## (2026-12-22, expendable copies, witness 5407,
## baseline tick 101323, stress 286, rating 2,
## cell readTile(13,13) dx=+1,dy=+1 rendered
## x=12,y=12, 1-cell sampler, overlay widgets
## disabled, 2002 samples over 2000 ticks each):
## direct body_part_status on_fire writes alone
## (count 0 to 89) cleared before sampling:
## identity ch=1 foreground 7 background 0 bold
## false in 1865 samples, verify on_fire_count
## 0, no fire colour. With the sampler
## re-applying on_fire=true to all 89 body parts
## every frame, fire identity showed ch=1
## foreground 4 background 0 bold true (display
## slot 12) and foreground 6 background 0 bold
## true (display slot 14), rapid irregular runs
## mean 3.5 to 4.2 ticks, roughly half each:
## alone moving segment slot 14 in 894 and
## slot 12 in 738 samples, adjacencies 211 and
## 209; fire plus legendary rating 15 slot 12
## in 876 and slot 14 in 778, grey/white
## foreground 7 in 0 moving samples, so fire
## suppresses legendary phase; fire plus stress
## 20000 kept outer distress succession, ch=25
## foreground 4 background 0 bold true runs of
## exactly 20 ticks 23 times, identity fire
## blocks of exactly 40 ticks 22 times, moving
## ch=25 in 530, fire slot 12 in 561 and slot
## 14 in 546; all 3 together ch=25 runs of 20
## ticks 17 times, identity blocks of 40 ticks
## 19 times, moving ch=25 in 505, slot 14 in
## 585 and slot 12 in 513, legendary grey/white
## in 0 moving samples. Verify on_fire_count
## was 0 in every run after sampling stopped,
## so temperature logic clears direct writes;
## genuine burning injury/death and the exact
## random flicker sequence, origin and frame
## mapping stay PARTIAL. Implemented flicker
## reproduces measured colours, roughly equal
## proportion and rapid run scale only: 2 tick
## blocks from a fixed 64 block pattern, 64
## yellow and 64 red ticks per 128 tick cycle,
## mean run 4 ticks, maximum run 10 ticks.
const FIRE_RED_FG := 4
const FIRE_YELLOW_FG := 6
const FIRE_BG := 0
const FIRE_BOLD := true
const FIRE_RED_DISPLAY_FG := 12
const FIRE_YELLOW_DISPLAY_FG := 14
const FIRE_DISPLAY_BG := 0
const FIRE_BLOCK_TICKS := 2
const FIRE_CYCLE_TICKS := 128
const FIRE_PATTERN := "0001110101111011000001100100111101000100010101101111000001110101"
const MEASURED_FIRE := {
	"alone_yellow": 894, "alone_red": 738,
	"alone_adj_yellow_red": 211,
	"alone_adj_red_yellow": 209,
	"legendary_red": 876,
	"legendary_yellow": 778,
	"legendary_grey_white": 0,
	"stressed_ch25": 530, "stressed_red": 561,
	"stressed_yellow": 546,
	"stressed_ch25_exact_20_runs": 23,
	"stressed_identity_exact_40_blocks": 22,
	"all3_ch25": 505, "all3_yellow": 585,
	"all3_red": 513,
	"all3_ch25_exact_20_runs": 17,
	"all3_identity_exact_40_blocks": 19,
	"all3_grey_white": 0,
	"direct_write_identity_fg7": 1865,
	"on_fire_count_staged": 89,
	"on_fire_count_verify": 0,
}
## Crossing point varied by trajectory across the
## 2 held runs; ranges, never a single death.
const CROSSING_SUPPLIED_RANGE := [31, 38]
const CROSSING_DEATH_RANGE := [37, 44]
const CROSSING_WAVE_RANGE := [36, 43]
## Held crossing runs, exact measured values.
## anywhere_ch25 -1 = not measured (v22 1-cell
## sampler by design). stationary_before_total
## -1 = denominator not recorded (v15 report).
## v22: all 5 overlay widgets disabled, so its
## screen lacks overlay glyphs by design, and a
## shutdown abort after DONE (core PID 136035)
## is a caveat, not a run crash.
const MEASURED_HELD_RUNS := [
	{
		"run": "v15", "span": 144000,
		"sampler_cells": 25,
		"overlay_widgets_enabled": 5,
		"crossing_supplied": 31,
		"crossing_death": 37, "crossing_wave": 36,
		"crossing_poll_tick": 210746,
		"crossing_poll_stress": 10031,
		"previous_poll_tick": 210641,
		"previous_poll_stress": 9980,
		"first_ch25_tick": 210702,
		"crossing_polls": 571, "polls": 1675,
		"identified_ch25": 9982,
		"identified_total": 181388,
		"anywhere_ch25": 10055,
		"anywhere_total": 181388,
		"stationary_ch25": 7096,
		"stationary_total": 120041,
		"stationary_ch25_before_crossing": 0,
		"stationary_before_total": -1,
		"ch25_runs": 561, "ch25_max_run": 23,
		"adj_1_to_25": 500, "adj_25_to_1": 493,
		"stress_max": 11936, "stress_verify": 11936,
		"mood": -1, "rating": 2,
		"legendary": false,
		"shutdown_abort_after_done": false,
	},
	{
		"run": "v22", "span": 144000,
		"sampler_cells": 1,
		"overlay_widgets_enabled": 0,
		"crossing_supplied": 38,
		"crossing_death": 44, "crossing_wave": 43,
		"crossing_poll_tick": 230712,
		"crossing_poll_stress": 10002,
		"previous_poll_tick": 230605,
		"previous_poll_stress": 9972,
		"first_ch25_tick": 230732,
		"crossing_polls": 139, "polls": 1623,
		"identified_ch25": 5812,
		"identified_total": 176039,
		"anywhere_ch25": -1, "anywhere_total": -1,
		"stationary_ch25": 4026,
		"stationary_total": 137080,
		"stationary_ch25_before_crossing": 0,
		"stationary_before_total": 126756,
		"ch25_runs": 274, "ch25_max_run": 35,
		"adj_1_to_25": 252, "adj_25_to_1": 247,
		"stress_max": 11175, "stress_verify": 11177,
		"mood": -1, "rating": 2,
		"legendary": false,
		"shutdown_abort_after_done": true,
	},
]
## v18 onset is not a held crossing: ch=25 first
## appeared 28 ticks after a stress 9999 poll,
## with 0 crossing polls and 0 stationary ch=25.
const MEASURED_ONSET := {
	"run": "v18", "supplied": 40,
	"stress_poll": 9999,
	"first_ch25_after_poll_ticks": 28,
	"identified_ch25": 18,
	"identified_total": 169913,
	"stationary_ch25": 0,
	"stationary_total": 127808,
	"crossing_polls": 0,
	"ch25_runs": 3, "ch25_max_run": 11,
	"adj_1_to_25": 2, "adj_25_to_1": 0,
}
## Stationary ch=25 absence below threshold.
const MEASURED_ABSENCE := [
	{"run": "v14", "stationary_ch25": 0,
		"stationary_total": 11740,
		"stress_max": 4497},
	{"run": "v19", "stationary_ch25": 0,
		"stationary_total": 24740,
		"stress_max": 4364},
	{"run": "v20", "stationary_ch25": 0,
		"stationary_total": 19517,
		"stress_max": 4985},
	{"run": "v21", "stationary_ch25": 0,
		"stationary_total": 16581,
		"stress_max": 3950},
]
## Threshold probes: clean 9999 absence, held
## 10000 presence.
const MEASURED_THRESHOLD_PROBES := [
	{"stress": 9999, "ch25": 0, "total": 2002},
	{"stress": 10000, "ch25": 299, "total": 2001},
]

## Distress claimant is entitled exactly at/above
## the measured stress threshold, absent below.
static func distress_entitled(stress: int) -> bool:
	return stress >= DISTRESS_STRESS_THRESHOLD

## Distress duty phase at a graphical tick:
## false (identity) for ticks 0 to 39 of each
## 60 tick cycle, true (distress) for 40 to 59.
static func distress_phase_at(
		graphical_tick: int) -> bool:
	return posmod(graphical_tick,
		DISTRESS_CYCLE_TICKS) \
		>= DISTRESS_IDENTITY_TICKS

## Glyph shown for a stressed creature at a
## graphical tick: identity below threshold at
## every tick, 40 identity then 20 distress
## at or above threshold.
static func distress_glyph_at(stress: int,
		graphical_tick: int) -> int:
	if distress_entitled(stress) \
			and distress_phase_at(graphical_tick):
		return DISTRESS_GLYPH
	return IDENTITY_GLYPH

## Legendary white phase at a graphical tick:
## true (foreground 7 bold true, display slot
## 15) for ticks 86 to 99 and 0 to 19 of each
## 100 tick cycle, false (bold false, display
## slot 7) for ticks 20 to 85. The offset is the
## measured relative phase against the distress
## cycle, reproducing the 5 combined identity
## slices exactly; absolute origin stays PARTIAL.
static func legendary_phase_at(
		graphical_tick: int) -> bool:
	return posmod(graphical_tick + 14,
		LEGENDARY_CYCLE_TICKS) \
		< LEGENDARY_WHITE_TICKS

## Cell shown for a legendary creature at a
## graphical tick as [glyph, display_fg,
## display_bg]: distress ch=25 slot 12 in the
## 20 tick distress window at/above threshold,
## otherwise identity glyph 1 in legendary grey
## slot 7 or white slot 15 by legendary phase.
## Below threshold legendary grey/white shows at
## every tick and ch=25 never shows.
static func legendary_cell_at(stress: int,
		graphical_tick: int) -> Array:
	if distress_entitled(stress) \
			and distress_phase_at(graphical_tick):
		return [DISTRESS_GLYPH,
			DISTRESS_DISPLAY_FG,
			DISTRESS_DISPLAY_BG]
	return [IDENTITY_GLYPH,
		LEGENDARY_WHITE_DISPLAY_FG
		if legendary_phase_at(graphical_tick)
		else LEGENDARY_GREY_DISPLAY_FG,
		LEGENDARY_DISPLAY_BG]

## Fire flicker phase at a graphical tick: true
## is yellow display slot 14 (foreground 6 bold
## true), false is light red display slot 12
## (foreground 4 bold true), identity glyph and
## background 0 in both. Genuine runs are rapid
## and irregular with roughly equal totals; the
## fixed pattern reproduces proportion and run
## scale, not a proven genuine sequence.
static func fire_phase_at(
		graphical_tick: int) -> bool:
	var block: int = posmod(
		graphical_tick / FIRE_BLOCK_TICKS,
		FIRE_PATTERN.length())
	return FIRE_PATTERN[block] == "1"

## Cell shown for an on-fire creature at a
## graphical tick as [glyph, display_fg,
## display_bg]: distress ch=25 slot 12 in the
## 20 tick distress window at/above threshold,
## otherwise identity glyph 1 in fire slot 12
## or 14 by fire phase. Legendary grey/white
## never shows under fire, measured 0 moving
## samples with legendary alone or all 3.
static func fire_cell_at(stress: int,
		graphical_tick: int) -> Array:
	if distress_entitled(stress) \
			and distress_phase_at(graphical_tick):
		return [DISTRESS_GLYPH,
			DISTRESS_DISPLAY_FG,
			DISTRESS_DISPLAY_BG]
	return [IDENTITY_GLYPH,
		FIRE_YELLOW_DISPLAY_FG
		if fire_phase_at(graphical_tick)
		else FIRE_RED_DISPLAY_FG,
		FIRE_DISPLAY_BG]

static func distress_claimant(stress: int) -> Dictionary:
	return {
		"claimant": "distress",
		"entitled": distress_entitled(stress),
		"glyph": DISTRESS_GLYPH,
		"identity_glyph": IDENTITY_GLYPH,
		"fg": DISTRESS_FG, "bg": DISTRESS_BG,
		"bold": DISTRESS_BOLD,
		"display_fg": DISTRESS_DISPLAY_FG,
		"display_bg": DISTRESS_DISPLAY_BG,
		"threshold": DISTRESS_STRESS_THRESHOLD,
		"verify": VERIFY_ROW,
		"label": "measured genuine threshold; "
			+ "rank/period/cap " + INTERIM,
	}

## Onset (ch=25 seen, no poll at/above threshold)
## is distinct from a held crossing.
static func crossing_classification(
		crossing_polls: int,
		ch25_count: int) -> String:
	if crossing_polls > 0 and ch25_count > 0:
		return "held-crossing"
	if ch25_count > 0:
		return "onset-not-held"
	return "absent"

static func measured_evidence() -> Dictionary:
	return {
		"held_runs": MEASURED_HELD_RUNS.duplicate(true),
		"onset": MEASURED_ONSET.duplicate(true),
		"absence": MEASURED_ABSENCE.duplicate(true),
		"threshold_probes":
			MEASURED_THRESHOLD_PROBES.duplicate(true),
		"crossing_supplied_range":
			CROSSING_SUPPLIED_RANGE.duplicate(),
		"crossing_death_range":
			CROSSING_DEATH_RANGE.duplicate(),
		"crossing_wave_range":
			CROSSING_WAVE_RANGE.duplicate(),
	}

## Resolve with distress entitlement driven by
## measured stress: distress joins the claimant
## set only at/above threshold, and is removed
## below it even if listed by the caller.
static func resolve_at_stress(claimants: Array,
		stress: int, tick: int,
		age: int) -> Dictionary:
	var present: Array = []
	for c in claimants:
		if c != "distress" and not present.has(c):
			present.append(c)
	if distress_entitled(stress):
		present.append("distress")
	var res := resolve(present, tick, age)
	if not res.is_empty():
		res["stress"] = stress
		res["distress_entitled"] = \
			distress_entitled(stress)
	return res

static func census() -> Array:
	var rows: Array = []
	for i in CLAIMANTS.size():
		for j in range(i + 1, CLAIMANTS.size()):
			rows.append(pair_row(CLAIMANTS[i],
				CLAIMANTS[j]))
	return rows

static func pair_row(a: String, b: String) -> Dictionary:
	if not RANK.has(a) or not RANK.has(b) or a == b:
		return {}
	var winner: String = a if RANK[a] > RANK[b] else b
	var loser: String = b if winner == a else a
	return {
		"claimants": [a, b],
		"rank": [RANK[a], RANK[b]],
		"composition": "suppress, then alternate "
			+ "with printed period "
			+ str(ALTERNATE_PERIOD_TICKS)
			+ " ticks after preemption cap; "
			+ "never blend in one cell (interim)",
		"exemption": "transient preempts persistent "
			+ "identity at most "
			+ str(PREEMPT_CAP_TICKS)
			+ " ticks (interim)",
		"stacking_ceiling": STACKING_CEILING,
		"tie_break": "printed rank, then claimant "
			+ "id; acquisition/check order never "
			+ "decides (interim)",
		"winner": winner,
		"loser": loser,
		"loser_fate": "suppressed and recorded, "
			+ "resurfaces on winner clear or "
			+ "alternation phase; never dropped "
			+ "(interim)",
		"evaluation": "after 5.6 entitlement, "
			+ "before 5.7 phase/encoding (interim)",
		"feedback": "unit glyph/colour per winner, "
			+ "redundant channel cited 5.7; loser "
			+ "recoverable from record (interim)",
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

## Resolve a claimant set at a tick. Order of
## input deliberately unused. age = ticks since
## highest transient began preempting.
static func resolve(claimants: Array, tick: int,
		age: int) -> Dictionary:
	var present: Array = []
	for c in claimants:
		if RANK.has(c) and not present.has(c):
			present.append(c)
	if present.is_empty() or tick < 0 or age < 0:
		return {}
	present.sort_custom(func(x, y):
		return RANK[x] > RANK[y])
	var top: String = present[0]
	var shown: String = top
	# After cap, alternate top with next claimant
	# so persistent identity is never hidden for
	# good; period printed above.
	if present.size() > 1 and TRANSIENT.has(top) \
			and age >= PREEMPT_CAP_TICKS:
		var phase := posmod(tick,
			ALTERNATE_PERIOD_TICKS * 2)
		if phase >= ALTERNATE_PERIOD_TICKS:
			shown = present[1]
	var losers: Array = []
	for c in present:
		if c != shown:
			losers.append([c,
				"suppressed-recorded (interim)"])
	return {"shown": shown, "winner": top,
		"losers": losers, "verify": VERIFY_ROW,
		"label": INTERIM}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)
