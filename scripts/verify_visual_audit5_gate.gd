extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const UnitListRows = preload("res://scripts/unit_list_rows.gd")
const BiomeTable = preload("res://scripts/biome_table.gd")
const CP437 = preload("res://scripts/cp437.gd")
## Visual audit #5 gate (300 implemented, PARTIAL): subtitle form/pools,
## child Play Make Believe + status colours, flora density bands,
## grass olive share, look grass species naming. Exact strings/forms
## asserted; pool completeness and per-tile assignment remain PARTIAL.
func _init() -> void:
	call_deferred("_run")
func _run() -> void:
	var fails: Array[String] = []
	# Subtitle: form + pools sampled from 24 genuine launches.
	if TitleRenderer.SUBTITLE_FIRST.size() != 5: fails.append("subtitle first pool")
	if TitleRenderer.SUBTITLE_SECOND.size() != 11: fails.append("subtitle second pool")
	var sub: String = TitleRenderer._subtitle()
	if not sub.begins_with("Histories of ") or sub.find(" and ") < 0: fails.append("subtitle form " + sub)
	if TitleRenderer._subtitle() != sub: fails.append("subtitle stable per launch")
	# Child status + colours (genuine units crop audit5).
	if UnitListRows.status({"child": true}, 0) != "Play Make Believe": fails.append("child play")
	if UnitListRows.status({}, 0) != "No Job": fails.append("adult no job")
	if UnitListRows.status_colour({}, 0) != "yellow": fails.append("no job yellow")
	if UnitListRows.status_colour({"state": "Sleep"}, 0) != "cyan": fails.append("sleep cyan")
	if UnitListRows.status_colour({"child": true}, 0) != "cyan": fails.append("play cyan")
	for e in UnitListRows.validate(): fails.append("rows validate " + e)
	# Grass colour mix: olive+yellow <= 10% of grass tiles sampled.
	var olive := 0
	var total := 0
	for y in range(0, 192, 3):
		for x in range(0, 240, 3):
			total += 1
			var fg: int = BiomeTable.resolve_ground_fg(x, y, 13, 1337, 2, 1, true)
			if fg == CP437.BROWN or fg == CP437.YELLOW: olive += 1
	var olive_pct: float = 100.0 * float(olive) / float(total)
	if olive_pct > 10.0: fails.append("grass olive pct %.1f" % olive_pct)
	# Temperate density settings (audit5 census targets).
	var b: Dictionary = BiomeTable.BIOMES[1]
	if int(b["tree_pct_dense"]) > 4 or int(b["sapling_pct_dense"]) > 1: fails.append("temperate density")
	print("AUDIT5 subtitle=", sub, " grass_olive_yellow_pct=", snappedf(olive_pct, 0.1))
	if fails.is_empty():
		print("verify_visual_audit5_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit5_gate FAIL")
	quit(0 if fails.is_empty() else 1)
