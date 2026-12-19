extends SceneTree

## Prompt 20.5 gate PARTIAL. Mechanical self-test only, not
## a genuine staged match: interim moment texts exact,
## autosave ordering, pause/camera restore, loaded-folder
## target, foreign files ignored, failed save leaves prior
## save intact, forbidden surfaces absent.

func _remove_tree(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var e := dir.get_next()
	while not e.is_empty():
		var child := path + "/" + e
		if dir.current_is_dir():
			_remove_tree(child)
		else:
			DirAccess.remove_absolute(child)
		e = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/save_load_screen_moment.gd")
	var Store = load("res://scripts/world_save_store.gd")
	if str(O.status()["status"]) != "PARTIAL" \
			or O.behaviour_table().size() != 4 \
			or O.census().size() != 4 + 3 + 12 + 7:
		fails += 1
		print("FAIL tables ", O.census().size())
	var want := {"saving": "Saving game...", "loading": "Loading game...",
		"autosave": "Saving game...", "disk_full": "Disk full."}
	for k in want:
		if O.moment_text(k) != want[k]:
			fails += 1
			print("FAIL text ", k, " ", O.moment_text(k))
	for b in O.behaviour_table():
		if int(b["row"]) != 0 or int(b["col"]) != 0 \
				or str(b["fg"]) != "white" or str(b["bg"]) != "black" \
				or str(b["progress"]) != "none" \
				or str(b["input"]) != "swallowed_no_echo_no_queue":
			fails += 1
			print("FAIL behaviour ", b)
	# Autosave ordering announcement -> freeze -> pause.
	if not bool(O.autosave_order(
			["announcement", "freeze", "pause_per_autosave_pause"], true)["ok"]) \
			or not bool(O.autosave_order(["announcement", "freeze"], false)["ok"]) \
			or bool(O.autosave_order(["freeze", "announcement"], false)["ok"]) \
			or bool(O.autosave_order(["announcement", "freeze"], true)["ok"]):
		fails += 1
		print("FAIL autosave order")
	if O.FIRING_DATES["SEASONAL"].size() != 4 \
			or O.FIRING_DATES["YEARLY"] != ["1 Granite"] \
			or not O.FIRING_DATES.has("NONE") \
			or O.FIRING_DATES.has("SEMIANNUAL"):
		fails += 1
		print("FAIL firing dates")
	# Pause/camera restore exact, both pause states.
	for paused in [true, false]:
		var r: Dictionary = O.restore_after_save({"paused": paused,
			"cam_x": 40, "cam_y": 31, "cam_z": 14, "arrangement": 2})
		if bool(r["paused"]) != paused or int(r["cam_x"]) != 40 \
				or int(r["cam_y"]) != 31 or int(r["cam_z"]) != 14:
			fails += 1
			print("FAIL restore ", r)
	# Loaded autosave folder is the manual save target.
	var t: Dictionary = O.manual_save_target("region1-251-1-1")
	if str(t["folder"]) != "region1-251-1-1" \
			or str(t["indicator"]) != "none" \
			or str(t["register"]) != "28.10-loaded-autosave-overwrite":
		fails += 1
		print("FAIL target ", t)
	if str(O.load_list_disambiguation()["by"]) != "folder_name_only":
		fails += 1
		print("FAIL disambiguation")
	# Foreign-file boundary classes.
	if O.classify_extra_file("dfhack.init") != "ignored_foreign" \
			or O.classify_extra_file("notes.txt") != "ignored_foreign" \
			or O.classify_extra_file("world.sav.tmp") != "corrupting_residual" \
			or O.classify_extra_file("save.partial") != "corrupting_residual":
		fails += 1
		print("FAIL classify")
	# Isolated store: foreign file ignored on load; failed
	# (disk-full) save leaves previous save intact.
	var root := "/tmp/osdf-205-gate"
	_remove_tree(root)
	DirAccess.make_dir_recursive_absolute(root)
	var store = Store.new()
	store.save_root_override = root
	var rec := {"folder": "region1", "world_name": "Gateworld",
		"fortress_name": "Gatefort", "start_year": 251}
	var res: Dictionary = store.save_world_checked("region1", rec)
	if not bool(res.get("ok", false)):
		fails += 1
		print("FAIL initial save ", res)
	var f := FileAccess.open(root + "/region1/dfhack.init", FileAccess.WRITE)
	f.store_string("foreign")
	f.close()
	var loaded: Dictionary = store.load_world("region1")
	if str(loaded.get("fortress_name", "")) != "Gatefort":
		fails += 1
		print("FAIL foreign load ", loaded.keys())
	store.debug_force_write_error = "Disk full: no space left"
	var bad: Dictionary = store.save_world_checked("region1",
		{"folder": "region1", "fortress_name": "Clobbered"})
	store.debug_force_write_error = ""
	var after: Dictionary = store.load_world("region1")
	if bool(bad.get("ok", true)) \
			or str(after.get("fortress_name", "")) != "Gatefort":
		fails += 1
		print("FAIL disk-full intact ", bad, after.get("fortress_name", ""))
	_remove_tree(root)
	print("PROMPT20.5 ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
