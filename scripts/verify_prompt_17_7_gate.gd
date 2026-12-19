extends SceneTree
## Prompt 17.7 gate PARTIAL VRF-17.7-list-counts open.
## Fixture-only staged records (6.14): no play-world writes,
## cleanup is dropping the staged arrays at gate exit.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var U = load("res://scripts/unit_list_count_entitlement.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	if not U.validate().is_empty(): fails += 1; lines.append("validate")
	var cit := {"id":1,"name":"Urist Known","species":"dwarf","citizen":true,"x":5,"y":5,"z":0}
	var amb := {"id":2,"name":"Zqx Hidden Ambusher","role":"ambusher","hidden":true,"x":9,"y":9,"z":0}
	var dog := {"id":3,"name":"Stray Dog","species":"dog","tame":true,"owner_id":1,"x":5,"y":5,"z":0}
	var pop: Array = [cit, amb, dog]
	var rev := {1:true, 2:true, 3:true}
	# Undiscovered: rows, counts, pages, scroll, search all withhold.
	var snap: Dictionary = U.snapshot(pop, [], rev, 0, 2)
	if snap["counts"] != [1,1,0,0]: fails += 1; lines.append("counts leak "+str(snap["counts"]))
	if snap["page_counts"] != [1,1,0,0]: fails += 1; lines.append("pages leak "+str(snap["page_counts"]))
	if snap["scroll_extents"] != [1,1,0,0]: fails += 1; lines.append("scroll leak")
	if U.search_count(pop, [], 2, rev, "Zqx", 0) != 0: fails += 1; lines.append("search leak")
	if U.search_count(pop, [], 2, rev, "", 0) != 0: fails += 1; lines.append("search all leak")
	if U.zoom_entitled(amb, true, 0): fails += 1; lines.append("zoom leak")
	for tab in range(4):
		for r in snap["rows"][tab]:
			if str(r.get("name","")).contains("Zqx"): fails += 1; lines.append("row leak")
	# Discovery: row+count+page+search move in the same beat.
	amb["spotted"] = true
	snap = U.snapshot(pop, [], rev, 0, 2)
	if snap["counts"] != [1,1,1,0]: fails += 1; lines.append("counts after discovery "+str(snap["counts"]))
	if U.search_count(pop, [], 2, rev, "Zqx", 0) != 1: fails += 1; lines.append("search after discovery")
	# Selection by id not retargeted by the count change (17.6).
	var others: Array = snap["rows"][2]
	if U.resolve_selection(others, 2, 0) != 0: fails += 1; lines.append("selection id")
	# Undiscovered dies/departs: nothing moves.
	amb.erase("spotted"); amb["off_map"] = true
	snap = U.snapshot(pop, [], rev, 0, 2)
	if snap["counts"] != [1,1,0,0]: fails += 1; lines.append("undiscovered depart leak")
	amb.erase("off_map")
	# Citizen unwitnessed death: stays Citizens row+count until
	# known-missing beat, then both move to Dead/Missing together;
	# corpse discovery changes status only, count stands.
	var dead_cit := {"id":4,"name":"Sealed Dwarf","species":"dwarf","citizen":true,
		"deceased":true,"death_announced":false,"corpse_discovered":false,
		"death_tick":1000,"unaccounted_since_tick":1000,"x":1,"y":1,"z":0}
	var before: Dictionary = U.snapshot(pop, [dead_cit], rev, 1000, 2)
	if before["counts"] != [2,1,0,0]: fails += 1; lines.append("unwitnessed counts "+str(before["counts"]))
	var miss_tick: int = 1000 + 8400
	var at_miss: Dictionary = U.snapshot(pop, [dead_cit], rev, miss_tick, 2)
	if at_miss["counts"] != [1,1,0,1]: fails += 1; lines.append("known-missing counts "+str(at_miss["counts"]))
	if S.units_for_tab(pop, [dead_cit], 3, rev, miss_tick).size() != 1: fails += 1; lines.append("known-missing row")
	dead_cit["corpse_discovered"] = true
	var found: Dictionary = U.snapshot(pop, [dead_cit], rev, miss_tick + 10, 2)
	if found["counts"] != [1,1,0,1]: fails += 1; lines.append("found dead counts "+str(found["counts"]))
	# Missing found alive: row+count return together.
	var miss_alive := {"id":5,"name":"Lost Dwarf","species":"dwarf","citizen":true,"missing":true,"x":2,"y":2,"z":0}
	var pop2: Array = [cit, miss_alive]
	if U.snapshot(pop2, [], rev, 0, 2)["counts"] != [1,0,0,1]: fails += 1; lines.append("missing alive before")
	miss_alive.erase("missing")
	if U.snapshot(pop2, [], rev, 0, 2)["counts"] != [2,0,0,0]: fails += 1; lines.append("missing alive after")
	# Counts always equal entitled row sizes, every tab.
	snap = U.snapshot(pop, [dead_cit], rev, miss_tick + 10, 2)
	for tab in range(4):
		if snap["counts"][tab] != snap["rows"][tab].size(): fails += 1; lines.append("count!=rows tab %d" % tab)
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_count_entitlement.gd")
	for tok in ["true_population_count", "hover_card", "sort_units", "debug_spawn"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + U.VRF) != 1: fails += 1; lines.append("register once")
	print("verify_prompt_17_7_gate %s fails=%d VRF-17.7-list-counts open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
