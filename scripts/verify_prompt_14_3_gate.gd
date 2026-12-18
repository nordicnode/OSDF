extends SceneTree
## Prompt 14.3 gate: 13 phases / 169 derived pairs, worked hazards
## three ways (uninterrupted, save/load straddle, different gfx cap)
## identical hashes + announcement order, pausing announcements queue
## in phase order, negative-space token census, register rows.
## PARTIAL while VRF-14.3-* open, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/phase_visibility_matrix.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	if M.phase_count() != 13 or M.matrix().size() != 169:
		fails += 1; lines.append("phase/matrix count")
	# Derivation spot checks against 14.1 rules + queued overrides.
	var spots := [[5, 4, "same-tick"], [2, 4, "next-tick"], [7, 7, "same-tick"],
		[5, 9, "next-tick"], [13, 9, "same-tick"], [6, 9, "next-tick"],
		[8, 7, "same-tick"], [3, 7, "next-tick"], [1, 12, "queued"],
		[1, 1, "queued"], [12, 4, "same-tick"], [4, 12, "next-tick"]]
	for s in spots:
		if M.visibility(int(s[0]), int(s[1])) != str(s[2]):
			fails += 1; lines.append("visibility %s" % str(s))
	var counts: Dictionary = M.matrix_counts()
	# Positional: writer<=reader 91 same, 78 next; queued overrides:
	# (1,12)(2,12)(3,12) from next, (1,1) from same.
	if int(counts["same-tick"]) != 90 or int(counts["next-tick"]) != 75 \
			or int(counts["queued"]) != 4:
		fails += 1; lines.append("counts %s" % str(counts))
	lines.append("matrix 13 phases 169 pairs derived: same=90 next=75 queued=4 (exceptions listed with apply points)")
	# Worked hazards present with outcomes.
	for id in ["death-mid-tick", "mechanism-visibility", "cave-in",
			"fluid-creature", "fire-temperature"]:
		var h: Dictionary = M.hazard(id)
		if h.is_empty() or (h["outcomes"] as Dictionary).is_empty():
			fails += 1; lines.append("hazard " + id)
	lines.append("5 worked hazards specified: death, mechanisms, cave-in, fluid/creature, fire/temperature")
	# Scenes three ways: identical hash + announcement order.
	for scene in ["death", "bridge", "cavein", "fluid-vacated", "fire-stockpile"]:
		var a: Dictionary = M.run_scene(scene, 1337, 50, false)
		var b: Dictionary = M.run_scene(scene, 1337, 50, true)
		var c: Dictionary = M.run_scene(scene, 1337, 20, false)
		if int(a["hash"]) != int(b["hash"]) or int(a["hash"]) != int(c["hash"]):
			fails += 1; lines.append("scene hash " + scene)
		if a["announcements"] != b["announcements"] \
				or a["announcements"] != c["announcements"]:
			fails += 1; lines.append("scene announcements " + scene)
		# Negative control: different seed must change hash.
		var d: Dictionary = M.run_scene(scene, 4242, 50, false)
		if int(d["hash"]) == int(a["hash"]):
			fails += 1; lines.append("scene seed control " + scene)
		# Pausing announcements in phase order despite enqueue order.
		if a["pause_order"] != ["pause-a", "pause-b"]:
			fails += 1; lines.append("pause order " + scene)
	lines.append("5 hazard scenes x3 ways (plain/save-straddle/gfx20) identical hashes+announcement order; seed negative control differs")
	# Matrix-matching outcomes.
	var death: Dictionary = M.run_scene("death", 1, 50, false)["state"]
	if str(death["item_seen_by_hauling"]) != "same-tick" \
			or int(death["reassignment_tick"]) != 1 \
			or bool(death["corpse_valid_target"]):
		fails += 1; lines.append("death outcomes")
	var bridge: Dictionary = M.run_scene("bridge", 1, 50, false)["state"]
	if str(bridge["pathing_visibility"]) != "next-tick":
		fails += 1; lines.append("bridge outcomes")
	lines.append("scene outcomes match matrix entries (death claim next-tick/item same-tick; bridge pathing next-tick)")
	# Negative-space census: no v50 overlay/toast tokens in owner/register.
	var owner := FileAccess.get_file_as_string(
		"res://scripts/phase_visibility_matrix.gd")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for tok in ["performance_overlay", "toast"]:
		if owner.contains(tok) or reg.contains(tok):
			fails += 1; lines.append("forbidden token " + tok)
	lines.append("negative census: performance_overlay/toast absent from owner+register (screen census in screenshot evidence)")
	for id in M.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register count " + id)
	lines.append("register rows=%d, 8 VRF-14.3 once each, PARTIAL open" % reg.count("\nID:"))
	for l in lines:
		print(l)
	print("PROMPT 14.3 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails > 0 else 0)
