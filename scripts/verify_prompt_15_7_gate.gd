extends SceneTree
## Prompt 15.7 gate PARTIAL: genuine look-precision-identity
## scene (PASS 26/0): index-keyed selection wraps, open list
## stale under removal/death, cursor-move rebuild resets first.
## Transform unproven, PARTIAL VRF-15.7-look-identity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_identity.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d" % L.CLASSES.size())
	for c in L.CLASSES:
		if L.fate(c, "removal") == "unrowed": fails += 1; lines.append("unrowed " + c)
	# Staged genuine: same-name stack, removal leaves stale list.
	var stack := [
		{"kind": "item", "label": "granite", "id": 11},
		{"kind": "item", "label": "granite", "id": 12},
		{"kind": "item", "label": "granite", "id": 13}]
	var stale: Dictionary = L.resolve(stack, {"index": 1})
	lines.append("stale=%s index=%d" % [stale["state"], stale["index"]])
	if stale["state"] != "stale_kept" or stale["index"] != 1: fails += 1
	stack.remove_at(1)
	var rebuilt: Dictionary = L.resolve(stack, {"index": 1, "rebuilt": true})
	if rebuilt["state"] != "reset_first" or rebuilt["index"] != 0: fails += 1
	if L.scroll(8, 1, 9) != 0 or L.scroll(0, -1, 9) != 8: fails += 1; lines.append("wrap")
	var dead := [{"kind": "creature", "label": "Urist", "id": 21}]
	if L.resolve(dead, {"index": 0})["state"] != "stale_kept": fails += 1
	# Negative: hidden identity must not separate duplicate rows.
	if L.collisions(stack) != ["granite"]:
		fails += 1; lines.append("collision surface")
	# Neighbour 15.6 + live look entries, no fixture leak.
	var P = load("res://scripts/look_precision.gd")
	if not P.validate().is_empty(): fails += 1; lines.append("15.6 validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15715)
	var renderer = FortressRenderer.new()
	var ents: Array = LookMode.entries(sim, renderer, sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	lines.append("entries=%d collisions=%d" % [ents.size(), L.collisions(ents).size()])
	if ents.is_empty(): fails += 1; lines.append("no entries")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VRF-15.7-look-identity") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_7_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
