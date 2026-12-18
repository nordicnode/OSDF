class_name ExemptTiers
extends RefCounted
## Prompt 14.9 sole owner: exempt-tier simulation caged/chained/sealed/off-map.
## Exact-DF check: no genuine 0.47.05 capture/file exposes tier cadences,
## discovery-state per cell, ghost-timer start, or reactivation cost; classic
## behaviour cited: sealed FB arrival unseen, missing->found-dead (12.3),
## announcement order (12.10), ghost contract (12.27/176.6), deferral (14.6),
## aging (14.17), canonical ID order (14.5). All cadence/table cells interim
## candidate/project-chosen/non-classic behind VRF-14.9-*; PARTIAL while open.
## No modern LOD changing outcomes: coarse checking never moves event ticks.
const TIERS := ["full", "restrained", "sealed", "off_map", "dormant", "settled"]
# tier -> [period, offset] interim verbatim; settled period 0 wake on change.
const CADENCE := {
	"full": [1, 0], # VRF-14.9-restrained-cadence applies restrained below
	"restrained": [10, 0], # interim VRF-14.9-restrained-cadence
	"sealed": [50, 0], # interim VRF-14.9-sealed-cadence
	"off_map": [100, 0], # interim VRF-14.9-off-map-cadence
	"dormant": [100, 50], # interim VRF-14.9-dormant-cadence
	"settled": [0, 0], # interim VRF-14.9-settled-fluid-wake no polling
}
const ADVANCES := {
	"full": "all systems",
	"restrained": "hunger thirst pregnancy wounds healing thoughts stress ageing syndrome training-decay death; no path jobs perception-beyond-restraint initiated-combat",
	"sealed": "bodily clocks starvation birth death transformation; no perception either way",
	"off_map": "travel arrival battles deaths at world cadence",
	"dormant": "growth timers GROWDUR cadence, no per-tick tile work",
	"settled": "no flow work until tile/level/neighbour change, then re-enter fluid system",
}
# Discovery table a-C10: tier x [death, birth, transformation]
# values announced_at_event / at_discovery / missing_first interim VERIFY per cell
# VRF-14.9-discovery-state. Ghost timer start death-vs-discovery loss-class
# VRF-14.9-ghost-timer-start, cited 12.27/176.6, interim at death.
const DISCOVERY_EVENTS := ["death", "birth", "transformation"]
const DISCOVERY_TABLE := {
	"caged": ["announced_at_event", "announced_at_event", "announced_at_event"],
	"chained": ["announced_at_event", "announced_at_event", "announced_at_event"],
	"sealed": ["missing_first", "at_discovery", "at_discovery"],
	"off_map": ["at_discovery", "at_discovery", "at_discovery"],
}
const GHOST_TIMER_START := "death" # interim VRF-14.9-ghost-timer-start
const MIASMA_ON_ENTRY := "miasma exposure stated on entry to sealed area with corpse, not discovered by player"
# Activation rows a-P1/SP1: transition -> winner, reason/phase/timers, stored form/commit
const ACTIVATION_ROWS := {
	"save_load": ["saved", "preserved", "preserved", "preserved", "entity dict in save; commit at save"],
	"retire_unretire": ["cited_441_2", "per VRF-60.31-441.2-unretire owner 441.2", "per cited row", "per cited row", "cited, never duplicated here"],
	"fortress_to_adventure": ["recomputed", "new reason recorded", "phase preserved", "timers preserved", "entity dict; commit at mode switch"],
}
const UNRETIRE_CITATION := "VRF-60.31-441.2-unretire owner Prompt 441.2 deadline before Prompt 441.2 is implemented interim shipped printed rows unpinned"
const REACTIVATION_BUDGET := 20 # per tick interim VRF-14.9-reactivation-cost, 14.6 queue
const OPEN_IDS: Array[String] = ["VRF-14.9-restrained-cadence", "VRF-14.9-sealed-cadence", "VRF-14.9-off-map-cadence", "VRF-14.9-dormant-cadence", "VRF-14.9-settled-fluid-wake", "VRF-14.9-discovery-state", "VRF-14.9-ghost-timer-start", "VRF-14.9-reactivation-cost", "VRF-60.31-441.2-unretire"]
var entities: Dictionary = {} # id -> {tier,reason,phase,events:[{tick,kind}],kind}
var check_counters: Dictionary = {}
var fired: Array = [] # {id,tick,kind,discovery}
var reactivation_queue: Array[int] = []
var worst_tick_work := 0
static func discovery(tier: String, event: String) -> String:
	if not DISCOVERY_TABLE.has(tier): return ""
	var i := DISCOVERY_EVENTS.find(event)
	return str(DISCOVERY_TABLE[tier][i]) if i >= 0 else ""
static func cadence_due(tier: String, tick: int) -> bool:
	var c: Array = CADENCE.get(tier, [0, 0])
	return int(c[0]) > 0 and tick % int(c[0]) == int(c[1])
func add_entity(id: int, tier: String, reason: String, kind: String = "creature") -> bool:
	if tier not in TIERS or entities.has(id): return false
	entities[id] = {"tier": tier, "reason": reason, "phase": int(CADENCE[tier][1]), "events": [], "kind": kind, "released": false}
	return true
func schedule(id: int, tick: int, kind: String) -> bool:
	if not entities.has(id): return false
	entities[id]["events"].append({"tick": tick, "kind": kind})
	entities[id]["events"].sort_custom(func(a, b): return int(a["tick"]) < int(b["tick"]) or (int(a["tick"]) == int(b["tick"]) and str(a["kind"]) < str(b["kind"])))
	return true
func diagnostic(id: int) -> String:
	if not entities.has(id): return "unknown"
	var e: Dictionary = entities[id]
	return "%d tier=%s reason=%s phase=%d pending=%d" % [id, e["tier"], e["reason"], int(e["phase"]), e["events"].size()]
## Advance one tick: coarse checks counted only on cadence ticks, but every
## scheduled event fires on its own tick in tick/ID order (nothing lumped).
func advance_tick(tick: int) -> Array:
	var out: Array = []
	for tier in TIERS:
		if cadence_due(tier, tick):
			var n := 0
			for id in entities: if str(entities[id]["tier"]) == tier: n += 1
			check_counters[tier] = int(check_counters.get(tier, 0)) + n
	var ids: Array = entities.keys(); ids.sort()
	for id in ids:
		var evs: Array = entities[id]["events"]
		var keep: Array = []
		for ev in evs:
			if int(ev["tick"]) == tick:
				var tier := str(entities[id]["tier"])
				var dtier := tier
				if tier == "restrained": dtier = "caged"
				if tier == "off_map": dtier = "off_map"
				var rec := {"id": int(id), "tick": tick, "kind": str(ev["kind"]), "discovery": discovery(dtier, str(ev["kind"]))}
				fired.append(rec); out.append(rec)
			elif int(ev["tick"]) > tick: keep.append(ev)
			else: keep.append(ev) # never silently drop overdue; gate asserts none
		entities[id]["events"] = keep
	# Reactivation spread under budget, canonical ID order (14.5/14.6/14.17 aging cited)
	var work := 0
	while not reactivation_queue.is_empty() and work < REACTIVATION_BUDGET:
		var id: int = reactivation_queue.pop_front()
		if entities.has(id):
			entities[id]["tier"] = "full"; entities[id]["reason"] = "released"; entities[id]["released"] = true
		work += 1
	worst_tick_work = maxi(worst_tick_work, work)
	return out
func queue_release(ids: Array) -> void:
	var s: Array[int] = []
	for i in ids: s.append(int(i))
	s.sort() # canonical ID order, deterministic twin
	for i in s: if i not in reactivation_queue: reactivation_queue.append(i)
func wake_settled(id: int, change_tick: int) -> bool:
	# Settled fluids wake only on tile/level/neighbour change, that tick.
	if not entities.has(id) or str(entities[id]["tier"]) != "settled": return false
	entities[id]["tier"] = "full"; entities[id]["reason"] = "neighbour_change@%d" % change_tick
	return true
func serialize() -> Dictionary:
	return {"entities": entities.duplicate(true), "fired": fired.duplicate(true), "check_counters": check_counters.duplicate(true), "reactivation_queue": reactivation_queue.duplicate(), "worst_tick_work": worst_tick_work}
static func deserialize(d: Dictionary):
	var o = load("res://scripts/exempt_tiers.gd").new()
	# JSON-ish keys may be strings; normalise ids to int, saved tier wins.
	for k in d.get("entities", {}): o.entities[int(k)] = d["entities"][k]
	o.fired = d.get("fired", []).duplicate(true)
	o.check_counters = d.get("check_counters", {}).duplicate(true)
	for i in d.get("reactivation_queue", []): o.reactivation_queue.append(int(i))
	o.worst_tick_work = int(d.get("worst_tick_work", 0))
	return o
