extends SceneTree
## Prompt 19 gate PARTIAL naming VRF-19-status-stocks-shell.
## Ref45 tabs/no A-J, ref49 flat stocks, counts from real items,
## expansion, forbid in-world, food/wealth/population, negative
## census happiness/weather/category-tree. Cleanup asserted.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/status_stocks_shell.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.TAB_LABELS != ["Animals", "Kitchen", "Stone", "Stocks", "Justice"]:
		fails += 1; print("tabs ", O.TAB_LABELS)
	var items := [
		{"id": 1, "kind": "bed", "name": "bed", "value": 50},
		{"id": 2, "kind": "drink", "name": "ale", "stack_count": 40, "value": 2},
		{"id": 3, "kind": "seed", "name": "seed", "stack_count": 25},
		{"id": 4, "kind": "meat", "name": "meat", "stack_count": 7},
		{"id": 5, "kind": "sword", "name": "sword", "value": 100},
		{"id": 6, "kind": "amulet", "name": "amulet", "value": 30},
	]
	var rows: Array = O.stocks_rows(items)
	var by := {}
	for r in rows: by[r["label"]] = r
	if int(by["Beds"]["count"]) != 1 or by["Beds"]["display"] != "1" \
			or int(by["Drinks"]["count"]) != 40 \
			or by["Drinks"]["display"] != "40?" \
			or by["Amulets"]["display"] != "1" \
			or by["Anvils"]["display"] != "None":
		fails += 1; print("rows ", by["Beds"], by["Drinks"], by["Anvils"])
	if O.count_display(10) != "10?" or O.count_display(50) != "50?" \
			or O.count_display(1000) != "1000?" \
			or O.count_display(1234, 4) != "1234":
		fails += 1; print("precision")
	var expanded: Array = O.expand_row(by["Weapons"], items)
	if expanded.size() != 1 or int(expanded[0]["id"]) != 5:
		fails += 1; print("expand ", expanded)
	# Forbid from stocks flags real instance; red count follows.
	var res: Dictionary = O.apply_flag(items, 5, "f")
	if not bool(res["ok"]) or not bool(items[4]["forbidden"]):
		fails += 1; print("forbid ", res, items[4])
	var rows2: Array = O.stocks_rows(items)
	for r in rows2:
		if r["label"] == "Weapons" and int(r["forbidden_count"]) != 1:
			fails += 1; print("forbidden count ", r)
	for key in ["d", "m", "h"]:
		O.apply_flag(items, 5, key)
	if not bool(items[4]["dump"]) or not bool(items[4]["melt"]) \
			or not bool(items[4]["hide"]):
		fails += 1; print("flags ", items[4])
	if bool(O.apply_flag(items, 5, "x")["ok"]):
		fails += 1; print("bad key accepted")
	var food: Dictionary = O.food_summary(items)
	if int(food["drink"]) != 40 or int(food["seeds"]) != 25 \
			or int(food["meat"]) != 7 or int(food["total"]) != 72:
		fails += 1; print("food ", food)
	var creatures := [
		{"species": "dwarf", "faction": "fortress", "profession": "Miner"},
		{"species": "dwarf", "faction": "fortress", "profession": "Broker"},
		{"species": "cat", "faction": "fortress"},
	]
	if O.population(creatures) != 2:
		fails += 1; print("population")
	var w: Dictionary = O.wealth(items, creatures)
	if not bool(w["known"]) or int(w["created"]) <= 0:
		fails += 1; print("wealth ", w)
	var w2: Dictionary = O.wealth(items, [creatures[0]])
	if bool(w2["known"]) or not ("broker" in str(w2["message"])):
		fails += 1; print("wealth gate ", w2)
	# Negative census in owner source.
	var src := FileAccess.get_file_as_string(
		"res://scripts/status_stocks_shell.gd").to_lower()
	for tok in ["happiness_breakdown", "weather_almanac", "category_tree"]:
		if tok in src:
			fails += 1; print("negative census ", tok)
	# Register once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VRF-19-status-stocks-shell") != 1:
		fails += 1; print("register count ",
			reg.count("VRF-19-status-stocks-shell"))
	print("PROMPT19_GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
