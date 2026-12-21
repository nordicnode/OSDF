extends SceneTree
## Prompt 15.8 gate PARTIAL: default engraving history omniscient
## classic, config-off withheld no leak, slab reader rows interim.
## VERIFY-29.13-image-literacy open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_image_reading.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d failures=%d" % [L.CLASSES.size(), L.FAILURE_FORMS.size()])
	var d: Dictionary = L.render("engraving", "Unknown Figure", "hist", {}, false, false, false)
	lines.append("default=%s subject=%s" % [d["form"], d["subject"]])
	if d["form"] != "identified": fails += 1; lines.append("default gated")
	var off: Dictionary = L.render("engraving", "Unknown Figure", "hist", {"show_all_history": false, "engravings_obscured": true}, true, true, false)
	lines.append("config_off=%s subject=%s" % [off["form"], off["subject"]])
	if off["subject"].contains("Unknown"): fails += 1; lines.append("off leak")
	var P = load("res://scripts/look_precision.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("15.6 neighbour")
	var I = load("res://scripts/look_identity.gd")
	if not I.validate().is_empty(): fails += 1; lines.append("15.7 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-29.13-image-literacy") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_8_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
