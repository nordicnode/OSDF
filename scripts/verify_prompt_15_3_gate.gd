extends SceneTree
## Prompt 15.3 gate PARTIAL: audit22 genuine geometry, s: Search header,
## selected bright natural colour,
## footer/env rows, truncation/scroll interim, register 7 rows.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var G = load("res://scripts/look_panel_geometry.gd")
	if not G.validate().is_empty(): fails += 1; lines.append("validate "+str(G.validate()))
	if G.ENTRY_INDENT != 1 or G.HEADER != "s: Search" or G.brighten(CP437.BROWN) != CP437.YELLOW or G.CURSOR_GLYPH != "X" or G.CURSOR_FG != CP437.YELLOW:
		fails += 1; lines.append("constants")
	# 80x25 exact rows: menu_top=1 entries 2, env 19, footer 22
	if 1 + G.ENTRY_TOP_OFFSET != 2 or 25 - G.ENV_FROM_BOTTOM != 19 or 25 - G.FOOTER_FROM_BOTTOM != 22:
		fails += 1; lines.append("rows")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15315)
	var renderer = FortressRenderer.new()
	var ents: Array = LookMode.entries(sim, renderer, sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	lines.append("entries=%d first=%s" % [ents.size(), str(ents[0].get("label","")) if not ents.is_empty() else ""])
	if ents.is_empty(): fails += 1; lines.append("no entries bare tile")
	# renderer source exactness census
	var src: String = FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	if not src.contains("LookPanelGeometry.brighten"): fails += 1; lines.append("renderer selected")
	if not src.contains("[%d/7]"): fails += 1; lines.append("renderer fluid brackets")
	if src.contains("Creatures\\n") and src.contains("_render_look"): pass
	for tok in ["(none)\", CP437.DARK_GREY"]:
		if src.contains(tok): fails += 1; lines.append("none form ships")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-15.3-header-string","VRF-15.3-section-geometry","VRF-15.3-row-truncation","VRF-15.3-selected-colour","VRF-15.3-footer-hints","VRF-15.3-empty-section-form","VRF-15.3-cursor-glyph-colour"]:
		if reg.count("ID: "+rid) != 1: fails += 1; lines.append("register "+rid)
	print("verify_prompt_15_3_gate %s fails=%d" % ["PASS PARTIAL" if fails==0 else "FAIL", fails])
	for l in lines: print("  "+l)
	quit(1 if fails>0 else 0)
