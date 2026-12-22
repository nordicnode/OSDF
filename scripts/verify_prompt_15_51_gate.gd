extends SceneTree
## Prompt 15.51 gate PARTIAL: look-panel
## ordering forms census 5 surfaces
## x 8 ordering forms x 4 transitions
## (order/insert/tie/reorder)
## = 160 rowed + 0 impossible, full 70.68
## tuple per row; ordered subjects only a
## rowed contents entry, unit row, item row,
## description line or traversal entry,
## ordering keys only a stack position,
## category name, entry name, traversal
## position or insertion sequence, kind
## total/partial/stable/unstable/none as
## rowed, element placed only under rowed
## comparison and tie-break rules, ordering
## only by rowed rule, tied never unordered,
## reordered never stable, tied contents
## never presented as unordered by arrival
## accident, newly arrived item or unit never
## inserted at either end contrary to rows,
## no-order never unordered,
## persistence exact.
## VERIFY-73-01-F21-15-51-ordering.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_ordering_table_forms.gd")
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
	if rowed != 160 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unordered", "ordered",
			"ascending", "descending",
			"tied", "reordered", "stable",
			"unstable", "no_order"]:
		if L.ordering({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["tied_presented_unordered",
			"inserted_either_end_contrary",
			"order_unrowed_key",
			"tie_without_rowed_rule",
			"descending_invented",
			"tied_presented_reordered",
			"reordered_presented_stable",
			"no_order_presented_unordered",
			"ordering_invented_none_rowed",
			"ordering_arrival_accident",
			"insertion_silent_unrowed",
			"reordering_trigger_invented"]:
		if L.ordering({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.ordering(
			{"unknown_ordering": true})[
			"unknown_assumed_unordered"] \
			or L.ordering({"no_order": true})[
			"pool"] != "no order" \
			or L.ordering({"tied": true})[
			"tied_unordered_same"] \
			or L.ordering({"reordered": true})[
			"reordered_stable_presented_same"] \
			or L.ordering({"unstable": true})[
			"unstable_no_order_same"] \
			or L.ordering({"ascending": true})[
			"ascending_descending_same"]:
		fails += 1; lines.append(
			"unknown/no-order/variant distinct")
	if L.ordering_event("ordering")[
			"verdict"] != "ordered" \
			or L.ordering_event("inserting")[
			"verdict"] != "inserted" \
			or L.ordering_event("ascending")[
			"verdict"] != "ascending" \
			or L.ordering_event("descending")[
			"verdict"] != "descending" \
			or L.ordering_event("tying")[
			"verdict"] != "tied" \
			or L.ordering_event("reordering")[
			"verdict"] != "reordered" \
			or L.ordering_event("stabilising")[
			"verdict"] != "stable" \
			or L.ordering_event("unordering")[
			"verdict"] != "unordered":
		fails += 1; lines.append("events")
	if L.ordering_boundary("tied",
			"save_load")["tied_unordered_by_boundary"] \
			or L.ordering_boundary("unknown",
			"transfer")["unknown_assumed_unordered_by_boundary"] \
			or L.ordering_boundary("reordered",
			"transform")["reordered_stable_by_boundary"] \
			or L.ordering_boundary("no_order",
			"transfer")["no_order_unordered_by_boundary"] \
			or L.ordering_boundary("ordered",
			"save_load")["order_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_partitioning_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.50 neighbour")
	var B = load(
		"res://scripts/look_panel_aggregation_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.49 neighbour")
	var C = load(
		"res://scripts/look_panel_allocation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.48 neighbour")
	var D = load(
		"res://scripts/tile_ordering_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier ordering owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-73-01-F21-15-51-ordering") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_51_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
