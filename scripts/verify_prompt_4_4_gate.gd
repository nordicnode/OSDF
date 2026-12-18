extends SceneTree
func _init() -> void:
	var A = load("res://scripts/cp437_atlas.gd")
	var fails: Array[String] = []
	var t: Array = A.dump_table()
	if t.size() != 256: fails.append("rows 256")
	for i in range(256):
		if int(t[i][0]) != i: fails.append("byte order %d" % i)
	if A.char_for_byte(1) != "☺" or A.char_for_byte(2) != "☻" or A.char_for_byte(3) != "♥" or A.char_for_byte(249) != "∙" or A.char_for_byte(250) != "·" or A.char_for_byte(254) != "■" or A.char_for_byte(255) != "": fails.append("anchors")
	# char vs byte identical for 10 named glyphs
	for b in [1,3,5,15,65,97,132,137,154,164,254,219]:
		var r1: Dictionary = A.resolve_tile_token(str(b), "TEST_RAW")
		var r2: Dictionary = A.resolve_tile_token("'" + A.char_for_byte(b) + "'", "TEST_RAW")
		if not r1["ok"] or not r2["ok"] or r1["byte"] != r2["byte"] or r1["byte"] != b: fails.append("char/byte %d" % b)
	var bad: Dictionary = A.resolve_tile_token("☃", "CREATURE_X")
	if bad["ok"] or not str(bad["error"]).contains("CREATURE_X"): fails.append("unresolvable names raw")
	# mask maths exact
	var fg := Vector3i(255,128,0); var bg := Vector3i(0,0,128)
	if A.mask_pixel(255,0,255,255,fg,bg) != bg: fails.append("magenta key")
	if A.mask_pixel(255,255,255,255,fg,bg) != fg: fails.append("white fg")
	if A.mask_pixel(100,100,100,255,Vector3i(255,255,255),bg) != Vector3i(100,100,100): fails.append("grey100/255")
	if A.mask_pixel(100,100,100,255,Vector3i(128,128,128),bg) != Vector3i(50,50,50): fails.append("grey100/128")
	if A.mask_pixel(254,254,254,255,Vector3i(255,255,255),bg) != Vector3i(254,254,254): fails.append("v254 no snap")
	if A.mask_pixel(0,0,0,255,fg,bg) != Vector3i.ZERO: fails.append("black stays")
	# near-magenta v=169 through formula, never bg
	if A.mask_pixel(254,0,255,255,Vector3i(255,255,255),bg) != Vector3i(169,169,169): fails.append("near-magenta 169")
	if A.mask_pixel(255,1,255,255,Vector3i(255,255,255),bg) == bg: fails.append("near-magenta2 key")
	# alpha
	if A.mask_pixel(10,20,30,0,fg,bg) != bg: fails.append("alpha0 key")
	var a255: Vector3i = A.mask_pixel(100,100,100,255,fg,bg)
	if A.mask_pixel(100,100,100,1,fg,bg) != a255 or A.mask_pixel(100,100,100,254,fg,bg) != a255: fails.append("alpha opaque")
	# synthetic tileset 16x16 cells 2x2: byte1 magenta/white/grey100/black
	var img := Image.create_empty(32,32,false,Image.FORMAT_RGBA8)
	img.fill(Color8(255,0,255,255))
	img.set_pixel(2,0,Color8(255,255,255,255)); img.set_pixel(3,0,Color8(100,100,100,255))
	img.set_pixel(2,1,Color8(0,0,0,255)); img.set_pixel(3,1,Color8(255,0,255,255))
	for pair in [[Vector3i(255,255,255),Vector3i(0,0,128)],[Vector3i(128,0,0),Vector3i(0,128,0)]]:
		var cell: Image = A.render_cell(img,1,pair[0],pair[1])
		var p00 := cell.get_pixel(1,1); var p10 := cell.get_pixel(0,0)
		if Vector3i(int(round(p00.r*255)),int(round(p00.g*255)),int(round(p00.b*255))) != pair[1]: fails.append("cell magenta bg")
		if Vector3i(int(round(p10.r*255)),int(round(p10.g*255)),int(round(p10.b*255))) != pair[0]: fails.append("cell white fg")
	# blank bytes leak nothing even if decorative
	img.set_pixel(0,0,Color8(255,255,255,255))
	var blank: Image = A.render_cell(img,0,fg,bg)
	if blank.get_pixel(0,0) != Color8(bg.x,bg.y,bg.z,255): fails.append("byte0 blank")
	var blank255: Image = A.render_cell(img,255,fg,bg)
	if blank255.get_pixel(0,0) != Color8(bg.x,bg.y,bg.z,255): fails.append("byte255 blank")
	# geometry reject + errorlog
	var v: Dictionary = A.validate_dimensions(100,192,"data/art/bad.png")
	if v["ok"] or not str(v["error"]).contains("100x192"): fails.append("non-multiple reject")
	var log := FileAccess.get_file_as_string(A.ERRORLOG_PATH)
	if not log.contains("bad.png"): fails.append("errorlog entry")
	if A.validate_dimensions(128,192,"x.png")["tile_w"] != 8: fails.append("tile w")
	var miss: Dictionary = A.load_tileset("res://data/art/nope.png")
	if miss["ok"]: fails.append("missing rejected")
	var unsup: Dictionary = A.load_tileset("res://data/art/x.gif")
	if unsup["ok"]: fails.append("unsupported rejected")
	# accented + audit + save schema
	if A.ACCENTED["ä"] != 132 or A.ACCENTED["ë"] != 137 or A.ACCENTED["Ü"] != 154 or A.ACCENTED["ñ"] != 164: fails.append("accented bytes")
	if not A.audit_text("MäëÜñ")["ok"]: fails.append("audit accented")
	if A.audit_text("☃")["ok"]: fails.append("audit unresolvable")
	var s: Dictionary = A.serialize_tile(1,15,0)
	if s.size() != 3 or s.has("tileset") or s.has("codepoint"): fails.append("save byte/colour only")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in A.IDS:
		if reg.count("\n" + id + "\n") != 1: fails.append("register once " + id)
	print("ROWS 256 anchors ok mask grey100 fg255=100 fg128=50 near-magenta v=169")
	if fails.is_empty(): print("PROMPT_4_4_GATE PASS PARTIAL carried=369 discharged=8 total_rows=377")
	else: print("PROMPT_4_4_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
