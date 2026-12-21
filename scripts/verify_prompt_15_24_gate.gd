extends SceneTree
## Prompt 15.24 gate PARTIAL: look-panel aggregation
## forms census 4 surfaces x 8 aggregation forms = 18
## rowed + 14 impossible, full 70.41 tuple per row;
## stack and item counts both printed, shared member
## counted once under lowest heading, hidden excluded,
## subtotals plus ungrouped remainder sum to total.
## VERIFY-46.21-15-24-aggregation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_aggregation_forms.gd")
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
	if rowed != 18 or impossible != 14:
		fails += 1; lines.append("census")
	var ss = L.stack_summary([[10, 2], [30, 1], [7, 3]])
	if ss["stack_count"] != 3 or ss["item_count"] != 47 \
			or ss["weighted_quantity"] != 71 \
			or not ss["both_printed"]:
		fails += 1; lines.append("stack/item counts")
	if L.membership([4]) != "in_one_whole" \
			or L.membership([4, 9]) != "shared_across_wholes" \
			or L.membership([]) != "in_no_whole" \
			or L.owning_heading([9, 4]) != 4:
		fails += 1; lines.append("membership/ownership")
	var gs = L.group_subtotals([
		{"qty": 10, "groups": [4]},
		{"qty": 30, "groups": [9, 4]},
		{"qty": 7, "groups": []},
		{"qty": 5, "groups": [9], "hidden": true},
		{"qty": 3, "groups": [9]},
	])
	if gs["total"] != 50 \
			or int(gs["subtotals"].get(4, 0)) != 40 \
			or int(gs["subtotals"].get(9, 0)) != 3 \
			or gs["ungrouped_remainder"] != 7 \
			or not gs["sums_to_total"] \
			or gs["hidden_excluded"] != 5:
		fails += 1; lines.append("group subtotals")
	var merged = L.apply_event(
		{"stack_count": 3, "item_count": 47}, "merge", 0)
	if merged["stack_count"] != 2 \
			or merged["item_count"] != 47:
		fails += 1; lines.append("merge event")
	if L.decompose_recompose(30)["recomposed"] != 30:
		fails += 1; lines.append("decompose/recompose")
	var A = load("res://scripts/look_panel_boundary_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.23 neighbour")
	var B = load("res://scripts/look_panel_symmetry_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.22 neighbour")
	var C = load("res://scripts/look_panel_absence_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.21 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-46.21-15-24-aggregation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_24_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
