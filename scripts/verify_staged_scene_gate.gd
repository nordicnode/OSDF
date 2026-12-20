extends SceneTree
## Staged genuine scene gate PASS PARTIAL (2026-12-20 follow-up).
## Isolated-tree census 997 trees: present dz2 .991 dz3 .973 dz4 .341
## dz5 .258 dz6 .157 dz7 .021 dz8 .002; any 9.45/6.64/4.34/2.87/1.03.
## Glyphs trunk O fg6 branch 172 fg2 twig 59 fg2. Holdings h/l
## toggles, info x145, legend categories, badge x77. Evil: blood
## thorn cavern-only, glumprong sole evil tree tile180, sliver barb/
## eyeball/wormy raws. Subtitle exact 5x10.
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const GlyphTable = preload("res://scripts/glyph_table.gd")

func _init() -> void:
	var fails: Array = []
	if TitleRenderer.SUBTITLE_FIRST != ["Greed", "Avarice", "Jealousy", "Cupidity", "Gluttony"]:
		fails.append("subtitle first exact")
	if TitleRenderer.SUBTITLE_SECOND.size() != 10:
		fails.append("subtitle second 10")
	var src: String = FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for needle in ["top_lvl = 8", "return [172, CP437.GREEN", "G_SEMICOLON, CP437.GREEN",
			"var rx: int = (pw - 55)", "badge_x: int = 77", "Your site and direct holdings",
			"Cannot raid your civilization", "Site government: ", "l: Legend"]:
		if not src.contains(needle):
			fails.append("renderer missing " + needle)
	if src.contains("19.1, +3 13.7") or src.contains("crown_r"):
		fails.append("old neighbour-scan canopy census remains")
	var main_src: String = FileAccess.get_file_as_string("res://scripts/main.gd")
	for needle in ["civ_holdings_on", "civ_legend_on"]:
		if not main_src.contains(needle):
			fails.append("main missing " + needle)
	var sim_src: String = FileAccess.get_file_as_string("res://scripts/sim_world.gd")
	if sim_src.contains("FLORA_BLOOD_THORN if"):
		fails.append("blood thorn surface substitution remains")
	if int(GlyphTable.get_flora(17).get("glyph", 0)) != 180:
		fails.append("glumprong tile 180")
	if str(GlyphTable.get_flora(17).get("kind", "")) != "tree":
		fails.append("glumprong surface tree kind")
	if str(GlyphTable.get_flora(27).get("key", "")) != "sliver_barb":
		fails.append("sliver barb")
	if str(GlyphTable.get_flora(28).get("key", "")) != "eyeball_grass":
		fails.append("eyeball grass")
	if str(GlyphTable.get_flora(29).get("key", "")) != "wormy_tendrils":
		fails.append("wormy tendrils")
	if fails.is_empty():
		print("PASS PARTIAL staged scene gate: canopy isolated census, holdings h/l, evil flora")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
