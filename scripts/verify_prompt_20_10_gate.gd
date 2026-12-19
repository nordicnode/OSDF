extends SceneTree
## Prompt 20.10 gate PARTIAL naming
## VRF-20.10-save-load-budgets. Self-test: fixture records at
## 14.13 exact B/C counts measured through the shipped encode
## path under 20.9 isolation; not a live mature-fort staging
## and not a genuine-DF staged match. Times report-only off
## the 14.13 reference profile; size ceilings asserted.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_load_budgets.gd")
	var PB = load("res://scripts/performance_budgets.gd")
	var Iso = load("res://scripts/save_fixture_isolation.gd")
	# Budget table complete: B/C both forms, exact ceilings.
	var rows: Array = O.budget_table()
	if rows.size() != 5:
		fails += 1
		print("FAIL table rows ", rows.size())
	var want := {
		"B/compressed": [2.0, 2000.0, 2000.0, 120, 60, 20000],
		"B/uncompressed": [4.0, 2000.0, 2000.0, 120, 60, 20000],
		"C/compressed": [4.0, 5000.0, 5000.0, 200, 100, 50000],
		"C/uncompressed": [8.0, 5000.0, 5000.0, 200, 100, 50000],
	}
	var seen := {}
	for r in rows:
		var key := str(r["scene"]) + "/" + str(r["form"])
		seen[key] = r
		if r["scene"] == "D":
			if not r["report_only"] \
					or int(r["item_stacks"]) != 75000:
				fails += 1
				print("FAIL D report-only row ", r)
			continue
		var w: Array = want[key]
		if float(r["size_mb_ceiling"]) != float(w[0]) \
				or float(r["save_ms_ceiling"]) != float(w[1]) \
				or float(r["load_ms_ceiling"]) != float(w[2]) \
				or int(r["citizens"]) != int(w[3]) \
				or int(r["animals"]) != int(w[4]) \
				or int(r["item_stacks"]) != int(w[5]) \
				or r["report_only"]:
			fails += 1
			print("FAIL budget row ", key, " ", r)
	for key in want:
		if not seen.has(key):
			fails += 1
			print("FAIL missing cell ", key)
	# Definitions pin measurement bounds.
	var defs: Dictionary = O.DEFINITIONS
	if not ("compression time is inside save time"
			in str(defs["save_time"])) \
			or not ("1000000" in str(defs["size"])) \
			or not ("autosave_hitch" in str(defs["autosave_hitch"])):
		fails += 1
		print("FAIL definitions ", defs)
	if str(O.status()["status"]) != "PARTIAL" \
			or O.status()["open_ids"].size() != 1:
		fails += 1
		print("FAIL status ", O.status())
	# Isolation: player tree hash before, fixture dir inside root.
	var before: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	var dir: String = Iso.FIXTURE_SAVE_ROOT + "/prompt_20_10"
	var results := {}
	for scene in ["B", "C"]:
		for compressed in [true, false]:
			var m: Dictionary = O.measure(scene, compressed, dir)
			results[scene + "/" + str(m["form"])] = m
			print("measure scene %s %s size %.3f MB (ceiling %.1f) save %.1f ms (ceiling %.0f) load %.1f ms (ceiling %.0f) hash %s" % [
				scene, m["form"], float(m["size_mb"]),
				float(m["size_mb_ceiling"]),
				float(m["save_ms"]),
				float(m["save_ms_ceiling"]),
				float(m["load_ms"]),
				float(m["load_ms_ceiling"]),
				"identical" if m["hash_identical"]
				else "DIFFERENT"])
			if not m["ok"] or not m["hash_identical"] \
					or not m["size_within"] \
					or float(m["save_ms"]) <= 0.0 \
					or float(m["load_ms"]) <= 0.0:
				fails += 1
				print("FAIL measure ", scene, " ", m["form"])
	# Compressed smaller; both forms load to identical hash.
	for scene in ["B", "C"]:
		var comp: Dictionary = results[scene + "/compressed"]
		var plain: Dictionary = results[scene + "/uncompressed"]
		if int(comp["size_bytes"]) >= int(plain["size_bytes"]) \
				or str(comp["post_hash"]) \
				!= str(plain["post_hash"]):
			fails += 1
			print("FAIL compression leg ", scene)
	# Autosave spike leg, scene C season boundary.
	var leg: Dictionary = O.autosave_leg(dir)
	print("autosave ", leg["spike_line"],
		" ceiling ", leg["hitch_ceiling_ms"],
		" ms boundary tick ", leg["boundary_tick"])
	if not leg["ok"] or not leg["hash_unchanged"] \
			or not (str(leg["spike_line"]) in str(leg["report"])) \
			or int(leg["boundary_tick"]) != 100800:
		fails += 1
		print("FAIL autosave leg")
	if not ("autosave_hitch" in PB.SPIKES):
		fails += 1
		print("FAIL 14.13 spike line missing")
	# Cleanup + isolation proof.
	var td: Dictionary = Iso.teardown(dir)
	var after: Dictionary = Iso.tree_hash(Iso.PLAYER_HASH_SCOPE)
	var diff: Array = Iso.hash_diff(before, after)
	var free: Dictionary = Iso.normal_roots_fixture_free()
	if not td.get("ok", false) or not diff.is_empty() \
			or not free.get("ok", false):
		fails += 1
		print("FAIL isolation teardown=", td, " diff=", diff,
			" free=", free)
	# Register row once, owner/deadline/labels.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.10-save-load-budgets") != 1 \
			or not ("OWNER: 20.10" in reg) \
			or not ("before Prompt 21 is implemented" in reg):
		fails += 1
		print("FAIL register row")
	print("verify_prompt_20_10_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails,
		" cells=4 D=report-only autosave_spike_ms=",
		"%.1f" % float(leg["spike_ms"]))
	quit(1 if fails > 0 else 0)
