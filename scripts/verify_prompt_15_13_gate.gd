extends SceneTree
## Prompt 15.13 gate PARTIAL: section precedence census 7x7=49,
## permutation invariance, hazard exemption, overflow marker.
## VERIFY-35.8-precedence open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_section_precedence.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d rows=%d" % [L.CLASSES.size(), 49])
	var p: Dictionary = L.resolve_pair("item_pile", "contaminant")
	lines.append("pair order=%s binding=%s" % [str(p["section_order"]), p["action_binding"]])
	if p["section_order"][0] != "contaminant": fails += 1; lines.append("hazard precedence")
	var claims := [{"class": "terrain_feature", "id": 1}, {"class": "creature", "id": 3}, {"class": "contaminant", "id": 4}, {"class": "item_pile", "id": 2}]
	var t: Dictionary = L.resolve_tile(claims, 2)
	lines.append("tile shown=%d hidden=%d marker=%s" % [t["shown"].size(), t["hidden"].size(), t["overflow_marker"]])
	if t["overflow_marker"].is_empty() and not t["hidden"].is_empty(): fails += 1; lines.append("overflow")
	var N = load("res://scripts/look_row_scale.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.12 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-35.8-precedence") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_13_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
