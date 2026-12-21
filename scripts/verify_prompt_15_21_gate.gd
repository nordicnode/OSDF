extends SceneTree
## Prompt 15.21 gate PARTIAL: look-panel absence forms
## census 5 target forms x 4 line forms = 5 rowed + 15
## impossible, full 70.38 tuple per row; known-empty
## explicit-none, unrevealed omitted, vanished blank,
## missing explicit no-target, present-but-empty
## container zero count; actions refuse naming the
## absence, only empty-container browse proceeds.
## VERIFY-43.21-15-21-absence.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_absence_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for t in L.TARGETS:
		for l in L.LINES:
			var v = L.resolve(t, l)["verdict"]
			if v == "rowed":
				rowed += 1
			elif v == "impossible":
				impossible += 1
	lines.append("targets=%d lines=%d rowed=%d impossible=%d" % [L.TARGETS.size(), L.LINES.size(), rowed, impossible])
	if rowed != 5 or impossible != 15:
		fails += 1; lines.append("census")
	if L.panel("known_empty")["text"] != "Nothing here." \
			or L.panel("unrevealed_unknown")["line_present"] \
			or not L.panel("vanished")["line_present"] \
			or L.panel("missing")["text"] != "No target." \
			or L.panel("present_but_empty_container")["text"] \
			!= "Contents: 0":
		fails += 1; lines.append("absence panels")
	if L.act("vanished", "take")["verdict"] != "refused" \
			or L.act("present_but_empty_container",
				"browse")["verdict"] != "proceeds":
		fails += 1; lines.append("refusals")
	var C = load("res://scripts/look_panel_causal_display.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.20 neighbour")
	var N = load("res://scripts/look_target_transitions.gd")
	if not N.validate().is_empty():
		fails += 1; lines.append("15.19 neighbour")
	var K = load("res://scripts/look_knowledge_ceiling.gd")
	if not K.validate().is_empty():
		fails += 1; lines.append("15.18 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-43.21-15-21-absence") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_21_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
