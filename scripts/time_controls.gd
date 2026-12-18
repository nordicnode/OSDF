class_name TimeControls
extends RefCounted

## Prompt 14 — Pause, speed and frame stepping. SOLE OWNER of time-control
## cadence, auto-pause distance legs, known-event predicate, speed-key state
## table, step counts and FPS-cap arithmetic. Consumers cite, never restate.
## Prompt 14.14 owns pause/step/indicator exactness + unpause-from-menu;
## cited here, none of its values restated differently.
## Announcement-pause / player-pause composition is owned by implemented
## Prompt 12.11 (AnnouncementPresentation.PAUSE_BOX_RECENTRE_MACHINE),
## cited as binding, machine restated nowhere. Discovery predicate cites
## 12.24/a-C6, entitlement 12.31/a-N6, visibility rows 4.11/a-N2.
##
## Real-DF pin (classic init raw, DF wiki Init.txt/raw/classic):
## [FPS:NO] counter top-left; [FPS_CAP:100] sim cap, 0 = uncapped, one
## healthy dwarf step per 10 frames; [G_FPS_CAP:50] graphical cap.
## Alt+= / Alt+- modify FPS cap in game (DF2014 Frames per second).
## Fortress '.' = exactly 1 tick; adventure '.' = 10 ticks, ',' = 1
## (wiki Time / Controls) — shipped, still VERIFY per task register row.

const VRF_STEP_CADENCE := "VRF-14-step-cadence"
const VRF_ADVENTURE_STEP := "VRF-14-adventure-step"
const VRF_SPEED_KEY_MODAL := "VRF-14-speed-key-modal"
const VRF_AUTO_PAUSE_DISTANCE := "VRF-14-auto-pause-distance"
const VRF_FPS_CAP_STEP := "VRF-14-fps-cap-step"
const INTERIM := "candidate project-chosen non-classic"

# --- Cadence tuple (cites ADMT-move, Prompt 2.4; z surcharge cites 12.21) ---
const CADENCE: Dictionary = {
	"tick": "one tick = one ADMT-move step budget",
	"orthogonal_multiplier": 1.0,
	"diagonal_multiplier": 1.0,
	"diagonal_ground_speed": "sqrt(2)x orthogonal, printed as consequence, not normalised away",
	"diagonal_ground_speed_factor": 1.4142135623730951,
	"z_step": "stair/ramp same budget, vertical surcharge 0 per 12.21",
	"z_surcharge": 0,
	"verify": "VERIFY VRF-14-step-cadence",
}

static func step_budget(dx: int, dy: int, dz: int = 0) -> float:
	# Diagonal and orthogonal identical budget at multiplier 1.0.
	if dx == 0 and dy == 0 and dz == 0:
		return 0.0
	return 1.0 + float(CADENCE["z_surcharge"]) * float(absi(dz))

static func corridor_budgets(steps: Array) -> float:
	var total := 0.0
	for s in steps:
		var v: Vector3i = s
		total += step_budget(v.x, v.y, v.z)
	return total

static func ground_distance(dx: int, dy: int) -> float:
	return sqrt(float(dx * dx + dy * dy))

# --- Auto-pause distance leg: ONE choice per event class (ADMT metric) ---
# Legs: anywhere-in-embark | on-screen-viewport | within-r-tiles-of-cursor
const AUTO_PAUSE_DISTANCE: Dictionary = {
	"siege": {"leg": "anywhere-in-embark", "r": 0, "verify": INTERIM},
	"ambush": {"leg": "anywhere-in-embark", "r": 0, "verify": INTERIM},
	"megabeast": {"leg": "anywhere-in-embark", "r": 0, "verify": INTERIM},
	"combat": {"leg": "on-screen-viewport", "r": 0, "verify": INTERIM},
	"death": {"leg": "on-screen-viewport", "r": 0, "verify": INTERIM},
	"discovery": {"leg": "within-r-tiles-of-cursor", "r": 10, "verify": INTERIM},
	"migrant": {"leg": "anywhere-in-embark", "r": 0, "verify": INTERIM},
	"caravan": {"leg": "anywhere-in-embark", "r": 0, "verify": INTERIM},
	"default": {"leg": "on-screen-viewport", "r": 0, "verify": INTERIM},
}

static func distance_leg(event_class: String) -> Dictionary:
	return AUTO_PAUSE_DISTANCE.get(event_class, AUTO_PAUSE_DISTANCE["default"])

static func within_leg(event_class: String, pos: Vector3i, viewport: Rect2i, cursor: Vector3i) -> bool:
	var row: Dictionary = distance_leg(event_class)
	match str(row["leg"]):
		"anywhere-in-embark":
			return true
		"on-screen-viewport":
			return viewport.has_point(Vector2i(pos.x, pos.y))
		"within-r-tiles-of-cursor":
			# ADMT-move metric: Chebyshev (diagonal = 1 budget), z surcharge 0.
			var d: int = maxi(absi(pos.x - cursor.x), absi(pos.y - cursor.y))
			return d <= int(row["r"])
	return false

# --- Known-event predicate: no causeless pause/recentre/BOX ---
# Only announced-or-discovered events may pause/recentre/BOX; exceptions
# printed per label below (VERIFY, knowledge-class Prompt 12.17/a-C1).
const KNOWN_EVENT_EXCEPTIONS: Array[String] = ["MOUNTAINHOME", "ERA_CHANGE"]

static func is_known_event(ev: Dictionary) -> bool:
	if bool(ev.get("announced", false)) or bool(ev.get("discovered", false)):
		return true
	return str(ev.get("label", "")) in KNOWN_EVENT_EXCEPTIONS

static func may_pause_recentre_box(ev: Dictionary, viewport: Rect2i, cursor: Vector3i) -> Dictionary:
	# Undiscovered threat crossing the map: no pause, no recentre, no BOX
	# until discovery — a causeless pause would tell the player something
	# happened. Stepping cites 4.11/a-N2 visibility: never watch a hidden
	# approach frame by frame.
	if not is_known_event(ev):
		return {"pause": false, "recentre": false, "box": false, "reason": "undiscovered"}
	var pos: Vector3i = ev.get("pos", Vector3i.ZERO)
	var near: bool = within_leg(str(ev.get("event_class", "default")), pos, viewport, cursor)
	return {"pause": near, "recentre": near, "box": near, "reason": "known" if near else "outside-distance-leg"}

# --- Speed-key behaviour per state (interim, VERIFY in 12.17 register) ---
const SPEED_KEY_TABLE: Dictionary = {
	"normal": "accepted",
	"player_paused": "accepted",  # cap changes, never unpauses
	"announcement_paused": "accepted",  # cap changes, pause composition per 12.11
	"box_modal": "ignored",
	"menu_modal": "ignored",
	"options_flow": "ignored",
	"text_entry": "ignored",
}

static func speed_key_verdict(state: String) -> String:
	return str(SPEED_KEY_TABLE.get(state, "ignored"))

static func state_of(ui: Dictionary, box_open: bool, options_open: bool, menu_modal: bool) -> String:
	if box_open:
		return "box_modal"
	if options_open:
		return "options_flow"
	if menu_modal:
		return "menu_modal"
	if bool(ui.get("paused", false)):
		return "announcement_paused" if str(ui.get("pause_reason", "")) in ["announcement", "box"] else "player_paused"
	return "normal"

# Dismissal never unpauses: the keypress dismissing a BOX/menu is consumed
# by dismissal only (input flush cited 14.8/a-C9); next key is not eaten.
static func dismissal_preserves_pause(was_paused: bool, after_paused: bool) -> bool:
	return not was_paused or after_paused

# --- Step counts ---
static func step_ticks(mode: String, key: String) -> int:
	if mode == "adventurer" or mode == "adventure":
		if key == ".":
			return 10  # interim VERIFY VRF-14-adventure-step
		if key == ",":
			return 1
		return 0
	return 1 if key == "." else 0

# --- FPS caps: sim and graphical independent ---
const DEFAULT_SIM_FPS_CAP := 100  # [FPS_CAP:100], 0 = uncapped
const DEFAULT_GFX_FPS_CAP := 50  # [G_FPS_CAP:50]
const MIN_SIM_FPS_CAP := 1 # Prompt 14.7 interim bounds
const MAX_SIM_FPS_CAP := 1000

static func adjust_sim_cap(cap: int, dir: int) -> int:
	# Prompt 14.7: Alt+=/Alt+- exact +-10 interim VRF-14.7-cap-step,
	# bounds 1..1000 clamp, keys never reach 0, gfx untouched, session-only.
	if cap <= 0:
		return MAX_SIM_FPS_CAP if dir < 0 else 0
	return clampi(cap + dir * 10, MIN_SIM_FPS_CAP, MAX_SIM_FPS_CAP)

static func effective_tps(speed_step: int, sim_cap: int) -> int:
	if sim_cap <= 0:
		return speed_step
	return mini(speed_step, sim_cap)

# Single classic counter, init-only ([FPS:YES]); never two counters.
static func fps_counter_text(sim_tps: int, gfx_fps: int, paused: bool) -> String:
	return " FPS:%d(%d) " % [0 if paused else sim_tps, gfx_fps]

# --- Persistence: pause / caps / speed survive save-reload & mode switch ---
static func capture(ui: Dictionary, speed_idx: int) -> Dictionary:
	return {
		"paused": bool(ui.get("paused", false)),
		"pause_reason": str(ui.get("pause_reason", "")),
		"sim_fps_cap": int(ui.get("sim_fps_cap", DEFAULT_SIM_FPS_CAP)),
		"gfx_fps_cap": int(ui.get("gfx_fps_cap", DEFAULT_GFX_FPS_CAP)),
		"speed_idx": speed_idx,
		"fps_counter_init_only": true,
	}

static func restore(ui: Dictionary, state: Dictionary) -> int:
	if state.is_empty():
		return -1
	ui["paused"] = bool(state.get("paused", false))
	ui["pause_reason"] = str(state.get("pause_reason", ""))
	ui["sim_fps_cap"] = int(state.get("sim_fps_cap", DEFAULT_SIM_FPS_CAP))
	ui["gfx_fps_cap"] = int(state.get("gfx_fps_cap", DEFAULT_GFX_FPS_CAP))
	return int(state.get("speed_idx", -1))

static func mode_switch(state: Dictionary, _from_mode: String, _to_mode: String) -> Dictionary:
	# Caps and pause carry across fortress/adventure switch unchanged;
	# date/time is sim-owned and untouched by the switch.
	return state.duplicate(true)
