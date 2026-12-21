extends SceneTree
## Prompt 15.2 gate PARTIAL: exact strings (no header/sections per ref25),
## +/- direction wrap (discharge28A genuine), Enter detail, f/d/m/h flags, tile line, register.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var P = load("res://scripts/look_panel.gd")
	var L = load("res://scripts/look_mode.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("validate")
	if P.FOOTER != "ESC: Done" or P.SCROLL_FOOTER != "+-*/: Scroll": fails += 1; lines.append("footer strings")
	# direction: + down, - up, wrap both ends, page clamp PARTIAL
	if P.browse(0,"+",9) != 1 or P.browse(8,"+",9) != 0 or P.browse(0,"-",9) != 8: fails += 1; lines.append("browse")
	if P.browse(0,"*",9) != 8 or P.browse(8,"/",9) != 0: fails += 1; lines.append("page")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15215)
	var w = sim.world
	var cx: int = w.camp_x; var cy: int = w.camp_y; var cz: int = w.surface_z
	var dwarf = null
	for c in sim.creatures:
		if str(c.get("species","")) == "dwarf": dwarf = c; break
	if dwarf != null:
		dwarf["x"]=cx; dwarf["y"]=cy; dwarf["z"]=cz
		w.add_creature_occupant(cx,cy,cz,int(dwarf["id"]))
	sim.spawn_item("barrel","barrel",SimWorld.M_WOOD,cx,cy,cz)
	var renderer = FortressRenderer.new()
	var ents: Array = L.entries(sim, renderer, cx, cy, cz)
	var kinds: Array = []
	for e in ents: kinds.append(str(e["kind"]))
	lines.append("kinds=%s" % str(kinds))
	# order creatures before items before terrain
	if kinds.find("creature") > kinds.find("item"): fails += 1; lines.append("order c/i")
	if kinds.find("item") > kinds.find("terrain"): fails += 1; lines.append("order i/t")
	# Enter per kind
	for e in ents:
		var t: Dictionary = L.detail_target(e)
		if str(e["kind"]) in ["creature","item","building"] and not bool(t["open"]): fails += 1; lines.append("enter")
	# flags f/d/m/h on item only, each toggles exactly its flag
	var item_entry := {}
	for e in ents:
		if str(e["kind"]) == "item": item_entry = e
	if item_entry.is_empty(): fails += 1; lines.append("no item")
	else:
		for key in ["f","d","m","h"]:
			if not P.toggle_flag(sim, item_entry, key): fails += 1; lines.append("toggle "+key)
		var suf: String = P.flag_suffix(sim, item_entry)
		lines.append("suffix=%s" % suf)
		for word in ["forbidden","dump","melt","hidden"]:
			if not suf.contains(word): fails += 1; lines.append("suffix "+word)
		if P.toggle_flag(sim, {"kind":"creature","id":1}, "f"): fails += 1; lines.append("creature flag")
	# tile line fluid 3/7 contaminant designation, absent slots vanish
	var tl: String = P.tile_line("granite","floor","water 3/7","mud","","Desig: dig")
	lines.append("tile=%s" % tl)
	if tl != "granite, floor, water 3/7, mud, Desig: dig": fails += 1; lines.append("tile line")
	if P.tile_line("","floor","","","","") != "floor": fails += 1; lines.append("absent slots")
	# negative census
	var src: String = FileAccess.get_file_as_string("res://scripts/look_panel.gd")
	for tok in ["hover_card","tooltip","click_to_inspect"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-15.2-verify-1","VRF-15.2-verify-2","VRF-15.2-verify-3","VRF-15.2-verify-4"]:
		if reg.count("ID: "+rid) != 1: fails += 1; lines.append("register "+rid)
	print("verify_prompt_15_2_gate %s fails=%d" % ["PASS PARTIAL" if fails==0 else "FAIL", fails])
	for l in lines: print("  "+l)
	quit(1 if fails>0 else 0)
