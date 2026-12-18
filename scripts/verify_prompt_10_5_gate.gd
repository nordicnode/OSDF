extends SceneTree
const T = preload("res://scripts/title_esc_strings.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(n: String, c: bool) -> void:
		if not c: fails.append(n)
	check.call("counts 6/8/7/6/1", T.counts() == {"title":6,"esc_fortress":8,"esc_adventure":7,"about":6,"version":1})
	check.call("title order", T.TITLE_ROWS[0] == "Create New World!" and T.TITLE_ROWS[5] == "Quit")
	check.call("no legends/continue title", not T.TITLE_ROWS.has("Legends") and not T.TITLE_ROWS.has("Continue Playing"))
	check.call("esc lower-case your", T.ESC_FORTRESS[3] == "Abandon your fortress" and T.ESC_FORTRESS[4] == "Retire your fortress")
	check.call("adventure no abandon", not T.ESC_ADVENTURE.has("Abandon your fortress") and T.ESC_ADVENTURE[3] == "Retire your adventurer")
	check.call("about placeholder absent", not " ".join(T.ABOUT_LINES).contains("not yet transcribed"))
	check.call("version both places", T.VERSION_STRING == "Version 0.47.05" and T.ABOUT_LINES[1] == T.VERSION_STRING)
	check.call("longest title 42 fits 80 left19", T.width_of(T.TITLE_ROWS[1]) == 41 and T.centred_left(80, T.TITLE_ROWS[1]) == 19)
	check.call("centred formula 200", T.centred_left(200, T.TITLE_ROWS[1]) == 79)
	check.call("all fit 80", T.TITLE_ROWS.all(func(s): return T.fits(80, s)))
	check.call("suffix clips first", T.render_suffixed("Music", ": ON extra long suffix here", 12) == "Music: ON ex")
	check.call("time frozen in-game", T.time_snapshot(100, "1st Granite")["clock"] == "in-game")
	check.call("failure destinations", T.FAILURE_ROWS["save_failed"]["destination"] == "back_to_game" and T.FAILURE_ROWS["continue_vanished"]["destination"] == "title")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-10.5-title-labels","VRF-10.5-esc-fortress","VRF-10.5-esc-adventure","VRF-10.5-about-lines","VRF-10.5-version-string","VRF-10.5-arena-entry-interim","VRF-10.5-string-budgets","VRF-10.5-esc-row-suffixes","VRF-10.5-title-esc-time-rows","VRF-10.5-esc-failure-rows"]:
		check.call("register once " + id, reg.count("ID: " + id + "\n") == 1)
	if fails.is_empty(): print("PROMPT_10_5_GATE PASS PARTIAL carried=302 discharged=0")
	else: print("PROMPT_10_5_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
