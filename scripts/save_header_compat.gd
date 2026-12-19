extends RefCounted
## Prompt 20.6 sole owner: save header and version, compatibility
## matrix, corruption taxonomy, raw-snapshot sources. Builds no new
## screen. Global owners 445.1/445.2 and Prompt 20.14 sections 5/6
## cited, never duplicated; Prompt 20.5 extra/foreign boundary and
## Prompt 20.9 fixture isolation cited, never restated.
##
## Genuine 0.47.05 evidence (reference install save folder, read
## only): a save folder holds world.sav whose first fields are a
## version integer, a compression flag and a length before zlib
## data; a raw/ snapshot directory (raw/objects, 80 definition
## files) sits inside the save folder; unit/feature/art_image/
## region_snapshot .dat files sit beside it; foreign files (a
## DFHack events log) coexist in the folder and are not save data.
## Classic minimum-load behaviour, per-file raw source and exact
## failure wording are NOT pinned by that evidence: every such
## cell below is interim, candidate, project-chosen, non-classic,
## greppable behind the VERIFY rows. No v50/premium save dialog,
## timeline saves, mod-version or cloud-save prompt.
const FORMAT_VERSION := 1
const MIN_LOAD_VERSION := 1
const WRITING_GAME_VERSION := "0.47.05-recreation"
const HEADER_FILE := "header.json"
# Prompt 20.8 owner, cited: one class list for writer and
# taxonomy. Columns are SAVE-1..SAVE-7 (7); fortress,
# history and settings are struck, 0 admitted.
const ClassesOwner = preload("res://scripts/save_folder_classes.gd")
const FILE_CLASSES: Array[String] = ["SAVE-1", "SAVE-2",
	"SAVE-3", "SAVE-4", "SAVE-5", "SAVE-6", "SAVE-7"]
const FAULTS: Array[String] = ["truncated", "missing", "extra",
	"foreign", "bit_flipped"]
const VRF_ROWS: Array[Dictionary] = [
	{"id": "VRF-20.6-compat-matrix", "owner": "20.6",
		"type": "verify-decision",
		"deadline": "before Prompt 20 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
	{"id": "VRF-20.6-raw-snapshot-source", "owner": "20.6",
		"type": "verify-decision",
		"deadline": "before Prompt 20.3 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
	{"id": "VRF-20.6-migration-transaction", "owner": "20.6",
		"type": "verify-decision",
		"deadline": "before Prompt 20 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
	{"id": "VRF-60.31-445.2-corruption-version", "owner": "445.2",
		"type": "verify-decision",
		"deadline": "before Prompt 445.2 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
]

static func open_items() -> Array:
	var out := []
	for r in VRF_ROWS:
		out.append(str(r["id"]))
	return out

static func status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": open_items()}

# --- compatibility matrix (interim cells, waive vs classic) ---
static func compatibility_matrix() -> Array:
	return [
		{"case": "same_version", "ruling": "load",
			"classic": "waive-interim"},
		{"case": "older_at_or_above_minimum",
			"ruling": "load_with_stated_migration_else_fail",
			"classic": "waive-interim"},
		{"case": "older_below_minimum", "ruling": "fail",
			"classic": "waive-interim"},
		{"case": "newer", "ruling": "fail", "classic": "waive-interim"},
		{"case": "raw_snapshot_mismatch", "ruling": "fail",
			"classic": "waive-interim"},
		{"case": "header_missing_or_unreadable", "ruling": "fail",
			"classic": "waive-interim"},
	]

# --- corruption taxonomy: 5 faults x 7 SAVE classes = 35
# cells; each cell cites Prompt 20.8 requirement 3's rule
# (2 refuse-load + 5 skip-with-report = 7, interim). ---
# Bit-flip detection mechanism per class: SHA-256 manifest in the
# header; a class file whose hash or size differs is bit_flipped
# (or truncated when shorter). Extra/foreign follow Prompt 20.5's
# single boundary, cited: ignored, never loaded as save data --
# matching the genuine folder where a foreign log coexists.
static func corruption_taxonomy() -> Array:
	var rows := []
	for fault in FAULTS:
		for cls in FILE_CLASSES:
			var ruling := str(ClassesOwner.class_row(cls)["rule"]) \
				+ "_naming_folder_and_class"
			if fault in ["extra", "foreign"]:
				ruling = "ignore_by_20.5_boundary"
			rows.append({"fault": fault, "class": cls,
				"ruling": ruling,
				"detection": "sha256_manifest"
					if fault == "bit_flipped" else "manifest"})
	return rows

static func _sha256(bytes: PackedByteArray) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(bytes)
	return ctx.finish().hex_encode()

static func raw_snapshot_id(raw_files: Dictionary) -> String:
	var names: Array = raw_files.keys()
	names.sort()
	var acc := ""
	for n in names:
		acc += str(n) + "\n" + _sha256(
			str(raw_files[n]).to_utf8_buffer()) + "\n"
	return _sha256(acc.to_utf8_buffer())

# Raw-snapshot source table: one row per definition file, by name.
# Interim: snapshot supplies definitions for an existing world;
# installed raws never retroactively change it and never silently
# substitute for a missing/corrupt/partial snapshot file.
static func raw_source_table(raw_files: Dictionary) -> Array:
	var names: Array = raw_files.keys()
	names.sort()
	var rows := []
	for n in names:
		rows.append({"file": str(n), "source_on_load": "save_snapshot",
			"failure": "fail_naming_file_no_installed_fallback",
			"classic": "waive-interim"})
	return rows

static func build_header(world_id: String, active_mode: String,
		class_files: Dictionary, raw_files: Dictionary) -> Dictionary:
	var manifest := {}
	for cls in class_files:
		var files: Dictionary = class_files[cls]
		var entry := {}
		for fname in files:
			var bytes := str(files[fname]).to_utf8_buffer()
			entry[str(fname)] = {"sha256": _sha256(bytes),
				"size": bytes.size()}
		manifest[str(cls)] = entry
	var raw_manifest := {}
	for fname in raw_files:
		var bytes := str(raw_files[fname]).to_utf8_buffer()
		raw_manifest[str(fname)] = {"sha256": _sha256(bytes),
			"size": bytes.size()}
	manifest["SAVE-7"] = raw_manifest
	return {
		"save_format_version": FORMAT_VERSION,
		"minimum_load_version": MIN_LOAD_VERSION,
		"writing_game_version": WRITING_GAME_VERSION,
		"world_identity": world_id,
		"active_mode": active_mode,
		"raw_snapshot_identity": raw_snapshot_id(raw_files),
		"manifest": manifest,
	}

static func _parse_json(text: String) -> Variant:
	var j := JSON.new()
	if j.parse(text) != OK:
		return null
	return j.data

static func _fail(folder: String, cell: String, cls: String) -> Dictionary:
	# Interim wording, labelled: classic wording is VERIFY.
	return {"ok": false, "folder": folder, "cell": cell, "class": cls,
		"error": "interim: load failed for folder %s (%s, class %s)"
			% [folder, cell, cls]}

# Read-only validation: a failed load changes nothing on disk, in
# siblings, in shared files or in the running game; retrying the
# unchanged folder fails identically. All-or-nothing at one commit
# point -- this function only ever returns a verdict.
static func validate_folder(dir: String,
		migrations: Dictionary = {}) -> Dictionary:
	var folder := dir.get_file()
	var header_path := dir + "/" + HEADER_FILE
	if not FileAccess.file_exists(header_path):
		return _fail(folder, "header_missing_or_unreadable", "header")
	var parsed = _parse_json(FileAccess.get_file_as_string(header_path))
	if typeof(parsed) != TYPE_DICTIONARY:
		return _fail(folder, "header_missing_or_unreadable", "header")
	var header: Dictionary = parsed
	for field in ["save_format_version", "minimum_load_version",
			"writing_game_version", "world_identity", "active_mode",
			"raw_snapshot_identity", "manifest"]:
		if not header.has(field):
			return _fail(folder, "header_missing_or_unreadable", "header")
	var version := int(header["save_format_version"])
	var verdict := "load"
	if version > FORMAT_VERSION:
		return _fail(folder, "newer", "header")
	if version < FORMAT_VERSION:
		if version < int(header["minimum_load_version"]) \
				or version < MIN_LOAD_VERSION:
			return _fail(folder, "older_below_minimum", "header")
		if not migrations.has(version):
			return _fail(folder,
				"older_at_or_above_minimum_no_migration", "header")
		verdict = "load_with_stated_migration"
	var manifest: Dictionary = header["manifest"]
	for cls in FILE_CLASSES:
		if not manifest.has(cls):
			return _fail(folder, "missing", cls)
		var files: Dictionary = manifest[cls]
		for fname in files:
			var path := dir + "/" + str(fname)
			if cls == "SAVE-7":
				path = dir + "/raw/objects/" + str(fname)
			if not FileAccess.file_exists(path):
				return _fail(folder, "missing", cls)
			var bytes := FileAccess.get_file_as_bytes(path)
			var want: Dictionary = files[fname]
			if bytes.size() < int(want["size"]):
				return _fail(folder, "truncated", cls)
			if _sha256(bytes) != str(want["sha256"]):
				if cls == "SAVE-7":
					return _fail(folder, "raw_snapshot_mismatch", cls)
				return _fail(folder, "bit_flipped", cls)
	# Snapshot identity recomputed from the files actually present.
	var raw_now := {}
	var raw_files: Dictionary = manifest["SAVE-7"]
	for fname in raw_files:
		raw_now[str(fname)] = FileAccess.get_file_as_string(
			dir + "/raw/objects/" + str(fname))
	if raw_snapshot_id(raw_now) != str(header["raw_snapshot_identity"]):
		return _fail(folder, "raw_snapshot_mismatch", "SAVE-7")
	return {"ok": true, "folder": folder, "verdict": verdict,
		"header": header}

# --- transactional migration tuple (20.14 sections 5/6 cited) ---
# Staging per 20.7 cited: write migrated header to a staging file,
# then a commit marker, then swap. Idempotent by version stamp:
# re-running a completed migration is a no-op. Unknown header
# fields preserved verbatim. Downgrade refused. A staging file
# without a commit marker is a crashed migration: the original
# folder stands, never a loadable mixed-version folder.
static func migrate_header(dir: String, to_version: int,
		crash_after: String = "") -> Dictionary:
	var folder := dir.get_file()
	var header_path := dir + "/" + HEADER_FILE
	var parsed = _parse_json(FileAccess.get_file_as_string(header_path))
	if typeof(parsed) != TYPE_DICTIONARY:
		return _fail(folder, "header_missing_or_unreadable", "header")
	var header: Dictionary = (parsed as Dictionary).duplicate(true)
	var from_version := int(header.get("save_format_version", 0))
	if to_version < from_version:
		return _fail(folder, "downgrade_refused", "header")
	if to_version == from_version:
		return {"ok": true, "folder": folder, "verdict": "no_op",
			"version": from_version}
	header["save_format_version"] = to_version
	header["migrated_from"] = from_version
	var staging := header_path + ".staging"
	var marker := header_path + ".commit"
	var f := FileAccess.open(staging, FileAccess.WRITE)
	if f == null:
		return _fail(folder, "migration_staging_failed", "header")
	f.store_string(JSON.stringify(header))
	f.close()
	if crash_after == "staging":
		return {"ok": false, "folder": folder, "crashed": "staging",
			"error": "interim: migration interrupted before commit"}
	var m := FileAccess.open(marker, FileAccess.WRITE)
	m.store_string(str(to_version))
	m.close()
	if crash_after == "marker":
		return {"ok": false, "folder": folder, "crashed": "marker",
			"error": "interim: migration interrupted after commit marker"}
	return commit_migration(dir)

static func commit_migration(dir: String) -> Dictionary:
	var folder := dir.get_file()
	var header_path := dir + "/" + HEADER_FILE
	var staging := header_path + ".staging"
	var marker := header_path + ".commit"
	if not FileAccess.file_exists(marker):
		# Crashed before commit: discard staging, original stands.
		if FileAccess.file_exists(staging):
			DirAccess.remove_absolute(staging)
		return {"ok": true, "folder": folder,
			"verdict": "recovered_original"}
	if DirAccess.rename_absolute(staging, header_path) != OK:
		return _fail(folder, "migration_commit_failed", "header")
	DirAccess.remove_absolute(marker)
	var parsed = _parse_json(FileAccess.get_file_as_string(header_path))
	return {"ok": true, "folder": folder, "verdict": "migrated",
		"version": int((parsed as Dictionary)["save_format_version"])}
