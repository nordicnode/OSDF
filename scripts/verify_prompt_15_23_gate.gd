extends SceneTree
## Prompt 15.23 gate PARTIAL: look-panel boundary forms
## census 4 surfaces x 5 boundary forms = 9 rowed + 11
## impossible, full 70.40 tuple per row; radius edge
## tile included, list exactly at cap complete with
## omitted quantity named past it, detail cliffs with
## hysteresis dead band, boundary tile single owner.
## VERIFY-45.21-15-23-boundary.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_boundary_forms.gd")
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
	if not L.inspectable(9) or not L.inspectable(10) \
			or L.inspectable(11):
		fails += 1; lines.append("radius edge")
	var c20 = L.contents_list(20)
	var c21 = L.contents_list(21)
	if not c20["complete"] or c20["marker"] != "" \
			or c21["complete"] or c21["omitted"] != 1 \
			or c21["marker"] != "+1 more":
		fails += 1; lines.append("list cap/truncation")
	if L.detail_level(2) != "full" \
			or L.detail_level(3) != "summary" \
			or L.detail_level(5) != "summary" \
			or L.detail_level(6) != "name_only" \
			or L.detail_level(3, "farther") != "full" \
			or L.detail_level(6, "farther") != "summary":
		fails += 1; lines.append("detail cliff/hysteresis")
	if L.boundary_owner([7, 3])["owner"] != 3 \
			or L.boundary_owner([3, 7])["owner"] != 3 \
			or not L.boundary_owner([7, 3])["counted_once"]:
		fails += 1; lines.append("boundary ownership")
	var A = load("res://scripts/look_panel_symmetry_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.22 neighbour")
	var B = load("res://scripts/look_panel_absence_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.21 neighbour")
	var C = load("res://scripts/look_panel_causal_display.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.20 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-45.21-15-23-boundary") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_23_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
