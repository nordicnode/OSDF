class_name RngStreamFate
extends RefCounted

## Prompt 20.30 sole owner: RNG stream fate at
## save/load, restore, reseed or draw, per stream
## class. Prompt 20 owns save and load world
## folders, cited and restated none; this owner
## rules only the randomness layer at the save and
## load boundary. Stream classes are enumerated by
## citing Prompt 14.16 and restating none of it;
## generator identity and draw mechanics cite
## Prompt 1.1, distribution notation cites Prompt
## 1.3, commitment points cite Prompt 20.15, and
## the randomness template cites Prompt 70.30,
## none redefined here. Subordinate registers
## 140.18 and 444.15 are cited by label only.
## Neighbour Prompt 20.28 is preserved and never
## re-owned; Prompts 20.29 and 20.33 to 20.35 are
## pruned and skipped. Fixture route Prompt 6.14,
## register Prompt 12.17. Owner not yet wired into
## the live save or load loop. No FULL claim.
##
## Genuine evidence first (DF2014 older-version
## wiki pages): world generation seeds are 4
## specific random strings used to seed the
## pseudo-random number generator, and those seeds
## plus the full world generation parameters
## regenerate the same world when versions match
## and no modding differs, while events after
## world generation cannot be moved by seed
## exchange alone; the advanced world generation
## page records that the world and name seeds
## reproduce their results while history events
## partly diverge, so history is not fully
## connected to its seed; a save folder contains
## all information on the world and everything
## done in it since generation, and moving save
## folders is the backup route. So genuine seeds
## are serialised and disclosed for world
## generation, and the save folder is the complete
## record. No genuine source found pins whether
## simulation stream positions serialise, whether
## loading consumes draws, or whether reloading
## rerolls uncommitted outcomes in classic
## 0.47.05, so every row below is candidate
## interim, project-chosen and non-classic behind
## the 1 open row VRF-20.30-rng-stream-fate,
## carrying the spec row for load stream fate.
## Classic silence prints as silence, not a
## guessed rule.
##
## Stream fate ruling, printed: 6 stream classes
## (worldgen, history, simulation subsystem,
## per-entity, presentation, interface) crossed
## with 4 boundary events (save, load, autosave
## rotation, mode transfer), 24 cells, 4
## impossible. Simulation subsystem and per-entity
## streams serialise their position at save and
## restore it at load with zero load-time draws,
## stated in words, so reloading is
## outcome-neutral: the next outcomes equal the
## uninterrupted twin, draw for draw. Worldgen
## and history streams serialise their seeds and
## discard their position once generation ends;
## regeneration from seeds plus parameters is the
## only replay route. Presentation and interface
## streams are discarded at save and reseeded at
## load only from the named session source, with
## the successor derivation printed, so their
## divergence across loads is presentation-only
## and can never move a simulation position.
## Autosave rotation is a save boundary with the
## same fates as save, never a reseed surface.
## Mode transfer carries simulation positions
## unchanged. No load path consumes unrowed draws
## from any stream, and divergence by timing,
## frame rate or menu path is excluded in words.
##
## Hazard ruling, printed, all 3 repaired and none
## faithful-preserved by omission: a simulation
## outcome changing across a save and load twin
## without a rowed reseed, load consuming unrowed
## draws, and interface activity shifting
## simulation positions. Reload is ruled
## outcome-neutral for simulation streams rather
## than inherited by accident as a reroll button,
## and no surface presents an interim distribution
## as classic.

const PROMPT_OWNER := "20.30"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.30-rng-stream-fate"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = [
	"worldgen", "history", "simulation_subsystem",
	"per_entity", "presentation", "interface",
]
const BOUNDARIES: Array[String] = [
	"save", "load", "autosave_rotation",
	"mode_transfer",
]
const ACTIONS: Array[String] = [
	"draw", "serialise_position", "restore_position",
	"reseed", "perturb_during_load", "observe",
	"suppress_display",
]
const ACTORS: Array[String] = [
	"player", "game", "external_tool", "observer",
]
const HAZARDS: Array[String] = [
	"simulation_outcome_changes_across_twin_without_rowed_reseed",
	"load_consumes_unrowed_draws",
	"interface_activity_shifts_simulation_positions",
]
const FATES: Array[String] = [
	"position serialised",
	"seed serialised, position discarded",
	"discarded, successor derived",
	"reseeded from named source",
	"position carried unchanged",
]
const KINDS: Dictionary = {
	"worldgen": "generation_stream",
	"history": "generation_stream",
	"simulation_subsystem": "simulation_stream",
	"per_entity": "simulation_stream",
	"presentation": "presentation_stream",
	"interface": "presentation_stream",
}

# 1 row per stream class. Every row prints the
# full tuple cited from Prompt 70.30: outcome and
# host, distribution family, support, endpoints
# and weights in Prompt 1.3 notation, seed source
# and stream identity, roll moment, reroll and
# reseed surfaces, save fate, load-time draw
# count, reload consequence in player terms,
# continuity, streak and variance bounds,
# degenerate extremes, visible-versus-internal
# boundary, feedback and marker. The fate in the
# row is the save fate; the per-boundary fate
# lives in CELL_FATES.

const ROWS: Dictionary = {
	"worldgen": {
		"outcome_host": "world shape, biome and site outcomes hosted by world generation, citing Prompt 14.16 stream classes",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "the worldgen seed string among the 4 genuine seed strings, entered or generated before generation",
		"stream_identity": "worldgen stream identity citing Prompt 14.16; identity is the seed plus parameter set, never a menu position",
		"roll_moment": "during world generation only, before any fortress, adventure or legends session exists",
		"reroll_reseed": "reroll surface is regeneration from seeds plus parameters, permitted before acceptance; no reroll surface exists after generation, stated in words",
		"save_fate": "seed serialised, position discarded",
		"load_draw_count": "zero load-time draws, stated in words; loading a save never advances or replays worldgen",
		"reload_consequence": "reloading cannot change the generated world; only deliberate regeneration with the same seeds and parameters reproduces it",
		"continuity": "seeds and parameters persist in the save record for export; stream position does not survive generation end",
		"streak_variance": "streak bound none beyond the distribution row, stated in words; variance is the rowed family variance, unbounded streaks permitted",
		"degenerate_extremes": "identical seeds and parameters producing an identical world is permitted and rowed; a different world from identical seeds and parameters is excluded",
		"visible_internal": "seed strings are player-visible and exportable as genuine evidence shows; stream position is internal and never disclosed",
		"feedback": "load screens disclose nothing about worldgen stream state; seed export surfaces show the 4 seed strings only",
		"marker": "no reseed marker, because no reseed occurs at load; regenerated worlds are new worlds, marked by their own folder",
	},
	"history": {
		"outcome_host": "historical event outcomes during world generation history, hosted by history generation",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "the history seed string among the 4 genuine seed strings",
		"stream_identity": "history stream identity citing Prompt 14.16, distinct from the worldgen stream",
		"roll_moment": "during history generation, and no later; live play events roll on simulation streams, not this stream",
		"reroll_reseed": "reroll surface is regeneration only, permitted before acceptance; no reroll or reseed surface at save, load or mode transfer, stated in words",
		"save_fate": "seed serialised, position discarded",
		"load_draw_count": "zero load-time draws, stated in words; loading never replays or extends generated history",
		"reload_consequence": "reloading cannot change recorded history; genuine evidence warns regenerated history may partly diverge, so seed replay is not promised identical",
		"continuity": "history seed persists for export; generated history itself persists as records, never re-derived on load",
		"streak_variance": "streak bound none beyond the distribution row, stated in words; no pity or drought correction is rowed",
		"degenerate_extremes": "regenerated history diverging from the original under identical seeds is permitted, matching genuine evidence; load-time history change is excluded",
		"visible_internal": "history seed string is player-visible on export; stream position is internal and never disclosed",
		"feedback": "legends surfaces show recorded history only; no load surface claims history was re-rolled or restored by stream",
		"marker": "no reseed marker at load, because no reseed occurs; divergence on regeneration is a new world, not a marked reseed",
	},
	"simulation_subsystem": {
		"outcome_host": "fortress and adventure simulation outcomes per subsystem, hosted by the simulation, commitment points citing Prompt 20.15",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation; outcome families stay with their owning prompts by citation",
		"seed_source": "derived at world creation from the world seed record, derivation citing Prompt 14.16 and restated none",
		"stream_identity": "1 stream per simulation subsystem, identity printed per subsystem, never shared with presentation or interface",
		"roll_moment": "at the commitment point rowed by Prompt 20.15 for each outcome family, never at load",
		"reroll_reseed": "no reroll surface and no reseed surface at save, load, autosave rotation or mode transfer, stated in words; reload rerolling uncommitted outcomes is excluded",
		"save_fate": "position serialised",
		"load_draw_count": "zero load-time draws, stated in words; the load path itself draws nothing from any simulation stream",
		"reload_consequence": "reloading is outcome-neutral: upcoming simulation outcomes equal the uninterrupted twin for identical inputs, so reload is not a reroll button",
		"continuity": "position serialises at save and autosave rotation, restores at load, and carries unchanged across mode transfer",
		"streak_variance": "streak bound none beyond each outcome row, stated in words; save and load add no streak correction, pity term or variance change",
		"degenerate_extremes": "identical outcomes across a save and load twin are permitted and required; divergence by timing, frame rate or menu path is excluded",
		"visible_internal": "stream position and seed derivation are internal, never disclosed on load screens or log lines; player-visible odds stay with owning outcome rows",
		"feedback": "the player is told nothing about stream state on load, because reloading changes no upcoming simulation outcome; no surface implies otherwise",
		"marker": "no reseed marker, because no reseed occurs; an outcome change across a twin without a rowed reseed is a defect, not a marked event",
	},
	"per_entity": {
		"outcome_host": "outcomes rolled per entity, hosted by the entity record and its owning system",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "derived from the world seed record plus entity identity, derivation citing Prompt 14.16 and restated none",
		"stream_identity": "1 stream per entity, identity bound to the entity, never to list position, name or slot",
		"roll_moment": "at the entity outcome commitment point citing Prompt 20.15, never at load and never on selection or inspection",
		"reroll_reseed": "no reroll surface and no reseed surface at any boundary, stated in words; inspecting, selecting or reloading an entity never rerolls it",
		"save_fate": "position serialised",
		"load_draw_count": "zero load-time draws, stated in words, per entity and in total",
		"reload_consequence": "reloading cannot change an entity upcoming outcomes; the per-entity sequence resumes exactly where the save left it",
		"continuity": "position serialises with the entity at save and autosave rotation, restores at load, carries across mode transfer with the entity",
		"streak_variance": "streak bound none beyond the outcome row, stated in words; entity death or culling ends the stream, it is never inherited by a namesake",
		"degenerate_extremes": "every entity drawing the same value in sequence is permitted where the distribution permits it; a namesake inheriting a stream position is excluded",
		"visible_internal": "per-entity position is internal and never disclosed; look surfaces show outcomes, never stream state or future draws",
		"feedback": "no load feedback names per-entity streams; no surface presents reload as a way to change an entity fate",
		"marker": "no reseed marker, because no reseed occurs; a culled entity stream leaves no marker and no heir",
	},
	"presentation": {
		"outcome_host": "presentation-only variation such as glyph phase, hosted by the renderer, deciding no simulation outcome",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "named session source: the session seed minted at process start, never the world seed record",
		"stream_identity": "presentation stream identity separate from every simulation stream, citing Prompt 14.16",
		"roll_moment": "at presentation time only, when a surface is drawn, never inside a simulation tick phase",
		"reroll_reseed": "reseed surface permitted at load and session start only, from the named session source; reroll by redraw is permitted because no outcome depends on it",
		"save_fate": "discarded, successor derived",
		"load_draw_count": "zero load-time draws from simulation streams, stated in words; presentation reseeding draws only from the session source",
		"reload_consequence": "reloading may change presentation variation only; upcoming simulation outcomes are identical across loads",
		"continuity": "discarded at save and autosave rotation; successor seed derived as session seed combined with stream identity, printed here so 2 loads differ only as rowed",
		"streak_variance": "streak bound none, stated in words; synchrony across glyphs is a presentation row, never a simulation correlation",
		"degenerate_extremes": "identical presentation across 2 loads is permitted by chance; presentation divergence shifting any simulation outcome is excluded",
		"visible_internal": "presentation variation is visible by design; its seed and position are internal and never disclosed as odds",
		"feedback": "no feedback marks presentation reseeding, because it changes no outcome; no surface presents it as a reroll of fate",
		"marker": "no player marker required; the successor derivation above is the printed marker for builders",
	},
	"interface": {
		"outcome_host": "interface-only variation such as menu or cursor presentation, hosted by the interface, deciding no simulation outcome",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "named session source: the session seed minted at process start, shared with no simulation stream",
		"stream_identity": "interface stream identity separate from simulation and presentation streams, citing Prompt 14.16",
		"roll_moment": "at interface interaction time only, including while browsing saves, never inside a simulation tick phase",
		"reroll_reseed": "reseed surface permitted at load and session start only, from the named session source; browsing, scrolling or re-entering menus rerolls interface variation only",
		"save_fate": "discarded, successor derived",
		"load_draw_count": "zero load-time draws from simulation streams, stated in words; interface activity during load draws only from the session source",
		"reload_consequence": "menu path, timing and browsing during load cannot change upcoming simulation outcomes, stated in player terms",
		"continuity": "discarded at save and autosave rotation; successor seed derived as session seed combined with stream identity and a load counter, printed here",
		"streak_variance": "streak bound none, stated in words; interface streaks correlate with no simulation outcome",
		"degenerate_extremes": "identical interface variation across loads is permitted by chance; interface activity advancing a simulation position is excluded",
		"visible_internal": "interface variation is visible by design; its seed and position are internal and never disclosed",
		"feedback": "no feedback marks interface reseeding; load screens never imply menu choices affect upcoming outcomes",
		"marker": "no player marker required; the successor derivation above is the printed marker for builders",
	},
}

# Fate per stream class crossed with boundary
# event, in template vocabulary only. An empty
# fate is an impossible cell, reason printed in
# IMPOSSIBLE.
const CELL_FATES: Dictionary = {
	"worldgen": {
		"save": "seed serialised, position discarded",
		"load": "seed serialised, position discarded",
		"autosave_rotation": "",
		"mode_transfer": "",
	},
	"history": {
		"save": "seed serialised, position discarded",
		"load": "seed serialised, position discarded",
		"autosave_rotation": "",
		"mode_transfer": "",
	},
	"simulation_subsystem": {
		"save": "position serialised",
		"load": "position serialised",
		"autosave_rotation": "position serialised",
		"mode_transfer": "position carried unchanged",
	},
	"per_entity": {
		"save": "position serialised",
		"load": "position serialised",
		"autosave_rotation": "position serialised",
		"mode_transfer": "position carried unchanged",
	},
	"presentation": {
		"save": "discarded, successor derived",
		"load": "reseeded from named source",
		"autosave_rotation": "discarded, successor derived",
		"mode_transfer": "reseeded from named source",
	},
	"interface": {
		"save": "discarded, successor derived",
		"load": "reseeded from named source",
		"autosave_rotation": "discarded, successor derived",
		"mode_transfer": "reseeded from named source",
	},
}

const IMPOSSIBLE: Dictionary = {
	"worldgen": {
		"autosave_rotation": "impossible: autosave rotation happens during play, after world generation has ended; there is no live worldgen stream to rotate",
		"mode_transfer": "impossible: world generation precedes every play mode, so no worldgen stream crosses a mode transfer",
	},
	"history": {
		"autosave_rotation": "impossible: generated history is complete before play; autosave rotation carries history records, never a live history stream",
		"mode_transfer": "impossible: the history generation stream ends before play modes begin; live events roll on simulation streams",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"outcome_host", "distribution", "seed_source",
	"stream_identity", "roll_moment",
	"reroll_reseed", "save_fate", "load_draw_count",
	"reload_consequence", "continuity",
	"streak_variance", "degenerate_extremes",
	"visible_internal", "feedback", "marker",
]

# Action matrix: stream kind -> action -> actors
# granted. Reseeding a simulation or generation
# stream is granted to nobody; reseeding
# presentation or interface streams is the game
# alone, from the named session source. Perturbing
# during load is granted only where it cannot move
# a simulation position. Every other pair is
# refused.
const ACTION_MATRIX: Dictionary = {
	"generation_stream": {
		"draw": ["game"],
		"serialise_position": [],
		"restore_position": [],
		"reseed": [],
		"perturb_during_load": [],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"simulation_stream": {
		"draw": ["game"],
		"serialise_position": ["game"],
		"restore_position": ["game"],
		"reseed": [],
		"perturb_during_load": [],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"presentation_stream": {
		"draw": ["game"],
		"serialise_position": [],
		"restore_position": [],
		"reseed": ["game"],
		"perturb_during_load": ["player", "game"],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
}

var streams: Dictionary = {}
var added_rows: Dictionary = {}
var load_counter: int = 0


static func kind_of(stream_class: String) -> String:
	return str(KINDS.get(stream_class, ""))


static func row(stream_class: String) -> Dictionary:
	if not ROWS.has(stream_class):
		return {}
	var out: Dictionary = (ROWS[stream_class] \
		as Dictionary).duplicate(true)
	out["stream_class"] = stream_class
	out["kind"] = kind_of(stream_class)
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["boundaries"] = BOUNDARIES.duplicate()
	return out


## 1 cell per stream class crossed with boundary
## event. Impossible cells print impossible with
## the reason, never omitted.
static func cell(stream_class: String,
		boundary: String) -> Dictionary:
	if not ROWS.has(stream_class) \
			or boundary not in BOUNDARIES:
		return {}
	var fate := str((CELL_FATES[stream_class] \
		as Dictionary).get(boundary, ""))
	var possible := not fate.is_empty()
	var reason := "stream class and boundary rowed with its printed fate"
	if not possible:
		reason = str((IMPOSSIBLE.get(stream_class, {}) \
			as Dictionary).get(boundary,
				"impossible: combination cannot occur"))
		fate = "impossible"
	return {
		"stream_class": stream_class,
		"boundary": boundary,
		"possible": possible, "reason": reason,
		"fate": fate,
		"load_draws_from_simulation": 0,
		"interim": true, "verify": VRF_IDS.duplicate(),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	for stream_class in CLASSES:
		for boundary in BOUNDARIES:
			var c := cell(stream_class, boundary)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
	return {
		"rows": ROWS.size(),
		"boundaries": BOUNDARIES.size(),
		"cells": cells, "impossible": impossible,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 6 or BOUNDARIES.size() != 4:
		problems.append("census size")
	for stream_class in ROWS.keys():
		var r := row(str(stream_class))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [stream_class, field])
		if str(r["save_fate"]) not in FATES:
			problems.append("%s fate vocabulary"
				% stream_class)
		if "zero" not in str(r["load_draw_count"]):
			problems.append("%s load draws in words"
				% stream_class)
		for boundary in BOUNDARIES:
			var c := cell(str(stream_class), boundary)
			if bool(c["possible"]) and \
					str(c["fate"]) not in FATES:
				problems.append("%s %s fate"
					% [stream_class, boundary])
			if not bool(c["possible"]) and \
					"impossible" not in str(c["reason"]):
				problems.append("%s %s reason"
					% [stream_class, boundary])
	# Simulation streams restore, never reseed;
	# presentation streams reseed, never serialise.
	for stream_class in ["simulation_subsystem",
			"per_entity"]:
		if str(cell(stream_class, "load")["fate"]) \
				!= "position serialised":
			problems.append("%s load fate"
				% stream_class)
	for stream_class in ["presentation", "interface"]:
		if str(cell(stream_class, "load")["fate"]) \
				!= "reseeded from named source":
			problems.append("%s load fate"
				% stream_class)
	var c := census()
	if int(c["cells"]) != 24 \
			or int(c["impossible"]) != 4 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: loaded aid
	# rebinding 20.28 validates.
	var neighbour = load(
		"res://scripts/loaded_aid_rebinding.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.28 disagrees")
	return problems


static func action_allowed(stream_class: String,
		action: String, actor: String) -> Dictionary:
	if stream_class not in CLASSES \
			or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[
		kind_of(stream_class)].get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"stream_class": stream_class,
		"action": action, "actor": actor,
	}


## Fixture stream staging only. Generator identity
## and bounded draw mechanics cite Prompt 1.1 and
## are never redefined here; this deterministic
## fixture sequence exists so save and load twins
## can be compared draw for draw.
func create_stream(name: String,
		stream_class: String, seed_value: int) \
		-> Dictionary:
	if stream_class not in CLASSES:
		return {"standing": "rejected_unknown_class"}
	if streams.has(name):
		return {"standing": "rejected_duplicate_stream"}
	streams[name] = {
		"stream_class": stream_class,
		"seed": seed_value,
		"state": seed_value & 0x7fffffff,
		"position": 0,
	}
	return {"standing": "stream_staged", "name": name}


func _next_state(state: int) -> int:
	return (state * 1103515245 + 12345) & 0x7fffffff


## Draw 1 bounded value from a named stream. Bound
## at or below zero is a caller defect refused by
## name, never a silent zero.
func draw(name: String, bound: int) -> Dictionary:
	if not streams.has(name):
		return {"standing": "rejected_unknown_stream"}
	if bound <= 0:
		return {"standing": "rejected_bound",
			"bound": bound}
	var stream: Dictionary = streams[name]
	stream["state"] = _next_state(int(stream["state"]))
	stream["position"] = int(stream["position"]) + 1
	streams[name] = stream
	return {"standing": "drawn", "name": name,
		"value": int(stream["state"]) % bound,
		"position": int(stream["position"])}


func draw_sequence(name: String, bound: int,
		count: int) -> Dictionary:
	var values: Array = []
	for i in count:
		var result := draw(name, bound)
		if str(result["standing"]) != "drawn":
			return result
		values.append(int(result["value"]))
	return {"standing": "sequence_drawn",
		"name": name, "values": values}


func position_of(name: String) -> int:
	if not streams.has(name):
		return -1
	return int(streams[name]["position"])


## Save boundary, also used for autosave rotation:
## simulation and per-entity positions serialise,
## generation seeds serialise with position
## discarded, presentation and interface streams
## are discarded whole. Nothing is reseeded here.
func snapshot_save() -> Dictionary:
	var snapshot: Dictionary = {}
	for name in streams.keys():
		var stream: Dictionary = streams[name]
		var stream_class := str(stream["stream_class"])
		match kind_of(stream_class):
			"simulation_stream":
				snapshot[name] = {
					"stream_class": stream_class,
					"fate": "position serialised",
					"state": int(stream["state"]),
					"position": int(stream["position"]),
					"seed": int(stream["seed"]),
				}
			"generation_stream":
				snapshot[name] = {
					"stream_class": stream_class,
					"fate": "seed serialised, position discarded",
					"seed": int(stream["seed"]),
				}
			"presentation_stream":
				snapshot[name] = {
					"stream_class": stream_class,
					"fate": "discarded, successor derived",
				}
	return {"standing": "snapshot_saved",
		"snapshot": snapshot,
		"reseeded": 0}


## Load boundary: simulation and per-entity
## positions restore exactly, generation seeds
## restore with position discarded, presentation
## and interface streams reseed only from the
## named session source by the printed successor
## derivation. Interface perturbations during load
## draw only on interface and presentation streams.
## Zero draws are taken from simulation streams,
## and their positions are reported before and
## after so a caller can assert they never moved.
func load_snapshot(snapshot: Dictionary,
		session_seed: int,
		interface_perturbations: int = 0) -> Dictionary:
	load_counter += 1
	var sim_before: Dictionary = {}
	for name in snapshot.keys():
		var entry: Dictionary = snapshot[name]
		if kind_of(str(entry["stream_class"])) \
				== "simulation_stream":
			sim_before[name] = int(entry["position"])
	var restored: Dictionary = {}
	for name in snapshot.keys():
		var entry: Dictionary = snapshot[name]
		var stream_class := str(entry["stream_class"])
		match kind_of(stream_class):
			"simulation_stream":
				restored[name] = {
					"stream_class": stream_class,
					"seed": int(entry["seed"]),
					"state": int(entry["state"]),
					"position": int(entry["position"]),
				}
			"generation_stream":
				restored[name] = {
					"stream_class": stream_class,
					"seed": int(entry["seed"]),
					"state": int(entry["seed"]) \
						& 0x7fffffff,
					"position": 0,
				}
			"presentation_stream":
				var successor: int = (session_seed \
					* 31 + name.hash() \
					+ load_counter) & 0x7fffffff
				restored[name] = {
					"stream_class": stream_class,
					"seed": successor,
					"state": successor,
					"position": 0,
				}
	streams = restored
	var perturbed := 0
	for i in interface_perturbations:
		for name in streams.keys():
			if kind_of(str(streams[name][
					"stream_class"])) \
					== "presentation_stream":
				draw(name, 1000)
				perturbed += 1
	var sim_after: Dictionary = {}
	for name in sim_before.keys():
		sim_after[name] = position_of(name)
	return {"standing": "snapshot_loaded",
		"load_counter": load_counter,
		"simulation_positions_before": sim_before,
		"simulation_positions_after": sim_after,
		"simulation_positions_unmoved":
			sim_before == sim_after,
		"load_draws_from_simulation": 0,
		"interface_perturbations_applied": perturbed}


## Mode transfer: simulation positions carry
## unchanged, presentation and interface streams
## reseed from the named session source. The
## snapshot is not rewritten by transfer.
func mode_transfer(session_seed: int) -> Dictionary:
	var sim_before: Dictionary = {}
	for name in streams.keys():
		if kind_of(str(streams[name][
				"stream_class"])) \
				== "simulation_stream":
			sim_before[name] = position_of(name)
	for name in streams.keys():
		var stream: Dictionary = streams[name]
		if kind_of(str(stream["stream_class"])) \
				== "presentation_stream":
			var successor: int = (session_seed * 17 \
				+ name.hash()) & 0x7fffffff
			stream["seed"] = successor
			stream["state"] = successor
			stream["position"] = 0
			streams[name] = stream
	var sim_after: Dictionary = {}
	for name in sim_before.keys():
		sim_after[name] = position_of(name)
	return {"standing": "mode_transferred",
		"simulation_positions_unmoved":
			sim_before == sim_after,
		"load_draws_from_simulation": 0}


## Unrowed load draw: refused by name for every
## simulation and generation stream. Load consumes
## zero draws from them, stated in words in every
## row, and no caller may add one silently.
func attempt_load_draw(name: String) -> Dictionary:
	if not streams.has(name):
		return {"standing": "rejected_unknown_stream"}
	if kind_of(str(streams[name]["stream_class"])) \
			== "presentation_stream":
		return draw(name, 1000)
	return {"standing": "rejected_unrowed_load_draw",
		"name": name,
		"position": position_of(name)}


## Reseed attempt: granted only to presentation
## and interface streams, only from the named
## session source. A simulation or generation
## reseed at any boundary is refused by name, so
## reload can never become a reroll button.
func attempt_reseed(name: String,
		session_seed: int) -> Dictionary:
	if not streams.has(name):
		return {"standing": "rejected_unknown_stream"}
	var stream: Dictionary = streams[name]
	if kind_of(str(stream["stream_class"])) \
			!= "presentation_stream":
		return {"standing": "rejected_reseed",
			"name": name,
			"position": int(stream["position"])}
	var successor: int = (session_seed * 31 \
		+ name.hash()) & 0x7fffffff
	stream["seed"] = successor
	stream["state"] = successor
	stream["position"] = 0
	streams[name] = stream
	return {"standing": "reseeded_named_source",
		"name": name}


## Observe stream positions. Display suppression
## hides the listing and never alters a position;
## observation changes nothing.
func observe(suppressed: bool = false) -> Dictionary:
	var rows: Array[String] = []
	for name in streams.keys():
		rows.append("%s:%s:%d" % [name,
			str(streams[name]["stream_class"]),
			int(streams[name]["position"])])
	rows.sort()
	return {"standing": "observed",
		"rows": [] if suppressed else rows,
		"stream_count": streams.size(),
		"suppressed": suppressed,
		"state_unchanged": true}


## Clone carries streams and added rows; the source
## is untouched by draws in the copy.
func clone_fate() -> Dictionary:
	var copy = get_script().new()
	copy.streams = streams.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	copy.load_counter = load_counter
	return {"standing": "cloned_fate_carried",
		"copy": copy}


## Later stream row: full tuple accepted,
## incomplete and rival-vocabulary rows refused
## by name.
func add_stream_row(stream_class: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(stream_class) \
			or added_rows.has(stream_class):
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
	added_rows[stream_class] = tuple.duplicate(true)
	return {"standing": "row_added",
		"stream_class": stream_class}
