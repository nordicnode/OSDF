extends SceneTree
func _init() -> void:
	var fails := 0
	var chk := func(c: bool, m: String) -> void:
		if not c: fails += 1; print("FAIL ", m)
	var rows := HotkeySlots.printed_table()
	chk.call(rows.size() == 16, "16 rows")
	chk.call(rows[0].key == "F1" and rows[8].key == "Shift+F1" and rows[15].key == "Shift+F8", "labels pinned ref42")
	chk.call(rows[1].default_name == "Hotkey 2", "unnamed Hotkey N pinned ref42")
	var fresh := HotkeySlots.fresh_slots(7, Vector3i(10, 11, 12))
	chk.call(fresh[0].is_set and fresh[0].mode == "zoom" and fresh[0].z == 12, "F1 wagon interim")
	chk.call(not fresh[1].is_set and fresh[1].state == "empty", "empty distinguishable")
	var cam := CameraState.new()
	cam.bookmarks.assign(fresh)
	cam.x = 0; cam.y = 0; cam.z = 0
	chk.call(cam.jump_to_bookmark(0, null) and cam.x == 10 and cam.z == 12, "jump xyz")
	chk.call(not cam.jump_to_bookmark(1, null), "unnamed no-op interim")
	cam.x = 3; cam.y = 4; cam.z = 5
	cam.save_bookmark(10)
	chk.call(cam.bookmarks[10].x == 3 and cam.bookmarks[10].z == 5, "z zoom-here view origin interim")
	cam.rename_bookmark(10, "Cavern")
	chk.call(cam.bookmarks[10].name == "Cavern" and cam.bookmarks[10].x == 3, "rename no move")
	cam.rename_bookmark(10, "")
	chk.call(cam.bookmarks[10].name == "Cavern", "empty rename keeps previous")
	cam.rename_bookmark(10, "A".repeat(40))
	chk.call(str(cam.bookmarks[10].name).length() == 32, "rename max32 7.4")
	cam.set_follow_bookmark(2, 42, "Urist")
	chk.call(cam.jump_to_bookmark(2, null) and cam.follow_target_id == 42, "follow slot ref54")
	var ser := cam.serialize()
	var cam2 := CameraState.deserialize(ser, null)
	chk.call(cam2.bookmarks[10].name == cam.bookmarks[10].name and cam2.bookmarks[2].mode == "follow", "save/load preserve")
	var bad := {"bookmarks": [{"name":"Far","x":9999,"y":0,"z":0,"is_set":true,"state":"set","mode":"zoom","site_id":7}]}
	# no world: range unknown, validate explicitly
	var v := HotkeySlots.validate(bad.bookmarks, 7, 100, 100, 20)
	chk.call(v[0].state == "invalidated" and not v[0].is_set and v[0].x == 9999, "out-of-range invalidated never clamp")
	var v2 := HotkeySlots.validate(fresh, 99, 100, 100, 20)
	chk.call(v2[0].state == "invalidated", "different site reject")
	for tr in ["save_load","retire","unretire","abandon"]:
		chk.call(HotkeySlots.apply_transition(fresh, tr, 7, Vector3i.ZERO)[0].x == 10, "preserve " + tr)
	for tr in ["reclaim","new_fortress"]:
		var r := HotkeySlots.apply_transition(cam.bookmarks, tr, 8, Vector3i(1,2,3))
		chk.call(r[10].state == "empty" and r[0].x == 1, "reset " + tr)
	for tr in ["adventure","legends"]:
		var r2 := HotkeySlots.apply_transition(cam.bookmarks, tr, 8, Vector3i.ZERO)
		chk.call(not r2[0].is_set, "no read " + tr)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-7.2-default-names","VRF-7.2-hotkey-scope","VRF-7.2-unnamed-press","VRF-7.2-zoom-here-origin","VRF-7.2-follow-form"]:
		chk.call(reg.count("ID: " + id) == 1, "register once " + id)
	print("PROMPT_7_2_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails)
	quit(1 if fails else 0)
