extends SceneTree
## Prompt 15.9 gate PARTIAL: material precision rows interim,
## alloy proportions hidden, closed container hides contained
## facts. VERIFY-30.6-material-disclosure open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_material_precision.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d rows=%d" % [L.CLASSES.size(), L.ROWS.size()])
	var a: Dictionary = L.render("alloy_identity", "bronze", "metal", true, false)
	lines.append("alloy=%s/%s" % [a["precision"], a["shown"]])
	if a["shown"] != "bronze": fails += 1; lines.append("alloy")
	var p: Dictionary = L.render("alloy_proportions", "75/25", "metal", true, false)
	if p["shown"] != "": fails += 1; lines.append("proportion leak")
	var c: Dictionary = L.render("contaminant_identity", "goblin blood", "blood", false, false)
	lines.append("contaminant_unidentified=%s/%s" % [c["precision"], c["shown"]])
	if c["shown"] != "blood": fails += 1; lines.append("contaminant")
	var closed: Dictionary = L.render("meal_ingredients", "secret list", "plant+meat", true, true)
	if closed["shown"] != "": fails += 1; lines.append("closed leak")
	var P = load("res://scripts/look_precision.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("15.6 neighbour")
	var I = load("res://scripts/look_image_reading.gd")
	if not I.validate().is_empty(): fails += 1; lines.append("15.8 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-30.6-material-disclosure") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_9_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
