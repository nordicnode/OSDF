extends RefCounted
## Prompt 7.6 owner PARTIAL: camera and
## annotation knowledge. Hosts 7.1/7.2/7.3,
## neighbours 2.3/4.11/12.17/12.24/12.31
## cited, none restated. Genuine pins:
## D_LOOK_FOLLOW KEY:F, UNITVIEW_FOLLOW
## KEY:f, D_NOTE KEY:N, D_NOTE_POINTS KEY:p,
## D_NOTE_ROUTE KEY:r, D_HOTKEY_ZOOM KEY:z
## (interface.txt); captures show
## N: Points/Routes/Notes, p Place d Delete
## n Name t Note text r Routes, 16 hotkeys
## Gate Zoom F1 .. Hotkey 16 None Shift+F8,
## n Change Name, z Zoom Here. Follow fate
## on hide/death/seal/cage/transform/off-map
## and its tick, note/route rendering over
## unrevealed tiles, hotkey jump into
## unrevealed space: unobservable in
## evidence, interim, never baked classic.
const VERIFY_ROW := "VRF-7.6-camera-notes-knowledge"
const LABEL := "candidate interim project-chosen non-classic"
const CHANNELS := ["follow", "note_symbol",
	"note_text", "point_route", "patrol_route",
	"hotkey_jump", "zoom_route"]
const STATES := ["discovered_revealed",
	"undiscovered", "unrevealed",
	"dies_witnessed", "dies_unwitnessed",
	"leaves_map", "caged", "transforms_alias",
	"sealed", "dug_flooded_collapsed",
	"never_discovered"]
const GENUINE := {"look_follow_key": "F",
	"unitview_follow_key": "f",
	"note_key": "N", "points_key": "p",
	"route_key": "r", "hotkey_zoom_key": "z",
	"hotkey_slots": 16,
	"menu": "N: Points/Routes/Notes",
	"follow_fate_evidenced": false,
	"annotation_unrevealed_evidenced": false,
	"hotkey_unrevealed_evidenced": false}

static func census() -> Array:
	var rows: Array = []
	for c in CHANNELS:
		for s in STATES:
			rows.append(row(c, s))
	return rows

static func _lawful(c: String, s: String) -> bool:
	if c == "follow":
		return s != "unrevealed" \
			and s != "dug_flooded_collapsed"
	if c in ["note_symbol", "note_text"]:
		return s in ["discovered_revealed",
			"undiscovered", "unrevealed",
			"sealed", "dug_flooded_collapsed",
			"never_discovered"]
	if c in ["point_route", "patrol_route"]:
		return s in ["discovered_revealed",
			"undiscovered", "unrevealed",
			"sealed", "dug_flooded_collapsed"]
	if c == "hotkey_jump":
		return s in ["discovered_revealed",
			"unrevealed", "sealed",
			"dug_flooded_collapsed",
			"never_discovered"]
	if c == "zoom_route":
		return s in ["discovered_revealed",
			"undiscovered", "unrevealed",
			"dies_witnessed", "dies_unwitnessed",
			"never_discovered"]
	return false

static func _action(c: String, s: String) -> String:
	if c == "follow":
		match s:
			"discovered_revealed", "caged":
				return "persist tracking discovered target"
			"transforms_alias":
				return "persist same entity; alias naming withheld until revealed"
			"dies_witnessed", "leaves_map":
				return "break at entitled event tick, no retarget, no corpse chase"
			_:
				return "freeze at last known position; break only at entitled tick or player input, no early message"
	if c in ["note_symbol", "note_text",
			"point_route", "patrol_route"]:
		return "drawn exactly as player authored; never auto-updated, repathed or bent by hidden contents; placing over unrevealed permitted, reveals nothing"
	if c == "hotkey_jump":
		return "camera moves to player-set coordinates and z; reveals nothing; arrival shows known view only"
	return "zoom only where owning entitlement allows; hidden target withheld, no location certified"

static func row(c: String, s: String) -> Dictionary:
	if c not in CHANNELS or s not in STATES:
		return {"ok": false,
			"error": "unknown channel/state refused"}
	var lawful := _lawful(c, s)
	return {"ok": true, "channel": c, "state": s,
		"host": "Prompts 7.1/7.2/7.3",
		"verdict": "lawful" if lawful else "impossible",
		"entity": c + " target or tile in state " + s,
		"knower": "player, entitled knowledge only",
		"surface": "camera position/movement/breakage and annotation rendering",
		"timing": "flip at entitled tick, never before announcement entitlement",
		"grade": "discovered/revealed as rowed; hidden never upgraded by camera",
		"as_of": "last entitled observation; frozen rows keep that date",
		"staleness": "stale last-known shown as frozen, never refreshed from truth",
		"naming": "authored or entitled name only; alias and hidden contents unnamed",
		"action": _action(c, s) if lawful else "none, impossible combination",
		"message": "none before entitled tick; no breakage timestamping of hidden events",
		"reveals": false,
		"verify": VERIFY_ROW, "label": LABEL}

# Behaviour: flip tick never precedes the
# tick the player is entitled to know.
static func decide(c: String, s: String,
		event_tick: int, entitled_tick: int) -> Dictionary:
	var r := row(c, s)
	if not r["ok"]:
		return r
	if r["verdict"] != "lawful":
		return {"ok": false,
			"error": "impossible combination refused"}
	if event_tick < 0 or entitled_tick < event_tick:
		return {"ok": false,
			"error": "entitled tick before event refused"}
	var witnessed := s in ["dies_witnessed",
		"discovered_revealed", "caged",
		"transforms_alias"]
	var flip := event_tick if witnessed \
		else entitled_tick
	return {"ok": true, "action": r["action"],
		"flip_tick": flip,
		"message_before_entitled": false,
		"reveals": false, "label": LABEL}

static func hazards() -> Array:
	return [
		["follow tracks hidden creature", "repaired-interim"],
		["breakage timestamps hidden death", "repaired-interim"],
		["route bends around hidden obstacle", "repaired-interim"],
		["hotkey jump reveals cavern", "repaired-interim"]]
