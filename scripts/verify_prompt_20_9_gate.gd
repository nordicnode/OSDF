extends SceneTree
## Prompt 20.9 gate PARTIAL naming VRF-20.9-fixture-save-root,
## VRF-20.9-fault-injection-containment, VRF-20.9-tree-hash-scope
## and D-20-mid-siege-reload, D-20.4-hauler, D-20.4-projectile,
## D-20.4-season-twin, D-21.1-esc-matrix, D-21.2-retire-legends,
## D-21.3-date-advance. Containment: player tree incl. config
## hash-identical across kill/copy-out/disk-full/truncation legs
## inside the fixture root. Negative controls: guard refuses player
## paths, hash detects synthetic-tree mutation naming the path.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_fixture_isolation.gd")
	# Register rows: 3 VRF once each, deadlines, interim labels.
	if O.VRF_ROWS.size() != 3:
		fails += 1
		print("FAIL vrf count ", O.VRF_ROWS.size())
	for r in O.VRF_ROWS:
		if str(r["owner"]) != "20.9" \
				or str(r["type"]) != "verify-decision" \
				or str(r["deadline"]) == "" \
				or not ("non-classic" in str(r["interim"])):
			fails += 1
			print("FAIL vrf row ", r["id"])
	# D-items: 7, named dischargers, none "later".
	if O.D_ITEMS.size() != 7:
		fails += 1
		print("FAIL d count ", O.D_ITEMS.size())
	for d in O.D_ITEMS:
		if str(d["discharger"]) in ["", "later", "none"] \
				or str(d["status"]) != "open":
			fails += 1
			print("FAIL d row ", d["id"])
	if str(O.status()["status"]) != "PARTIAL":
		fails += 1
		print("FAIL status not PARTIAL")
	# Guard negative controls: player paths refused, no write made.
	for p in ["user://save/region1/world.json",
			"user://fortress_save_v3.json",
			"user://data/init/init.txt",
			"res://data/save/region1/world.json",
			"user://fixtures/../save/region1/world.json"]:
		if O.guard_write(p)["ok"]:
			fails += 1
			print("FAIL guard allowed ", p)
	# Hash sensitivity control on a synthetic tree inside fixture root.
	var synth: String = O.FIXTURE_SAVE_ROOT + "/gate_synth_player"
	O.write_fixture_file(synth + "/region1/world.json", "alpha")
	O.write_fixture_file(synth + "/config/init.txt", "beta")
	var h1: Dictionary = O.tree_hash([synth])
	O.write_fixture_file(synth + "/config/init.txt", "beta2")
	var h2: Dictionary = O.tree_hash([synth])
	var diff: Array = O.hash_diff(h1, h2)
	if h1["hash"] == h2["hash"] or diff.size() != 1 \
			or not str(diff[0]).ends_with("config/init.txt"):
		fails += 1
		print("FAIL hash sensitivity ", diff)
	O.teardown(synth)
	# Real containment Check against the actual player tree (read-only
	# hashing; every fault target inside the fixture root).
	var run_dir: String = O.FIXTURE_SAVE_ROOT + "/gate_run"
	var res: Dictionary = O.run_containment_check(run_dir)
	if not res["ok"]:
		fails += 1
		print("FAIL containment ", res["failures"])
	for leg in res["legs"]:
		if not leg["ok"] or not leg["player_tree_identical"]:
			fails += 1
			print("FAIL leg ", leg)
	if DirAccess.dir_exists_absolute(run_dir):
		fails += 1
		print("FAIL teardown left fixture tree")
	if not res["normal_roots_clean"]["ok"]:
		fails += 1
		print("FAIL normal roots polluted")
	# Fixture saves never list in Start Playing: world list scans only
	# the player root, so a fixture region folder cannot appear.
	O.write_fixture_file(O.FIXTURE_SAVE_ROOT \
		+ "/gate_list/region_fixture/world.json", "{}")
	var store = load("res://scripts/world_save_store.gd").new()
	for folder in store.list_world_folders():
		if "fixture" in str(folder):
			fails += 1
			print("FAIL fixture listed ", folder)
	O.teardown(O.FIXTURE_SAVE_ROOT + "/gate_list")
	# Register file rows present exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in ["VRF-20.9-fixture-save-root",
			"VRF-20.9-fault-injection-containment",
			"VRF-20.9-tree-hash-scope",
			"D-20-mid-siege-reload", "D-20.4-hauler",
			"D-20.4-projectile", "D-20.4-season-twin",
			"D-21.1-esc-matrix", "D-21.2-retire-legends",
			"D-21.3-date-advance"]:
		if reg.count("ID: " + id) != 1:
			fails += 1
			print("FAIL register count ", id, " ",
				reg.count("ID: " + id))
	print("verify_prompt_20_9_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
