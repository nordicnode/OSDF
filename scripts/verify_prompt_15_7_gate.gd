extends SceneTree
## Prompt 15.7 gate PARTIAL: same-name stack, removal never
## retargets successor, death/transform follow stable ID,
## name-string identity refused. VRF-15.7-look-identity open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_identity.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d" % L.CLASSES.size())
	for c in L.CLASSES:
		if L.fate(c, "removal") == "unrowed": fails += 1; lines.append("unrowed " + c)
	# Staged: select middle of same-name stack, remove it open.
	var stack := [
		{"kind": "item", "label": "granite boulder", "id": 11},
		{"kind": "item", "label": "granite boulder", "id": 12},
		{"kind": "item", "label": "granite boulder", "id": 13}]
	var sel := {"kind": "item", "id": 12}
	if L.resolve(stack, sel)["index"] != 1: fails += 1; lines.append("kept")
	stack.remove_at(1)
	var after: Dictionary = L.resolve(stack, sel)
	lines.append("after_removal=%s index=%d" % [after["state"], after["index"]])
	if after["state"] != "cleared": fails += 1; lines.append("retargeted successor")
	# Kill + transform selected: ID persists, selection follows.
	var dead := [{"kind": "item", "label": "Urist corpse", "id": 21},
		{"kind": "creature", "label": "Urist", "id": 99}]
	if L.resolve(dead, {"kind": "creature", "id": 21})["index"] != 0:
		fails += 1; lines.append("death follow")
	var tf := [{"kind": "creature", "label": "werebeast", "id": 21}]
	if L.resolve(tf, {"kind": "creature", "id": 21})["state"] != "kept":
		fails += 1; lines.append("transform follow")
	# Negative: hidden identity must not separate duplicate rows.
	if L.collisions(stack) != ["granite boulder"]:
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
