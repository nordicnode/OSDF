extends SceneTree
## Prompt 15.52 gate PARTIAL: look-panel
## naming forms census 6 surfaces
## x 8 naming forms x 4 transitions
## (label/assign/rename/collide)
## = 192 rowed + 0 impossible, full 70.69
## tuple per row; labelled subjects only a
## rowed look entry, creature entry, item
## entry, building entry or selection
## heading, label sources only a fixed
## interface string, a player-entered name,
## a generated descriptor, a numeric
## identifier or no source, kind
## proper/generic/descriptive/numeric/none
## as rowed, label attached only under
## rowed assignment and renaming rules,
## naming only by rowed rule, colliding
## never unlabelled, renamed never proper,
## shared label on differing subjects never
## named by shared label alone, renamed
## proper never reverts generic on reload,
## no-label never unlabelled,
## persistence exact.
## VERIFY-74-01-F21-15-52-naming.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_naming_table_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for t in L.TRANSITIONS:
				var v = L.resolve(s, f, t)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d transitions=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.TRANSITIONS.size(), rowed, impossible])
	if rowed != 192 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unlabelled", "labelled",
			"proper", "generic",
			"descriptive", "numeric",
			"renamed", "colliding", "no_label"]:
		if L.naming({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["shared_label_subjects_differ",
			"renamed_reverts_generic_reload",
			"label_unrowed_source",
			"renamed_without_trigger",
			"descriptive_invented",
			"colliding_presented_unlabelled",
			"renamed_presented_proper",
			"no_label_presented_unlabelled",
			"naming_invented_none_rowed",
			"naming_display_accident",
			"generic_presented_proper",
			"collision_silent_unrowed"]:
		if L.naming({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.naming(
			{"unknown_naming": true})[
			"unknown_assumed_unlabelled"] \
			or L.naming({"no_label": true})[
			"pool"] != "no label" \
			or L.naming({"colliding": true})[
			"colliding_unlabelled_same"] \
			or L.naming({"renamed": true})[
			"renamed_proper_presented_same"] \
			or L.naming({"colliding": true})[
			"colliding_no_label_same"] \
			or L.naming({"generic": true})[
			"generic_descriptive_same"]:
		fails += 1; lines.append(
			"unknown/no-label/variant distinct")
	if L.naming_event("labelling")[
			"verdict"] != "labelled" \
			or L.naming_event("assigning")[
			"verdict"] != "assigned" \
			or L.naming_event("proper")[
			"verdict"] != "proper" \
			or L.naming_event("generic")[
			"verdict"] != "generic" \
			or L.naming_event("renaming")[
			"verdict"] != "renamed" \
			or L.naming_event("colliding")[
			"verdict"] != "colliding" \
			or L.naming_event("displaying")[
			"verdict"] != "displayed" \
			or L.naming_event("unlabelling")[
			"verdict"] != "unlabelled":
		fails += 1; lines.append("events")
	if L.naming_boundary("colliding",
			"save_load")["colliding_unlabelled_by_boundary"] \
			or L.naming_boundary("unknown",
			"transfer")["unknown_assumed_unlabelled_by_boundary"] \
			or L.naming_boundary("renamed",
			"transform")["renamed_proper_by_boundary"] \
			or L.naming_boundary("no_label",
			"transfer")["no_label_unlabelled_by_boundary"] \
			or L.naming_boundary("labelled",
			"save_load")["label_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_ordering_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.51 neighbour")
	var B = load(
		"res://scripts/look_panel_partitioning_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.50 neighbour")
	var C = load(
		"res://scripts/look_panel_aggregation_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.49 neighbour")
	var D = load(
		"res://scripts/tile_naming_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier naming owner preserved")
	var E = load(
		"res://scripts/look_naming.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("earlier look naming owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-74-01-F21-15-52-naming") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_52_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
