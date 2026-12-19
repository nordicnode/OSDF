extends SceneTree
## Prompt 17.1 gate PARTIAL: shared keys availability both lists,
## r/s/c/x distinction, manager entries, no search/sort, register.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/list_shared_keys.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(170171)
	# Citizen no job (ref53) vs inactive building job (ref26).
	var citizen := {"id": 9101, "name": "Cit One", "species": "dwarf", "alive": true, "state": "Idle", "x": 1, "y": 1, "z": sim.world.surface_z}
	var a1: Dictionary = M.availability(M.context(citizen, {}))
	if not (a1["v"] and a1["z"] and a1["m"]) or a1["b"] or a1["x"] or a1["r"] or a1["j"] or a1["s"] or a1["c"]:
		fails += 1; lines.append("ref53 availability")
	var bjob := {"id": 9201, "type": "construct", "building_id": 55, "assigned_id": 0, "repeat": false, "suspended": false, "x": 2, "y": 2, "z": sim.world.surface_z}
	var a2: Dictionary = M.availability(M.context({}, bjob))
	if not (a2["b"] and a2["j"] and a2["s"] and a2["c"] and a2["m"]) or a2["z"] or a2["x"] or a2["r"]:
		fails += 1; lines.append("ref26 availability")
	# Worker + repeatable workshop job: all live.
	var wjob := {"id": 9202, "type": "craft", "building_id": 56, "assigned_id": 9101, "repeat": false, "suspended": false, "x": 3, "y": 3, "z": sim.world.surface_z}
	citizen["job_id"] = 9202; citizen["state"] = "Crafting"
	var a3: Dictionary = M.availability(M.context(citizen, wjob))
	for k in M.KEYS:
		if not bool(a3[k]): fails += 1; lines.append("all-live " + k)
	# Dead row: only m live (17.2 capture supersedes interim v).
	var dead := {"id": 9102, "name": "Dead One", "species": "dwarf", "deceased": true, "alive": false}
	var a4: Dictionary = M.availability(M.context(dead, {}))
	if a4["v"] or a4["z"] or a4["c"] or not a4["m"]: fails += 1; lines.append("dead availability")
	# r/s toggle same dict visible both lists; x keeps job frees worker; c distinct.
	if M.apply_job_verb(wjob, citizen, "toggle_repeat") != "repeat" or not bool(wjob["repeat"]): fails += 1; lines.append("r on")
	if M.apply_job_verb(wjob, citizen, "toggle_suspend") != "suspend" or not bool(wjob["suspended"]): fails += 1; lines.append("s on")
	if M.apply_job_verb(wjob, citizen, "toggle_suspend") != "suspend" or bool(wjob["suspended"]): fails += 1; lines.append("s off")
	if M.apply_job_verb(bjob, {}, "toggle_repeat") != "": fails += 1; lines.append("r inert nonrepeatable")
	if M.apply_job_verb(wjob, citizen, "remove_worker") != "removed": fails += 1; lines.append("x")
	if int(wjob["assigned_id"]) != 0 or int(citizen["job_id"]) != 0 or str(citizen["state"]) != "Idle": fails += 1; lines.append("x state")
	if M.apply_job_verb(wjob, citizen, "cancel_job") != "cancel": fails += 1; lines.append("c distinct")
	# Menu entries identical shared keys both lists, no invented a/n/search.
	for sid in ["units", "jobs"]:
		var entries: Array = MenuSystem.get_screen_entries(sid, sim, {"list_index": 0, "units_tab": 0})
		var keys: Array[String] = []
		for e in entries: keys.append(str(e.get("key", "")))
		lines.append(sid + " keys=" + ",".join(keys))
		for k in M.KEYS:
			if not keys.has(k): fails += 1; lines.append(sid + " missing " + k)
		for k in ["a", "n", "f", "p", "/"]:
			if keys.has(k): fails += 1; lines.append(sid + " invented " + k)
	# Arrival order + persistence of repeat/suspend via sim round-trip.
	sim.jobs.append({"id": 9301, "type": "craft", "building_id": 57, "assigned_id": 0, "repeat": true, "suspended": true, "done": false, "x": 1, "y": 1, "z": sim.world.surface_z})
	var sim2 = Simulation.deserialize(sim.serialize())
	var found := false
	for j in sim2.jobs:
		if int(j.get("id", 0)) == 9301 and bool(j.get("repeat", false)) and bool(j.get("suspended", false)): found = true
	if not found: fails += 1; lines.append("persistence r/s")
	var src: String = FileAccess.get_file_as_string("res://scripts/list_shared_keys.gd")
	for tok in ["search_box", "sort_units", "filter_box", "type_to_search", "hover_card"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in [M.VRF_LIVENESS, M.VRF_SELECTION, M.VRF_MIGRANT, M.VRF_ZLAND]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_17_1_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
