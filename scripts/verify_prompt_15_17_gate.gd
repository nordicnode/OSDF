extends SceneTree
## Prompt 15.17 gate PARTIAL: look panel freshness census
## 7 row classes x 5 mutations = 35 rows, live-per-tick refresh,
## cursor retained by identity, stale action refused.
## VERIFY-39.22-15-17-concurrency.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_freshness.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for c in L.ROW_CLASSES:
		for m in L.MUTATIONS:
			if L.resolve(c, m)["verdict"] == "rowed": rowed += 1
			else: impossible += 1
	lines.append("classes=%d mutations=%d rowed=%d impossible=%d" % [L.ROW_CLASSES.size(), L.MUTATIONS.size(), rowed, impossible])
	if rowed + impossible != 35: fails += 1; lines.append("census")
	var r: Dictionary = L.resolve("creature", "departed")
	if r["refresh_basis"] != "live per tick": fails += 1; lines.append("basis")
	var rows := [{"id": 10, "section": "creature"}, {"id": 20, "section": "item_pile"}]
	var v: Dictionary = L.refresh(rows, 10, [10], [])
	if v["cursor_id"] != -1: fails += 1; lines.append("vanished cursor")
	if L.act(v["rows"], 10)["target_id"] != -1: fails += 1; lines.append("stale action")
	var N = load("res://scripts/look_estimate_sampling.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.16 neighbour")
	var H = load("res://scripts/look_selection_invalidation.gd")
	if not H.validate().is_empty(): fails += 1; lines.append("15.10 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-39.22-15-17-concurrency") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_17_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
