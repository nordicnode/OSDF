extends SceneTree
## Vertical slice Step 6 gate PASS PARTIAL (reclaim/unretire).
const Owner = preload("res://scripts/reclaim_unretire.gd")

func _sim() -> Dictionary:
	return {
		"tick": 5000, "start_year": 251,
		"fortress_name": "Testfort", "group_name": "The Test Group",
		"creatures": [
			{"id": 1, "species": "dwarf", "faction": "fortress", "hp": 100,
				"x": 50, "y": 50, "z": 10, "job_id": 9, "path": [1],
				"labours": {"Mining": true}, "caged": false},
			{"id": 2, "species": "dog", "faction": "fortress", "hp": 100,
				"x": 51, "y": 50, "z": 10, "caged": true},
			{"id": 3, "species": "goblin", "faction": "hostile", "hp": 100,
				"x": 60, "y": 60, "z": 10},
		],
		"items": [
			{"id": 1, "kind": "drink", "name": "dwarven wine", "x": 50, "y": 50},
			{"id": 2, "kind": "food", "name": "plump helmets", "x": 50, "y": 50},
			{"id": 3, "kind": "food", "name": "prepared meal", "x": 50, "y": 50},
			{"id": 4, "kind": "seeds", "name": "plump helmet spawn", "x": 50, "y": 50},
			{"id": 5, "kind": "weapon", "name": "copper pick", "x": 50, "y": 50},
		],
		"buildings": [
			{"id": 1, "kind": "workshop", "status": "built"},
			{"id": 2, "kind": "wall", "status": "pending"},
		],
		"zones": [{"id": 1, "type": "pasture", "assigned": [2]}],
		"stockpile_defs": [{"id": 1}],
		"jobs": [{"id": 9}],
		"next_creature_id": 4, "next_item_id": 6, "next_building_id": 3,
	}

func _init() -> void:
	var fails: Array = []
	for k in ["list_layout_evidenced", "scatter_distribution_evidenced",
			"retired_drift_evidenced", "conquest_while_retired_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced claimed " + k)
	if Owner.ADVANCE_TICKS != 16800: fails.append("advance 16800")
	# Endings persist; retire != ruin; legacy synthesis.
	var rec: Dictionary = {"fortress_name": "Testfort",
		"group_name": "The Test Group", "active_mode": "fortress",
		"fortress_sim": _sim(), "start_year": 251}
	var retired: Dictionary = Owner.end_site(rec, _sim(), "retired", 3, 4)
	if not (retired["fortress_sim"] as Dictionary).is_empty():
		fails.append("retire clears active")
	if Owner.census(retired)["retired"] != 1: fails.append("retired census")
	var ruin: Dictionary = Owner.end_site(rec, _sim(), "ruin", 3, 4)
	if Owner.census(ruin)["ruins"] != 1: fails.append("ruin census")
	var legacy: Dictionary = {"active_mode": "", "fortress_retired": true,
		"fortress_sim": _sim(), "fortress_name": "Testfort"}
	if Owner.sites(legacy).size() != 1 \
			or str(Owner.sites(legacy)[0]["kind"]) != "retired":
		fails.append("legacy site")
	# Unretire transforms exact.
	var un: Dictionary = Owner.apply_unretire(_sim())
	if int(un["tick"]) != 5000 + 16800: fails.append("unretire tick")
	var kinds: Array = []
	for it in un["items"]: kinds.append(str(it["kind"]) + ":" + str(it["name"]))
	if kinds != ["food:prepared meal", "seeds:plump helmet spawn",
			"weapon:copper pick"]:
		fails.append("unretire items " + str(kinds))
	if (un["buildings"] as Array).size() != 1: fails.append("pending removed")
	if not (un["jobs"] as Array).is_empty(): fails.append("jobs cleared")
	if not (un["zones"][0]["assigned"] as Array).is_empty():
		fails.append("pasture cleared")
	if (un["stockpile_defs"] as Array).size() != 1:
		fails.append("stockpiles conserved")
	var dwarf: Dictionary = un["creatures"][0]
	if not bool(dwarf["labours"]["Mining"]): fails.append("labours conserved")
	if int(dwarf["job_id"]) != 0: fails.append("dwarf job cleared")
	if bool(un["creatures"][1]["caged"]): fails.append("uncaged")
	# Deterministic scatter.
	if Owner.apply_unretire(_sim())["creatures"][0]["x"] != dwarf["x"]:
		fails.append("scatter deterministic")
	# Reclaim transforms + party transplant.
	var party: Dictionary = {
		"creatures": [
			{"id": 1, "species": "dwarf", "faction": "fortress", "hp": 100, "x": 10, "y": 10},
			{"id": 2, "species": "dwarf", "faction": "fortress", "hp": 100, "x": 11, "y": 10},
			{"id": 3, "species": "horse", "faction": "fortress", "hp": 100, "x": 12, "y": 10},
		],
		"items": [{"id": 1, "kind": "weapon", "name": "copper pick", "x": 10, "y": 10}],
		"buildings": [{"id": 1, "kind": "embark_wagon", "x": 9, "y": 8}],
	}
	var re: Dictionary = Owner.apply_reclaim(_sim(), party)
	if int(re["tick"]) != 5000 + 16800: fails.append("reclaim tick")
	var species: Array = []
	for c in re["creatures"]: species.append(str(c["species"]))
	if species != ["goblin", "dwarf", "dwarf", "horse"]:
		fails.append("reclaim creatures " + str(species))
	if not (re["stockpile_defs"] as Array).is_empty():
		fails.append("stockpiles gone")
	var old_forbidden := 0
	var party_items := 0
	for it in re["items"]:
		if bool(it.get("forbidden", false)): old_forbidden += 1
		else: party_items += 1
	if old_forbidden != 3 or party_items != 1:
		fails.append("reclaim items forbidden/party %d/%d" % [old_forbidden, party_items])
	var wagon := false
	for b in re["buildings"]:
		if str(b["kind"]) == "embark_wagon" and not bool(b.get("forbidden", true)):
			wagon = true
		if str(b["kind"]) == "workshop" and not bool(b.get("reclaim_needed", false)):
			fails.append("workshop reclaim-needed")
	if not wagon: fails.append("wagon transplanted")
	# Unique ids after transplant.
	var ids := {}
	for c in re["creatures"]:
		if ids.has(int(c["id"])): fails.append("dup creature id")
		ids[int(c["id"])] = true
	# Take site removes exactly it.
	var taken: Dictionary = Owner.take_site(retired,
		str(Owner.sites(retired)[0]["id"]))
	if Owner.sites(taken).size() != 0: fails.append("take site")
	if fails.is_empty():
		print("verify_reclaim_step6_gate PASS PARTIAL advance=16800 sites=retired+ruin+legacy unretire/reclaim transforms exact")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
