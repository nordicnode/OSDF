extends RefCounted
## Prompt 7.8 owner PARTIAL: camera-knowledge
## break feedback, extends 7.6. Host 7.6 and
## Prompt 12.31 announcement entitlement
## cited, never restated; 2.5 freshness and
## 6.14 fixture cited. Genuine pins:
## D_LOOK_FOLLOW KEY:F, UNITVIEW_FOLLOW
## KEY:f, D_HOTKEY1..16, D_HOTKEY_ZOOM
## KEY:z (interface.txt); 16 hotkey slots
## Gate Zoom F1 .. Hotkey 16 None Shift+F8
## (capture); CITIZEN_DEATH announcement
## exists A_D:D_D:UCR_A. Camera fate and
## signal per break cause, hotkey jump onto
## unrevealed/changed terrain, re-acquisition:
## unobservable in evidence, interim, never
## baked classic. Silence is a printed ruling.
const VERIFY_ROW := "VRF-7.8-follow-break-feedback"
const LABEL := "candidate interim project-chosen non-classic"
const CAUSES := ["dies_known", "dies_unknown",
	"leaves_map_known", "leaves_map_unknown",
	"becomes_undiscovered", "removed_other_known",
	"removed_other_unknown",
	"hotkey_now_unrevealed", "hotkey_now_changed",
	"hotkey_invalidated",
	"rediscovered", "returns_to_map", "replaced"]
# Unknown causes share one printed form so
# camera behaviour cannot encode the cause.
const UNKNOWN_FORM := "freeze at last known position; follow held dormant; silence"
const GENUINE := {"look_follow_key": "F",
	"unitview_follow_key": "f",
	"hotkey_zoom_key": "z", "hotkey_slots": 16,
	"citizen_death_announcement": "A_D:D_D:UCR_A",
	"break_feedback_evidenced": false,
	"hotkey_invalidation_evidenced": false,
	"reacquisition_evidenced": false}

static func census() -> Array:
	var rows: Array = []
	for c in CAUSES:
		rows.append(row(c))
	return rows

static func _known(c: String) -> bool:
	return c in ["dies_known", "leaves_map_known",
		"removed_other_known", "rediscovered",
		"returns_to_map"]

static func _fate(c: String) -> String:
	match c:
		"dies_known":
			return "release follow at entitled tick; camera stays at death site, no corpse chase, no retarget"
		"leaves_map_known":
			return "release follow at entitled tick; camera stays at last on-map position"
		"removed_other_known":
			return "release follow at entitled tick; camera stays, no retarget"
		"dies_unknown", "leaves_map_unknown", \
		"becomes_undiscovered", \
		"removed_other_unknown":
			return UNKNOWN_FORM
		"hotkey_now_unrevealed":
			return "jump completes to player-set coordinates; masked known-view rendering only, freshness cited 2.5, nothing refreshed for free"
		"hotkey_now_changed":
			return "jump completes; renders entitled known view only; no signal distinguishing flooded, collapsed or otherwise changed"
		"hotkey_invalidated":
			return "jump refused with the same generic form for every invalidation cause; refusal encodes nothing about the target"
		"rediscovered", "returns_to_map":
			return "no automatic re-acquisition; follow resumes only when player re-issues it, so camera movement never announces rediscovery"
		"replaced":
			return "never retarget to a replacement; follow stays dormant until player re-issues it"
	return ""

static func _signal(c: String) -> String:
	match c:
		"dies_known":
			return "entitled death announcement channel only, cited 12.31; no extra camera signal"
		"leaves_map_known", "removed_other_known":
			return "entitled announcement channel only if host prints one; no extra camera signal"
		"hotkey_invalidated":
			return "generic refusal, identical for every cause"
		_:
			return "silence, printed ruling"

static func row(c: String) -> Dictionary:
	if c not in CAUSES:
		return {"ok": false,
			"error": "unknown break cause refused"}
	return {"ok": true, "cause": c,
		"host": "Prompt 7.6; entitlement Prompt 12.31 cited",
		"entitled": _known(c),
		"camera_fate": _fate(c),
		"signal": _signal(c),
		"equivalence": "unknown causes indistinguishable: " + UNKNOWN_FORM,
		"reveals": false,
		"verify": VERIFY_ROW, "label": LABEL}

# Behaviour: unknown-cause breaks are
# byte-identical in fate and signal, and
# nothing flips before the entitled tick.
static func decide(c: String, event_tick: int,
		entitled_tick: int) -> Dictionary:
	var r := row(c)
	if not r["ok"]:
		return r
	if event_tick < 0 or entitled_tick < event_tick:
		return {"ok": false,
			"error": "entitled tick before event refused"}
	var flip := event_tick if _known(c) \
		else entitled_tick
	return {"ok": true, "cause": c,
		"camera_fate": r["camera_fate"],
		"signal": r["signal"],
		"flip_tick": flip,
		"message_before_entitled": false,
		"auto_reacquire": false,
		"reveals": false, "label": LABEL}

static func hazards() -> Array:
	return [
		["camera release timestamps unknown death", "repaired-interim"],
		["hotkey refusal encodes what changed", "repaired-interim"],
		["hotkey jump refreshes stale knowledge", "repaired-interim"],
		["silent re-acquisition announces rediscovery", "repaired-interim"]]
