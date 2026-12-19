extends RefCounted

## Prompt 20.7 owner: save/current staging-folder lifecycle.
##
## Genuine 0.47.05 evidence (reference install listing,
## read-only): data/save/current/ existed as a leftover
## containing world.dat, site-431.dat, unit-81.dat,
## unit-1406.dat, beside region folders; it is not a
## region. Existence/leftover presence is pinned; creation
## timing, synchronisation order, boot handling and
## deletion safety are interim project-chosen non-classic
## verify-decisions below, never baked as classic.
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
			"interim": "exactly 1 staging folder data/save/current/, created by saving only, never boot/load/list; complete state written to current first, then copy-out to target, success only after copy completes; previous target loadable until sync completes"},
		{"id": "VRF-20.7-leftover-current",
			"interim": "leftover current at boot complete or partial ignored untouched: 0 recovery prompts, 0 load offers, 0 auto-deletions, never listed/promoted; only next successful save replaces it; manual deletion closed has no consequence"},
		{"id": "VRF-20.7-deletion-safety",
			"interim": "current contents cleared only as part of a successful save synchronisation after new state safely written; no region/autosave/loaded folder ever deleted/renamed/moved/quarantined by the game; sibling hashes unchanged"},
		{"id": "VRF-20.7-staging-replication",
			"interim": "Bug:2587 waiver (Prompt 28.10 seed row a, owner 20.1) covers silent disk-full corruption only, failing loudly; staging existence/single/unlisted/leftover replicated, never hidden/relocated/cleaned under the waiver"},
	]

## Only saving may create staging. Boot, loading and
## listing saves never do.
static func may_create_staging(trigger: String) -> bool:
	return trigger in ["manual_save", "autosave",
		"retire_save", "abandon_save", "death_save"]

## Leftover current, any class, one ruling at boot.
static func boot_leftover_action(leftover_class: String) -> Dictionary:
	return {"class": leftover_class, "action": "ignore_untouched",
		"recovery_prompts": 0, "load_offers": 0,
		"auto_deletions": 0, "listed": false,
		"promoted": false, "bytes_untouched": true}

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

## The one circumstance clearing current contents.
static func may_clear_current(context: String,
		new_state_safely_written: bool) -> bool:
	return context == "successful_save_synchronisation" \
		and new_state_safely_written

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
	for s in ["exactly-one-staging", "created-by-saving-only",
			"never-created-at-boot", "never-created-by-loading",
			"never-created-by-listing", "write-current-first",
			"copy-out-second", "success-after-copy-only",
			"previous-target-loadable-until-sync",
			"kill-during-staging-previous-intact",
			"kill-during-copyout-previous-intact",
			"half-copied-target-never-good",
			"no-second-staging", "no-per-region-staging",
			"no-in-place-skip", "no-fast-unsafe-mode",
			"leftover-complete-ignored", "leftover-partial-ignored",
			"leftover-empty-ignored", "leftover-foreign-ignored",
			"zero-recovery-prompts", "never-listed",
			"never-promoted", "never-auto-deleted",
			"boot-bytes-untouched", "next-save-replaces",
			"failed-save-loud-leaves-current",
			"manual-deletion-closed-no-consequence",
			"clear-only-on-successful-sync",
			"no-region-folder-deleted", "no-autosave-folder-deleted",
			"no-rename-move-quarantine", "sibling-hashes-unchanged",
			"staging-replicated-not-waived"]:
		rows.append(s)
	return rows

static func forbidden_surfaces() -> Array:
	return ["recovery prompt for leftover current",
		"current in load list", "second staging folder",
		"per-region staging folder", "in-place save skipping current",
		"fast unsafe save mode", "auto-delete current at boot",
		"promote current to region", "hide or relocate staging",
		"silent failed save", "success before copy-out completes"]
