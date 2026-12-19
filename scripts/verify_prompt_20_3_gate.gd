extends SceneTree

## Prompt 20.3 gate PARTIAL. Mechanical self-test plus
## genuine-listing-pinned anatomy: staging current/ used
## and never listed, classic file names only, OS rename,
## copy identity, missing-file named, census/verify rows.
## Not a genuine staged match.

func _remove_tree(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var entry := dir.get_next()
	while not entry.is_empty():
		var child := path + "/" + entry
		if dir.current_is_dir():
			_remove_tree(child)
		else:
			DirAccess.remove_absolute(child)
		entry = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)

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

func _init() -> void:
	var fails := 0
	var A = load("res://scripts/save_folder_anatomy.gd")
	var Store = load("res://scripts/world_save_store.gd")
	if str(A.status()["status"]) != "PARTIAL" \
			or A.verify_table().size() != 8 \
			or A.inventory_table().size() != 7 \
			or A.census().size() != 30:
		fails += 1
		print("FAIL tables/census ", A.census().size())
	# Classification exact, invented names foreign.
	var cases := {"world.sav": "SAVE-1", "world.dat": "SAVE-1",
		"unit-0.dat": "SAVE-3", "unit-1408.dat": "SAVE-3",
		"site-431.dat": "SAVE-2", "feature-5-5.dat": "SAVE-4",
		"art_image-4.dat": "SAVE-5",
		"region_snapshot-1050.dat": "SAVE-6",
		"raw": "SAVE-7", "world.json": "unknown",
		"unit-x.dat": "unknown", "savegame.sav": "unknown"}
	for k in cases:
		if A.classify(k) != cases[k]:
			fails += 1
			print("FAIL classify ", k, " ", A.classify(k))
	if A.is_listable_folder("current") or not A.is_listable_folder("region1"):
		fails += 1
		print("FAIL listable")
	var root := "user://gate_20_3"
	_remove_tree(root)
	var store = Store.new()
	store.save_root_override = root
	var rec := {"world_name": "Slozgo Angstur",
		"fortress_name": "Zokunthob", "start_year": 1053,
		"active_mode": "fortress",
		"fortress_sim": {"tick": 0, "creatures": [
			{"id": 0, "name": "a"}, {"id": 7, "name": "b"}]},
		"legends_entries": [{"kind": "art", "name": "x"}]}
	var res: Dictionary = store.save_world_checked("region1", rec)
	if not bool(res.get("ok", false)):
		fails += 1
		print("FAIL save ", res)
	# Genuine staged 2026-12-19: successful save leaves
	# current/ empty of top-level files, never listed.
	if FileAccess.file_exists(root + "/current/world.sav") \
			or not DirAccess.dir_exists_absolute(root + "/current"):
		fails += 1
		print("FAIL staging not empty after save")
	if store.list_world_folders() != ["region1"]:
		fails += 1
		print("FAIL list ", store.list_world_folders())
	# Target anatomy: classic names present.
	var names := _names(root + "/region1")
	for want in ["world.sav", "unit-0.dat", "unit-7.dat",
			"region_snapshot-1053.dat", "art_image-0.dat", "raw"]:
		if not (want in names):
			fails += 1
			print("FAIL anatomy missing ", want, " ", names)
	var val: Dictionary = A.validate_anatomy(names, "fortress")
	if not bool(val["ok"]):
		fails += 1
		print("FAIL validate ", val)
	var val2: Dictionary = A.validate_anatomy(["unit-0.dat"], "fortress")
	if bool(val2["ok"]) or not ("world.sav" in val2["missing"]):
		fails += 1
		print("FAIL missing named ", val2)
	# Delete staging closed, load still works.
	_remove_tree(root + "/current")
	var loaded: Dictionary = store.load_world_fresh("region1")
	if str(loaded.get("fortress_name", "")) != "Zokunthob":
		fails += 1
		print("FAIL load after staging delete")
	# OS rename: lists, loads, saves back under new name.
	DirAccess.rename_absolute(root + "/region1", root + "/myfort")
	store = Store.new() # relaunch: no memory cache
	store.save_root_override = root
	if store.list_world_folders() != ["myfort"]:
		fails += 1
		print("FAIL renamed list ", store.list_world_folders())
	var loaded2: Dictionary = store.load_world_fresh("myfort")
	loaded2["fortress_sim"] = {"tick": 1200, "creatures": []}
	if not bool(store.save_world_checked("myfort", loaded2).get("ok", false)) \
			or not FileAccess.file_exists(root + "/myfort/world.sav"):
		fails += 1
		print("FAIL save back renamed")
	# Copy loads identically (hash of world.sav bytes).
	DirAccess.make_dir_recursive_absolute(root + "/copy1")
	for n in _names(root + "/myfort"):
		if n == "raw" or n.begins_with("autobackup"):
			continue
		DirAccess.copy_absolute(root + "/myfort/" + n,
			root + "/copy1/" + n)
	DirAccess.make_dir_recursive_absolute(root + "/copy1/raw")
	DirAccess.copy_absolute(root + "/myfort/raw/readme.txt",
		root + "/copy1/raw/readme.txt")
	var h1 := FileAccess.get_file_as_bytes(root + "/myfort/world.sav").hex_encode()
	var h2 := FileAccess.get_file_as_bytes(root + "/copy1/world.sav").hex_encode()
	var loaded3: Dictionary = store.load_world_fresh("copy1")
	if h1 != h2 or str(loaded3.get("fortress_name", "")) != "Zokunthob":
		fails += 1
		print("FAIL copy identity")
	# Torn world files: fails cleanly naming folder.
	for p in [root + "/copy1/world.json", root + "/copy1/world.sav"]:
		var f := FileAccess.open(p, FileAccess.WRITE)
		f.store_string("torn")
		f.close()
	var bad: Dictionary = store.load_world_checked("copy1")
	if bool(bad.get("ok", true)) or not str(bad.get("error", "")).contains("copy1"):
		fails += 1
		print("FAIL torn named ", bad)
	print("PROMPT20.3 GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
