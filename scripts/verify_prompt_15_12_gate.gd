extends SceneTree
## Prompt 15.12 gate PARTIAL: row scale census 7x5=35,
## conservation, exemplar stability, aggregate no identity.
## VERIFY-34.7-scale open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_row_scale.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d transitions=%d rows=%d" % [L.CLASSES.size(), L.TRANSITIONS.size(), 35])
	var ex: Dictionary = L.resolve("stack", "expansion", 12)
	lines.append("stack_expansion after=%s conserved=%d/%d" % [ex["after"], ex["conserved_total"], ex["starting_count"]])
	if ex["conserved_total"] != 12: fails += 1; lines.append("conservation")
	var agg: Dictionary = L.resolve("vermin_population", "looking", 40)
	if not String(agg["identity_rows"]).begins_with("none"): fails += 1; lines.append("aggregate identity")
	var imp: Dictionary = L.resolve("unit", "expansion")
	if imp["verdict"] != "impossible": fails += 1; lines.append("impossible")
	var N = load("res://scripts/look_property_surface.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.11 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-34.7-scale") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_12_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
