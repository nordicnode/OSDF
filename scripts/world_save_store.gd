class_name WorldSaveStore
extends RefCounted

## Classic Dwarf Fortress 0.47.05 Saved World Folder Store.
##
## Manages real saved world folders (`region1`, `region2`, ...) under `user://save/<folder>/world.json`
##
## Rules enforced:
##   - Start Playing lists saved worlds by folder name ONLY (no metadata cards, no rename, no delete).
##   - Selecting a folder offers the classic modes: Dwarf Fortress, Adventurer, Legends.
##   - At most ONE active fortress or adventurer per world at a time.
##   - Legends is ONLY available when NO fortress or adventurer is active in that world.
##   - Invalid/locked modes report their exact reason and cannot be launched.

const DfStreamRng = preload("res://scripts/df_stream_rng.gd")
# Explicit preloads: fresh archive staging has no global
# class cache, so class_name globals do not resolve there
# (Prompt 20.12 gate NO VERDICT, audit 28).
const NameGenerator = preload("res://scripts/name_generator.gd")
const TextEntry = preload("res://scripts/text_entry.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const SeededRng = preload("res://scripts/seeded_rng.gd")
const SAVE_ROOT := "user://save"
const WORLD_FILE := "world.json"
const SCHEMA_VERSION := 1
# Prompt 20.6 owner, cited: header/version/compat/corruption/raw
# snapshot contract. Delegation only; no rival scheme here.
const SaveHeaderCompat = preload("res://scripts/save_header_compat.gd")
# Prompt 20 owner, cited: config/sections/backup contract.
const SaveLoadOwner = preload("res://scripts/save_load_world_folders.gd")
# Prompt 20.1 owner, cited: compression/autosave/failure contract.
const AutosaveOwner = preload("res://scripts/autosave_backup_compression.gd")
# Prompt 20.2 owner, cited: slots/naming/collision contract.
const SlotsOwner = preload("res://scripts/autosave_slots_naming.gd")
# Prompt 20.3 owner, cited: save folder anatomy/staging.
const AnatomyOwner = preload("res://scripts/save_folder_anatomy.gd")
# Prompt 20.4 owner, cited: transient inventory/config provenance.
const TransientOwner = preload("res://scripts/transient_state_inventory.gd")
# Prompt 20.7 owner, cited: current staging lifecycle.
const StagingOwner = preload("res://scripts/staging_lifecycle.gd")
# Prompt 20.11 owner, cited: recovery/branch/validation.
const RecoveryOwner = preload("res://scripts/autosave_recovery.gd")
# Prompt 20.12 owner, cited: corrupt-newest recovery flow.
const CorruptOwner = preload("res://scripts/corrupt_recovery.gd")

func save_header_compat() -> Dictionary:
	return {"matrix": SaveHeaderCompat.compatibility_matrix(),
		"taxonomy": SaveHeaderCompat.corruption_taxonomy(),
		"status": SaveHeaderCompat.status()}

func validate_save_folder(dir: String) -> Dictionary:
	return SaveHeaderCompat.validate_folder(dir)

signal hydrated

var _mem_worlds: Dictionary = {}
var _hydrated: bool = false
var debug_force_write_error: String = ""
## Prompt 20.1 disk-full simulation quota; 0 means unlimited.
var debug_max_write_bytes: int = 0
## Test/fixture isolation root; empty means the player save root.
var save_root_override: String = ""
var save_config: Dictionary = {}
## Prompt 20.2: last AUTOBACKUP collision report line.
var last_autobackup_report: String = ""
## Prompt 20.7 fault injection: "", "staging", "copyout".
var debug_fail_stage: String = ""
## Prompt 20.12: corrupt folders detected at listing and
## intact slots protected while recovery is pending.
var recovery_pending: Dictionary = {}

func _root() -> String:
	return save_root_override if not save_root_override.is_empty() else SAVE_ROOT

func _config() -> Dictionary:
	if save_config.is_empty():
		save_config = SaveLoadOwner.load_config()
	if not save_config.has("compressed_saves"):
		save_config["compressed_saves"] = bool(
			AutosaveOwner.load_compression_config().get("compressed_saves", true))
	return save_config
















## Hydrates saved world folders and records from durable browser storage on startup.
func hydrate_from_durable() -> Dictionary:
	# Prompt 20.7 genuine boot rule (staged 2026-12-19):
	# create save/current/ if absent and delete its
	# top-level files before title; subdirectories survive.
	_ensure_save_root()
	var staging_path: String = "%s/%s" % [_root(),
		StagingOwner.STAGING_NAME]
	DirAccess.make_dir_recursive_absolute(staging_path)
	_clear_staging_top_level(staging_path)
	_hydrated = true
	hydrated.emit()
	return {"ok": true, "folders": list_world_folders()}


func ensure_hydrated() -> void:
	if _hydrated:
		return
	await hydrate_from_durable()


## Prompt 20.7: delete top-level files only; genuine
## boot/save clearing preserves subdirectories (raw/).
func _clear_staging_top_level(staging_path: String) -> void:
	var dir := DirAccess.open(staging_path)
	if dir == null:
		return
	var names: Array = []
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		if not dir.current_is_dir():
			names.append(e)
		e = dir.get_next()
	dir.list_dir_end()
	for n in names:
		DirAccess.remove_absolute(staging_path + "/" + str(n))


func _ensure_save_root() -> void:
	if not DirAccess.dir_exists_absolute(_root()):
		DirAccess.make_dir_recursive_absolute(_root())


## Prompt 20.3: write classic anatomy into a folder:
## world.sav (encoded record) + derived .dat slices +
## raw/readme.txt snapshot manifest.
func _write_anatomy(folder_path: String, copy_rec: Dictionary,
		encoded: PackedByteArray) -> bool:
	if not DirAccess.dir_exists_absolute(folder_path):
		if DirAccess.make_dir_recursive_absolute(folder_path) != OK:
			return false
	var wf := FileAccess.open(folder_path + "/"
		+ AnatomyOwner.WORLD_FILE_FORTRESS, FileAccess.WRITE)
	if wf == null:
		return false
	wf.store_buffer(encoded)
	wf.close()
	for name in AnatomyOwner.derived_files(copy_rec):
		var path: String = folder_path + "/" + str(name)
		var parent := path.get_base_dir()
		if not DirAccess.dir_exists_absolute(parent):
			DirAccess.make_dir_recursive_absolute(parent)
		var f := FileAccess.open(path, FileAccess.WRITE)
		if f == null:
			return false
		f.store_string(str(AnatomyOwner.derived_files(copy_rec)[name]))
		f.close()
	return true


func _write_local_mirror(folder: String, copy_rec: Dictionary) -> Dictionary:
	# Prompt 20.1: COMPRESSED_SAVES form chosen at write time;
	# load detects the form in front of it either way.
	var encoded: PackedByteArray = AutosaveOwner.encode_record(
		copy_rec, bool(_config().get("compressed_saves", true)))
	if encoded.is_empty():
		return {"ok": false, "path": "", "error": "Save failed: could not serialize world data."}
	if debug_max_write_bytes > 0 and encoded.size() > debug_max_write_bytes:
		var fm: Dictionary = AutosaveOwner.failure_message("disk_full", folder)
		return {"ok": false, "path": "%s/%s/%s" % [_root(), folder, WORLD_FILE],
			"error": str(fm.get("error", "Save failed: disk full."))}

	_ensure_save_root()
	# Prompt 20.7 staging lifecycle (genuine staged
	# 2026-12-19, PARTIAL for kill/failed-save legs):
	# exactly one data/save/current/, created at boot and
	# cleared of top-level files there; save writes the
	# world file into current first, copies out to the
	# target, then leaves current empty of top-level
	# files. A failure at either stage is loud, preserves
	# the previous target, and leaves current in place.
	var staging_path: String = "%s/%s" % [_root(), StagingOwner.STAGING_NAME]
	if debug_fail_stage == "staging":
		DirAccess.make_dir_recursive_absolute(staging_path)
		var pf := FileAccess.open(staging_path + "/world.sav.tmp", FileAccess.WRITE)
		if pf != null:
			pf.store_string("partial staging write")
			pf.close()
		return {"ok": false, "path": staging_path,
			"error": "Save failed: staging write interrupted in %s; previous save preserved, staging left in place." % staging_path}
	if not _write_anatomy(staging_path, copy_rec, encoded):
		return {"ok": false, "path": staging_path,
			"error": "Save failed: could not write staging folder %s; previous save preserved." % staging_path}
	_clear_stale_files(staging_path, copy_rec, true)
	var folder_path: String = "%s/%s" % [_root(), folder]
	if not DirAccess.dir_exists_absolute(folder_path):
		var mk_err: int = DirAccess.make_dir_recursive_absolute(folder_path)
		if mk_err != OK:
			return {"ok": false, "path": folder_path, "error": "Save failed: could not create folder %s (error %d); staging left in place." % [folder_path, mk_err]}
	var file_path: String = "%s/%s" % [folder_path, WORLD_FILE]
	if debug_fail_stage == "copyout":
		return {"ok": false, "path": file_path,
			"error": "Save failed: copy-out from staging interrupted before commit; previous save preserved, staging left in place."}
	# Copy-out anatomy from current, verified per file.
	# world.json commits last via tmp+rename, so a failed
	# copy never presents a half-copied target as good.
	var derived: Dictionary = AnatomyOwner.derived_files(copy_rec)
	for name in derived:
		var src: String = staging_path + "/" + str(name)
		var dst: String = folder_path + "/" + str(name)
		var parent := dst.get_base_dir()
		if not DirAccess.dir_exists_absolute(parent):
			DirAccess.make_dir_recursive_absolute(parent)
		if DirAccess.copy_absolute(src, dst) != OK:
			return {"ok": false, "path": dst,
				"error": "Save failed: copy-out of %s failed; previous save preserved, staging left in place." % dst}
	if DirAccess.copy_absolute(staging_path + "/" + AnatomyOwner.WORLD_FILE_FORTRESS,
			folder_path + "/" + AnatomyOwner.WORLD_FILE_FORTRESS) != OK:
		return {"ok": false, "path": folder_path,
			"error": "Save failed: copy-out of world file failed; previous save preserved, staging left in place."}
	_clear_stale_files(folder_path, copy_rec, false)
	var tmp_path: String = "%s/%s.tmp" % [folder_path, WORLD_FILE]
	var f: FileAccess = FileAccess.open(tmp_path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "path": file_path, "error": "Save failed: could not open temporary file %s for writing." % tmp_path}
	f.store_buffer(encoded)
	f.flush()
	var write_err: int = f.get_error()
	f.close()
	if write_err != OK:
		DirAccess.remove_absolute(tmp_path)
		return {"ok": false, "path": file_path, "error": "Save failed: disk write error %d while writing %s." % [write_err, tmp_path]}
	# Prompt 20 AUTOBACKUP: rotate the previous good save
	# before committing, so a crash mid-save never
	# overwrites the only good copy. Backups never list.
	if bool(_config().get("autobackup", true)) and FileAccess.file_exists(file_path):
		_rotate_autobackup(folder_path, file_path)
		_write_dated_autobackup_copy(folder, file_path)
	var ren_err: int = DirAccess.rename_absolute(tmp_path, file_path)
	if ren_err != OK:
		DirAccess.remove_absolute(tmp_path)
		return {"ok": false, "path": file_path, "error": "Save failed: could not commit %s (error %d); previous save preserved." % [file_path, ren_err]}
	# Genuine: successful save leaves current/ empty of
	# top-level files (world file moved out).
	_clear_staging_top_level(staging_path)
	return {"ok": true, "path": file_path, "error": ""}


## Prompt 20.7: remove stale known-anatomy files not in
## the new state. In staging this is the one clearing
## circumstance (successful save synchronisation, after
## the new state is safely written); in the target it is
## copy-out mirroring. Foreign files and folders (incl.
## autobackup) are never touched.
func _clear_stale_files(folder_path: String, copy_rec: Dictionary,
		is_staging: bool) -> void:
	var keep: Dictionary = {AnatomyOwner.WORLD_FILE_FORTRESS: true,
		WORLD_FILE: true}
	if is_staging:
		keep.erase(WORLD_FILE)
	for name in AnatomyOwner.derived_files(copy_rec):
		keep[str(name)] = true
	var dir := DirAccess.open(folder_path)
	if dir == null:
		return
	var entries: Array = []
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		entries.append([e, dir.current_is_dir()])
		e = dir.get_next()
	dir.list_dir_end()
	for ent in entries:
		var name := str(ent[0])
		if bool(ent[1]):
			if name == AnatomyOwner.RAW_SNAPSHOT_DIR:
				_clear_stale_raw(folder_path + "/" + name, keep)
			continue
		if keep.has(name):
			continue
		if is_staging or AnatomyOwner.classify(name) != "unknown":
			DirAccess.remove_absolute(folder_path + "/" + name)


func _clear_stale_raw(raw_path: String, keep: Dictionary) -> void:
	var dir := DirAccess.open(raw_path)
	if dir == null:
		return
	var entries: Array = []
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		entries.append(e)
		e = dir.get_next()
	dir.list_dir_end()
	for name in entries:
		if not keep.has(AnatomyOwner.RAW_SNAPSHOT_DIR + "/" + str(name)):
			DirAccess.remove_absolute(raw_path + "/" + str(name))


## Prompt 20.12: primary record present on disk but
## unreadable/invalid. Memory-only seeded worlds are not
## corrupt; anatomy-only world.sav folders judged by it.
func _primary_record_corrupt(folder: String) -> bool:
	var base := "%s/%s" % [_root(), folder]
	if FileAccess.file_exists(base + "/" + WORLD_FILE):
		return _read_record_file(base + "/" + WORLD_FILE, folder).is_empty()
	if FileAccess.file_exists(base + "/" + AnatomyOwner.WORLD_FILE_FORTRESS):
		return _read_record_file(base + "/" + AnatomyOwner.WORLD_FILE_FORTRESS, folder).is_empty()
	return false


func _note_recovery_pending(corrupt_folder: String) -> void:
	if recovery_pending.has(corrupt_folder):
		return
	var intact: Array = []
	var dir: DirAccess = DirAccess.open(_root())
	if dir != null:
		dir.list_dir_begin()
		var entry: String = dir.get_next()
		while not entry.is_empty():
			if dir.current_is_dir() and entry != corrupt_folder 					and AnatomyOwner.is_listable_folder(entry) 					and not _primary_record_corrupt(entry):
				intact.append(entry)
			entry = dir.get_next()
		dir.list_dir_end()
	recovery_pending[corrupt_folder] = intact


## Prompt 20.12: recovery completes only by explicit
## selection of an intact dated copy; clearing pending
## re-enables writes to the protected slots.
func clear_recovery_pending(corrupt_folder: String) -> void:
	recovery_pending.erase(corrupt_folder)


func _protected_by_pending(folder: String) -> bool:
	for corrupt in recovery_pending.keys():
		if folder == str(corrupt):
			return true
		if folder in (recovery_pending[corrupt] as Array):
			return true
	return false


func list_world_folders() -> Array[String]:
	var names_map: Dictionary = {}
	_ensure_save_root()
	var dir: DirAccess = DirAccess.open(_root())
	if dir != null:
		dir.list_dir_begin()
		var entry: String = dir.get_next()
		while not entry.is_empty():
			if dir.current_is_dir() and not entry.begins_with("."):
				var wpath: String = "%s/%s/%s" % [_root(), entry, WORLD_FILE]
				if FileAccess.file_exists(wpath):
					names_map[entry] = true
			entry = dir.get_next()
		dir.list_dir_end()

	for k in _mem_worlds.keys():
		names_map[str(k)] = true

	var folders: Array[String] = []
	for k in names_map.keys():
		var fname: String = str(k)
		if not AnatomyOwner.is_listable_folder(fname):
			continue
		if fname.begins_with("fixture_") or fname.begins_with("fixtures"):
			continue
		if _mem_worlds.has(fname) and _mem_worlds[fname] is Dictionary and bool((_mem_worlds[fname] as Dictionary).get("fixture_forced", false)):
			continue
		# Prompt 20.12: an unreadable/corrupt newest save is
		# detected at listing and silently not listed (staged
		# genuine 0.47.05: no Start Playing, no message, folder
		# untouched). Intact dated copies list as themselves.
		if _primary_record_corrupt(fname):
			_note_recovery_pending(fname)
			continue
		folders.append(fname)
	folders.sort_custom(_sort_region_names)
	return folders


static func _sort_region_names(a: String, b: String) -> bool:
	# Genuine Load Game order staged 2026-12-19 is plain
	# lexicographic: region1, region10, region3.
	return a < b


func has_any_worlds() -> bool:
	return not list_world_folders().is_empty()


func allocate_next_folder() -> String:
	# Prompt 20.2: max region number present + 1; a number
	# present on disk (even foreign or case-variant) is
	# never reused.
	return SlotsOwner.next_region_folder(_all_folder_names())


func _all_folder_names() -> Array:
	var names: Array = []
	_ensure_save_root()
	var dir: DirAccess = DirAccess.open(_root())
	if dir != null:
		dir.list_dir_begin()
		var entry: String = dir.get_next()
		while not entry.is_empty():
			if dir.current_is_dir() and not entry.begins_with("."):
				names.append(entry)
			entry = dir.get_next()
		dir.list_dir_end()
	for k in _mem_worlds.keys():
		if not (str(k) in names):
			names.append(str(k))
	return names


## Prompt 20.2 AUTOBACKUP surface: the previous save is
## copied to a dated sibling folder (accumulating, listed
## in Load Game). A foreign folder in that name is never
## overwritten: skip plus report line.
func _write_dated_autobackup_copy(folder: String, file_path: String) -> void:
	last_autobackup_report = ""
	var prev := _read_record_file(file_path, folder)
	if prev.is_empty():
		return
	var target: String = SlotsOwner.autobackup_folder(folder, prev)
	if target == folder:
		return
	var target_path := "%s/%s" % [_root(), target]
	var ruling: Dictionary = SlotsOwner.copy_target_ruling(
		target, _all_folder_names(),
		FileAccess.file_exists(target_path + "/" + WORLD_FILE))
	if not bool(ruling.get("ok", false)):
		last_autobackup_report = str(ruling.get("report", ""))
		push_warning(last_autobackup_report)
		return
	DirAccess.make_dir_recursive_absolute(target_path)
	DirAccess.copy_absolute(file_path, target_path + "/" + WORLD_FILE)


## Atomic local save with honest error reporting (tmp file + rename;
## previous save preserved on failure). Async name retained for callers.
func save_world_checked_async(folder: String, record: Dictionary) -> Dictionary:
	return save_world_checked(folder, record)


## Synchronous desktop-safe atomic save (retained for compatibility with synchronous callers).
func save_world_checked(folder: String, record: Dictionary) -> Dictionary:
	if folder.is_empty():
		return {"ok": false, "path": "", "error": "Save failed: world folder name is empty."}
	if not debug_force_write_error.is_empty():
		return {"ok": false, "path": "%s/%s/%s" % [_root(), folder, WORLD_FILE], "error": debug_force_write_error}
	# Prompt 20.12: while corrupt-save recovery is pending,
	# no save/autosave/rotation write may overwrite the
	# corrupt slot or any protected intact slot.
	if _protected_by_pending(folder):
		return {"ok": false, "path": "%s/%s/%s" % [_root(), folder, WORLD_FILE],
			"error": "Save deferred: corrupt-save recovery pending for folder %s." % folder}

	# Prompt 20.11 pre-rotation validation: a broken live
	# state halts save+rotation together so successive
	# autosaves cannot rotate every recovery slot to
	# broken copies; prior slots stay byte-identical.
	var decision: Dictionary = RecoveryOwner.rotation_decision(record, folder)
	if not bool(decision.get("ok", false)):
		return {"ok": false, "path": "%s/%s/%s" % [_root(), folder, WORLD_FILE],
			"error": str(decision.get("error", "Save failed: state validation failed."))}
	var copy_rec: Dictionary = record.duplicate(true)
	copy_rec["branch_generation"] = int(copy_rec.get("branch_generation", 0))
	copy_rec["schema"] = SCHEMA_VERSION
	copy_rec["folder"] = folder
	copy_rec["transient_inventory"] = TransientOwner.inventory()
	copy_rec["config_snapshot"] = _config().duplicate(true)
	copy_rec["save_sections"] = SaveLoadOwner.build_sections(copy_rec, _config())

	var local_res: Dictionary = _write_local_mirror(folder, copy_rec)
	if bool(local_res.get("ok", false)):
		_mem_worlds[folder] = copy_rec
	return local_res


func save_world(folder: String, record: Dictionary) -> bool:
	var res: Dictionary = save_world_checked(folder, record)
	return bool(res.get("ok", false))



func _rotate_autobackup(folder_path: String, file_path: String) -> void:
	for i in range(SaveLoadOwner.BACKUP_DEPTH, 0, -1):
		var dst := "%s/autobackup-%d" % [folder_path, i]
		if i == SaveLoadOwner.BACKUP_DEPTH:
			_remove_dir_recursive(dst)
		else:
			var src := "%s/autobackup-%d" % [folder_path, i]
			if DirAccess.dir_exists_absolute(src):
				DirAccess.rename_absolute(src, "%s/autobackup-%d" % [folder_path, i + 1])
	var first := folder_path + "/autobackup-1"
	DirAccess.make_dir_recursive_absolute(first)
	DirAccess.copy_absolute(file_path, first + "/" + WORLD_FILE)


func _remove_dir_recursive(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var entry := dir.get_next()
	while not entry.is_empty():
		var child := path + "/" + entry
		if dir.current_is_dir():
			_remove_dir_recursive(child)
		else:
			DirAccess.remove_absolute(child)
		entry = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)


func _read_record_file(file_path: String, folder: String) -> Dictionary:
	if not FileAccess.file_exists(file_path):
		return {}
	var f := FileAccess.open(file_path, FileAccess.READ)
	if f == null:
		return {}
	var bytes: PackedByteArray = f.get_buffer(f.get_length())
	f.close()
	var decoded: Dictionary = AutosaveOwner.decode_bytes(bytes)
	if bool(decoded.get("ok", false)):
		var rec: Dictionary = decoded.get("record", {}) as Dictionary
		if not bool(SaveLoadOwner.validate_sections(rec).get("ok", false)):
			return {}
		rec["folder"] = folder
		var saved_cfg: Dictionary = rec.get("config_snapshot", {})
		rec["config_provenance"] = TransientOwner.resolve_config(saved_cfg, _config())["provenance"]
		return rec
	return {}


## Load bypassing the memory cache; a torn/corrupt newest save
## recovers the newest valid AUTOBACKUP copy instead of
## respawning a fresh fortress. Recovery is named on the record.
func remember_record(folder: String, record: Dictionary) -> void:
	_mem_worlds[folder] = record.duplicate(true)


## Prompt 20.1: corrupt/version failure names the folder and
## never falls back to a new world or another fortress.
func load_world_checked(folder: String) -> Dictionary:
	var rec := load_world_fresh(folder)
	if rec.is_empty():
		var fm: Dictionary = AutosaveOwner.failure_message("corrupt", folder)
		return {"ok": false, "record": {}, "folder": folder,
			"error": str(fm.get("error", "Failed to load saved world folder %s." % folder))}
	return {"ok": true, "record": rec, "folder": folder, "error": ""}


## Prompt 20.11: dated AUTOBACKUP copy folder form
## <base>-<year>-<month>-<day> (Prompt 20.2 pattern).
func _is_dated_copy_folder(folder: String) -> bool:
	var parts := folder.split("-")
	if parts.size() < 4:
		return false
	for i in range(parts.size() - 3, parts.size()):
		if not parts[i].is_valid_int():
			return false
	return true


func load_world_fresh(folder: String) -> Dictionary:
	if folder.is_empty():
		return {}
	var base := "%s/%s" % [_root(), folder]
	# Prompt 20.1: a crash-leftover temp file is cleaned up,
	# never mistaken for a real save.
	if FileAccess.file_exists(base + "/" + WORLD_FILE + ".tmp"):
		DirAccess.remove_absolute(base + "/" + WORLD_FILE + ".tmp")
	var rec := _read_record_file(base + "/" + WORLD_FILE, folder)
	if rec.is_empty() and not FileAccess.file_exists(base + "/" + WORLD_FILE):
		# Anatomy-only folder (copy/rename): world.sav is
		# the record. A torn world.json is corruption and
		# is never silently rescued by the mirror.
		rec = _read_record_file(base + "/"
			+ AnatomyOwner.WORLD_FILE_FORTRESS, folder)
	if not rec.is_empty():
		# Prompt 20.11 branch identity: loading a dated
		# AUTOBACKUP copy is a recovery-load; the branch
		# marker increments so newest is branch+tick and
		# the abandoned branch is never offered as newest.
		if _is_dated_copy_folder(folder):
			rec = RecoveryOwner.mark_recovery_load(rec, folder)
		_mem_worlds[folder] = rec.duplicate(true)
		return rec
	for i in range(1, SaveLoadOwner.BACKUP_DEPTH + 1):
		var bak := _read_record_file("%s/autobackup-%d/%s" % [base, i, WORLD_FILE], folder)
		if not bak.is_empty():
			bak = RecoveryOwner.mark_recovery_load(bak, "autobackup-%d" % i)
			_mem_worlds[folder] = bak.duplicate(true)
			return bak
	return {}


func load_world(folder: String) -> Dictionary:
	if folder.is_empty():
		return {}
	if _mem_worlds.has(folder):
		return (_mem_worlds[folder] as Dictionary).duplicate(true)
	return load_world_fresh(folder)


func _build_world_record(
	world_seed: int,
	world_seed_str: String,
	worldgen_params: Dictionary,
	start_year: int = 251,
	created_mode: String = "standard"
) -> Dictionary:
	var folder: String = allocate_next_folder()
	var rng_names := DfStreamRng.new(world_seed, 404)
	var gen_fort: String = NameGenerator.generate_fortress_name(rng_names)
	var gen_group: String = NameGenerator.generate_group_name(rng_names)
	var gen_world: String = NameGenerator.generate_world_name(rng_names)
	var gen_adv: String = NameGenerator.generate_dwarf_name(rng_names)
	var gen_art: String = NameGenerator.generate_artifact_name(rng_names)

	var wname: String = TextEntry.sanitize_for_field("world_name", str(worldgen_params.get("world_name", "")), gen_world)
	var fname: String = TextEntry.sanitize_for_field("fortress_name", str(worldgen_params.get("fortress_name", "")), gen_fort)
	var gname: String = TextEntry.sanitize_for_field("group_name", str(worldgen_params.get("group_name", "")), gen_group)
	var aname: String = TextEntry.sanitize_for_field("adventurer_name", str(worldgen_params.get("adventurer_name", "")), gen_adv)

	var params: Dictionary = worldgen_params.duplicate(true)
	params["world_seed"] = world_seed
	params["world_seed_str"] = world_seed_str
	params["world_name"] = wname
	params["fortress_name"] = fname
	params["group_name"] = gname
	params["adventurer_name"] = aname

	var bdef: Dictionary = BiomeTable.get_embark_biome(str(params.get("primary_biome", "temperate_grassland")))
	var legends: Array[Dictionary] = _generate_world_legends(
		world_seed, wname, fname, gname, aname, gen_art, str(bdef["name"]), start_year
	)

	return {
		"schema": SCHEMA_VERSION,
		"folder": folder,
		"world_name": wname,
		"fortress_name": fname,
		"group_name": gname,
		"adventurer_name": aname,
		"world_seed": world_seed,
		"world_seed_str": world_seed_str,
		"start_year": start_year,
		"worldgen_params": params,
		"active_mode": "",
		"fortress_sim": {},
		"adventurer_state": {},
		"legends_entries": legends,
		"created_mode": created_mode,
	}


## Creates and durably persists a real world record from worldgen parameters.
func create_world_async(
	world_seed: int,
	world_seed_str: String,
	worldgen_params: Dictionary,
	start_year: int = 251,
	created_mode: String = "standard"
) -> Dictionary:
	var record: Dictionary = _build_world_record(world_seed, world_seed_str, worldgen_params, start_year, created_mode)
	var folder: String = str(record["folder"])
	var res: Dictionary = await save_world_checked_async(folder, record)
	res["record"] = record
	res["folder"] = folder
	return res


## Synchronous create_world retained for desktop/test callers.
func create_world(
	world_seed: int,
	world_seed_str: String,
	worldgen_params: Dictionary,
	start_year: int = 251,
	created_mode: String = "standard"
) -> Dictionary:
	var record: Dictionary = _build_world_record(world_seed, world_seed_str, worldgen_params, start_year, created_mode)
	save_world(str(record["folder"]), record)
	return record


static func _generate_world_legends(
	seed_val: int,
	wname: String,
	fname: String,
	gname: String,
	aname: String,
	art_name: String,
	biome_name: String,
	start_year: int
) -> Array[Dictionary]:
	var rng := SeededRng.new(seed_val, 707)
	var civ_name: String = NameGenerator.generate_group_name(rng)
	var site_name: String = NameGenerator.generate_fortress_name(rng)
	var beast_name: String = NameGenerator.generate_dwarf_name(rng)
	var y_age1: int = maxi(1, start_year / 5)
	var y_age2: int = maxi(y_age1 + 1, start_year / 2)
	var y_age3: int = maxi(y_age2 + 1, start_year - 12)
	return [
		{
			"id": "world_genesis",
			"category": "Worlds",
			"title": wname,
			"year": 1,
			"summary": "In the year 1, %s took shape under %s skies (Seed %d)." % [wname, biome_name, seed_val],
		},
		{
			"id": "civ_founding",
			"category": "Civilizations",
			"title": civ_name,
			"year": y_age1,
			"summary": "In year %d, the dwarven civilization %s established its mountainhome at %s." % [y_age1, civ_name, site_name],
		},
		{
			"id": "artifact_forged",
			"category": "Artifacts",
			"title": art_name,
			"year": y_age2,
			"summary": "In year %d, %s was forged in %s and celebrated across %s." % [y_age2, art_name, site_name, wname],
		},
		{
			"id": "historical_figure",
			"category": "Historical Figures",
			"title": aname,
			"year": y_age3,
			"summary": "In year %d, %s became renowned among %s after confronting %s." % [y_age3, aname, gname, beast_name],
		},
		{
			"id": "expedition_charter",
			"category": "Sites",
			"title": fname,
			"year": start_year,
			"summary": "In year %d, %s chartered an expedition toward %s in %s." % [start_year, gname, fname, biome_name],
		},
	]


## Classic DF 0.47.05 mode availability & lock-reason rules for a selected world folder.
##   - At most ONE active fortress or adventurer per world.
##   - Legends is ONLY available when NO fortress or adventurer is active in that world.
static func get_world_modes(record: Dictionary) -> Array[Dictionary]:
	var active_mode: String = str(record.get("active_mode", ""))
	var has_fortress: bool = (active_mode == "fortress")
	var has_adventurer: bool = (active_mode == "adventurer")
	var has_any_active: bool = has_fortress or has_adventurer

	var df_avail: bool = not has_adventurer
	var df_reason: String = ""
	if has_adventurer:
		df_reason = "Locked: This world already has an active Adventurer (one active fortress or adventurer per world)."

	var adv_avail: bool = not has_fortress
	var adv_reason: String = ""
	if has_fortress:
		adv_reason = "Locked: This world already has an active Fortress (one active fortress or adventurer per world)."

	var leg_avail: bool = not has_any_active
	var leg_reason: String = ""
	if has_fortress:
		leg_reason = "Locked: Legends is only available when no Fortress or Adventurer is active in this world (retire or abandon first)."
	elif has_adventurer:
		leg_reason = "Locked: Legends is only available when no Fortress or Adventurer is active in this world (retire first)."

	var out: Array[Dictionary] = [
		{
			"id": "fortress",
			"label": "Dwarf Fortress",
			"available": df_avail,
			"reason": df_reason,
		},
		{
			"id": "adventurer",
			"label": "Adventurer",
			"available": adv_avail,
			"reason": adv_reason,
		},
	]
	if not has_any_active: # Prompt 10.3: Legends absent when active, never greyed
		out.append({"id": "legends", "label": "Legends", "available": leg_avail, "reason": leg_reason})
	return out
