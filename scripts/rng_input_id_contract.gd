class_name RngInputIdContract
extends RefCounted

## Prompt 14.16 sole owner: RNG topology ruling, input-queue save
## boundary, ID allocator counters. Order 14 -> 14.15 -> 14.16 -> 14.1.
## Prompt 14.5 cites this ruling; Prompt 42.6 assigns seed streams per
## system and must not re-rule topology; Prompt 26.1 cites macro row.
##
## EXACT-DF EVIDENCE (standing rule): genuine 0.47.05 install files
## checked 2026-12-18: data/init/interface.txt has only
## [BIND:WORLD_PARAM_SEED_RANDOM] / [BIND:WORLD_PARAM_SEED_ENTER];
## no file or capture exposes classic RNG topology, input-queue save
## boundary, or allocator widths. Those are internal/unobservable, so
## interim defaults ship labelled candidate/project-chosen/non-classic
## behind VRF-14.16-* rows, PARTIAL. Nothing here is claimed classic.

const IMPLEMENTATION_ORDER: Array[String] = ["14", "14.15", "14.16", "14.1"]
const INTERIM := "candidate project-chosen non-classic"
const MAX_ID := 2147483647

const OPEN_IDS: Array[String] = [
	"VRF-14.16-rng-topology",
	"VRF-14.16-input-quantisation",
	"VRF-14.16-camera-coalescing",
	"VRF-14.16-macro-playback-boundary",
	"VRF-14.16-allocator-overflow",
	"VRF-14.16-seed-stream-assignment",
]
const DISCHARGED_IDS: Array[String] = []

# Stream table: one row per stream/substream class. Interim topology:
# named streams remain the serialised form, no save migrates, no
# per-entity substreams until ruling lands (14.5 isolation PARTIAL).
# Rendering row is non-simulation, never serialised, never read by sim.
const STREAMS: Array = [
	{"stream_id": "world", "owner": "14.16", "consumers": "worldgen, embark terrain", "serialised": "rng_world {s0,s1,s2,s3,calls} u32x4+u64", "seed_derivation": "world_seed salt 101 splitmix32", "position_field": "calls", "migration": "identity, position preserved"},
	{"stream_id": "creatures", "owner": "14.16", "consumers": "creature creation, movement, work", "serialised": "rng_creatures {s0,s1,s2,s3,calls} u32x4+u64", "seed_derivation": "world_seed salt 202 splitmix32", "position_field": "calls", "migration": "identity, position preserved"},
	{"stream_id": "events", "owner": "14.16", "consumers": "wildlife, migrants, sieges, calendar events", "serialised": "rng_events {s0,s1,s2,s3,calls} u32x4+u64", "seed_derivation": "world_seed salt 303 splitmix32", "position_field": "calls", "migration": "identity, position preserved"},
	{"stream_id": "names", "owner": "14.16", "consumers": "name generation only", "serialised": "rng_names {s0,s1,s2,s3,calls} u32x4+u64", "seed_derivation": "world_seed salt 404 splitmix32", "position_field": "calls", "migration": "identity, position preserved"},
	{"stream_id": "rendering", "owner": "14.16", "consumers": "none: presentation only, no stream exists", "serialised": "never serialised into world state", "seed_derivation": "none", "position_field": "none", "migration": "none"},
]

# Input-queue save boundary, one row per command class.
const INPUT_BOUNDARY: Array = [
	{"class": "simulation_orders", "ruling": "serialised in order, apply after load exactly once", "stored_form": "input_queue entries verbatim", "commit_point": "save commit", "exactly_once": "drained once at first tick boundary after load"},
	{"class": "pause_step_speed", "ruling": "serialised as state, not replayed commands", "stored_form": "time_controls_state", "commit_point": "save commit", "exactly_once": "state restored, zero replay"},
	{"class": "camera_movement", "ruling": "not serialised; camera restores as saved", "stored_form": "camera state only", "commit_point": "save commit", "exactly_once": "queued moves dropped, never replayed"},
	{"class": "menu_navigation", "ruling": "transient, resets on load at fortress main menu", "stored_form": "none", "commit_point": "load", "exactly_once": "dropped"},
	{"class": "macro_playback", "ruling": "serialised identity, position and remaining inputs; resumes, never restarts or loses tail", "stored_form": "macro_playback_state {macro_id, position, remaining}", "commit_point": "save commit", "exactly_once": "remaining inputs applied once in order"},
	{"class": "text_entry", "ruling": "transient, partial entry resets on load at named point", "stored_form": "none", "commit_point": "load", "exactly_once": "dropped"},
]

# Allocator table: every ID class in code, none omitted. One cross-mode
# allocator per class world-wide; per-mode counters forbidden.
const ALLOCATORS: Array = [
	{"class": "creature", "field": "next_creature_id"},
	{"class": "item", "field": "next_item_id"},
	{"class": "job", "field": "next_job_id"},
	{"class": "building", "field": "next_building_id"},
	{"class": "historical_figure", "field": "next_historical_figure_id"},
	{"class": "site", "field": "next_site_id"},
	{"class": "artifact", "field": "next_artifact_id"},
	{"class": "note", "field": "next_note_id"},
	{"class": "route", "field": "next_route_id"},
	{"class": "squad", "field": "next_squad_id"},
	{"class": "uniform", "field": "next_uniform_id"},
	{"class": "burrow", "field": "next_burrow_id"},
	{"class": "zone", "field": "next_zone_id"},
	{"class": "location", "field": "next_location_id"},
	{"class": "work_order", "field": "next_work_order_id"},
	{"class": "macro", "field": "next_macro_id"},
	{"class": "report", "field": "next_report_id"},
	{"class": "report_event", "field": "next_report_event_id"},
	{"class": "mandate", "field": "next_mandate_id"},
	{"class": "petition", "field": "next_petition_id"},
]

static func allocator_field(cls: String) -> String:
	for row in ALLOCATORS:
		if str(row["class"]) == cls:
			return str(row["field"])
	return ""

## Allocate one ID: returns -1 fail-closed at overflow (VRF row open,
## interim never wrap, never reissue). Counter only moves forward.
static func allocate(sim: Object, cls: String) -> int:
	var field := allocator_field(cls)
	if field.is_empty():
		return -1
	var nxt: int = int(sim.get(field))
	if nxt < 1 or nxt > MAX_ID:
		return -1
	sim.set(field, nxt + 1)
	return nxt

static func counter_snapshot(sim: Object) -> Dictionary:
	var out := {}
	for row in ALLOCATORS:
		out[str(row["class"])] = int(sim.get(str(row["field"])))
	return out

## Restore never moves a counter backwards and never below max live ID+1.
static func restore_counter(stored: int, max_live_id: int) -> int:
	return maxi(maxi(stored, max_live_id + 1), 1)

static func classify_input(cmd: Dictionary) -> String:
	var explicit := str(cmd.get("cmd_class", ""))
	if not explicit.is_empty():
		return explicit
	var t := str(cmd.get("type", ""))
	if t in ["pause", "step", "speed", "set_speed", "one_step"]:
		return "pause_step_speed"
	if t.begins_with("camera") or t in ["scroll", "z_up", "z_down"]:
		return "camera_movement"
	if t.begins_with("menu") or t in ["navigate", "select"]:
		return "menu_navigation"
	if t.begins_with("macro"):
		return "macro_playback"
	if t.begins_with("text") or t == "type_char":
		return "text_entry"
	return "simulation_orders"

## Save boundary: only simulation orders and macro playback entries
## serialise, in original order; all other classes dropped per table.
static func serialize_input_queue(queue: Array) -> Array:
	var out: Array = []
	for cmd in queue:
		if cmd is Dictionary:
			var cls := classify_input(cmd)
			if cls == "simulation_orders" or cls == "macro_playback":
				out.append((cmd as Dictionary).duplicate(true))
	return out

static func validate() -> Array:
	var errs: Array = []
	if STREAMS.size() != 5:
		errs.append("streams != 5")
	var seen := {}
	for row in ALLOCATORS:
		if seen.has(str(row["class"])):
			errs.append("duplicate allocator " + str(row["class"]))
		seen[str(row["class"])] = true
	for required in ["creature", "item", "job", "building", "historical_figure", "site", "artifact"]:
		if not seen.has(required):
			errs.append("missing allocator " + required)
	if INPUT_BOUNDARY.size() != 6:
		errs.append("input boundary != 6")
	return errs
