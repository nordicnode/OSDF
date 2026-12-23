extends SceneTree
func _init() -> void:
	var fails := 0
	var check := func(n: String, c: bool) -> void:
		if not c: fails += 1; print("FAIL ", n)
	check.call("title xor", TitleEscIntro.title_rows(true).size() == 6 and not TitleEscIntro.title_rows(true).has("Start Playing") and TitleEscIntro.title_rows(false, false).size() == 5)
	check.call("continue xor start", TitleEscIntro.title_rows(true)[0] == "Continue Playing" and TitleEscIntro.title_rows(false, true)[0] == "Start Playing")
	check.call("no legends title", not TitleEscIntro.title_rows(true).has("Legends"))
	check.call("mode no active", StartPlayingFlow.mode_labels("") == ["Dwarf Fortress","Adventurer","Legends"])
	check.call("legends absent active", not StartPlayingFlow.mode_labels("fortress").has("Legends") and not StartPlayingFlow.mode_labels("adventurer").has("Legends"))
	var modes = WorldSaveStore.get_world_modes({"active_mode":"fortress"})
	check.call("live modes no legends", modes.size() == 2)
	check.call("esc world", StartPlayingFlow.esc_destination("title_world_list") == "title")
	check.call("esc mode", StartPlayingFlow.esc_destination("title_mode_select") == "title")
	check.call("destruction refused", StartPlayingFlow.DESTRUCTION_REFUSED)
	check.call("transitions", StartPlayingFlow.TRANSITIONS.size() == 5)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-10.3-deadline-self-1","VRF-10.3-start-gating","VRF-10.3-active-destruction","VRF-10.3-copy-folder-legends","VRF-10.3-music-transitions"]:
		check.call("reg "+id, reg.count("ID: "+id) == 1)
	print("PROMPT_10_3_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails)
	quit(fails)
