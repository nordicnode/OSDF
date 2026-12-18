class_name TickCalendarContract
extends RefCounted

## Prompt 14.1 sole owner: tick calendar contract, adventure conversion,
## phase-visibility rules, determinism hash inventory, deferral schedule
## and overload behaviour. Calendar/phase/cadence tables are owned by
## TickPhaseCalendar (14.15), RNG topology by RngInputIdContract (14.16),
## pause/step/caps by TimeControls (14); this owner cites them, never
## restates rival tables. Order 14 -> 14.15 -> 14.16 -> 14.1.
##
## EXACT-DF EVIDENCE (standing rule, checked 2026-12-18): genuine
## 0.47.05 data/init/init.txt: "[FPS:NO]" (counter top left),
## "[FPS_CAP:100]" ("You may set FPS_CAP to 0 to make it uncapped"),
## "[G_FPS_CAP:50]"; data/init/d_init.txt: "[AUTOSAVE:NONE]",
## "[AUTOSAVE_PAUSE:NO]". No genuine file/capture exposes phase order,
## cadence offsets, autosave-vs-BOX precedence, adventure tick count,
## deferral or overload internals: interim candidate/project-chosen/
## non-classic behind VRF-14.1-verify-* rows, PARTIAL, never classic.

const IMPLEMENTATION_ORDER: Array[String] = ["14", "14.15", "14.16", "14.1"]
const INTERIM := "candidate project-chosen non-classic"

# Calendar constants cited from TickPhaseCalendar (14.15), exact values:
# fortress 1200/day 8400/week 33600/month 100800/season 403200/year,
# adventure 172800/day. Conversion is exact integer: 172800/1200 = 144.
const ADV_TICKS_PER_FORTRESS_TICK := 144
const MAX_OWED_TICKS := 5  # main.gd accumulator clamp step_dt*5, cited

const OPEN_IDS: Array[String] = [
	"VRF-14.1-verify-1", "VRF-14.1-verify-2", "VRF-14.1-verify-3",
	"VRF-14.1-verify-4", "VRF-14.1-verify-5", "VRF-14.1-verify-6",
	"VRF-14.1-verify-7",
]
# verify-1 phase order (req 3, cites VRF-14.15-phase-order)
# verify-2 cadence periods/offsets incl army (req 4, cites VRF-14.15-*)
# verify-3 autosave-vs-BOX precedence (req 3)
# verify-4 adventure 172800 + conversion/date agreement (req 2)
# verify-5 announcement latency + season window (req 3, cites 14.15)
# verify-6 deferral resume schedule (req 5)
# verify-7 overload owed-tick clamp (req 7)
const DISCHARGED_IDS: Array[String] = []

const PHASE_VISIBILITY: Array = [
	{"rule": "same-tick", "text": "a phase reads state written by earlier phases in the same tick"},
	{"rule": "next-tick", "text": "a phase never reads state a later phase will write this tick; first visible next tick"},
	{"rule": "queued", "text": "a system that enqueues work instead of mutating immediately is applied at its stated later point"},
	{"rule": "exception", "text": "any pair not following these rules is an explicit exception row with evidence, never undocumented"},
	{"rule": "closed-set", "text": "exactly thirteen phases (14.15 table); a system fitting none is assigned by recorded decision updating the matrix in the same change"},
]

# Interim precedence, VERIFY verify-3: BOX presentation wins the tick,
# autosave defers exactly one tick boundary and is never dropped;
# with AUTOSAVE:NONE default (pinned d_init) no autosave fires at all.
const AUTOSAVE_BOX_PRECEDENCE := {
	"winner": "BOX modal presentation",
	"autosave": "deferred one tick boundary, never dropped, never doubled",
	"default": "AUTOSAVE:NONE, AUTOSAVE_PAUSE:NO (pinned genuine d_init.txt)",
	"vrf_id": "VRF-14.1-verify-3",
}

# Determinism hash inventory (U6/SP11): perturbing any inventoried field
# changes state_hash; excluded fields are listed and do not.
const HASH_INVENTORY: Array[String] = [
	"tick", "world_seed", "game_mode",
	"rng_world.calls", "rng_creatures.calls", "rng_events.calls", "rng_names.calls",
	"creature id/position/job claim", "announcement count and text order",
	"input_history length", "allocator counters (14.16 table)",
]
const HASH_EXCLUDED: Array[String] = [
	"graphical cap", "sim cap", "camera position", "menu state",
	"blink/flash phase", "wall-clock time", "window focus",
]

static func fortress_to_adventure_tick(fortress_tick: int) -> int:
	return maxi(0, fortress_tick) * ADV_TICKS_PER_FORTRESS_TICK

static func adventure_to_fortress_tick(adventure_tick: int) -> Dictionary:
	var a: int = maxi(0, adventure_tick)
	return {"fortress_tick": a / ADV_TICKS_PER_FORTRESS_TICK,
		"remainder_adventure_ticks": a % ADV_TICKS_PER_FORTRESS_TICK}

## One shared calendar: date for an adventure tick equals date for the
## corresponding fortress tick, exact integer arithmetic, no float drift.
static func date_for_adventure_tick(adventure_tick: int, start_year: int) -> Dictionary:
	var conv := adventure_to_fortress_tick(adventure_tick)
	return TickPhaseCalendar.date_dict_for_tick(int(conv["fortress_tick"]), start_year)

static func mode_switch_values(fortress_tick: int, start_year: int) -> Dictionary:
	# Exact post-switch values named for the Check clause.
	return {
		"fortress_tick": fortress_tick,
		"adventure_tick": fortress_to_adventure_tick(fortress_tick),
		"date": TickPhaseCalendar.date_dict_for_tick(fortress_tick, start_year),
		"date_unchanged_across_modes": true,
	}

## Deferral resumes on a tick schedule only (verify-6 interim): next tick
## strictly after `tick` with tick mod period == offset.
static func next_resume_tick(tick: int, period: int, offset: int) -> int:
	var p: int = maxi(1, period)
	var o: int = posmod(offset, p)
	var t: int = tick + 1
	var r: int = posmod(t, p)
	return t + posmod(o - r, p)

## Overload (req 7, verify-7 interim): owed ticks clamp at MAX_OWED_TICKS,
## excess owed time is dropped and counted, never an ever-growing backlog;
## ticks actually simulated are never silently skipped within the clamp.
static func plan_ticks(delta_sec: float, tps: int, accum_sec: float) -> Dictionary:
	var rate: int = maxi(1, tps)
	var step_dt: float = 1.0 / float(rate)
	var owed: float = accum_sec + maxf(0.0, delta_sec)
	var max_accum: float = step_dt * float(MAX_OWED_TICKS)
	var dropped: int = 0
	if owed > max_accum:
		dropped = int((owed - max_accum) / step_dt)
		owed = max_accum
	var ticks: int = int(owed / step_dt)
	return {"ticks": ticks, "accum_sec": owed - float(ticks) * step_dt,
		"dropped_owed_ticks": dropped}

static func _fnv(text: String, h: int) -> int:
	for i in text.length():
		h = ((h ^ text.unicode_at(i)) * 16777619) & 0xFFFFFFFF
	return h

## Hash over HASH_INVENTORY only; excluded fields never enter.
static func state_hash(sim: Object) -> int:
	var h: int = 2166136261
	h = _fnv("tick=%d;seed=%d;mode=%s;" % [int(sim.get("tick")),
		int(sim.get("world_seed")), str(sim.get("game_mode"))], h)
	for s in ["rng_world", "rng_creatures", "rng_events", "rng_names"]:
		var rng: Object = sim.get(s)
		h = _fnv("%s=%d,%d,%d,%d,%d;" % [s, int(rng.get("s0")), int(rng.get("s1")),
			int(rng.get("s2")), int(rng.get("s3")), int(rng.get("calls"))], h)
	var creatures: Array = sim.get("creatures")
	for c in creatures:
		h = _fnv("c%d@%d,%d,%d#%s;" % [int(c.get("id", 0)), int(c.get("x", 0)),
			int(c.get("y", 0)), int(c.get("z", 0)),
			str(c.get("job_id", c.get("current_job", "")))], h)
	var anns: Array = sim.get("announcements")
	h = _fnv("ann=%d;" % anns.size(), h)
	for a in anns:
		h = _fnv(str(a.get("text", a.get("message", ""))) + ";", h)
	h = _fnv("inputs=%d;" % (sim.get("input_history") as Array).size(), h)
	var counters: Dictionary = RngInputIdContract.counter_snapshot(sim)
	var keys: Array = counters.keys()
	keys.sort()
	for k in keys:
		h = _fnv("%s=%d;" % [str(k), int(counters[k])], h)
	return h

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if TickPhaseCalendar.TICKS_PER_DAY != 1200 or TickPhaseCalendar.TICKS_PER_WEEK != 8400 \
			or TickPhaseCalendar.TICKS_PER_MONTH != 33600 \
			or TickPhaseCalendar.TICKS_PER_SEASON != 100800 \
			or TickPhaseCalendar.TICKS_PER_YEAR != 403200 \
			or TickPhaseCalendar.TICKS_PER_ADVENTURE_DAY != 172800:
		errs.append("calendar constants")
	if TickPhaseCalendar.TICKS_PER_ADVENTURE_DAY != TickPhaseCalendar.TICKS_PER_DAY * ADV_TICKS_PER_FORTRESS_TICK:
		errs.append("adventure conversion not exact integer")
	if TickPhaseCalendar.PHASES.size() != 13:
		errs.append("phase set not closed at 13")
	if PHASE_VISIBILITY.size() != 5 or HASH_INVENTORY.is_empty() or HASH_EXCLUDED.is_empty():
		errs.append("visibility/hash tables")
	if TimeControls.DEFAULT_SIM_FPS_CAP != 100 or TimeControls.DEFAULT_GFX_FPS_CAP != 50:
		errs.append("caps not pinned 100/50")
	return errs
