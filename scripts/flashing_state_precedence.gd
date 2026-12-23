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
