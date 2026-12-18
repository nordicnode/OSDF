extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var rows := WorkshopFootprints.ROWS
	if rows.size() != 33: fails.append("rows!=33")
	var counts := {"workshop": 0, "furnace": 0, "milling": 0}
	var ids := {}
	for r in rows:
		counts[str(r["class"])] += 1
		if ids.has(r["id"]): fails.append("dup " + str(r["id"]))
		ids[r["id"]] = true
		if str(r["id"]) == "trade_depot": fails.append("depot counted")
		var mask_rows: PackedStringArray = str(r["impassable"]).split("/")
		if mask_rows.size() != int(r["h"]): fails.append("mask h " + str(r["id"]))
		for line in mask_rows:
			if line.length() != int(r["w"]): fails.append("mask w " + str(r["id"]))
		# passability distinct column, printed equality
		var pm := WorkshopFootprints.passability_mask(str(r["id"]))
		for ly in range(int(r["h"])):
			for lx in range(int(r["w"])):
				if WorkshopFootprints.passable_at(str(r["id"]), lx, ly) == WorkshopFootprints.impassable_at(str(r["id"]), lx, ly):
					fails.append("passability conflated %s %d,%d" % [r["id"], lx, ly])
		if pm.count("1") + WorkshopFootprints.impassable_count(str(r["id"])) != int(r["w"]) * int(r["h"]):
			fails.append("mask sum " + str(r["id"]))
		# placement verdict per blocker class, each tile class fixture
		for cls in WorkshopFootprints.BLOCKER_CLASSES:
			var v := WorkshopFootprints.placement_verdict(str(r["id"]), {Vector2i(0, 0): cls})
			if bool(v["ok"]) != bool(WorkshopFootprints.BLOCKER_VERDICT[cls]):
				fails.append("verdict %s %s" % [r["id"], cls])
		if WorkshopFootprints.worker_standing_tiles(str(r["id"])).is_empty():
			fails.append("no standing " + str(r["id"]))
	if counts != {"workshop": 24, "furnace": 7, "milling": 2}: fails.append("equation counts " + str(counts))
	if not WorkshopFootprints.dump_table().contains("24 workshops + 7 furnaces + 2 milling"): fails.append("equation not printed")
	# siege 5x5, outer ring impassable 0/16, centre anchor, refusal any tile blocked
	if WorkshopFootprints.footprint("siege") != Vector2i(5, 5): fails.append("siege fp")
	var outer := 0
	for ly in range(5):
		for lx in range(5):
			if lx == 0 or ly == 0 or lx == 4 or ly == 4:
				if WorkshopFootprints.impassable_at("siege", lx, ly): outer += 1
	if outer != 0: fails.append("siege outer impassable %d" % outer)
	if WorkshopFootprints.row("siege")["anchor"] != Vector2i(2, 2): fails.append("siege anchor")
	for ly in range(5):
		for lx in range(5):
			if WorkshopFootprints.placement_verdict("siege", {Vector2i(lx, ly): "wall"})["ok"]:
				fails.append("siege wall accepted %d,%d" % [lx, ly])
	# reserved counts
	if WorkshopFootprints.footprint("carpenter") != Vector2i(3, 3): fails.append("carpenter fp")
	if WorkshopFootprints.footprint("smelter") != Vector2i(3, 3): fails.append("smelter fp")
	if WorkshopFootprints.footprint("quern") != Vector2i(1, 1): fails.append("quern fp")
	if WorkshopFootprints.footprint("millstone") != Vector2i(1, 1): fails.append("millstone fp")
	# consumers cite table
	if GlyphTable.get_building_footprint({"kind": "workshop", "workshop_type": "siege"}) != Vector2i(5, 5): fails.append("consumer siege")
	if GlyphTable.get_building_footprint({"kind": "workshop", "workshop_type": "quern"}) != Vector2i(1, 1): fails.append("consumer quern")
	if GlyphTable.is_building_tile_passable({"kind": "workshop", "workshop_type": "siege"}, 0, 0) != true: fails.append("consumer siege passable ring")
	if GlyphTable.is_building_tile_passable({"kind": "workshop", "workshop_type": "quern"}, 0, 0) != false: fails.append("consumer quern impassable")
	# legacy migration both legs
	var mig := WorkshopFootprints.migrate_legacy_siege({"workshop_type": "siege", "x": 10, "y": 10, "w": 3, "h": 3}, [])
	if mig["flag"] != "LEGACY_SIEGE_EXPANDED_5X5" or mig["building"]["x"] != 9 or mig["building"]["w"] != 5: fails.append("legacy expand")
	var mig2 := WorkshopFootprints.migrate_legacy_siege({"workshop_type": "siege", "x": 10, "y": 10, "w": 3, "h": 3}, [Vector2i(0, 0)])
	if mig2["flag"] != "LEGACY_SIEGE_3X3_BLOCKED": fails.append("legacy blocked flag")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-4.10-footprint-denominator", "VRF-4.10-siege-footprint", "VRF-4.10-impassable-masks", "VRF-4.10-footprint-passability"]:
		if reg.count("ID: " + id) != 1: fails.append("register " + id)
	print(WorkshopFootprints.dump_table())
	if fails.is_empty(): print("PROMPT_4_10_GATE PASS PARTIAL carried=422 discharged=8 rows=33")
	else: print("PROMPT_4_10_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
