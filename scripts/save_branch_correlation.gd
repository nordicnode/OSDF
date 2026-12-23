class_name SaveBranchCorrelation
extends RefCounted

## Prompt 20.31 sole owner: save-branch
## random-future correlation, identical replay
## or fork-salted divergence. Prompt 20.1 owns
## autosave, backup rotation, compression and
## load exactness, cited and restated none;
## Prompt 20.27 forked world identity and the
## load stream fate of Prompt 20.30 are cited
## and restated none. Stream classes cite
## Prompt 20.30, generator identity cites
## Prompt 1.1, distribution notation cites
## Prompt 1.3, commitment points cite Prompt
## 20.15, and the randomness template cites
## Prompt 70.30, none redefined here.
## Subordinate registers 140.18 and 444.15 are
## cited by label only. Neighbour Prompt 20.30
## is preserved and never re-owned; Prompts
## 20.29 and 20.33 to 20.35 are pruned and
## skipped. Fixture route Prompt 6.14,
## register Prompt 12.17. Owner not yet wired
## into the live save or load loop. No FULL
## claim.
##
## Genuine evidence first (DF2014 older-version
## wiki pages): only 1 concurrent save per
## world is permitted, and going beyond it
## means copying the entire save folder, after
## which playing both copies makes the world
## timeline diverge and merging them back is
## effectively impossible; auto-save runs
## seasonally or yearly and auto-backup keeps
## several copies of the world at different
## times in dated backup folders; world
## directories can be renamed without
## consequence while the game is not running;
## for backups the whole folder is copied,
## never parts of it, and a backup is restored
## by copying the folder back. Seed exchange
## is the other branch route: the 4 seed
## strings plus the full world generation
## parameters regenerate the same world, but
## cannot move events after world generation,
## and history events partly diverge under
## identical seeds. So genuine branching is
## whole-folder copying with timeline
## divergence by play, and no genuine source
## found pins any fork salt, branch marker or
## stream-position change applied when a save
## is copied, restored or rotated in classic
## 0.47.05. Every row below is therefore
## candidate interim, project-chosen and
## non-classic behind the 1 open row
## VRF-20.31-save-branch-correlation, carrying
## the spec row for save-branch correlation.
## Classic silence prints as silence, not a
## guessed salt.
##
## Correlation ruling, printed: 6 branch types
## (autosave rotation, auto-backup, backup
## restore, manual copy, shared import, seed
## regeneration) crossed with 6 stream classes
## citing Prompt 20.30 (worldgen, history,
## simulation subsystem, per-entity,
## presentation, interface), 36 cells, 4
## impossible. For every whole-folder branch,
## simulation subsystem and per-entity stream
## positions inherit identically: no fork
## salt, no derivation from folder name,
## timing or load order, and branching itself
## consumes zero draws, stated in words.
## Identical inputs on 2 branches therefore
## replay identical simulation outcomes, and
## that foreknowledge is stated in player
## terms as a faithful hazard, labelled
## interim, not silently repaired by salting
## and not hidden. Branches diverge only
## because play diverges: different inputs
## draw differently from the same inherited
## position, exactly the timeline divergence
## genuine evidence describes. Restoring a
## backup neither silently replays beyond its
## row nor silently rerolls: the restored
## future is the rowed identical inheritance,
## disclosed in the row feedback. Worldgen
## and history seeds inherit identically with
## position discarded, citing Prompt 20.30.
## Presentation and interface streams inherit
## no position at all: each branch load
## reseeds them only from the named session
## source by the Prompt 20.30 successor
## derivation, so their decorrelation is
## presentation-only and can never move a
## simulation outcome. Seed regeneration is
## not a save branch: worldgen seed plus
## parameters reproduce the world, history
## may partly diverge as genuine evidence
## warns, and simulation, per-entity,
## presentation and interface inheritance are
## impossible because no played save exists
## to inherit from.
##
## Hazard ruling, printed, all 3 repaired as
## unrowed hazards and none faithful-preserved
## by omission: branches replaying identical
## outcomes without a row, fork salt applied
## where identical replay is rowed, and
## correlation differing by branch type
## unrowed. The identical replay itself is
## rowed and its foreknowledge consequence is
## the faithful hazard, printed per row;
## salting it away would be a repair with no
## genuine evidence and is refused by name
## until evidence pins classic behaviour. No
## surface presents an interim distribution
## as classic.

const PROMPT_OWNER := "20.31"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.31-save-branch-correlation"
const VRF_IDS: Array[String] = [VRF_ID]

const BRANCHES: Array[String] = [
	"autosave_rotation", "auto_backup",
	"backup_restore", "manual_copy",
	"shared_import", "seed_regeneration",
]
const CLASSES: Array[String] = [
	"worldgen", "history", "simulation_subsystem",
	"per_entity", "presentation", "interface",
]
const ACTIONS: Array[String] = [
	"branch", "fork_salt", "restore_backup",
	"import_shared", "regenerate_seed",
	"observe", "suppress_display",
]
const ACTORS: Array[String] = [
	"player", "game", "external_tool", "observer",
]
const HAZARDS: Array[String] = [
	"branches_replay_identical_outcomes_without_a_row",
	"fork_salt_applied_where_identical_replay_is_rowed",
	"correlation_differs_by_branch_type_unrowed",
]
const INHERITANCE: Array[String] = [
	"identical",
	"seed identical, position discarded",
	"no position inherited, session successor",
	"impossible",
]
const KINDS: Dictionary = {
	"worldgen": "generation_stream",
	"history": "generation_stream",
	"simulation_subsystem": "simulation_stream",
	"per_entity": "simulation_stream",
	"presentation": "presentation_stream",
	"interface": "presentation_stream",
}
# Whole-folder branches copy the complete save
# record, citing genuine evidence; seed
# regeneration copies no played save at all.
const WHOLE_FOLDER_BRANCHES: Array[String] = [
	"autosave_rotation", "auto_backup",
	"backup_restore", "manual_copy",
	"shared_import",
]

# Branch facts printed into every row of that
# branch: how the branch is made, what the
# player is told, how branches are told apart
# in save lists, and the foreknowledge
# consequence in player terms.
const BRANCH_INFO: Dictionary = {
	"autosave_rotation": {
		"route": "the game writes the seasonal or yearly autosave folder while the original timeline continues, citing host Prompt 20.1 and restating none of it",
		"feedback": "the player is told the autosave is the same world at an earlier moment; loading it replays the same upcoming outcomes for the same orders, and no surface claims it was salted or rerolled",
		"marker": "dated autosave folder name is the only branch marker; no fork-salt marker exists because no salt is applied",
		"foreknowledge": "a player who played past the autosave knows what the autosave branch will do under the same orders; that foreknowledge is the rowed faithful hazard, stated, not repaired",
	},
	"auto_backup": {
		"route": "the game keeps a dated backup copy of the whole save folder at autosave time, citing host Prompt 20.1 and restating none of it",
		"feedback": "the player is told the backup is an exact copy of the world at that moment; restoring it replays the same upcoming outcomes for the same orders",
		"marker": "dated backup folder name is the only branch marker; no fork-salt marker exists because no salt is applied",
		"foreknowledge": "a player who continued the original knows the backup branch future under the same orders; that foreknowledge is the rowed faithful hazard, stated, not repaired",
	},
	"backup_restore": {
		"route": "the player copies a whole backup folder back into the save list, never parts of it, and loads it as the continuing timeline",
		"feedback": "the player is told restoring neither rerolls nor secretly replays beyond this row: the restored future is identical inheritance, so the same orders produce the same outcomes as the first time",
		"marker": "the restored folder keeps its backup name until renamed; no fork-salt marker exists because no salt is applied",
		"foreknowledge": "a player restoring after a disaster knows the upcoming outcomes under the same orders and must change orders, not hope for a reroll; that foreknowledge is the rowed faithful hazard",
	},
	"manual_copy": {
		"route": "the player copies the entire save folder outside the game to go beyond 1 concurrent save per world, and both copies are then playable timelines",
		"feedback": "the player is told both copies start from the identical moment and identical stream positions; the timelines diverge only through different play, and merging them back is not offered",
		"marker": "folder name chosen by the player is the only branch marker, and renaming a folder changes no stream position; no fork-salt marker exists",
		"foreknowledge": "a player who played 1 copy knows the other copy future under the same orders, outcome for outcome; that perfect correlation is the rowed faithful hazard, stated in full",
	},
	"shared_import": {
		"route": "another player whole save folder is copied into this save list, sharing the actual played world rather than only its seeds",
		"feedback": "the player is told the imported world carries its stream positions with it; the same orders replay the same outcomes the sender would have seen",
		"marker": "imported folder name is the only branch marker; no fork-salt marker exists because importing applies no salt",
		"foreknowledge": "the sender knows the imported branch future under the same orders and can spoil or farm it; that foreknowledge is the rowed faithful hazard, stated, not repaired",
	},
	"seed_regeneration": {
		"route": "the 4 seed strings plus the full world generation parameters are exchanged and the world is generated again; no played save folder is copied",
		"feedback": "the player is told regeneration reproduces the generated world but moves no fortress, adventure or other post-generation event, and history may partly diverge",
		"marker": "a regenerated world is a new world in its own folder; no branch or fork-salt marker exists",
		"foreknowledge": "a player who knows the original world knows the regenerated geography; no played-future foreknowledge transfers, because no played stream position exists to inherit",
	},
}

# Stream class facts printed into every row of
# that class, citing Prompt 20.30 stream
# classes and load fate, restating neither.
const CLASS_INFO: Dictionary = {
	"worldgen": {
		"outcome_host": "world shape, biome and site outcomes hosted by world generation, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "the worldgen seed string among the 4 genuine seed strings, copied with the whole save folder or exchanged for regeneration",
		"stream_identity": "worldgen stream identity citing Prompt 20.30; identity is the seed plus parameter set, never a folder name or branch order",
		"roll_moment": "during world generation only, before any branch of a played save can exist",
		"reroll_reseed": "no reroll surface and no fork-salt surface on any branch, stated in words; regeneration from seeds plus parameters is the only replay route",
		"load_fate_interaction": "composes with Prompt 20.30 load fate: seed serialised, position discarded, zero load-time draws, and branching adds no draw of its own",
		"continuity": "seed and parameters inherit identically on every branch; stream position never survives generation end on any branch",
		"streak_variance": "streak bound none beyond the distribution row, stated in words; branching changes no variance and adds no correction",
		"degenerate_extremes": "identical seeds and parameters producing an identical world on every branch is permitted and rowed; a branch producing a different world from identical seeds and parameters is excluded",
		"visible_internal": "seed strings are player-visible and exportable as genuine evidence shows; stream position is internal and never disclosed on any branch",
	},
	"history": {
		"outcome_host": "historical event outcomes during world generation history, hosted by history generation, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "the history seed string among the 4 genuine seed strings, copied with the whole save folder or exchanged for regeneration",
		"stream_identity": "history stream identity citing Prompt 20.30, distinct from the worldgen stream on every branch",
		"roll_moment": "during history generation, and no later; branching a played save rolls no history",
		"reroll_reseed": "no reroll surface and no fork-salt surface on any branch, stated in words; regeneration is the only replay route and genuine evidence warns it may partly diverge",
		"load_fate_interaction": "composes with Prompt 20.30 load fate: seed serialised, position discarded, zero load-time draws, branching draws nothing",
		"continuity": "history seed and recorded history inherit identically on whole-folder branches; regenerated history is re-derived and may partly diverge, rowed as such",
		"streak_variance": "streak bound none beyond the distribution row, stated in words; no branch adds a pity or drought correction",
		"degenerate_extremes": "regenerated history diverging under identical seeds is permitted, matching genuine evidence; a copied branch history changing at copy or load time is excluded",
		"visible_internal": "history seed string is player-visible on export; stream position is internal and never disclosed",
	},
	"simulation_subsystem": {
		"outcome_host": "fortress and adventure simulation outcomes per subsystem, hosted by the simulation, commitment points citing Prompt 20.15, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation; outcome families stay with their owning prompts by citation",
		"seed_source": "derived at world creation from the world seed record, derivation citing Prompt 20.30 and restated none; branching derives nothing new",
		"stream_identity": "1 stream per simulation subsystem, identity printed per subsystem, identical on every branch of the same save",
		"roll_moment": "at the commitment point rowed by Prompt 20.15 for each outcome family, never at branch, copy, restore or load time",
		"reroll_reseed": "no reroll surface, no reseed surface and no fork-salt surface on any branch, stated in words; restoring or copying to reroll an outcome is excluded",
		"load_fate_interaction": "composes with Prompt 20.30 load fate rather than overriding it: position serialised in the copied folder, restored at load with zero load-time draws, branching itself consumes zero draws",
		"continuity": "position inherits identically across autosave rotation, auto-backup, backup restore, manual copy and shared import; branches then advance independently only through play",
		"streak_variance": "streak bound none beyond each outcome row, stated in words; identical inheritance means identical streaks under identical inputs, and no branch adds a streak correction",
		"degenerate_extremes": "2 branches producing identical outcome sequences under identical inputs is permitted and required; divergence by folder name, timing or load order is excluded",
		"visible_internal": "stream position and seed derivation are internal on every branch, never disclosed in save lists or load screens; player-visible odds stay with owning outcome rows",
	},
	"per_entity": {
		"outcome_host": "outcomes rolled per entity, hosted by the entity record and its owning system, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "derived from the world seed record plus entity identity, derivation citing Prompt 20.30 and restated none; branching derives nothing new",
		"stream_identity": "1 stream per entity, identity bound to the entity, identical on every branch, never bound to folder name, list position or branch order",
		"roll_moment": "at the entity outcome commitment point citing Prompt 20.15, never at branch, copy, restore, selection or inspection",
		"reroll_reseed": "no reroll surface, no reseed surface and no fork-salt surface on any branch, stated in words; copying a save cannot reroll an entity fate",
		"load_fate_interaction": "composes with Prompt 20.30 load fate: per-entity position serialised with the entity in the copied folder, restored with zero load-time draws, branching draws nothing",
		"continuity": "position inherits identically on every whole-folder branch and then advances per branch only through that branch play; entity death ends the stream on that branch alone",
		"streak_variance": "streak bound none beyond the outcome row, stated in words; identical inputs give an entity identical streaks on every branch",
		"degenerate_extremes": "the same entity drawing identical values on 2 branches under identical inputs is permitted and required; a namesake or a renamed folder inheriting a different position is excluded",
		"visible_internal": "per-entity position is internal on every branch and never disclosed; look surfaces show outcomes, never future draws",
	},
	"presentation": {
		"outcome_host": "presentation-only variation such as glyph phase, hosted by the renderer, deciding no simulation outcome, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "named session source: the session seed minted at process start, never the world seed record and never a branch or folder name",
		"stream_identity": "presentation stream identity separate from every simulation stream, citing Prompt 20.30, the same identity on every branch",
		"roll_moment": "at presentation time only, when a surface is drawn, never at branch or copy time and never inside a simulation tick phase",
		"reroll_reseed": "reseed surface permitted at each branch load and session start only, from the named session source by the Prompt 20.30 successor derivation; no fork salt is applied to any simulation stream through this surface",
		"load_fate_interaction": "composes with Prompt 20.30 load fate: discarded at save, successor derived at load, zero draws from simulation streams on every branch",
		"continuity": "no position inherits across any branch; each branch load derives its successor from session seed combined with stream identity, printed here, so branches decorrelate in presentation only",
		"streak_variance": "streak bound none, stated in words; presentation synchrony or divergence between branches correlates with no simulation outcome",
		"degenerate_extremes": "identical presentation on 2 branches is permitted by chance; presentation divergence shifting any simulation outcome on any branch is excluded",
		"visible_internal": "presentation variation is visible by design; its seed and position are internal and never disclosed as odds",
	},
	"interface": {
		"outcome_host": "interface-only variation such as menu or cursor presentation, hosted by the interface, deciding no simulation outcome, stream class citing Prompt 20.30",
		"distribution": "family uniform bounded integer, support [0, bound), lower endpoint included, upper endpoint excluded, weights equal and normalised to 1, truncation none, in Prompt 1.3 notation",
		"seed_source": "named session source: the session seed minted at process start, shared with no simulation stream and derived from no folder name",
		"stream_identity": "interface stream identity separate from simulation and presentation streams, citing Prompt 20.30, the same identity on every branch",
		"roll_moment": "at interface interaction time only, including while browsing the save list of branches, never inside a simulation tick phase",
		"reroll_reseed": "reseed surface permitted at each branch load and session start only, from the named session source; browsing branches rerolls interface variation only, never a simulation outcome",
		"load_fate_interaction": "composes with Prompt 20.30 load fate: discarded at save, successor derived at load, zero draws from simulation streams however branches are browsed or ordered",
		"continuity": "no position inherits across any branch; successor derived from session seed combined with stream identity and a load counter, printed here, never from load order as a simulation input",
		"streak_variance": "streak bound none, stated in words; interface streaks on any branch correlate with no simulation outcome",
		"degenerate_extremes": "identical interface variation across branches is permitted by chance; interface activity advancing a simulation position on any branch is excluded",
		"visible_internal": "interface variation is visible by design; its seed and position are internal and never disclosed",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"outcome_host", "distribution", "seed_source",
	"stream_identity", "roll_moment",
	"reroll_reseed", "inheritance",
	"derivation_inputs", "foreknowledge",
	"load_fate_interaction", "continuity",
	"streak_variance", "degenerate_extremes",
	"visible_internal", "feedback", "marker",
]

# Inheritance per branch type crossed with
# stream class, in template vocabulary only.
# Whole-folder branches are uniform across
# branch types, rowed per type so correlation
# differing by branch type is never unrowed.
# Seed regeneration inherits generation seeds
# only; the other 4 classes are impossible.
static func inheritance_of(branch: String,
		stream_class: String) -> String:
	if branch not in BRANCHES \
			or stream_class not in CLASSES:
		return ""
	if branch == "seed_regeneration":
		if kind_of(stream_class) \
				== "generation_stream":
			return "seed identical, position discarded"
		return "impossible"
	match kind_of(stream_class):
		"generation_stream":
			return "seed identical, position discarded"
		"simulation_stream":
			return "identical"
		"presentation_stream":
			return "no position inherited, session successor"
	return ""

static func derivation_of(branch: String,
		stream_class: String) -> String:
	var inheritance := inheritance_of(branch,
		stream_class)
	match inheritance:
		"identical":
			return "derivation inputs none: the serialised position is copied whole with the save folder; folder name, timing and load order are excluded inputs, stated in words, and no fork salt exists"
		"seed identical, position discarded":
			return "derivation inputs are the copied or exchanged seed string plus, for worldgen, the full parameter set; folder name, timing and load order are excluded inputs, stated in words"
		"no position inherited, session successor":
			return "derivation inputs are the named session seed combined with stream identity at branch load, citing Prompt 20.30; folder name, timing and load order are excluded inputs for every simulation outcome"
		"impossible":
			return "impossible: seed regeneration copies no played save, so no position of this class exists to inherit, salt or derive"
	return ""

# Action matrix: stream kind -> action -> actors
# granted. Fork-salting a simulation or
# generation stream is granted to nobody;
# branching itself is the player copying or
# restoring a folder, or the game rotating an
# autosave, never an observer act. Every other
# pair is refused.
const ACTION_MATRIX: Dictionary = {
	"generation_stream": {
		"branch": ["player", "game"],
		"fork_salt": [],
		"restore_backup": ["player"],
		"import_shared": ["player"],
		"regenerate_seed": ["player"],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"simulation_stream": {
		"branch": ["player", "game"],
		"fork_salt": [],
		"restore_backup": ["player"],
		"import_shared": ["player"],
		"regenerate_seed": [],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"presentation_stream": {
		"branch": ["player", "game"],
		"fork_salt": ["game"],
		"restore_backup": ["player"],
		"import_shared": ["player"],
		"regenerate_seed": [],
		"observe": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
}

var branches: Dictionary = {}
var added_rows: Dictionary = {}
var branch_counter: int = 0


static func kind_of(stream_class: String) -> String:
	return str(KINDS.get(stream_class, ""))


## 1 row per branch type crossed with stream
## class. Every row prints the full tuple cited
## from Prompt 70.30 plus inheritance,
## derivation inputs, foreknowledge in player
## terms and the Prompt 20.30 load-fate
## interaction. Impossible rows print
## impossible, never omitted.
static func row(branch: String,
		stream_class: String) -> Dictionary:
	if branch not in BRANCHES \
			or stream_class not in CLASSES:
		return {}
	var out: Dictionary = (CLASS_INFO[stream_class] \
		as Dictionary).duplicate(true)
	var branch_info: Dictionary = BRANCH_INFO[branch]
	out["branch"] = branch
	out["stream_class"] = stream_class
	out["kind"] = kind_of(stream_class)
	out["route"] = str(branch_info["route"])
	out["inheritance"] = inheritance_of(branch,
		stream_class)
	out["possible"] = str(out["inheritance"]) \
		!= "impossible"
	out["derivation_inputs"] = derivation_of(branch,
		stream_class)
	out["foreknowledge"] = str(
		branch_info["foreknowledge"])
	out["feedback"] = str(branch_info["feedback"])
	out["marker"] = str(branch_info["marker"])
	out["branch_draws"] = 0
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	return out


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	var identical := 0
	for branch in BRANCHES:
		for stream_class in CLASSES:
			var r := row(branch, stream_class)
			cells += 1
			if not bool(r["possible"]):
				impossible += 1
			if str(r["inheritance"]) == "identical":
				identical += 1
	return {
		"branches": BRANCHES.size(),
		"classes": CLASSES.size(),
		"cells": cells, "impossible": impossible,
		"identical_cells": identical,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"foreknowledge_faithful_hazard": true,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if BRANCHES.size() != 6 or CLASSES.size() != 6:
		problems.append("census size")
	for branch in BRANCHES:
		for stream_class in CLASSES:
			var r := row(branch, stream_class)
			for field in TUPLE_FIELDS:
				if not r.has(field) \
						or str(r[field]).is_empty():
					problems.append("%s %s missing %s"
						% [branch, stream_class,
						field])
			if str(r["inheritance"]) \
					not in INHERITANCE:
				problems.append("%s %s vocabulary"
					% [branch, stream_class])
			if int(r["branch_draws"]) != 0:
				problems.append("%s %s branch draws"
					% [branch, stream_class])
			# Folder name, timing and load order
			# are excluded derivation inputs in
			# every row, stated in words.
			var derivation := str(
				r["derivation_inputs"])
			if "folder name" not in derivation \
					and "impossible" \
					not in derivation:
				problems.append("%s %s derivation"
					% [branch, stream_class])
	# Whole-folder branches: simulation classes
	# identical on every branch type, uniform
	# correlation rowed per type, never salted.
	for branch in WHOLE_FOLDER_BRANCHES:
		for stream_class in [
				"simulation_subsystem",
				"per_entity"]:
			if inheritance_of(branch,
					stream_class) != "identical":
				problems.append("%s %s inheritance"
					% [branch, stream_class])
	# Seed regeneration inherits generation seeds
	# only; played classes are impossible.
	for stream_class in ["simulation_subsystem",
			"per_entity", "presentation",
			"interface"]:
		if inheritance_of("seed_regeneration",
				stream_class) != "impossible":
			problems.append("seed regeneration %s"
				% stream_class)
	var c := census()
	if int(c["cells"]) != 36 \
			or int(c["impossible"]) != 4 \
			or int(c["identical_cells"]) != 10 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: RNG
	# stream fate 20.30 validates.
	var neighbour = load(
		"res://scripts/rng_stream_fate.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.30 disagrees")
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


## Fixture branch staging only. A staged save is
## a Prompt 20.30 snapshot: stream entries with
## class, seed, state and position as that
## owner serialises them. Branching copies the
## snapshot whole for whole-folder branches,
## consuming zero draws and applying no salt;
## folder name, timing and load order are
## accepted only to prove they change nothing.
func branch_snapshot(snapshot: Dictionary,
		branch: String, folder_name: String = "",
		timing: int = 0, load_order: int = 0) \
		-> Dictionary:
	if branch not in BRANCHES:
		return {"standing": "rejected_unknown_branch"}
	branch_counter += 1
	var copied: Dictionary = {}
	var dropped: Array[String] = []
	for name in snapshot.keys():
		var entry: Dictionary = (
			snapshot[name] as Dictionary) \
			.duplicate(true)
		var stream_class := str(
			entry.get("stream_class", ""))
		var inheritance := inheritance_of(branch,
			stream_class)
		if inheritance == "impossible":
			dropped.append(name)
			continue
		if inheritance == \
				"no position inherited, session successor":
			# Presentation and interface positions
			# never inherit; the branch load
			# derives the session successor.
			entry.erase("state")
			entry.erase("position")
			entry.erase("seed")
			entry["fate"] = \
				"discarded, successor derived"
		copied[name] = entry
	var record := {
		"branch": branch,
		"folder_name": folder_name,
		"timing": timing, "load_order": load_order,
		"snapshot": copied, "dropped": dropped,
		"branch_draws": 0, "salt_applied": false,
	}
	branches[branch_counter] = record
	return {
		"standing": "branch_created",
		"branch_id": branch_counter,
		"branch": branch, "snapshot": copied,
		"dropped": dropped, "branch_draws": 0,
		"salt_applied": false,
	}


## Load a branch snapshot through Prompt 20.30
## load fate, composing with it rather than
## overriding it: simulation positions restore
## identically, presentation and interface
## streams take the session successor.
func load_branch(branch_id: int,
		session_seed: int) -> Dictionary:
	if not branches.has(branch_id):
		return {"standing": "rejected_unknown_branch_id"}
	var fate = load(
		"res://scripts/rng_stream_fate.gd").new()
	var result: Dictionary = fate.load_snapshot(
		branches[branch_id]["snapshot"],
		session_seed, 0)
	result["branch"] = str(
		branches[branch_id]["branch"])
	result["fate_owner"] = fate
	return result


## Fork-salt attempt: refused by name for every
## simulation and generation stream on every
## branch, so identical replay is never salted
## away unrowed. Presentation and interface
## decorrelation is the session successor alone,
## granted to the game from the named source.
func attempt_fork_salt(stream_class: String,
		branch: String, salt: int) -> Dictionary:
	if stream_class not in CLASSES:
		return {"standing": "rejected_unknown_class"}
	if branch not in BRANCHES:
		return {"standing": "rejected_unknown_branch"}
	if kind_of(stream_class) \
			!= "presentation_stream":
		return {
			"standing": "rejected_fork_salt",
			"stream_class": stream_class,
			"branch": branch,
			"inheritance": inheritance_of(branch,
				stream_class),
		}
	return {
		"standing": "session_successor_only",
		"stream_class": stream_class,
		"branch": branch, "salt": salt,
		"simulation_salt_applied": false,
	}


## Compare 2 loaded branches draw for draw on 1
## stream: identical inheritance plus identical
## inputs must replay identical values.
func compare_branches(left, right, name: String,
		bound: int, count: int) -> Dictionary:
	var left_values: Array = left.draw_sequence(
		name, bound, count)["values"]
	var right_values: Array = right.draw_sequence(
		name, bound, count)["values"]
	return {
		"standing": "compared",
		"identical": left_values == right_values,
		"left_values": left_values,
		"right_values": right_values,
	}


## Observe branch records. Display suppression
## hides the listing and never alters a
## position, a snapshot or a correlation row.
func observe(suppressed: bool = false) -> Dictionary:
	var rows: Array[String] = []
	for branch_id in branches.keys():
		var record: Dictionary = branches[branch_id]
		rows.append("%d:%s:%s" % [int(branch_id),
			str(record["branch"]),
			str(record["folder_name"])])
	rows.sort()
	return {"standing": "observed",
		"rows": [] if suppressed else rows,
		"branch_count": branches.size(),
		"suppressed": suppressed,
		"state_unchanged": true}


## Clone carries branch records and added rows;
## the source is untouched by later branches.
func clone_correlation() -> Dictionary:
	var copy = get_script().new()
	copy.branches = branches.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	copy.branch_counter = branch_counter
	return {"standing": "cloned_correlation_carried",
		"copy": copy}


## Later branch row: full tuple accepted,
## incomplete and rival-vocabulary rows refused
## by name, so no consumer mints a private
## correlation vocabulary.
func add_branch_row(branch: String,
		tuple: Dictionary) -> Dictionary:
	if BRANCHES.has(branch) \
			or added_rows.has(branch):
		return {"standing": "rejected_duplicate_branch"}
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
	added_rows[branch] = tuple.duplicate(true)
	return {"standing": "row_added",
		"branch": branch}
