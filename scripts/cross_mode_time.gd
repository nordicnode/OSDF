class_name CrossModeTime
extends RefCounted
## Prompt 14.12 sole owner: cross-mode time scaling and step keys.
## Exact 0.47.05 evidence: interface.txt [BIND:A_WAIT][KEY:.]
## [BIND:A_SHORT_WAIT][KEY:,] [BIND:D_ONESTEP][KEY:.]; syndrome raws
## e.g. [CE_PAIN:...:START:50:PEAK:500:END:1500] (creature_insects.txt);
## plant_standard.txt [GROWDUR:300]/[GROWDUR:500].
## Conversion factor 144 = 172800/1200 (TickPhaseCalendar). Exact-remainder
## arithmetic labelled DELIBERATE DEVIATION until VERIFY pins classic
## (VRF-14.12-*), never presented as classic. Interim: per-entity
## remainder, serialised named field.

const FACTOR := 144  # 172800 adventure/day / 1200 fortress/day
const GROWDUR_BASE_FORTRESS_TICKS := 100  # interim VERIFY

# Step keys: mode -> key -> ticks. Binding constants, full phase ticks.
const STEP_KEYS := {
	"fortress": {".": 1},
	"adventure": {",": 1, ".": 10},
}

# Printed syndrome conversion table (a-C41): 3 phase rows.
# columns phase | fortress ticks | factor | adventure ticks | rounding
static func syndrome_table(start: int, peak: int, end: int) -> Array:
	var rows := []
	for pair in [["START", start], ["PEAK", peak], ["END", end]]:
		rows.append({"phase": pair[0], "fortress_ticks": pair[1],
			"factor": FACTOR, "adventure_ticks": pair[1] * FACTOR,
			"rounding": "exact integer, remainder carried, inclusive boundary: fires when elapsed_fortress_equiv >= phase value"})
	return rows

# Timer classes: remainder owner ruling per class (r10-a-C12).
const TIMER_CLASSES := {
	"syndrome": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "1 fortress-equiv per 144 adventure"},
	"growth_growdur": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "GROWDUR*100 fortress ticks, x144 adventure"},
	"pregnancy": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "fortress ticks, x144 adventure VERIFY"},
	"ageing_birthday": {"owner": "per-entity", "remainder": "recomputed:absolute_tick", "rate": "calendar date, mode-independent"},
	"needs_hunger_thirst_sleep": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "fortress-equiv, never 144x, never frozen VERIFY"},
	"memory_thought_decay": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "fortress-equiv VERIFY"},
	"skill_rust": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "fortress-equiv VERIFY"},
	"wound_healing_infection": {"owner": "per-entity", "remainder": "serialised:cross_mode_remainder", "rate": "fortress-equiv VERIFY"},
}

static func step_ticks(mode: String, key: String) -> int:
	return int(STEP_KEYS.get(mode, {}).get(key, 0))

# Advance a fortress-equivalent timer by adventure ticks, exact remainder.
# state: {elapsed_fortress:int, cross_mode_remainder:int}
static func advance_adventure(state: Dictionary, adventure_ticks: int) -> Dictionary:
	var total: int = int(state.get("cross_mode_remainder", 0)) + adventure_ticks
	var whole: int = total / FACTOR
	return {"elapsed_fortress": int(state.get("elapsed_fortress", 0)) + whole,
		"cross_mode_remainder": total % FACTOR}

static func advance_fortress(state: Dictionary, fortress_ticks: int) -> Dictionary:
	return {"elapsed_fortress": int(state.get("elapsed_fortress", 0)) + fortress_ticks,
		"cross_mode_remainder": int(state.get("cross_mode_remainder", 0))}

static func syndrome_onset_adventure_tick(start_fortress: int) -> int:
	return start_fortress * FACTOR

static func crop_mature_fortress_tick(planted_fortress_tick: int, growdur: int) -> int:
	return planted_fortress_tick + growdur * GROWDUR_BASE_FORTRESS_TICKS

# Transition: absolute tick is single clock; date/hour unchanged.
static func transition(absolute_fortress_tick: int, _from_mode: String, _to_mode: String, activation_skip_fortress_ticks: int = 0) -> int:
	return absolute_fortress_tick + activation_skip_fortress_ticks

# Display honesty: adventure display in fortress-equivalent units labelled.
static func display_duration(mode: String, fortress_ticks: int) -> String:
	if mode == "adventure":
		return "%d fortress-equivalent ticks (%d adventure ticks)" % [fortress_ticks, fortress_ticks * FACTOR]
	return "%d ticks" % fortress_ticks
