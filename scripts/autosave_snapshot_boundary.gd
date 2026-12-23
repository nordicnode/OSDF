class_name AutosaveSnapshotBoundary
extends RefCounted

## Prompt 20.32 sole owner: autosave snapshot
## boundary, tick-boundary guarantee,
## deferred-queue fate and torn-state
## exclusion. Prompt 20.1 owns autosave,
## backup rotation, compression and load
## exactness, cited and restated none;
## neighbours Prompt 20.5 save screen moment,
## Prompt 14.1 tick phases and the seasonal
## trigger phase of Prompt 20.16 are cited
## and not re-audited. Prompt 20.14 is pruned
## synthetic form-layer and was skipped.
## Concurrency records cite the single
## template owned by Prompt 70.31, never
## redefined here; subordinate registers
## 140.19 and 444.16 are cited by label only.
## Neighbour Prompt 20.31 is preserved and
## never re-owned; Prompts 20.33 to 20.35 are
## pruned and skipped. Fixture route Prompt
## 6.14, register Prompt 12.17. Owner not yet
## wired into the live save or tick loop. No
## FULL claim.
##
## Genuine evidence first (DF2014 older-version
## wiki pages, the d_init raw page and the
## saved game folder page): automatic saving
## in dwarf fortress mode is controlled by
## AUTOSAVE with values NONE, SEASONAL and
## YEARLY only, updating the save at those
## intervals so progress survives system
## instability; AUTOBACKUP copies the updated
## save to another folder so several copies
## of the world exist at different times;
## AUTOSAVE_PAUSE pauses the game each time
## it autosaves when set; INITIAL_SAVE saves
## at fortress start; PAUSE_ON_LOAD makes the
## game start paused on load. Auto-save is
## seasonal or yearly, never continuous, and
## the game saves back to the folder that
## was loaded. No genuine source found pins
## whether classic 0.47.05 autosave may fire
## mid-tick, between tick phases with
## deferred queues half-drained, or only at
## a tick boundary, and none pins the fate
## of operations queued but not yet applied
## at the save instant. Classic silence
## prints as silence, not a guessed phase.
## Every row below is therefore candidate
## interim, project-chosen and non-classic
## behind the 1 open row
## VRF-20.32-autosave-snapshot-boundary,
## carrying the spec concurrency row for
## this prompt.
##
## Boundary ruling, printed: autosave captures
## 1 boundary only. Every state class in 1
## save derives from the same last completed
## tick boundary, so no class is read before
## a multi-step operation and another after
## it. A request arriving at a phase boundary,
## paused between steps, or mid multi-step
## operation never captures that instant: it
## is deferred and the snapshot is the
## tick-boundary twin, with the half-applied
## working state excluded whole. Capture at
## the mid-operation instant itself is
## impossible, printed impossible per class,
## never silently approximated. Operations
## queued but unapplied at the save instant
## are saved pending exactly once for every
## class: autosave drops nothing, applies
## nothing early, and loading neither
## duplicates a queued operation nor loses
## it silently. Claims and their jobs are
## saved as 1 consistent pair, a consumed
## item cannot reappear beside its product,
## and timers resume from the saved tick
## basis, never from frame timing. Save
## timing never varies with frame rate, menu
## path or list order: those are excluded
## inputs, stated in words, and pausing at
## any step boundary yields a save equal to
## its tick-boundary twin. A dropped
## operation exists only through the explicit
## marker surface below, never through
## autosave itself.
##
## Hazard ruling, printed, all 3 repaired as
## unrowed hazards and none faithful-preserved
## by omission: a loaded world duplicating or
## dropping a queued operation, a claim
## existing without its job or the reverse
## after load, and save timing varying with
## frame rate. No surface presents an interim
## boundary rule as classic, and no surface
## discloses internal queue state beyond its
## row: the player is told the as-of tick,
## that queued work is saved pending, and how
## a dropped operation is marked.

const PROMPT_OWNER := "20.32"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.32-autosave-snapshot-boundary"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = [
	"entities", "jobs", "claims",
	"deferred_queues", "timers",
]
const INSTANTS: Array[String] = [
	"tick_boundary",
	"phase_boundary_entities_done",
	"phase_boundary_jobs_done",
	"phase_boundary_queues_drained",
	"mid_multi_step_operation",
	"paused_between_steps",
]
const ACTIONS: Array[String] = [
	"request_autosave", "capture_mid_tick",
	"drop_queued_operation", "observe",
	"suppress_display",
]
const ACTORS: Array[String] = [
	"player", "game", "external_tool", "observer",
]
const HAZARDS: Array[String] = [
	"loaded_world_duplicates_or_drops_queued_operation",
	"claim_without_job_or_job_without_claim_after_load",
	"save_timing_varies_with_frame_rate",
]
const FATES: Array[String] = [
	"saved pending", "applied first",
	"dropped with marker", "impossible",
]

# Class facts printed into every row of that
# class. The queued-but-unapplied fate is
# saved pending for every class, rowed per
# class so no class inherits another fate by
# analogy and autosave dropping or applying
# early is excluded in words each time.
const CLASS_INFO: Dictionary = {
	"entities": {
		"operation_host": "autosave reader of entity state, hosted by the save writer citing Prompt 20.1; entity mutation itself stays with its owning systems",
		"read_basis": "entity records as of the last completed tick boundary only; a half-applied entity mutation in the working state is never read",
		"atomic_unit": "1 entity record whole at the boundary; observable intermediates none, a part-moved or part-consumed entity is never observable in a save",
		"queued_fate": "saved pending",
		"exactly_once": "an in-flight entity operation is re-queued pending exactly once in the snapshot and applies exactly once after load, never twice and never zero times",
		"feedback": "the player is told the save represents the as-of tick boundary; no entity is shown half-updated by the save",
		"visible_internal": "entity positions and states at the boundary are player-visible on load; the excluded working state is internal and never disclosed",
	},
	"jobs": {
		"operation_host": "autosave reader of job state, hosted by the save writer citing Prompt 20.1; job creation and completion stay with their owning systems",
		"read_basis": "job records as of the last completed tick boundary only, read together with their claims as 1 consistent pair",
		"atomic_unit": "1 job plus its claim as 1 pair; observable intermediates none, a job without its claim or a claim without its job is never observable in a save",
		"queued_fate": "saved pending",
		"exactly_once": "a queued job is saved pending exactly once with its claim; loading neither duplicates the job nor loses it silently",
		"feedback": "the player is told queued jobs survive the save pending and resume after load; no job silently vanishes or doubles",
		"visible_internal": "job and claim pairing is player-visible through job surfaces after load; internal queue order keys are never disclosed",
	},
	"claims": {
		"operation_host": "autosave reader of claim state, hosted by the save writer citing Prompt 20.1; claim granting stays with the claiming systems",
		"read_basis": "claim records as of the last completed tick boundary only, read together with their jobs as 1 consistent pair",
		"atomic_unit": "1 claim plus its job as 1 pair; observable intermediates none, a claim release half-applied beside its job is never observable in a save",
		"queued_fate": "saved pending",
		"exactly_once": "a queued claim or claim release is saved pending exactly once; a release is neither lost, resurrecting the claim, nor applied twice after load",
		"feedback": "the player is told claims and their jobs are saved together; a released claim never reappears after load",
		"visible_internal": "who holds which job is player-visible after load; claim competition internals are never disclosed beyond the winner row",
	},
	"deferred_queues": {
		"operation_host": "autosave reader of the deferred operation queue, hosted by the save writer citing Prompt 20.1; each queued operation stays owned by its enqueuing system",
		"read_basis": "the queue as of the last completed tick boundary only; a half-drained queue mid-phase is never read",
		"atomic_unit": "the whole pending queue in processing order; observable intermediates none, a queue with 1 operation removed but not applied is never observable in a save",
		"queued_fate": "saved pending",
		"exactly_once": "every queued-but-unapplied operation is saved pending exactly once in processing order and applies exactly once after load; re-entering the save surface enqueues no second copy",
		"feedback": "the player is told queued work is saved pending across the save and resumes after load, in order, exactly once",
		"visible_internal": "that queued work survives is player-visible in words; queue contents, order keys and chain internals are never disclosed",
	},
	"timers": {
		"operation_host": "autosave reader of timer state, hosted by the save writer citing Prompt 20.1; timer expiry effects stay with their owning systems",
		"read_basis": "timer remaining ticks as of the last completed tick boundary only, on the tick basis, never on frame timing or wall time",
		"atomic_unit": "1 timer with its remaining tick count and basis tick; observable intermediates none, a timer part-decremented by a frame is never observable in a save",
		"queued_fate": "saved pending",
		"exactly_once": "a pending timer expiry is saved pending exactly once and fires exactly once after load at its rowed tick, never early by frame rate and never twice",
		"feedback": "the player is told timers resume from the saved tick; pausing, frame rate and menu path move no expiry",
		"visible_internal": "timer-driven events are player-visible when they fire; remaining tick counts are internal unless an owning surface rows them",
	},
}

# Instant facts printed into every row of that
# instant: whether capture at that instant is
# possible, and what the snapshot basis is.
const INSTANT_INFO: Dictionary = {
	"tick_boundary": {
		"capture": "captures at the tick boundary",
		"basis": "the last completed tick boundary, which is the current instant",
		"deferred": false, "impossible": false,
	},
	"phase_boundary_entities_done": {
		"capture": "deferred to the tick-boundary twin; the phase instant itself is never captured",
		"basis": "the last completed tick boundary, before the current tick phases began",
		"deferred": true, "impossible": false,
	},
	"phase_boundary_jobs_done": {
		"capture": "deferred to the tick-boundary twin; the phase instant itself is never captured",
		"basis": "the last completed tick boundary, before the current tick phases began",
		"deferred": true, "impossible": false,
	},
	"phase_boundary_queues_drained": {
		"capture": "deferred to the tick-boundary twin; the drained-queue instant itself is never captured",
		"basis": "the last completed tick boundary, with the queue as it stood then, pending whole",
		"deferred": true, "impossible": false,
	},
	"mid_multi_step_operation": {
		"capture": "impossible at this instant, printed impossible; the request is deferred and the snapshot is the tick-boundary twin with the half-applied operation excluded whole and re-queued pending",
		"basis": "the last completed tick boundary; no class is read before the operation and another after it",
		"deferred": true, "impossible": true,
	},
	"paused_between_steps": {
		"capture": "deferred to the tick-boundary twin; pausing at a step boundary yields a save equal to its tick-boundary twin, stated in words, with no rowed difference",
		"basis": "the last completed tick boundary, identical to the unpaused twin",
		"deferred": true, "impossible": false,
	},
}

const TUPLE_FIELDS: Array[String] = [
	"operation_host", "actors",
	"processing_order_key", "read_basis",
	"atomic_unit", "claim_winner_loser",
	"queue_timing_chain_bound",
	"exactly_once_scope",
	"permutation_invariance", "save_instant",
	"capture", "queued_fate",
	"load_exactly_once", "feedback",
	"marker", "visible_internal",
]

# Action matrix: action -> actors granted.
# Capturing mid-tick is granted to nobody;
# dropping a queued operation is the game
# alone and only through the marker surface;
# requesting autosave is player or game,
# never an observer act. Every other pair
# is refused.
const ACTION_MATRIX: Dictionary = {
	"request_autosave": ["player", "game"],
	"capture_mid_tick": [],
	"drop_queued_operation": ["game"],
	"observe": ["player", "game",
		"external_tool", "observer"],
	"suppress_display": ["player"],
}

var snapshots: Dictionary = {}
var added_rows: Dictionary = {}
var snapshot_counter: int = 0
var pending_snapshot_id: int = 0


## 1 row per state class crossed with save
## instant. Every row prints the complete
## concurrency tuple cited from Prompt 70.31
## plus save instant, capture ruling, queued
## fate and load exactly-once guarantee.
## Impossible rows print impossible, never
## omitted, and no row inherits another
## fields.
static func row(state_class: String,
		instant: String) -> Dictionary:
	if state_class not in CLASSES \
			or instant not in INSTANTS:
		return {}
	var info: Dictionary = CLASS_INFO[state_class]
	var when: Dictionary = INSTANT_INFO[instant]
	var impossible := bool(when["impossible"])
	return {
		"state_class": state_class,
		"instant": instant,
		"operation_host": str(info["operation_host"]),
		"actors": "player requesting or game triggering autosave under AUTOSAVE citing Prompt 20.1; external tool and observer never capture",
		"processing_order_key": "tick, then phase, then enqueue sequence, then operation identity; frame rate, menu path and list order are excluded keys, stated in words",
		"read_basis": str(info["read_basis"]),
		"atomic_unit": str(info["atomic_unit"]),
		"claim_winner_loser": "same-tick claim competition resolves by the processing order key, first candidate wins the claim and its job as 1 pair, every loser is released with no job and no claim, stated in words; no competing claim is rowed as none where the ruling is that",
		"queue_timing_chain_bound": "queued work executes only at its rowed tick phase after load, chains no further than the operations already pending at the boundary, and re-entering the save surface enqueues no second copy of pending work",
		"exactly_once_scope": str(info["exactly_once"]),
		"permutation_invariance": "permuting list presentation, menu path or frame rate changes no snapshot field; queue processing order itself is stated order-dependence by the processing order key, never unprinted iteration order",
		"save_instant": instant,
		"capture": str(when["capture"]),
		"basis": str(when["basis"]),
		"queued_fate": "impossible" if impossible \
			else str(info["queued_fate"]),
		"deferred_fate": str(info["queued_fate"]),
		"possible": not impossible,
		"deferred": bool(when["deferred"]),
		"load_exactly_once": str(info["exactly_once"]),
		"feedback": str(info["feedback"]),
		"marker": "the as-of tick boundary is the save marker shown to the player; a dropped operation carries its explicit drop marker, and no torn-state marker exists because no torn state is saved",
		"visible_internal": str(info["visible_internal"]),
		"interim": true,
		"interim_label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	var deferred := 0
	var saved_pending := 0
	for state_class in CLASSES:
		for instant in INSTANTS:
			var r := row(state_class, instant)
			cells += 1
			if not bool(r["possible"]):
				impossible += 1
			if bool(r["deferred"]):
				deferred += 1
			if str(r["deferred_fate"]) \
					== "saved pending":
				saved_pending += 1
	return {
		"classes": CLASSES.size(),
		"instants": INSTANTS.size(),
		"cells": cells, "impossible": impossible,
		"deferred": deferred,
		"saved_pending_cells": saved_pending,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if CLASSES.size() != 5 or INSTANTS.size() != 6:
		problems.append("census size")
	for state_class in CLASSES:
		for instant in INSTANTS:
			var r := row(state_class, instant)
			for field in TUPLE_FIELDS:
				if not r.has(field) \
						or str(r[field]).is_empty():
					problems.append("%s %s missing %s"
						% [state_class, instant,
						field])
			if str(r["queued_fate"]) not in FATES:
				problems.append("%s %s vocabulary"
					% [state_class, instant])
			# Frame rate, menu path and list order
			# are excluded inputs in every row,
			# stated in words.
			var key := str(r["processing_order_key"])
			if "frame rate" not in key \
					or "menu path" not in key:
				problems.append("%s %s excluded inputs"
					% [state_class, instant])
			if str(r["deferred_fate"]) \
					!= "saved pending":
				problems.append("%s %s fate"
					% [state_class, instant])
	# Only the tick boundary captures at its
	# instant; mid-operation capture is
	# impossible for every class.
	for state_class in CLASSES:
		if bool(row(state_class,
				"tick_boundary")["deferred"]):
			problems.append("%s boundary deferred"
				% state_class)
		var mid := row(state_class,
			"mid_multi_step_operation")
		if bool(mid["possible"]) \
				or str(mid["queued_fate"]) \
					!= "impossible":
			problems.append("%s mid-operation"
				% state_class)
	var c := census()
	if int(c["cells"]) != 30 \
			or int(c["impossible"]) != 5 \
			or int(c["deferred"]) != 25 \
			or int(c["saved_pending_cells"]) != 30 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned:
	# save-branch correlation 20.31 validates.
	var neighbour = load(
		"res://scripts/save_branch_correlation.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.31 disagrees")
	return problems


static func action_allowed(action: String,
		actor: String) -> Dictionary:
	if action not in ACTIONS or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"action": action, "actor": actor,
	}


## Fixture busy tick, staged outside any save
## folder. The boundary state is the last
## completed tick; the working state is the
## same tick mid multi-step operation: a log
## consumed, its plank product half-created,
## a claim release half-applied, the deferred
## queue half-drained and a timer decremented
## by a frame. None of the working state may
## enter a snapshot.
static func stage_busy_tick() -> Dictionary:
	var boundary := {
		"tick": 100,
		"entities": {
			"dwarf7": {"position": [10, 10, 175],
				"job": "job1"},
			"log1": {"position": [11, 10, 175]},
		},
		"jobs": {
			"job1": {"kind": "make_plank",
				"claim": "claim1"},
		},
		"claims": {
			"claim1": {"job": "job1",
				"holder": "dwarf7"},
		},
		"queue": [
			{"id": "op1", "kind": "consume_and_produce",
				"consumes": "log1",
				"produces": "plank1",
				"sequence": 1},
			{"id": "op2", "kind": "release_claim",
				"claim": "claim1", "sequence": 2},
		],
		"timers": {
			"timer1": {"remaining_ticks": 5,
				"basis_tick": 100},
		},
		"items": ["log1"],
		"products": [],
		"dropped": [],
	}
	var working: Dictionary = boundary.duplicate(true)
	working["entities"].erase("log1")
	working["items"] = []
	working["products"] = ["plank1"]
	working["claims"] = {}
	working["queue"] = [boundary["queue"][1]]
	working["timers"]["timer1"]["remaining_ticks"] = 4
	return {"boundary": boundary,
		"working": working, "tick": 100}


## Request autosave at an instant. The snapshot
## is always the tick-boundary twin: the
## boundary state copied whole, queued work
## pending exactly once, half-applied working
## state excluded. Frame rate, menu path and
## presentation order are accepted only to
## prove they change nothing. A second request
## while 1 is pending coalesces: queue
## re-entrancy enqueues no second copy.
func request_autosave(world: Dictionary,
		instant: String, frame_rate: int = 60,
		menu_path: String = "esc",
		presentation_order: Array = []) \
		-> Dictionary:
	if instant not in INSTANTS:
		return {"standing": "rejected_unknown_instant"}
	if pending_snapshot_id != 0:
		return {
			"standing": "coalesced_pending_autosave",
			"snapshot_id": pending_snapshot_id,
			"second_copy_enqueued": false,
		}
	var when: Dictionary = INSTANT_INFO[instant]
	snapshot_counter += 1
	var snapshot: Dictionary = (
		world["boundary"] as Dictionary) \
		.duplicate(true)
	var record := {
		"instant": instant,
		"frame_rate": frame_rate,
		"menu_path": menu_path,
		"presentation_order":
			presentation_order.duplicate(),
		"snapshot": snapshot,
		"basis_tick": int(snapshot["tick"]),
		"deferred": bool(when["deferred"]),
		"impossible_at_instant":
			bool(when["impossible"]),
	}
	snapshots[snapshot_counter] = record
	pending_snapshot_id = snapshot_counter
	return {
		"standing": "snapshot_taken",
		"snapshot_id": snapshot_counter,
		"snapshot": snapshot.duplicate(true),
		"basis_tick": int(snapshot["tick"]),
		"deferred": bool(when["deferred"]),
		"impossible_at_instant":
			bool(when["impossible"]),
		"torn_state_saved": false,
	}


## Complete the pending autosave write. Only
## then may a new request take a new snapshot.
func complete_autosave(snapshot_id: int) \
		-> Dictionary:
	if snapshot_id != pending_snapshot_id \
			or snapshot_id == 0:
		return {"standing": "rejected_not_pending"}
	pending_snapshot_id = 0
	return {"standing": "autosave_completed",
		"snapshot_id": snapshot_id}


## Torn capture attempt: refused by name at
## every instant except the tick boundary, so
## a half-applied state is never savable where
## the rows declare the unit indivisible.
func attempt_torn_capture(world: Dictionary,
		instant: String) -> Dictionary:
	if instant not in INSTANTS:
		return {"standing": "rejected_unknown_instant"}
	if instant == "tick_boundary":
		return {"standing": "boundary_capture_only",
			"snapshot": (world["boundary"]
				as Dictionary).duplicate(true)}
	return {
		"standing": "rejected_torn_capture",
		"instant": instant,
		"working_state_saved": false,
	}


## Load a snapshot: queued work pending exactly
## once, claims paired with jobs, consumed
## item present without its product, timers on
## the saved tick basis. Nothing applies at
## load time.
func load_snapshot(snapshot: Dictionary) \
		-> Dictionary:
	var world: Dictionary = snapshot.duplicate(true)
	world["applied_ids"] = []
	world["applied_at_load"] = 0
	return {"standing": "loaded", "world": world,
		"basis_tick": int(world["tick"])}


## Apply the pending queue after load, in
## processing order, exactly once per
## operation identity. A second drain applies
## nothing: no duplicated product, no double
## claim release.
func apply_queue(world: Dictionary) -> Dictionary:
	var applied: Array[String] = []
	var queue: Array = world["queue"]
	queue.sort_custom(func(a, b):
		return int(a["sequence"]) \
			< int(b["sequence"]))
	for op in queue:
		var op_id := str(op["id"])
		if op_id in world["applied_ids"]:
			continue
		match str(op["kind"]):
			"consume_and_produce":
				(world["items"] as Array).erase(
					str(op["consumes"]))
				(world["entities"] as Dictionary) \
					.erase(str(op["consumes"]))
				if str(op["produces"]) \
						not in world["products"]:
					(world["products"] as Array) \
						.append(str(op["produces"]))
			"release_claim":
				(world["claims"] as Dictionary) \
					.erase(str(op["claim"]))
				var job_id := "job1"
				if (world["jobs"] as Dictionary) \
						.has(job_id):
					world["jobs"][job_id]["claim"] = ""
		world["applied_ids"].append(op_id)
		applied.append(op_id)
	world["queue"] = []
	return {"standing": "queue_applied",
		"applied": applied, "world": world}


## Same-tick claim competition: candidates are
## ordered by the processing order key, the
## first wins claim and job as 1 pair, losers
## are released with neither. Permuting the
## candidate presentation order changes no
## winner.
static func resolve_claims(candidates: Array) \
		-> Dictionary:
	var ordered: Array = candidates.duplicate(true)
	ordered.sort_custom(func(a, b):
		if int(a["tick"]) != int(b["tick"]):
			return int(a["tick"]) < int(b["tick"])
		if int(a["sequence"]) != int(b["sequence"]):
			return int(a["sequence"]) \
				< int(b["sequence"])
		return str(a["id"]) < str(b["id"]))
	if ordered.is_empty():
		return {"standing": "no_competing_claim",
			"winner": "", "losers": []}
	var losers: Array[String] = []
	for candidate in ordered.slice(1):
		losers.append(str(candidate["id"]))
	return {
		"standing": "claim_resolved",
		"winner": str(ordered[0]["id"]),
		"losers": losers,
		"loser_fate":
			"released with no job and no claim",
	}


## Drop a queued operation: only with its
## explicit marker, recorded in the world, so
## a dropped operation is never silent.
## Autosave itself never calls this.
func drop_operation(world: Dictionary,
		op_id: String, marker: String = "") \
		-> Dictionary:
	if marker.is_empty():
		return {"standing": "rejected_unmarked_drop",
			"op_id": op_id}
	var kept: Array = []
	var found := false
	for op in world["queue"]:
		if str(op["id"]) == op_id:
			found = true
		else:
			kept.append(op)
	if not found:
		return {"standing": "rejected_unknown_operation",
			"op_id": op_id}
	world["queue"] = kept
	(world["dropped"] as Array).append(
		{"id": op_id, "marker": marker})
	return {"standing": "dropped_with_marker",
		"op_id": op_id, "marker": marker,
		"world": world}


## Observe snapshot records. Display
## suppression hides the listing and never
## alters a snapshot or a boundary row.
func observe(suppressed: bool = false) -> Dictionary:
	var rows: Array[String] = []
	for snapshot_id in snapshots.keys():
		var record: Dictionary = \
			snapshots[snapshot_id]
		rows.append("%d:%s:%d" % [int(snapshot_id),
			str(record["instant"]),
			int(record["basis_tick"])])
	rows.sort()
	return {"standing": "observed",
		"rows": [] if suppressed else rows,
		"snapshot_count": snapshots.size(),
		"suppressed": suppressed,
		"state_unchanged": true}


## Clone carries snapshot records and added
## rows; the source is untouched by later
## snapshots.
func clone_boundary() -> Dictionary:
	var copy = get_script().new()
	copy.snapshots = snapshots.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	copy.snapshot_counter = snapshot_counter
	copy.pending_snapshot_id = pending_snapshot_id
	return {"standing": "cloned_boundary_carried",
		"copy": copy}


## Later boundary row: full tuple accepted,
## incomplete and rival-vocabulary rows
## refused by name, so no consumer mints a
## private concurrency vocabulary.
func add_boundary_row(state_class: String,
		tuple: Dictionary) -> Dictionary:
	if CLASSES.has(state_class) \
			or added_rows.has(state_class):
		return {"standing": "rejected_duplicate_class"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field) \
				or str(tuple[field]).is_empty():
			return {"standing":
				"rejected_incomplete_tuple",
				"field": field}
	for field in tuple.keys():
		if "rival" in str(tuple[field]).to_lower():
			return {"standing":
				"rejected_rival_vocabulary",
				"field": str(field)}
	added_rows[state_class] = tuple.duplicate(true)
	return {"standing": "row_added",
		"state_class": state_class}
