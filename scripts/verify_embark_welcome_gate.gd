extends SceneTree
## Embark welcome screen gate PASS PARTIAL VERIFY-208-01-embark-welcome
## Genuine: g08-embarked.png capture + bugtracker 0010762 template.
const Owner = preload("res://scripts/fortress_intro.gd")
const Renderer = preload("res://scripts/title_renderer.gd")

func _init() -> void:
	var fails: Array = []
	if Owner.TITLE != "A Dwarven Outpost": fails.append("title exact")
	for k in ["title_evidenced", "body_template_evidenced", "frame_layout_evidenced",
			"enter_dismisses_evidenced", "arrives_paused_evidenced", "spring_hardcoded_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	for k in ["esc_space_dismiss_evidenced", "reclaim_unretire_fires_evidenced",
			"predator_selection_evidenced", "native_translated_split_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced labelled " + k)
	# Exact template with capture vars (Tosid Tishis / hyenas /
	# Nishthosbut, "Tradedrilled" from g08-embarked.png).
	var paras := Owner.paragraphs("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled")
	if paras.size() != 2: fails.append("two paragraphs")
	if not paras[0].begins_with("You have arrived.  After a journey from the Mountainhomes"): fails.append("para1 opening exact")
	if not paras[0].ends_with("for the glory of all of Tosid Tishis."): fails.append("para1 civ interpolation")
	if not paras[1].begins_with("There are almost no supplies left, but with stout labor comes sustenance."): fails.append("para2 opening exact")
	if paras[1].find("but it is Spring now.") < 0: fails.append("spring hardcoded")
	if paras[1].find("ere the hyenas get hungry.") < 0: fails.append("predator interpolation")
	if not paras[1].ends_with("Nishthosbut, \"Tradedrilled\". Strike the earth!"): fails.append("para2 fort interpolation + strike")
	# Justified wrap at genuine 200-col width (body width 198).
	var lines := Owner.body_lines("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled", 190, 196)
	if lines.size() != 5: fails.append("genuine 200x75 body is 5 lines, got %d" % lines.size())
	for i in [0, 2, 3]:
		if lines.size() > i and lines[i].length() != 196: fails.append("justified line %d fills width" % i)
	if lines.size() > 0 and not lines[0].ends_with("glory of"): fails.append("para1 break glory of exact g08")
	if lines.size() > 1 and not lines[1].ends_with("all of Tosid Tishis."): fails.append("para1 last line matches capture")
	if lines.size() > 2 and not lines[2].ends_with("before winter"): fails.append("para2 break winter exact g08")
	if lines.size() > 3 and not lines[3].begins_with("entombs"): fails.append("para2 line2 entombs exact g08")
	if lines.size() == 5 and not lines[4].ends_with("earth!"): fails.append("last line matches capture")
	# 80x25 wrap: every line within 78, text preserved.
	var small := Owner.body_lines("Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled", 70, 76)
	for l in small:
		if l.length() > 76: fails.append("80-col line overflow")
	var joined := " ".join(small)
	while joined.find("  ") >= 0:
		joined = joined.replace("  ", " ")
	if joined.find("Strike the earth!") < 0: fails.append("80-col strike preserved")
	# Dismiss keys: Enter genuine; Esc/Space interim; others no.
	if not Owner.is_dismiss_key(KEY_ENTER): fails.append("enter dismisses")
	if not Owner.is_dismiss_key(KEY_KP_ENTER): fails.append("kp enter dismisses")
	if Owner.is_dismiss_key(KEY_A): fails.append("letter does not dismiss")
	if Owner.is_dismiss_key(KEY_TAB): fails.append("tab does not dismiss")
	# Render census 80x25 + 200x75: frame DGRAY, title BLACK on
	# LGRAY centred row 0, body WHITE from col 1 row 1.
	for dims in [[80, 25], [200, 75]]:
		var grid = TerminalGrid.new()
		grid.size = Vector2(dims[0] * TerminalGrid.BASE_CELL_W, dims[1] * TerminalGrid.BASE_CELL_H)
		grid._rebuild_grid_size()
		Renderer.render_fortress_intro(grid, "Tosid Tishis", "hyenas", "Nishthosbut", "Tradedrilled")
		var title_row := ""
		for x in range(dims[0]):
			title_row += char(int(grid.get_cell_debug(x, 0).get("glyph", 32)))
		if title_row.find("A Dwarven Outpost") < 0: fails.append("render title %dx%d" % dims)
		var tx := title_row.find("A Dwarven Outpost")
		var tcell: Dictionary = grid.get_cell_debug(tx, 0)
		if int(tcell.get("fg", -1)) != CP437.BLACK or int(tcell.get("bg", -1)) != CP437.LGRAY:
			fails.append("title colours %dx%d" % dims)
		if int(grid.get_cell_debug(0, 0).get("bg", -1)) != CP437.DGRAY: fails.append("frame colour %dx%d" % dims)
		var bcell: Dictionary = grid.get_cell_debug(2, 2)
		if int(bcell.get("glyph", -1)) != CP437.char_to_code("Y") or int(bcell.get("fg", -1)) != CP437.WHITE:
			fails.append("body starts col2 row2 white %dx%d" % dims)
	if fails.is_empty():
		print("verify_embark_welcome_gate PASS PARTIAL VERIFY-208-01-embark-welcome")
		quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
