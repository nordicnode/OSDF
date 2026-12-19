extends SceneTree
## Prompt 20.8 gate PARTIAL naming VRF-20.8-save-classes,
## VRF-20.8-class-patterns, VRF-20.8-corruption-behaviour.
## Genuine staged 2026-12-19: SAVE-1 truncated crashes,
## missing/case/suffix unlisted; SAVE-3..6 truncated and
## SAVE-3 missing load silently; SAVE-7 raw missing
## blocks modal; unknown/leading-zero listing unchanged.
## SAVE-2 corruption uncaptured: PARTIAL stands.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_folder_classes.gd")
	var Anatomy = load("res://scripts/save_folder_anatomy.gd")
	var Header = load("res://scripts/save_header_compat.gd")
	var Moment = load("res://scripts/save_load_screen_moment.gd")
	# Class table: 7 rows, patterns verbatim, counts printed.
	var want_patterns := ["world.sav/world.dat", "site-#.dat",
		"unit-#.dat", "feature-#-#.dat", "art_image-#.dat",
		"region_snapshot-#.dat", "raw/"]
	if O.CLASSES.size() != 7:
		fails += 1
		print("FAIL class count ", O.CLASSES.size())
	for i in mini(7, O.CLASSES.size()):
		if str(O.CLASSES[i]["id"]) != "SAVE-%d" % (i + 1) \
				or str(O.CLASSES[i]["pattern"]) \
					!= want_patterns[i]:
			fails += 1
			print("FAIL class row ", i, " ", O.CLASSES[i])
	var counts: Dictionary = O.counts()
	if str(counts["printed"]) != "6 + 1 = 7" \
			or str(counts["split_printed"]) != "1 + 2 + 4 = 7" \
			or int(counts["struck_admitted"]) != 0 \
			or int(counts["unknown_adopted"]) != 0:
		fails += 1
		print("FAIL counts ", counts)
	if str(O.status()["status"]) != "PARTIAL" \
			or O.status()["open_ids"].size() != 3:
		fails += 1
		print("FAIL status ", O.status())
	# Grammar: exact, case-sensitive, feature 2 fields only.
	var cases := {
		"world.sav": "SAVE-1", "world.dat": "SAVE-1",
		"site-431.dat": "SAVE-2", "unit-0.dat": "SAVE-3",
		"unit-1408.dat": "SAVE-3",
		"feature-1-5.dat": "SAVE-4",
		"art_image-4.dat": "SAVE-5",
		"region_snapshot-1050.dat": "SAVE-6",
		"raw": "SAVE-7", "raw/": "SAVE-7",
		"World.sav": "unknown", "world.sav.tmp": "unknown",
		"unit-x.dat": "unknown", "unit--1.dat": "unknown",
		"unit-1.dat.bak": "unknown",
		"feature-1.dat": "unknown",
		"feature-1-2-3.dat": "unknown",
		"fortress.json": "unknown", "history.json": "unknown",
		"settings.json": "unknown",
		"events-dfhack.log": "unknown", "": "unknown"}
	for k in cases:
		if O.classify(k) != cases[k]:
			fails += 1
			print("FAIL classify ", k, " ", O.classify(k))
	# Genuine census shape classifies with 0 unknown adopted.
	var genuine := ["world.sav", "raw", "events-dfhack.log"]
	for i in 190:
		genuine.append("unit-%d.dat" % i)
	for i in 106:
		genuine.append("region_snapshot-%d.dat" % (i + 1))
	for a in 5:
		for b in 5:
			genuine.append("feature-%d-%d.dat" % [a + 1, b + 1])
	for i in 5:
		genuine.append("art_image-%d.dat" % i)
	var ev: Dictionary = O.evaluate_folder(genuine)
	# Genuine fortress folder (no SAVE-2) loads; unknown
	# log ignored silently, adopted 0.
	if not ev["ok"] or ev["reports"].size() != 0 \
			or int(ev["adopted_unknown"]) != 0 \
			or not ("events-dfhack.log" in ev["unknown"]):
		fails += 1
		print("FAIL genuine census ", ev["outcome"],
			" ", ev.get("class", ""))
	# Truncate one member of each class, genuine split:
	# SAVE-1 crash, SAVE-2/SAVE-7 refuse, SAVE-3..6 skip.
	var full := ["world.sav", "site-431.dat", "unit-81.dat",
		"feature-1-1.dat", "art_image-0.dat",
		"region_snapshot-1.dat", "raw"]
	var clean: Dictionary = O.evaluate_folder(full)
	if not clean["ok"] or clean["reports"].size() != 0:
		fails += 1
		print("FAIL clean folder ", clean)
	var refusals := 0
	var skips := 0
	for member in full:
		var r: Dictionary = O.evaluate_folder(full, [member])
		var cls: String = O.classify(member)
		if cls in ["SAVE-1", "SAVE-2", "SAVE-7"]:
			refusals += 1
			if r["ok"] or int(r["partial_state"]) != 0:
				fails += 1
				print("FAIL refuse ", member, " ", r)
		else:
			skips += 1
			if not r["ok"] or r["reports"].size() != 0:
				fails += 1
				print("FAIL skip silent ", member, " ", r)
	if refusals != 3 or skips != 4:
		fails += 1
		print("FAIL split ", refusals, "/", skips)
	# Missing SAVE-1 refuses, never an empty world.
	var no_world: Dictionary = O.evaluate_folder(
		["site-1.dat", "raw"])
	if no_world["ok"] or str(no_world["class"]) != "SAVE-1":
		fails += 1
		print("FAIL missing world ", no_world)
	# Consumers cite SAVE IDs, no rival list, no struck class.
	var inv_ids := []
	for row in Anatomy.inventory_table():
		inv_ids.append(str(row.get("save_id", "")))
	if inv_ids != O.class_ids():
		fails += 1
		print("FAIL 20.3 inventory cites ", inv_ids)
	if Anatomy.classify("unit-3.dat") != "SAVE-3" \
			or Anatomy.classify("notes.txt") != "unknown":
		fails += 1
		print("FAIL 20.3 classify delegation")
	var tax_classes := {}
	for row in Header.corruption_taxonomy():
		tax_classes[str(row["class"])] = true
		if str(row["class"]) in ["fortress", "history",
				"settings"]:
			fails += 1
			print("FAIL struck class in taxonomy ", row)
	if tax_classes.size() != 7:
		fails += 1
		print("FAIL taxonomy columns ", tax_classes.keys())
	for save_id in O.class_ids():
		if not tax_classes.has(save_id):
			fails += 1
			print("FAIL taxonomy missing ", save_id)
	if Header.FILE_CLASSES.size() != 7:
		fails += 1
		print("FAIL 20.6 FILE_CLASSES ", Header.FILE_CLASSES)
	if not ("VRF-20.8-save-classes" in str(Moment.status())):
		fails += 1
		print("FAIL 20.5 status does not name VRF-20.8")
	# Register: 3 rows once each, owner/deadline/labels.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for vrf in ["VRF-20.8-save-classes",
			"VRF-20.8-class-patterns",
			"VRF-20.8-corruption-behaviour"]:
		if reg.count("ID: " + vrf) != 1:
			fails += 1
			print("FAIL register row count ", vrf, " ",
				reg.count("ID: " + vrf))
	if not ("OWNER: 20.8" in reg) \
			or not ("candidate" in reg):
		fails += 1
		print("FAIL register fields")
	print("verify_prompt_20_8_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails,
		" classes=7 split=1+2+4 refusals=", refusals,
		" skips=", skips)
	quit(1 if fails > 0 else 0)
