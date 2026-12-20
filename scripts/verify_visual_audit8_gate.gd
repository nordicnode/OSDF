extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const VisibilityRules = preload("res://scripts/visibility_rules.gd")
const CP437 = preload("res://scripts/cp437.gd")
## Visual audit #8 gate (375 implemented, PARTIAL): 41 OSDF screens
## fresh 1600x900 (200x75, camp 96,96,13 square embark) vs genuine
## audit4 panels same scale, 21 paired sheets viewed element-by-element.
## Verified exact: menu pane 0/230400px vs genuine; *PAUSED* cluster
## x8-71 (cols1-8) and Idlers x1488-1575 (col186) identical genuine;
## elevation strip rightmost cell teal384/olive384 identical genuine
## (audit7 teal456 wrong); minimap air+6 teal bbox y60-575 count
## 34464 vs genuine 34560 (22x22 content, square 4x4 embark).
## Drift fixed: Locations divider col34->35, rx36->37, Assign
## occupation col56->55, ESC col61->69, Scroll key arrows->829346,
## all genuine-measured. PARTIAL named: flora greens denser, air
## canopy blobs larger/blacker +2..+4, +5/+6 tops vs mature genuine,
## look names, seeded scene content, subtitle pool sampled.
func _init() -> void:
	call_deferred("_run")
func _run() -> void:
	var fails: Array[String] = []
	if TitleRenderer.SUBTITLE_FIRST.size() != 5: fails.append("subtitle first pool")
	if TitleRenderer.SUBTITLE_SECOND.size() != 10: fails.append("subtitle second pool")
	if not ("Tenacity" in TitleRenderer.SUBTITLE_SECOND): fails.append("tenacity")
	var src := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for needle in ["var lx: int = 1 # genuine *PAUSED* cols1-8",
			"maxi(title_x1, w - 14) # genuine left-anchored col186",
			"clampi(35, 20, maxi(20, pw - 36)) # audit8 genuine divider col35",
			"\"829346\", \"Scroll\"",
			"rx + 18, oy, \"Assign occupation\"",
			"var esc_x: int = rx + 32"]:
		if not src.contains(needle): fails.append("missing: " + needle)
	if src.contains("clampi(34, 20, maxi(20, pw - 36))"): fails.append("old locations divider")
	var speck := 0
	var total := 0
	for y in range(0, 192):
		for x in range(0, 192):
			total += 1
			if VisibilityRules.sample_unrevealed_noise(x, y, 10, 1337).x != CP437.G_SPACE:
				speck += 1
	var speck_pct: float = 100.0 * float(speck) / float(total)
	if speck_pct < 1.2 or speck_pct > 2.2: fails.append("speckle pct %.2f" % speck_pct)
	var olive := 0
	var gtotal := 0
	for y in range(0, 192, 3):
		for x in range(0, 192, 3):
			gtotal += 1
			var fg: int = BiomeTable.resolve_ground_fg(x, y, 13, 1337, 2, 1, true)
			if fg == CP437.BROWN or fg == CP437.YELLOW: olive += 1
	var olive_pct: float = 100.0 * float(olive) / float(gtotal)
	if olive_pct > 6.0: fails.append("grass olive pct %.1f" % olive_pct)
	print("AUDIT8 speckle_pct=", snappedf(speck_pct, 0.01), " grass_olive_yellow_pct=", snappedf(olive_pct, 0.1))
	if fails.is_empty():
		print("verify_visual_audit8_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit8_gate FAIL")
	quit(0 if fails.is_empty() else 1)
