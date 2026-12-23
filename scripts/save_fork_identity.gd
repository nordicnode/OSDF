class_name SaveForkIdentity
extends RefCounted

## Prompt 20.27 sole owner: copied and restored save
## folders fork world identity. Prompt 20.2 owns
## autosave slots, AUTOBACKUP and save-folder naming,
## cited and restated none. Identity tuple fields are
## cited from Prompt 70.29 and never redefined here;
## subordinate registers 140.17 and 444.14 are cited
## by label only. World-instance ID is distinct from
## world ID citing Prompt 32.10, allocator citing
## Prompt 14.16. Neighbour Prompt 20.26 measurement
## is preserved and never re-owned; Prompt 20.25 and
## Prompt 20.29 are pruned and skipped. Fixture route
## Prompt 6.14, register Prompt 12.17. Owner not yet
## wired into the live save loop. No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): only 1 concurrent save per world is
## permitted in fortress or adventurer mode, and going
## beyond that means copying the entire save folder,
## with playing both copies diverging the timeline and
## merging them back effectively impossible. Autobackup
## copies saves so several copies of a world at
## different times exist, backup folders are named
## region number, year, month and day, world folders
## can be renamed without consequence while the game
## is not running and renaming does not change the
## actual name of the world, backups copy the whole
## folder and never parts of it, and restoring a
## backup saves back to the directory that was loaded
## rather than the original folder. No genuine source
## found pins a fork marker, an allocator epoch rule
## or an external reference binding for copied saves,
## so every row below is candidate interim, project-
## chosen and non-classic behind the 1 open row
## VRF-20.27-save-fork-identity, carrying the spec row
## for identity. Classic silence prints as silence,
## not a guessed rule.
##
## Identity ruling, printed: 5 copy and restore routes
## (manual folder copy, AUTOBACKUP restore, autosave
## load, imported save folder, folder rename load)
## crossed with 6 external reference classes (macro,
## movie, note, export, bug report, second fortress),
## 30 cells, 2 impossible. A copy, restore or import
## mints a world-instance fork marker distinct from
## the world ID, bumps the allocator epoch by 1 while
## its value rewinds to the copied value, and every
## reference minted or exported afterwards carries
## world, instance, epoch, entity class and entity ID
## so the same numeric ID in 2 forks never compares
## equal. Autosave load and rename mint no marker:
## identity follows unchanged. A reference from
## another fork prints fork ambiguity and never
## resolves by name, position or index to a lookalike.
## Copying outside the game is detected on load when
## 2 folders claim 1 instance marker; a copy that is
## never loaded, or whose marker was stripped, is
## undetectable and its unmarked references print as
## legacy ambiguous, never as live in either fork.
##
## Hazard ruling, printed, all 3 repaired and none
## faithful-preserved by omission: 2 divergent saves
## whose exports or macros are indistinguishable, an
## allocator rewind reissuing an ID used in the
## abandoned fork without an epoch distinction, and
## restore silently merging references from both
## forks. The world list prints folder, world name
## and fork marker together so forks are told apart
## before loading, and a restored backup carries its
## new marker from its first save onwards.

const PROMPT_OWNER := "20.27"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.27-save-fork-identity"
const VRF_IDS: Array[String] = [VRF_ID]

const ROUTES: Array[String] = [
	"manual_folder_copy", "autobackup_restore",
	"autosave_load", "imported_save_folder",
	"folder_rename_load",
]
const REFERENCES: Array[String] = [
	"macro", "movie", "note", "export",
	"bug_report", "second_fortress",
]
const ACTIONS: Array[String] = [
	"copy_save", "restore_backup", "export_reference",
	"resolve_reference", "observe_forks",
	"suppress_display",
]
const ACTORS: Array[String] = [
	"player", "game", "external_tool", "observer",
]
const HAZARDS: Array[String] = [
	"divergent_exports_indistinguishable",
	"allocator_rewind_reissues_id_without_epoch",
	"restore_silently_merges_both_forks",
]
const FATES: Array[String] = [
	"follow", "fork", "re-point", "tombstone",
	"drop with notice",
]

# 1 row per route. Every row prints the full tuple
# cited from Prompt 70.29: entity class, identity
# key form, transition, heir or successor rule,
# reference class, fate, ID reuse and epoch rule,
# stale-reference presentation and verify row, plus
# fork marker, allocator state, binding when 2 forks
# claim 1 ID, world-list presentation and feedback.
const ROWS: Dictionary = {
	"manual_folder_copy": {
		"entity_class": "world instance and every entity class it contains: site, unit, item, historical figure and artifact",
		"identity_key": "world ID plus world-instance fork marker plus allocator epoch plus entity class plus numeric entity ID",
		"transition": "whole folder copied outside or inside the game, then loaded as a second folder",
		"heir_rule": "the copy is heir to nothing: source keeps its instance marker, copy mints a new marker at first load detection",
		"reference_class": "macro, movie, note, export, bug report and second fortress, 1 cell each",
		"fate": "fork",
		"id_reuse_epoch": "epoch-bumped: allocator value copied exactly, epoch plus 1, so reissued IDs differ by epoch and instance",
		"stale_presentation": "pre-copy external reference without a marker prints legacy ambiguous, never resolved to either fork by name",
		"fork_marker": "minted: new world-instance ID distinct from world ID, printed in world list and every export",
		"allocator_state": "epoch-bumped: allocator value copied exactly, epoch plus 1, so reissued IDs differ by epoch and instance",
		"binding_two_forks": "a reference naming 1 numeric ID in 2 forks binds only inside the fork whose marker it carries; unmarked prints fork ambiguity",
		"world_list": "both folders listed with world name plus fork marker; identical world names never merge into 1 row",
		"feedback": "world list, macros, movies, notes and exports from the copy carry the new marker from first load",
	},
	"autobackup_restore": {
		"entity_class": "world instance and every entity class it contains: site, unit, item, historical figure and artifact",
		"identity_key": "world ID plus world-instance fork marker plus allocator epoch plus entity class plus numeric entity ID",
		"transition": "dated autobackup folder loaded or copied back over the active save",
		"heir_rule": "restored backup is a new fork heir to the backup state only; the abandoned later timeline keeps its own marker",
		"reference_class": "macro, movie, note, export, bug report and second fortress, 1 cell each",
		"fate": "fork",
		"id_reuse_epoch": "epoch-bumped: allocator value rewound to the backup value, epoch set to highest known epoch for the world plus 1",
		"stale_presentation": "reference to an entity minted after the backup prints tombstone in the restore, never a same-name lookalike",
		"fork_marker": "minted: new world-instance ID distinct from world ID, carried from the first save after restore",
		"allocator_state": "epoch-bumped: allocator value rewound to the backup value, epoch set to highest known epoch for the world plus 1",
		"binding_two_forks": "references minted in the abandoned timeline do not merge into the restore; they print fork ambiguity there",
		"world_list": "restored folder listed with world name, backup date and new fork marker beside the abandoned fork",
		"feedback": "restore notice names backup date, new marker and rewound allocator epoch before play resumes",
	},
	"autosave_load": {
		"entity_class": "world instance and every entity class it contains: site, unit, item, historical figure and artifact",
		"identity_key": "world ID plus world-instance fork marker plus allocator epoch plus entity class plus numeric entity ID",
		"transition": "autosave slot for the active game loaded in place",
		"heir_rule": "same instance continues: no heir, no successor, identity follows the active save",
		"reference_class": "macro, movie, note, export, bug report and second fortress, 1 cell each",
		"fate": "follow",
		"id_reuse_epoch": "unchanged: allocator value and epoch continue from the autosave state, never rewound past it",
		"stale_presentation": "reference to a dead or culled entity prints tombstone in the same instance",
		"fork_marker": "none minted: autosave updates the active save and keeps its instance marker",
		"allocator_state": "unchanged: allocator value and epoch continue from the autosave state, never rewound past it",
		"binding_two_forks": "references bind inside the same instance exactly as before the autosave",
		"world_list": "1 row for the active save with its existing marker; autosave slot never listed as a second world",
		"feedback": "no fork notice; marker shown unchanged so continuity is visible rather than assumed",
	},
	"imported_save_folder": {
		"entity_class": "world instance and every entity class it contains: site, unit, item, historical figure and artifact",
		"identity_key": "world ID plus world-instance fork marker plus allocator epoch plus entity class plus numeric entity ID",
		"transition": "save folder received from another player or machine and placed in the save folder",
		"heir_rule": "import is a new fork on this machine; the sender timeline keeps its marker elsewhere",
		"reference_class": "macro, movie, note, export, bug report and second fortress, 1 cell each",
		"fate": "fork",
		"id_reuse_epoch": "epoch-bumped: allocator value imported exactly, epoch plus 1 over the imported epoch",
		"stale_presentation": "unmarked reference shipped with the import prints legacy ambiguous until re-exported from the import",
		"fork_marker": "minted on first load: new world-instance ID distinct from world ID, sender marker kept as parentage only",
		"allocator_state": "epoch-bumped: allocator value imported exactly, epoch plus 1 over the imported epoch",
		"binding_two_forks": "sender references resolve only when their marker matches the parentage record; otherwise fork ambiguity prints",
		"world_list": "imported folder listed with world name, imported marker and parentage note",
		"feedback": "first load notice names the minted marker and that sender references were not merged",
	},
	"folder_rename_load": {
		"entity_class": "world instance and every entity class it contains: site, unit, item, historical figure and artifact",
		"identity_key": "world ID plus world-instance fork marker plus allocator epoch plus entity class plus numeric entity ID",
		"transition": "world folder renamed while the game is not running, then loaded",
		"heir_rule": "same instance continues under a new folder name: renaming changes no identity and no world name",
		"reference_class": "macro, movie, note, export, bug report and second fortress, 1 cell each",
		"fate": "follow",
		"id_reuse_epoch": "unchanged: allocator value and epoch continue exactly",
		"stale_presentation": "reference to a dead or culled entity prints tombstone; rename revives nothing",
		"fork_marker": "none minted: folder name is not identity, instance marker unchanged",
		"allocator_state": "unchanged: allocator value and epoch continue exactly",
		"binding_two_forks": "references bind inside the same instance; folder name never participates in binding",
		"world_list": "1 row with the new folder name, unchanged world name and unchanged marker",
		"feedback": "no fork notice; world list shows folder name beside world name so the rename is visible",
	},
}


const TUPLE_FIELDS: Array[String] = [
	"entity_class", "identity_key", "transition",
	"heir_rule", "reference_class", "fate",
	"id_reuse_epoch", "stale_presentation",
	"fork_marker", "allocator_state",
	"binding_two_forks", "world_list", "feedback",
]

# Fate per reference class on a forking route, in
# template vocabulary only. Exports and bug reports
# already outside the save cannot be rewritten, so a
# pre-fork one is stranded with its presentation
# printed; a second fortress re-points at the fork
# instance it actually sits in.
const REFERENCE_FATES: Dictionary = {
	"macro": "fork",
	"movie": "fork",
	"note": "fork",
	"export": "tombstone",
	"bug_report": "drop with notice",
	"second_fortress": "re-point",
}
const FORKING_ROUTES: Array[String] = [
	"manual_folder_copy", "autobackup_restore",
	"imported_save_folder",
]

# Action matrix: route kind -> action -> actors
# granted. Every other pair is refused, never 1
# blanket usable flag.
const ACTION_MATRIX: Dictionary = {
	"forking": {
		"copy_save": ["player", "game"],
		"restore_backup": ["player", "game"],
		"export_reference": ["player", "game",
			"external_tool"],
		"resolve_reference": ["game",
			"external_tool"],
		"observe_forks": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
	"continuing": {
		"copy_save": ["player", "game"],
		"restore_backup": ["game"],
		"export_reference": ["player", "game",
			"external_tool"],
		"resolve_reference": ["game",
			"external_tool"],
		"observe_forks": ["player", "game",
			"external_tool", "observer"],
		"suppress_display": ["player"],
	},
}

var forks: Dictionary = {}
var added_rows: Dictionary = {}
var instance_seq := 0
var highest_epoch: Dictionary = {}


static func kind_of(route: String) -> String:
	if route in FORKING_ROUTES:
		return "forking"
	if route in ROUTES:
		return "continuing"
	return ""


static func row(route: String) -> Dictionary:
	if not ROWS.has(route):
		return {}
	var out: Dictionary = (ROWS[route] \
		as Dictionary).duplicate(true)
	out["route"] = route
	out["kind"] = kind_of(route)
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["references"] = REFERENCES.duplicate()
	return out


## 1 cell per route crossed with reference class.
## Impossible cells print impossible with the reason,
## never omitted: a second fortress cannot be minted
## by loading an autosave or renaming a folder, since
## 1 concurrent save per world must end first.
static func cell(route: String,
		reference: String) -> Dictionary:
	if not ROWS.has(route) \
			or reference not in REFERENCES:
		return {}
	var possible := true
	var reason := "reference class rowed for this route with its printed fate"
	if reference == "second_fortress" and route \
			in ["autosave_load", "folder_rename_load"]:
		possible = false
		reason = "impossible: loading an autosave or renaming a folder mints no second fortress; the active game must end first"
	var fate := str(REFERENCE_FATES[reference]) \
		if route in FORKING_ROUTES else "follow"
	return {
		"route": route, "reference": reference,
		"possible": possible, "reason": reason,
		"fate": fate,
		"fork_marker_minted": route in FORKING_ROUTES,
		"interim": true, "verify": VRF_IDS.duplicate(),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	for route in ROUTES:
		for reference in REFERENCES:
			var c := cell(route, reference)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
	return {
		"rows": ROWS.size(),
		"references": REFERENCES.size(),
		"cells": cells, "impossible": impossible,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"forking_routes": FORKING_ROUTES.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 5 or REFERENCES.size() != 6:
		problems.append("census size")
	for route in ROWS.keys():
		var r := row(str(route))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [route, field])
		if str(r["fate"]) not in FATES:
			problems.append("%s fate vocabulary" % route)
		if route in FORKING_ROUTES \
				and "minted" not in \
				str(r["fork_marker"]):
			problems.append("%s marker" % route)
		if route not in FORKING_ROUTES \
				and "none minted" not in \
				str(r["fork_marker"]):
			problems.append("%s marker" % route)
		if "epoch" not in str(r["id_reuse_epoch"]):
			problems.append("%s epoch rule" % route)
	for reference in REFERENCES:
		if str(REFERENCE_FATES[reference]) not in FATES:
			problems.append("%s fate" % reference)
	var c := census()
	if int(c["cells"]) != 30 \
			or int(c["impossible"]) != 2 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: save budget
	# measurement 20.26 validates.
	var neighbour = load(
		"res://scripts/save_budget_measurement.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.26 disagrees")
	return problems


static func action_allowed(route: String,
		action: String, actor: String) -> Dictionary:
	if route not in ROUTES \
			or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[kind_of(route)] \
		.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"route": route, "action": action,
		"actor": actor,
	}


## Printed reference form. The marker travels with
## every export, so 2 forks claiming 1 numeric ID
## print 2 different references.
static func printed_reference(world_id: String,
		instance: String, epoch: int,
		entity_class: String, entity_id: int) -> String:
	return "%s/%s/e%d/%s/%d" % [world_id, instance,
		epoch, entity_class, entity_id]


func _mint_instance(world_id: String) -> String:
	instance_seq += 1
	return "fork-%s-%d" % [world_id, instance_seq]


## Create the first instance of a world. Entities are
## seeded by the caller through mint_entity.
func create_world(world_id: String, folder: String,
		world_name: String,
		allocator_next: int) -> Dictionary:
	var instance := _mint_instance(world_id)
	forks[instance] = {
		"world_id": world_id, "folder": folder,
		"world_name": world_name, "epoch": 0,
		"allocator_next": allocator_next,
		"parent_instance": "", "route": "created",
		"entities": {},
	}
	highest_epoch[world_id] = 0
	return {"standing": "world_created",
		"instance": instance, "world_id": world_id,
		"epoch": 0, "folder": folder}


## Mint 1 entity in 1 fork. The allocator only moves
## forward inside a fork; a rewind happens only by
## forking, where the epoch distinguishes reissues.
func mint_entity(instance: String,
		entity_class: String,
		entity_name: String) -> Dictionary:
	if not forks.has(instance):
		return {"standing": "rejected_unknown_fork"}
	var fork: Dictionary = forks[instance]
	var entity_id := int(fork["allocator_next"])
	fork["allocator_next"] = entity_id + 1
	var entities: Dictionary = fork["entities"]
	entities[entity_id] = {
		"entity_class": entity_class,
		"name": entity_name, "alive": true,
		"epoch": int(fork["epoch"]),
	}
	fork["entities"] = entities
	forks[instance] = fork
	return {"standing": "entity_minted",
		"instance": instance, "entity_id": entity_id,
		"reference": printed_reference(
			str(fork["world_id"]), instance,
			int(fork["epoch"]), entity_class,
			entity_id)}


func rename_entity(instance: String, entity_id: int,
		new_name: String) -> Dictionary:
	if not forks.has(instance) \
			or not (forks[instance]["entities"] \
				as Dictionary).has(entity_id):
		return {"standing": "rejected_unknown_entity"}
	var fork: Dictionary = forks[instance]
	var entities: Dictionary = fork["entities"]
	var entity: Dictionary = entities[entity_id]
	entity["name"] = new_name
	entities[entity_id] = entity
	fork["entities"] = entities
	forks[instance] = fork
	return {"standing": "entity_renamed",
		"instance": instance, "entity_id": entity_id,
		"name": new_name}


func kill_entity(instance: String,
		entity_id: int) -> Dictionary:
	if not forks.has(instance) \
			or not (forks[instance]["entities"] \
				as Dictionary).has(entity_id):
		return {"standing": "rejected_unknown_entity"}
	var fork: Dictionary = forks[instance]
	var entities: Dictionary = fork["entities"]
	var entity: Dictionary = entities[entity_id]
	entity["alive"] = false
	entities[entity_id] = entity
	fork["entities"] = entities
	forks[instance] = fork
	return {"standing": "entity_tombstoned",
		"instance": instance, "entity_id": entity_id}


## Copy, restore or import: mint a new instance
## marker, clone entities, rewind the allocator value
## to the copied value and bump the epoch past every
## epoch this world has used, so an ID reissued here
## can never compare equal to the abandoned fork.
func fork_save(source_instance: String,
		new_folder: String, route: String) -> Dictionary:
	if not forks.has(source_instance):
		return {"standing": "rejected_unknown_fork"}
	if route not in FORKING_ROUTES:
		return {"standing": "rejected_not_forking_route",
			"route": route}
	var source: Dictionary = forks[source_instance]
	var world_id := str(source["world_id"])
	var instance := _mint_instance(world_id)
	var epoch := int(highest_epoch.get(world_id, 0)) + 1
	highest_epoch[world_id] = epoch
	forks[instance] = {
		"world_id": world_id, "folder": new_folder,
		"world_name": str(source["world_name"]),
		"epoch": epoch,
		"allocator_next": int(source["allocator_next"]),
		"parent_instance": source_instance,
		"route": route,
		"entities": (source["entities"] \
			as Dictionary).duplicate(true),
	}
	return {"standing": "fork_minted",
		"instance": instance,
		"parent_instance": source_instance,
		"world_id": world_id, "epoch": epoch,
		"allocator_next": int(source["allocator_next"]),
		"folder": new_folder, "route": route,
		"world_list_row": "%s [%s] %s" % [
			new_folder, str(source["world_name"]),
			instance]}


## Snapshot 1 fork as a backup folder would hold it:
## entities and allocator value frozen at snapshot
## time, marker and epoch recorded as parentage.
func snapshot_save(instance: String) -> Dictionary:
	if not forks.has(instance):
		return {"standing": "rejected_unknown_fork"}
	var fork: Dictionary = forks[instance]
	return {"standing": "snapshot_taken",
		"world_id": str(fork["world_id"]),
		"world_name": str(fork["world_name"]),
		"parent_instance": instance,
		"epoch": int(fork["epoch"]),
		"allocator_next": int(fork["allocator_next"]),
		"entities": (fork["entities"] \
			as Dictionary).duplicate(true)}


## Restore a snapshot as a new fork: allocator value
## rewinds to the snapshot value exactly, epoch bumps
## past every epoch this world has used, and nothing
## from the abandoned timeline merges in.
func restore_snapshot(snapshot: Dictionary,
		folder: String) -> Dictionary:
	if str(snapshot.get("standing", "")) \
			!= "snapshot_taken":
		return {"standing": "rejected_unknown_snapshot"}
	var world_id := str(snapshot["world_id"])
	var instance := _mint_instance(world_id)
	var epoch := int(highest_epoch.get(world_id, 0)) + 1
	highest_epoch[world_id] = epoch
	forks[instance] = {
		"world_id": world_id, "folder": folder,
		"world_name": str(snapshot["world_name"]),
		"epoch": epoch,
		"allocator_next": int(snapshot["allocator_next"]),
		"parent_instance": str(snapshot["parent_instance"]),
		"route": "autobackup_restore",
		"entities": (snapshot["entities"] \
			as Dictionary).duplicate(true),
	}
	return {"standing": "fork_minted",
		"instance": instance,
		"parent_instance": str(snapshot["parent_instance"]),
		"world_id": world_id, "epoch": epoch,
		"allocator_next": int(snapshot["allocator_next"]),
		"folder": folder, "route": "autobackup_restore",
		"world_list_row": "%s [%s] %s" % [
			folder, str(snapshot["world_name"]),
			instance]}

## Autosave load and folder rename continue the same
## instance: no marker minted, allocator untouched,
## world name unchanged by a rename.
func continue_save(instance: String,
		folder: String, route: String) -> Dictionary:
	if not forks.has(instance):
		return {"standing": "rejected_unknown_fork"}
	if route in FORKING_ROUTES or route not in ROUTES:
		return {"standing": "rejected_not_continuing_route",
			"route": route}
	var fork: Dictionary = forks[instance]
	fork["folder"] = folder
	forks[instance] = fork
	return {"standing": "identity_followed",
		"instance": instance, "folder": folder,
		"world_name": str(fork["world_name"]),
		"epoch": int(fork["epoch"]),
		"allocator_next": int(fork["allocator_next"]),
		"route": route}


## Detect a copy made outside the game: 2 folders
## claiming 1 instance marker. The second folder
## forks on load; a stripped or never-loaded copy is
## undetectable and prints that consequence.
func detect_external_copy(claimed_instance: String,
		folder: String) -> Dictionary:
	if claimed_instance.is_empty():
		return {"standing": "undetectable_unmarked_copy",
			"folder": folder,
			"presentation": "legacy ambiguous: unmarked references resolve in neither fork"}
	if not forks.has(claimed_instance):
		return {"standing": "undetectable_unknown_marker",
			"folder": folder,
			"presentation": "legacy ambiguous: unknown marker resolves in neither fork"}
	if str(forks[claimed_instance]["folder"]) == folder:
		return {"standing": "same_folder_no_copy",
			"instance": claimed_instance}
	return fork_save(claimed_instance, folder,
		"manual_folder_copy")


## Export 1 reference from 1 fork. Dead entities
## export as tombstones, absent ones as absence;
## neither is dressed as live.
func export_reference(instance: String,
		reference_class: String,
		entity_id: int) -> Dictionary:
	if not forks.has(instance):
		return {"standing": "rejected_unknown_fork"}
	if reference_class not in REFERENCES:
		return {"standing": "rejected_unknown_reference"}
	var fork: Dictionary = forks[instance]
	var entities: Dictionary = fork["entities"]
	if not entities.has(entity_id):
		return {"standing": "absent",
			"presentation": "tombstone: no entity %d in fork %s" % [
				entity_id, instance]}
	var entity: Dictionary = entities[entity_id]
	var reference := printed_reference(
		str(fork["world_id"]), instance,
		int(entity["epoch"]),
		str(entity["entity_class"]), entity_id)
	if not bool(entity["alive"]):
		return {"standing": "tombstone",
			"reference": reference,
			"reference_class": reference_class,
			"presentation": "tombstone: %s (%s) is dead in fork %s" % [
				reference, str(entity["name"]),
				instance]}
	return {"standing": "exported",
		"reference": reference,
		"reference_class": reference_class,
		"name": str(entity["name"]),
		"instance": instance}


## Resolve a printed reference inside 1 fork. It
## resolves only in its own fork; in another fork it
## prints fork ambiguity even when a same-name,
## same-ID lookalike sits there. Unmarked legacy
## references resolve nowhere.
func resolve_reference(reference: String,
		in_instance: String) -> Dictionary:
	if not forks.has(in_instance):
		return {"standing": "rejected_unknown_fork"}
	var parts := reference.split("/")
	if parts.size() != 5:
		return {"standing": "legacy_ambiguous",
			"presentation": "legacy ambiguous: unmarked reference %s resolves in neither fork" % reference}
	var fork: Dictionary = forks[in_instance]
	if parts[0] != str(fork["world_id"]) \
			or parts[1] != in_instance:
		return {"standing": "fork_ambiguous",
			"presentation": "fork ambiguity: %s names fork %s, not %s; no name, position or index match is attempted" % [
				reference, parts[1], in_instance]}
	var entity_id := int(parts[4])
	var entities: Dictionary = fork["entities"]
	if not entities.has(entity_id):
		return {"standing": "tombstone",
			"presentation": "tombstone: no entity %d in fork %s" % [
				entity_id, in_instance]}
	var entity: Dictionary = entities[entity_id]
	if str(entity["entity_class"]) != parts[3]:
		return {"standing": "fork_ambiguous",
			"presentation": "fork ambiguity: class mismatch for %s in fork %s" % [
				reference, in_instance]}
	if not bool(entity["alive"]):
		return {"standing": "tombstone",
			"reference": reference,
			"name": str(entity["name"])}
	return {"standing": "resolved",
		"reference": reference,
		"name": str(entity["name"]),
		"instance": in_instance}


## Observe the fork list. Display suppression hides
## markers and never alters identity state;
## observation changes nothing.
func observe_forks(suppressed: bool = false) -> Dictionary:
	var rows: Array[String] = []
	for instance in forks.keys():
		var fork: Dictionary = forks[instance]
		rows.append("%s [%s] %s e%d" % [
			str(fork["folder"]),
			str(fork["world_name"]), instance,
			int(fork["epoch"])])
	rows.sort()
	return {"standing": "observed",
		"rows": [] if suppressed else rows,
		"fork_count": forks.size(),
		"suppressed": suppressed,
		"state_unchanged": true}


## Clone carries every fork; the source is untouched
## by later forks minted in the copy.
func clone_identity() -> Dictionary:
	var copy = get_script().new()
	copy.forks = forks.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	copy.instance_seq = instance_seq
	copy.highest_epoch = highest_epoch.duplicate(true)
	return {"standing": "cloned_identity_carried",
		"copy": copy}


## Later route row: full tuple accepted, incomplete
## and rival-vocabulary rows refused by name.
func add_route_row(route: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(route) or added_rows.has(route):
		return {"standing": "rejected_duplicate_route"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field) \
				or str(tuple[field]).is_empty():
			return {"standing": "rejected_incomplete_tuple",
				"field": field}
	for field in tuple.keys():
		if "rival" in str(tuple[field]).to_lower():
			return {"standing": "rejected_rival_vocabulary",
				"field": str(field)}
	added_rows[route] = tuple.duplicate(true)
	return {"standing": "row_added", "route": route}
