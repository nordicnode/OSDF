extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var d := GlyphCatalogueGate.diff_both_ways()
	if not d.is_empty(): fails.append("diff " + str(d))
	if GlyphCatalogueGate.total(GlyphCatalogueGate.ANCHOR) != 319: fails.append("total")
	if GlyphCatalogueGate.ARENA_ONLY.size() != 0: fails.append("arena")
	# five spot rows with values
	if int(GlyphTable.DUAL_COLOUR_RULES["wooden_door"]["glyph"]) != 186: fails.append("wooden door")
	if int(GlyphTable.DUAL_COLOUR_RULES["metal_door"]["glyph"]) != 240: fails.append("metal door")
	if int(GlyphTable.DUAL_COLOUR_RULES["hatch_cover"]["glyph"]) != 155: fails.append("hatch")
	if int(CreatureTable.SPECIES_TABLE["dwarf"]["glyph"]) != 1: fails.append("dwarf")
	var shrub := false
	for id in GlyphTable.FLORA_TABLE:
		if int(GlyphTable.FLORA_TABLE[id].get("glyph", -1)) == 34: shrub = true
	if not shrub: fails.append("shrub quote glyph absent")
	# designation gaps named, not invented: 9 of 15 glyph-empty owner 87.1
	var gaps := 0
	for r in DrawOrder.DESIGNATIONS:
		if str(r[1]) == "": gaps += 1
	if gaps != 9: fails.append("designation gaps %d" % gaps)
	var dump := GlyphCatalogueGate.dump()
	for needle in ["total=319", "arena_only=0", "open=319", "spot shrub", "deferred"]:
		if not dump.contains(needle): fails.append("dump " + needle)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in VerifyRegister.EXPECTED_PROMPT_4_9_ISSUED_IDS:
		if reg.count("ID: " + id + "\n") != 1: fails.append("register " + id)
	print(dump)
	if fails.is_empty(): print("PROMPT_4_9_GATE PASS PARTIAL carried=446 discharged=8 catalogue=319 open=319 arena_only=0")
	else: print("PROMPT_4_9_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
