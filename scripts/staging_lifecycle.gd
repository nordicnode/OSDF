extends RefCounted

## Prompt 20.7 owner: save/current staging-folder lifecycle.
##
## Genuine 0.47.05 staged evidence 2026-12-19 (expendable
## copy, planted folders, hashes): boot CREATES
## data/save/current/ if absent and DELETES every top-level
## file inside it (complete, partial and foreign leftovers
## alike) before the title screen; subdirectories (raw/)
## and their contents survive. Leftover current is never
## listed, offered or promoted; Load Game list was
## byte-identical across absent/empty/foreign/partial/
## complete leftover classes. A fortress save writes
## current/world.sav, moves it to the target region (only
## region world.sav changed; sibling folders and .dat
## slices untouched), and leaves current/ empty. Kill-
## during-save and failed-save genuine legs remain
## uncaptured, so the rows below stay PARTIAL.
## Bug:2587 silent disk-full corruption waiver is Prompt
## 28.10 seed waiver row (a), owner Prompt 20.1, cited
## only; staging itself is replicated, not waived.

const STAGING_NAME := "current"
const STAGING_COUNT := 1

static func status() -> Dictionary:
	return {"status": "PARTIAL",
		"open": ["VRF-20.7-staging-create-sync",
			"VRF-20.7-leftover-current",
			"VRF-20.7-deletion-safety",
			"VRF-20.7-staging-replication"]}

static func verify_rows() -> Array:
	return [
		{"id": "VRF-20.7-staging-create-sync",
			"interim": "genuine staged 2026-12-19: exactly 1 staging folder data/save/current/, created at boot if absent; save writes current/world.sav then moves it to target, current empty after, only target world file changes; kill-during-save leg uncaptured"},
		{"id": "VRF-20.7-leftover-current",
			"interim": "genuine staged 2026-12-19: boot deletes top-level files in current (complete/partial/foreign), subdirectories survive, 0 recovery prompts, never listed/promoted; manual deletion closed recreated empty at next boot"},
		{"id": "VRF-20.7-deletion-safety",
			"interim": "genuine staged 2026-12-19: current top-level files cleared at boot and after successful save; sibling folder hashes unchanged across boot/list/save; failed-save deletion leg uncaptured"},
		{"id": "VRF-20.7-staging-replication",
			"interim": "Bug:2587 waiver (Prompt 28.10 seed row a, owner 20.1) covers silent disk-full corruption only, failing loudly; staging existence/single/unlisted and genuine boot-clear replicated, never hidden/relocated under the waiver"},
	]

## Genuine: boot creates staging (empty) before title;
## saving also uses it. Loading/listing alone were not
## isolated from boot in the staged run.
static func may_create_staging(trigger: String) -> bool:
	return trigger in ["boot", "manual_save", "autosave",
		"retire_save", "abandon_save", "death_save"]

## Leftover current, any class, one ruling at boot.
static func boot_leftover_action(leftover_class: String) -> Dictionary:
	return {"class": leftover_class,
		"action": "delete_top_level_files_keep_subdirs",
		"recovery_prompts": 0, "load_offers": 0,
		"auto_deletions": -1, "listed": false,
		"promoted": false, "bytes_untouched": false}

static func classify_leftover(names: Array) -> String:
	if names.is_empty():
		return "empty"
	var has_world := false
	var foreign := false
	for n in names:
		var s := str(n)
		if s in ["world.sav", "world.dat", "world.json"]:
			has_world = true
		elif s == "raw" or s.ends_with(".dat"):
			pass
		else:
			foreign = true
	if foreign:
		return "foreign_file"
	return "complete" if has_world else "partial_missing_world"

## Genuine clearing circumstances: boot (before title)
## and after a successful save moves the world file out.
static func may_clear_current(context: String,
		new_state_safely_written: bool) -> bool:
	return context == "boot" or (context \
		== "successful_save_synchronisation" \
		and new_state_safely_written)

## The game never deletes/renames save folders; OS only.
static func may_delete_folder(folder: String,
		context: String) -> bool:
	return false

static func waiver_scope() -> Dictionary:
	return {"waived": "silent disk-full corruption only",
		"failure": "loud",
		"cite": "Prompt 28.10 seed waiver row (a), owner Prompt 20.1",
		"staging": "replicated, not waived/hidden/relocated/cleaned"}

static func census() -> Array:
	var rows: Array = []
	for r in verify_rows():
		rows.append("verify:" + str(r["id"]))
	for s in ["exactly-one-staging", "created-at-boot-empty",
			"boot-deletes-top-level-files",
			"boot-keeps-subdirectories", "write-current-first",
			"copy-out-second", "success-after-copy-only",
			"previous-target-loadable-until-sync",
			"kill-during-staging-previous-intact",
			"kill-during-copyout-previous-intact",
			"half-copied-target-never-good",
			"no-second-staging", "no-per-region-staging",
			"no-in-place-skip", "no-fast-unsafe-mode",
			"leftover-complete-cleared", "leftover-partial-cleared",
			"leftover-empty-kept", "leftover-foreign-cleared",
			"zero-recovery-prompts", "never-listed",
			"never-promoted", "boot-auto-deletes-top-level",
			"sibling-bytes-untouched", "save-leaves-current-empty",
			"failed-save-loud-leaves-current",
			"manual-deletion-recreated-empty-at-boot",
			"clear-at-boot-and-successful-sync",
			"no-region-folder-deleted", "no-autosave-folder-deleted",
			"no-rename-move-quarantine", "sibling-hashes-unchanged",
			"staging-replicated-not-waived"]:
		rows.append(s)
	return rows

static func forbidden_surfaces() -> Array:
	return ["recovery prompt for leftover current",
		"current in load list", "second staging folder",
		"per-region staging folder", "in-place save skipping current",
		"fast unsafe save mode", "leftover current offered at boot",
		"promote current to region", "hide or relocate staging",
		"silent failed save", "success before copy-out completes"]
