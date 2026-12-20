extends RefCounted
## Prompt 8.16 sole owner: intra-frame multi-key dispatch order key and
## sequence atomicity across tick boundaries. Host Prompt 8, neighbours
## 14.8 (quantisation/queue), 14.23 (repeat), 27.14 (binding snapshots),
## template 70.31 cited, never restated (70.31 not landed). No live
## consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-39.19-8-16-concurrency"]
const GENUINE := {
	"record_macro_bind": "RECORD_MACRO REPEAT_NOT SYM:2:r",
	"play_macro_bind": "PLAY_MACRO REPEAT_SLOW SYM:2:p",
	"macro_ms": 15,
	"key_hold_ms": 250,
	"key_repeat_ms": 150,
	"dispatch_order_evidenced": false,
	"sequence_atomicity_evidenced": false,
}
const CLASSES := ["distinct_keys", "repeat_plus_press", "macro_plus_live"]
const SURFACES := ["menu_open_confirm", "menu_navigation",
	"two_key_sequence", "typed_field", "fortress_command",
	"modal_dismiss"]

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		for s in SURFACES:
			rows.append(table_row(c, s))
	return rows

static func table_row(cls: String, surface: String) -> Dictionary:
	if cls not in CLASSES or surface not in SURFACES:
		return {"ok": false, "reason": "unknown class or surface"}
	return {
		"ok": true, "class": cls, "surface": surface,
		"tuple": "70.31 operation/host/actors/order-key/read-basis/" +
			"atomic-unit/intermediate-states/claim-winner-loser/" +
			"deferred-queue/exactly-once/permutation/VERIFY/label " +
			"cited not landed; registers 140.19/444.16 by label only",
		"order": "arrival order; order key is arrival sequence index, " +
			"ties by printed source rank live<repeat<macro, interim; " +
			"frame grouping never reorders",
		"open_confirm": "confirm deferred until the menu it targets " +
			"has been displayed for one full frame, interim; never " +
			"confirms an item not yet seen",
		"sequence": "partial sequence persists across tick boundary; " +
			"each half reads menu/simulation state live at its own " +
			"dispatch tick, printed basis, interim; Esc cancels",
		"repeat_macro": "repeat and macro events are ordinary arrivals " +
			"in the same order; macro spacing MACRO_MS wall clock " +
			"genuine-pinned, no preemption of live input, interim",
		"queue": "bound and overflow fate cited from 14.8, not restated",
		"exactly_once": "deferred confirm and partial sequence persist " +
			"across pause/save/load and apply exactly once, interim",
		"feedback": "menu shown before confirm applies; no deferred " +
			"marker shown; split sequence acknowledged by the open " +
			"menu/prompt itself; internal order never disclosed",
		"hazards": "repaired-interim: confirm on undisplayed menu " +
			"deferred; dispatch outcome frame-rate invariant for " +
			"the same arrival order",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Pure dispatch over arrival-ordered events. Each event:
## {seq:int, frame:int, kind:String, target:String}
## kinds: open, confirm, nav, seq_first, seq_second, command, dismiss.
## Returns outcomes in dispatch order; input list order is irrelevant
## (sorted by seq), so permuted iteration cannot change the result.
static func dispatch(events: Array) -> Dictionary:
	var sorted := events.duplicate()
	sorted.sort_custom(func(a, b): return int(a["seq"]) < int(b["seq"]))
	var opened_frame := {}
	var outcomes := []
	for e in sorted:
		var kind := str(e.get("kind", ""))
		var target := str(e.get("target", ""))
		var frame := int(e.get("frame", 0))
		match kind:
			"open":
				opened_frame[target] = frame
				outcomes.append({"seq": e["seq"], "result": "opened",
					"target": target, "frame": frame})
			"confirm":
				if opened_frame.has(target) \
						and int(opened_frame[target]) >= frame:
					outcomes.append({"seq": e["seq"],
						"result": "deferred_until_displayed",
						"target": target,
						"apply_frame": int(opened_frame[target]) + 1})
				else:
					outcomes.append({"seq": e["seq"],
						"result": "confirmed", "target": target,
						"frame": frame})
			"nav", "seq_first", "seq_second", "command", "dismiss":
				outcomes.append({"seq": e["seq"], "result": kind,
					"target": target, "frame": frame,
					"basis": "live_at_dispatch_tick"})
			_:
				return {"ok": false, "reason": "unknown event kind"}
	return {"ok": true, "outcomes": outcomes}
