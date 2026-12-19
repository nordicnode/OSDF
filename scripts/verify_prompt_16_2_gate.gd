extends SceneTree
## Prompt 16.2 gate PARTIAL: v nearest-creature selection restored.
## Interim metric d=max(|dx|,|dy|)+10|dz| (VRF-16.2-nearest-distance-metric),
## reach d<=20 (VRF-16.2-nearest-reach), ties ascending id wrap
## (VRF-16.2-tie-cycle-order), flash 100 graphical ticks 50/50 swapped
## (VRF-16.2-flash-marker-timing). Open rows: PARTIAL, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/inspection_modes.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(160162)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var cz: int = sim.world.surface_z
	# Beside (not on) creatures: nearest selected, never empty.
	var ties: Array = M.nearest_creatures(sim, cx + 1, cy, cz)
	lines.append("beside ties=%d first_id=%d" % [ties.size(), int(ties[0]["id"]) if not ties.is_empty() else -1])
	if ties.is_empty(): fails += 1; lines.append("empty beside creature")
	# Worked interim metric cases (pure distance function).
	var diag := {"id": 1, "x": cx + 3, "y": cy - 3, "z": cz}
	var straight := {"id": 2, "x": cx + 4, "y": cy, "z": cz}
	var above := {"id": 3, "x": cx, "y": cy, "z": cz + 1}
	var same9 := {"id": 4, "x": cx + 9, "y": cy, "z": cz}
	if M.distance(cx, cy, cz, diag) != 3: fails += 1; lines.append("diag d!=3")
	if M.distance(cx, cy, cz, straight) != 4: fails += 1; lines.append("straight d!=4")
	if M.distance(cx, cy, cz, above) != 10: fails += 1; lines.append("above d!=10")
	if not (M.distance(cx, cy, cz, same9) < M.distance(cx, cy, cz, above)):
		fails += 1; lines.append("dz1 should lose to same-z d9")
	# Reach boundary with staged creatures in a cleared sim list.
	var saved: Array = sim.creatures.duplicate()
	sim.creatures.clear()
	sim.creatures.append({"id": 9002, "x": cx + 20, "y": cy, "z": cz, "species": "dwarf", "name": "Far20"})
	sim.creatures.append({"id": 9001, "x": cx - 20, "y": cy, "z": cz, "species": "dwarf", "name": "Far20b"})
	# Reveal staged tiles so selection can see them.
	for sx in [cx + 20, cx - 20, cx + 21]:
		if sim.world.in_bounds(sx, cy, cz):
			sim.world.set_revealed(sx, cy, cz, true)
	var reach_ties: Array = M.nearest_creatures(sim, cx, cy, cz)
	lines.append("reach20 ties=%d" % reach_ties.size())
	if reach_ties.size() != 2: fails += 1; lines.append("d=20 not selectable/tie")
	elif int(reach_ties[0]["id"]) != 9001: fails += 1; lines.append("tie not lowest id first")
	# Tie cycle wraps ascending id regardless of list order.
	if reach_ties.size() == 2:
		var n1: Dictionary = M.cycle_tie(reach_ties, 9001)
		var n2: Dictionary = M.cycle_tie(reach_ties, int(n1["id"]))
		if int(n1["id"]) != 9002 or int(n2["id"]) != 9001:
			fails += 1; lines.append("tie cycle/wrap")
	sim.creatures.clear()
	sim.creatures.append({"id": 9003, "x": cx + 21, "y": cy, "z": cz, "species": "dwarf", "name": "Far21"})
	var far: Array = M.nearest_creatures(sim, cx, cy, cz)
	if not far.is_empty(): fails += 1; lines.append("d=21 selected")
	sim.creatures.clear()
	for cr in saved: sim.creatures.append(cr)
	# Flash marker samples: 0,49 normal; 50,99 swapped; 100 normal.
	var expect := {0: false, 49: false, 50: true, 99: true, 100: false}
	for t in expect:
		if M.flash_swapped(int(t)) != bool(expect[t]):
			fails += 1; lines.append("flash tick %d" % int(t))
	var cell_n: Dictionary = M.marker_cell(1, 7, 0, 0)
	var cell_s: Dictionary = M.marker_cell(1, 7, 0, 50)
	if int(cell_n["fg"]) != 7 or int(cell_s["fg"]) != 0 or int(cell_s["bg"]) != 7:
		fails += 1; lines.append("marker swap colours")
	# Persistence state carries selection + anchor.
	var ps: Dictionary = M.persistence_state({"view_unit_selected_id": 42, "view_anchor_x": 1, "view_anchor_y": 2, "view_anchor_z": 3, "view_anchor_valid": true})
	if int(ps["selected_id"]) != 42 or not bool(ps["anchor_valid"]):
		fails += 1; lines.append("persistence state")
	# Negative census + register rows once each.
	var src: String = FileAccess.get_file_as_string("res://scripts/inspection_modes.gd")
	for tok in ["empty_panel_rule", "hover_card", "portrait_panel", "click_to_inspect"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-16.2-nearest-distance-metric", "VRF-16.2-nearest-reach", "VRF-16.2-tie-cycle-order", "VRF-16.2-flash-marker-timing"]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_16_2_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
