extends SceneTree
## Prompt 17.2 gate PARTIAL: rows/order/landings exact captures,
## unspotted exclusion, dead/missing liveness, register.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_rows.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	var K = load("res://scripts/list_shared_keys.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(170172)
	# Captured row forms.
	if M.status({"state": "Idle"}, 0) != "No Job": fails += 1; lines.append("No Job")
	if M.status_colour({}, 0) != "yellow": fails += 1; lines.append("No Job colour")
	if M.left_text({}, 1, "Stray Kitten", "") != "Stray Kitten (Tame)": fails += 1; lines.append("stray pet")
	if M.left_text({}, 1, "Stukos Uzolluslem", "Cat") != "Stukos Uzolluslem, Cat (Tame)": fails += 1; lines.append("named pet")
	if M.status({}, 1) != "Tame" or M.status_colour({}, 1) != "blue": fails += 1; lines.append("Tame blue")
	if M.status({"undead": true}, 2) != "Undead" or M.status_colour({"undead": true}, 2) != "grey": fails += 1; lines.append("Undead grey")
	if M.status({"deceased": true}, 3) != "Deceased" or M.status_colour({"deceased": true}, 3) != "magenta": fails += 1; lines.append("Deceased magenta")
	if M.status({"missing": true}, 3) != "Missing" or M.status_colour({"missing": true}, 3) != "grey": fails += 1; lines.append("Missing grey")
	if M.z_landing() != "view_units": fails += 1; lines.append("z landing")
	# Footer byte forms.
	var foot: Array[String] = []
	for f in M.FOOTER: foot.append("%s: %s" % [f[0], f[1]])
	var want := ["v: View Unit","z: Go to Unit","b: Go to Bld","m: Manager","x: Remove Worker","r: Set Job Repeat","j: View Job","s: Suspend Job","c: Cancel Job"]
	if foot != want: fails += 1; lines.append("footer " + ",".join(foot))
	# Dead/missing liveness captured: only m live.
	var dead := {"id": 1, "deceased": true, "alive": false}
	var a: Dictionary = K.availability(K.context(dead, {}))
	for k in K.KEYS:
		if bool(a[k]) != (k == "m"): fails += 1; lines.append("dead liveness " + k)
	# Unspotted exclusion (b-C24): ambusher hidden until spotted.
	var amb := {"id": 2, "species": "goblin", "faction": "invader", "role": "ambusher", "x": 1, "y": 1, "z": sim.world.surface_z}
	if M.visible_other(amb, true): fails += 1; lines.append("ambusher leaked")
	amb["spotted"] = true
	if not M.visible_other(amb, true): fails += 1; lines.append("spotted ambusher hidden")
	if M.visible_other({"id": 3}, false): fails += 1; lines.append("unrevealed leaked")
	# Arrival order preserved, re-sort changes no selection (16.2).
	var rows: Array = []
	for i in range(5): rows.append({"id": 10 + i, "species": "dwarf", "faction": "fortress"})
	var tab0: Array = S.units_for_tab(rows, [], 0, {})
	for i in range(5):
		if int(tab0[i]["id"]) != 10 + i: fails += 1; lines.append("arrival order")
	# Selection clamp dead-target, per-category.
	if M.resolve_selection({0: 99}, 0, 5) != 4: fails += 1; lines.append("clamp")
	if M.resolve_selection({0: 3, 1: 1}, 1, 5) != 1: fails += 1; lines.append("per-category")
	if M.resolve_selection({0: 3}, 0, 0) != 0: fails += 1; lines.append("empty")
	# Live units screen entries carry nine keys, no search/sort.
	var entries: Array = MenuSystem.get_screen_entries("units", sim, {"list_index": 0, "units_tab": 0})
	var keys: Array[String] = []
	for e in entries: keys.append(str(e.get("key", "")))
	for k in K.KEYS:
		if not keys.has(k): fails += 1; lines.append("missing key " + k)
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_rows.gd")
	for tok in ["search_box", "sort_units", "filter_box", "sortable", "hover_card"]:
		if src.contains(tok): fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in [M.VRF_OTHERS, M.VRF_VISITOR, M.VRF_SELECTION, M.VRF_BLAND]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_17_2_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
