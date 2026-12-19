extends SceneTree
## FULL paydown batch 2 gate: 5.1 palette, 4.4 atlas, 20.3 anatomy.
## Genuine evidence quoted: 0.47.05 data/init/colors.txt 48 tokens
## [BLACK_R:0]..[WHITE_B:255]; curses_640x300/curses_800x600 atlas
## mask census; fortress save folder listing census (329 entries).
func _init() -> void:
	var fails: Array[String] = []
	# 5.1 palette exact 16 triples, slot order, colors.txt parse.
	var P = load("res://scripts/palette_owner.gd")
	var want := [[0,0,0],[0,0,128],[0,128,0],[0,128,128],[128,0,0],[128,0,128],[128,128,0],[192,192,192],[128,128,128],[0,0,255],[0,255,0],[0,255,255],[255,0,0],[255,0,255],[255,255,0],[255,255,255]]
	if P.SLOTS.size() != 16: fails.append("slots 16")
	for i in range(16):
		if [P.SLOTS[i][1], P.SLOTS[i][2], P.SLOTS[i][3]] != want[i]:
			fails.append("palette triple %d" % i)
	var C = load("res://scripts/cp437.gd")
	for i in range(16):
		var v: Vector3i = C.DEFAULT_PALETTE_RGB8[i]
		if [v.x, v.y, v.z] != want[i]: fails.append("renderer palette %d" % i)
	var txt := FileAccess.get_file_as_string("res://data/init/colors.txt")
	var r: Dictionary = P.parse_colors(txt)
	if not r["errors"].is_empty(): fails.append("colors.txt errors")
	for i in range(16):
		if r["palette"][P.SLOTS[i][0]] != want[i]: fails.append("colors.txt %d" % i)
	# 4.4 atlas census: exact dimensions and mask colour counts.
	# 8x12 mask identical to genuine curses_640x300 (magenta key
	# normalised to black): 7420 white / 17156 black, 0 grey.
	# 10x12 identical to genuine curses_800x600 after batch-2 fix:
	# 7625 white / 66 grey192 (face shading, glyphs 1-2) / 23029 black.
	var cases := [["res://assets/fonts/cp437_8x12.png", 128, 192, 7420, 0, 17156],
		["res://assets/fonts/cp437_10x12.png", 160, 192, 7625, 66, 23029]]
	for c in cases:
		var img := Image.load_from_file(c[0])
		if img == null or img.get_width() != c[1] or img.get_height() != c[2]:
			fails.append("atlas dims " + c[0]); continue
		var white := 0; var grey := 0; var black := 0; var other := 0
		for y in range(img.get_height()):
			for x in range(img.get_width()):
				var p := img.get_pixel(x, y)
				var rgb := Vector3i(int(round(p.r * 255)), int(round(p.g * 255)), int(round(p.b * 255)))
				if rgb == Vector3i(255, 255, 255): white += 1
				elif rgb == Vector3i(192, 192, 192): grey += 1
				elif rgb == Vector3i.ZERO: black += 1
				else: other += 1
		if white != c[3] or grey != c[4] or black != c[5] or other != 0:
			fails.append("atlas census %s w%d g%d b%d o%d" % [c[0], white, grey, black, other])
	# 20.3 anatomy: genuine fortress listing fixture validates;
	# staging never listable; invented names foreign.
	var A = load("res://scripts/save_folder_anatomy.gd")
	var names: Array = ["world.sav", "raw", "events-dfhack.log"]
	for i in range(190): names.append("unit-%d.dat" % i)
	for i in range(106): names.append("region_snapshot-%d.dat" % (i + 1))
	for a in range(1, 6):
		for b in range(1, 6): names.append("feature-%d-%d.dat" % [a, b])
	for i in range(5): names.append("art_image-%d.dat" % i)
	var v: Dictionary = A.validate_anatomy(names, "fortress")
	if not v["ok"] or not v["missing"].is_empty(): fails.append("genuine anatomy validates")
	if v["counts"].get("SAVE-3", 0) != 190 or v["counts"].get("SAVE-6", 0) != 106 \
			or v["counts"].get("SAVE-4", 0) != 25 or v["counts"].get("SAVE-5", 0) != 5:
		fails.append("anatomy counts %s" % str(v["counts"]))
	if A.is_listable_folder("current"): fails.append("staging listable")
	if A.classify("world.json") != "unknown": fails.append("invented name class")
	print("BATCH2 palette16 exact atlas8x12 w7420 atlas10x12 w7625 g66 anatomy 190/106/25/5")
	if fails.is_empty():
		print("FULL_BATCH2_GATE PASS PARTIAL 5.1 profession/precedence VERIFY; 4.4 errorlog/square-atlas VERIFY; 20.3 numbering/mode/raw VERIFY")
	else:
		print("FULL_BATCH2_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
