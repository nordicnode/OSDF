extends SceneTree
## Prompt 19.13 gate PARTIAL: VRF-19.13-population-wealth and
## -food-drink-units open; main-lines/gj-labels discharged ref45.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/status_main_lines.gd")
	if O.banner_left("Zokunthob", "Siegedgirder") != " Outpost Zokunthob, \"Siegedgirder\" ":
		fails += 1; print("banner")
	if O.banner_left("Zokunthob", "") != " Outpost Zokunthob ":
		fails += 1; print("banner nogroup")
	if O.banner_right("4th Hematite, 1053", "Early Summer") != " 4th Hematite, 1053, Early Summer ":
		fails += 1; print("date banner")
	if O.population_line(26) != "Population: 26" or O.population_line(0) != "Population: 0":
		fails += 1; print("population")
	if O.wealth_lines(1000000.9, true) != ["1000000"]:
		fails += 1; print("wealth exact")
	if O.wealth_lines(5.0, false) != ["You need a broker with", "the appraisal skill."]:
		fails += 1; print("wealth broker")
	var items := [{"kind": "drink", "stack_count": 25},
		{"kind": "plant", "stack_count": 10}, {"kind": "meal", "stack_count": 3}]
	var u: Dictionary = O.food_drink_units(items)
	if int(u["drink"]) != 25 or int(u["food"]) != 13 or int(u["total"]) != 38:
		fails += 1; print("units ", u)
	var empty: Dictionary = O.food_drink_units([])
	if int(empty["drink"]) != 0 or str(empty["display"]["total"]) != "None":
		fails += 1; print("empty ", empty)
	for s in O.STRUCK:
		if s in O.labels(): fails += 1; print("struck shipped ", s)
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for needle in ["status_main_lines.gd", "banner_left", "Created Wealth:", "Trade Information:", "Population:"]:
		if needle not in rend: fails += 1; print("renderer ", needle)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.13-main-lines", "VRF-19.13-population-wealth",
			"VRF-19.13-food-drink-units", "VRF-19.13-gj-labels"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id)
	print("verify_prompt_19_13_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
