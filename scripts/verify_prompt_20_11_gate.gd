extends SceneTree
## Prompt 20.11 gate PARTIAL naming VRF-20.11-rotation-depth,
## loss-class VRF-20.11-save-back, VRF-20.11-branch-identity
## and VRF-20.11-autosave-rotation-corruption. Self-test
## through the shipped store under 20.9 fixture isolation:
## folder hashes enumerated after load, manual save,
## autosave-tick save and full rotation; broken-state
## series must leave a recoverable slot. Not a genuine-DF
## staged match; classic retention/save-back/warning remain
## unpinned behind the register rows.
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
			var bytes := FileAccess.get_file_as_bytes(path)
			var ctx := HashingContext.new()
			ctx.start(HashingContext.HASH_SHA256)
			ctx.update(bytes)
			into[prefix + e] = ctx.finish().hex_encode()
		e = dir.get_next()
	dir.list_dir_end()

func _changed(before: Dictionary, after: Dictionary) -> Array:
	var out: Array = []
	for k in after:
		if not before.has(k) or str(before[k]) != str(after[k]):
			out.append(str(k))
	for k in before:
		if not after.has(k):
			out.append(str(k))
	out.sort()
	return out

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/autosave_recovery.gd")
	var Iso = load("res://scripts/save_fixture_isolation.gd")
	# Depth/span table exact, disaster arithmetic printed.
	var rows: Array = O.depth_table()
	if rows.size() != 4:
		fails += 1
		print("FAIL depth rows ", rows.size())
	var want_span := {"SEASONAL": 302400, "YEARLY": 1209600,
		"NONE": 0, "SEASONAL/YEARLY": 0}
	for r in rows:
		if int(r["internal_span_ticks"]) != int(want_span[str(r["cadence"])]) \
				or not ("pre-disaster" in str(r["disaster"])) \
				or str(r["verify"]) != "VRF-20.11-rotation-depth":
			fails += 1
			print("FAIL depth row ", r)
	if int(rows[0]["internal_depth"]) != 3 \
			or not ("extends horizon" in str(rows[0]["autobackup_effect"])) \
			or int(rows[3]["internal_depth"]) != 0:
		fails += 1
		print("FAIL autobackup interaction rows")
	# Save-back + ruled silence, no invented safeguard.
	var rule: Dictionary = O.save_back_rule()
	if str(rule["loaded_dated_copy_target"]) != "the loaded folder itself" \
			or not ("overwrites the recovered copy" in str(rule["next_save"])) \
			or not ("none" in str(rule["warning_on_load"])) \
			or bool(rule["protected_slot"]) or bool(rule["pinning"]) \
			or bool(rule["copy_on_load"]) \
			or str(rule["verify"]) != "VRF-20.11-save-back":
		fails += 1
		print("FAIL save-back rule ", rule)
	if O.census().size() != 24 or str(O.status()["status"]) != "PARTIAL" \
			or O.status()["open_ids"].size() != 4:
		fails += 1
		print("FAIL census/status")
	# Branch identity: newest is branch+tick, wall clock and
	# abandoned later tick never win; marker increments.
	var marked: Dictionary = O.mark_recovery_load(
		{"branch_generation": 0, "fortress_sim": {"tick": 100}},
		"region1-01053-01-01")
	if int(marked["branch_generation"]) != 1:
		fails += 1
		print("FAIL branch increment")
	var newest: Dictionary = O.newest_recovery_point([
		{"folder": "region1", "branch_generation": 0,
			"tick": 999999, "mtime": 9999999999},
		{"folder": "region1-01053-01-01", "branch_generation": 1,
			"tick": 100, "mtime": 1},
		{"folder": "region1-01053-01-02", "branch_generation": 1,
			"tick": 200, "mtime": 0}])
	if str(newest.get("folder", "")) != "region1-01053-01-02":
		fails += 1
		print("FAIL newest branch+tick ", newest)
	# Validation legs.
	if not bool(O.validate_state({"fortress_sim": {"tick": 5,
			"creatures": [{"id": 1}, {"id": 2}]}})["ok"]) \
			or not bool(O.validate_state({"fortress_sim": {}})["ok"]):
		fails += 1
		print("FAIL validation accepts good state")
	for broken in [
			{"fortress_sim": {"tick": 5, "creatures": [{"id": 1}, {"id": 1}]}},
			{"fortress_sim": {"tick": -1}},
			{"fortress_sim": {"tick": 5, "degenerate_rng": true}},
			{"entity_graph_valid": false, "fortress_sim": {"tick": 5}}]:
		if bool(O.validate_state(broken)["ok"]):
			fails += 1
			print("FAIL validation accepts broken ", broken)
	# Isolated cascade with exact folder enumeration.
	var before_player: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	var base: String = Iso.FIXTURE_SAVE_ROOT + "/prompt_20_11"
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
	for tick in [0, 1200, 2400, 3600]:
		world["fortress_sim"] = {"schemaVersion": 3, "tick": tick, "jobs": []}
		if not store.save_world_checked("region1", world).ok:
			fails += 1
			print("FAIL seed save tick ", tick)
	var h0: Dictionary = {}
	_hash_tree(root, h0, "")
	# Load oldest dated copy: recovery branch increments,
	# load itself writes nothing.
	var loaded: Dictionary = store.load_world_fresh("region1-01053-01-01")
	var h_load: Dictionary = {}
	_hash_tree(root, h_load, "")
	if int(loaded.get("branch_generation", 0)) != 1 \
			or int((loaded.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 0 \
			or not _changed(h0, h_load).is_empty():
		fails += 1
		print("FAIL recovery load branch/writes ", loaded.get("branch_generation"),
			" changed=", _changed(h0, h_load))
	# Manual save back: loaded folder overwritten (hazard),
	# region1 and other dated copies byte-identical.
	loaded["fortress_sim"] = {"schemaVersion": 3, "tick": 4800, "jobs": []}
	if not store.save_world_checked("region1-01053-01-01", loaded).ok:
		fails += 1
		print("FAIL manual save-back")
	var h1: Dictionary = {}
	_hash_tree(root, h1, "")
	for k in h0:
		var key := str(k)
		if key.begins_with("region1/") \
				or key.begins_with("region1-01053-01-02/") \
				or key.begins_with("region1-01053-01-03/"):
			if str(h1.get(key, "")) != str(h0[key]):
				fails += 1
				print("FAIL untouched folder changed ", key)
	var back: Dictionary = store.load_world_fresh("region1-01053-01-01")
	if int((back.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 4800:
		fails += 1
		print("FAIL save-back spent the copy as printed")
	# Autosave-tick save + full rotation inside loaded folder.
	for tick in [100800, 201600, 302400, 403200, 504000]:
		loaded["fortress_sim"] = {"schemaVersion": 3, "tick": tick, "jobs": []}
		if not store.save_world_checked("region1-01053-01-01", loaded).ok:
			fails += 1
			print("FAIL rotation save tick ", tick)
	for i in [1, 2, 3]:
		if not FileAccess.file_exists(
				"%s/region1-01053-01-01/autobackup-%d/world.json" % [root, i]):
			fails += 1
			print("FAIL internal depth slot ", i)
	# Pre-disaster dated copies still reachable after rotation.
	var old: Dictionary = store.load_world_fresh("region1-01053-01-02")
	if int((old.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 1200:
		fails += 1
		print("FAIL dated copy horizon ", old.get("fortress_sim", {}))
	# Broken-state series: every save halts, nothing rotates,
	# a recoverable slot survives and still loads.
	var h_before_broken: Dictionary = {}
	_hash_tree(root, h_before_broken, "")
	var broken_world: Dictionary = loaded.duplicate(true)
	broken_world["fortress_sim"] = {"schemaVersion": 3, "tick": 604800,
		"jobs": [], "creatures": [{"id": 7}, {"id": 7}]}
	for attempt in 4:
		var res: Dictionary = store.save_world_checked(
			"region1-01053-01-01", broken_world)
		if bool(res.get("ok", true)) \
				or not ("failed validation" in str(res.get("error", ""))) \
				or not ("region1-01053-01-01" in str(res.get("error", ""))):
			fails += 1
			print("FAIL broken save not halted ", res)
	var h_after_broken: Dictionary = {}
	_hash_tree(root, h_after_broken, "")
	if not _changed(h_before_broken, h_after_broken).is_empty():
		fails += 1
		print("FAIL broken series rotated ", _changed(h_before_broken, h_after_broken))
	var survived: Dictionary = store.load_world_fresh("region1-01053-01-01")
	if int((survived.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 504000:
		fails += 1
		print("FAIL recoverable slot after broken series")
	# Fixture never listed as player world; cleanup + isolation.
	if "fixture_prompt_20_11" in store.list_world_folders():
		fails += 1
		print("FAIL fixture listed")
	var td: Dictionary = Iso.teardown(base)
	var after_player: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	if not td.get("ok", false) \
			or not Iso.hash_diff(before_player, after_player).is_empty() \
			or not Iso.normal_roots_fixture_free().get("ok", false):
		fails += 1
		print("FAIL isolation teardown=", td)
	# Register rows once each, loss-class labelled.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id_ in ["VRF-20.11-rotation-depth", "VRF-20.11-save-back",
			"VRF-20.11-branch-identity",
			"VRF-20.11-autosave-rotation-corruption"]:
		if reg.count("ID: " + id_) != 1:
			fails += 1
			print("FAIL register row ", id_)
	if not ("verify-decision-loss-class" in reg) \
			or reg.count("OWNER: 20.11") != 4:
		fails += 1
		print("FAIL register owner/loss-class")
	print("verify_prompt_20_11_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails,
		" depth_rows=4 census=24 branch_newest=branch+tick",
		" broken_series_halted=4/4")
	quit(1 if fails > 0 else 0)
