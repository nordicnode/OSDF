extends SceneTree
## Vertical slice Step 1 gate PASS PARTIAL VERIFY-209-01-embark-step1-wiring
const Owner = preload("res://scripts/embark_loadout.gd")
const Sim = preload("res://scripts/simulation.gd")

func _init() -> void:
	var fails: Array = []
	# Genuine pins exact
	if Owner.POOL_POINTS != 1504: fails.append("pool 1504")
	if Owner.OPENING_POINTS != 400: fails.append("opening Pts 400")
	if Owner.DEFAULT_LOADOUT_COST != 1104: fails.append("default cost 1104")
	if Owner.POOL_POINTS - Owner.DEFAULT_LOADOUT_COST != Owner.OPENING_POINTS:
		fails.append("pool-default=opening")
	if Owner.default_items_cost() != 1104: fails.append("items 1104 got %d" % Owner.default_items_cost())
	if Owner.default_animals_cost() != 54: fails.append("animals 54 got %d" % Owner.default_animals_cost())
	if Owner.FOUNDER_COUNT != 7: fails.append("founders 7")
	if Owner.clamp_rect(1) != 1 or Owner.clamp_rect(0) != 1 or Owner.clamp_rect(17) != 16 or Owner.clamp_rect(4) != 4:
		fails.append("rect clamp manual 1-16 genuine")
	for k in ["pool_1504_evidenced", "opening_pts_400_evidenced",
			"seven_peasant_founders_evidenced", "child_animal_adult_price_evidenced",
			"arrival_15_granite_paused_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	if Owner.skill_rank_cost(0) != 5 or Owner.skill_rank_cost(4) != 9 or Owner.skill_rank_cost(5) != -1:
		fails.append("skill rank costs 5-9")
	for k in ["founder_age_attributes_evidenced",
			"wagon_material_evidenced", "scatter_offsets_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)

	# Play Now party shape
	var party: Dictionary = Owner.party_from_state({}, true)
	if party["dwarves"].size() != 7: fails.append("playnow dwarves")
	if Owner.items_cost(party["items"]) != 1104: fails.append("playnow items cost")
	if Owner.items_cost(party["animals"]) != 54: fails.append("playnow animals cost")
	if int(party["points_remaining"]) != 400: fails.append("playnow points")
	# Free wagon-puller pair exactly once (dog 2, cat 2, horse 1, yak 1)
	var animal_qty := 0
	for an in party["animals"]: animal_qty += int(an["qty"])
	if party["animals"].size() != 4 or animal_qty != 6:
		fails.append("playnow animals rows/qty %d/%d want 4/6" % [party["animals"].size(), animal_qty])

	# Carefully edits honoured
	var state := {
		"points": 123,
		"dwarves": [{"name": "Test Founder", "skills": {"Miner": 5}}],
		"items": [{"name": "copper picks", "qty": 3, "cost": 44},
			{"name": "dwarven wine", "qty": 0, "cost": 2}],
		"animals": [{"name": "dog, ♀", "qty": 2, "cost": 16},
			{"name": "cat, ♂", "qty": 0, "cost": 11}],
	}
	var cparty: Dictionary = Owner.party_from_state(state, false)
	if cparty["dwarves"].size() != 7: fails.append("careful dwarves padded 7")
	if str(cparty["dwarves"][0]["name"]) != "Test Founder": fails.append("careful name")
	if int(cparty["dwarves"][0]["skills"].get("Miner", 0)) != 5: fails.append("careful skill")
	if cparty["items"].size() != 1 or int(cparty["items"][0]["qty"]) != 3: fails.append("careful items")
	if cparty["animals"].size() != 3 or int(cparty["animals"][0]["qty"]) != 2: fails.append("careful animals+free pack")
	if int(cparty["points_remaining"]) != 123: fails.append("careful points")

	# Arrival sim: date, founders, wagon, items, no seeded furniture
	var params := {"embark_party": party, "embark_arrival": true,
		"embark_blocks_x": 4, "embark_blocks_y": 4, "start_year": 251}
	var sim = Sim.new(1337, params)
	var d: Dictionary = sim.get_date_dict()
	if int(d["day"]) != 15 or str(d["month"]) != "Granite":
		fails.append("arrival date %s" % sim.get_date_string())
	var dwarves := 0
	for c in sim.creatures:
		if str(c.get("species", "")) == "dwarf":
			dwarves += 1
			if bool(c.get("child", false)): fails.append("child founder")
			if str(c.get("profession", "")) == "Expedition Leader":
				fails.append("expedition leader founder")
			if int(c.get("age", 0)) < 12: fails.append("founder not adult")
	if dwarves != 7: fails.append("sim dwarves %d" % dwarves)
	var sim_animals := 0
	for c2 in sim.creatures:
		if str(c2.get("species", "")) != "dwarf": sim_animals += 1
	if sim_animals != 6: fails.append("sim animals %d want 6" % sim_animals)
	var wagons := 0
	for b in sim.buildings:
		if str(b.get("kind", "")) == "embark_wagon": wagons += 1
	if wagons != 1: fails.append("wagon count %d" % wagons)
	var wagon_items := 0
	for it in sim.items:
		if bool(it.get("in_wagon", false)): wagon_items += 1
	var want_items := 0
	for it2 in party["items"]: want_items += int(it2["qty"])
	if wagon_items != want_items:
		fails.append("wagon items %d want %d" % [wagon_items, want_items])
	if not sim.stockpile_defs.is_empty(): fails.append("seeded stockpiles")
	if not sim.zones.is_empty(): fails.append("seeded zones")
	if not sim.work_orders.is_empty(): fails.append("seeded work orders")
	if not sim.macros.is_empty(): fails.append("seeded macros")
	if int(sim.resources["drink"]) != 60: fails.append("drink counter %d" % int(sim.resources["drink"]))

	# Rectangle honoured
	var sim2 = Sim.new(1337, {"embark_party": party, "embark_arrival": true,
		"embark_blocks_x": 2, "embark_blocks_y": 3, "start_year": 251})
	if sim2.world.embark_blocks_x != 2 or sim2.world.embark_blocks_y != 3:
		fails.append("rect honoured")
	if sim2.world.width != 2 * 48 or sim2.world.height != 3 * 48:
		fails.append("rect tiles")

	# Retire-store roundtrip at sim level: serialize -> deserialize keeps party
	var data: Dictionary = sim.serialize(true)
	var sim3 = Sim.deserialize(data)
	var dwarves3 := 0
	for c3 in sim3.creatures:
		if str(c3.get("species", "")) == "dwarf": dwarves3 += 1
	if dwarves3 != 7: fails.append("retire roundtrip dwarves %d" % dwarves3)
	if sim3.tick != sim.tick: fails.append("retire roundtrip tick")

	if fails.is_empty():
		print("verify_embark_step1_gate PASS PARTIAL pool 1504 opening 400 items 1104 animals 54 founders 7 arrival 15 Granite VERIFY-209-01-embark-step1-wiring")
		quit(0)
	else:
		for f in fails: printerr("FAIL " + str(f))
		print("verify_embark_step1_gate FAIL PARTIAL %d" % fails.size())
		quit(1)
