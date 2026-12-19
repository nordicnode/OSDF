extends SceneTree
## Prompt 19.1 gate PARTIAL naming VRF-19.1-seed-cooking-default,
## VRF-19.1-kitchen-drink/tallow/plant, VRF-19.1-permission-keying,
## VRF-19.1-owner-after-deadline-1, VRF-19.7-bookkeeper rows.
## Ref47 categories/footer/blue-grey; defaults a-C5/a-C7; counts
## 19->10? 9->9 level1, exact level5; job gate + mid-cook cancel
## via sim; migration identity; seed asymmetry; register once.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_permissions.gd")
	if O.CATEGORIES != ["Vegetables/fruit/leaves", "Seeds", "Drinks", "Meat/fish/other"]:
		fails += 1; print("categories ", O.CATEGORIES)
	if O.count_display(19, 1) != "10?" or O.count_display(9, 1) != "9" \
			or O.count_display(0, 1) != "0" or O.count_display(19, 5) != "19" \
			or O.count_display(200, 1) != "200?" or O.count_display(1234, 3) != "1230?":
		fails += 1; print("counts")
	var perms := {}
	var items := [
		{"id": 1, "definition_id": "plant:plump_helmet", "kind": "plant", "name": "Plump helmets", "stack_count": 19},
		{"id": 2, "definition_id": "seed:plump_helmet", "kind": "seed", "name": "Plump helmet spawn", "stack_count": 9},
		{"id": 3, "definition_id": "drink:wine", "kind": "drink", "name": "Dwarven wine", "stack_count": 5},
		{"id": 4, "definition_id": "glob:tallow", "kind": "tallow", "name": "Prepared tallow", "stack_count": 4},
		{"id": 5, "definition_id": "plant:plump_helmet", "kind": "plant", "name": "Plump helmets", "stack_count": 100, "forbidden": true},
	]
	var veg: Array = O.rows(items, perms, 0, 1)
	if veg.size() != 1 or int(veg[0]["count"]) != 19 or veg[0]["display"] != "10?" \
			or not bool(veg[0]["cook"]) or not bool(veg[0]["brew"]):
		fails += 1; print("veg ", veg)
	var seeds: Array = O.rows(items, perms, 1, 1)
	if seeds.size() != 1 or not bool(seeds[0]["cook"]):
		fails += 1; print("seed default must permit cook ", seeds)
	var drinks: Array = O.rows(items, perms, 2, 1)
	if drinks.size() != 1 or bool(drinks[0]["cook"]) or not bool(drinks[0]["brew"]):
		fails += 1; print("drink defaults 0/1 ", drinks)
	var meat: Array = O.rows(items, perms, 3, 1)
	if meat.size() != 1 or bool(meat[0]["cook"]) or bool(meat[0]["brew"]):
		fails += 1; print("tallow defaults 0/0 ", meat)
	# Toggle seed cook off; stock-out reappearance keeps toggle.
	O.toggle(perms, "seed:plump_helmet", "cook")
	var seeds2: Array = O.rows(items, perms, 1, 1)
	if bool(seeds2[0]["cook"]):
		fails += 1; print("toggle/stockout persistence")
	if bool(O.toggle(perms, "seed:plump_helmet", "brew")["ok"]):
		fails += 1; print("brew seed n/a accepted")
	# Job gate: forbidden cook, permitted brew, manager same gate.
	if O.job_allowed(perms, "cook_meal", {"ingredient_definition_id": "seed:plump_helmet"}):
		fails += 1; print("cook gate")
	if not O.job_allowed(perms, "brew_drink", {"ingredient_definition_id": "plant:plump_helmet"}):
		fails += 1; print("brew gate")
	# Migration: reorder + new + vanished, identity not neighbour.
	var mig: Dictionary = O.migrate(perms, [
		{"definition_id": "plant:plump_helmet", "kind": "plant", "name": "Renamed helmets"},
		{"definition_id": "seed:plump_helmet", "kind": "seed", "name": "Plump helmet spawn"},
		{"definition_id": "plant:new_crop", "kind": "plant", "name": "New crop"},
	])
	if bool(perms["seed:plump_helmet"]["cook"]):
		fails += 1; print("migration shifted permission")
	if not bool(perms["drink:wine"]["tombstoned"]) \
			or not ("drink:wine" in mig["tombstoned"]) \
			or not bool(perms["plant:new_crop"]["cook"]):
		fails += 1; print("migration tombstone/new ", mig)
	# Seed asymmetry.
	if not bool(O.seed_outcome("cook")["seed_destroyed"]) \
			or not bool(O.seed_outcome("brew")["seed_returned"]):
		fails += 1; print("seed asymmetry")
	# Sim wiring: queue gate + disallow cancels in-progress cook.
	var sim = Simulation.new()
	sim.kitchen_permissions = perms.duplicate(true)
	var refused: Dictionary = sim.queue_job("cook_meal", 1, 1, 1,
		{"ingredient_definition_id": "seed:plump_helmet"})
	if not refused.is_empty():
		fails += 1; print("sim queue gate ", refused)
	var job: Dictionary = sim.queue_job("cook_meal", 2, 2, 1,
		{"ingredient_definition_id": "plant:plump_helmet"})
	if job.is_empty():
		fails += 1; print("sim queue permitted")
	sim.toggle_kitchen_permission("plant:plump_helmet", "cook")
	var found := {}
	for j in sim.jobs:
		if int(j["id"]) == int(job.get("id", -1)):
			found = j
	if not found.is_empty() or not sim.job_tombstones.has(str(int(job.get("id", -1)))):
		fails += 1; print("mid-cook cancel ", found)
	# Persistence round-trip.
	var data: Dictionary = sim.serialize()
	var sim2 = Simulation.deserialize(data)
	if bool(sim2.kitchen_permissions["plant:plump_helmet"]["cook"]) \
			or bool(sim2.kitchen_permissions["seed:plump_helmet"]["cook"]):
		fails += 1; print("serialize permissions")
	# Negative census: no v50 search/sort tokens in owner.
	var src := FileAccess.get_file_as_string(
		"res://scripts/kitchen_permissions.gd").to_lower()
	for tok in ["kitchen_search", "kitchen_sort", "search_box"]:
		if tok in src:
			fails += 1; print("negative census ", tok)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for rid in ["VRF-19.1-seed-cooking-default", "VRF-19.1-kitchen-drink",
			"VRF-19.1-kitchen-tallow", "VRF-19.1-kitchen-plant",
			"VRF-19.1-permission-keying", "VRF-19.1-owner-after-deadline-1"]:
		if reg.count(rid) != 1:
			fails += 1; print("register ", rid, reg.count(rid))
	print("PROMPT19_1_GATE ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
