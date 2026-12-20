extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const VisibilityRules = preload("res://scripts/visibility_rules.gd")
const CP437 = preload("res://scripts/cp437.gd")
## Visual audit #18 gate (625 implemented, PARTIAL): 41 OSDF screens
## fresh 1600x900 (200x75, camp 96,96,13) vs genuine audit4 panels
## same scale, 41 paired sheets + 11 contact sheets viewed, plus
## welcome/create-world/site/prepare/legends extras viewed. Title
## subtitle random (Gluttony and Dynamism, 1592px vs genuine incl.
## Continue seeded). Slice changes visible correct-direction:
## 7 founders, wagon goods building-items 23590px vs audit17;
## announcements/locations/military/reports/help identical audit17.
## Exact zero-diff genuine: title pane 0/230400, locations right
## 0/403200, units right 0/403200, *PAUSED* 0/768, dividers 0/900.
## Census unchanged green 5.99/2.18 yellow 0.12/1.31 olive
## 1.01/0.76; air teal +1 0/0 +2 24.35/18.57 +3 30.49/28.05
## +4 38.11/24.74 +5 61.36/28.43 +6 65.31/50.47.
## PARTIAL named: flora denser/greener (no census retune),
## canopy larger/blacker, mature tops sparse/absent, civ colours,
## look names, seeded content/date, rooms Wagon-only, hotkeys
## Gate row absent, welcome native=translated, site Region~World,
## prepare blank direct-state only (normal rows step1-verified),
## subtitle sampled, title smoothing. No PASS over visible diff.
func _init() -> void:
	call_deferred("_run")
func _run() -> void:
	var fails: Array[String] = []
	if TitleRenderer.SUBTITLE_FIRST.size() != 5: fails.append("subtitle first pool")
	if TitleRenderer.SUBTITLE_SECOND.size() != 12: fails.append("subtitle second pool")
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
	print("AUDIT18 speckle_pct=", snappedf(speck_pct, 0.01), " grass_olive_yellow_pct=", snappedf(olive_pct, 0.1))
	if fails.is_empty():
		print("verify_visual_audit18_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit18_gate FAIL")
	quit(0 if fails.is_empty() else 1)
