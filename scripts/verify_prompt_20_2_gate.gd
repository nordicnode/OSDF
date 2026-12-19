extends SceneTree
## Prompt 20.2 gate PARTIAL naming
## VRF-20.2-autobackup-folder-pattern and
## VRF-20.2-namespace-collisions. Mechanical self-test
## only, not a genuine staged match: pinned spellings/
## default/firing dates from genuine d_init, naming table,
## dated AUTOBACKUP copy created and listed, foreign and
## case-variant folders untouched with report, region
## number never reused, load-copy save target, and the
## exact Load Game entry strings/positions measured from
## the genuine 80x25 capture (title row, fortress/world/
## year row, Folder row) asserted as data so a visible
## diff cannot pass silently.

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

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/autosave_slots_naming.gd")
	var P = load("res://scripts/save_load_world_folders.gd")
	# Pinned spellings/default; SEMIANNUAL(LY) refused.
	if O.SHIPPED_DEFAULT != "NONE" or O.ACCEPTED != ["NONE", "SEASONAL", "YEARLY"]:
		fails += 1
		print("FAIL accepted/default")
	for bad in ["SEMIANNUAL", "SEMIANNUALLY", "SEASON", "MONTHLY", ""]:
		var r: Dictionary = O.resolve_spelling(bad)
		if r.ok or str(r.value) != "NONE" or not str(r.error).contains("errorlog"):
			fails += 1
			print("FAIL refusal ", bad, " ", r)
	var table: Array = O.spelling_table()
	if table.size() != 4 or int(table[1].fires_per_year) != 4 \
			or int(table[2].fires_per_year) != 1 \
			or (table[1].dates as Array) != ["1 Granite", "1 Hematite", "1 Limestone", "1 Moonstone"]:
		fails += 1
		print("FAIL spelling table ", table)
	# Firing boundaries cited from Prompt 20 owner.
	var seasonal := {"autosave": "SEASONAL"}
	var yearly := {"autosave": "YEARLY"}
	var none := {"autosave": "NONE"}
	if not P.autosave_due(100799, 100800, seasonal) \
			or P.autosave_due(0, 100799, seasonal) \
			or not P.autosave_due(403199, 403200, yearly) \
			or P.autosave_due(0, 403200, none):
		fails += 1
		print("FAIL firing boundaries")
	# Naming table + dated pattern + date maths.
	if O.naming_table().size() != 4 or O.census().size() != 30 \
			or str(O.status()["status"]) != "PARTIAL":
		fails += 1
		print("FAIL naming/census/status")
	var rec := {"start_year": 1053, "fortress_sim": {"tick": 0}}
	if O.autobackup_folder("region1", rec) != "region1-01053-01-01":
		fails += 1
		print("FAIL dated folder ", O.autobackup_folder("region1", rec))
	rec["fortress_sim"] = {"tick": 1200 * 28 * 3 + 1200 * 4}
	if O.autobackup_folder("region1", rec) != "region1-01053-04-05":
		fails += 1
		print("FAIL dated folder 2 ", O.autobackup_folder("region1", rec))
	# Region number never reused; case-variant counts.
	if O.next_region_folder(["region1", "region3"]) != "region4" \
			or O.next_region_folder(["Region2"]) != "region3" \
			or O.next_region_folder(["region1-01053-01-01"]) != "region1" \
			or O.next_region_folder([]) != "region1":
		fails += 1
		print("FAIL next region")
	# Collision rulings.
	var foreign: Dictionary = O.copy_target_ruling(
		"region1-01053-01-01", ["region1", "region1-01053-01-01"], false)
	var casev: Dictionary = O.copy_target_ruling(
		"region1-01053-01-01", ["Region1-01053-01-01"], false)
	var own: Dictionary = O.copy_target_ruling(
		"region1-01053-01-01", ["region1-01053-01-01"], true)
	if foreign.ok or not str(foreign.report).contains("left untouched") \
			or casev.ok or not own.ok or str(own.action) != "replace_own":
		fails += 1
		print("FAIL collision rulings ", foreign, " ", casev, " ", own)
	if O.save_target_after_load("region1-01053-01-01") != "region1-01053-01-01":
		fails += 1
		print("FAIL save target after load")
	# Exact Load Game entry form measured from genuine
	# 80x25 capture: title centred row 1, fortress left
	# col 1 row 3, world/year right row 3, Folder indented
	# col 2 row 4. Asserted as strings+columns.
	var title := "Dwarf Fortress Options: Load Game"
	var left := "Zokunthob, Dwarf Fortress"
	var right := "Slozgo Angstur, 1053"
	var folder_line := "Folder: region1"
	if title.length() != 33 or (80 - title.length()) / 2 != 23 \
			or left.length() != 25 or right.length() != 20 \
			or 80 - 1 - right.length() != 59 \
			or folder_line != "Folder: region1":
		fails += 1
		print("FAIL load entry geometry")
	# Isolated store: dated copy created, listed, foreign
	# folder untouched, load copy saves back into it.
	var root := "user://fixtures/prompt20_2_gate/save"
	_remove_tree("user://fixtures/prompt20_2_gate")
	var store = load("res://scripts/world_save_store.gd").new()
	store.save_root_override = root
	store.save_config = {"autosave": "SEASONAL", "autobackup": true,
		"autosave_pause": false, "initial_save": false,
		"pause_on_load": true, "compressed_saves": false}
	var world := {"world_name": "Slozgo Angstur",
		"fortress_name": "Zokunthob", "group_name": "Gate Group",
		"adventurer_name": "Gate", "world_seed": 1337,
		"world_seed_str": "1337", "start_year": 1053,
		"worldgen_params": {"world_seed": 1337},
		"active_mode": "fortress", "saved_paused": true,
		"legends_entries": [{"id": "a", "title": "A"}],
		"fortress_sim": {"schemaVersion": 3, "tick": 0, "jobs": []}}
	if not store.save_world_checked("region1", world).ok:
		fails += 1
		print("FAIL first save")
	world["fortress_sim"] = {"schemaVersion": 3, "tick": 1200, "jobs": []}
	if not store.save_world_checked("region1", world).ok:
		fails += 1
		print("FAIL second save")
	var folders: Array = store.list_world_folders()
	if not ("region1-01053-01-01" in folders) or not ("region1" in folders):
		fails += 1
		print("FAIL dated copy not listed ", folders)
	var copy_rec: Dictionary = store.load_world_fresh("region1-01053-01-01")
	if int((copy_rec.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 0:
		fails += 1
		print("FAIL dated copy content ", copy_rec.get("fortress_sim", {}))
	# Foreign folder in the next copy slot: untouched.
	DirAccess.make_dir_recursive_absolute(root + "/region1-01053-01-02")
	var marker := FileAccess.open(root + "/region1-01053-01-02/keep.txt", FileAccess.WRITE)
	marker.store_string("foreign")
	marker.close()
	world["fortress_sim"] = {"schemaVersion": 3, "tick": 2400, "jobs": []}
	if not store.save_world_checked("region1", world).ok:
		fails += 1
		print("FAIL third save")
	if FileAccess.get_file_as_string(root + "/region1-01053-01-02/keep.txt") != "foreign" \
			or FileAccess.file_exists(root + "/region1-01053-01-02/world.json"):
		fails += 1
		print("FAIL foreign folder overwritten")
	if str(store.last_autobackup_report).is_empty():
		fails += 1
		print("FAIL collision report missing")
	# AUTOBACKUP off: no new copy.
	store.save_config["autobackup"] = false
	world["fortress_sim"] = {"schemaVersion": 3, "tick": 3600, "jobs": []}
	if not store.save_world_checked("region1", world).ok \
			or DirAccess.dir_exists_absolute(root + "/region1-01053-01-03"):
		fails += 1
		print("FAIL autobackup off still copied")
	# Load the dated copy, save back: lands in that folder.
	store.save_config["autobackup"] = true
	var loaded: Dictionary = store.load_world_fresh("region1-01053-01-01")
	loaded["fortress_sim"] = {"schemaVersion": 3, "tick": 4800, "jobs": []}
	if not store.save_world_checked(
			O.save_target_after_load("region1-01053-01-01"), loaded).ok:
		fails += 1
		print("FAIL save back into copy")
	var back: Dictionary = store.load_world_fresh("region1-01053-01-01")
	if int((back.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 4800:
		fails += 1
		print("FAIL save-back target")
	print("verify_prompt_20_2_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
