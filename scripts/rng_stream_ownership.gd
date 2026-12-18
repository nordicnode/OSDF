class_name RngStreamOwnership
extends RefCounted

## Prompt 14.5 sole owner: RNG stream ownership, canonical iteration
## order, deterministic tie-breaking. Cites Prompt 14.16 topology
## ruling (named streams world/creatures/events/names salts
## 101/202/303/404 remain the serialised system/world streams);
## this prompt adds per-entity substreams keyed by stable entity ID
## so unrelated entities cannot shift each other's outcomes, and is
## the sole iteration-order owner (Round-18 a-C13).
##
## EXACT-DF EVIDENCE (standing rule): genuine 0.47.05
## data/init/interface.txt exposes only
## [BIND:WORLD_PARAM_SEED_RANDOM] / [BIND:WORLD_PARAM_SEED_ENTER];
## no install file or capture exposes classic RNG topology, stream
## assignment, iteration order or tie-breaking (internal /
## unobservable). Canonical order and substream derivation are
## therefore project-chosen, labelled non-classic, behind
## VRF-14.5-* rows; only outcome equivalence classes are
## classic-facing. Nothing here is claimed classic. No v50 seed
## entry/display, no per-frame reseeding.
##
## Long-span gate is Prompt 14.20 (403,200 ticks) run under 32.3;
## this prompt's season-span hash leg is early, not sufficient.

const INTERIM := "candidate project-chosen non-classic"
const OPEN_IDS: Array[String] = [
	"VRF-14.5-substream-derivation",
	"VRF-14.5-seed-derivation-modes",
	"VRF-14.5-canonical-iteration-order",
	"VRF-14.5-tie-breaking-numeric",
	"VRF-14.5-presentation-isolation",
	"VRF-14.5-long-span-determinism",
]
const DISCHARGED_IDS: Array[String] = []

# Decision ownership: every random decision draws from exactly one
# of entity substream / system stream / world stream. No decision
# draws from whichever stream is nearest.
const DECISION_OWNERS: Array = [
	{"decision": "creature movement/work/mood rolls", "stream": "entity", "key": "creature id"},
	{"decision": "item quality/decoration rolls", "stream": "entity", "key": "item id"},
	{"decision": "job tie choice among equals", "stream": "entity", "key": "job id"},
	{"decision": "wildlife/migrant/siege arrival timing", "stream": "system", "key": "events salt 303"},
	{"decision": "name generation", "stream": "system", "key": "names salt 404"},
	{"decision": "worldgen terrain/history", "stream": "world", "key": "world salt 101"},
	{"decision": "embark terrain", "stream": "world", "key": "world salt 101"},
	{"decision": "rendering visual randomness", "stream": "non-simulation", "key": "never serialised"},
	{"decision": "audio/music order (22.3)", "stream": "non-simulation", "key": "never serialised"},
	{"decision": "UI random (56.4)", "stream": "non-simulation", "key": "never serialised"},
]

# Seed derivation per mode: distinct domain salts, never wall-clock,
# PID, address, path or graphical settings. Player seed only where
# classic exposes it (worldgen parameters); no invented seed entry
# for fortress/adventure/arena.
const MODE_SALTS := {
	"worldgen": 101, "fortress": 202, "adventure": 505,
	"arena": 606, "events": 303, "names": 404,
}
const PLAYER_SEED_MODES: Array[String] = ["worldgen"]

# Canonical tile iteration per system (a-C13): default z,y,x
# row-major; a row states otherwise only with reason. Active-list /
# set membership is a filter over canonical order, never the order.
const TILE_ITERATION: Array = [
	{"system": "fluids", "order": "z,y,x", "reason": "default"},
	{"system": "temperature", "order": "z,y,x", "reason": "default"},
	{"system": "caveins", "order": "z,y,x", "reason": "default"},
	{"system": "fire", "order": "z,y,x", "reason": "default"},
	{"system": "pathing-expansion", "order": "cost,y,x,z", "reason": "A* total order, ties by tile coords"},
	{"system": "stockpile-storage", "order": "z,y,x", "reason": "default"},
]
# Entity iteration: stable entity ID ascending, total and stable.
const ENTITY_ORDER := "stable entity id ascending"

# Tie-breaking: stated deterministic rule per tie class, normally
# stable entity ID; never container order or float noise. Random
# choice among equals draws from the owning entity substream.
const TIE_BREAKS: Array = [
	{"tie": "equal job priority", "rule": "job id ascending"},
	{"tie": "equal path cost", "rule": "tile z,y,x ascending"},
	{"tie": "equal target score", "rule": "target creature id ascending"},
	{"tie": "equal stockpile preference", "rule": "stockpile id ascending"},
	{"tie": "simultaneous arrival", "rule": "creature id ascending"},
	{"tie": "random choice among equals", "rule": "owning entity substream draw"},
]
# Fixed-point quantities (scale stated); outcome decisions use
# integer/fixed-point, never last-bit float comparison.
const FIXED_POINT := {
	"path_cost": 1000, "temperature": 1, "skill_xp": 1,
	"wealth": 1, "speed_budget": 1000,
}

# Complete set of legitimate outcome influences; presentation must
# never change an outcome, draw from a simulation stream, or alter
# iteration order.
const LEGITIMATE_INFLUENCES: Array[String] = [
	"configuration", "raws", "mods", "world seed", "player inputs",
]
const PRESENTATION_NEVER: Array[String] = [
	"graphical cap", "graphical FPS cap", "print mode", "window size",
	"tileset", "colour scheme", "sound settings", "diagnostics",
	"profiling", "frame timing",
]
const NON_SIM_SURFACES: Array[String] = [
	"rendering", "audio/music order (22.3)", "UI random (56.4)",
]

## Per-entity substream: keyed by stable entity ID + decision domain.
## Adding/removing/caging/forbidding an unrelated entity cannot
## renumber or shift survivors: derivation depends only on
## (world_seed, entity_class, entity_id, domain).
static func entity_stream(world_seed: int, entity_class: String,
		entity_id: int, domain: String) -> SeededRng:
	var salt: int = _hash_key(entity_class + ":" + domain) \
		^ (entity_id * 2654435761)
	return SeededRng.new(world_seed, salt & 0x7FFFFFFF)

static func _hash_key(s: String) -> int:
	var h: int = 2166136261
	for i in range(s.length()):
		h = ((h ^ s.unicode_at(i)) * 16777619) & 0xFFFFFFFF
	return h

## Mode stream derivation: same seed -> identical streams in fresh
## processes; modes never collide with worldgen.
static func mode_stream(world_seed: int, mode: String) -> SeededRng:
	return SeededRng.new(world_seed, int(MODE_SALTS.get(mode, 999)))

static func player_seed_allowed(mode: String) -> bool:
	return mode in PLAYER_SEED_MODES

## Canonical entity order: sort copy by stable ID; input container /
## insertion order is outcome-invisible.
static func canonical_entities(entities: Array) -> Array:
	var out: Array = entities.duplicate()
	out.sort_custom(func(a, b): return int(a.get("id", 0)) < int(b.get("id", 0)))
	return out

## Canonical tile order z,y,x over a membership set: membership is
## a filter, insertion order invisible. Tiles are [x,y,z] arrays.
static func canonical_tiles(tiles: Array) -> Array:
	var out: Array = tiles.duplicate()
	out.sort_custom(func(a, b):
		if int(a[2]) != int(b[2]): return int(a[2]) < int(b[2])
		if int(a[1]) != int(b[1]): return int(a[1]) < int(b[1])
		return int(a[0]) < int(b[0]))
	return out

static func tile_order_for(system: String) -> String:
	for row in TILE_ITERATION:
		if str(row["system"]) == system:
			return str(row["order"])
	return "z,y,x"

## Deterministic tie-break: lowest stable ID among equal scores.
static func break_tie(candidates: Array) -> Dictionary:
	var best: Dictionary = {}
	for c in canonical_entities(candidates):
		if best.is_empty() or int(c.get("score", 0)) > int(best.get("score", 0)):
			best = c
	return best

## Fixed-point comparison: quantise before comparing, so last-bit
## float noise can never flip a decision.
static func fixed(value: float, quantity: String) -> int:
	return int(round(value * float(FIXED_POINT.get(quantity, 1))))

static func validate() -> Array:
	var errs: Array = []
	if DECISION_OWNERS.size() != 10:
		errs.append("decision owners != 10")
	var salts := {}
	for mode in MODE_SALTS:
		if salts.has(MODE_SALTS[mode]):
			errs.append("mode salt collision " + mode)
		salts[MODE_SALTS[mode]] = mode
	for row in TILE_ITERATION:
		if str(row["order"]) != "z,y,x" and str(row["reason"]) == "default":
			errs.append("non-default order without reason " + str(row["system"]))
	if TIE_BREAKS.size() != 6:
		errs.append("tie breaks != 6")
	return errs
