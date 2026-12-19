extends SceneTree
## Prompt 17.11 gate PARTIAL VERIFY-32.10-deadlist-exits open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var E = load("res://scripts/dead_missing_exits.gd")
	if not E.validate().is_empty():
		fails += 1; lines.append("validate " + str(E.validate()))
	# Census complete: every state x trigger printed, cleanup named.
	for s in E.STATES:
		for t in E.TRIGGERS:
			var r: Dictionary = E.row(s, t)
			if r.is_empty() or r["cleanup"].size() != E.REF_CLASSES.size():
				fails += 1; lines.append("census " + s + "|" + t)
	# Seeded drives from the Check, refs attached.
	var refs := {"squad_id": 3, "labours": {"mining": true},
		"relationships": [7], "burial_id": 9, "memorial_id": 0,
		"owned_items": [11], "room_id": 5, "jobs_targeting": [21]}
	# missing -> found alive: row removed, per-reference restore.
	var rows: Array = [{"id": 1, "listed_state": "missing"}]
	var res: Dictionary = E.apply_transition(rows, 1, "found_alive", refs)
	if not res["ok"] or rows.size() != 0 or refs["squad_id"] != 3 \
			or refs["labours"].is_empty() or refs["burial_id"] != 0 \
			or not refs["jobs_targeting"].is_empty():
		fails += 1; lines.append("found_alive " + str(res) + str(refs))
	# missing -> corpse: converts in place, refs released.
	rows = [{"id": 2, "listed_state": "missing"}]
	res = E.apply_transition(rows, 2, "corpse_found", refs)
	if not res["ok"] or rows.size() != 1 \
			or rows[0]["listed_state"] != "dead_unburied" \
			or refs["squad_id"] != 0 or not refs["labours"].is_empty() \
			or refs["room_id"] != 0:
		fails += 1; lines.append("corpse_found " + str(res))
	# dead -> ghost -> laid to rest: single row throughout.
	res = E.apply_transition(rows, 2, "ghost_manifested", refs)
	if not res["ok"] or rows.size() != 1 or rows[0]["listed_state"] != "ghost":
		fails += 1; lines.append("ghost " + str(res))
	res = E.apply_transition(rows, 2, "ghost_laid_rest", refs)
	if not res["ok"] or rows.size() != 1 \
			or rows[0]["listed_state"] != "memorialised":
		fails += 1; lines.append("laid_rest " + str(res))
	# dead -> undead converts, never duplicates.
	rows = [{"id": 3, "listed_state": "dead_buried"}]
	res = E.apply_transition(rows, 3, "raised_undead", refs)
	if not res["ok"] or E.count_rows(rows, 3) != 1 \
			or rows[0]["listed_state"] != "undead":
		fails += 1; lines.append("undead " + str(res))
	# Final removal tombstones; resurrection refused.
	res = E.apply_transition(rows, 3, "final_removal", refs)
	if not res["ok"] or rows.size() != 0:
		fails += 1; lines.append("final_removal " + str(res))
	rows.append({"id": 3, "listed_state": "missing"})
	res = E.apply_transition(rows, 3, "corpse_found", refs)
	if res["ok"]:
		fails += 1; lines.append("tombstone resurrected")
	# Duplicate terminal rows are a defect, refused.
	rows = [{"id": 4, "listed_state": "missing"},
		{"id": 4, "listed_state": "ghost"}]
	if E.apply_transition(rows, 4, "corpse_found", refs)["ok"]:
		fails += 1; lines.append("duplicate rows accepted")
	# Inapplicable refused, zoom ends at final removal.
	if E.row("dead_buried", "found_alive")["fate"] != "inapplicable":
		fails += 1; lines.append("buried found_alive")
	if E.row("ghost", "final_removal")["zoom_target"] != "none":
		fails += 1; lines.append("zoom after removal")
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/dead_missing_exits.gd")
	for tok in ["hover_card", "private_exit", "wholesale_restore()"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: " + E.VRF) != 1:
		fails += 1; lines.append("register once")
	print("verify_prompt_17_11_gate %s fails=%d VERIFY-32.10-deadlist-exits open" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
