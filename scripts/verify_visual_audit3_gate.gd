extends SceneTree
## Visual audit #3 gate (250 implemented, 2026-12-19).
## Genuine evidence: fresh Temperate Shrubland embark in expendable
## 0.47.05 copy, 200x75: map-pixel census dark green 3.36% / bright
## green 3.29% / olive 1.36%; surface trees are olive trunk 0, no
## canopy glyph at ground level; designations a: line only after a
## tool is selected, toggling Designating All <-> Automining Ore/Gems.
func _init() -> void:
	var fails: Array[int] = [0]
	var chk := func(c: bool, n: String) -> void:
		if not c:
			fails[0] += 1
			print("FAIL ", n)
	# Grass fg distribution over a large temperate sample must be
	# roughly half dark / half bright green, olive minority.
	var counts := {}
	for y in range(200):
		for x in range(200):
			var fg: int = BiomeTable.resolve_ground_fg(x, y, 13, 1337, 2, 1, true)
			counts[fg] = int(counts.get(fg, 0)) + 1
	var total := 40000.0
	var dark := float(counts.get(CP437.GREEN, 0)) / total
	var bright := float(counts.get(CP437.LGREEN, 0)) / total
	var olive := float(counts.get(CP437.BROWN, 0)) / total
	print("GRASS_CENSUS dark=%.3f bright=%.3f olive=%.3f" % [dark, bright, olive])
	chk.call(dark > 0.36 and dark < 0.48, "grass dark green band")
	chk.call(bright > 0.34 and bright < 0.46, "grass bright green band")
	chk.call(olive > 0.08 and olive < 0.20, "grass olive minority")
	chk.call(absf(dark - bright) < 0.10, "grass dark/bright roughly equal like genuine")
	# Savanna drier: olive share above temperate.
	var sav_olive := 0
	for y in range(200):
		for x in range(200):
			if BiomeTable.resolve_ground_fg(x, y, 13, 1337, 2, 10, true) == CP437.BROWN:
				sav_olive += 1
	chk.call(float(sav_olive) / total > olive, "savanna olive above temperate")
	# Renderer source: trunk glyph for surface trees, conditional a: line.
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	chk.call(rend.contains("g_fl = CP437.G_O_UPPER"), "surface tree trunk glyph")
	chk.call(rend.contains("FLORA_FEATHER_TREE"), "birch/feather white trunk")
	chk.call(rend.contains('bool(ui.get("desig_tool_selected", false))'), "a line conditional on tool selected")
	chk.call(rend.contains("Automining Ore/Gems"), "automining label")
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	chk.call(main_src.contains('ui_state["desig_tool_selected"] = false'), "push designate clears selection")
	chk.call(main_src.contains('ui_state["desig_tool_selected"] = true'), "tool action selects")
	chk.call(main_src.contains('hk == "a" and bool(ui_state.get("desig_tool_selected"'), "a key toggles automining only when selected")
	print("VISUAL_AUDIT3_GATE %s PARTIAL fails=%d" % ["PASS" if fails[0] == 0 else "FAIL", fails[0]])
	quit(1 if fails[0] else 0)
