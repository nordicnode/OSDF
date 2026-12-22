extends SceneTree
## Prompt 15.49 gate PARTIAL: look-panel
## aggregation forms census 4 surfaces
## x 10 aggregation forms x 5 transitions
## (aggregate/group/weight/round/disaggregate)
## = 200 rowed + 0 impossible, full 70.66
## tuple per row; aggregated subjects only a
## rowed contents count, stack total,
## concatenated contents line, maximum/minimum
## readout or grouped item heading, member
## sets only items, creatures, buildings,
## components, fluid units or tile contents,
## kind sum/count/average/maximum/minimum/
## concatenation/none as rowed, member counted
## only under rowed grouping key, inclusion
## rule and weighting, aggregation only by
## rowed rule, empty-group never unaggregated,
## overflowed never rounded, stack heading
## never mixes quantities and counts, empty
## tile never zero as unaggregated contrary
## to rows, no-aggregation never unaggregated,
## persistence exact.
## VERIFY-71-01-F21-15-49-aggregation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_aggregation_table_forms.gd")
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
	if rowed != 200 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unaggregated", "aggregated",
			"grouped", "weighted",
			"empty_group", "overflowed",
			"rounded", "disaggregated",
			"no_aggregation"]:
		if L.aggregation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["stack_heading_mixes_quantities_counts",
			"empty_tile_zero_unaggregated",
			"aggregate_unrowed_rule",
			"total_without_rowed_member_set",
			"weighting_invented",
			"empty_group_presented_unaggregated",
			"overflowed_presented_rounded",
			"no_aggregation_presented_unaggregated",
			"aggregation_invented_none_rowed",
			"weighting_assumed_neighbour",
			"overflow_saturates_unrowed",
			"rounding_invented_no_precision"]:
		if L.aggregation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.aggregation(
			{"unknown_aggregation": true})[
			"unknown_assumed_unaggregated"] \
			or L.aggregation({"no_aggregation": true})[
			"pool"] != "no aggregation" \
			or L.aggregation({"empty_group": true})[
			"empty_group_unaggregated_same"] \
			or L.aggregation({"overflowed": true})[
			"overflowed_rounded_presented_same"] \
			or L.aggregation({"disaggregated": true})[
			"disaggregated_no_aggregation_same"] \
			or L.aggregation({"weighted": true})[
			"weighted_empty_group_same"]:
		fails += 1; lines.append(
			"unknown/no-aggregation/variant distinct")
	if L.aggregation_event("aggregating")[
			"verdict"] != "aggregated" \
			or L.aggregation_event("grouping")[
			"verdict"] != "grouped" \
			or L.aggregation_event("weighting")[
			"verdict"] != "weighted" \
			or L.aggregation_event("rounding")[
			"verdict"] != "rounded" \
			or L.aggregation_event("emptying")[
			"verdict"] != "empty_group" \
			or L.aggregation_event("overflowing")[
			"verdict"] != "overflowed" \
			or L.aggregation_event("disaggregating")[
			"verdict"] != "disaggregated" \
			or L.aggregation_event("unaggregating")[
			"verdict"] != "unaggregated":
		fails += 1; lines.append("events")
	if L.aggregation_boundary("empty_group",
			"save_load")["empty_group_unaggregated_by_boundary"] \
			or L.aggregation_boundary("unknown",
			"transfer")["unknown_assumed_unaggregated_by_boundary"] \
			or L.aggregation_boundary("overflowed",
			"transform")["overflowed_rounded_by_boundary"] \
			or L.aggregation_boundary("no_aggregation",
			"transfer")["no_aggregation_unaggregated_by_boundary"] \
			or L.aggregation_boundary("aggregated",
			"save_load")["aggregate_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_allocation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.48 neighbour")
	var B = load(
		"res://scripts/look_panel_contention_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.47 neighbour")
	var C = load(
		"res://scripts/look_panel_synchronisation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.46 neighbour")
	var D = load(
		"res://scripts/look_panel_aggregation_forms.gd")
	if not D.validate().is_empty():
		fails += 1; lines.append("15.24 owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-71-01-F21-15-49-aggregation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_49_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
