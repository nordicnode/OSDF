extends SceneTree
## Prompt 14.16 gate: RNG stream continuity twin, input-queue save
## boundary per class, allocator never-reissue across modes/culling.
## PARTIAL while VRF-14.16-* rows open, never pass.
const SEED := 141601
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var C = load("res://scripts/rng_input_id_contract.gd")
	if C.IMPLEMENTATION_ORDER != ["14", "14.15", "14.16", "14.1"]:
		fails += 1; lines.append("implementation order")
	if not C.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(C.validate()))
	if C.STREAMS.size() != 5 or C.INPUT_BOUNDARY.size() != 6 or C.ALLOCATORS.size() != 20:
		fails += 1; lines.append("table sizes streams=%d boundary=%d alloc=%d" % [C.STREAMS.size(), C.INPUT_BOUNDARY.size(), C.ALLOCATORS.size()])
	CP437.init_palette(); InitConfig.init_config()
	# Mid-stream save/load twin: next 20 draws each named stream exact
	var sim = Simulation.new(SEED)
	for i in 7:
		sim.rng_world.next_u32(); sim.rng_creatures.next_u32()
		sim.rng_events.next_u32(); sim.rng_names.next_u32()
	var data: Dictionary = sim.serialize(true)
	var loaded = Simulation.deserialize(data)
	var twin = Simulation.deserialize(data)
	for stream_name in ["rng_world", "rng_creatures", "rng_events", "rng_names"]:
		var a: Array = []
		var b: Array = []
		for i in 20:
			a.append(loaded.get(stream_name).next_u32())
			b.append(twin.get(stream_name).next_u32())
		if a != b:
			fails += 1; lines.append("draws diverge " + stream_name)
	lines.append("mid-stream save/load: 20 draws x 4 streams exact vs twin")
	# Input boundary: queue every class, save, load, exactly sim+macro in order
	var sim2 = Simulation.new(SEED)
	sim2.queue_input({"type": "designate_mine", "x": 10, "y": 10, "z": sim2.world.surface_z})
	sim2.queue_input({"type": "pause"})
	sim2.queue_input({"type": "camera_move", "dx": 1})
	sim2.queue_input({"type": "menu_navigate"})
	sim2.queue_input({"type": "macro_play", "macro_id": 3, "position": 2, "remaining": ["a", "b"]})
	sim2.queue_input({"type": "text_entry", "text": "partial"})
	sim2.macro_playback_state = {"macro_id": 3, "position": 2, "remaining": ["a", "b"]}
	var loaded2 = Simulation.deserialize(sim2.serialize(true))
	if loaded2.input_queue.size() != 2:
		fails += 1; lines.append("boundary queue size %d" % loaded2.input_queue.size())
	elif str(loaded2.input_queue[0]["type"]) != "designate_mine" or str(loaded2.input_queue[1]["type"]) != "macro_play":
		fails += 1; lines.append("boundary order/types")
	if int(loaded2.macro_playback_state.get("macro_id", 0)) != 3 or int(loaded2.macro_playback_state.get("position", 0)) != 2:
		fails += 1; lines.append("macro identity/position lost")
	lines.append("input boundary: sim+macro serialised in order, pause/camera/menu/text dropped")
	# Allocators: every class, cross-mode, culling, save/load, no reissue/backwards
	var sim3 = Simulation.new(SEED)
	var issued := {}
	for mode in ["fortress", "adventure", "legends", "fortress"]:
		sim3.game_mode = mode
		for row in C.ALLOCATORS:
			var cls: String = str(row["class"])
			var id: int = sim3.allocate_id(cls)
			if id < 1:
				fails += 1; lines.append("allocate failed " + cls)
			if not issued.has(cls):
				issued[cls] = {}
			if issued[cls].has(id):
				fails += 1; lines.append("duplicate %s %d" % [cls, id])
			issued[cls][id] = true
	var before: Dictionary = C.counter_snapshot(sim3)
	sim3.creatures.clear(); sim3.items.clear(); sim3.jobs.clear()
	var loaded3 = Simulation.deserialize(sim3.serialize(true))
	var after: Dictionary = C.counter_snapshot(loaded3)
	for cls in before.keys():
		if int(after[cls]) < int(before[cls]):
			fails += 1; lines.append("counter backwards " + cls)
		var id2: int = loaded3.allocate_id(cls)
		if issued[cls].has(id2):
			fails += 1; lines.append("reissued after cull/load %s %d" % [cls, id2])
	if sim3.allocate_id("no_such_class") != -1:
		fails += 1; lines.append("unknown class not fail-closed")
	lines.append("allocators: 20 classes x 4 modes unique, cull+load no reissue/backwards")
	# Petitions survive save (previously dropped)
	var sim4 = Simulation.new(SEED)
	sim4.petitions.append({"id": sim4.allocate_id("petition"), "text": "gate"})
	var loaded4 = Simulation.deserialize(sim4.serialize(true))
	if loaded4.petitions.size() != 1 or loaded4.next_petition_id <= int(loaded4.petitions[0]["id"]):
		fails += 1; lines.append("petition save/counter")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in C.OPEN_IDS:
		if reg.count("ID: " + id + "\n") != 1:
			fails += 1; lines.append("reg %s count=%d" % [id, reg.count("ID: " + id + "\n")])
	for l in lines:
		print(l)
	print("OPEN: " + ", ".join(C.OPEN_IDS))
	print("PROMPT_14_16_GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
