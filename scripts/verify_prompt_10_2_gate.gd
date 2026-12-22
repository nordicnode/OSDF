extends SceneTree
func _init() -> void:
	var fails := 0
	var check := func(n: String, c: bool) -> void:
		if not c: fails += 1; print("FAIL ", n)
	check.call("title7", TitleEscIntro.title_rows(true).size() == 7 and TitleEscIntro.title_rows(true)[1] == "Start Playing")
	check.call("title6", TitleEscIntro.title_rows(false).size() == 6)
	check.call("about df", TitleEscIntro.TITLE_WITH_BOTH.has("About DF"))
	check.call("no legends", not TitleEscIntro.TITLE_WITH_BOTH.has("Legends"))
	check.call("esc siege", TitleEscIntro.esc_rows(true)[5] == "Succumb to the Invasion")
	check.call("esc header", TitleEscIntro.ESC_HEADER == "Dwarf Fortress Options")
	check.call("intro token", TitleEscIntro.INTRO_TOKEN.contains("INTRO"))
	print("PROMPT_10_2_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails)
	quit(fails)
