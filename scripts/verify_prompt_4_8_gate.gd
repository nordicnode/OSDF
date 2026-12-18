extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var furn := CatalogueCounts.furniture_rows()
	if furn.size() != 27: fails.append("furniture interim rows %d" % furn.size())
	var fids := {}
	for r in furn:
		if fids.has(r["id"]): fails.append("furn dup " + str(r["id"]))
		fids[r["id"]] = true
		if not GlyphTable.FURNITURE_TABLE.has(r["id"]): fails.append("furn missing shipped " + str(r["id"]))
	for id in GlyphTable.FURNITURE_TABLE:
		if not fids.has(id): fails.append("furn shipped uncounted " + id)
	var fshare := 0
	for fam in CatalogueCounts.FURNITURE_FAMILIES: fshare += CatalogueCounts.FURNITURE_FAMILIES[fam].size()
	if fshare != 27: fails.append("furniture shares %d" % fshare)
	var items := CatalogueCounts.item_rows()
	if items.size() != 44: fails.append("item interim rows %d" % items.size())
	var iids := {}
	for r in items:
		if iids.has(r["id"]): fails.append("item dup " + str(r["id"]))
		iids[r["id"]] = true
	for id in GlyphTable.ITEM_TABLE:
		if not iids.has(id) and not CatalogueCounts.ITEM_EXCLUDED_ALIASES.has(id):
			fails.append("item shipped uncounted " + id)
	for id in CatalogueCounts.ITEM_EXCLUDED_ALIASES:
		if iids.has(id): fails.append("alias counted " + id)
	var ishare := 0
	for fam in CatalogueCounts.ITEM_FAMILIES: ishare += CatalogueCounts.ITEM_FAMILIES[fam].size()
	if ishare != 44: fails.append("item shares %d" % ishare)
	# book family resolved per item
	for id in CatalogueCounts.BOOK_FAMILY:
		if int(GlyphTable.ITEM_TABLE[id]["glyph"]) != int(CatalogueCounts.BOOK_FAMILY[id]):
			fails.append("book glyph " + id)
	if CatalogueCounts.BOOK_FAMILY != {"book": 8, "codex": 236, "scroll": 240, "quire": 236}:
		fails.append("book family interim changed")
	# workshops cited 4.10
	var ws := CatalogueCounts.workshop_pattern_rows()
	if ws.size() != 33: fails.append("workshop rows %d" % ws.size())
	var tiles := {}
	for r in ws: tiles[r["id"]] = r["tiles"]
	if tiles.get("siege") != 25 or tiles.get("quern") != 1 or tiles.get("millstone") != 1:
		fails.append("reserved tiles siege/quern/millstone")
	var n3 := 0
	for r in ws: if r["tiles"] == 9: n3 += 1
	if n3 != 30: fails.append("3x3 rows %d" % n3)
	if tiles.has("trade_depot"): fails.append("depot in denominator")
	# dual-colour 7 + inversion outside
	if CatalogueCounts.DUAL_CATEGORIES.size() != 7: fails.append("dual categories")
	for c in CatalogueCounts.DUAL_CATEGORIES:
		for k in CatalogueCounts.DUAL_CATEGORIES[c]:
			if not GlyphTable.DUAL_COLOUR_RULES.has(k): fails.append("dual rule missing " + k)
	if CatalogueCounts.INVERSION_ROWS.size() != 3: fails.append("inversion rows")
	for id in CatalogueCounts.INVERSION_ROWS:
		if not bool(GlyphTable.FURNITURE_TABLE[id]["inverted"]): fails.append("not inverted " + id)
		if bool(GlyphTable.FURNITURE_TABLE[id]["dual_colour"]): fails.append("inversion counted dual " + id)
	# spot rows
	if int(GlyphTable.DUAL_COLOUR_RULES["hatch_cover"]["glyph"]) != 155: fails.append("hatch cent")
	if int(GlyphTable.DUAL_COLOUR_RULES["wooden_door"]["glyph"]) != 186: fails.append("wooden door dv")
	if int(GlyphTable.DUAL_COLOUR_RULES["metal_door"]["glyph"]) != 240: fails.append("metal door triple-bar")
	var dump := CatalogueCounts.dump()
	for needle in ["interim=27", "interim=44", "24 workshops + 7 furnaces + 2 milling", "doors=all_doors", "inversion_outside=3"]:
		if not dump.contains(needle): fails.append("dump missing " + needle)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in VerifyRegister.EXPECTED_PROMPT_4_8_ISSUED_IDS:
		if reg.count("ID: " + id + "\n") != 1: fails.append("register " + id)
	print(dump)
	if fails.is_empty(): print("PROMPT_4_8_GATE PASS PARTIAL carried=439 discharged=8 furniture=27interim items=44interim workshops=33")
	else: print("PROMPT_4_8_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
