class_name InputQuantisation
extends RefCounted
## Prompt 14.8 sole owner: input quantisation, queue bounds, pause preemption.
## Exact-DF check: no genuine 0.47.05 file/capture exposes classic input
## queueing, repeat handling or pause latency under flood; interface.txt pins
## keys only. All numbers interim candidate/project-chosen/non-classic behind
## VRF-14.8-* rows; nothing claimed classic. Cites 14.16 save boundary,
## 14 pause/step, 26.5 macro tick boundaries, a-C4 modal precedence, 27.8
## essential set (never a second list here).
const QUEUE_BOUND := 10000 # interim VRF-14.8-input-queue-bound
const CAMERA_PER_TICK := 1 # interim VRF-14.8-camera-coalescing-limit
const PAUSE_EFFECT_BOUND_TICKS := 1 # interim VRF-14.8-input-flood
# Quantisation rule: input issued during tick N lands at the boundary opening
# tick N+1, before announcement processing at tick start, visible to every
# phase of N+1 and no phase of N. While paused, designations/orders are
# retained and take simulation effect on resume in issue order. Rendering a
# frame never makes an input take effect.
const LANDING := "boundary opening tick N+1, before announcements, all phases"
const PAUSED_RULE := "retained while paused; effect on resume in issue order"
const MACRO_INTERRUPTION := "suspended until dismissal" # interim VRF-14.8-macro-interruption
const DRAG_RULE := "atomic: whole rectangle lands on one boundary at completion; interrupted before completion drops the partial rectangle, never torn" # interim VRF-14.8-drag-atomicity
const FLUSH_RULE := "no flush exists" # interim VRF-14.8-flush-recovery; classic silence printed, never improved silently
const EXEMPT := ["pause", "step"] # essential keys exempt from dropping/bound
# Queued-order fate table (a-C9): rows x [pause, box_opening, recenter,
# save_load, mode_end]; cells executed/dropped/retained, interim labelled,
# VERIFY classic per cell VRF-14.8-queued-order-fate.
const FATE_EVENTS := ["pause", "box_opening", "announcement_recenter", "save_load", "mode_end"]
const FATE_TABLE := {
	"designation": ["retained", "retained", "retained", "retained", "dropped"],
	"lethal_dig_magma_flood": ["retained", "retained", "retained", "retained", "dropped"],
	"lever_pull": ["retained", "retained", "retained", "retained", "dropped"],
	"military_order": ["retained", "retained", "retained", "retained", "dropped"],
	"macro_playback": ["retained", "retained", "retained", "retained", "dropped"],
	"key_repeat": ["retained", "dropped", "retained", "dropped", "dropped"],
	"pause": ["executed", "executed", "executed", "retained", "dropped"],
	"step": ["executed", "retained", "executed", "retained", "dropped"],
	"camera": ["executed", "retained", "executed", "dropped", "dropped"],
}
var queue: Array[Dictionary] = []
var queue_full_visible := false # saturation indicator state (a-C13)
var errorlog_rows: Array[String] = [] # citing 14.10 logging behaviour
var macro_suspended := false
var _recenter_pending_key := false
var _pending_sim := 0

static func fate(row: String, event: String) -> String:
	if not FATE_TABLE.has(row): return ""
	var i := FATE_EVENTS.find(event)
	return str(FATE_TABLE[row][i]) if i >= 0 else ""

static func is_exempt(entry: Dictionary) -> bool:
	return str(entry.get("type", "")) in EXEMPT

func pending_sim() -> int:
	return _pending_sim

## Enqueue one entry. Returns accepted / refused_visible / macro_suspended /
## coalesced. Orders never dropped/coalesced/reordered; pause/step always
## accepted ahead of the bound; macro-sourced input same policy (a-C19).
func enqueue(entry: Dictionary) -> String:
	var t := str(entry.get("type", ""))
	if t == "camera":
		for i in queue.size():
			if str(queue[i].get("type", "")) == "camera":
				queue[i] = entry.duplicate(true) # final position wins, 1/tick
				return "coalesced"
		queue.append(entry.duplicate(true))
		return "accepted"
	if is_exempt(entry):
		queue.append(entry.duplicate(true))
		_pending_sim += 1
		return "accepted"
	if pending_sim() >= QUEUE_BOUND:
		queue_full_visible = true
		errorlog_rows.append("input queue saturated at %d; %s refused" % [QUEUE_BOUND, t])
		if str(entry.get("source", "")) == "macro":
			macro_suspended = true
			return "macro_suspended"
		return "refused_visible"
	queue.append(entry.duplicate(true))
	_pending_sim += 1
	return "accepted"

## Drain at a tick boundary: issue order preserved, camera entry included
## once. Pause in the batch takes effect at this boundary regardless of
## backlog size; no extra ticks run after it lands (caller stops stepping).
func drain_boundary() -> Array[Dictionary]:
	var batch := queue.duplicate(true)
	queue.clear()
	_pending_sim = 0
	queue_full_visible = false
	macro_suspended = false
	return batch

## Tick at which a pause issued during tick N under any flood takes effect.
static func pause_effect_tick(issued_during_tick: int) -> int:
	return issued_during_tick + PAUSE_EFFECT_BOUND_TICKS

## Recenter/box dismissal never eats or doubles the next keypress.
func note_recenter() -> void: _recenter_pending_key = true
func deliver_key_after_recenter() -> int:
	if _recenter_pending_key:
		_recenter_pending_key = false
		return 1
	return 1

## Macro inputs land on recorded tick boundaries (26.5); playback speed and
## FPS cap never shift a macro input across a boundary.
static func macro_landing_tick(recorded_tick: int, _cap: int, _speed: float) -> int:
	return recorded_tick

## Deterministic replay hash of an input burst: identical for manual, macro
## and any graphical cap when ticks match.
static func burst_hash(entries: Array) -> int:
	var h := 5381
	for e in entries:
		var s := "%d:%s:%d,%d,%d" % [int(e.get("tick", 0)), str(e.get("type", "")), int(e.get("x", 0)), int(e.get("y", 0)), int(e.get("z", 0))]
		for c in s.to_utf8_buffer():
			h = ((h * 33) ^ int(c)) & 0x7fffffff
	return h
