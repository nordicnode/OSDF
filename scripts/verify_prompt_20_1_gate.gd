extends SceneTree
## Prompt 20.1 gate PARTIAL naming VRF-20.1-failed-save-moment,
## VRF-20.1-compression-form, VRF-20.1-autobackup-slot-form.
## Mechanical self-test only: compression both ways with form
## detection, autosave-in-place plus autobackup rotation,
## disk-full and corrupt failure naming the folder, stale tmp
## cleanup, PAUSE_ON_LOAD saved-state rule, and the 1,000-tick
## twice-from-one-save load-exactness test against a continued
## run. Genuine defaults are pinned from d_init/init; classic
## slot naming and failed-save screen remain VERIFY.
func _hash(v: Variant) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(JSON.stringify(v).to_utf8_buffer())
	return ctx.finish().hex_encode()

func _sim_fingerprint(sim: Variant) -> String:
	var pos: Array = []
	for c in sim.creatures:
		if c is Dictionary:
			pos.append([int(c.get("id", 0)), int(c.get("x", 0)),
				int(c.get("y", 0)), int(c.get("z", 0))])
	pos.sort()
	var claims: Array = []
	for j in sim.jobs:
		if j is Dictionary:
			claims.append([int(j.get("id", 0)),
				int(j.get("claimed_by", -1)), str(j.get("type", ""))])
	claims.sort()
	var ann: Array = []
	for a in sim.announcements:
		ann.append(str(a.get("text", "")) if a is Dictionary else str(a))
	return _hash([sim.tick, pos, claims, ann,
		sim.rng_world.serialize(), sim.rng_creatures.serialize(),
		sim.rng_events.serialize()])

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
	var O = load("res://scripts/autosave_backup_compression.gd")
	var P = load("res://scripts/save_load_world_folders.gd")
	# Genuine defaults; SEMIANNUAL refused (Prompt 20 cited).
	if not O.parse_compressed_saves("").compressed_saves \
			or O.parse_compressed_saves("[COMPRESSED_SAVES:NO]\n").compressed_saves \
			or (O.parse_compressed_saves("[COMPRESSED_SAVES:MAYBE]\n").errors as Array).is_empty():
		fails += 1
		print("FAIL compressed parse")
	if P.parse_config("[AUTOSAVE:SEMIANNUAL]\n").autosave != "NONE":
		fails += 1
		print("FAIL semiannual not refused")
	# PAUSE_ON_LOAD: YES pauses; NO keeps the saved state.
	if not O.resolve_pause_on_load({"pause_on_load": true}, false) \
			or not O.resolve_pause_on_load({"pause_on_load": false}, true) \
			or O.resolve_pause_on_load({"pause_on_load": false}, false) \
			or not O.resolve_pause_on_load({"pause_on_load": false}, null):
		fails += 1
		print("FAIL pause_on_load rule")
	if O.initial_save_due({}) or not O.initial_save_due({"initial_save": true}):
		fails += 1
		print("FAIL initial_save")
	var tgt: Dictionary = O.autosave_target({"autobackup": true}, "region1")
	if not tgt.updates_active_save or tgt.separate_slot or not tgt.autobackup:
		fails += 1
		print("FAIL autosave target ", tgt)
	if O.census().size() != 30 or str(O.status()["status"]) != "PARTIAL":
		fails += 1
		print("FAIL census/status")
	# Compression round-trip both ways, form detected.
	var big := {"world_name": "Gate", "fortress_sim": {"tick": 7,
		"blob": "x".repeat(20000)}}
	var plain_bytes: PackedByteArray = O.encode_record(big, false)
	var comp_bytes: PackedByteArray = O.encode_record(big, true)
	if comp_bytes.size() >= plain_bytes.size():
		fails += 1
		print("FAIL compressed not smaller ", comp_bytes.size(), " ", plain_bytes.size())
	var dec_c: Dictionary = O.decode_bytes(comp_bytes)
	var dec_p: Dictionary = O.decode_bytes(plain_bytes)
	if not dec_c.ok or dec_c.form != "compressed" \
			or str((dec_c.record.get("fortress_sim", {}) as Dictionary).get("blob", "")).length() != 20000 \
			or not dec_p.ok or dec_p.form != "plain" \
			or str((dec_p.record.get("fortress_sim", {}) as Dictionary).get("blob", "")).length() != 20000:
		fails += 1
		print("FAIL decode roundtrip")
	if O.decode_bytes(comp_bytes.slice(0, comp_bytes.size() / 2)).ok \
			or O.decode_bytes("{ torn".to_utf8_buffer()).ok:
		fails += 1
		print("FAIL torn decode accepted")
	# Isolated store: plain then compressed, toggle either way.
	var root := "user://fixtures/prompt20_1_gate/save"
	# Clean slate: a previous gate run ends with region1 corrupt.
	_remove_tree("user://fixtures/prompt20_1_gate")
	var store = load("res://scripts/world_save_store.gd").new()
	store.save_root_override = root
	store.save_config = {"autosave": "SEASONAL", "autobackup": true,
		"autosave_pause": false, "initial_save": false,
		"pause_on_load": true, "compressed_saves": false}
	var rec := {"world_name": "Gate World", "fortress_name": "Gatefort",
		"group_name": "Gate Group", "adventurer_name": "Gate",
		"world_seed": 1337, "world_seed_str": "1337", "start_year": 251,
		"worldgen_params": {"world_seed": 1337}, "active_mode": "fortress",
		"saved_paused": true,
		"legends_entries": [{"id": "a", "title": "A"}],
		"fortress_sim": {"schemaVersion": 3, "tick": 111,
			"blob": "y".repeat(20000), "jobs": [{"id": 1}]},
	}
	if not store.save_world_checked("region1", rec).ok:
		fails += 1
		print("FAIL plain save")
	var plain_size := FileAccess.get_file_as_bytes(root + "/region1/world.json").size()
	# Autosave form: updates active save, autobackup keeps 111.
	rec["fortress_sim"] = {"schemaVersion": 3, "tick": 222,
		"blob": "y".repeat(20000), "jobs": [{"id": 2}]}
	rec["saved_paused"] = false
	store.save_config["compressed_saves"] = true
	if not store.save_world_checked("region1", rec).ok:
		fails += 1
		print("FAIL compressed save")
	var comp_size := FileAccess.get_file_as_bytes(root + "/region1/world.json").size()
	if comp_size >= plain_size:
		fails += 1
		print("FAIL store compressed not smaller ", comp_size, " ", plain_size)
	# Load compressed with the option now off: form detected.
	store.save_config["compressed_saves"] = false
	var loaded: Dictionary = store.load_world_fresh("region1")
	if int((loaded.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 222 \
			or bool(loaded.get("saved_paused", true)):
		fails += 1
		print("FAIL compressed load with option off")
	var bak: Dictionary = store._read_record_file(
		root + "/region1/autobackup-1/world.json", "region1")
	if int((bak.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 111:
		fails += 1
		print("FAIL autobackup previous state ", bak.get("fortress_sim", {}))
	# Disk-full: previous save preserved, error names folder.
	store.debug_max_write_bytes = 64
	rec["fortress_sim"] = {"schemaVersion": 3, "tick": 333,
		"blob": "z".repeat(20000)}
	var full: Dictionary = store.save_world_checked("region1", rec)
	store.debug_max_write_bytes = 0
	if full.ok or not str(full.error).contains("disk full") \
			or not str(full.error).contains("region1"):
		fails += 1
		print("FAIL disk-full ", full)
	var after_full: Dictionary = store.load_world_fresh("region1")
	if int((after_full.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 222:
		fails += 1
		print("FAIL previous save not preserved after disk-full")
	# Stale tmp from a crash is cleaned, never listed/loaded.
	var tmp := FileAccess.open(root + "/region1/world.json.tmp", FileAccess.WRITE)
	tmp.store_string("{ half")
	tmp.close()
	var after_tmp: Dictionary = store.load_world_fresh("region1")
	if after_tmp.is_empty() or FileAccess.file_exists(root + "/region1/world.json.tmp") \
			or store.list_world_folders() != ["region1", "region1-251-1-1"]: # 20.2 dated copy
		fails += 1
		print("FAIL stale tmp handling")
	# Corrupt every copy: checked load fails naming the folder,
	# sibling save untouched and loadable.
	var sib := rec.duplicate(true)
	sib["fortress_sim"] = {"schemaVersion": 3, "tick": 999}
	if not store.save_world_checked("region2", sib).ok:
		fails += 1
		print("FAIL sibling save")
	for p in [root + "/region1/world.json",
			root + "/region1/autobackup-1/world.json"]:
		var cf := FileAccess.open(p, FileAccess.WRITE)
		cf.store_string("{ torn")
		cf.close()
	var checked: Dictionary = store.load_world_checked("region1")
	if checked.ok or not str(checked.error).contains("region1"):
		fails += 1
		print("FAIL corrupt checked load ", checked)
	var sib_loaded: Dictionary = store.load_world_fresh("region2")
	if int((sib_loaded.get("fortress_sim", {}) as Dictionary).get("tick", -1)) != 999:
		fails += 1
		print("FAIL sibling damaged")
	# Load exactness: 1,000 ticks twice from one save, and a
	# continued run, all bit-identical in fingerprint.
	var Sim = load("res://scripts/simulation.gd")
	var sim = Sim.new(1337, {"start_year": 251})
	for i in 50:
		sim.step_tick()
	var payload: Dictionary = sim.serialize(true)
	for i in 1000:
		sim.step_tick()
	var continued := _sim_fingerprint(sim)
	var prints: Array = []
	for run in 2:
		var sim2 = Sim.deserialize(payload.duplicate(true))
		for i in 1000:
			sim2.step_tick()
		prints.append(_sim_fingerprint(sim2))
	if prints[0] != prints[1] or prints[0] != continued:
		fails += 1
		print("FAIL 1000-tick exactness ", prints, " continued ", continued)
	print("verify_prompt_20_1_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " plain=", plain_size, " compressed=", comp_size)
	quit(1 if fails > 0 else 0)
