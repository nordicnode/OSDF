extends SceneTree
## Prompt 18.4 gate PARTIAL: 12 fixed + 5 idle rows, shares
## 3+4+5=12, bound [12,300], nine surface fixtures casing.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_names_first_days.gd")
	var errs: Array = O.validate()
	if not errs.is_empty():
		fails += 1; print("validate ", errs)
	for line in O.print_lines(): print(line)
	var names: Array = []
	for r in O.fixed_rows(): names.append(r["name"])
	var want := ["Dig", "Dig Channel", "Construct Building",
		"Store Item in Stockpile", "Haul Item", "Haul Stone",
		"Haul Wood", "Chop Down Tree", "Gather Plants",
		"Brew Drink", "Cook Meal", "Make Craft"]
	# order-insensitive set equality, each once
	if names.size() != 12:
		fails += 1; print("fixed count ", names)
	for w in want:
		if names.count(w) != 1:
			fails += 1; print("row ", w, " count ", names.count(w))
	if O.idle_rows() != ["Sleep", "Eat", "Drink", "On Break",
			"No Job"]:
		fails += 1; print("idle ", O.idle_rows())
	var s: Dictionary = O.shares()
	if int(s["designation"]) != 3 or int(s["hauling"]) != 4 \
			or int(s["other"]) != 5 or int(s["printed"]) != 12:
		fails += 1; print("shares ", s)
	if O.T_FIXED_BOUND != [12, 300]:
		fails += 1; print("bound ", O.T_FIXED_BOUND)
	# nine fixtures: fixed, lowercase reaction, idle x 3 surfaces
	var fixtures := [
		[{"type": "brew_drink"}, "Brew Drink"],
		[{"reaction": "STEEL_MAKING",
			"reaction_name": "make steel bars"},
			"make steel bars"],
		[{"idle_status": "No Job"}, "No Job"],
	]
	var rendered := 0
	for f in fixtures:
		for surface in ["cancellation", "j", "u"]:
			var got: String = O.render(f[0], surface)
			rendered += 1
			if got != str(f[1]):
				fails += 1
				print("fixture ", surface, " ", got)
	if rendered != 9:
		fails += 1; print("rendered ", rendered)
	# negative: no casing normalisation, unknown empty,
	# bad surface empty, idle never in fixed
	if O.render({"type": "dig"}, "j") != "Dig":
		fails += 1; print("dig row")
	if O.render({"type": "no_such"}, "j") != "":
		fails += 1; print("unknown not empty")
	if O.render({"type": "dig"}, "hover") != "":
		fails += 1; print("bad surface")
	for n in names:
		if n in O.idle_rows():
			fails += 1; print("idle in fixed ", n)
	# register five rows once each
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in ["VRF-18.4-fixed-rows", "VRF-18.4-t-fixed-bound",
			"VRF-18.4-idle-rows", "VRF-18.4-casing-rule",
			"VRF-18.4-reaction-name-form"]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id,
				" count ", reg.count("ID: " + id))
	print("verify_prompt_18_4_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(0 if fails == 0 else 1)
