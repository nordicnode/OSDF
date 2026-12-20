extends RefCounted
## Prompt 7.11 owner PARTIAL: follow-camera
## update order, target move/death same
## tick and player-pan override. Host
## Prompt 7 cited, neighbours 7.3/16.6
## cited, none restated; concurrency
## template Prompt 70.31 cited, never
## redefined (not landed, rows interim);
## registers 140.19/444.16 cited by
## label only; break feedback 7.8 and
## anchor identity 7.10 cited.
## Genuine pins: D_LOOK_FOLLOW KEY:F and
## UNITVIEW_FOLLOW KEY:f REPEAT_NOT,
## ZOOM_IN/OUT REPEAT_SLOW wheel buttons
## 5/4, CURSOR_* REPEAT_FAST (genuine
## interface.txt). Tick order, centre
## basis, pan precedence, termination
## point: unobservable, interim, never
## classic.
const VERIFY_ROW := "VERIFY-39.18-7-11-concurrency"
const LABEL := "candidate interim project-chosen non-classic"
const EVENTS := ["move", "teleport", "death",
	"map_exit", "transform", "undiscovered"]
const INPUTS := ["none", "pan", "zoom",
	"pan_and_zoom", "follow_toggle"]
const GENUINE := {"look_follow_key": "F",
	"unitview_follow_key": "f",
	"follow_repeat": "REPEAT_NOT",
	"zoom_repeat": "REPEAT_SLOW",
	"pan_repeat": "REPEAT_FAST",
	"update_order_evidenced": false,
	"pan_precedence_evidenced": false}

# Interim order, one printed ruling:
# target event resolves first at tick
# end, camera centres on the post-event
# basis same tick (no one-tick lag);
# player pan in the same tick then wins
# and ends follow (player takes the
# camera); zoom never ends follow and
# applies after centring; follow toggle
# ends follow at the current centre.
# Arrival order inside the frame and
# frame rate never change the outcome.
static func _basis(event: String) -> String:
	match event:
		"move", "teleport", "transform":
			return "post-event position, same tick, lag 0"
		"death", "map_exit":
			return "last entitled position; no corpse chase"
		"undiscovered":
			return "frozen last known position, dormant (7.8 cited)"
	return "impossible"

static func _termination(event: String,
		input: String) -> String:
	if input in ["pan", "pan_and_zoom",
			"follow_toggle"]:
		return "follow ends this tick, player override"
	match event:
		"death", "map_exit":
			return "follow ends at entitled tick (7.8 cited)"
		"undiscovered":
			return "follow held dormant, not ended (7.8 cited)"
	return "follow persists"

static func row(event: String,
		input: String) -> Dictionary:
	if event not in EVENTS or input not in INPUTS:
		return {"ok": false,
			"error": "unknown event or input refused"}
	var pan_wins := input in ["pan", "pan_and_zoom"]
	return {"ok": true, "event": event,
		"input": input,
		"operation": "follow-camera tick update",
		"host": "Prompt 7 cited; neighbours 7.3/16.6 cited",
		"actors": "followed target, camera, player input",
		"order_key": "phase tick-end camera, subsystem follow, tie key event-then-input citing Prompt 14.5; no random tie-break (70.30 cited)",
		"read_basis": "post-event tick-end state; never tick-start snapshot, never live mid-tick",
		"atomic_unit": "one tick update; no observable intermediate centre",
		"claim_winner": "player pan" if pan_wins else "follow centre",
		"loser_fate": "follow centre suppressed this tick and follow ends" if pan_wins else "no competing claim",
		"queue": "no queue; deferred work none, chain bound 0",
		"exactly_once": "pause/save/load restores target, basis and termination exactly once; no recentre on load, no resurrection on dead target",
		"permutation": "invariant over unit list, ID and scan order and input arrival order inside the frame; frame rate never decides",
		"centre_basis": _basis(event),
		"pan_precedence": "pan wins over follow same tick" if pan_wins else "no pan claim",
		"zoom_precedence": "zoom applies after centring, never ends follow" if input in ["zoom", "pan_and_zoom"] else "no zoom claim",
		"termination": _termination(event, input),
		"surface": "camera centres on rowed basis; follow marker shown while active, absent once ended; pan override acknowledged by camera staying where panned",
		"template": "Prompt 70.31 cited, not landed",
		"verify": VERIFY_ROW, "label": LABEL}

static func census() -> Array:
	var rows: Array = []
	for ev in EVENTS:
		for inp in INPUTS:
			rows.append(row(ev, inp))
	return rows

# Resolve one tick. state: {following,
# centre, target_pos, zoom}. event_pos is
# the post-event target position (or last
# entitled position). pan_delta applied
# only when pan wins. Arrival order of
# event vs input inside the frame is not
# an input: outcome is identical either
# way by construction.
static func resolve_tick(state: Dictionary,
		event: String, input: String,
		event_pos: Vector3i,
		pan_delta: Vector3i) -> Dictionary:
	var r := row(event, input)
	if not r["ok"]:
		return r
	var following := bool(state.get("following", true))
	var centre: Vector3i = state.get("centre", Vector3i.ZERO)
	var zoom := int(state.get("zoom", 0))
	if not following:
		return {"ok": true, "following": false,
			"centre": centre, "zoom": zoom,
			"label": LABEL}
	centre = event_pos
	if input in ["zoom", "pan_and_zoom"]:
		zoom += 1
	if input in ["pan", "pan_and_zoom"]:
		centre += pan_delta
		following = false
	elif input == "follow_toggle":
		following = false
	elif event in ["death", "map_exit"]:
		following = false
	return {"ok": true, "following": following,
		"centre": centre, "zoom": zoom,
		"dormant": event == "undiscovered" and following,
		"label": LABEL}

# Pause/save/load exactly-once: state
# round-trips unchanged, dead target
# never resurrects follow.
static func serialize(state: Dictionary) -> Dictionary:
	return {"following": bool(state.get("following", false)),
		"centre": state.get("centre", Vector3i.ZERO),
		"zoom": int(state.get("zoom", 0)),
		"target_dead": bool(state.get("target_dead", false))}

static func deserialize(data: Dictionary) -> Dictionary:
	var s := serialize(data)
	if s["target_dead"]:
		s["following"] = false
	return s

static func hazards() -> Array:
	return [
		["camera lags one tick or snaps contrary to rows", "repaired-interim"],
		["same-tick pan overridden or accepted inconsistently by frame rate", "repaired-interim"],
		["load recentres camera or resurrects follow on dead target", "repaired-interim"],
		["unit list or scan order decides centre or termination", "repaired-interim"]]
