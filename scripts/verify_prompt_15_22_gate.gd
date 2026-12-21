extends SceneTree
## Prompt 15.22 gate PARTIAL: look-panel symmetry forms
## census 4 surfaces x 5 direction forms = 9 rowed + 11
## impossible, full 70.39 tuple per row; look one-way
## with no back-reference/obligation/visibility, labels
## a reciprocal pair flipping for every heading,
## above/below/level asymmetric, mirror flips east/west
## only. VERIFY-44.21-15-22-symmetry.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_symmetry_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			var v = L.resolve(s, f)["verdict"]
			if v == "rowed":
				rowed += 1
			elif v == "impossible":
				impossible += 1
	lines.append("surfaces=%d forms=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), rowed, impossible])
	if rowed != 9 or impossible != 11:
		fails += 1; lines.append("census")
	if L.direction_label(1, -1, 1) != "above and northeast" \
			or L.direction_label(-1, 1, -1) != "below and southwest" \
			or L.direction_label(0, 0, 0) != "here" \
			or L.mirrored_label(1, -1, 0) != "northwest" \
			or L.mirrored_label(0, -1, 1) != "above and north":
		fails += 1; lines.append("labels")
	var ex = L.examine("viewer", "target", 1, 0, 0)
	if ex["back_reference"] != "none" \
			or ex["target_state_changed"]:
		fails += 1; lines.append("one-way")
	if L.vertical_form(1)["rendering"] != "underside" \
			or L.vertical_form(-1)["rendering"] != "top" \
			or L.vertical_form(0)["rendering"] != "side":
		fails += 1; lines.append("vertical asymmetry")
	var A = load("res://scripts/look_panel_absence_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.21 neighbour")
	var C = load("res://scripts/look_panel_causal_display.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.20 neighbour")
	var N = load("res://scripts/look_target_transitions.gd")
	if not N.validate().is_empty():
		fails += 1; lines.append("15.19 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-44.21-15-22-symmetry") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_22_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
