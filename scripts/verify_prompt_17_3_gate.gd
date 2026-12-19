extends SceneTree
## Prompt 17.3 gate PARTIAL: exact ref53 geometry, cascade triage.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var G = load("res://scripts/unit_list_geometry.gd")
	var R = load("res://scripts/unit_list_rows.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	if not G.validate().is_empty(): fails += 1; lines.append("geometry validate")
	if G.tab_starts(["Citizens (26)", "Pets/Livestock (18)", "Others (35)", "Dead/Missing (6)"], 80) != [2, 18, 40, 54]:
		fails += 1; lines.append("tab starts")
	if G.CONTENT_X != 2 or G.LIST_TOP != 4 or G.job_x(80) != 40: fails += 1; lines.append("columns")
	if G.footer_rows(25) != [21, 22]: fails += 1; lines.append("footer rows")
	if G.FOOTER_X != [[2, 15, 32, 47, 62], [2, 32, 47, 62]]: fails += 1; lines.append("footer x")
	for tab in range(4):
		if G.mood_glyph({"mood": 0}, tab) != "": fails += 1; lines.append("mood glyph tab %d" % tab)
	if G.EMPTY_TEXT != "No units in this category.": fails += 1; lines.append("empty text")
	# Cascade triage (a-C11): mixed dead/missing/berserk/patient, no
	# invented priority, terminal forms never merely stressed.
	var pop: Array = [
		{"id": 1, "species": "dwarf", "faction": "fortress", "berserk": true},
		{"id": 2, "species": "dwarf", "faction": "fortress", "melancholy": true},
		{"id": 3, "species": "dwarf", "faction": "fortress", "catatonic": true},
		{"id": 4, "species": "dwarf", "faction": "fortress", "state": "Resting", "sealed_patient": true},
		{"id": 5, "species": "dwarf", "faction": "fortress", "state": "Idle"},
	]
	var dead: Array = [{"id": 6, "deceased": true}, {"id": 7, "missing": true}]
	var cit: Array = S.units_for_tab(pop, dead, 0, {})
	if cit.size() != 5: fails += 1; lines.append("cascade citizens %d" % cit.size())
	for i in range(5):
		if int(cit[i]["id"]) != i + 1: fails += 1; lines.append("cascade order")
	var forms := [R.status(pop[0], 0), R.status(pop[1], 0), R.status(pop[2], 0), R.status(pop[3], 0), R.status(pop[4], 0)]
	if forms != ["Berserk", "Melancholy", "Catatonic", "Resting", "No Job"]:
		fails += 1; lines.append("cascade forms %s" % str(forms))
	var dm: Array = S.units_for_tab(pop, dead, 3, {})
	if dm.size() != 2 or R.status(dm[0], 3) != "Deceased" or R.status(dm[1], 3) != "Missing":
		fails += 1; lines.append("cascade dead/missing")
	# Empty supplies/category: exact interim string, no selector row.
	if not S.units_for_tab([], [], 1, {}).is_empty(): fails += 1; lines.append("empty category")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_geometry.gd")
	for tok in ["search_box", "sort_units", "triage_priority", "hover_card"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in [G.VRF_CATEGORY, G.VRF_COLUMN, G.VRF_MOOD, G.VRF_EMPTY, G.VRF_FOOTER]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_17_3_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
