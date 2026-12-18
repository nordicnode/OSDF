class_name CalendarBoundary
extends RefCounted
## Prompt 14.11 sole owner: calendar boundary tick event ordering and
## exactly-once. One absolute tick clock; date/season/month/day derived
## by integer arithmetic via TickPhaseCalendar (14.15, cited, never a
## rival calendar). Phase order 14.15/14.1, same-tick visibility 14.3,
## pause/step 14 (TimeControls), fixture-forced labelling 14.18/6.14:
## cited, never restated. No per-consumer boundary polling: consumers
## fire only from process_transition() at the named boundary phase.
##
## EXACT-DF EVIDENCE (standing rule, checked 2026-12-18): genuine
## 0.47.05 data/init/d_init.txt: "AUTOSAVE can be set to NONE,
## SEASONAL or YEARLY", "[AUTOSAVE:NONE]", "[AUTOSAVE_PAUSE:NO]";
## data/init/announcements.txt: [SEASON_SPRING:A_D:D_D] etc. (season
## announcements exist, no consumer order exposed); capture
## 45-status.png viewed: "4th Hematite, 1053, Early Summer" (date
## derived surface, 14.15). No genuine file/capture exposes boundary
## consumer order, full-moon window length, skip rulings or
## exactly-once internals: interim project-chosen/non-classic behind
## VRF-14.11-full-moon-window + VRF-14.11-boundary-consumer-order,
## PARTIAL, never claimed classic.
##
## Autosave side (Prompt 20.5 owns ordering announcement->freeze->
## pause and firing dates; cited, not restated): interim captured
## side is tick 0 of the firing date, wholly UNPROCESSED boundary.
## Hence autosave is consumer 1: its snapshot carries the
## autosave-fired record, so reloading it completes the remaining
## consumers exactly once and never re-fires the autosave.

const INTERIM := "interim project-chosen non-classic"
const OPEN_IDS: Array[String] = [
	"VRF-14.11-full-moon-window",
	"VRF-14.11-boundary-consumer-order",
]
const DISCHARGED_IDS: Array[String] = []

# Full-moon transformation window (a-C16 interim, unpinned):
# exactly 3600 fortress ticks = 3 days at 1200 ticks/day (14.15),
# [full_moon_tick - 1800, full_moon_tick + 1800).
const FULL_MOON_WINDOW_TICKS := 3600
const FULL_MOON_HALF_TICKS := 1800

# Coincident-boundary group order (a-C21 interim, project-chosen):
# year, then season, then month, then day consumers. Tick/window
# scheduled consumers sit between month and day groups.
const GROUP_ORDER: Array[String] = ["year", "season", "month", "scheduled", "day"]

# Published total consumer order, as data. Fields:
# [position, consumer, boundary_kind, group, skip_ruling, announce]
# skip_ruling: coalesce_latest (one ruled outcome on resume, never a
# burst), each_boundary (every crossed boundary once, in tick order),
# scheduled_once (instance due inside a skip fires once on resume).
const CONSUMERS: Array = [
	[1, "autosave", "season/year date", "year", "coalesce_latest", true],
	[2, "year_turn", "year", "year", "coalesce_latest", true],
	[3, "season_weather_check", "season (10-tick cadence, 14.15)", "season", "coalesce_latest", true],
	[4, "month_growth", "month", "month", "each_boundary", false],
	[5, "caravan_window", "window", "scheduled", "coalesce_latest", true],
	[6, "migrant_window", "window", "scheduled", "coalesce_latest", true],
	[7, "diplomacy_window", "window", "scheduled", "coalesce_latest", true],
	[8, "mandate_deadlines", "scheduled tick/date", "scheduled", "scheduled_once", true],
	[9, "elections_appointments", "scheduled tick/date", "scheduled", "scheduled_once", true],
	[10, "pregnancy_completion", "scheduled tick", "scheduled", "scheduled_once", true],
	[11, "full_moon_transformation", "lunar window", "scheduled", "scheduled_once", true],
	[12, "ageing_birthdays", "day/date-equality", "day", "each_boundary", false],
	[13, "memory_thought_decay", "day", "day", "each_boundary", false],
	[14, "report_degradation", "day", "day", "each_boundary", false],
	[15, "dead_unit_item_culling", "day", "day", "each_boundary", false],
]
# Automatic calendar consumers (fire on their boundary kind without a
# scheduled instance). Autosave/windows/mandates/elections/pregnancy/
# transformation fire only from scheduled instances: with genuine
# [AUTOSAVE:NONE] default no autosave instance is ever scheduled.
const AUTOMATIC: Dictionary = {
	"year_turn": "year",
	"season_weather_check": "season",
	"month_growth": "month",
	"ageing_birthdays": "day",
	"memory_thought_decay": "day",
	"report_degradation": "day",
	"dead_unit_item_culling": "day",
}
const ANNOUNCE_PAUSE_POINT := "after_boundary_processing_never_mid_consumer"

var last_processed: Dictionary = {} # consumer -> boundary tick (serialised)
var processed_keys: Dictionary = {} # "consumer@tick#instance" -> true
var fire_counts: Dictionary = {} # consumer -> int
var fired_log: Array = [] # {consumer, boundary_tick, position, instance}
var announcement_queue: Array = [] # {consumer, boundary_tick} consumer order
var ruled_outcomes: Array = [] # window instances ruled not-fired, once

static func consumer_row(consumer: String) -> Array:
	for r in CONSUMERS:
		if str(r[1]) == consumer:
			return r
	return []

static func position_of(consumer: String) -> int:
	var r := consumer_row(consumer)
	return int(r[0]) if not r.is_empty() else 9999

static func validate_table() -> Array:
	var errs: Array = []
	var seen := {}
	for i in CONSUMERS.size():
		var r: Array = CONSUMERS[i]
		if int(r[0]) != i + 1:
			errs.append("position gap %d" % i)
		if seen.has(str(r[1])):
			errs.append("duplicate consumer " + str(r[1]))
		seen[str(r[1])] = true
		if not GROUP_ORDER.has(str(r[3])):
			errs.append("bad group " + str(r[1]))
	# Group ranks non-decreasing down the published order.
	var last_rank := -1
	for r in CONSUMERS:
		var rank := GROUP_ORDER.find(str(r[3]))
		if rank < last_rank:
			errs.append("group order violated at " + str(r[1]))
		last_rank = rank
	if FULL_MOON_WINDOW_TICKS != 3600 or FULL_MOON_HALF_TICKS * 2 != FULL_MOON_WINDOW_TICKS:
		errs.append("full moon window arithmetic")
	if TickPhaseCalendar.TICKS_PER_DAY * 3 != FULL_MOON_WINDOW_TICKS:
		errs.append("window != 3 fortress days")
	return errs

## Date is derived from the one absolute tick, never stored.
static func date_for_tick(p_tick: int, start_year: int) -> Dictionary:
	return TickPhaseCalendar.date_dict_for_tick(p_tick, start_year)

## First tick of a calendar date (date-equality boundary tick).
## year_offset counts whole years from the tick-0 year (1 Granite).
static func boundary_tick_for_date(year_offset: int, month_idx: int, day: int) -> int:
	var months: int = year_offset * 12 + clampi(month_idx, 0, 11)
	var days: int = months * TickPhaseCalendar.DAYS_PER_MONTH + clampi(day, 1, 28) - 1
	return days * TickPhaseCalendar.TICKS_PER_DAY

static func full_moon_window(full_moon_tick: int) -> Array:
	return [full_moon_tick - FULL_MOON_HALF_TICKS, full_moon_tick + FULL_MOON_HALF_TICKS]

static func in_full_moon_window(p_tick: int, full_moon_tick: int) -> bool:
	var w := full_moon_window(full_moon_tick)
	return p_tick >= int(w[0]) and p_tick < int(w[1]) # opening incl, closing excl

static func _boundaries_crossed(prev_tick: int, new_tick: int, period: int) -> Array:
	# Boundary ticks B in (prev, new] with B % period == 0, B > 0.
	var out: Array = []
	if new_tick <= prev_tick:
		return out
	var b: int = (prev_tick / period + 1) * period
	if b <= 0:
		b = period
	while b <= new_tick:
		out.append(b)
		b += period
	return out

func _fire(consumer: String, boundary_tick: int, instance: String, fired: Array) -> void:
	var key := "%s@%d#%s" % [consumer, boundary_tick, instance]
	if processed_keys.has(key):
		return # exactly-once: re-entry after save/load/pause/step
	processed_keys[key] = true
	if boundary_tick > int(last_processed.get(consumer, -1)):
		last_processed[consumer] = boundary_tick
	fire_counts[consumer] = int(fire_counts.get(consumer, 0)) + 1
	var rec := {"consumer": consumer, "boundary_tick": boundary_tick,
		"position": position_of(consumer), "instance": instance}
	fired_log.append(rec)
	fired.append(rec)
	var row := consumer_row(consumer)
	if not row.is_empty() and bool(row[5]):
		announcement_queue.append({"consumer": consumer, "boundary_tick": boundary_tick,
			"pause_point": ANNOUNCE_PAUSE_POINT})
	if consumer == "autosave":
		# Wholly-unprocessed snapshot: marker for autosave only, the
		# remaining consumers of this boundary still unprocessed.
		rec["autosave_snapshot"] = serialize()

## Process every boundary in (prev_tick, new_tick] plus scheduled
## instances due in that interval (or overdue at prev_tick on resume).
## scheduled: [{consumer, due_tick, instance, full_moon_tick?}]
## Returns fired records in evaluation order: boundary ticks ascending,
## published consumer order within a tick. Idempotent: calling again
## with the same or an overlapping interval fires nothing twice.
func process_transition(prev_tick: int, new_tick: int, scheduled: Array = []) -> Array:
	var fired: Array = []
	if new_tick < prev_tick:
		return fired
	var years := _boundaries_crossed(prev_tick, new_tick, TickPhaseCalendar.TICKS_PER_YEAR)
	var seasons := _boundaries_crossed(prev_tick, new_tick, TickPhaseCalendar.TICKS_PER_SEASON)
	var months := _boundaries_crossed(prev_tick, new_tick, TickPhaseCalendar.TICKS_PER_MONTH)
	var days := _boundaries_crossed(prev_tick, new_tick, TickPhaseCalendar.TICKS_PER_DAY)
	# Work items: [tick, position, consumer, instance]
	var work: Array = []
	for consumer in AUTOMATIC.keys():
		var kind := str(AUTOMATIC[consumer])
		var crossed: Array = years if kind == "year" else seasons if kind == "season" \
			else months if kind == "month" else days
		var ruling := str(consumer_row(consumer)[4])
		if ruling == "coalesce_latest" and not crossed.is_empty():
			crossed = [crossed[crossed.size() - 1]]
		for b in crossed:
			work.append([int(b), position_of(consumer), consumer, "calendar"])
	# Scheduled instances due at or before new_tick and not yet fired.
	# Window consumers coalesce: only the latest due instance per
	# consumer fires on resume; earlier ones get a ruled outcome once.
	var by_consumer: Dictionary = {}
	for s in scheduled:
		var consumer := str(s.get("consumer", ""))
		if consumer_row(consumer).is_empty():
			continue
		if int(s.get("due_tick", -1)) > new_tick:
			continue
		if not by_consumer.has(consumer):
			by_consumer[consumer] = []
		by_consumer[consumer].append(s)
	for consumer in by_consumer.keys():
		var insts: Array = by_consumer[consumer]
		insts.sort_custom(func(a, b): return int(a["due_tick"]) < int(b["due_tick"]))
		var ruling := str(consumer_row(consumer)[4])
		for i in insts.size():
			var s: Dictionary = insts[i]
			var due := int(s["due_tick"])
			var instance := str(s.get("instance", "scheduled"))
			if ruling == "coalesce_latest" and i < insts.size() - 1:
				_rule_outcome(consumer, due, instance, "coalesced_into_latest_on_resume")
				continue
			if consumer == "full_moon_transformation" and s.has("full_moon_tick"):
				if not in_full_moon_window(due, int(s["full_moon_tick"])):
					_rule_outcome(consumer, due, instance, "outside_full_moon_window")
					continue
			# Fires at its due tick; if that tick is already past
			# (skip/resume) it fires once now, keyed to the due tick.
			work.append([due, position_of(consumer), consumer, instance])
	work.sort_custom(func(a, b):
		if int(a[0]) != int(b[0]):
			return int(a[0]) < int(b[0])
		return int(a[1]) < int(b[1]))
	for w in work:
		_fire(str(w[2]), int(w[0]), str(w[3]), fired)
	return fired

func _rule_outcome(consumer: String, due_tick: int, instance: String, outcome: String) -> void:
	var key := "%s@%d#%s" % [consumer, due_tick, instance]
	if processed_keys.has(key):
		return
	processed_keys[key] = true
	ruled_outcomes.append({"consumer": consumer, "due_tick": due_tick,
		"instance": instance, "outcome": outcome})

## Diagnostics (req 5): consumers fired at a tick, in order, plus each
## consumer's last-processed boundary and fire count.
func diagnostics(p_tick: int) -> Dictionary:
	var at_tick: Array = []
	for rec in fired_log:
		if int(rec["boundary_tick"]) == p_tick:
			at_tick.append(str(rec["consumer"]))
	return {"tick": p_tick, "fired_in_order": at_tick,
		"last_processed": last_processed.duplicate(),
		"fire_counts": fire_counts.duplicate(),
		"announcement_queue": announcement_queue.duplicate(true),
		"pause_point": ANNOUNCE_PAUSE_POINT}

func dismiss_announcement() -> Dictionary:
	if announcement_queue.is_empty():
		return {}
	return announcement_queue.pop_front()

func serialize() -> Dictionary:
	return {"last_processed": last_processed.duplicate(),
		"processed_keys": processed_keys.keys(),
		"fire_counts": fire_counts.duplicate(),
		"fired_log": fired_log.duplicate(true),
		"announcement_queue": announcement_queue.duplicate(true),
		"ruled_outcomes": ruled_outcomes.duplicate(true)}

static func deserialize(data: Dictionary):
	var o = load("res://scripts/calendar_boundary.gd").new()
	if data.get("last_processed") is Dictionary:
		o.last_processed = (data["last_processed"] as Dictionary).duplicate()
	if data.get("processed_keys") is Array:
		for k in data["processed_keys"]:
			o.processed_keys[str(k)] = true
	if data.get("fire_counts") is Dictionary:
		o.fire_counts = (data["fire_counts"] as Dictionary).duplicate()
	if data.get("fired_log") is Array:
		o.fired_log = (data["fired_log"] as Array).duplicate(true)
	if data.get("announcement_queue") is Array:
		o.announcement_queue = (data["announcement_queue"] as Array).duplicate(true)
	if data.get("ruled_outcomes") is Array:
		o.ruled_outcomes = (data["ruled_outcomes"] as Array).duplicate(true)
	return o

## Fixture-forced New Year scene (Prompt 6.14 label via 14.18
## SchedulerChecks.NEW_YEAR_SCENE; never reachable play): 28 Obsidian
## last tick -> 1 Granite, mandate + pregnancy + full-moon window +
## election + autosave all due at the year boundary tick.
static func new_year_fixture() -> Dictionary:
	var b := TickPhaseCalendar.TICKS_PER_YEAR # 1 Granite, year_offset 1
	return {"fixture_forced": true,
		"label": SchedulerChecks.FIXTURE_FORCED_LABEL,
		"prev_tick": b - 1, "boundary_tick": b,
		"prev_date": date_for_tick(b - 1, 251),
		"boundary_date": date_for_tick(b, 251),
		"scheduled": [
			{"consumer": "autosave", "due_tick": b, "instance": "new_year_autosave"},
			{"consumer": "mandate_deadlines", "due_tick": b, "instance": "mandate_new_year"},
			{"consumer": "elections_appointments", "due_tick": b, "instance": "election_new_year"},
			{"consumer": "pregnancy_completion", "due_tick": b, "instance": "pregnancy_new_year"},
			{"consumer": "full_moon_transformation", "due_tick": b,
				"instance": "werebeast_new_year", "full_moon_tick": b},
		]}
