extends SceneTree
## Prompt 20 gate PARTIAL naming VRF-20-save-folder-form.
## Mechanical self-test only: config family from genuine d_init,
## autosave boundaries, section hashes, AUTOBACKUP rotation and
## corrupt-newest recovery inside an isolated fixture root, plus
## a live Simulation serialize/deserialize round-trip. This does
## not prove genuine folder anatomy (20.2/20.3) or staged
## mid-siege reload in the original.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_load_world_folders.gd")
	# Genuine defaults and refused semiannual.
	var d: Dictionary = O.default_config()
	if d.autosave != "NONE" or not d.autobackup or d.autosave_pause \
			or d.initial_save or not d.pause_on_load:
		fails += 1
		print("FAIL defaults ", d)
	var semi: Dictionary = O.parse_config("[AUTOSAVE:SEMIANNUAL]\n")
	if semi.autosave != "NONE" or (semi.errors as Array).is_empty():
		fails += 1
		print("FAIL semiannual not refused ", semi)
	var seasonal: Dictionary = O.parse_config("[AUTOSAVE:SEASONAL]\n[AUTOBACKUP:NO]\n[PAUSE_ON_LOAD:NO]\n")
	if seasonal.autosave != "SEASONAL" or seasonal.autobackup or seasonal.pause_on_load:
		fails += 1
		print("FAIL seasonal parse ", seasonal)
	# Boundary triggers: none/seasonal/yearly, coalesced skip.
	if O.autosave_due(0, 500000, d):
		fails += 1
		print("FAIL NONE fired")
	if not O.autosave_due(100799, 100800, seasonal) or O.autosave_due(100800, 100801, seasonal):
		fails += 1
		print("FAIL seasonal boundary")
	var yearly: Dictionary = O.parse_config("[AUTOSAVE:YEARLY]\n")
	if O.autosave_due(100799, 100800, yearly) or not O.autosave_due(403199, 403200, yearly):
		fails += 1
		print("FAIL yearly boundary")
	if O.census().size() != 30 or str(O.status()["status"]) != "PARTIAL":
		fails += 1
		print("FAIL census/status")
	# Isolated store: sections, rotation, corrupt recovery.
	var root := "user://fixtures/prompt20_gate/save"
	var store = load("res://scripts/world_save_store.gd").new()
	store.save_root_override = root
	var rec := {
		"world_name": "Gate World", "fortress_name": "Gatefort",
		"group_name": "Gate Group", "adventurer_name": "Gate",
		"world_seed": 1337, "world_seed_str": "1337", "start_year": 251,
		"worldgen_params": {"world_seed": 1337}, "active_mode": "fortress",
		"legends_entries": [{"id": "a", "title": "A"}],
		"fortress_sim": {"schemaVersion": 3, "tick": 111, "jobs": [{"id": 1}],
			"fluid_queue": [4, 5], "announcements": [{"text": "siege"}],
			"rng_world": {"state": 42}},
	}
	var r1: Dictionary = store.save_world_checked("region1", rec)
	if not r1.ok:
		fails += 1
		print("FAIL save1 ", r1)
	rec["fortress_sim"] = {"schemaVersion": 3, "tick": 222, "jobs": [{"id": 2}],
		"fluid_queue": [6], "announcements": [], "rng_world": {"state": 43}}
	var r2: Dictionary = store.save_world_checked("region1", rec)
	if not r2.ok:
		fails += 1
		print("FAIL save2 ", r2)
	var loaded: Dictionary = store.load_world_fresh("region1")
	if int((loaded.get("fortress_sim",{}) as Dictionary).get("tick",-1)) != 222 or not loaded.has("save_sections"):
		fails += 1
		print("FAIL loaded newest ", loaded.get("fortress_sim", {}))
	else:
		for s in O.SECTIONS:
			if not (loaded.save_sections as Dictionary).has(s):
				fails += 1
				print("FAIL missing section ", s)
		if not O.validate_sections(loaded).ok:
			fails += 1
			print("FAIL section validate")
	# Forbidden schema tokens absent.
	for bad in ["thumbnail", "timeline_save", "continue_playing"]:
		if loaded.has(bad):
			fails += 1
			print("FAIL forbidden field ", bad)
	if store.list_world_folders() != ["region1", "region1-251-1-1"]: # 20.2 dated AUTOBACKUP copy lists like classic
		fails += 1
		print("FAIL folder list ", store.list_world_folders())
	# Corrupt newest: fresh load recovers autobackup tick 111.
	var main_path := root + "/region1/world.json"
	var f := FileAccess.open(main_path, FileAccess.WRITE)
	f.store_string("{ torn")
	f.close()
	var recovered: Dictionary = store.load_world_fresh("region1")
	if recovered.is_empty() or int((recovered.get("fortress_sim",{}) as Dictionary).get("tick",-1)) != 111 \
			or str(recovered.get("_recovered_from", "")) == "":
		fails += 1
		print("FAIL corrupt recovery ", recovered)
	# Live simulation round-trip: tick/creatures/jobs/announcements/RNG.
	var Sim = load("res://scripts/simulation.gd")
	var sim = Sim.new(1337, {"start_year": 251})
	for i in 25:
		sim.step_tick()
	sim.add_announcement("Gate siege announcement", 12)
	var payload: Dictionary = sim.serialize(true)
	var sim2 = Sim.deserialize(payload.duplicate(true))
	if sim2.tick != sim.tick or sim2.creatures.size() != sim.creatures.size() \
			or sim2.jobs.size() != sim.jobs.size() \
			or sim2.announcements.size() != sim.announcements.size() \
			or JSON.stringify(sim2.rng_world.serialize()) != JSON.stringify(sim.rng_world.serialize()) \
			or JSON.stringify(sim2.rng_creatures.serialize()) != JSON.stringify(sim.rng_creatures.serialize()):
		fails += 1
		print("FAIL sim roundtrip tick ", sim.tick, "->", sim2.tick)
	# Advance after reload: no reset/duplicate tick.
	var before: int = sim2.tick
	sim2.step_tick()
	if sim2.tick != before + 1:
		fails += 1
		print("FAIL post-load advance")

	# Load Game exactness (Mikey 2026-12-18: gate must assert
	# exact strings/positions/colours, never PASS over a
	# visible diff). Genuine ref 10 at 80x25: title row 0
	# cols 22-55, entry row 2 x=1, world/year fixed x50,
	# Folder row 3 x=2, no footer.
	var grid = load("res://scripts/terminal_grid.gd").new()
	grid._rebuild_grid_size()
	# Pin the genuine 80x25 grid after rebuild (rebuild sizes
	# from the window); bitmap cells, no TTF runs.
	grid.cols = 80
	grid.rows = 25
	grid.ttf_active = false
	var TR = load("res://scripts/title_renderer.gd")
	var load_saves: Array[Dictionary] = [{
		"folder": "region1", "fortress_name": "Zokunthob",
		"mode_label": "Dwarf Fortress",
		"world_name": "Slozgo Angstur", "year": 1053}]
	TR.render_continue_list(grid, load_saves, 0)
	var row_text := func(y: int) -> String:
		var t := ""
		for x in 80:
			var g: int = int(grid.get_cell_debug(x, y).get("glyph", 32))
			t += char(g) if g >= 32 and g < 127 else " "
		return t
	if row_text.call(0) != " ".repeat(23) + "Dwarf Fortress Options: Load Game" + " ".repeat(24):
		fails += 1
		print("FAIL load title row [", row_text.call(0), "]")
	if row_text.call(2) != "  Zokunthob, Dwarf Fortress" + " ".repeat(23) + "Slozgo Angstur, 1053" + " ".repeat(10):
		fails += 1
		print("FAIL load entry row [", row_text.call(2), "]")
	if row_text.call(3) != "   Folder: region1" + " ".repeat(62):
		fails += 1
		print("FAIL load folder row [", row_text.call(3), "]")
	for y in [1, 4, 5, 23, 24]:
		if row_text.call(y).strip_edges() != "":
			fails += 1
			print("FAIL load blank row ", y, " [", row_text.call(y), "]")
	var CP = load("res://scripts/cp437.gd")
	for cell in [[23, 0], [2, 2], [50, 2], [69, 2], [3, 3]]:
		var cell_d: Dictionary = grid.get_cell_debug(cell[0], cell[1])
		if int(cell_d.get("fg", -1)) != CP.WHITE or int(cell_d.get("bg", -1)) != CP.BLACK:
			fails += 1
			print("FAIL load colour at ", cell, " ", cell_d)
	# Genuine multi-entry staged 2026-12-19: entries every
	# 2 rows, lexicographic folders, selected white,
	# unselected light grey.
	var multi: Array[Dictionary] = []
	for folder_name in ["region1", "region10", "region3"]:
		multi.append({"folder": folder_name, "fortress_name": "Zokunthob",
			"mode_label": "Dwarf Fortress",
			"world_name": "Slozgo Angstur", "year": 1053})
	TR.render_continue_list(grid, multi, 1)
	if not row_text.call(4).begins_with("  Zokunthob") 			or not ("Folder: region10" in row_text.call(5)) 			or not ("Folder: region3" in row_text.call(7)):
		fails += 1
		print("FAIL multi entry rows ", row_text.call(4), "|", row_text.call(5))
	if int(grid.get_cell_debug(2, 2).get("fg", -1)) != CP.LGRAY 			or int(grid.get_cell_debug(2, 4).get("fg", -1)) != CP.WHITE 			or int(grid.get_cell_debug(2, 6).get("fg", -1)) != CP.LGRAY:
		fails += 1
		print("FAIL multi entry colours")
	# Claim401 genuine exact: Ilassil, 125 fixed x50-61.
	var claim401: Array[Dictionary] = [{"folder":"region2-00125-04-01","fortress_name":"Erushtathtat","mode_label":"Dwarf Fortress","world_name":"Ilassil","year":125}]
	TR.render_continue_list(grid, claim401, 0)
	if row_text.call(2) != "  Erushtathtat, Dwarf Fortress" + " ".repeat(20) + "Ilassil, 125" + " ".repeat(18):
		fails += 1
		print("FAIL claim401 right x50-61 [", row_text.call(2), "]")
	if row_text.call(3) != "   Folder: region2-00125-04-01" + " ".repeat(50):
		fails += 1
		print("FAIL claim401 folder [", row_text.call(3), "]")
	# Genuine no-save: Load Game unreachable, no invented string.
	var empty_saves: Array[Dictionary] = []
	TR.render_continue_list(grid, empty_saves, 0)
	if row_text.call(2).strip_edges() != "":
		fails += 1
		print("FAIL empty invented string [", row_text.call(2), "]")
	print("verify_prompt_20_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
