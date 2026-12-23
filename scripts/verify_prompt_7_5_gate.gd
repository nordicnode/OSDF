extends SceneTree
func _init() -> void:
	var fails := 0
	var chk := func(c: bool, m: String) -> void:
		if not c: fails += 1; print("FAIL ", m)
	chk.call(HotkeysScreen.TITLE == "", "no title pinned ref42")
	chk.call(HotkeysScreen.SLOT_COUNT == 16, "16 slots")
	chk.call(HotkeysScreen.key_label(0) == "F1" and HotkeysScreen.key_label(7) == "F8", "F1-F8")
	chk.call(HotkeysScreen.key_label(8) == "Shift+F1" and HotkeysScreen.key_label(15) == "Shift+F8", "Shift+F1-F8")
	chk.call(HotkeysScreen.display_name("", 1) == "Hotkey 2", "unnamed never blank")
	chk.call(HotkeysScreen.display_name("Gate", 0) == "Gate", "named whole")
	chk.call(HotkeysScreen.display_name("A".repeat(32), 0).length() == HotkeysScreen.NAME_WIDTH, "over-long hard-truncate no ellipsis")
	chk.call(HotkeysScreen.mode_label(true) == "Zoom" and HotkeysScreen.mode_label(false) == "None", "Zoom/None")
	chk.call(HotkeysScreen.FOOTER == ["c: Clear", "n: Change Name", "z: Zoom Here", "ESC: Back"], "footer exact ref42")
	chk.call(HotkeysScreen.INDICATOR == "" and HotkeysScreen.SEARCH == "", "indicator/search none")
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	chk.call(not rend.contains("Camera Bookmarks"), "invented overlay title gone")
	chk.call(rend.contains("HotkeysScreen"), "renderer cites owner")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-7.5-title","VRF-7.5-layout","VRF-7.5-key-label-form","VRF-7.5-name-field","VRF-7.5-unnamed-row","VRF-7.5-footer"]:
		chk.call(reg.count("ID: " + id) == 1, "register once " + id)
	print("PROMPT_7_5_GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
