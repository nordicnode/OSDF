extends SceneTree
## Prompt 19.3 gate PARTIAL: VRF-19.3-flag-attachment,
## VRF-19.3-screen-gates, VRF-180-tameness-decay,
## VRF-19.3-owner-after-deadline-1 open; D19.3-1 deferred.
## Ref46 rows/footer, kennels exists, eligibility exact,
## real jobs, persistence, bulk fate.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/animals_screen.gd")
	if O.VIEWS != ["Creatures", "Overall Training"]: fails += 1; print("views")
	if not ("Toggle pet availability" in O.FOOTER and "Slaughter" in O.FOOTER): fails += 1; print("footer")
	if not bool(O.KENNELS["exists"]) or str(O.KENNELS["menu_path"]) != "b-k": fails += 1; print("kennels")
	var sim = Simulation.new()
	# Stage animals with explicit sex/tameness.
	var dog: Dictionary = sim.spawn_creature("dog", "Dog", "Animal", "fortress", "livestock", Vector3i(5, 5, sim.world.surface_z), {"tame": true, "sex": "M"})
	var cat: Dictionary = sim.spawn_creature("cat", "Cat", "Animal", "fortress", "livestock", Vector3i(6, 5, sim.world.surface_z), {"tame": true, "sex": "F"})
	var cow: Dictionary = sim.spawn_creature("cow", "Cow", "Livestock", "fortress", "livestock", Vector3i(7, 5, sim.world.surface_z), {"tame": true, "sex": "F"})
	var wild: Dictionary = sim.spawn_creature("wolf", "Wolf", "Wildlife", "wildlife", "wildlife_roam", Vector3i(8, 5, sim.world.surface_z), {"tame": false, "sex": "M"})
	var rows: Array = O.rows(sim.creatures, 0)
	var ids: Array = []
	for r in rows: ids.append(int(r["id"]))
	if int(wild["id"]) in ids: fails += 1; print("wild listed")
	if int(dog["id"]) not in ids or int(cat["id"]) not in ids: fails += 1; print("tame missing ", ids)
	# Cat uninterested, adoption/war ineligible zero jobs.
	var jobs0: int = sim.jobs.size()
	var r1: Dictionary = sim.toggle_animal_action(int(cat["id"]), "adoption")
	var r2: Dictionary = sim.toggle_animal_action(int(cat["id"]), "war")
	if bool(r1["ok"]) or bool(r2["ok"]) or sim.jobs.size() != jobs0: fails += 1; print("cat gates")
	if O.owner_label(cat, sim.creatures) != "Uninterested": fails += 1; print("cat label")
	# Female geld ineligible.
	if bool(sim.toggle_animal_action(int(cow["id"]), "geld")["ok"]): fails += 1; print("female geld")
	# Adoption, slaughter, geld, war generate real jobs.
	if not bool(sim.toggle_animal_action(int(dog["id"]), "adoption")["ok"]): fails += 1; print("adoption")
	if not bool(dog.get("pet_available", false)): fails += 1; print("adoption flag")
	var rs: Dictionary = sim.toggle_animal_action(int(cow["id"]), "slaughter")
	var rg: Dictionary = sim.toggle_animal_action(int(dog["id"]), "geld")
	var rw: Dictionary = sim.toggle_animal_action(int(dog["id"]), "war")
	if int(rs.get("jobs", 0)) != 1 or int(rg.get("jobs", 0)) != 1 or int(rw.get("jobs", 0)) != 1:
		fails += 1; print("jobs ", rs, rg, rw)
	var types: Array = []
	for j in sim.jobs: types.append(str(j.get("type", "")))
	for t in ["slaughter_animal", "geld_animal", "train_war"]:
		if t not in types: fails += 1; print("job type ", t)
	# Trainer assign.
	var rt: Dictionary = sim.toggle_animal_action(int(dog["id"]), "trainer")
	if not bool(rt["ok"]) or int(dog.get("trainer_id", 0)) <= 0: fails += 1; print("trainer")
	# Toggle slaughter off cancels job.
	sim.toggle_animal_action(int(cow["id"]), "slaughter")
	for j in sim.jobs:
		if str(j.get("type", "")) == "slaughter_animal" and int(j.get("target_creature_id", 0)) == int(cow["id"]) and not bool(j.get("done", false)):
			fails += 1; print("slaughter job not cancelled")
	# Pet protection.
	dog["owner_id"] = 1
	if bool(sim.toggle_animal_action(int(dog["id"]), "slaughter")["ok"]): fails += 1; print("pet slaughter")
	dog["owner_id"] = 0
	# Tameness stages 50/49/0.
	var a50 := {"species": "wolf", "tame": true, "faction": "fortress", "wild_caught": true, "tameness": 50, "training": "war"}
	var a49 := a50.duplicate(); a49["tameness"] = 49
	var a0 := a50.duplicate(); a0["tameness"] = 0
	if O.training_stage(a50) != "war" or O.training_stage(a49) != "reverting" or O.listed(a0):
		fails += 1; print("tameness stages")
	# Bulk fate exact IDs, newborn not widened.
	var rec: Dictionary = O.bulk_apply([int(dog["id"]), int(cow["id"]), int(dog["id"])], "slaughter")
	if rec["ids"].size() != 2: fails += 1; print("bulk dedupe")
	var kept: Dictionary = O.fate(rec, "reclaim", [int(dog["id"]), 99999])
	if kept["ids"] != [int(dog["id"])]: fails += 1; print("fate reclaim ", kept)
	if not O.fate(rec, "death", [int(dog["id"])])["ids"].is_empty(): fails += 1; print("fate death")
	# Persistence serialize round-trip marks/trainer.
	var sim2 = Simulation.deserialize(sim.serialize())
	var dog2: Dictionary = sim2.get_creature_by_id(int(dog["id"]))
	if dog2.is_empty() or not bool(dog2.get("mark_geld", false)) or not bool(dog2.get("mark_war", false)) or int(dog2.get("trainer_id", 0)) <= 0:
		fails += 1; print("persist dog ", dog2)
	# Register rows once each.
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.3-flag-attachment", "VRF-19.3-screen-gates", "VRF-180-tameness-decay", "VRF-19.3-owner-after-deadline-1"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id, reg.count("ID: " + id))
	var src := FileAccess.get_file_as_string("res://scripts/animals_screen.gd").to_lower()
	for tok in ["livestock_search", "bulk_toolbar", "select_all"]:
		if tok in src: fails += 1; print("negative ", tok)
	print("verify_prompt_19_3_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
