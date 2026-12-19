extends SceneTree
## Prompt 19.5 gate PARTIAL: VRF-19.5-status-anatomy,
## VRF-19.5-date-grammar-1 open; D19.5-1 deferred.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/status_anatomy_stocks.gd")
	var chief := {"id": 1, "species": "dwarf", "faction": "fortress", "noble_title": "Chief Medical Dwarf"}
	if O.tab_labels([]) != ["Animals", "Kitchen", "Stone", "Stocks", "Justice"]:
		fails += 1; print("tabs no chief ", O.tab_labels([]))
	if O.tab_labels([chief]) != ["Animals", "Kitchen", "Stone", "Stocks", "Health", "Justice"]:
		fails += 1; print("tabs chief ", O.tab_labels([chief]))
	if O.next_tab([], 0, -1) != 5 or O.next_tab([], 5, 1) != 0:
		fails += 1; print("wrap")
	var items: Array = [
		{"id": 1, "kind": "bed", "name": "granite bed", "x": 3, "y": 4, "z": 5},
		{"id": 2, "kind": "bed", "name": "oak bed", "forbidden": true},
		{"id": 3, "kind": "barrel", "name": "barrel", "stack_count": 150}]
	var beds: Dictionary = {}
	for r in O.grouped_rows(items, 0):
		if str(r["label"]) == "Beds": beds = r
	if int(beds.get("count", -1)) != 2 or int(beds.get("forbidden_count", -1)) != 1:
		fails += 1; print("beds ", beds)
	if O.toggle_mode("grouped") != "single" or O.toggle_mode("single") != "grouped":
		fails += 1; print("mode")
	if O.zoom_view_allowed("grouped") or not O.zoom_view_allowed("single"):
		fails += 1; print("zoom gate")
	var singles: Array = O.single_rows(items, "Beds")
	if singles.size() != 2 or str(singles[0]["label"]) != "granite bed":
		fails += 1; print("singles ", singles)
	# Group forbid sets every item; toggling again clears every item.
	var res: Dictionary = O.apply_flag(items, [1, 2], "f")
	if not bool(res["ok"]) or not bool(items[0]["forbidden"]) or not bool(items[1]["forbidden"]):
		fails += 1; print("group forbid ", res)
	res = O.apply_flag(items, [1, 2], "f")
	if bool(items[0]["forbidden"]) or bool(items[1]["forbidden"]):
		fails += 1; print("group unforbid")
	# Single melt only touches one.
	O.apply_flag(items, [1], "m")
	if not bool(items[0].get("melt", false)) or bool(items[1].get("melt", false)):
		fails += 1; print("single melt")
	if bool(O.apply_flag(items, [1], "x")["ok"]):
		fails += 1; print("bad key")
	# Precision: imprecise ? olive, exact white, forbidden red, None grey.
	var imp: String = O.grouped_rows(items, 0)[9]["display"]
	if O.count_kind("100?") != "olive" or O.count_kind("7") != "white" \
			or O.count_kind("10?", true) != "red" or O.count_kind("None") != "grey":
		fails += 1; print("count kinds ", imp)
	var exact: Array = O.grouped_rows(items, 4)
	for r in exact:
		if str(r["display"]).ends_with("?"):
			fails += 1; print("exact ? ", r)
	# Wealth without broker absent, never exact zeroes.
	var w: Dictionary = O.wealth_state(items, [])
	if bool(w.get("known", true)):
		fails += 1; print("wealth leak ", w)
	var broker := {"id": 9, "species": "dwarf", "faction": "fortress", "profession": "Broker"}
	if not bool(O.wealth_state(items, [broker]).get("known", false)):
		fails += 1; print("wealth broker")
	# Register once.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("VRF-19.5-status-anatomy") != 1:
		fails += 1; print("register")
	print("verify_prompt_19_5_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
