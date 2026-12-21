extends SceneTree
## Prompt 15.18 gate PARTIAL: look knowledge ceiling census
## 10 evidenced field classes x 3 contexts rowed exact/ungated,
## 4 impossible/no-evidence fields x 3 contexts, hidden occupant
## leaks neither order nor wording, no count presented.
## VERIFY-40.25-15-18-knowledge.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_knowledge_ceiling.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for f in L.FIELD_CLASSES:
		for c in L.CONTEXTS:
			if L.resolve(f, c)["verdict"] == "rowed": rowed += 1
	for f in L.IMPOSSIBLE_FIELDS:
		for c in L.CONTEXTS:
			if L.resolve(f, c)["verdict"] == "impossible_no_evidence": impossible += 1
	lines.append("fields=%d impossible_fields=%d contexts=%d rowed=%d impossible=%d" % [L.FIELD_CLASSES.size(), L.IMPOSSIBLE_FIELDS.size(), L.CONTEXTS.size(), rowed, impossible])
	if rowed != 30 or impossible != 12: fails += 1; lines.append("census")
	var visible := [{"id": 20, "field": "material"}]
	var hidden := [{"id": 5, "field": "creature_state"}]
	if str(L.present(visible, [])) != str(L.present(visible, hidden)):
		fails += 1; lines.append("hidden leak")
	if L.present(visible, hidden).has("occupant_count"):
		fails += 1; lines.append("count presented")
	if L.refusal_for("absent") != L.refusal_for("undiscovered"):
		fails += 1; lines.append("refusal wording")
	var N = load("res://scripts/look_panel_freshness.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.17 neighbour")
	var M = load("res://scripts/mouse_knowledge_ceiling.gd")
	if M.census().size() != 24: fails += 1; lines.append("9.9 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-40.25-15-18-knowledge") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_18_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
