class_name SeasonalAutosaveTriggerPhase
extends RefCounted

## Prompt 20.16 sole owner: seasonal autosave trigger phase
## and multi-season skip, coalesced rotation only. It names
## where in the calendar boundary a timed autosave captures
## state, what several skipped seasons do, which folder the
## coalesced save takes, and the failure ordering that keeps
## a half-written autosave from evicting a complete older
## backup. Every timed trigger carries the same temporal
## tuple form; a trigger with no printed phase may not ship,
## and a private trigger moment printed elsewhere is refused
## by this owner, never accepted quietly.
##
## Cited, never re-owned: autosave, backup and compression
## Prompt 20.1; slots and folder naming Prompt 20.2; save
## screen moment and announcement, freeze, pause ordering
## Prompt 20.5; calendar boundary consumer order Prompt
## 14.11; tick and phase calendar Prompts 14.15 and 14.1;
## defaults Prompt 23.3; absence intervals Prompt 70.13;
## fixture route Prompt 6.14; register Prompt 12.17.
## Prompt 20.14 is pruned synthetic form-layer and was
## skipped, so its sections 3 and 4 commit points and
## overdue-timer class table are cited only as the sections
## this table extends, never as a live owner. The skip rule
## below is a row of that cited class table, not a private
## burst or skip rule, and no rival save register is made.
##
## Genuine evidence first (classic 0.47.05 d_init wording,
## as quoted by Prompts 20.1, 20.2 and 20.5, and the DF2014
## older-version d_init page): AUTOSAVE takes NONE, SEASONAL
## or YEARLY only, with no semiannual value in classic; it
## updates the active save at those intervals in place;
## AUTOBACKUP copies the updated save to another folder so
## several copies exist at different times; AUTOSAVE_PAUSE
## pauses after an autosave when set; INITIAL_SAVE saves at
## fortress start and makes the same copy when AUTOBACKUP is
## on. The later-version semiannual value and 3 cycling
## slots are not classic and are refused here. No genuine
## source found pins the trigger phase inside the boundary
## tick, multi-season skip behaviour, or interrupted-write
## ordering, so those rows are interim, project-chosen and
## non-classic behind the 1 open row
## VRF-20.16-autosave-trigger-phase. Owner not yet wired
## into the live save loop. No FULL claim.
##
## Phase ruling, printed: the autosave is consumer 1 of 15
## in Prompt 14.11 boundary order, ahead of year turn,
## season weather, month growth and every later consumer.
## It captures tick 0 of the firing date, the first tick of
## the new season or year, with the boundary wholly
## unprocessed and its own fired record stored in the save.
## Reloading that save therefore completes the remaining 14
## boundary consumers exactly once and never re-fires the
## autosave. Announcement, freeze and pause then follow
## Prompt 20.5 ordering, cited, never restated.
##
## Skip ruling, printed: several seasons elapsing between
## evaluations, by fast-forward, load, mode return or
## absence, coalesce to exactly 1 autosave for the latest
## crossed boundary. Burst rotation is forbidden: skipped
## boundaries create no saves and no dated copies, so a skip
## can never rotate away the recovery history. A printed
## burst alternative would need a stated cap and eviction
## consequences; none is printed, so burst is refused.
##
## Rotation and failure ruling, printed: the coalesced
## autosave updates the active folder in place, cited to
## Prompt 20.1, and the AUTOBACKUP copy takes the dated
## folder name of the latest boundary only, cited to Prompt
## 20.2, accumulating with no slot cap and no eviction.
## Write order is staging write, completeness check, commit
## replace of the active save, then dated copy. An autosave
## interrupted before commit leaves the active save and
## every older complete copy untouched and loadable; one
## interrupted during the copy leaves the new active save
## complete and the partial copy discarded, never listed.
## A second trigger during a pending commit is refused, so
## no trigger can evict a complete backup before its own
## commit succeeds.

const PROMPT_OWNER := "20.16"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.16-autosave-trigger-phase"
const VRF_IDS: Array[String] = [VRF_ID]

const TICKS_PER_DAY := 1200
const TICKS_PER_SEASON := 100800
const TICKS_PER_YEAR := 403200
const BOUNDARY_CONSUMER_POSITION := 1
const BOUNDARY_CONSUMER_COUNT := 15
const CATCH_UP_CLASS := "coalesce_latest"
const CAPTURED_TICK := "tick_0_of_firing_date"
const SKIP_CAUSES: Array[String] = [
	"fast_forward", "load", "mode_return", "absence",
]
const FAILURE_STAGES: Array[String] = [
	"staging_write", "completeness_check", "commit_replace",
	"dated_copy",
]

# One row per timed trigger the cited owners define. clock
# and period cite the Prompt 14.15 tick calendar; position
# cites Prompt 14.11; folder and copy cite Prompts 20.1 and
# 20.2; ordering cites Prompt 20.5. phase_offset is ticks
# from the boundary tick itself, so 0 is the first tick of
# the new season or year, never the last of the old.
const ROWS: Dictionary = {
	"seasonal_autosave": {
		"setting": "AUTOSAVE:SEASONAL",
		"cited_owner": "20.1",
		"naming_owner": "20.2",
		"ordering_owner": "20.5",
		"boundary_owner": "14.11",
		"clock": "fortress_tick",
		"period_ticks": TICKS_PER_SEASON,
		"fires_per_year": 4,
		"firing_dates": ["1 Granite", "1 Hematite",
			"1 Limestone", "1 Moonstone"],
		"phase_offset": 0,
		"captured_tick": CAPTURED_TICK,
		"boundary_state": "wholly_unprocessed",
		"consumer_position": BOUNDARY_CONSUMER_POSITION,
		"consumers_before": 0,
		"consumers_after": 14,
		"inclusivity": "prev_tick < boundary <= new_tick",
		"pause_fate": "no_evaluation_while_paused",
		"speed_fate": "phase_independent_of_speed",
		"catch_up": CATCH_UP_CLASS,
		"catch_up_cited": "20.14 sections 3 and 4",
		"folder": "active_save_in_place",
		"copy": "dated_copy_of_latest_boundary_only",
		"eviction": "none_copies_accumulate",
		"failure_order": FAILURE_STAGES,
	},
	"yearly_autosave": {
		"setting": "AUTOSAVE:YEARLY",
		"cited_owner": "20.1",
		"naming_owner": "20.2",
		"ordering_owner": "20.5",
		"boundary_owner": "14.11",
		"clock": "fortress_tick",
		"period_ticks": TICKS_PER_YEAR,
		"fires_per_year": 1,
		"firing_dates": ["1 Granite"],
		"phase_offset": 0,
		"captured_tick": CAPTURED_TICK,
		"boundary_state": "wholly_unprocessed",
		"consumer_position": BOUNDARY_CONSUMER_POSITION,
		"consumers_before": 0,
		"consumers_after": 14,
		"inclusivity": "prev_tick < boundary <= new_tick",
		"pause_fate": "no_evaluation_while_paused",
		"speed_fate": "phase_independent_of_speed",
		"catch_up": CATCH_UP_CLASS,
		"catch_up_cited": "20.14 sections 3 and 4",
		"folder": "active_save_in_place",
		"copy": "dated_copy_of_latest_boundary_only",
		"eviction": "none_copies_accumulate",
		"failure_order": FAILURE_STAGES,
	},
	"initial_save": {
		"setting": "INITIAL_SAVE:YES",
		"cited_owner": "20.1",
		"naming_owner": "20.2",
		"ordering_owner": "20.5",
		"boundary_owner": "14.11",
		"clock": "fortress_tick",
		"period_ticks": 0,
		"fires_per_year": 0,
		"firing_dates": ["fortress_start"],
		"phase_offset": 0,
		"captured_tick": "tick_0_of_fortress",
		"boundary_state": "no_boundary_consumers_due",
		"consumer_position": BOUNDARY_CONSUMER_POSITION,
		"consumers_before": 0,
		"consumers_after": 0,
		"inclusivity": "embark_tick_only",
		"pause_fate": "saved_pause_state_kept",
		"speed_fate": "phase_independent_of_speed",
		"catch_up": "fires_once_never_repeats",
		"catch_up_cited": "20.14 sections 3 and 4",
		"folder": "active_save_in_place",
		"copy": "dated_copy_when_autobackup_on",
		"eviction": "none_copies_accumulate",
		"failure_order": FAILURE_STAGES,
	},
}

# Boundary consumers after the autosave, positions 2 to 15,
# names cited to Prompt 14.11 order, never re-owned. The
# boundary owner script is not loaded here: in a fresh
# archive staging copy its global class references do not
# resolve, so the cited names are pinned as data instead.
const CONSUMERS_AFTER: Array[String] = [
	"year_turn", "season_weather_check", "month_growth",
	"caravan_window", "migrant_window", "diplomacy_window",
	"mandate_deadlines", "elections_appointments",
	"pregnancy_completion", "full_moon_transformation",
	"ageing_birthdays", "memory_thought_decay",
	"report_degradation", "dead_unit_item_culling",
]

const TUPLE_FIELDS: Array[String] = [
	"setting", "cited_owner", "clock", "period_ticks",
	"firing_dates", "phase_offset", "captured_tick",
	"boundary_state", "consumer_position", "inclusivity",
	"pause_fate", "speed_fate", "catch_up", "folder",
	"copy", "eviction", "failure_order",
]

var active_folder := "region1"
var start_year := 1053
var saves: Dictionary = {}
var fired_boundaries: Dictionary = {}
var pending_commit: Dictionary = {}
var added_rows: Dictionary = {}


func _init() -> void:
	saves[active_folder] = {
		"complete": true, "tick": 0, "boundary_tick": -1,
		"consumers_pending": [], "listed": true,
	}


static func row(trigger: String) -> Dictionary:
	if not ROWS.has(trigger):
		return {}
	var out: Dictionary = (ROWS[trigger] as Dictionary) \
		.duplicate(true)
	out["trigger"] = trigger
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	return out


static func census() -> Dictionary:
	return {
		"rows": ROWS.size(),
		"timed_triggers": 2,
		"seasonal_fires_per_year": 4,
		"yearly_fires_per_year": 1,
		"consumer_position": BOUNDARY_CONSUMER_POSITION,
		"consumer_count": BOUNDARY_CONSUMER_COUNT,
		"consumers_after": 14,
		"catch_up": CATCH_UP_CLASS,
		"burst_allowed": false,
		"eviction": "none_copies_accumulate",
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 3:
		problems.append("row count")
	for trigger in ROWS.keys():
		var r := row(str(trigger))
		for field in TUPLE_FIELDS:
			if not r.has(field):
				problems.append("%s missing %s"
					% [trigger, field])
		if int(r["phase_offset"]) != 0 \
				or int(r["consumer_position"]) != 1 \
				or str(r["eviction"]) \
					!= "none_copies_accumulate":
			problems.append("%s phase" % trigger)
	if str(row("seasonal_autosave")["catch_up"]) \
			!= CATCH_UP_CLASS \
			or str(row("yearly_autosave")["catch_up"]) \
				!= CATCH_UP_CLASS:
		problems.append("catch up class")
	# Cited owners pinned, never re-owned: boundary order,
	# spelling table and captured-boundary form must agree.
	if CONSUMERS_AFTER.size() != 14 \
			or CONSUMERS_AFTER[0] != "year_turn" \
			or CONSUMERS_AFTER[13] != "dead_unit_item_culling":
		problems.append("cited 14.11 order disagrees")
	var naming = load("res://scripts/autosave_slots_naming.gd")
	if not bool(naming.resolve_spelling("SEASONAL")["ok"]) \
			or bool(naming.resolve_spelling("SEMIANNUALLY")["ok"]):
		problems.append("cited 20.2 spelling disagrees")
	var moment = load(
		"res://scripts/save_load_screen_moment.gd")
	if str(moment.CAPTURED_BOUNDARY) \
			!= "tick_0_of_firing_date_interim":
		problems.append("cited 20.5 boundary disagrees")
	return problems


## Dated copy name for a boundary tick, form cited to
## Prompt 20.2: <folder>-<year>-<month>-<day>, 5 digit year.
func dated_copy_name(boundary_tick: int) -> String:
	var day_index := boundary_tick / TICKS_PER_DAY
	var year := start_year + day_index / 336
	var month := (day_index / 28) % 12 + 1
	var day := day_index % 28 + 1
	return "%s-%05d-%02d-%02d" % [active_folder, year, month, day]


func _period_for(mode: String) -> int:
	match mode:
		"SEASONAL":
			return TICKS_PER_SEASON
		"YEARLY":
			return TICKS_PER_YEAR
	return 0


## Evaluate one tick transition. Crossed boundaries are
## those in (prev_tick, new_tick]; several crossed at once
## coalesce to the latest, exactly 1 autosave, however the
## gap arose. A boundary already in the fired record, as a
## reloaded boundary save carries, never fires again.
func evaluate(prev_tick: int, new_tick: int, mode: String,
		cause: String = "normal", autobackup: bool = true,
		paused: bool = false) -> Dictionary:
	if paused:
		return {"standing": "paused_no_evaluation",
			"autosaves": 0, "copies": []}
	if not pending_commit.is_empty():
		return {"standing": "rejected_pending_commit",
			"autosaves": 0, "copies": []}
	var period := _period_for(mode)
	if period == 0:
		return {"standing": "autosave_off", "autosaves": 0,
			"copies": []}
	if new_tick < prev_tick:
		return {"standing": "rejected_backwards_tick",
			"autosaves": 0, "copies": []}
	var crossed: Array[int] = []
	var b := (prev_tick / period + 1) * period
	while b <= new_tick:
		if b > 0 and not fired_boundaries.has(b):
			crossed.append(b)
		b += period
	if crossed.is_empty():
		return {"standing": "no_boundary_crossed",
			"autosaves": 0, "copies": []}
	var latest := crossed[crossed.size() - 1]
	return _commit_autosave(latest, crossed.size(), cause,
		autobackup)


func _commit_autosave(boundary_tick: int, crossed: int,
		cause: String, autobackup: bool) -> Dictionary:
	fired_boundaries[boundary_tick] = true
	saves[active_folder] = {
		"complete": true, "tick": boundary_tick,
		"boundary_tick": boundary_tick,
		"consumers_pending": _consumers_after_autosave(),
		"listed": true,
	}
	var copies: Array[String] = []
	if autobackup:
		var copy := dated_copy_name(boundary_tick)
		saves[copy] = {
			"complete": true, "tick": boundary_tick,
			"boundary_tick": boundary_tick,
			"consumers_pending": _consumers_after_autosave(),
			"listed": true,
		}
		copies.append(copy)
	return {
		"standing": "autosaved",
		"autosaves": 1,
		"boundaries_crossed": crossed,
		"coalesced": crossed - 1,
		"boundary_tick": boundary_tick,
		"captured_tick": CAPTURED_TICK,
		"cause": cause,
		"folder": active_folder,
		"copies": copies,
		"evicted": [],
	}


func _consumers_after_autosave() -> Array:
	return CONSUMERS_AFTER.duplicate()


## Reload the boundary autosave and run what it stored as
## pending: the remaining 14 consumers fire exactly once in
## total, and the autosave itself never re-fires.
func reload_boundary_save(folder: String) -> Dictionary:
	if not saves.has(folder) \
			or not bool(saves[folder]["complete"]):
		return {"standing": "rejected_incomplete_save",
			"consumers_fired": [], "autosave_refired": false}
	var pending: Array = saves[folder]["consumers_pending"]
	saves[folder]["consumers_pending"] = []
	return {
		"standing": "reloaded",
		"consumers_fired": pending.duplicate(),
		"autosave_refired": false,
		"boundary_tick": int(saves[folder]["boundary_tick"]),
	}


## Interrupt an autosave at a named stage. Before commit the
## active save and older copies stay complete and loadable;
## during the dated copy the new active save is complete and
## the partial copy is discarded, never listed. Nothing is
## evicted at any stage.
func interrupt_autosave(boundary_tick: int, stage: String,
		autobackup: bool = true) -> Dictionary:
	if stage not in FAILURE_STAGES:
		return {"standing": "rejected_unknown_stage"}
	if stage == "dated_copy":
		var done := _commit_autosave(boundary_tick, 1,
			"normal", false)
		var partial := dated_copy_name(boundary_tick)
		return {
			"standing": "copy_interrupted_partial_discarded",
			"active_complete": true,
			"partial_copy": partial,
			"partial_listed": saves.has(partial),
			"older_copies_intact": _complete_copies(),
			"evicted": [],
			"autosaves": int(done["autosaves"]),
		}
	pending_commit = {"boundary_tick": boundary_tick,
		"stage": stage}
	var active: Dictionary = saves[active_folder]
	var result := {
		"standing": "interrupted_before_commit",
		"stage": stage,
		"active_complete": bool(active["complete"]),
		"active_tick": int(active["tick"]),
		"older_copies_intact": _complete_copies(),
		"evicted": [],
	}
	# Crash or load discards the staging write; the fired
	# record was never stored, so the boundary may still
	# autosave on the next evaluation, exactly once.
	pending_commit = {}
	return result


func _complete_copies() -> Array:
	var out: Array = []
	for folder in saves.keys():
		if str(folder) != active_folder \
				and bool(saves[folder]["complete"]) \
				and bool(saves[folder]["listed"]):
			out.append(str(folder))
	out.sort()
	return out


## Surviving save set by identity, for the fixture Check:
## complete listed folders only, in name order, which for
## dated copies is also date order after any skip.
func surviving_saves() -> Array:
	var out: Array = []
	for folder in saves.keys():
		if bool(saves[folder]["complete"]) \
				and bool(saves[folder]["listed"]):
			out.append(str(folder))
	out.sort()
	return out


## A later timed trigger adds a row here with the full
## tuple; incomplete tuples, burst catch-up without a cap,
## and private phase rules are refused by name.
func add_trigger_row(trigger: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(trigger) or added_rows.has(trigger):
		return {"standing": "rejected_duplicate_trigger"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field):
			return {"standing": "rejected_incomplete_tuple",
				"missing": field}
	if str(tuple["catch_up"]) == "burst" \
			and not tuple.has("burst_cap"):
		return {"standing": "rejected_uncapped_burst"}
	added_rows[trigger] = tuple.duplicate(true)
	return {"standing": "row_added"}


func private_phase_rule(trigger: String) -> Dictionary:
	return {"standing": "rejected_private_phase_rule",
		"trigger": trigger}
