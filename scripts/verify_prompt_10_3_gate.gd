extends SceneTree
func _init() -> void:
	var fails := 0
	var check := func(n: String, c: bool) -> void:
		if not c: fails += 1; print("FAIL ", n)
	check.call("title xor", TitleEscIntro.title_rows(true).size() == 6 and not TitleEscIntro.title_rows(true).has("Start Playing") and TitleEscIntro.title_rows(false, false).size() == 5)
	check.call("continue xor start", TitleEscIntro.title_rows(true)[0] == "Continue Playing" and TitleEscIntro.title_rows(false, true)[0] == "Start Playing")
	check.call("no legends title", not TitleEscIntro.title_rows(true).has("Legends"))
	check.call("mode no active", StartPlayingFlow.mode_labels("") == ["Dwarf Fortress","Adventurer","Legends"])
	check.call("legends absent active", not StartPlayingFlow.mode_labels("fortress").has("Legends") and not StartPlayingFlow.mode_labels("adventurer").has("Legends"))
	var modes = WorldSaveStore.get_world_modes({"active_mode":"fortress"})
	check.call("live modes no legends", modes.size() == 2)
	check.call("esc world", StartPlayingFlow.esc_destination("title_world_list") == "title")
	check.call("esc mode", StartPlayingFlow.esc_destination("title_mode_select") == "title")
	check.call("destruction refused", StartPlayingFlow.DESTRUCTION_REFUSED)
	check.call("transitions", StartPlayingFlow.TRANSITIONS.size() == 5)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-10.3-deadline-self-1","VRF-10.3-start-gating","VRF-10.3-active-destruction","VRF-10.3-copy-folder-legends","VRF-10.3-music-transitions"]:
		check.call("reg "+id, reg.count("ID: "+id) == 1)
	# Claim404 v4 exact 80x25 census (genuine census v5): mode world
	# row9, modes rows11/12/13, no footer; title Options x27 rows2-7
	# greyed; Legends Artifacts row6 0/0 black selection, footer
	# columns Enter1 ESC30 p55 / x30 d55, counts fixture-stable.
	var grid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size(); grid.cols = 80; grid.rows = 25; grid.ttf_active = false
	var row := func(y: int) -> String:
		var t := ""
		for x in range(80):
			var g: int = grid._glyphs[y * 80 + x]
			t += char(g) if g >= 32 and g <= 126 else " "
		return t
	var modes3: Array[Dictionary] = [{"id": "fortress", "label": "Dwarf Fortress", "available": true}, {"id": "adventurer", "label": "Adventurer", "available": true}, {"id": "legends", "label": "Legends", "available": true}]
	TitleRenderer.render_mode_select(grid, "region1", modes3, 0, "", "Usnuspsmata")
	check.call("mode row9 world", row.call(9).strip_edges() == "Usnuspsmata, Folder: region1")
	check.call("mode rows11-13", row.call(11).strip_edges() == "Dwarf Fortress" and row.call(12).strip_edges() == "Adventurer" and row.call(13).strip_edges() == "Legends")
	check.call("mode subtitle row5", row.call(5).strip_edges().begins_with("Histories of "))
	var footer_blank := true
	for y in range(14, 22):
		if not row.call(y).strip_edges().is_empty(): footer_blank = false
	check.call("mode no footer", footer_blank)
	TitleRenderer.render_title_options(grid, 0)
	var opt_labels := ["Return to Title Screen", "Save Game", "Key Bindings", "Export Local Image", "Music and Sound", "Abort Game"]
	var opt_fg := [CP437.WHITE, CP437.DGRAY, CP437.LGRAY, CP437.DGRAY, CP437.LGRAY, CP437.DGRAY]
	check.call("options header", row.call(0).strip_edges() == "Dwarf Fortress Options")
	for i in range(6):
		check.call("options x27 row%d" % (2 + i), row.call(2 + i).substr(27, opt_labels[i].length()) == opt_labels[i] and grid._fgs[(2 + i) * 80 + 27] == opt_fg[i])
	var rec := {"world_seed": 1337}
	TitleRenderer.render_title_legends(grid, rec, 0, {"subview": "main", "main_idx": 0})
	var leg1: Array[String] = []
	for y in range(25): leg1.append(row.call(y))
	check.call("legends artifacts row6", leg1[6].substr(1, 9) == "Artifacts" and leg1[6].contains("0/0"))
	check.call("legends sel black", grid._bgs[4 * 80 + 1] == CP437.BLACK and grid._fgs[4 * 80 + 1] == CP437.WHITE)
	check.call("legends footer23 cols", leg1[23].substr(1, 6) == "Enter:" and leg1[23].substr(30, 4) == "ESC:" and leg1[23].substr(55, 2) == "p:")
	check.call("legends footer24 cols", leg1[24].substr(30, 2) == "x:" and leg1[24].substr(55, 2) == "d:")
	TitleRenderer.render_title_legends(grid, rec, 0, {"subview": "main", "main_idx": 0})
	var stable := true
	for y in range(25):
		if row.call(y) != leg1[y]: stable = false
	check.call("legends counts fixture-stable", stable)
	print("PROMPT_10_3_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails)
	quit(fails)
