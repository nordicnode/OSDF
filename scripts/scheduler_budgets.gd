class_name SchedulerBudgets
extends RefCounted

## Prompt 14.17 sole owner: scheduler base priorities, work-unit costs,
## reconciled aging caps, budget-or-exempt census. Prompt 14.6 owns the
## deferral contract, class list, budgets, aging rates, latencies and
## backlog caps (cited here, never restated as a rival table); consumers
## Prompts 14.2 and 14.13 cite these rows.
##
## EXACT-DF CHECK (standing rule, 2026-12-18): no genuine 0.47.05
## capture or install file exposes scheduler priorities, work budgets or
## aging caps; deferral itself is a deliberate project deviation from
## classic 0.47.05 (Prompt 14.6), labelled as such wherever claimed.
## Every number below is therefore interim, candidate, project-chosen,
## non-classic, behind VRF-14.17-* verify-decision rows. Nothing here is
## labelled classic; while any row is open this prompt and its consumers
## report PARTIAL naming the open IDs, never pass.
##
## Live aging formula (Round-18 correction a-C5, the rule, not merely a
## worked example): effective priority = base + floor(waited_ticks /
## period), waited_ticks counted in whole ticks from enqueue tick, a
## partial period contributes 0, no rounding, no wall-clock term.
## Project scheduler rule, labelled as such; no VERIFY row for the
## formula itself. Prompt 14.6 deferral cites this formula.

const INTERIM := "candidate project-chosen non-classic"
const DEVIATION_LABEL := "deliberate deviation from classic 0.47.05 (Prompt 14.6)"
const OPEN_IDS: Array[String] = [
	"VRF-14.17-base-priorities",
	"VRF-14.17-work-unit-costs",
	"VRF-14.17-aging-caps",
	"VRF-14.17-budget-census",
]

# Six classes, names/order cited from Prompt 14.6. Columns: base
# (14.17 req1), budget work units/tick + aging period + latency +
# backlog cap (14.6 printed table, cited), reachable aged units =
# floor(latency/period), cap = base + reachable (14.17 req3, replacing
# 14.6's unreachable 100-1000 caps in effect; old caps struck, never
# surviving beside these), work-unit cost (14.17 req2).
# Bases are fixed constants: not scaled by population, fortress age,
# frame rate or machine speed; identical across save/load. Equal
# effective priority tie-breaking stays Prompt 14.6's rule: enqueue
# tick ascending, then stable entity/job ID ascending.
const CLASSES: Array = [
	{"class": "flee/combat work", "base": 90, "budget": 2000,
		"aging_period": 1, "latency": 10, "backlog_cap": 5000,
		"reachable": 10, "cap": 100,
		"cost": "1 unit per creature action resolved"},
	{"class": "fluids/temperature", "base": 80, "budget": 10000,
		"aging_period": 1, "latency": 10, "backlog_cap": 100000,
		"reachable": 10, "cap": 90,
		"cost": "1 unit per tile whose fluid level is recomputed; 1 unit per tile temperature recomputed"},
	{"class": "pathing", "base": 60, "budget": 5000,
		"aging_period": 5, "latency": 100, "backlog_cap": 20000,
		"reachable": 20, "cap": 80,
		"cost": "1 unit per node expanded, plus 1 unit per tile of returned path"},
	{"class": "job assignment", "base": 50, "budget": 2000,
		"aging_period": 10, "latency": 200, "backlog_cap": 10000,
		"reachable": 20, "cap": 70,
		"cost": "1 unit per job examined, plus 1 unit per candidate worker examined"},
	{"class": "routine hauling/construction/cleaning", "base": 20,
		"budget": 3000, "aging_period": 10, "latency": 1200,
		"backlog_cap": 50000, "reachable": 120, "cap": 140,
		"cost": "1 unit per task step executed"},
	{"class": "stockpile/location work", "base": 10, "budget": 1000,
		"aging_period": 20, "latency": 500, "backlog_cap": 10000,
		"reachable": 25, "cap": 35,
		"cost": "1 unit per item or location examined"},
]

# Budget-or-exempt census (req4): one row per system cited from
# Prompt 14.4's cadence table and Prompt 14.15's CADENCE table
# (TickPhaseCalendar.CADENCE, 27 systems), plus the systems 14.4/14.17
# name outside that table: announcements and autosave at tick start,
# pure presentation, and pathing consumers. Census arithmetic printed:
# budgeted 27 + exempt 4 = census total 31. Exempt reason verbatim:
# "no simulation work deferred". Cadence systems on 10/50/100/1000-tick
# classes are budgeted in the tick they fire, never averaged across
# their period. A new cadence system adds its census row by successor
# prompt before it ships. Interim, candidate, project-chosen,
# non-classic (VRF-14.17-budget-census).
const EXEMPT_REASON := "no simulation work deferred"
const CENSUS: Array = [
	{"system": "creature immediate actions", "class": "flee/combat work"},
	{"system": "projectiles", "class": "flee/combat work"},
	{"system": "fluids", "class": "fluids/temperature"},
	{"system": "temperature", "class": "fluids/temperature"},
	{"system": "powered buildings", "class": "routine hauling/construction/cleaning"},
	{"system": "vermin", "class": "flee/combat work"},
	{"system": "fire", "class": "fluids/temperature"},
	{"system": "activities", "class": "routine hauling/construction/cleaning"},
	{"system": "vegetation", "class": "stockpile/location work"},
	{"system": "buildings", "class": "routine hauling/construction/cleaning"},
	{"system": "minecarts", "class": "routine hauling/construction/cleaning"},
	{"system": "hauling", "class": "routine hauling/construction/cleaning"},
	{"system": "camera-follow", "class": "exempt"},
	{"system": "season check", "class": "stockpile/location work"},
	{"system": "weather", "class": "fluids/temperature"},
	{"system": "plot checks", "class": "job assignment"},
	{"system": "locations", "class": "stockpile/location work"},
	{"system": "stockpiles", "class": "stockpile/location work"},
	{"system": "storage", "class": "stockpile/location work"},
	{"system": "item deletion", "class": "stockpile/location work"},
	{"system": "building use", "class": "stockpile/location work"},
	{"system": "job assignment", "class": "job assignment"},
	{"system": "army movement", "class": "flee/combat work"},
	{"system": "mood checks", "class": "job assignment"},
	{"system": "applications", "class": "job assignment"},
	{"system": "rotting", "class": "fluids/temperature"},
	{"system": "unit deletion", "class": "stockpile/location work"},
	{"system": "announcements", "class": "exempt"},
	{"system": "autosave", "class": "exempt"},
	{"system": "pure presentation", "class": "exempt"},
	{"system": "pathing consumers", "class": "pathing"},
]
const CENSUS_BUDGETED := 27
const CENSUS_EXEMPT := 4
const CENSUS_TOTAL := 31 # budgeted 27 + exempt 4 = 31

static func class_row(class_name_: String) -> Dictionary:
	for r in CLASSES:
		if str(r["class"]) == class_name_:
			return r
	return {}

## Aged units: floor(waited_ticks / period). Partial period = 0.
static func aged_units(class_name_: String, waited_ticks: int) -> int:
	var r: Dictionary = class_row(class_name_)
	if r.is_empty() or waited_ticks <= 0:
		return 0
	return waited_ticks / int(r["aging_period"])

## Effective priority = base + aged units, capped; excess discarded,
## never banked (Prompt 14.6).
static func effective_priority(class_name_: String, waited_ticks: int) -> int:
	var r: Dictionary = class_row(class_name_)
	if r.is_empty():
		return 0
	return mini(int(r["base"]) + aged_units(class_name_, waited_ticks),
		int(r["cap"]))

## Work-unit costs (req2): integer units, floor rounding, charged once
## per item of work actually performed, never per wall-clock unit.
## Work not performed because the budget ran out charges 0 and stays
## queued; partial items charge only units actually consumed.
static func pathing_cost(nodes_expanded: int, path_tiles: int) -> int:
	return maxi(0, nodes_expanded) + maxi(0, path_tiles)

static func fluid_cost(tiles_recomputed: int) -> int:
	return maxi(0, tiles_recomputed)

static func temperature_cost(tiles_recomputed: int) -> int:
	return maxi(0, tiles_recomputed)

static func job_scan_cost(jobs_examined: int, candidates_examined: int) -> int:
	return maxi(0, jobs_examined) + maxi(0, candidates_examined)

static func routine_cost(task_steps: int) -> int:
	return maxi(0, task_steps)

static func stockpile_cost(items_examined: int) -> int:
	return maxi(0, items_examined)

static func flee_combat_cost(actions_resolved: int) -> int:
	return maxi(0, actions_resolved)

## Charge against a class budget for one tick. Returns units admitted;
## the remainder is not performed, charges 0, stays queued (14.6).
static func admit(class_name_: String, cost: int, already_spent: int) -> int:
	var r: Dictionary = class_row(class_name_)
	if r.is_empty() or cost <= 0:
		return 0
	var remaining: int = int(r["budget"]) - maxi(0, already_spent)
	return clampi(cost, 0, maxi(0, remaining))

## Deferral order: effective priority descending, then Prompt 14.6
## tie-break enqueue tick ascending, then stable ID ascending.
## Items: {class, enqueue_tick, id}. Identical at any FPS cap: no
## frame-rate or wall-clock term exists in the ordering.
static func order_items(items: Array, now_tick: int) -> Array:
	var out: Array = items.duplicate()
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var pa: int = effective_priority(str(a["class"]),
			now_tick - int(a["enqueue_tick"]))
		var pb: int = effective_priority(str(b["class"]),
			now_tick - int(b["enqueue_tick"]))
		if pa != pb:
			return pa > pb
		if int(a["enqueue_tick"]) != int(b["enqueue_tick"]):
			return int(a["enqueue_tick"]) < int(b["enqueue_tick"])
		return int(a["id"]) < int(b["id"]))
	return out

static func census_row(system: String) -> Dictionary:
	for r in CENSUS:
		if str(r["system"]) == system:
			var row: Dictionary = r.duplicate()
			if str(row["class"]) == "exempt":
				row["budget"] = EXEMPT_REASON
				row["cost"] = EXEMPT_REASON
			else:
				var c: Dictionary = class_row(str(row["class"]))
				row["budget"] = int(c["budget"])
				row["cost"] = str(c["cost"])
			return row
	return {}

static func validate() -> Array:
	var errs: Array = []
	if CLASSES.size() != 6:
		errs.append("classes!=6")
	var bases: Array = []
	for r in CLASSES:
		bases.append(int(r["base"]))
		var reachable: int = int(r["latency"]) / int(r["aging_period"])
		if reachable != int(r["reachable"]):
			errs.append("reachable " + str(r["class"]))
		if int(r["cap"]) != int(r["base"]) + reachable:
			errs.append("cap!=base+reachable " + str(r["class"]))
		# Reachable exactly at latency bound, never before needed.
		if effective_priority(str(r["class"]), int(r["latency"])) != int(r["cap"]):
			errs.append("cap not reached at latency " + str(r["class"]))
		if effective_priority(str(r["class"]), int(r["latency"]) - 1) >= int(r["cap"]):
			errs.append("cap reached before latency " + str(r["class"]))
		if int(r["budget"]) < 1000 or int(r["budget"]) > 10000:
			errs.append("budget outside 1000-10000 " + str(r["class"]))
	if bases != [90, 80, 60, 50, 20, 10]:
		errs.append("bases %s" % str(bases))
	# Worked example: hauling base 20, 1000 ticks -> +100 -> 120 < 140.
	if effective_priority("routine hauling/construction/cleaning", 1000) != 120:
		errs.append("worked example !=120")
	# Census arithmetic and coverage vs TickPhaseCalendar.CADENCE.
	var budgeted := 0
	var exempt := 0
	var seen := {}
	for r in CENSUS:
		var sys_name: String = str(r["system"])
		if seen.has(sys_name):
			errs.append("census duplicate " + sys_name)
		seen[sys_name] = true
		if str(r["class"]) == "exempt":
			exempt += 1
		elif class_row(str(r["class"])).is_empty():
			errs.append("census unknown class " + sys_name)
		else:
			budgeted += 1
	if budgeted != CENSUS_BUDGETED or exempt != CENSUS_EXEMPT \
			or budgeted + exempt != CENSUS_TOTAL or CENSUS.size() != CENSUS_TOTAL:
		errs.append("census arithmetic %d+%d!=%d" % [budgeted, exempt, CENSUS_TOTAL])
	for r in TickPhaseCalendar.CADENCE:
		if not seen.has(str(r["system"])):
			errs.append("census unrowed cadence system " + str(r["system"]))
	return errs
