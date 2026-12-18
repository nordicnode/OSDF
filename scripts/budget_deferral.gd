class_name BudgetDeferral
extends RefCounted

## Prompt 14.6 sole owner: budget deferral semantics -- starvation,
## aging, partial work, latency/backlog bounds, queue identity across
## save/load. Class list, budgets, aging periods, latencies, backlog
## caps, bases and reconciled effective-priority caps are CITED from
## SchedulerBudgets (Prompt 14.17, which replaced 14.6's unreachable
## 100-1000 caps in effect); no rival table lives here. Aging formula
## cited: effective = base + floor(waited_ticks / period), per item,
## excess discarded never banked; tie-break enqueue tick ascending,
## then stable work ID ascending, identical across save/load.
##
## EXACT-DF CHECK (standing rule): deferral is a deliberate deviation
## from classic 0.47.05, labelled as such wherever claimed; classic
## has no such backlog to serialise (absence VERIFY, wiki lead not
## baked). No genuine 0.47.05 capture/file exposes budgets, aging or
## queue identity. Every value is project-chosen, non-classic, never
## labelled verified-classic, behind VRF-14.6-* rows; PARTIAL while
## open. Budgets are deterministic work units per fortress tick,
## never milliseconds or wall-clock; machine speed/graphical cap
## change presentation only, never which work a tick performs.
## Fixed-point: aged units, effective priority, work units are
## integers scale 1, floor rounding everywhere.

const DEVIATION_LABEL := "deliberate deviation from classic 0.47.05 (Prompt 14.6)"
const INTERIM := "candidate project-chosen non-classic"
const BUDGET_TABLE_VERSION := 1
const OPEN_IDS: Array[String] = [
	"VRF-14.6-deferral-identity",
	"VRF-14.6-outcome-neutrality",
	"VRF-14.6-disaster-bounds",
	"VRF-14.6-deviation-absence",
	"VRF-14.6-deadline-self-1",
	"VRF-14.6-deadline-self-2",
]

## Outcome-neutrality divergence classes (a-C8): tiny vs generous
## budgets may diverge ONLY in these printed classes; any other
## divergence in deaths/announcements fails. Interim, VERIFY.
const DIVERGENCE_CLASSES: Array[String] = [
	"completion tick of deferred routine work (never its outcome)",
	"announcement tick of a deferred completion (never its text/order class)",
	"escalation under latency bound during disaster (bounded, counted)",
]

## Partial work per system: resume where stopped, or restart.
## Restart systems chunk work to at most one tick budget and are
## latency-escalated, so restart cannot livelock. Resume systems
## revalidate before applying: stale target/tile/item/worker cancels
## by stated rule, never applies a stale decision. Partial state is
## never visible as completed work.
const PARTIAL_WORK: Array = [
	{"system": "pathing", "mode": "resume",
		"state": "frontier + expanded-node count in queue entry",
		"revalidate": "destination passable and still wanted"},
	{"system": "hauling", "mode": "resume",
		"state": "progress units + claim in queue entry",
		"revalidate": "item exists, not forbidden, worker alive"},
	{"system": "construction", "mode": "resume",
		"state": "progress units + material claim in queue entry",
		"revalidate": "site unobstructed, material present"},
	{"system": "fluid spread", "mode": "resume",
		"state": "tile cursor in queue entry",
		"revalidate": "tile still fluid-bearing"},
	{"system": "temperature", "mode": "resume",
		"state": "tile cursor in queue entry",
		"revalidate": "tile still temperature-active"},
	{"system": "job assignment", "mode": "restart",
		"state": "none; scan restarts, chunk <= one tick budget",
		"revalidate": "full rescan is the revalidation"},
]

## Disaster subsystems carry maximum deferral bounds budgets may not
## exceed while active (a-C8): the cited class latency. Deferred
## fluid/temperature/hostile-pathing work changes who drowns, burns
## or escapes, specified as such; unbounded deferral is rejected.
const DISASTER_SYSTEMS: Array = [
	{"system": "fluids", "class": "fluids/temperature"},
	{"system": "temperature", "class": "fluids/temperature"},
	{"system": "hostile pathing", "class": "pathing"},
	{"system": "flee/combat", "class": "flee/combat work"},
]

var entries: Array = []  # {work_id,class,system,enqueue_tick,cost,progress,claim}
var claims: Dictionary = {}  # claim -> work_id
var saved_budgets: Dictionary = {}  # class -> budget governing loaded backlog
var honest_slowdown: bool = false
var counters: Dictionary = {"executed": 0, "escalated": 0,
	"cancelled": 0, "dropped": 0, "coalesced": 0}

func _init() -> void:
	for r in SchedulerBudgets.CLASSES:
		saved_budgets[str(r["class"])] = int(r["budget"])

static func partial_mode(system: String) -> String:
	for r in PARTIAL_WORK:
		if str(r["system"]) == system:
			return str(r["mode"])
	return "resume"

static func disaster_bound(system: String) -> int:
	for r in DISASTER_SYSTEMS:
		if str(r["system"]) == system:
			return int(SchedulerBudgets.class_row(str(r["class"]))["latency"])
	return -1

## Printed numeric architecture table, values cited from
## SchedulerBudgets, every value labelled project-chosen non-classic
## with units. Worked examples in validate().
static func dump_table() -> Array:
	var out: Array = []
	for r in SchedulerBudgets.CLASSES:
		out.append("%s; budget %d work units/tick; aging +1 per %d ticks waited floor; max effective priority %d; max deferral latency %d ticks; backlog cap %d items; %s; %s" % [
			str(r["class"]), int(r["budget"]), int(r["aging_period"]),
			int(r["cap"]), int(r["latency"]), int(r["backlog_cap"]),
			INTERIM, DEVIATION_LABEL])
	return out

func enqueue(work_id: int, class_name_: String, enqueue_tick: int,
		cost: int, system: String = "", claim: String = "") -> bool:
	if SchedulerBudgets.class_row(class_name_).is_empty() or cost <= 0:
		return false
	for e in entries:
		if int(e["work_id"]) == work_id:
			return false  # exactly once; never duplicated/coalesced
	entries.append({"work_id": work_id, "class": class_name_,
		"system": system, "enqueue_tick": enqueue_tick,
		"cost": cost, "progress": 0, "claim": claim})
	if claim != "":
		claims[claim] = work_id
	_update_slowdown()
	return true

func _update_slowdown() -> void:
	# Beyond a backlog cap the game slows honestly, drops nothing.
	honest_slowdown = false
	var counts := {}
	for e in entries:
		counts[str(e["class"])] = int(counts.get(str(e["class"]), 0)) + 1
	for r in SchedulerBudgets.CLASSES:
		if int(counts.get(str(r["class"]), 0)) > int(r["backlog_cap"]):
			honest_slowdown = true

func backlog(class_name_: String) -> int:
	var n := 0
	for e in entries:
		if str(e["class"]) == class_name_:
			n += 1
	return n

## Acting order: effective priority desc, enqueue tick asc, stable
## work ID asc. Never hash/iteration order; no clock term.
func ordered(now_tick: int) -> Array:
	var items: Array = []
	for e in entries:
		items.append({"class": str(e["class"]),
			"enqueue_tick": int(e["enqueue_tick"]),
			"id": int(e["work_id"])})
	return SchedulerBudgets.order_items(items, now_tick)

func _find(work_id: int) -> Dictionary:
	for e in entries:
		if int(e["work_id"]) == work_id:
			return e
	return {}

func cancel(work_id: int, _reason: String) -> bool:
	var e := _find(work_id)
	if e.is_empty():
		return false
	if str(e["claim"]) != "" and int(claims.get(str(e["claim"]), -1)) == work_id:
		claims.erase(str(e["claim"]))  # never dangling
	entries.erase(e)
	counters["cancelled"] = int(counters["cancelled"]) + 1
	_update_slowdown()
	return true

## Priority inversion: urgent work needs a claim held by queued
## low-priority work. Rule: holder is preempted -- claim released to
## the urgent entry, holder stays queued with progress/age intact,
## never deadlocks behind a queue it cannot enter.
func resolve_inversion(urgent_id: int, claim: String) -> bool:
	var holder_id: int = int(claims.get(claim, -1))
	var urgent := _find(urgent_id)
	if urgent.is_empty():
		return false
	if holder_id == -1 or holder_id == urgent_id:
		claims[claim] = urgent_id
		urgent["claim"] = claim
		return true
	var holder := _find(holder_id)
	if not holder.is_empty():
		holder["claim"] = ""  # preempted, progress/age preserved
	claims[claim] = urgent_id
	urgent["claim"] = claim
	return true

## One tick of budgeted work. budget_scale is a deterministic test
## knob (tiny vs generous twin), never measured time. Latency-bound
## entries escalate and execute regardless of remaining budget:
## honest slowdown, never a different fortress. stale_ids are
## revalidation failures cancelled by stated rule before applying.
func process_tick(now_tick: int, budget_scale: float = 1.0,
		stale_ids: Array = []) -> Dictionary:
	var executed: Array = []
	var escalated: Array = []
	var spent := {}
	for r in SchedulerBudgets.CLASSES:
		spent[str(r["class"])] = 0
	for item in ordered(now_tick):
		var e := _find(int(item["id"]))
		if e.is_empty():
			continue
		var cls := str(e["class"])
		var row: Dictionary = SchedulerBudgets.class_row(cls)
		var waited: int = now_tick - int(e["enqueue_tick"])
		if stale_ids.has(int(e["work_id"])):
			cancel(int(e["work_id"]), "revalidation: stale")
			continue
		var remaining_cost: int = int(e["cost"]) - int(e["progress"])
		var budget: int = int(floor(float(saved_budgets.get(cls,
			int(row["budget"]))) * budget_scale))
		var remaining_budget: int = budget - int(spent[cls])
		if waited >= int(row["latency"]):
			# Execute/cancel/escalate by latency bound: escalate.
			spent[cls] = int(spent[cls]) + remaining_cost
			if remaining_cost > remaining_budget:
				honest_slowdown = true
			executed.append(int(e["work_id"]))
			escalated.append(int(e["work_id"]))
			counters["escalated"] = int(counters["escalated"]) + 1
			_complete(e)
		elif remaining_cost <= remaining_budget:
			spent[cls] = int(spent[cls]) + remaining_cost
			executed.append(int(e["work_id"]))
			_complete(e)
		elif partial_mode(str(e["system"])) == "resume" \
				and remaining_budget > 0:
			e["progress"] = int(e["progress"]) + remaining_budget
			spent[cls] = budget
		# restart mode: defers whole, progress stays 0; latency
		# escalation above guarantees it cannot livelock.
	_update_slowdown()
	return {"executed": executed, "escalated": escalated,
		"spent": spent, "honest_slowdown": honest_slowdown,
		"queued": entries.size()}

func _complete(e: Dictionary) -> void:
	if str(e["claim"]) != "" \
			and int(claims.get(str(e["claim"]), -1)) == int(e["work_id"]):
		claims.erase(str(e["claim"]))
	entries.erase(e)
	counters["executed"] = int(counters["executed"]) + 1

## Serialisation (20.14 tuple cited): entries stored with work ID +
## enqueue tick + age basis + partial progress; order (enqueue
## tick, ID) preserved; resume exactly once, consumed inputs never
## re-consumed. Loaded backlog governed by SAVED budget values with
## order and aging intact; version mismatch never reorders,
## re-ages or drops. Retire/adventure switch preserves queues.
func serialize(now_tick: int) -> Dictionary:
	var rows: Array = []
	for e in entries:
		var row: Dictionary = e.duplicate()
		row["age"] = now_tick - int(e["enqueue_tick"])
		rows.append(row)
	rows.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if int(a["enqueue_tick"]) != int(b["enqueue_tick"]):
			return int(a["enqueue_tick"]) < int(b["enqueue_tick"])
		return int(a["work_id"]) < int(b["work_id"]))
	return {"version": BUDGET_TABLE_VERSION, "entries": rows,
		"claims": claims.duplicate(),
		"saved_budgets": saved_budgets.duplicate(),
		"counters": counters.duplicate(),
		"deviation": DEVIATION_LABEL}

func deserialize(data: Dictionary, _current_budgets: Dictionary = {}) -> void:
	entries.clear()
	claims.clear()
	# Saved values govern even if current table changed (Reject:
	# silent reordering/re-aging/dropping on load).
	saved_budgets = (data.get("saved_budgets", {}) as Dictionary).duplicate()
	if saved_budgets.is_empty():
		for r in SchedulerBudgets.CLASSES:
			saved_budgets[str(r["class"])] = int(r["budget"])
	for row in data.get("entries", []):
		var e: Dictionary = (row as Dictionary).duplicate()
		e.erase("age")  # age derives from enqueue tick, never reset
		entries.append(e)
	claims = (data.get("claims", {}) as Dictionary).duplicate()
	counters = (data.get("counters", counters) as Dictionary).duplicate()
	_update_slowdown()

static func validate() -> Array:
	var errs: Array = []
	if SchedulerBudgets.CLASSES.size() != 6:
		errs.append("classes!=6")
	# Worked examples from the printed table.
	if SchedulerBudgets.aged_units(
			"routine hauling/construction/cleaning", 1000) != 100:
		errs.append("routine aged 1000 != 100")
	if SchedulerBudgets.effective_priority(
			"routine hauling/construction/cleaning", 1000) != 120:
		errs.append("routine effective != 120")
	if SchedulerBudgets.aged_units("pathing", 47) != 9:
		errs.append("pathing aged 47 != 9")
	for r in SchedulerBudgets.CLASSES:
		if SchedulerBudgets.effective_priority(str(r["class"]), 100000) \
				> int(r["cap"]):
			errs.append("effective exceeds cap " + str(r["class"]))
		if int(r["budget"]) <= 0 or int(r["latency"]) <= 0 \
				or int(r["backlog_cap"]) <= 0:
			errs.append("nonpositive bound " + str(r["class"]))
	if dump_table().size() != 6:
		errs.append("dump rows != 6")
	for line in dump_table():
		if not str(line).contains("project-chosen") \
				or not str(line).contains("work units/tick"):
			errs.append("dump unlabelled: " + str(line))
	if PARTIAL_WORK.size() != 6:
		errs.append("partial-work rows != 6")
	for s in ["fluids", "temperature", "hostile pathing", "flee/combat"]:
		if disaster_bound(s) <= 0:
			errs.append("disaster bound missing " + s)
	if DIVERGENCE_CLASSES.is_empty():
		errs.append("divergence classes unprinted")
	return errs
