extends SceneTree
## Prompt 20.28 gate PARTIAL: loaded aid rebinding.
## 6 aid classes, 7 target states, 42 cells,
## 6 impossible, 3 hazards repaired, namesakes never
## inherit an aid, search re-runs as a query, tile
## aids keep coordinates. Cited owners never
## re-owned. Interim rows behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/loaded_aid_rebinding.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 6 or int(c["states"]) != 7 \
			or int(c["cells"]) != 42 \
			or int(c["impossible"]) != 6 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for aid in ["selection", "note", "hotkey",
			"search", "unread_flag", "patrol_route"]:
		var r: Dictionary = M.row(aid)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.28-loaded-aid-rebinding"] \
				or str(r["identity_key"]).is_empty() \
				or str(r["heir_rule"]).is_empty() \
				or str(r["stored_key"]).is_empty() \
				or str(r["load_validation"]).is_empty() \
				or str(r["fork_presentation"]).is_empty() \
				or str(r["feedback"]).is_empty() \
				or str(r["marker"]).is_empty():
			fails += 1; lines.append("row " + aid)
		for state in ["present_unchanged", "renamed",
				"transformed", "dead", "culled",
				"never_minted",
				"namesake_replacement"]:
			var cell: Dictionary = M.cell(aid, state)
			if cell.is_empty() \
					or str(cell["reason"]).is_empty() \
					or str(cell["fate"]).is_empty():
				fails += 1
				lines.append("cell %s %s"
					% [aid, state])
	if bool(M.cell("note", "dead")["possible"]) \
			or bool(M.cell("note", "culled")["possible"]) \
			or bool(M.cell("note",
				"never_minted")["possible"]) \
			or bool(M.cell("unread_flag",
				"transformed")["possible"]) \
			or bool(M.cell("patrol_route",
				"dead")["possible"]) \
			or bool(M.cell("patrol_route",
				"transformed")["possible"]) \
			or str(M.cell("selection",
				"namesake_replacement")["fate"]) \
				!= "drop with notice" \
			or str(M.cell("search", "dead")["fate"]) \
				!= "re-point" \
			or str(M.cell("note",
				"namesake_replacement")["fate"]) \
				!= "follow" \
			or str(M.cell("unread_flag", "dead")["fate"]) \
				!= "follow":
		fails += 1; lines.append("impossible cells and fates")
	if not M.row("shadow_aid").is_empty() \
			or not M.cell("selection",
				"shadow_state").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	# Name rebinding is granted to nobody; position
	# rebinding only where coordinates are identity.
	if bool(M.action_allowed("selection",
				"rebind_by_name", "game")["granted"]) \
			or bool(M.action_allowed("search",
				"rebind_by_name", "game")["granted"]) \
			or bool(M.action_allowed("selection",
				"rebind_by_position",
				"game")["granted"]) \
			or not bool(M.action_allowed("note",
				"rebind_by_position",
				"game")["granted"]) \
			or not bool(M.action_allowed("search",
				"rerun_query", "player")["granted"]) \
			or bool(M.action_allowed("selection",
				"validate_on_load",
				"observer")["granted"]) \
			or not bool(M.action_allowed("selection",
				"observe_aids",
				"observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture: aids stored against a newer fork,
	# loaded into an older fork where targets are
	# renamed, dead, culled, never minted and replaced
	# by namesakes in turn. No aid lands on a namesake.
	var o = M.new()
	o.create_save("fork-older", 100, 100)
	# Older fork entities: 10 renamed survivor,
	# 11 dead, 12 culled (absent), 13 never minted
	# here but a same-name namesake sits at 99,
	# 14 same ID but reissued under epoch 1.
	o.add_entity("fork-older", 10, "unit",
		"Urist the Founder", 0, true)
	o.add_entity("fork-older", 11, "unit",
		"Doren", 0, false)
	o.add_entity("fork-older", 99, "unit",
		"Same Name", 0, true)
	o.add_entity("fork-older", 14, "unit",
		"Reissued", 1, true)
	o.add_entity("fork-older", 20, "item",
		"iron sword", 0, true)
	o.add_report("fork-older", 5, "fork-older",
		"Urist the Founder")
	o.add_report("fork-older", 6, "fork-older",
		"Doren")
	o.add_note_point("fork-older", 1, "gate", 10, 10)
	o.add_note_point("fork-older", 3, "gate", 30, 30)
	var stored := [
		{"aid": "selection", "label": "sel-renamed",
			"entity_id": 10, "entity_class": "unit",
			"epoch": 0},
		{"aid": "selection", "label": "sel-dead",
			"entity_id": 11, "entity_class": "unit",
			"epoch": 0},
		{"aid": "selection", "label": "sel-culled",
			"entity_id": 12, "entity_class": "unit",
			"epoch": 0},
		{"aid": "selection", "label": "sel-namesake",
			"entity_id": 13, "entity_class": "unit",
			"epoch": 0},
		{"aid": "selection", "label": "sel-reissued",
			"entity_id": 14, "entity_class": "unit",
			"epoch": 0},
		{"aid": "note", "label": "note-gate",
			"x": 10, "y": 10},
		{"aid": "note", "label": "note-oob",
			"x": 500, "y": 10},
		{"aid": "hotkey", "label": "hk-zoom",
			"mode": "zoom", "x": 20, "y": 20},
		{"aid": "hotkey", "label": "hk-follow-dead",
			"mode": "follow", "entity_id": 11,
			"entity_class": "unit", "epoch": 0},
		{"aid": "search", "label": "search-sword",
			"query": "sword",
			"stored_result_ids": [777]},
		{"aid": "search", "label": "search-absent",
			"query": "adamantine",
			"stored_result_ids": [20]},
		{"aid": "unread_flag", "label": "flag-live",
			"report_id": 5,
			"minted_in_fork": "fork-older"},
		{"aid": "unread_flag", "label": "flag-other-fork",
			"report_id": 6,
			"minted_in_fork": "fork-newer"},
		{"aid": "unread_flag", "label": "flag-absent",
			"report_id": 7,
			"minted_in_fork": "fork-newer"},
		{"aid": "patrol_route", "label": "route-gate",
			"waypoint_note_ids": [1, 2]},
		{"aid": "patrol_route", "label": "route-gone",
			"waypoint_note_ids": [2]},
	]
	for aid in stored:
		if str(o.store_aid(aid)["standing"]) \
				!= "aid_stored":
			fails += 1
			lines.append("store %s" % str(aid))
	var loaded: Dictionary = o.validate_on_load(
		"fork-older")
	if str(loaded["standing"]) \
			!= "validated_on_load" \
			or not bool(loaded[
				"validated_before_presentation"]):
		fails += 1; lines.append("load validation")
	var by_label := {}
	for result in loaded["results"]:
		by_label[str(result["label"])] = result
	var expect := {
		"sel-renamed": "live",
		"sel-dead": "tombstone",
		"sel-culled": "dropped_with_notice",
		"sel-namesake": "dropped_with_notice",
		"sel-reissued": "dropped_with_notice",
		"note-gate": "kept_at_coordinates",
		"note-oob": "dropped_with_notice",
		"hk-zoom": "kept_at_coordinates",
		"hk-follow-dead": "tombstone",
		"search-sword": "rerun_query",
		"search-absent": "rerun_query",
		"flag-live": "live",
		"flag-other-fork": "dropped_with_notice",
		"flag-absent": "dropped_with_notice",
		"route-gate": "route_kept",
		"route-gone": "dropped_with_notice",
	}
	for label in expect.keys():
		var result: Dictionary = by_label.get(label, {})
		if str(result.get("standing", "")) \
				!= str(expect[label]):
			fails += 1
			lines.append("result %s %s"
				% [label, str(result)])
		# Every drop carries its notice; no silent drop.
		if str(expect[label]) \
				== "dropped_with_notice" \
				and str(result.get("notice", "")) \
					.is_empty():
			fails += 1
			lines.append("silent drop " + label)
	# Namesake at 99 was never bound by any aid, and
	# dropped aids are not presented live.
	for result in loaded["results"]:
		if int(result.get("bound_id", -1)) == 99:
			fails += 1; lines.append("namesake bound")
	if int(loaded["presented_live"]) != 7:
		fails += 1
		lines.append("presented %s"
			% str(loaded["presented_live"]))
	# Search re-ran in the loaded fork: stored result
	# 777 never restored, absent query prints empty.
	var sword: Dictionary = by_label["search-sword"]
	var absent: Dictionary = by_label["search-absent"]
	if sword["result_ids"] != [20] \
			or bool(sword["stored_results_restored"]) \
			or not (absent["result_ids"] as Array) \
				.is_empty():
		fails += 1; lines.append("search rerun")
	# Route shortened to the surviving waypoint only;
	# same-name note 3 was not adopted for waypoint 2.
	var route: Dictionary = by_label["route-gate"]
	if route["kept_waypoints"] != [1] \
			or route["dropped_waypoints"] != [2] \
			or not bool(route["stale_marker"]):
		fails += 1; lines.append("route shortening")
	# Tile aid never binds its occupant.
	if bool(by_label["note-gate"]["occupant_bound"]):
		fails += 1; lines.append("note occupant bound")
	# Refusals by name: unknown aid, incomplete keys,
	# name-only entity aid, unknown save.
	if str(o.store_aid({"aid": "shadow"})["standing"]) \
			!= "rejected_unknown_aid" \
			or str(o.store_aid({"aid": "selection",
				"label": "name-only",
				"name": "Same Name"})["standing"]) \
				!= "rejected_incomplete_key" \
			or str(o.store_aid({"aid": "search",
				"query": ""})["standing"]) \
				!= "rejected_incomplete_key" \
			or str(o.validate_on_load(
				"shadow")["standing"]) \
				!= "rejected_unknown_save":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change
	# nothing.
	var seen: Dictionary = o.observe_aids()
	var hidden: Dictionary = o.observe_aids(true)
	var seen2: Dictionary = o.observe_aids()
	if int(seen["presented_live"]) != 7 \
			or not (hidden["rows"] as Array).is_empty() \
			or str(seen2["rows"]) != str(seen["rows"]) \
			or int(seen["stored_aids"]) != 16:
		fails += 1
		lines.append("observe suppression %s"
			% str(seen))
	# Clone carries aids, source untouched.
	var cloned: Dictionary = o.clone_rebinding()
	cloned["copy"].store_aid({"aid": "search",
		"label": "clone-only", "query": "gate"})
	if str(cloned["standing"]) \
			!= "cloned_rebinding_carried" \
			or int(o.observe_aids()["stored_aids"]) \
				!= 16 \
			or int(cloned["copy"].observe_aids()[
				"stored_aids"]) != 17:
		fails += 1; lines.append("clone rebinding")
	# Later aid row: full tuple accepted, incomplete
	# and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed identity row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["fate"] = "rival fate"
	if str(o.add_aid_row("later_aid", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_aid_row("later_aid",
				tuple).get("standing", "")) \
				!= "rejected_duplicate_aid" \
			or str(o.add_aid_row("thin_aid", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_aid_row("rival_aid",
				rival).get("standing", "")) \
				!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later aid rows")
	# Neighbour preserved: save fork identity 20.27.
	if not load(
			"res://scripts/save_fork_identity.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.27 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.28-loaded-aid-rebinding") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
			"ID: VRF-20.28-loaded-aid-rebinding"))
	if reg.count("ID: VRF-20.27-save-fork-identity") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.27-save-fork-identity"))
	if fails == 0:
		print("Prompt 20.28 gate PASS PARTIAL fails=0 aids=6 states=7 cells=42 impossible=6 hazards_repaired=3 namesakes=never_bound")
	else:
		print("Prompt 20.28 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
