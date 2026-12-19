extends SceneTree
## Prompt 19.8 gate PARTIAL: ref45 rows exact, z-J struck,
## inclusion/total-seeds and 19.7 bookkeeper rows open.
const Owner = preload("res://scripts/status_food_stores.gd")
const Shell = preload("res://scripts/status_stocks_shell.gd")
const Main19 = preload("res://scripts/status_main_screen.gd")
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty(): fails += 1
	if Owner.ROWS.size() != 7: fails += 1
	var labels := []
	for r in Owner.ROWS: labels.append(str(r[0]))
	if labels != ["Food Stores:", "Meat", "Fish", "Plant", "Seeds", "Drink", "Other"]:
		fails += 1; print("labels ", labels)
	if Main19.letter_jump("J") != "": fails += 1
	var items := [
		{"id": 1, "kind": "meat", "stack_count": 19},
		{"id": 2, "kind": "fish", "stack_count": 9},
		{"id": 3, "kind": "plant", "stack_count": 100},
		{"id": 4, "kind": "seed", "stack_count": 300},
		{"id": 5, "kind": "drink", "stack_count": 800},
		{"id": 6, "kind": "meal", "stack_count": 40},
		{"id": 7, "kind": "cheese", "stack_count": 2},
		{"id": 8, "kind": "meat", "stack_count": 50, "forbidden": true},
		{"id": 9, "kind": "drink", "stack_count": 50, "rotten": true},
		{"id": 10, "kind": "bar", "stack_count": 99},
	]
	var s := Owner.summary(items, 1)
	if int(s["total"]) != 1270 or int(s["seeds"]) != 300 or int(s["other"]) != 42:
		fails += 1; print("summary ", s)
	if str(s["display"]["meat"]) != "20?" or str(s["display"]["fish"]) != "9":
		fails += 1; print("precision ", s["display"])
	var exact := Owner.summary(items, 5)
	if str(exact["display"]["drink"]) != "800" or str(exact["display"]["total"]) != "1270":
		fails += 1; print("exact ", exact["display"])
	if str(Owner.summary([], 1)["display"]["total"]) != "None": fails += 1
	items.append({"id": 11, "kind": "fish", "stack_count": 5})
	var s2 := Owner.summary(items, 5)
	if int(s2["fish"]) != 14 or int(s2["meat"]) != 19 or int(s2["total"]) != 1275:
		fails += 1; print("delta ", s2)
	if int(Shell.food_summary(items, 4)["total"]) != 1275: fails += 1
	var read := Owner.season_reading(800, 26, 10.0)
	if not bool(read["ok"]) or absf(float(read["seasons_covered"]) - 800.0/260.0) > 0.001:
		fails += 1; print("reading ", read)
	var src := FileAccess.get_file_as_string("res://scripts/status_food_stores.gd")
	for bad in ["supply_verdict", "forecast", "nutrition"]:
		if bad in src: fails += 1; print("token ", bad)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.8-food-layout", "VRF-19.8-food-inclusion", "VRF-19.8-total-seeds",
			"VRF-19.7-bookkeeper-level-count", "VRF-19.7-bookkeeper-sigfig-mapping",
			"VRF-19.7-bookkeeper-rounding", "VRF-19.7-bookkeeper-question-scope"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id)
	print("verify_prompt_19_8_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails, " rows=", Owner.ROW_COUNT)
	quit(1 if fails else 0)
