extends SceneTree
## Prompt 15.53 gate PARTIAL: look-panel
## classification forms census 6 surfaces
## x 8 classification forms x 4 transitions
## (classify/assign/reclassify/overlap)
## = 192 rowed + 0 impossible, full 70.70
## tuple per row; classified subjects only a
## rowed looked-at tile, occupant, item entry,
## creature entry or building entry, class
## sources only tile contents, occupant state,
## item definition, building state or cursor
## selection, kind
## single/multiple/overlapping/excluded/none
## as rowed, class assigned only under rowed
## assignment and reclassification rules,
## classification only by rowed rule,
## overlapping never unclassified, reclassified
## never single, invented single for a multiple
## subject with a silently sharing overlapping
## subject never displayed, reclassified never
## reverts to its former class on reload,
## no-class never unclassified,
## persistence exact. Earlier classification
## owners tile and scheduler re-validated
## preserved; distinct file/class, no collision.
## VERIFY-75-01-F21-15-53-classification.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_classification_table_forms.gd")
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
	for v in ["unclassified", "classified",
			"single", "multiple",
			"overlapping", "reclassified",
			"excluded", "ambiguous", "no_class"]:
		if L.classification({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["invented_single_multiple_overlapping_shares",
			"reclassified_reverts_former_reload",
			"class_unrowed_source",
			"reclassified_without_trigger",
			"excluded_invented",
			"overlapping_presented_unclassified",
			"reclassified_presented_single",
			"no_class_presented_unclassified",
			"classification_invented_none_rowed",
			"classification_display_accident",
			"multiple_presented_single",
			"overlap_silent_unrowed"]:
		if L.classification({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.classification(
			{"unknown_classification": true})[
			"unknown_assumed_unclassified"] \
			or L.classification({"no_class": true})[
			"pool"] != "no class" \
			or L.classification({"overlapping": true})[
			"overlapping_unclassified_same"] \
			or L.classification({"reclassified": true})[
			"reclassified_single_presented_same"] \
			or L.classification({"ambiguous": true})[
			"ambiguous_no_class_same"] \
			or L.classification({"multiple": true})[
			"multiple_overlapping_same"]:
		fails += 1; lines.append(
			"unknown/no-class/variant distinct")
	if L.classification_event("classifying")[
			"verdict"] != "classified" \
			or L.classification_event("assigning")[
			"verdict"] != "assigned" \
			or L.classification_event("single")[
			"verdict"] != "single" \
			or L.classification_event("multiple")[
			"verdict"] != "multiple" \
			or L.classification_event("reclassifying")[
			"verdict"] != "reclassified" \
			or L.classification_event("overlapping")[
			"verdict"] != "overlapping" \
			or L.classification_event("displaying")[
			"verdict"] != "displayed" \
			or L.classification_event("unclassifying")[
			"verdict"] != "unclassified":
		fails += 1; lines.append("events")
	if L.classification_boundary("overlapping",
			"save_load")["overlapping_unclassified_by_boundary"] \
			or L.classification_boundary("unknown",
			"transfer")["unknown_assumed_unclassified_by_boundary"] \
			or L.classification_boundary("reclassified",
			"transform")["reclassified_single_by_boundary"] \
			or L.classification_boundary("no_class",
			"transfer")["no_class_unclassified_by_boundary"] \
			or L.classification_boundary("classified",
			"save_load")["class_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_naming_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.52 neighbour")
	var B = load(
		"res://scripts/look_panel_ordering_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.51 neighbour")
	var C = load(
		"res://scripts/look_panel_partitioning_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.50 neighbour")
	var D = load(
		"res://scripts/tile_classification_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier tile classification owner preserved")
	var E = load(
		"res://scripts/scheduler_classification_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler classification owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-75-01-F21-15-53-classification") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_53_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
