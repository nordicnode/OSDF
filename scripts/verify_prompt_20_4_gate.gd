extends SceneTree

## Prompt 20.4 gate PARTIAL. Mechanical self-test twin proof
## only, not a genuine staged match: inventory complete and
## marked, hazard transient state survives serialize/load,
## twin advance equal, five-cycle inert, config provenance,
## dangling named no repair, tick-boundary rule.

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

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/transient_state_inventory.gd")
	var Sim = load("res://scripts/simulation.gd")
	var Store = load("res://scripts/world_save_store.gd")
	if str(O.status()["status"]) != "PARTIAL" or O.inventory().size() != 18 \
			or O.config_rulings().size() != 22 or O.census().size() != 48:
		fails += 1
		print("FAIL tables ", O.inventory().size(), " ", O.census().size())
	for r in O.inventory():
		if not (str(r["marking"]) in [O.SERIALISE, O.REBUILD]) \
				or str(r["proof"]).is_empty():
			fails += 1
			print("FAIL unmarked ", r)
	for want in ["path_caches", "connectivity", "wake_queues",
			"deletion_queues", "budget_backlogs", "mid_haul_claims",
			"mid_flight_projectiles", "pending_announcement_pauses",
			"autosave_fired_flag", "cadence_offsets", "rng_positions",
			"threat_memory"]:
		if O.marking(want).is_empty():
			fails += 1
			print("FAIL missing inventory ", want)
	if str(O.save_timing(true)["action"]) != "defer_to_tick_boundary" \
			or str(O.save_timing(false)["action"]) != "capture_at_boundary":
		fails += 1
		print("FAIL tick boundary")
	# Config across load: current wins display, saved wins worldgen.
	var res: Dictionary = O.resolve_config(
		{"PRINT_MODE": "2D", "WORLDGEN_PARAMS": {"seed": 7},
			"PAUSE_ON_LOAD": true},
		{"print_mode": "TEXT", "pause_on_load": false, "fps_cap": 30})
	if str(res["effective"]["PRINT_MODE"]) != "TEXT" \
			or bool(res["effective"]["PAUSE_ON_LOAD"]) != false \
			or int(res["effective"]["WORLDGEN_PARAMS"]["seed"]) != 7 \
			or (res["provenance"] as Array).size() != 22:
		fails += 1
		print("FAIL config resolve ", res["effective"])
	var dang: Dictionary = O.dangling_references(
		["DWARF", "MISSING_CREATURE_X"], ["DWARF", "ELF"])
	if bool(dang["ok"]) or dang["missing"] != ["MISSING_CREATURE_X"] \
			or str(dang["action"]) != "reported_by_name_no_repair":
		fails += 1
		print("FAIL dangling ", dang)
	# Hazard twin: transient projectiles/threat/autosave + queues.
	var twin = Sim.new(1337, {})
	for i in 30:
		twin.step_tick()
	twin.transient_state = {
		"projectiles": [{"id": 1, "x": 10, "y": 10, "z": 1, "vx": 1}],
		"threat_memory": [{"kind": "siege", "tick": twin.tick}],
		"autosave_fired": {"season": 1}, "crumbled": false}
	twin.siege_active = true
	var saved: Dictionary = twin.serialize(true)
	var loaded = Sim.deserialize(saved.duplicate(true))
	if loaded.tick != twin.tick \
			or loaded.transient_state != twin.transient_state \
			or not loaded.siege_active:
		fails += 1
		print("FAIL hazard restore tick=", loaded.tick, " vs ", twin.tick)
	# Load advances no time; twin advance equal (RNG + digest).
	for i in 120:
		twin.step_tick()
		loaded.step_tick()
	var da: Dictionary = twin.compute_state_digest()
	var db: Dictionary = loaded.compute_state_digest()
	if twin.tick != loaded.tick \
			or int(da["combined_hash"]) != int(db["combined_hash"]):
		fails += 1
		print("FAIL twin diverge ", da, " ", db)
	# Five save/load cycles inert.
	var cur = Sim.deserialize(saved.duplicate(true))
	for i in 5:
		cur = Sim.deserialize(cur.serialize(true))
	if cur.tick != int(saved["tick"]) \
			or cur.transient_state != twin.transient_state:
		fails += 1
		print("FAIL five-cycle drift tick=", cur.tick)
	# Store stamps inventory + provenance on load.
	var root := "user://gate_20_4"
	_remove_tree(root)
	var store = Store.new()
	store.save_root_override = root
	var rec := {"world_name": "Slozgo Angstur",
		"fortress_name": "Zokunthob", "start_year": 1053,
		"active_mode": "fortress",
		"fortress_sim": {"tick": 5, "creatures": []}}
	if not bool(store.save_world_checked("region1", rec).get("ok", false)):
		fails += 1
		print("FAIL store save")
	var loaded_rec: Dictionary = store.load_world_fresh("region1")
	if (loaded_rec.get("transient_inventory", []) as Array).size() != 18 \
			or (loaded_rec.get("config_provenance", []) as Array).size() != 22:
		fails += 1
		print("FAIL store stamp/provenance ",
			(loaded_rec.get("transient_inventory", []) as Array).size(), " ",
			(loaded_rec.get("config_provenance", []) as Array).size())
	print("PROMPT20.4 GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
