extends SceneTree
## Prompt 19.15 gate PARTIAL: VRF-19.15-seed-counts,
## -permission-defaults, loss-class -no-warning open.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_seed_cascade.gd")
	var K = load("res://scripts/kitchen_permissions.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var items := [
		{"kind": "plant", "name": "plump helmet", "count": 30, "definition_id": "plant:plump"},
		{"kind": "seed", "name": "plump helmet spawn", "count": 20, "definition_id": "seed:plump"},
		{"kind": "drink", "name": "dwarven wine", "count": 10, "definition_id": "drink:wine"},
		{"kind": "meat", "name": "prepared meat", "count": 5, "definition_id": "meat:x"},
		{"kind": "seed", "name": "forbidden spawn", "count": 99, "forbidden": true, "definition_id": "seed:bad"},
	]
	var c: Dictionary = O.counts(items)
	if int(c["total"]) != 65 or int(c["seeds"]) != 20 \
			or int(c["threshold_f"]) != 35:
		fails += 1; print("composition ", c)
	# Permission change: counts unchanged, cookable pool drops by seeds.
	var perms := {}
	var pool0: int = O.cookable_pool(items, perms)
	K.toggle(perms, "seed:plump", "cook")
	var pool1: int = O.cookable_pool(items, perms)
	if pool0 - pool1 != 20 or int(O.counts(items)["total"]) != 65:
		fails += 1; print("permission effect ", pool0, " ", pool1)
	# Inheritance: traded-in same definition keeps toggled state;
	# new definition takes class default (seeds cookable dangerous).
	var inh: Dictionary = O.inherit(perms,
		{"kind": "seed", "name": "plump helmet spawn", "definition_id": "seed:plump"}, "trade")
	if bool(inh["cook"]) or not bool(inh["was_existing"]):
		fails += 1; print("inherit existing ", inh)
	var inh2: Dictionary = O.inherit(perms,
		{"kind": "seed", "name": "pig tail seeds", "definition_id": "seed:pigtail"}, "harvest")
	if not bool(inh2["cook"]) or bool(inh2["was_existing"]):
		fails += 1; print("inherit new ", inh2)
	# Save/load round-trip unchanged.
	var back: Dictionary = O.deserialize(O.serialize(perms))
	if bool(back["seed:plump"]["cook"]) != false \
			or bool(back["seed:pigtail"]["cook"]) != true:
		fails += 1; print("save load ", back)
	# Defaults table dangerous rows named.
	var danger := 0
	for r in O.DEFAULT_ROWS:
		if "dangerous" in str(r[3]): danger += 1
	if danger != 2:
		fails += 1; print("danger rows ", danger)
	# No-warning ruling: silence, no confirmation, loss-class.
	if O.NO_WARNING["brew_last_food"] != "proceeds_in_silence" \
			or O.NO_WARNING["cook_seed_stock"] != "proceeds_in_silence" \
			or bool(O.NO_WARNING["confirmation"]) \
			or not bool(O.NO_WARNING["loss_class"]):
		fails += 1; print("no-warning ", O.NO_WARNING)
	# FOOD_WARNING cascade: fire, hold no-repeat, recover, re-drain.
	var st := {"armed": true}
	var seq := []
	for f in [35, 14, 10, 5, 29, 30, 14]:
		st = O.warning_step(st, f, 7)
		seq.append(bool(st["fired"]))
	if seq != [false, true, false, false, false, false, true]:
		fails += 1; print("warning cascade ", seq)
	if bool(st["drink_warning"]):
		fails += 1; print("drink warning invented")
	# Register rows once each.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.15-seed-counts", "VRF-19.15-permission-defaults",
			"VRF-19.15-no-warning"]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_15_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
