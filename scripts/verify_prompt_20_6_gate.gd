extends SceneTree
## Prompt 20.6 gate PARTIAL naming VRF-20.6-compat-matrix,
## VRF-20.6-raw-snapshot-source, VRF-20.6-migration-transaction and
## VRF-60.31-445.2-corruption-version (owner Prompt 445.2, deadline
## before Prompt 445.2 is implemented, interim default this
## prompt's printed rows, labelled unpinned). Fault matrix inside
## Prompt 20.9's fixture root only; sibling + shared-config hashes
## byte-identical across every failed load; retry fails identically.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_header_compat.gd")
	var Iso = load("res://scripts/save_fixture_isolation.gd")
	# Printed tables: matrix 6, taxonomy 35 (5 faults x 7 SAVE
	# classes cited from Prompt 20.8), source rows by name.
	if O.compatibility_matrix().size() != 6:
		fails += 1
		print("FAIL matrix size")
	if O.corruption_taxonomy().size() != 35:
		fails += 1
		print("FAIL taxonomy size ", O.corruption_taxonomy().size())
	for row in O.corruption_taxonomy():
		var want := "ignore_by_20.5_boundary" \
			if str(row["fault"]) in ["extra", "foreign"] \
			else ("crash_or_unlisted_naming_folder_and_class" \
				if str(row["class"]) == "SAVE-1" \
				else ("refuse_load_naming_folder_and_class" \
					if str(row["class"]) == "SAVE-2" \
					else ("refuse_missing_raw_naming_folder_and_class" \
						if str(row["class"]) == "SAVE-7" \
						else "skip_silent_naming_folder_and_class")))
		if str(row["ruling"]) != want:
			fails += 1
			print("FAIL taxonomy cell ", row)
	if str(O.status()["status"]) != "PARTIAL":
		fails += 1
		print("FAIL status")
	# Seeded save fixture: one file per class + raw snapshot.
	var root: String = Iso.FIXTURE_SAVE_ROOT + "/gate_20_6"
	Iso.teardown(root)
	var class_files := {
		"SAVE-1": {"world.sav": "{\"seed\":1337,\"tick\":500}"},
		"SAVE-2": {"site-431.dat": "{\"sites\":[1,2]}"},
		"SAVE-3": {"unit-81.dat": "{\"id\":81}"},
		"SAVE-4": {"feature-1-1.dat": "{\"f\":1}"},
		"SAVE-5": {"art_image-0.dat": "{\"a\":0}"},
		"SAVE-6": {"region_snapshot-1.dat": "{\"y\":1053}"},
	}
	var raw_files := {
		"creature_standard.txt": "[OBJECT:CREATURE]\n[CREATURE:DWARF]",
		"plant_standard.txt": "[OBJECT:PLANT]\n[PLANT:PLUMP_HELMET]",
	}
	var src_rows: Array = O.raw_source_table(raw_files)
	if src_rows.size() != 2 \
			or str(src_rows[0]["source_on_load"]) != "save_snapshot":
		fails += 1
		print("FAIL raw source table")
	var header: Dictionary = O.build_header("region_fixture",
		"fortress", class_files, raw_files)
	header["unknown_future_field"] = {"keep": [1, 2, 3]}
	for field in ["save_format_version", "minimum_load_version",
			"writing_game_version", "world_identity", "active_mode",
			"raw_snapshot_identity", "manifest"]:
		if not header.has(field):
			fails += 1
			print("FAIL header field ", field)
	var save_dir := root + "/region_fixture"
	var sibling := root + "/region_sibling"
	var shared := root + "/shared_config"
	_write_save(Iso, save_dir, header, class_files, raw_files)
	Iso.write_fixture_file(sibling + "/world.json", "sibling-bytes")
	Iso.write_fixture_file(shared + "/init.txt", "shared-bytes")
	var good: Dictionary = O.validate_folder(save_dir)
	if not good["ok"] or str(good["verdict"]) != "load":
		fails += 1
		print("FAIL clean load ", good)
	# Foreign file coexists, ignored (genuine-folder behaviour).
	Iso.write_fixture_file(save_dir + "/events-foreign.log", "log")
	if not O.validate_folder(save_dir)["ok"]:
		fails += 1
		print("FAIL foreign file not ignored")
	# Fault matrix: each fault on a fresh copy; siblings hashed.
	var faults := [
		["truncate_world", "truncated", "SAVE-1"],
		["delete_site", "missing", "SAVE-2"],
		["flip_unit", "bit_flipped", "SAVE-3"],
		["version_newer", "newer", "header"],
		["version_older_below", "older_below_minimum", "header"],
		["header_removed", "header_missing_or_unreadable", "header"],
		["header_garbage", "header_missing_or_unreadable", "header"],
		["raw_deleted", "missing", "SAVE-7"],
		["raw_corrupt", "raw_snapshot_mismatch", "SAVE-7"],
		["raw_truncated", "truncated", "SAVE-7"],
	]
	for fault in faults:
		var dir := root + "/case_" + str(fault[0])
		_write_save(Iso, dir, header, class_files, raw_files)
		_apply_fault(Iso, dir, str(fault[0]), header)
		var before: Dictionary = Iso.tree_hash([sibling, shared])
		var res: Dictionary = O.validate_folder(dir)
		var retry: Dictionary = O.validate_folder(dir)
		var after: Dictionary = Iso.tree_hash([sibling, shared])
		if res["ok"] or str(res["cell"]) != str(fault[1]) \
				or str(res["class"]) != str(fault[2]) \
				or not (str(fault[0]) in str(res["error"])) \
				and not (dir.get_file() in str(res["error"])):
			fails += 1
			print("FAIL fault ", fault[0], " ", res)
		if retry["ok"] or str(retry["cell"]) != str(res["cell"]):
			fails += 1
			print("FAIL retry differs ", fault[0])
		if before["hash"] != after["hash"]:
			fails += 1
			print("FAIL sibling/shared changed ", fault[0])
	# Installed raws edited: definitions still follow snapshot.
	var installed := raw_files.duplicate()
	installed["creature_standard.txt"] = "[CREATURE:EDITED]"
	if O.raw_snapshot_id(installed) == str(header["raw_snapshot_identity"]):
		fails += 1
		print("FAIL installed edit invisible to identity")
	if not O.validate_folder(save_dir)["ok"]:
		fails += 1
		print("FAIL snapshot load after installed edit")
	# Migration transaction: crash phases, idempotence, unknown
	# fields preserved, downgrade refused, no mixed folder loadable.
	var mig := root + "/case_migrate"
	_write_save(Iso, mig, header, class_files, raw_files)
	var crash1: Dictionary = O.migrate_header(mig, 2, "staging")
	var rec1: Dictionary = O.commit_migration(mig)
	if crash1["ok"] or str(rec1["verdict"]) != "recovered_original" \
			or not O.validate_folder(mig)["ok"]:
		fails += 1
		print("FAIL crash-at-staging recovery ", crash1, rec1)
	var crash2: Dictionary = O.migrate_header(mig, 2, "marker")
	var rec2: Dictionary = O.commit_migration(mig)
	var after_mig = JSON.parse_string(FileAccess.get_file_as_string(
		mig + "/header.json"))
	if crash2["ok"] or str(rec2["verdict"]) != "migrated" \
			or int(after_mig["save_format_version"]) != 2 \
			or int(after_mig["migrated_from"]) != 1 \
			or (after_mig["unknown_future_field"]["keep"] as Array).size() != 3:
		fails += 1
		print("FAIL crash-at-marker roll-forward ", crash2, rec2)
	var again: Dictionary = O.migrate_header(mig, 2)
	var after_again = JSON.parse_string(FileAccess.get_file_as_string(
		mig + "/header.json"))
	if not again["ok"] or str(again["verdict"]) != "no_op" \
			or JSON.stringify(after_again) != JSON.stringify(after_mig):
		fails += 1
		print("FAIL second migration not no-op")
	if O.migrate_header(mig, 1)["ok"]:
		fails += 1
		print("FAIL downgrade allowed")
	# Register rows exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in ["VRF-20.6-compat-matrix", "VRF-20.6-raw-snapshot-source",
			"VRF-20.6-migration-transaction",
			"VRF-60.31-445.2-corruption-version"]:
		if reg.count("ID: " + id) != 1:
			fails += 1
			print("FAIL register count ", id)
	Iso.teardown(root)
	print("verify_prompt_20_6_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)

func _write_save(Iso, dir: String, header: Dictionary,
		class_files: Dictionary, raw_files: Dictionary) -> void:
	Iso.write_fixture_file(dir + "/header.json", JSON.stringify(header))
	for cls in class_files:
		for fname in class_files[cls]:
			Iso.write_fixture_file(dir + "/" + str(fname),
				str(class_files[cls][fname]))
	for fname in raw_files:
		Iso.write_fixture_file(dir + "/raw/objects/" + str(fname),
			str(raw_files[fname]))

func _apply_fault(Iso, dir: String, fault: String,
		header: Dictionary) -> void:
	match fault:
		"truncate_world":
			Iso.write_fixture_file(dir + "/world.sav", "{\"seed\":")
		"delete_site":
			DirAccess.remove_absolute(dir + "/site-431.dat")
		"flip_unit":
			Iso.write_fixture_file(dir + "/unit-81.dat",
				"{\"id\":82}")
		"version_newer", "version_older_below":
			var h: Dictionary = header.duplicate(true)
			h["save_format_version"] = 99 if fault == "version_newer" else 0
			Iso.write_fixture_file(dir + "/header.json",
				JSON.stringify(h))
		"header_removed":
			DirAccess.remove_absolute(dir + "/header.json")
		"header_garbage":
			Iso.write_fixture_file(dir + "/header.json", "not json{")
		"raw_deleted":
			DirAccess.remove_absolute(
				dir + "/raw/objects/plant_standard.txt")
		"raw_corrupt":
			Iso.write_fixture_file(
				dir + "/raw/objects/creature_standard.txt",
				"[OBJECT:CREATURE]\n[CREATURE:DWARX]")
		"raw_truncated":
			Iso.write_fixture_file(
				dir + "/raw/objects/plant_standard.txt", "[OBJECT:PL")
