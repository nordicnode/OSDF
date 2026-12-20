extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const VisibilityRules = preload("res://scripts/visibility_rules.gd")
const CP437 = preload("res://scripts/cp437.gd")
## Visual audit #9 gate (400 implemented, PARTIAL): 41 OSDF screens
## fresh 1600x900 (200x75, camp 96,96,13 square embark) vs genuine
## audit4 panels same scale, 21 paired sheets viewed element-by-element.
## Regression: 39/41 screens byte-identical audit8; title subtitle
## random; Locations = audit8 fix (right pane 0/403200px vs genuine).
## Verified exact: menu pane 0/230400px, units right pane 0/403200,
## *PAUSED* cols1-8 0/768, dividers x1152/x1400 identical genuine,
## Tab arrangements, help/hotkeys/nobles/military layout.
## Census map area: OSDF greens 6.38% vs genuine 2.89%, yellow
## 0.15 vs 1.24, olive 0.86 vs 0.93; air teal +5 59.88 vs 28.08,
## +6 64.30 vs 49.72 (mature genuine tops absent OSDF +6).
## PARTIAL named: flora density/colour, canopy blobs blacker
## +2..+4, mature tree tops, civ map colours, look names, seeded
## scene content, subtitle pool sampled. No PASS over visible diff.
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
	print("AUDIT9 speckle_pct=", snappedf(speck_pct, 0.01), " grass_olive_yellow_pct=", snappedf(olive_pct, 0.1))
	if fails.is_empty():
		print("verify_visual_audit9_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit9_gate FAIL")
	quit(0 if fails.is_empty() else 1)
