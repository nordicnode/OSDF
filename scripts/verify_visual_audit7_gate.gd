extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const VisibilityRules = preload("res://scripts/visibility_rules.gd")
const CP437 = preload("res://scripts/cp437.gd")
## Visual audit #7 gate (350 implemented, PARTIAL): subtitle pool
## 72 genuine launches total (24 fresh audit7, Space-skip), new
## second word Tenacity observed twice; pool now 5x12. Regression
## vs audit6 final pixel-identical except title subtitle. Flora,
## air, minimap PARTIAL diffs named in audit report, not gated exact.
func _init() -> void:
	call_deferred("_run")
func _run() -> void:
	var fails: Array[String] = []
	if TitleRenderer.SUBTITLE_FIRST.size() != 5: fails.append("subtitle first pool")
	if TitleRenderer.SUBTITLE_SECOND.size() != 12: fails.append("subtitle second pool")
	if not ("Tenacity" in TitleRenderer.SUBTITLE_SECOND): fails.append("tenacity")
	if not ("Determination" in TitleRenderer.SUBTITLE_SECOND): fails.append("determination")
	if not ("Perseverance" in TitleRenderer.SUBTITLE_SECOND): fails.append("perseverance")
	var sub: String = TitleRenderer._subtitle()
	if not sub.begins_with("Histories of "): fails.append("subtitle form")
	var speck := 0
	var total := 0
	for y in range(0, 192):
		for x in range(0, 240):
			total += 1
			if VisibilityRules.sample_unrevealed_noise(x, y, 10, 1337).x != CP437.G_SPACE:
				speck += 1
	var speck_pct: float = 100.0 * float(speck) / float(total)
	if speck_pct < 1.2 or speck_pct > 2.2: fails.append("speckle pct %.2f" % speck_pct)
	var olive := 0
	var gtotal := 0
	for y in range(0, 192, 3):
		for x in range(0, 240, 3):
			gtotal += 1
			var fg: int = BiomeTable.resolve_ground_fg(x, y, 13, 1337, 2, 1, true)
			if fg == CP437.BROWN or fg == CP437.YELLOW: olive += 1
	var olive_pct: float = 100.0 * float(olive) / float(gtotal)
	if olive_pct > 6.0: fails.append("grass olive pct %.1f" % olive_pct)
	var b: Dictionary = BiomeTable.BIOMES[1]
	if int(b["tree_pct_dense"]) > 2: fails.append("temperate tree density")
	print("AUDIT7 subtitle=", sub, " speckle_pct=", snappedf(speck_pct, 0.01), " grass_olive_yellow_pct=", snappedf(olive_pct, 0.1))
	if fails.is_empty():
		print("verify_visual_audit7_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit7_gate FAIL")
	quit(0 if fails.is_empty() else 1)
