extends SceneTree
## Vertical slice Step 4 gate PASS PARTIAL (civs + coarse history)
const WorldGen = preload("res://scripts/world_generation.gd")
const Owner = preload("res://scripts/world_history.gd")

func _init() -> void:
	var fails: Array = []
	if Owner.RACES != ["dwarf", "human", "elf", "goblin", "kobold"]:
		fails.append("five races")
	for k in ["race_mix_evidenced", "placement_scoring_evidenced",
			"growth_rates_evidenced", "war_rates_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)

	var params: Dictionary = WorldGen.basic_params(
		{"size_idx": 2, "history_idx": 2, "civs_idx": 2,
		"sites_idx": 2, "beasts_idx": 2, "savagery_idx": 2,
		"minerals_idx": 2})
	var state: Dictionary = WorldGen.generate(params, 4242)
	var section: Dictionary = WorldGen.record_section(state)
	var h1: Dictionary = Owner.generate(section)
	var h2: Dictionary = Owner.generate(section)
	if str(h1["civs"]) != str(h2["civs"]) \
			or str(h1["events"]) != str(h2["events"]):
		fails.append("deterministic")
	var civs: Array = h1["civs"]
	var sites: Array = h1["sites"]
	var figs: Array = h1["figures"]
	var events: Array = h1["events"]
	if civs.size() != int(params["total_civ_number"]):
		fails.append("civ cap exact %d vs %d" % [civs.size(),
			int(params["total_civ_number"])])
	if sites.size() > int(params["site_cap"]):
		fails.append("site cap")
	if sites.size() < civs.size():
		fails.append("capital per civ")
	var races_seen := {}
	for civ in civs:
		races_seen[str(civ["race"])] = true
		if str(civ["name"]) == "" or str(civ["translated"]) == "":
			fails.append("civ named")
	for race in Owner.RACES:
		if not races_seen.has(race):
			fails.append("race present " + race)
	var dwarves: Array = Owner.dwarf_civs(h1)
	if dwarves.is_empty(): fails.append("playable dwarf civ")
	# Site types match civ race vocabulary, sites on land
	var biome := WorldGen.decode_field(section, "biome")
	var dim_x: int = int(params["dim_x"])
	for s in sites:
		var want_cap: String = str(Owner.CAPITAL_TYPE[str(s["race"])])
		var want: String = str(Owner.SITE_TYPE[str(s["race"])])
		if str(s["type"]) != want_cap and str(s["type"]) != want:
			fails.append("site type vocab " + str(s["type"]))
		if biome[int(s["y"]) * dim_x + int(s["x"])] == 0:
			fails.append("site on land")
	# Population cap honoured, civ totals = site sums
	var pop := 0
	for s in sites: pop += int(s["population"])
	if pop > int(params["total_civ_population"]):
		fails.append("pop cap")
	var civ_pop := 0
	for civ in civs: civ_pop += int(civ["population"])
	if civ_pop != pop: fails.append("civ pop sums")
	# History spans end_year, events sorted, kinds real
	if events.is_empty(): fails.append("events exist")
	var prev := 0
	for e in events:
		if int(e["year"]) < prev: fails.append("events sorted")
		if int(e["year"]) > int(params["end_year"]):
			fails.append("event within history")
		prev = int(e["year"])
	if figs.is_empty(): fails.append("figures exist")
	if str(h1["age_name"]).begins_with("The Age of") == false:
		fails.append("age name")
	# Neighbors: kobolds excluded, sorted, origin present near itself
	var origin: Dictionary = dwarves[0]
	var nb: Array = Owner.neighbors(h1, int(origin["x"]),
		int(origin["y"]), int(origin["id"]), dim_x)
	if nb.is_empty(): fails.append("neighbors nonempty at capital")
	var prev_d := -1
	for entry in nb:
		if str(entry["race"]) == "kobold":
			fails.append("kobold not neighbor")
		if int(entry["distance"]) < prev_d:
			fails.append("neighbors sorted")
		prev_d = int(entry["distance"])
	# History length matters: longer history, more/equal events
	var params_long: Dictionary = params.duplicate(true)
	params_long["end_year"] = 1050
	var section_long: Dictionary = section.duplicate(true)
	section_long["params"] = params_long
	var h_long: Dictionary = Owner.generate(section_long)
	if (h_long["events"] as Array).size() < events.size():
		fails.append("longer history more events")
	# Zero civs refused cleanly
	var params_zero: Dictionary = params.duplicate(true)
	params_zero["total_civ_number"] = 0
	var section_zero: Dictionary = section.duplicate(true)
	section_zero["params"] = params_zero
	if not (Owner.generate(section_zero)["civs"] as Array).is_empty():
		fails.append("zero civs empty")

	if fails.is_empty():
		print("verify_history_step4_gate PASS PARTIAL civs=%d sites=%d figs=%d events=%d age=%s" % [
			civs.size(), sites.size(), figs.size(), events.size(),
			str(h1["age_name"])])
		quit(0)
	else:
		for f in fails: printerr("FAIL: " + str(f))
		print("verify_history_step4_gate FAIL PARTIAL")
		quit(1)
