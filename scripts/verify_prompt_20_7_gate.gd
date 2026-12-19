extends SceneTree

## Prompt 20.7 gate PARTIAL. Genuine staged 2026-12-19:
## boot creates current/ and deletes its top-level files
## (subdirectories survive), leftover never listed, save
## writes current/world.sav then moves it out leaving
## current empty, sibling hashes unchanged. Kill-at-
## stage and failed-save genuine legs uncaptured.
## Open: VRF-20.7-staging-create-sync,
## VRF-20.7-leftover-current, VRF-20.7-deletion-safety,
## VRF-20.7-staging-replication.

func _remove_tree(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		var child := path + "/" + e
		if dir.current_is_dir():
			_remove_tree(child)
		else:
			DirAccess.remove_absolute(child)
		e = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)

func _tree_hash(path: String) -> String:
	var parts: Array = []
	_collect(path, path, parts)
	parts.sort()
	return "|".join(parts).sha256_text()

func _collect(base: String, path: String, parts: Array) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		parts.append("MISSING:" + path)
		return
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		var child := path + "/" + e
		if dir.current_is_dir():
			_collect(base, child, parts)
		else:
			parts.append(child.trim_prefix(base) + "=" \
				+ FileAccess.get_file_as_bytes(child).hex_encode().sha256_text())
		e = dir.get_next()
	dir.list_dir_end()

func _names(path: String) -> Array:
	var out: Array = []
	var dir := DirAccess.open(path)
	if dir == null:
		return out
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		out.append(e)
		e = dir.get_next()
	dir.list_dir_end()
	out.sort()
	return out

func _plant(path: String, text: String) -> void:
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	var f := FileAccess.open(path, FileAccess.WRITE)
	f.store_string(text)
	f.close()

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/staging_lifecycle.gd")
	var Store = load("res://scripts/world_save_store.gd")
	if str(O.status()["status"]) != "PARTIAL" \
			or O.verify_rows().size() != 4 \
			or O.census().size() != 4 + 33 \
			or O.STAGING_COUNT != 1:
		fails += 1
		print("FAIL tables ", O.census().size())
	for t in ["load", "list", "listing_saves", ""]:
		if O.may_create_staging(t):
			fails += 1
			print("FAIL may_create ", t)
	for t in ["boot", "manual_save", "autosave", "retire_save",
			"abandon_save", "death_save"]:
		if not O.may_create_staging(t):
			fails += 1
			print("FAIL may_create save ", t)
	for cls in ["complete", "partial_missing_world", "empty",
			"foreign_file"]:
		var a: Dictionary = O.boot_leftover_action(cls)
		if int(a["recovery_prompts"]) != 0 \
				or str(a["action"]) != "delete_top_level_files_keep_subdirs" \
				or bool(a["listed"]) or bool(a["promoted"]) \
				or bool(a["bytes_untouched"]):
			fails += 1
			print("FAIL leftover action ", a)
	if O.classify_leftover([]) != "empty" \
			or O.classify_leftover(["world.dat", "unit-81.dat"]) != "complete" \
			or O.classify_leftover(["unit-81.dat"]) != "partial_missing_world" \
			or O.classify_leftover(["notes.txt"]) != "foreign_file":
		fails += 1
		print("FAIL classify leftover")
	if not O.may_clear_current("boot", false) \
			or O.may_clear_current("successful_save_synchronisation", false) \
			or not O.may_clear_current("successful_save_synchronisation", true) \
			or O.may_delete_folder("region1", "successful_save_synchronisation") \
			or O.may_delete_folder("current", "boot"):
		fails += 1
		print("FAIL deletion rulings")
	var w: Dictionary = O.waiver_scope()
	if not str(w["cite"]).contains("28.10") \
			or not str(w["staging"]).contains("not waived"):
		fails += 1
		print("FAIL waiver scope ", w)

	var root := "/tmp/osdf-207-gate"
	_remove_tree(root)
	DirAccess.make_dir_recursive_absolute(root)
	var store = Store.new()
	store.save_root_override = root
	# Fresh boot: genuine creates current/ empty.
	store.hydrate_from_durable()
	if store.list_world_folders() != [] \
			or not DirAccess.dir_exists_absolute(root + "/current") \
			or _names(root + "/current") != []:
		fails += 1
		print("FAIL boot staging ", _names(root))
	var rec := {"world_name": "Slozgo Angstur",
		"fortress_name": "Zokunthob", "start_year": 1053,
		"active_mode": "fortress",
		"fortress_sim": {"tick": 0, "creatures": [{"id": 0, "name": "a"}]}}
	# Sibling region2 planted; hash must never change.
	_plant(root + "/region2/world.json", JSON.stringify({"world_name": "Sibling", "fortress_name": "SiblingFort", "start_year": 1053, "active_mode": "fortress"}))
	_plant(root + "/region2/notes.txt", "keep me")
	var sibling_hash := _tree_hash(root + "/region2")
	# First save: exactly one staging, left empty after
	# (genuine), target world files written.
	var res: Dictionary = store.save_world_checked("region1", rec)
	if not bool(res.get("ok", false)) \
			or FileAccess.file_exists(root + "/current/world.sav") \
			or _names(root).count("current") != 1:
		fails += 1
		print("FAIL first save ", res, _names(root))
	if FileAccess.get_file_as_bytes(root + "/region1/world.sav") \
			!= FileAccess.get_file_as_bytes(root + "/region1/world.json"):
		fails += 1
		print("FAIL target world bytes differ")
	if store.list_world_folders() != ["region1", "region2"]:
		fails += 1
		print("FAIL list after save ", store.list_world_folders())
	# Genuine lexicographic order: region1, region10, region3.
	for extra in ["region10", "region3"]:
		_plant(root + "/" + extra + "/world.json",
			JSON.stringify(rec))
	if store.list_world_folders() != ["region1", "region10",
			"region2", "region3"]:
		fails += 1
		print("FAIL lexicographic order ", store.list_world_folders())
	_remove_tree(root + "/region10")
	_remove_tree(root + "/region3")
	# Loading creates nothing new; sibling untouched.
	store = Store.new()
	store.save_root_override = root
	if str(store.load_world_fresh("region1").get("fortress_name", "")) != "Zokunthob" \
			or _tree_hash(root + "/region2") != sibling_hash:
		fails += 1
		print("FAIL load/sibling")
	# Leftover classes: boot deletes top-level files,
	# subdirectories survive, never listed.
	for plant in [["world.dat", "complete"], ["unit-9.dat", "partial"],
			["notes.txt", "foreign"]]:
		_remove_tree(root + "/current")
		_plant(root + "/current/" + str(plant[0]), str(plant[1]))
		_plant(root + "/current/world.json", "planted-listable-trap")
		_plant(root + "/current/raw/keep.txt", "subdir survives")
		store = Store.new()
		store.save_root_override = root
		store.hydrate_from_durable()
		var listed: Array = store.list_world_folders()
		store.load_world_fresh("region1")
		if _names(root + "/current") != ["raw"] \
				or not FileAccess.file_exists(root + "/current/raw/keep.txt") \
				or listed != ["region1", "region2"] \
				or _tree_hash(root + "/region2") != sibling_hash:
			fails += 1
			print("FAIL leftover ", plant, " ", listed)
	# Empty leftover.
	_remove_tree(root + "/current")
	DirAccess.make_dir_recursive_absolute(root + "/current")
	store = Store.new()
	store.save_root_override = root
	if store.list_world_folders() != ["region1", "region2"] \
			or not DirAccess.dir_exists_absolute(root + "/current"):
		fails += 1
		print("FAIL empty leftover")
	# Next successful save replaces current, stale cleared.
	_plant(root + "/current/unit-999.dat", "stale")
	_plant(root + "/current/foreign.txt", "stale foreign")
	_plant(root + "/region1/unit-999.dat", "stale target")
	_plant(root + "/region1/keep-foreign.txt", "foreign target")
	var rec2 := rec.duplicate(true)
	rec2["fortress_sim"] = {"tick": 1200, "creatures": [{"id": 3, "name": "b"}]}
	if not bool(store.save_world_checked("region1", rec2).get("ok", false)) \
			or FileAccess.file_exists(root + "/current/unit-999.dat") \
			or FileAccess.file_exists(root + "/current/foreign.txt") \
			or FileAccess.file_exists(root + "/current/world.json") \
			or FileAccess.file_exists(root + "/current/unit-3.dat") \
			or FileAccess.file_exists(root + "/region1/unit-999.dat") \
			or not FileAccess.file_exists(root + "/region1/keep-foreign.txt") \
			or _tree_hash(root + "/region2") != sibling_hash:
		fails += 1
		print("FAIL replace/stale ", _names(root + "/current"))
	# Kill during staging: loud, previous intact, current left.
	for stage in ["staging", "copyout"]:
		store.debug_fail_stage = stage
		var bad: Dictionary = store.save_world_checked("region1",
			{"world_name": "X", "fortress_name": "Clobbered",
			"start_year": 1054})
		store.debug_fail_stage = ""
		store = Store.new()
		store.save_root_override = root
		var after: Dictionary = store.load_world_fresh("region1")
		if bool(bad.get("ok", true)) \
				or str(bad.get("error", "")).is_empty() \
				or str(after.get("fortress_name", "")) != "Zokunthob" \
				or not DirAccess.dir_exists_absolute(root + "/current") \
				or _tree_hash(root + "/region2") != sibling_hash:
			fails += 1
			print("FAIL kill ", stage, " ", bad, " ", after.get("fortress_name", ""))
	# Disk-full: loud, previous intact, current left in place.
	store.debug_max_write_bytes = 8
	var full: Dictionary = store.save_world_checked("region1", rec2)
	store.debug_max_write_bytes = 0
	store = Store.new()
	store.save_root_override = root
	if bool(full.get("ok", true)) \
			or str(store.load_world_fresh("region1").get("fortress_name", "")) != "Zokunthob" \
			or not DirAccess.dir_exists_absolute(root + "/current"):
		fails += 1
		print("FAIL disk-full ", full)
	# Manual deletion closed: boot recreates current empty.
	_remove_tree(root + "/current")
	store = Store.new()
	store.save_root_override = root
	store.hydrate_from_durable()
	if store.list_world_folders() != ["region1", "region1-01053-01-01", "region2"] \
			or not DirAccess.dir_exists_absolute(root + "/current") \
			or _names(root + "/current") != [] \
			or str(store.load_world_fresh("region1").get("fortress_name", "")) != "Zokunthob":
		fails += 1
		print("FAIL manual deletion ", store.list_world_folders(), " ", _names(root))
	_remove_tree(root)
	print("PROMPT20.7 ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails else 0)
