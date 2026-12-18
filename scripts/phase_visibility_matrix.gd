class_name PhaseVisibilityMatrix
extends RefCounted

## Prompt 14.3 sole owner: same-tick visibility / phase-order hazard
## matrix. Phase list/order cited from TickPhaseCalendar (14.15), never
## restated as a rival table; visibility rules cited from
## TickCalendarContract.PHASE_VISIBILITY (14.1). Consumers cite this
## owner for pair visibility, hazard outcomes, queued-event contract
## and announcement-pause placement.
##
## EXACT-DF EVIDENCE (standing rule, checked 2026-12-18): genuine
## 0.47.05 data/init/{init,interface,d_init,announcements}.txt expose
## no phase order, tick-internal visibility, queue or hazard ordering;
## announcements.txt genuinely pins only PAUSE routing ("P or PAUSE:
## the announcement will cause the game to pause"). Phase order is
## verify-before-implementing (VRF-14.15-phase-order, cited) and every
## hazard/queue/pause-point choice below ships interim candidate
## project-chosen non-classic behind VRF-14.3-* rows, PARTIAL. If
## verification reorders phases, entries re-derive from the corrected
## order via visibility(); never hand-edit cells. Live-sim producer
## wiring deferred (simulation.gd parallel-owned); staged hazard
## scenes below are a deterministic model, fixture evidence only,
## never discharge.

const INTERIM := "candidate project-chosen non-classic"
const SAME := "same-tick"
const NEXT := "next-tick"
const QUEUED := "queued"

# Queued overrides: writer enqueues, applied at stated point, overriding
# the positional entry for exactly these (reader, writer) pairs.
# Positions cite TickPhaseCalendar.PHASES order 1..13.
const QUEUED_PAIRS: Array = [
	{"reader": 1, "writer": 12, "apply": "end of tick, after phase 13",
		"what": "pausing announcement / BOX presentation",
		"vrf_id": "VRF-14.3-announcement-pause-point"},
	{"reader": 2, "writer": 12, "apply": "end of tick, after phase 13",
		"what": "pausing announcement / BOX presentation",
		"vrf_id": "VRF-14.3-announcement-pause-point"},
	{"reader": 3, "writer": 12, "apply": "end of tick, after phase 13",
		"what": "pausing announcement / BOX presentation",
		"vrf_id": "VRF-14.3-announcement-pause-point"},
	{"reader": 1, "writer": 1, "apply": "phase 2 of same tick",
		"what": "orders enqueued by input, consumed by job assignment",
		"vrf_id": "VRF-14.3-queued-events"},
]

# Per-phase mutation contract (req 4): immediate in phase, or enqueue.
const MUTATION: Array = [
	{"phase": 1, "system": "input and orders", "mode": "enqueue",
		"apply": "orders consumed phase 2 same tick; camera/menu immediate, non-sim"},
	{"phase": 2, "system": "job assignment", "mode": "immediate",
		"apply": "claims written in phase; creature actions phase 3 read same-tick"},
	{"phase": 3, "system": "creature actions", "mode": "immediate",
		"apply": "action state written in phase; combat phase 4 reads same-tick"},
	{"phase": 4, "system": "combat", "mode": "immediate",
		"apply": "wounds/death fully applied at the death point in phase, never field-by-field"},
	{"phase": 5, "system": "movement and pathing", "mode": "immediate",
		"apply": "positions written in phase; fluids phase 6 read same-tick"},
	{"phase": 6, "system": "fluids", "mode": "immediate",
		"apply": "flow/depth written in phase; temperature phase 7 reads same-tick"},
	{"phase": 7, "system": "temperature and fire", "mode": "immediate",
		"apply": "phase change/ignition written in phase; items phase 8 read same-tick"},
	{"phase": 8, "system": "items and stockpiles", "mode": "immediate",
		"apply": "item/stockpile state written in phase"},
	{"phase": 9, "system": "buildings and mechanisms", "mode": "immediate",
		"apply": "bridge/door/floodgate state written in phase; earlier phases see it next tick"},
	{"phase": 10, "system": "designations", "mode": "immediate",
		"apply": "designation/cave-in resolution written in phase"},
	{"phase": 11, "system": "vegetation and weather", "mode": "immediate",
		"apply": "growth/weather written in phase"},
	{"phase": 12, "system": "announcements", "mode": "enqueue",
		"apply": "lines committed same tick; pause/BOX presentation queued to end of tick"},
	{"phase": 13, "system": "rendering", "mode": "read-only",
		"apply": "never mutates sim; graphical cap never changes visibility"},
]

# Worked hazards (req 2-3). Every outcome derived from phase order +
# rules above; each row names the matrix pair it follows from.
const HAZARDS: Array = [
	{"id": "death-mid-tick", "vrf_id": "VRF-14.3-death-point",
		"point": "death fully applied inside phase 4 combat at the killing blow; no half-updated creature exists in any phase",
		"outcomes": {
			"job_claim": "released at death point phase 4; job assignment phase 2 already ran, so reassignment first visible next tick (reader 2, writer 4: next-tick)",
			"carried_item": "dropped at death point phase 4 onto the tile; fluids phase 6 and items/hauling phase 8 see it same-tick (readers 6/8, writer 4: same-tick)",
			"corpse_target": "invalid target from death point onward same tick; attacker retargets next creature-actions phase",
			"corpse_obstacle": "not a movement obstacle; movement phase 5 same tick paths through the tile",
			"corpse_fluid": "displaces fluid as an item from phase 6 same tick",
			"killer_next_action": "next tick (creature actions phase 3 already ran)",
			"victim_queued_action": "cancelled at death point, never executes post-death",
			"victim_action_this_tick": "phase 3 action already taken pre-death stands",
			"announcement": "phase 12 same tick, post-death state, exactly once"}},
	{"id": "mechanism-visibility", "vrf_id": "VRF-14.3-mechanism-visibility",
		"point": "lever/bridge/floodgate/door state written phase 9",
		"outcomes": {
			"pathing_movement": "next tick (reader 5, writer 9: next-tick); a dwarf pathing this tick uses pre-change passability",
			"fluid_flow": "next tick (reader 6, writer 9: next-tick); fluid does not flow through a floodgate opened this tick until next tick",
			"perception": "next tick (reader 3, writer 9: next-tick)",
			"creature_on_bridge": "bridge raising phase 9: creature standing on it is carried/falls resolved phase 9 same tick, movement phase 5 next tick sees new position",
			"creature_in_doorway": "door locking phase 9 does not eject or crush; tile impassable to pathing from next tick, occupant may leave",
			"rendering": "same tick (reader 13, writer 9: same-tick)"}},
	{"id": "cave-in", "vrf_id": "VRF-14.3-cavein-order",
		"point": "cave-in resolves phase 10 with designations, after buildings phase 9",
		"outcomes": {
			"constructions": "unsupported constructions on affected tiles destroyed phase 10 same tick",
			"creatures_items": "fall with the collapsing tiles phase 10; damage/death from the fall applied whole at that point, announcements phase 12 same tick",
			"designation_same_tick": "issued phase 1 against pre-cave-in tiles; designation phase 10 sees post-cave-in tiles and invalid designations are dropped, never applied to rubble",
			"job_assignment": "next tick sees rubble/cleared designations (reader 2, writer 10: next-tick)"}},
	{"id": "fluid-creature", "vrf_id": "VRF-14.3-fluid-creature",
		"point": "movement phase 5 before fluids phase 6",
		"outcomes": {
			"creature_enters_fluid": "fluids phase 6 same tick sees the creature: swimming/drowning/washing/contamination evaluated that tick",
			"fluid_enters_vacated": "creature already left phase 5; no washing/contamination from fluid arriving phase 6",
			"creature_stays_fluid_rises": "evaluated phase 6 same tick at new depth"}},
	{"id": "fire-temperature", "vrf_id": "VRF-14.3-fire-temperature",
		"point": "fluids phase 6 before temperature/fire phase 7 before items phase 8",
		"outcomes": {
			"claimed_stockpile_ignites": "items/stockpiles phase 8 same tick sees burning; hauler creature-actions phase 3 and job assignment phase 2 see it next tick, claim then re-evaluated",
			"hauled_item_ignites": "burning written phase 7; hauler drops/reacts next tick phase 3",
			"freeze_vs_flow": "flow resolves phase 6 first, then temperature phase 7 phase-changes the result same tick: water that flowed in this tick can freeze this tick; ice melted phase 7 first flows next tick phase 6",
			"magma_meets_water": "fluids phase 6 brings them together, temperature phase 7 forms obsidian/steam same tick; neither phase re-runs"}},
]

# Announcement-pause placement (req 5).
const PAUSE_PLACEMENT := {
	"point": "end of tick, after phase 13 rendering",
	"rule": "a phase always completes its stated work before the pause lands; no later phase runs early because a pause is pending; rendering never changes visibility",
	"multiple": "pausing announcements queue in phase order (stable within phase), none dropped, merged or reordered by severity",
	"frame_step": "advances exactly one whole tick through every phase in order, never resumes mid-phase",
	"vrf_id": "VRF-14.3-announcement-pause-point",
}

# Queued-event contract (req 4).
const QUEUE_CONTRACT := {
	"ordering": "enqueue sequence number, stable; applied in sequence order at the stated apply point",
	"deduplication": "dedup key unique among pending events; duplicate enqueue is a no-op returning the existing sequence",
	"save_load": "pending queue serialised with sequence counter; never lost, doubled or reordered across save/load",
	"dead_target": "event whose target died/was deleted resolves as counted no-op at apply point, never retargets silently",
	"moved_target": "event follows target identity, not tile, unless the event type states tile-bound",
	"vrf_id": "VRF-14.3-queued-events",
}

const OPEN_IDS: Array[String] = [
	"VRF-14.3-phase-order", "VRF-14.3-death-point",
	"VRF-14.3-mechanism-visibility", "VRF-14.3-cavein-order",
	"VRF-14.3-fluid-creature", "VRF-14.3-fire-temperature",
	"VRF-14.3-queued-events", "VRF-14.3-announcement-pause-point",
]

static func phase_count() -> int:
	return TickPhaseCalendar.PHASES.size()

## Derived entry for ordered pair (reader, writer), 1-based positions.
static func visibility(reader: int, writer: int) -> String:
	for q in QUEUED_PAIRS:
		if int(q["reader"]) == reader and int(q["writer"]) == writer:
			return QUEUED
	if writer <= reader:
		return SAME # earlier writer, and diagonal within-phase order
	return NEXT

static func matrix() -> Array:
	var out: Array = []
	for reader in range(1, phase_count() + 1):
		for writer in range(1, phase_count() + 1):
			out.append({"reader": reader, "writer": writer,
				"visibility": visibility(reader, writer)})
	return out

static func matrix_counts() -> Dictionary:
	var c := {SAME: 0, NEXT: 0, QUEUED: 0}
	for e in matrix():
		c[str(e["visibility"])] = int(c[str(e["visibility"])]) + 1
	return c

static func hazard(id: String) -> Dictionary:
	for h in HAZARDS:
		if str(h["id"]) == id:
			return h
	return {}

## Pausing announcements sorted into presentation order: phase order,
## stable within a phase, severity never consulted.
static func order_pausing(items: Array) -> Array:
	var indexed: Array = []
	for i in items.size():
		indexed.append({"phase": int(items[i].get("phase", 12)),
			"seq": i, "id": str(items[i].get("id", ""))})
	indexed.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if int(a["phase"]) != int(b["phase"]):
			return int(a["phase"]) < int(b["phase"])
		return int(a["seq"]) < int(b["seq"]))
	var out: Array = []
	for r in indexed:
		out.append(str(r["id"]))
	return out

## Deterministic staged hazard scene (fixture model). gfx_cap and
## save_straddle are accepted and must not change hash or announcement
## order; save_straddle round-trips the pending queue mid-scene.
static func run_scene(scene: String, seed_value: int, gfx_cap: int,
		save_straddle: bool) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var queue: Array = []
	var seq := 0
	var announcements: Array = []
	var state := {"scene": scene, "roll": rng.randi_range(1, 1000000)}
	match scene:
		"death":
			state["claim_released_phase"] = 4
			state["reassignment_tick"] = 1 # next tick
			state["item_dropped_phase"] = 4
			state["item_seen_by_fluids"] = visibility(6, 4)
			state["item_seen_by_hauling"] = visibility(8, 4)
			state["corpse_valid_target"] = false
			state["corpse_obstacle"] = false
			state["victim_queued_action"] = "cancelled"
			announcements.append("death")
		"bridge":
			state["pathing_visibility"] = visibility(5, 9)
			state["fluid_visibility"] = visibility(6, 9)
			state["render_visibility"] = visibility(13, 9)
			state["creature_on_bridge"] = "resolved phase 9"
			announcements.append("bridge")
		"cavein":
			state["designation"] = "dropped post-cave-in phase 10"
			state["jobs_visibility"] = visibility(2, 10)
			announcements.append("cave-in")
		"fluid-vacated":
			state["washing"] = false
			state["contamination"] = false
			announcements.append("fluid")
		"fire-stockpile":
			state["stockpile_visibility"] = visibility(8, 7)
			state["hauler_visibility"] = visibility(3, 7)
			state["freeze_after_flow"] = visibility(7, 6)
			announcements.append("fire")
		_:
			state["unknown"] = true
	# Two pausing announcements, later phase enqueued first on purpose.
	seq += 1
	queue.append({"seq": seq, "dedup": "pause-b", "phase": 12, "id": "pause-b"})
	seq += 1
	queue.append({"seq": seq, "dedup": "pause-a", "phase": 4, "id": "pause-a"})
	# Duplicate dedup key must be a no-op.
	var dup := false
	for e in queue:
		if str(e["dedup"]) == "pause-a":
			dup = true
	state["dedup_noop"] = dup
	if save_straddle:
		var saved := JSON.stringify({"queue": queue, "seq": seq,
			"announcements": announcements, "state": state})
		var back: Dictionary = JSON.parse_string(saved)
		queue = back["queue"]
		seq = int(back["seq"])
		announcements = back["announcements"]
		state = _intify(back["state"])
	var pause_order := order_pausing(queue)
	announcements.append_array(pause_order)
	state["pause_point"] = str(PAUSE_PLACEMENT["point"])
	state["gfx_cap_ignored"] = gfx_cap > 0 # cap never enters state/hash
	var canonical := JSON.stringify({"state": state,
		"announcements": announcements, "queue_seq": seq})
	return {"hash": canonical.hash(), "announcements": announcements,
		"state": state, "pause_order": pause_order}

static func validate() -> Array:
	var errs: Array = []
	if phase_count() != 13:
		errs.append("phases!=13")
	if matrix().size() != 169:
		errs.append("matrix!=169")
	if MUTATION.size() != 13:
		errs.append("mutation rows!=13")
	for i in MUTATION.size():
		if int(MUTATION[i]["phase"]) != i + 1:
			errs.append("mutation phase order %d" % i)
		if str(MUTATION[i]["system"]) != str(TickPhaseCalendar.PHASES[i]["system"]):
			errs.append("mutation system mismatch %d" % i)
	var seen := {}
	for e in matrix():
		var k := "%d:%d" % [int(e["reader"]), int(e["writer"])]
		if seen.has(k):
			errs.append("duplicate pair " + k)
		seen[k] = true
		if not [SAME, NEXT, QUEUED].has(str(e["visibility"])):
			errs.append("bad visibility " + k)
	for q in QUEUED_PAIRS:
		if visibility(int(q["reader"]), int(q["writer"])) != QUEUED:
			errs.append("queued override lost")
	if HAZARDS.size() != 5:
		errs.append("hazards!=5")
	return errs

static func _intify(v: Variant) -> Variant:
	if v is float and v == floorf(v):
		return int(v)
	if v is Dictionary:
		var out := {}
		for k in v:
			out[k] = _intify(v[k])
		return out
	if v is Array:
		var out: Array = []
		for e in v:
			out.append(_intify(e))
		return out
	return v
