extends SceneTree
## Prompt 19.6 gate PARTIAL: VRF-366-justice-tab-gate,
## VRF-19.6-main-count-rule open; cell-map discharged ref45.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/status_main_screen.gd")
	var chief := {"species": "dwarf", "faction": "fortress",
		"noble_title": "Chief Medical Dwarf"}
	var sheriff := {"species": "dwarf", "faction": "fortress",
		"noble_title": "Sheriff"}
	if O.tab_labels([]) != ["Animals", "Kitchen", "Stone", "Stocks"]:
		fails += 1; print("tabs none ", O.tab_labels([]))
	if O.tab_labels([sheriff]) != ["Animals", "Kitchen", "Stone",
			"Stocks", "Justice"]:
		fails += 1; print("tabs sheriff ", O.tab_labels([sheriff]))
	if O.tab_labels([chief, sheriff]) != ["Animals", "Kitchen",
			"Stone", "Stocks", "Health", "Justice"]:
		fails += 1; print("tabs both ", O.tab_labels([chief, sheriff]))
	if O.navigate([sheriff], "justice", 1) != "animals" \
			or O.navigate([sheriff], "animals", -1) != "justice":
		fails += 1; print("wrap")
	if O.navigate([], "stocks", 1) != "animals":
		fails += 1; print("absent justice skipped")
	for k in ["A", "B", "G", "J"]:
		if O.letter_jump(k) != "":
			fails += 1; print("letter jump ", k)
	if O.count_display(0) != "None" or O.count_display(800) != "800?":
		fails += 1; print("food display")
	if O.wealth_display(1000000.9, true) != "1000000":
		fails += 1; print("wealth floor/no abbrev")
	if not O.wealth_display(5.0, false).begins_with("You need a broker"):
		fails += 1; print("wealth broker msg")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in ["VRF-19.6-z-cell-map", "VRF-366-justice-tab-gate",
			"VRF-19.6-main-count-rule"]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id)
	print("verify_prompt_19_6_gate ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
