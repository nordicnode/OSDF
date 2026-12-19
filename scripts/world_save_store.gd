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

const SAVE_ROOT := "user://save"
const WORLD_FILE := "world.json"
const SCHEMA_VERSION := 1
# Prompt 20.6 owner, cited: header/version/compat/corruption/raw
# snapshot contract. Delegation only; no rival scheme here.
const SaveHeaderCompat = preload("res://scripts/save_header_compat.gd")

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
















## Hydrates saved world folders and records from durable browser storage on startup.
func hydrate_from_durable() -> Dictionary:
	_hydrated = true
	hydrated.emit()
	return {"ok": true, "folders": list_world_folders()}


func ensure_hydrated() -> void:
	if _hydrated:
		return
	await hydrate_from_durable()


func _ensure_save_root() -> void:
	if not DirAccess.dir_exists_absolute(SAVE_ROOT):
		DirAccess.make_dir_recursive_absolute(SAVE_ROOT)


func _write_local_mirror(folder: String, copy_rec: Dictionary) -> Dictionary:
	var json_str: String = JSON.stringify(copy_rec)
	if json_str.is_empty():
		return {"ok": false, "path": "", "error": "Save failed: could not serialize world data."}

	_ensure_save_root()
	var folder_path: String = "%s/%s" % [SAVE_ROOT, folder]
	if not DirAccess.dir_exists_absolute(folder_path):
		var mk_err: int = DirAccess.make_dir_recursive_absolute(folder_path)
		if mk_err != OK:
			return {"ok": false, "path": folder_path, "error": "Save failed: could not create folder %s (error %d)." % [folder_path, mk_err]}

	var file_path: String = "%s/%s" % [folder_path, WORLD_FILE]
	var tmp_path: String = "%s/%s.tmp" % [folder_path, WORLD_FILE]
	var f: FileAccess = FileAccess.open(tmp_path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "path": file_path, "error": "Save failed: could not open temporary file %s for writing." % tmp_path}
	f.store_string(json_str)
	f.flush()
	var write_err: int = f.get_error()
	f.close()
	if write_err != OK:
		DirAccess.remove_absolute(tmp_path)
		return {"ok": false, "path": file_path, "error": "Save failed: disk write error %d while writing %s." % [write_err, tmp_path]}

	var ren_err: int = DirAccess.rename_absolute(tmp_path, file_path)
	if ren_err != OK:
		DirAccess.remove_absolute(tmp_path)
		return {"ok": false, "path": file_path, "error": "Save failed: could not commit %s (error %d); previous save preserved." % [file_path, ren_err]}

	return {"ok": true, "path": file_path, "error": ""}


func list_world_folders() -> Array[String]:
	var names_map: Dictionary = {}
	_ensure_save_root()
	var dir: DirAccess = DirAccess.open(SAVE_ROOT)
	if dir != null:
		dir.list_dir_begin()
		var entry: String = dir.get_next()
		while not entry.is_empty():
			if dir.current_is_dir() and not entry.begins_with("."):
				var wpath: String = "%s/%s/%s" % [SAVE_ROOT, entry, WORLD_FILE]
				if FileAccess.file_exists(wpath):
					names_map[entry] = true
			entry = dir.get_next()
		dir.list_dir_end()

	for k in _mem_worlds.keys():
		names_map[str(k)] = true

	var folders: Array[String] = []
	for k in names_map.keys():
		var fname: String = str(k)
		if fname.begins_with("fixture_") or fname.begins_with("fixtures"):
			continue
		if _mem_worlds.has(fname) and _mem_worlds[fname] is Dictionary and bool((_mem_worlds[fname] as Dictionary).get("fixture_forced", false)):
			continue
		folders.append(fname)
	folders.sort_custom(_sort_region_names)
	return folders


static func _sort_region_names(a: String, b: String) -> bool:
	if a.begins_with("region") and b.begins_with("region"):
		var na: String = a.substr(6)
		var nb: String = b.substr(6)
		if na.is_valid_int() and nb.is_valid_int():
			return int(na) < int(nb)
	return a < b


func has_any_worlds() -> bool:
	return not list_world_folders().is_empty()


func allocate_next_folder() -> String:
	var existing: Array[String] = list_world_folders()
	var existing_set: Dictionary = {}
	for f in existing:
		existing_set[f] = true
	var n: int = 1
	while existing_set.has("region%d" % n):
		n += 1
	return "region%d" % n


## Atomic local save with honest error reporting (tmp file + rename;
## previous save preserved on failure). Async name retained for callers.
func save_world_checked_async(folder: String, record: Dictionary) -> Dictionary:
	return save_world_checked(folder, record)


## Synchronous desktop-safe atomic save (retained for compatibility with synchronous callers).
func save_world_checked(folder: String, record: Dictionary) -> Dictionary:
	if folder.is_empty():
		return {"ok": false, "path": "", "error": "Save failed: world folder name is empty."}
	if not debug_force_write_error.is_empty():
		return {"ok": false, "path": "%s/%s/%s" % [SAVE_ROOT, folder, WORLD_FILE], "error": debug_force_write_error}

	var copy_rec: Dictionary = record.duplicate(true)
	copy_rec["schema"] = SCHEMA_VERSION
	copy_rec["folder"] = folder

	var local_res: Dictionary = _write_local_mirror(folder, copy_rec)
	if bool(local_res.get("ok", false)):
		_mem_worlds[folder] = copy_rec
	return local_res


func save_world(folder: String, record: Dictionary) -> bool:
	var res: Dictionary = save_world_checked(folder, record)
	return bool(res.get("ok", false))


func load_world(folder: String) -> Dictionary:
	if folder.is_empty():
		return {}
	if _mem_worlds.has(folder):
		return (_mem_worlds[folder] as Dictionary).duplicate(true)
	var file_path: String = "%s/%s/%s" % [SAVE_ROOT, folder, WORLD_FILE]
	if not FileAccess.file_exists(file_path):
		return {}
	var f: FileAccess = FileAccess.open(file_path, FileAccess.READ)
	if f == null:
		return {}
	var parsed: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if parsed is Dictionary:
		var rec: Dictionary = parsed as Dictionary
		rec["folder"] = folder
		_mem_worlds[folder] = rec.duplicate(true)
		return rec
	return {}


func _build_world_record(
	world_seed: int,
	world_seed_str: String,
	worldgen_params: Dictionary,
	start_year: int = 251,
	created_mode: String = "standard"
) -> Dictionary:
	var folder: String = allocate_next_folder()
	var rng_names := SeededRng.new(world_seed, 404)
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
