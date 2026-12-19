extends SceneTree
## Prompt 17.6 gate PARTIAL VRF-17.6-unit-list-scale open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var U = load("res://scripts/unit_list_scale.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	if not U.validate().is_empty(): fails += 1; lines.append("validate")
	# Past every plausible width: exact counts, never clipped/capped.
	for n in [0, 6, 26, 999, 1000, 123456, 10000000]:
		if U.count_label(0, n) != "Citizens (%d)" % n: fails += 1; lines.append("count %d" % n)
		if U.count_width(n) != str(n).length(): fails += 1; lines.append("width %d" % n)
	if S.tab_label(2, 100000) != "Others (100000)": fails += 1; lines.append("shell label")
	# Identical rows exact (Kea/Kea capture), identity by id.
	var units: Array = [
		{"id": 41, "name": "Kea", "deceased": true},
		{"id": 42, "name": "Kea", "deceased": true},
		{"id": 43, "name": "Kea", "deceased": true}]
	var rows: Array = U.row_identity(units, ["Kea", "Kea", "Kea"])
	if rows[0]["display"] != rows[1]["display"]: fails += 1; lines.append("identical display")
	if rows[0]["id"] == rows[1]["id"]: fails += 1; lines.append("distinct id")
	# Selection by id survives removal of same-name twin / reordering.
	var after: Array = [units[2], units[1]]
	if U.resolve_selected_id(after, 42, 0) != 1: fails += 1; lines.append("id landing")
	if U.resolve_selected_id(after, 41, 5) != 1: fails += 1; lines.append("clamp fallback")
	if U.resolve_selected_id([], 42, 0) != -1: fails += 1; lines.append("empty")
	# Retention explicit none, reported past figure, no purge events.
	var acc: Dictionary = U.retention_accounting(U.REPORT_FIGURE + 5)
	if acc["bound"] != "none" or acc["purged"] != 0 or not acc["report"]: fails += 1; lines.append("retention "+str(acc))
	if U.retention_accounting(6)["report"]: fails += 1; lines.append("report early")
	for ev in ["burial", "memorialisation", "body_discovery"]:
		if U.retention_after_event(ev) != "retained_status_only": fails += 1; lines.append("event "+ev)
	# Totals equal listed rows per category at scale.
	var pop: Array = []
	for i in range(300):
		pop.append({"id": 1000 + i, "name": "Urist", "species": "dwarf", "citizen": true, "x": 1, "y": 1, "z": 0})
	var rev := {}
	for c in pop: rev[int(c["id"])] = true
	if S.units_for_tab(pop, [], 0, rev).size() != 300: fails += 1; lines.append("scale rows")
	if U.count_label(0, S.units_for_tab(pop, [], 0, rev).size()) != "Citizens (300)": fails += 1; lines.append("scale label")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_scale.gd")
	for tok in ["hover_card", "sort_units", "debug_spawn", "disambiguate_displays"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + U.VRF) != 1: fails += 1; lines.append("register once")
	print("verify_prompt_17_6_gate %s fails=%d VRF-17.6-unit-list-scale open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
