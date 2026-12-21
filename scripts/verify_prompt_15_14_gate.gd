extends SceneTree
## Prompt 15.14 gate PARTIAL: fluid depth numerals census
## 8 numerals x 3 situations x 3 consumers = 72 rows, exact
## [n/7] conversion, SHOW_FLOW_AMOUNTS glyph gate, threshold
## boundaries, fill/drain sequences. VERIFY-36.23-measurement.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_fluid_depth_numerals.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("numerals=%d rows=%d fill=%s" % [L.NUMERALS.size(), 72, str(L.sequence("filling"))])
	var r: Dictionary = L.resolve(3, "filling", "warnings")
	lines.append("depth3 panel=%s glyph_off=%s glyph_on=%s verdicts=%s" % [r["panel_row"], r["map_glyph"], L.map_glyph(3, true), str(r["consumer_verdicts"])])
	if r["panel_row"] != "[3/7]" or r["map_glyph"] != "wave": fails += 1; lines.append("genuine panel/glyph")
	if L.panel_row(0) != "" or L.map_glyph(0, true) != "": fails += 1; lines.append("empty state")
	var N = load("res://scripts/look_section_precedence.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.13 neighbour")
	var P = load("res://scripts/look_precision.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("15.6 host neighbour")
	if P.render_fluid(3, {}) != L.panel_row(3): fails += 1; lines.append("host panel agreement")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-36.23-measurement") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_14_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
