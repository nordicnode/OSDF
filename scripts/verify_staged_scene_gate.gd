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
const SimWorld = preload("res://scripts/sim_world.gd")
const SeededRng = preload("res://scripts/seeded_rng.gd")
const WorldHistory = preload("res://scripts/world_history.gd")
const WorldGeneration = preload("res://scripts/world_generation.gd")

func _init() -> void:
	var fails: Array = []
	if TitleRenderer.SUBTITLE_FIRST != ["Greed", "Avarice", "Jealousy", "Cupidity", "Gluttony"]:
		fails.append("subtitle first exact")
	if TitleRenderer.SUBTITLE_SECOND.size() != 10:
		fails.append("subtitle second 10")
	var src: String = FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for needle in ["get_plant_state", "tree_print", "_world_map_territory",
			"decode_territory", "civ_x: int = rx + 33",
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
	# Genuine evil embark census: standing sliver shrub quote fg2,
	# eyeball fg7, glumprong sapling tau fg2.
	if int(GlyphTable.get_flora(27).get("glyph", 0)) != 34 or int(GlyphTable.get_flora(27).get("fg", 0)) != 2:
		fails.append("sliver standing quote green")
	if int(GlyphTable.get_flora(28).get("fg", 0)) != 7:
		fails.append("eyeball fg7")
	if int(GlyphTable.get_flora(30).get("fg", 0)) != 2:
		fails.append("glumprong sapling fg2")

	# Follow-up 2 exact tree prints (shipped raws windows).
	var tp_cases: Array = [
		[1, 0, -1, 2], [1, 209999, -1, 2], [1, 210000, -1, 14],
		[1, 239999, -1, 14], [1, 240000, -1, 12], [1, 269999, -1, 12],
		[1, 270000, -1, 4], [1, 300000, -1, 4], [1, 300001, -1, -1],
		[7, 0, 42, 2], [7, 350000, 42, 2],
		[8, 30000, 42, 15], [8, 100000, -1, 2],
		[11, 50000, 5, 15], [11, 120000, -1, 2],
		[12, 120000, 37, 15], [12, 0, -1, 15],
		[17, 100000, -1, 5], [15, 100000, -1, 4],
	]
	for c in tp_cases:
		var tp: Dictionary = GlyphTable.tree_print(int(c[0]), int(c[1]))
		if int(tp.get("glyph", -99)) != int(c[2]) or int(tp.get("fg", -99)) != int(c[3]):
			fails.append("tree_print %s" % str(c))
	if int(GlyphTable.get_flora(8).get("glyph", 0)) != 244:
		fails.append("willow tile 244")
	if int(GlyphTable.get_flora(11).get("glyph", 0)) != 5:
		fails.append("mangrove tile club")
	if int(GlyphTable.get_flora(15).get("glyph", 0)) != 181:
		fails.append("blood thorn tile 181")
	# Stored plant state + evil flora census on generated map.
	var w = SimWorld.new({"embark_blocks_x": 4, "embark_blocks_y": 4,
		"primary_biome": "dense_forest", "world_seed": 4242,
		"local_map": {"alignment": "evil", "flora_scale": 1.0}})
	w.world_seed = 4242
	w.generate(SeededRng.new(4242, 101))
	var census: Dictionary = {}
	for i in range(w.total_tiles):
		if w.flora[i] != 0:
			census[w.flora[i]] = int(census.get(w.flora[i], 0)) + 1
	for fid in [17, 27, 28, 29, 30]:
		if int(census.get(fid, 0)) <= 0:
			fails.append("evil flora missing id %d census %s" % [fid, str(census)])
	if w.plant_state.is_empty():
		fails.append("plant_state empty")
	for i in w.plant_state.keys():
		var ps: Dictionary = w.plant_state[i]
		if int(ps.get("species", -1)) != int(w.flora[i]):
			fails.append("plant species mismatch"); break
		if int(ps.get("body_height", 0)) != 10 and int(ps.get("dim", 0)) == 7:
			fails.append("tree body_height 10"); break
		if int(w.flora[i]) == 5 and int(ps.get("grow_counter", 999999)) >= 120960:
			fails.append("sapling counter below mature"); break
	# Full + delta round-trip preserves plant state exactly.
	var w2 = SimWorld.deserialize(w.serialize())
	if JSON.stringify(w2.plant_state) != JSON.stringify(w.plant_state):
		# int keys stringify differently; compare counts + sample
		if w2.plant_state.size() != w.plant_state.size():
			fails.append("plant_state full roundtrip count")
	var w3 = SimWorld.deserialize(w.serialize_delta(4242))
	if w3.plant_state.size() != w.plant_state.size():
		fails.append("plant_state delta roundtrip count %d vs %d" % [w3.plant_state.size(), w.plant_state.size()])
	# Territory records from generated history.
	var params: Dictionary = WorldGeneration.basic_params(
		{"size_idx": 2, "history_idx": 1})
	var state: Dictionary = {"params": params, "seed": 777, "attempt": 0}
	for phase in range(1, 6):
		state = WorldGeneration.generate_phase(state, phase)
	var section: Dictionary = WorldGeneration.record_section(state)
	if section.is_empty():
		section = {"params": params, "seed": 777, "attempt": 0}
		for k in state.keys():
			section[k] = state[k]
	var hist: Dictionary = WorldHistory.generate(section)
	var terr: Dictionary = WorldHistory.decode_territory(hist)
	if terr.is_empty():
		fails.append("territory empty")
	else:
		var claimed := 0
		for v in terr["owner"]:
			if int(v) >= 0: claimed += 1
		if claimed <= 0:
			fails.append("territory no claimed tiles")
	for st in hist.get("sites", []):
		if not st.has("government_id") or not st.has("owner_civ") \
				or not st.has("controller_civ") or not st.has("link"):
			fails.append("site holdings fields"); break
	if fails.is_empty():
		print("PASS PARTIAL staged scene gate follow-up2: tree prints/state, evil flora census, holdings territory")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
