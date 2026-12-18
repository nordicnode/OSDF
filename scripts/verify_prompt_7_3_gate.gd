extends SceneTree
func _init() -> void:
	var fails := 0
	var chk := func(c: bool, m: String) -> void:
		if not c: fails += 1; print("FAIL ", m)
	chk.call(FollowMode.LOOK_KEY == "F" and FollowMode.UNITVIEW_KEY == "f", "pinned keys F/f")
	var menu := FileAccess.get_file_as_string("res://scripts/menu_system.gd")
	chk.call(menu.contains('"F", "Follow Unit", "follow_look_unit"'), "look F")
	chk.call(menu.contains('"f", "Follow Unit", "follow_view_unit"'), "v f same mechanism")
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	chk.call(not main_src.contains("Stopped following") and not main_src.contains("Scroll manually"), "no invented toast")
	chk.call(FollowMode.cancellation_table().size() == 7, "cancel table")
	chk.call(FollowMode.lifetime_table().size() == 6, "lifetime table")
	chk.call(FollowMode.target_end_rule().death.begins_with("clear"), "death clear no retarget")
	var cam := CameraState.new()
	cam.set_follow_target(42)
	chk.call(cam.is_following(), "following")
	cam.pan(1, 0, null)
	chk.call(not cam.is_following(), "scroll cancels no partial")
	cam.set_follow_target(42); cam.change_z(1, null)
	chk.call(not cam.is_following(), "z key cancels")
	cam.set_follow_target(42)
	var cam2 := CameraState.deserialize(cam.serialize(), null)
	chk.call(cam2.follow_target_id == 42, "save/load persist same target interim")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-7.3-follow-scope","VRF-7.3-cancellation-inputs","VRF-7.3-tab-announcement","VRF-7.3-lifetime","VRF-7.3-owner-after-deadline-1"]:
		chk.call(reg.count("ID: " + id) == 1, "register once " + id)
	print("PROMPT_7_3_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails)
	quit(1 if fails else 0)
