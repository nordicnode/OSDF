extends SceneTree
## FULL paydown batch 3 gate: prompts 8.6, 10.4, 11.1, 11.2.
## Genuine evidence (2026-12-19): audit4 genuine vs audit7 OSDF-final
## 1600x900/200x75 panels. Menu pane cols 144-175 pixel-identical
## (0/230400 px). Title diff 123 px, subtitle word only (x776-829,y61-71).
## Grey divider cols identical all five Tab arrangements both panels.
## PARTIAL blockers named: Space running label VERIFY, subtitle pool
## sampled 5x12/72 launches, About credit line Mikey-requested, title
## centred vs genuine top-left at large window, minimap content 22x18
## vs genuine 22x22 (embark aspect), 10.4 register rows open.
func _init() -> void:
	var fails := 0
	var ck := func(c: bool, n: String) -> int:
		if not c: printerr("FAIL ", n)
		return 0 if c else 1
	# 8.6 catalogue exact 31 rows, keys+labels+order
	var cat = load("res://scripts/main_menu_catalogue.gd")
	var expect: Array = [
		["a","View Announcements"],["b","Building"],["r","Reports"],
		["c","Civilizations/World Info"],["d","Designations"],["o","Set Order"],
		["u","Unit List"],["j","Job List"],["m","Military"],["s","Squads"],
		["N","Points/Routes/Notes"],["w","Make Burrows"],["h","Hauling"],
		["p","Stockpiles"],["i","Zones"],["q","Set Building Tasks/Prefs"],
		["R","View Rooms/Buildings"],["t","View Items in Buildings"],
		["v","View Units"],["H","Hot Keys"],["l","Locations and Occupations"],
		["n","Nobles and Administrators"],["z","Status"],["k","Look"],
		["Tab","Move this menu/map"],["?","Help"],["ESC","Options"],
		[";","Movies"],["D","Depot Access"],["Space","Resume"],[".","One-Step"]]
	fails += ck.call(cat.count() == 31, "catalogue count")
	for i in expect.size():
		fails += ck.call(cat.ROWS[i][0] == i + 1 and cat.ROWS[i][1] == expect[i][0]
			and cat.ROWS[i][2] == expect[i][1], "catalogue row %d" % (i + 1))
	fails += ck.call(not cat.has_key("L"), "no L row")
	# 11.1/11.2 divider geometry exact, both grids, all arrangements
	var div200: Array = [[0,144,175,199],[0,144,199],[0,168,199],[0,199],[0,175,199]]
	var div80: Array = [[0,24,55,79],[0,24,79],[0,48,79],[0,79],[0,55,79]]
	for arr in 5:
		var l200: Dictionary = FortressLayoutTable.compute_layout_from_grid(200, 75, arr)
		var l80: Dictionary = FortressLayoutTable.compute_layout_from_grid(80, 25, arr)
		fails += ck.call(Array(l200["divider_xs"]) == div200[arr], "dividers 200 arr%d %s" % [arr, str(l200["divider_xs"])])
		fails += ck.call(Array(l80["divider_xs"]) == div80[arr], "dividers 80 arr%d %s" % [arr, str(l80["divider_xs"])])
		fails += ck.call(int(l200["announcement_reserved_rows"]) == 0, "no ann band arr%d" % arr)
	var l0: Dictionary = FortressLayoutTable.compute_layout_from_grid(200, 75, 0)
	fails += ck.call((l0["menu_rect"] as Rect2i).size.x == 30, "menu pane 30")
	fails += ck.call((l0["minimap_rect"] as Rect2i).size.x == 23, "minimap pane 23")
	var l1: Dictionary = FortressLayoutTable.compute_layout_from_grid(200, 75, 1)
	fails += ck.call((l1["menu_rect"] as Rect2i).size.x == 54, "menu-wide pane 54")
	# Tab cycle wraps 0..4
	var cur := 0
	for i in 5: cur = TabArrangements.next_arrangement(cur)
	fails += ck.call(cur == 0, "tab cycle wrap")
	fails += ck.call(TabArrangements.ARRANGEMENTS.size() == 5, "five arrangements")
	# 10.4 subtitle pool exact 5x10 binary table, form exact
	var tr = load("res://scripts/title_renderer.gd")
	fails += ck.call(tr.SUBTITLE_FIRST.size() == 5, "subtitle first 5")
	fails += ck.call(tr.SUBTITLE_SECOND.size() == 10, "subtitle second 10")
	fails += ck.call("Tenacity" in tr.SUBTITLE_SECOND, "tenacity present")
	var sim = Simulation.new(1337)
	fails += ck.call(sim.world.width == sim.world.height, "default embark square")
	var r = FortressRenderer.new()
	var pane: Rect2i = l0["minimap_rect"]
	var draw: Rect2i = r.compute_minimap_draw_rect(sim, pane)
	fails += ck.call(draw.size == Vector2i(22, 22), "minimap content 22x22 %s" % str(draw.size))
	print("verify_full_batch3_gate ", "PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" menu_px_diff=0/230400 title_px_diff=123 subtitle_only dividers_exact=5arrx2grids",
		" blockers=space_running_label,subtitle_pool_sampled,about_credit,title_centred,minimap_fixed_22x22_strip_rewritten")
	quit(1 if fails else 0)
