extends SceneTree
## Prompt 19.11 gate PARTIAL: exact ref49/crop-20 furniture over
## spec mocks, 91 labels, fixed columns/footer, None zero, single
## replaces list, food on z main no forecast, register 3+3.
const Owner = preload("res://scripts/stocks_food_furniture.gd")
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty():
		fails += 1; print("validate ", Owner.validate())
	var items := [
		{"id": 1, "kind": "bar", "name": "copper bar"},
		{"id": 2, "kind": "bar", "name": "iron bar", "forbidden": true},
		{"id": 3, "kind": "drink", "name": "ale", "stack_count": 37},
		{"id": 4, "kind": "meal", "name": "roast", "stack_count": 5},
	]
	var fr: Dictionary = Owner.stocks_frame(items, 0, 0, 25)
	if int(fr["total_rows"]) != 91 or fr["rows"].size() != 19:
		fails += 1; print("rows ", fr["total_rows"], " ", fr["rows"].size())
	var r0: Dictionary = fr["rows"][0]
	if r0["label"] != "Ammunition" or int(r0["label_x"]) != 2 \
			or int(r0["count_x"]) != 26 or int(r0["red_x"]) != 33 \
			or int(r0["y"]) != 2 or r0["count"] != "None" \
			or r0["count_colour"] != "light_grey":
		fails += 1; print("r0 ", r0)
	# Bars row: usable 1 exact, red 1; zero categories stay listed.
	var bars: Dictionary = {}
	var zero_seen := 0
	for r in Owner.stocks_frame(items, 4, 10, 75)["rows"]:
		if r["label"] == "Bars": bars = r
		if r["count"] == "None": zero_seen += 1
	if bars.is_empty() or bars["count"] != "1" or bars["red"] != "1" \
			or bars["red_colour"] != "bright_red" or zero_seen < 60:
		fails += 1; print("bars/zero ", bars, " ", zero_seen)
	# Precision: 37 drinks at level1 -> 40? olive, never exact leak.
	var drinks: Dictionary = {}
	for r in Owner.stocks_frame(items, 0, 33, 75)["rows"]:
		if r["label"] == "Drinks": drinks = r
	if drinks.is_empty() or drinks["count"] != "40?" \
			or drinks["count_colour"] not in ["olive", "yellow"]:
		fails += 1; print("drinks ", drinks)
	# Footer fixed columns/rows exact both grid sizes (offsets from ph).
	var foot := {}
	for f in Owner.FOOTER: foot[f[0]] = f
	if int(foot["Tab"][2]) != 2 or int(foot["z"][2]) != 40 \
			or int(foot["v"][2]) != 53 or int(foot["m"][2]) != 64 \
			or int(foot["h"][2]) != 72 or int(foot["m"][3]) != -4 \
			or int(foot["Tab"][3]) != -3 or int(foot["d"][3]) != -2:
		fails += 1; print("footer ", foot)
	# Single replaces list; empty category None; long name kept whole
	# in data, renderer truncates to pane (interim, VRF open).
	var sg: Dictionary = Owner.single_frame(items, "Bars", 0, 25)
	if sg["rows"].size() != 2 or "{forbidden}" not in str(sg["rows"][1]["label"]):
		fails += 1; print("single ", sg)
	var empty: Dictionary = Owner.single_frame(items, "Windows", 0, 25)
	if empty["empty_label"] != "None" or not empty["rows"].is_empty():
		fails += 1; print("empty single ", empty)
	# Food on z main: 7 rows incl total, meal in Other, empty None,
	# no forecast/verdict, no Meals row.
	var food: Dictionary = Owner.food_frame(items, 5)
	if food["rows"].size() != 7 or food["screen"] != "z_main_food_stores" \
			or food["forecast"] != "" or food["verdict"] != "":
		fails += 1; print("food ", food)
	var labels := []
	for r in food["rows"]: labels.append(r["label"])
	if "Meals" in labels or labels[0] != "Food Stores:":
		fails += 1; print("food labels ", labels)
	var fempty: Dictionary = Owner.food_frame([], 1)
	for r in fempty["rows"]:
		if r["display"] != "None":
			fails += 1; print("food empty ", r)
	# Struck mocks absent from owner/renderer stocks furniture.
	var src := FileAccess.get_file_as_string("res://scripts/stocks_food_furniture.gd")
	for chr_id in ["CHR-LIST-selector", "CHR-LIST-indicator",
			"CHR-LIST-reservation", "CHR-LIST-paging", "CHR-LIST-truncation",
			"VRF-102.2-count-display"]:
		if chr_id not in src:
			fails += 1; print("citation ", chr_id)
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	if "stocks_food_furniture.gd" not in rend:
		fails += 1; print("renderer not wired")
	# Register six once each, discharged evidence, open PARTIAL.
	var vreg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in Owner.REGISTER_IDS:
		if vreg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", vreg.count("ID: " + id))
	for id in Owner.DISCHARGED:
		var at: int = vreg.find("ID: " + id)
		if at < 0 or "STATUS: DISCHARGED" not in vreg.substr(at, 500):
			fails += 1; print("discharged ", id)
	for id in Owner.OPEN_IDS.slice(0, 3):
		var at2: int = vreg.find("ID: " + id)
		if at2 < 0 or "STATUS: VERIFY" not in vreg.substr(at2, 500):
			fails += 1; print("open ", id)
	print("verify_prompt_19_11_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " open=", Owner.OPEN_IDS)
	quit(1 if fails else 0)
