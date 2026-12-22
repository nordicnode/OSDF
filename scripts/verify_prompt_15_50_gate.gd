extends SceneTree
## Prompt 15.50 gate PARTIAL: look-panel
## partitioning forms census 5 surfaces
## x 9 partitioning forms x 5 transitions
## (partition/assign/remainder/merge/split)
## = 225 rowed + 0 impossible, full 70.67
## tuple per row; partitioned subjects only a
## rowed look entry, tile-contents list,
## description page, target list or panel
## segment, partition sets only units, items,
## buildings, tiles or look entries, kind
## disjoint/overlapping/nested/flat/none as
## rowed, element counted toward a segment
## only under rowed boundary and assignment
## rules, partitioning only by rowed rule,
## remainder never unpartitioned, merged never
## split, item never in both unit and building
## segments where disjoint was rowed, contents
## past last full description page never
## discarded as remainder contrary to rows,
## no-partition never unpartitioned,
## persistence exact.
## VERIFY-72-01-F21-15-50-partitioning.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_partitioning_table_forms.gd")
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
	if rowed != 225 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unpartitioned", "partitioned",
			"disjoint", "overlapping",
			"nested", "remainder",
			"merged", "split",
			"no_partition"]:
		if L.partitioning({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["item_in_both_segments_disjoint",
			"remainder_contents_discarded",
			"partition_unrowed_boundary",
			"segment_without_rowed_partition_set",
			"overlapping_invented",
			"remainder_presented_unpartitioned",
			"merged_presented_split",
			"no_partition_presented_unpartitioned",
			"partitioning_invented_none_rowed",
			"assignment_arrival_accident",
			"merge_silent_unrowed",
			"split_trigger_invented"]:
		if L.partitioning({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.partitioning(
			{"unknown_partitioning": true})[
			"unknown_assumed_unpartitioned"] \
			or L.partitioning({"no_partition": true})[
			"pool"] != "no partition" \
			or L.partitioning({"remainder": true})[
			"remainder_unpartitioned_same"] \
			or L.partitioning({"merged": true})[
			"merged_split_presented_same"] \
			or L.partitioning({"split": true})[
			"split_no_partition_same"] \
			or L.partitioning({"disjoint": true})[
			"disjoint_overlapping_same"]:
		fails += 1; lines.append(
			"unknown/no-partition/variant distinct")
	if L.partitioning_event("partitioning")[
			"verdict"] != "partitioned" \
			or L.partitioning_event("assigning")[
			"verdict"] != "assigned" \
			or L.partitioning_event("overlapping")[
			"verdict"] != "overlapping" \
			or L.partitioning_event("nesting")[
			"verdict"] != "nested" \
			or L.partitioning_event("remainder_leaving")[
			"verdict"] != "remainder" \
			or L.partitioning_event("merging")[
			"verdict"] != "merged" \
			or L.partitioning_event("splitting")[
			"verdict"] != "split" \
			or L.partitioning_event("unpartitioning")[
			"verdict"] != "unpartitioned":
		fails += 1; lines.append("events")
	if L.partitioning_boundary("remainder",
			"save_load")["remainder_unpartitioned_by_boundary"] \
			or L.partitioning_boundary("unknown",
			"transfer")["unknown_assumed_unpartitioned_by_boundary"] \
			or L.partitioning_boundary("merged",
			"transform")["merged_split_by_boundary"] \
			or L.partitioning_boundary("no_partition",
			"transfer")["no_partition_unpartitioned_by_boundary"] \
			or L.partitioning_boundary("partitioned",
			"save_load")["partition_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_aggregation_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.49 neighbour")
	var B = load(
		"res://scripts/look_panel_allocation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.48 neighbour")
	var C = load(
		"res://scripts/look_panel_contention_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.47 neighbour")
	var D = load(
		"res://scripts/tile_partitioning_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier partitioning owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-72-01-F21-15-50-partitioning") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_50_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
