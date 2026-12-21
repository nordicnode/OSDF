extends SceneTree
## Prompt 15.28 gate PARTIAL: look-panel selection
## forms census 4 surfaces x 6 selection forms x 3
## boundaries = 54 rowed + 18 impossible, full 70.45
## tuple per row; pool snapshot/live timing, hard/
## soft eligibility filters in order, total-order
## ranking, identity tie-break with no random draw,
## exclusion kinds with release, empty-pool outcome,
## sticky highlight versus one re-selection on
## invalidation, persistence exact.
## VERIFY-50.21-15-28-selection.
func _cand(id: String, category: String,
		name: String, extra: Dictionary = {}) \
		-> Dictionary:
	var c := {"id": id, "category": category,
		"name": name}
	for k in extra:
		c[k] = extra[k]
	return c
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_selection_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 54 or impossible != 18:
		fails += 1; lines.append("census")
	var empty = L.build_pool([])
	if empty["verdict"] != "empty_pool" \
			or empty["highlight"] != "" \
			or empty["invented_entry"]:
		fails += 1; lines.append("empty pool")
	var clear = L.build_pool([
		_cand("i1", "item", "mug"),
		_cand("u1", "unit", "dwarf"),
		_cand("f1", "feature", "door")])
	if clear["verdict"] != "clear_winner" \
			or clear["entries"][0]["id"] != "u1" \
			or clear["random_draw"]:
		fails += 1; lines.append("ranking")
	var tie = L.build_pool([_cand("i2", "item", "mug"),
		_cand("i1", "item", "mug")])
	if tie["verdict"] != "tied" \
			or tie["entries"][0]["id"] != "i1":
		fails += 1; lines.append("tie identity order")
	var top = L.build_pool([
		_cand("u1", "unit", "dwarf", {"hidden": true}),
		_cand("i1", "item", "mug")])
	if top["highlight"] != "i1" \
			or L.inspect_eligibility(_cand("u1",
				"unit", "dwarf",
				{"hidden": true}))["inspectable"]:
		fails += 1; lines.append("ineligible top")
	var grouped = L.build_pool([
		_cand("s2", "item", "bolt",
			{"stack_id": "bolts"}),
		_cand("s1", "item", "bolt",
			{"stack_id": "bolts"}),
		_cand("c1", "item", "gem",
			{"contained_by": "bin1"}),
		_cand("i1", "item", "mug")])
	if grouped["entry_count"] != 2 \
			or grouped["entries"][1]["id"] \
				!= "stack:bolts" \
			or grouped["entries"][1]["member_ids"] \
				!= ["s1", "s2"]:
		fails += 1; lines.append("grouped/excluded")
	if not L.exclusion_release("claimed", "split")[
			"released"] \
			or L.exclusion_release("permanent",
				"expand")["released"]:
		fails += 1; lines.append("exclusion release")
	if L.refresh_highlight(clear, "f1")["verdict"] \
			!= "sticky":
		fails += 1; lines.append("sticky")
	var moved = L.build_pool([_cand("i1", "item",
		"mug"), _cand("f1", "feature", "door")])
	var inval = L.refresh_highlight(moved, "u1")
	if inval["verdict"] != "invalidated_reselected" \
			or inval["reselections"] != 1 \
			or inval["persisted_onto_different_entry"]:
		fails += 1; lines.append("invalidation")
	if L.selection_boundary("tied", "transfer")[
			"tie_redrawn"] \
			or L.selection_boundary("sticky",
				"save_load")[
				"hidden_made_inspectable"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_equivalence_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.27 neighbour")
	var B = load("res://scripts/look_panel_provenance_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.26 neighbour")
	var C = load("res://scripts/look_panel_failure_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.25 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-50.21-15-28-selection") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_28_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
