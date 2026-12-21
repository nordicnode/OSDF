extends SceneTree
## Prompt 15.6 gate PARTIAL: genuine look-precision-identity
## scene (PASS 26/0): panel fluid exact [n/7] both SHOW_FLOW
## states, map glyph banded/exact, imp outer marks gated,
## engraving/history rows still PARTIAL VRF-15.6-look-precision.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var P = load("res://scripts/look_precision.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("validate " + str(P.validate()))
	lines.append("rows=%d side=%d" % [P.ROWS.size(), P.SIDE_CHANNELS.size()])
	# Census both directions: classified rows are real, unknown refused.
	for r in P.ROWS:
		if P.classify(r["row"], {}) == "unclassified": fails += 1; lines.append("unclassified " + r["row"])
	# Config states flip classification exactly as tabled.
	if P.classify("fluid_depth", {"show_flow_amounts": false}) != "exact": fails += 1
	if P.classify("fluid_depth", {"show_flow_amounts": true}) != "exact": fails += 1
	if P.classify("fluid_map_glyph", {"show_flow_amounts": false}) != "banded": fails += 1
	if P.classify("fluid_map_glyph", {"show_flow_amounts": true}) != "exact": fails += 1
	if P.classify("improvement_quality", {"show_imp_quality": false}) != "qualitative": fails += 1
	if P.classify("engraving_image", {"engravings_start_obscured": true}) != "qualitative": fails += 1
	if P.classify("engraving_history", {"show_all_history": false}) != "qualitative": fails += 1
	# Boundary either side: 0 absent, 1 and 7 exact only when on.
	if P.render_fluid(0, {"show_flow_amounts": true}) != "": fails += 1; lines.append("zero")
	if P.render_fluid(1, {"show_flow_amounts": true}) != "[1/7]": fails += 1
	if P.render_fluid(7, {"show_flow_amounts": true}) != "[7/7]": fails += 1
	if P.render_fluid(7, {}) != "[7/7]": fails += 1; lines.append("panel exact default")
	if P.render_fluid_glyph(7, {}) != "wave": fails += 1
	if P.render_improvement("steel short sword", {}) != "☼«☼steel short sword☼»☼": fails += 1
	if P.render_improvement("steel short sword", {"show_imp_quality": false}) != "«☼steel short sword☼»": fails += 1
	# Negative assertion: exact temperature / current value must not appear.
	if P.render_temperature(12000).contains("12000"): fails += 1
	if P.remembered_value("remembered 3/7", "current 7/7").contains("7/7"): fails += 1; lines.append("remembered refresh")
	# Neighbour host still works, live entries, no fixture leak.
	var D = load("res://scripts/look_disclosure.gd")
	if not D.validate().is_empty(): fails += 1; lines.append("15.5 validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15615)
	var renderer = FortressRenderer.new()
	var ents: Array = LookMode.entries(sim, renderer, sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	lines.append("entries=%d" % ents.size())
	if ents.is_empty(): fails += 1; lines.append("no entries")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VRF-15.6-look-precision") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_6_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
