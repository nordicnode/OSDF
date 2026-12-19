extends SceneTree
## Prompt 20.12 gate PARTIAL naming loss-class
## VRF-20.12-corrupt-recovery. Genuine staged leg: zero-filled
## world.sav as only save -> title has no Start Playing, no
## message, folder byte-identical (owner evidence). Self-test
## cascade through shipped store under 20.9 fixture isolation:
## corrupt newest excluded at listing, intact dated copies
## listed, protected while pending across save/autosave
## attempts, queued input refused, twin decline/explicit
## select, relaunch re-detection, hashes enumerated.
func _hash_tree(root: String, into: Dictionary, prefix: String) -> void:
	var dir := DirAccess.open(root)
	if dir == null:
		return
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		var path := root + "/" + e
		if dir.current_is_dir():
			_hash_tree(path, into, prefix + e + "/")
		else:
			var ctx := HashingContext.new()
			ctx.start(HashingContext.HASH_SHA256)
			ctx.update(FileAccess.get_file_as_bytes(path))
			into[prefix + e] = ctx.finish().hex_encode()
		e = dir.get_next()
	dir.list_dir_end()

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/corrupt_recovery.gd")
	var Iso = load("res://scripts/save_fixture_isolation.gd")
	# Owner rulings exact: silence, fail-closed, no quarantine.
	var ev: Dictionary = O.evidence()
	if str(ev["printed_text"]) != "" \
			or not ("listing" in str(ev["detection_moment"])) \
			or not ("no Start Playing" in str(ev["title_menu"])) \
			or not ("byte-identical" in str(ev["corrupt_slot_fate"])) \
			or bool(ev["state_mutated_before_notice"]):
		fails += 1
		print("FAIL evidence ", ev)
	for fault in ["truncated", "missing", "unreadable"]:
		var r: Dictionary = O.ruling_for(fault)
		if bool(r["listed"]) or bool(r["loadable"]) \
				or str(r["offer"]) != "none_fail_closed" \
				or str(r["quarantine"]) != "none_left_in_place" \
				or str(r["printed_text"]) != "":
			fails += 1
			print("FAIL ruling ", fault, " ", r)
	var bf: Dictionary = O.ruling_for("bit_flipped")
	if str(bf.get("verify", "")) != "VRF-20.12-corrupt-recovery" \
			or not ("LOSS-CLASS" in str(bf["evidence"])):
		fails += 1
		print("FAIL bit_flipped interim ", bf)
	if O.census().size() != 9 \
			or str(O.status()["status"]) != "PARTIAL" \
			or not bool(O.status()["loss_class"]):
		fails += 1
		print("FAIL census/status")
	for src in ["queued", "macro", "replay", "player"]:
		if bool(O.accept_recovery(src)["ok"]):
			fails += 1
			print("FAIL accept_recovery ", src)
	# Fixture cascade.
	var before_player: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	var base: String = Iso.FIXTURE_SAVE_ROOT + "/prompt_20_12"
	var root := base + "/save"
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
	for tick in [0, 1200]:
		world["fortress_sim"] = {"schemaVersion": 3, "tick": tick, "jobs": []}
		if not store.save_world_checked("region1", world).ok:
			fails += 1
			print("FAIL seed save ", tick)
	var listed_before: Array = store.list_world_folders()
	if not ("region1" in listed_before):
		fails += 1
		print("FAIL pre-corrupt list ", listed_before)
	# Corrupt newest save only.
	var cf := FileAccess.open(root + "/region1/world.json", FileAccess.WRITE)
	cf.store_string("{ torn")
	cf.close()
	var h_corrupt: Dictionary = {}
	_hash_tree(root, h_corrupt, "")
	# Detection at listing: corrupt excluded silently, intact
	# dated copies still listed, nothing mutated by listing.
	var listed: Array = store.list_world_folders()
	if "region1" in listed or listed.is_empty():
		fails += 1
		print("FAIL corrupt listing ", listed)
	for f in listed:
		if not str(f).begins_with("region1-"):
			fails += 1
			print("FAIL unexpected listed ", f)
	var h_listed: Dictionary = {}
	_hash_tree(root, h_listed, "")
	if h_listed != h_corrupt:
		fails += 1
		print("FAIL listing mutated folders")
	if not store.recovery_pending.has("region1"):
		fails += 1
		print("FAIL pending not noted ", store.recovery_pending)
	# Protection: save/autosave writes to corrupt + intact
	# slots refused while pending, hashes byte-identical.
	for target in listed + ["region1"]:
		var res: Dictionary = store.save_world_checked(str(target), world)
		if bool(res.get("ok", true)) \
				or not ("recovery pending" in str(res.get("error", ""))):
			fails += 1
			print("FAIL pending write not refused ", target, " ", res)
	var h_pending: Dictionary = {}
	_hash_tree(root, h_pending, "")
	if h_pending != h_corrupt:
		fails += 1
		print("FAIL pending writes mutated folders")
	# Twin decline: load nothing, corrupt fate unchanged.
	# Twin explicit select: intact dated copy loads, then
	# clearing pending re-enables its save.
	var intact: String = str(listed[0])
	var loaded: Dictionary = store.load_world_fresh(intact)
	if loaded.is_empty():
		fails += 1
		print("FAIL explicit intact load ", intact)
	store.clear_recovery_pending("region1")
	loaded["fortress_sim"] = {"schemaVersion": 3, "tick": 2400, "jobs": []}
	if not store.save_world_checked(intact, loaded).ok:
		fails += 1
		print("FAIL save after recovery cleared")
	# Corrupt slot still in place, unlisted, no quarantine
	# sibling minted, bytes unchanged.
	if FileAccess.get_file_as_string(root + "/region1/world.json") != "{ torn":
		fails += 1
		print("FAIL corrupt slot fate")
	var names: Array = []
	var d := DirAccess.open(root)
	d.list_dir_begin()
	var e := d.get_next()
	while not e.is_empty():
		names.append(e)
		e = d.get_next()
	d.list_dir_end()
	for n in names:
		if "quarantine" in str(n) or "corrupt" in str(n):
			fails += 1
			print("FAIL quarantine minted ", n)
	# Relaunch (new store): re-detected at listing, corrupt
	# still excluded, intact listed, no pending persisted
	# state needed.
	var store2 = load("res://scripts/world_save_store.gd").new()
	store2.save_root_override = root
	store2.save_config = store.save_config
	var relisted: Array = store2.list_world_folders()
	if "region1" in relisted or not (intact in relisted):
		fails += 1
		print("FAIL relaunch list ", relisted)
	if "fixture_prompt_20_12" in relisted:
		fails += 1
		print("FAIL fixture listed")
	var td: Dictionary = Iso.teardown(base)
	var after_player: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	if not td.get("ok", false) \
			or not Iso.hash_diff(before_player, after_player).is_empty() \
			or not Iso.normal_roots_fixture_free().get("ok", false):
		fails += 1
		print("FAIL isolation teardown=", td)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.12-corrupt-recovery") != 1 \
			or reg.count("OWNER: 20.12") != 1 \
			or not ("LOSS-CLASS" in reg):
		fails += 1
		print("FAIL register row")
	print("verify_prompt_20_12_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails,
		" census=9 listed=", listed, " relisted=", relisted)
	quit(1 if fails > 0 else 0)
