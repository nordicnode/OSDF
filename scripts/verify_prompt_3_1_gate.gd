extends SceneTree
func _init() -> void:
	var G = load("res://scripts/embark_geometry.gd")
	var fails: Array[String] = []
	# four denominator rows, exact tile dims, non-square genuinely differs
	var expect := {Vector2i(1,1): Vector2i(48,48), Vector2i(4,4): Vector2i(192,192),
		Vector2i(16,16): Vector2i(768,768), Vector2i(3,5): Vector2i(144,240)}
	if G.SIZES.size() != 4: fails.append("denominator 4")
	for s in G.SIZES:
		var d: Vector2i = G.tile_dims(s[0], s[1])
		if d != expect[Vector2i(s[0], s[1])]: fails.append("dims %s" % str(s))
		if d.x != d.y and s[0] == s[1]: fails.append("transposition hide")
	if G.NON_SQUARE[0] == G.NON_SQUARE[1]: fails.append("non-square equal")
	# allocated shape read back for instantiable sizes (16x16 producer leg deferred 71+)
	for s in [[1,1],[4,4],[3,5]]:
		var w = SimWorld.new({"embark_blocks_x": s[0], "embark_blocks_y": s[1]})
		if Vector2i(w.width, w.height) != G.tile_dims(s[0], s[1]): fails.append("allocated %s" % str(s))
	if SimWorld.MAX_EMBARK_BLOCKS < 16: fails.append("16x16 unembarkable cap")
	# z-extent cited interims: default 32 split 15/1/16, range 27..37
	var ext: Dictionary = G.z_extent()
	if ext["total"] != 32 or ext["sky"] != 15 or ext["surface"] != 1 or ext["underground"] != 16:
		fails.append("default extent %s" % str(ext))
	if G.z_extent(3, 2, -5)["total"] != 27 or G.z_extent(3, 2, 5)["total"] != 37:
		fails.append("range 27..37")
	if G.generated_layer_1(-99) != 0 or G.generated_layer_1(99) != 10: fails.append("L1 clamp 0..10")
	# cursor walk both extremes, square + non-square geometry, clamp, addressable
	for s in [[4,4],[3,5]]:
		var z: int = G.surface_index(ext)
		var seen := {}
		while z < int(ext["total"]) - 1:
			z = G.step_z(z, 1, ext); seen[z] = true
		if z != 31 or G.step_z(z, 1, ext) != z or G.step_z(z, 5, ext) != z: fails.append("top clamp %s" % str(s))
		while z > 0:
			z = G.step_z(z, -1, ext); seen[z] = true
		if z != 0 or G.step_z(z, -1, ext) != 0: fails.append("bottom clamp %s" % str(s))
		for i in range(int(ext["total"])):
			if not G.is_addressable(i, ext): fails.append("level unaddressable %d" % i)
		if G.is_addressable(-1, ext) or G.is_addressable(32, ext): fails.append("beyond-extreme reachable")
	if G.level_class(31, ext) != "sky" or G.level_class(16, ext) != "surface" or G.level_class(0, ext) != "underground":
		fails.append("level classes")
	# rectangle identity: save/load + reclaim/adventure verbatim, fail-closed
	var rec: Dictionary = G.make_site_record(40, 90, 3, 5, ext)
	var back: Dictionary = G.deserialize_site_record(G.serialize_site_record(rec))
	if not G.rectangle_diff(rec, back).is_empty(): fails.append("rectangle reload diff")
	var broken: Dictionary = rec.duplicate(true); broken.erase("z_total")
	if not G.deserialize_site_record(broken).is_empty(): fails.append("missing field re-derived")
	# register rows once each
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in G.IDS:
		if reg.count("\n" + id + "\n") != 1: fails.append("register once " + id)
	# M1 Lane1 genuine rect pins 2026-12-22: manual/finder 1..16, config 2..16
	for m in ["clamp_axis", "clamp_config_axis", "wrap_finder_axis", "finder_values", "parse_embark_rectangle", "resize_rect", "move_rect"]:
		if not G.has_method(m): fails.append("owner missing " + m)
	if G.has_method("clamp_axis"):
		if G.clamp_axis(0) != 1 or G.clamp_axis(1) != 1 or G.clamp_axis(16) != 16 or G.clamp_axis(17) != 16: fails.append("manual clamp 1..16")
		if G.clamp_config_axis(1) != 2 or G.clamp_config_axis(17) != 16 or G.clamp_config_axis(6) != 6: fails.append("config clamp 2..16")
		if G.wrap_finder_axis(4, -3) != 1 or G.wrap_finder_axis(1, 20) != 5 or G.wrap_finder_axis(1, -1) != 16: fails.append("finder wrap 1..16")
		var fv: Array = G.finder_values()
		if fv.size() != 16 or fv[0] != "1" or fv[15] != "16": fails.append("finder values 1..16")
		if G.parse_embark_rectangle("[EMBARK_RECTANGLE:6:3]") != Vector2i(6, 3): fails.append("config parse 6:3")
		if G.parse_embark_rectangle("[EMBARK_RECTANGLE:1:17]") != Vector2i(2, 16): fails.append("config parse clamp 1:17")
		if G.parse_embark_rectangle("") != Vector2i(4, 4): fails.append("config default 4:4")
		var r := {"loc_x": 8, "loc_y": 9, "loc_w": 4, "loc_h": 4}
		r = G.resize_rect(r, "H"); r = G.resize_rect(r, "H"); r = G.resize_rect(r, "H"); r = G.resize_rect(r, "H")
		if int(r["loc_w"]) != 1: fails.append("H shrink to 1 refused below")
		for i in 20: r = G.resize_rect(r, "K")
		if int(r["loc_w"]) != 16 or int(r["loc_x"]) != 0: fails.append("K grow edge to 16")
		r = G.resize_rect(r, "M"); r = G.resize_rect(r, "M"); r = G.resize_rect(r, "M"); r = G.resize_rect(r, "M")
		if int(r["loc_h"]) != 1: fails.append("M top-edge shrink to 1")
		for i in 20: r = G.resize_rect(r, "U")
		if int(r["loc_h"]) != 16 or int(r["loc_y"]) != 0: fails.append("U grow edge to 16")
		var mv := {"loc_x": 3, "loc_y": 9, "loc_w": 4, "loc_h": 4}
		for i in 20: mv = G.move_rect(mv, "k")
		if int(mv["loc_x"]) != 12: fails.append("move clamp max 15 edge")
	# live consumers must use owner, no duplicate 2..16 literals / dead clamp
	var EL = load("res://scripts/embark_loadout.gd")
	if EL.clamp_rect(1) != 1: fails.append("launch clamp_rect widened 1-wide")
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	if main_src.contains('clampi(int(vals[int(cd["idx"])]), 2, 16)'): fails.append("main finder literal 2..16")
	if main_src.contains('embark_site_state["loc_w"] = clampi'): fails.append("finder writes live rect pre-search")
	var title_src := FileAccess.get_file_as_string("res://scripts/title_renderer.gd")
	if title_src.contains('clampi(int(state.get("loc_w", 4)), 2, 16)'): fails.append("title rect literal 2..16")
	if title_src.contains('"values": ["2"'): fails.append("finder criteria floor 2")
	var sim_src := FileAccess.get_file_as_string("res://scripts/sim_world.gd")
	if not sim_src.contains("EmbarkGeometry"): fails.append("sim_world not consuming owner")
	var init_src := FileAccess.get_file_as_string("res://scripts/init_config.gd")
	if not init_src.contains("EMBARK_RECTANGLE"): fails.append("d_init EMBARK_RECTANGLE unparsed")
	print("ROWS 1x1=48x48 4x4=192x192 16x16=768x768 3x5=144x240 extent=", ext)
	if fails.is_empty(): print("PROMPT_3_1_GATE PASS PARTIAL carried=359 discharged=8 total_rows=367 deferred=71+/38.2")
	else: print("PROMPT_3_1_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
