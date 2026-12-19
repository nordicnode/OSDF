extends SceneTree
## Prompt 19.26 gate PARTIAL naming
## VERIFY-32.12-livestock-exits. Seeded herd, one animal
## per order-by-transition pair; fate + cleanup asserted.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/livestock_lifecycle_exits.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.rows().size() != 24:
		fails += 1; print("rows ", O.rows().size())
	# Explicit rows: pregnant slaughter proceeds (unborn
	# dies, no ref); juvenile maturing marked proceeds;
	# adoption cancels slaughter/geld, keeps train/assign;
	# death/theft cancel all; handler death retargets.
	var want := {
		"slaughter|birth": "proceed", "slaughter|maturation": "proceed",
		"geld|maturation": "proceed", "slaughter|adoption": "cancel",
		"geld|adoption": "cancel", "train|adoption": "proceed",
		"assign|adoption": "proceed", "train|handler_death": "retarget",
		"slaughter|death": "cancel", "assign|theft_departure": "cancel"}
	for k in want:
		var p: PackedStringArray = k.split("|")
		if O.fate(p[0], p[1]) != want[k]:
			fails += 1; print("fate ", k, " ", O.fate(p[0], p[1]))
	if O.fate("nope", "death") != "" or O.fate("geld", "nope") != "":
		fails += 1; print("unknown not refused")
	# Fixture herd cleanup.
	var base := {"orders": ["slaughter", "geld", "train", "assign"],
		"pasture": "p1", "owner": "fort", "schedules": ["milk", "wool"],
		"listed": true, "offspring_refs": ["unborn"]}
	var dead: Dictionary = O.apply_transition(base, "death")
	if not dead["orders"].is_empty() or dead["pasture"] != "" \
			or not dead["schedules"].is_empty() or dead["listed"] \
			or not dead["tombstoned"] or not dead["offspring_refs"].is_empty():
		fails += 1; print("death cleanup ", dead)
	var adopted: Dictionary = O.apply_transition(base, "adoption")
	if adopted["orders"] != ["train", "assign"] or not adopted["pet"]:
		fails += 1; print("adoption ", adopted)
	var matured: Dictionary = O.apply_transition(base, "maturation")
	if matured["orders"].size() != 4:
		fails += 1; print("maturation ", matured)
	var birthed: Dictionary = O.apply_transition(base, "birth")
	if birthed["orders"].size() != 4 \
			or not birthed["offspring"][0]["orders"].is_empty():
		fails += 1; print("birth inheritance ", birthed)
	var handler: Dictionary = O.apply_transition(base, "handler_death")
	if handler["orders"].size() != 4 \
			or handler["last_fates"]["train"] != "retarget":
		fails += 1; print("handler ", handler)
	# Cleanup classes all named every row; hazards labelled.
	for r in O.rows():
		for c in O.CLEANUP_CLASSES:
			if not r["cleanup"].has(c):
				fails += 1; print("cleanup missing ", c)
	if not str(O.HAZARDS["label"]).contains("non_classic"):
		fails += 1; print("hazard label")
	# Register row once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.12-livestock-exits") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_26_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
