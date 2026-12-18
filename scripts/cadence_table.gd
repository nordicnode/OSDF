class_name CadenceTable
extends RefCounted

## Prompt 14.4 sole owner: exact cadence table, stored next-fire phase,
## boundary collisions, adventure equivalence, deletion guard.
## EXACT-DF CHECK (standing rule): no genuine 0.47.05 capture or install
## file (init/d_init/interface/announcements checked 2026-12-18) exposes
## cadence periods/offsets/phase storage. Periods are leads, tune-flagged
## project choices; offsets VERIFY interim. Nothing labelled verified-
## classic. Rows cite TickPhaseCalendar.CADENCE (14.15), no rival table.
## Round-22 a-C13 / 20.14 s3 tuple: stored next-fire absolute tick per
## system, never recomputed from tick mod period; boundary save/load
## exactly-once; period-change migration preserves stored next-fire,
## new period applies only after it fires. VRF-14.4-phase-storage open.

const INTERIM := "candidate project-chosen non-classic"
const OPEN_IDS: Array[String] = [
	"VRF-14.4-phase-storage", "VRF-14.4-verify-1", "VRF-14.4-verify-2",
	"VRF-14.4-verify-3", "VRF-14.4-verify-4", "VRF-14.4-verify-5",
	"VRF-14.4-verify-6",
]
# Tick-start systems (req 1), before simulation phases.
const TICK_START: Array[String] = ["announcements", "autosave"]
const FORTRESS_ONLY: Array[String] = [
	"locations", "stockpiles", "storage", "building use",
	"job assignment", "mood checks", "applications",
]

static func table() -> Array:
	var rows: Array = []
	for s in TICK_START:
		rows.append({"system": s, "period": 1, "offset": 0,
			"phase": "tick start, before simulation phases",
			"period_status": "tune-flagged", "offset_status": "VERIFY",
			"source": "none quoted from 0.47.05",
			"adventure": "both modes, tick start (tune-flagged)"})
	var cadence_rows: Array = []
	var camera_row: Dictionary = {}
	for r0 in TickPhaseCalendar.CADENCE:
		if str(r0["system"]) == "camera-follow":
			camera_row = r0
		else:
			cadence_rows.append(r0)
	if not camera_row.is_empty():
		cadence_rows.append(camera_row) # camera-follow last every tick
	for r in cadence_rows:
		var sys_name: String = str(r["system"])
		var adv := "no adventure equivalent (fortress only)"
		if sys_name not in FORTRESS_ONLY:
			adv = "same tick count unscaled in adventure ticks (tune-flagged, VRF-14.4-verify-4)"
		var phase := "staggered phase, table order on collision"
		if sys_name == "camera-follow":
			phase = "last, after every simulation phase"
		elif int(r["period"]) == 1:
			phase = "every simulation tick (not graphical frame)"
		rows.append({"system": sys_name, "period": int(r["period"]),
			"offset": int(r["offset"]), "phase": phase,
			"period_status": "tune-flagged", "offset_status": "VERIFY",
			"source": "none quoted from 0.47.05", "adventure": adv})
	return rows

static func row(system: String) -> Dictionary:
	for r in table():
		if str(r["system"]) == system:
			return r
	return {}

# Stored next-fire state: {system: next_fire_absolute_tick}.
static func make_state(start_tick: int) -> Dictionary:
	var st := {}
	for r in table():
		var p: int = int(r["period"]); var o: int = int(r["offset"])
		# Initial seeding only; thereafter never recomputed from mod.
		var t: int = start_tick
		while t % p != o:
			t += 1
		st[str(r["system"])] = t
	return st

## Advance one tick: returns systems firing at p_tick, in table order
## (tick-start first, camera-follow last). Advances stored next-fire
## by period; a loaded state therefore fires exactly once per boundary.
static func fire_tick(state: Dictionary, p_tick: int) -> Array:
	var fired: Array = []
	for r in table():
		var sys_name: String = str(r["system"])
		if int(state.get(sys_name, -1)) == p_tick:
			fired.append(sys_name)
			state[sys_name] = p_tick + int(r["period"])
	return fired

static func serialize_state(state: Dictionary) -> Dictionary:
	return state.duplicate()

static func deserialize_state(data: Dictionary) -> Dictionary:
	var st := {}
	for r in table():
		var sys_name: String = str(r["system"])
		# Missing entry fails closed to far future, never mod-recompute.
		st[sys_name] = int(data.get(sys_name, 1 << 40))
	return st

## Period-change migration: stored next-fire preserved verbatim; the
## new period applies only after that firing (fire_tick adds period
## from the then-current table).
static func migrate_period(state: Dictionary, _system: String,
		_new_period: int) -> Dictionary:
	return state.duplicate()

static func may_delete(referenced_by_job_report_claim_event: bool) -> bool:
	return not referenced_by_job_report_claim_event

## Worst coincident staggered load over one LCM window (1000 ticks)
## and its tick; execution order is table order.
static func worst_collision() -> Dictionary:
	var best_tick := -1; var best: Array = []
	for t in range(1000):
		var here: Array = []
		for r in table():
			if int(r["period"]) > 1 and t % int(r["period"]) == int(r["offset"]):
				here.append(str(r["system"]))
		if here.size() > best.size():
			best = here; best_tick = t
	return {"tick_mod_1000": best_tick, "systems": best,
		"budget_staggered_systems": best.size(),
		"order": "table order; tick-start first, camera-follow last"}

static func validate() -> Array:
	var errs: Array = []
	var seen := {}; var offsets := {}
	for r in table():
		var sys_name: String = str(r["system"])
		if seen.has(sys_name):
			errs.append("dup " + sys_name)
		seen[sys_name] = true
		var p: int = int(r["period"]); var o: int = int(r["offset"])
		if o < 0 or o >= p:
			errs.append("offset range " + sys_name)
		if p > 1:
			var k := "%d:%d" % [p, o]
			if offsets.has(k):
				errs.append("offset collision " + k)
			offsets[k] = sys_name
		if str(r["period_status"]) == "verified-classic" \
				or str(r["source"]).is_empty():
			errs.append("unlabelled source " + sys_name)
	if not row("army movement").has("period"):
		errs.append("army row absent")
	return errs
