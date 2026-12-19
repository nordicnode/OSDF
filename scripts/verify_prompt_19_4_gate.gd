extends SceneTree
## Prompt 19.4 gate PARTIAL: VRF-19.4-health-tab-gate,
## VRF-19.4-hospital-units, VRF-19.4-supply-count-rule,
## VRF-19.4-column-headings, VRF-172.5-hospital-desired-quantities open.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/health_screen.gd")
	var chief := {"id": 1, "name": "Chief", "species": "dwarf", "faction": "fortress", "noble_title": "Chief Medical Dwarf"}
	var hurt := {"id": 2, "name": "Hurt", "species": "dwarf", "faction": "fortress", "x": 10, "y": 11, "z": 12,
		"wounds": {"broken_arm": 1}, "medical": {"diagnosed": false, "treatments": {"Surgery": "needed"}}}
	var diag := {"id": 3, "name": "Diag", "species": "dwarf", "faction": "fortress",
		"wounds": {"cut": 1}, "medical": {"diagnosed": true, "doctor_id": 1,
		"treatments": {"Dressing": "needed", "Rest": "in-progress"},
		"reservations": ["thread"]}}
	var healthy := {"id": 4, "name": "Fine", "species": "dwarf", "faction": "fortress"}
	var cow := {"id": 5, "name": "Cow", "species": "cow", "faction": "fortress", "tame": true,
		"wounds": {"leg": 1}, "medical": {"diagnosed": true, "treatments": {"Surgery": "needed"}}}
	var wild := {"id": 6, "name": "Wolf", "species": "wolf", "faction": "wildlife", "wounds": {"leg": 1}}
	var dead := {"id": 7, "name": "Dead", "species": "dwarf", "faction": "fortress", "dead": true, "wounds": {"x": 1}}
	var all: Array = [chief, hurt, diag, healthy, cow, wild, dead]
	if O.chief_count([hurt]) != 0 or O.tab_visible([hurt]): fails += 1; print("gate0")
	if O.chief_count(all) != 1 or not O.tab_visible(all): fails += 1; print("gate1")
	chief["dead"] = true
	if O.tab_visible(all): fails += 1; print("vacancy")
	chief["dead"] = false
	var rows: Array = O.rows(all)
	var ids: Array = []
	for r in rows: ids.append(int(r["id"]))
	if ids != [2, 3, 5]: fails += 1; print("rows ", ids)
	if str(rows[0]["problem_text"]) != "Undiagnosed" or not (rows[0]["treatments"] as Dictionary).is_empty():
		fails += 1; print("undiagnosed leak")
	if str(rows[1]["problem_text"]) != "cut" or str(rows[1]["treatments"]["Dressing"]) != "needed":
		fails += 1; print("diagnosed")
	if not bool(rows[2]["livestock"]) or not (rows[2]["treatments"] as Dictionary).is_empty():
		fails += 1; print("livestock treatment")
	# Supplies: cloth bolt dimension, splints, outside stock excluded, zero shown.
	var items: Array = [
		{"kind": "cloth", "hospital_stock": true, "dimension": 15000},
		{"kind": "splint", "hospital_stock": true}, {"kind": "splint", "hospital_stock": true},
		{"kind": "splint", "hospital_stock": true},
		{"kind": "thread", "hospital_stock": false, "dimension": 15000},
	]
	var srows: Array = O.supply_rows(items, [])
	var by: Dictionary = {}
	for s in srows: by[s["name"]] = s
	if int(by["cloth"]["shortfall"]) != 35000: fails += 1; print("cloth ", by["cloth"])
	if int(by["splints"]["shortfall"]) != 2: fails += 1; print("splints")
	if int(by["thread"]["stocked"]) != 0 or int(by["soap"]["stocked"]) != 0: fails += 1; print("zero/outside")
	if srows.size() != 7: fails += 1; print("supply rows")
	# Persistence of treatment state fields (serialize round-trip).
	var sim = Simulation.new()
	var d: Dictionary = sim.spawn_creature("dwarf", "Patient", "Peasant", "fortress", "citizen",
		Vector3i(5, 5, sim.world.surface_z), {"wounds": {"cut": 1},
		"medical": {"diagnosed": true, "doctor_id": 9, "treatments": {"Rest": "needed"}, "reservations": ["cloth"]}})
	var data: Dictionary = sim.serialize()
	var sim2 = Simulation.deserialize(data)
	var back: Dictionary = sim2.get_creature_by_id(int(d["id"]))
	if back.is_empty() or int(back["medical"]["doctor_id"]) != 9 \
			or str(back["medical"]["treatments"]["Rest"]) != "needed":
		fails += 1; print("persistence")
	# Register once each.
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.4-health-tab-gate", "VRF-19.4-hospital-units",
			"VRF-19.4-supply-count-rule", "VRF-19.4-column-headings",
			"VRF-172.5-hospital-desired-quantities"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id)
	print("verify_prompt_19_4_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
