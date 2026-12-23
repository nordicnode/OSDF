extends SceneTree
## Prompt 20.27 gate PARTIAL: copied and restored
## save folders fork world identity. 5 routes,
## 6 reference classes, 30 cells, 2 impossible,
## 3 hazards repaired, fork markers differ, references
## resolve only in their own fork, restored allocator
## epoch-bumped. Cited owners never re-owned. Interim
## rows behind the 1 open verification row; PARTIAL,
## no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/save_fork_identity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 5 or int(c["references"]) != 6 \
			or int(c["cells"]) != 30 \
			or int(c["impossible"]) != 2 \
			or int(c["hazards"]) != 3 \
			or int(c["hazards_repaired"]) != 3 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["forking_routes"]) != 3 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var routes := ["manual_folder_copy",
		"autobackup_restore", "autosave_load",
		"imported_save_folder", "folder_rename_load"]
	for route in routes:
		var r: Dictionary = M.row(route)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.27-save-fork-identity"] \
				or str(r["identity_key"]).is_empty() \
				or str(r["heir_rule"]).is_empty() \
				or str(r["fork_marker"]).is_empty() \
				or str(r["allocator_state"]).is_empty() \
				or str(r["binding_two_forks"]).is_empty() \
				or str(r["world_list"]).is_empty() \
				or str(r["feedback"]).is_empty():
			fails += 1; lines.append("row " + route)
		for reference in ["macro", "movie", "note",
				"export", "bug_report",
				"second_fortress"]:
			var cell: Dictionary = M.cell(route,
				reference)
			if cell.is_empty() \
					or str(cell["reason"]).is_empty() \
					or str(cell["fate"]).is_empty():
				fails += 1
				lines.append("cell %s %s"
					% [route, reference])
	if bool(M.cell("autosave_load",
			"second_fortress")["possible"]) \
			or bool(M.cell("folder_rename_load",
				"second_fortress")["possible"]) \
			or not bool(M.cell("manual_folder_copy",
				"second_fortress")["possible"]) \
			or not bool(M.cell("autobackup_restore",
				"export")["possible"]) \
			or str(M.cell("manual_folder_copy",
				"export")["fate"]) != "tombstone" \
			or str(M.cell("manual_folder_copy",
				"bug_report")["fate"]) \
				!= "drop with notice" \
			or str(M.cell("autosave_load",
				"note")["fate"]) != "follow":
		fails += 1; lines.append("impossible cells and fates")
	if not M.row("shadow_route").is_empty() \
			or not M.cell("manual_folder_copy",
				"shadow_reference").is_empty():
		fails += 1; lines.append("shadow row or cell exists")
	# Actions ruled per actor, never 1 blanket flag.
	if not bool(M.action_allowed("manual_folder_copy",
			"copy_save", "player")["granted"]) \
			or bool(M.action_allowed("manual_folder_copy",
				"copy_save", "observer")["granted"]) \
			or bool(M.action_allowed("autosave_load",
				"restore_backup", "player")["granted"]) \
			or not bool(M.action_allowed("autosave_load",
				"observe_forks", "observer")["granted"]):
		fails += 1; lines.append("action matrix")
	# Fixture: stage a world, copy it, diverge both
	# copies by renaming, killing and minting, with
	# identical names in both forks as negative controls.
	var o = M.new()
	var created: Dictionary = o.create_world(
		"world7", "region7", "The Example World", 100)
	var source := str(created["instance"])
	var dwarf: Dictionary = o.mint_entity(source,
		"unit", "Urist")
	var artifact: Dictionary = o.mint_entity(source,
		"artifact", "The Example Blade")
	if int(dwarf["entity_id"]) != 100 \
			or int(artifact["entity_id"]) != 101:
		fails += 1; lines.append("seed minting")
	var snapshot: Dictionary = o.snapshot_save(source)
	var copied: Dictionary = o.fork_save(source,
		"region7-copy", "manual_folder_copy")
	var copy := str(copied["instance"])
	if str(copied["standing"]) != "fork_minted" \
			or copy == source \
			or int(copied["epoch"]) != 1 \
			or int(copied["allocator_next"]) != 102 \
			or copy not in str(copied["world_list_row"]):
		fails += 1; lines.append("copy fork %s" % str(copied))
	# Diverge: rename in source only, kill in copy
	# only, mint the same name in both forks. Both
	# mints take numeric ID 102; markers and epochs
	# must keep the printed references apart.
	o.rename_entity(source, 100, "Urist the Founder")
	o.kill_entity(copy, 100)
	var mint_source: Dictionary = o.mint_entity(
		source, "unit", "Twin")
	var mint_copy: Dictionary = o.mint_entity(
		copy, "unit", "Twin")
	if int(mint_source["entity_id"]) != 102 \
			or int(mint_copy["entity_id"]) != 102 \
			or str(mint_source["reference"]) \
				== str(mint_copy["reference"]):
		fails += 1; lines.append("reissued ID distinction")
	# Exports from each fork carry different markers
	# and resolve only at home.
	var export_source: Dictionary = o.export_reference(
		source, "export", 102)
	var export_copy: Dictionary = o.export_reference(
		copy, "macro", 102)
	if str(export_source["reference"]) \
			== str(export_copy["reference"]) \
			or str(o.resolve_reference(
				str(export_source["reference"]),
				source)["standing"]) != "resolved" \
			or str(o.resolve_reference(
				str(export_copy["reference"]),
				copy)["standing"]) != "resolved" \
			or str(o.resolve_reference(
				str(export_source["reference"]),
				copy)["standing"]) != "fork_ambiguous" \
			or str(o.resolve_reference(
				str(export_copy["reference"]),
				source)["standing"]) != "fork_ambiguous":
		fails += 1; lines.append("fork resolution")
	# Identical name never rescues a cross-fork
	# reference, and the killed original tombstones
	# in the copy while living renamed in the source.
	var dead: Dictionary = o.export_reference(
		copy, "note", 100)
	var alive: Dictionary = o.export_reference(
		source, "note", 100)
	if str(dead["standing"]) != "tombstone" \
			or str(alive["standing"]) != "exported" \
			or str(alive["name"]) != "Urist the Founder":
		fails += 1; lines.append("diverged entities")
	# Restore an older backup: allocator rewinds to
	# the backup value, epoch bumps past every epoch
	# used, and abandoned-fork references never merge.
	var backup: Dictionary = o.restore_snapshot(
		snapshot, "region7-00102-01-01")
	var restored := str(backup["instance"])
	if int(backup["epoch"]) != 2 \
			or int(backup["allocator_next"]) != 102 \
			or str(o.resolve_reference(
				str(export_copy["reference"]),
				restored)["standing"]) \
				!= "fork_ambiguous":
		fails += 1; lines.append("backup restore %s" % str(backup))
	var remint: Dictionary = o.mint_entity(restored,
		"unit", "Twin")
	if int(remint["entity_id"]) != 102 \
			or str(remint["reference"]) \
			== str(mint_source["reference"]) \
			or str(remint["reference"]) \
				== str(mint_copy["reference"]):
		fails += 1; lines.append("restore remint distinction")
	# Autosave load and rename follow identity: same
	# marker, same allocator, world name unchanged.
	var autosaved: Dictionary = o.continue_save(
		source, "region7", "autosave_load")
	var renamed: Dictionary = o.continue_save(
		source, "my-fort", "folder_rename_load")
	if str(autosaved["instance"]) != source \
			or str(renamed["instance"]) != source \
			or str(renamed["world_name"]) \
				!= "The Example World" \
			or int(renamed["epoch"]) != 0:
		fails += 1; lines.append("continuing routes")
	# External copy detection: a second folder claiming
	# the source marker forks on load; an unmarked
	# copy is undetectable and prints legacy ambiguous.
	var detected: Dictionary = o.detect_external_copy(
		source, "region7-sneaky-copy")
	var unmarked: Dictionary = o.detect_external_copy(
		"", "mystery-folder")
	if str(detected["standing"]) != "fork_minted" \
			or str(detected["instance"]) == source \
			or str(unmarked["standing"]) \
				!= "undetectable_unmarked_copy" \
			or str(o.resolve_reference("unit/100",
				source)["standing"]) \
				!= "legacy_ambiguous":
		fails += 1; lines.append("external copy detection")
	# Refusals by name: unknown fork, wrong route kind,
	# unknown reference class and absent entity.
	if str(o.fork_save("shadow", "x",
			"manual_folder_copy")["standing"]) \
			!= "rejected_unknown_fork" \
			or str(o.fork_save(source, "x",
				"autosave_load")["standing"]) \
			!= "rejected_not_forking_route" \
			or str(o.continue_save(source, "x",
				"manual_folder_copy")["standing"]) \
			!= "rejected_not_continuing_route" \
			or str(o.export_reference(source, "shadow",
				100)["standing"]) \
			!= "rejected_unknown_reference" \
			or str(o.export_reference(source, "note",
				999)["standing"]) != "absent":
		fails += 1; lines.append("refusals")
	# Observation and display suppression change nothing.
	var seen: Dictionary = o.observe_forks()
	var hidden: Dictionary = o.observe_forks(true)
	var seen2: Dictionary = o.observe_forks()
	if int(seen["fork_count"]) != 4 \
			or not (hidden["rows"] as Array).is_empty() \
			or str(seen2["rows"]) != str(seen["rows"]):
		fails += 1; lines.append("observe suppression %s" % str(seen))
	# Clone carries forks, source untouched.
	var cloned: Dictionary = o.clone_identity()
	cloned["copy"].fork_save(source, "clone-only",
		"imported_save_folder")
	if str(cloned["standing"]) \
			!= "cloned_identity_carried" \
			or int(o.observe_forks()["fork_count"]) != 4 \
			or int(cloned["copy"].observe_forks() \
				["fork_count"]) != 5:
		fails += 1; lines.append("clone identity")
	# Later route row: full tuple accepted, incomplete
	# and rival-vocabulary rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed identity row"
	var rival: Dictionary = tuple.duplicate(true)
	rival["fate"] = "rival fate"
	if str(o.add_route_row("later_route", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_route_row("later_route",
				tuple).get("standing", "")) \
			!= "rejected_duplicate_route" \
			or str(o.add_route_row("thin_route", {}).get(
				"standing", "")) \
			!= "rejected_incomplete_tuple" \
			or str(o.add_route_row("rival_route",
				rival).get("standing", "")) \
			!= "rejected_rival_vocabulary":
		fails += 1; lines.append("later route rows")
	# Neighbour preserved: save budget measurement 20.26.
	if not load(
			"res://scripts/save_budget_measurement.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.26 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.27-save-fork-identity") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.27-save-fork-identity"))
	if reg.count("ID: VRF-20.26-save-budget-measurement") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.26-save-budget-measurement"))
	if fails == 0:
		print("Prompt 20.27 gate PASS PARTIAL fails=0 routes=5 references=6 cells=30 impossible=2 hazards_repaired=3 fork_markers=differ")
	else:
		print("Prompt 20.27 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
