extends SceneTree
const AnnouncementTemplates = preload("res://scripts/announcement_templates.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(name: String, cond: bool) -> void:
		if not cond: fails.append(name)
	# verbatim table + denominator
	var d := AnnouncementTemplates.string_denominator()
	check.call("k=27 shares sum", int(d["k"]) == 27 and int(d["n_min"]) == 27 and int(d["n_max"]) == 338)
	check.call("arrivals verbatim", AnnouncementTemplates.TEMPLATES["arrivals"][0] == "Some migrants have arrived.")
	check.call("death verbatim", AnnouncementTemplates.TEMPLATES["death"][1] == "<name> has been found dead.")
	check.call("mood verbatim", AnnouncementTemplates.TEMPLATES["mood"][0] == "<name> is taken by a fey mood!")
	check.call("weather verbatim", AnnouncementTemplates.TEMPLATES["weather"][0] == "It has started raining.")
	# slot failure: deleted/wrong-type/metachar
	var r1 := AnnouncementTemplates.render("<name> has died.", {})
	check.call("deleted fallback no placeholder", r1["text"] == "Someone has died." and r1["defect"])
	var r2 := AnnouncementTemplates.render("<name> has died.", {"name": 42})
	check.call("wrong type fallback", r2["text"] == "Someone has died.")
	var r3 := AnnouncementTemplates.render("<name> has died.", {"name": "<name> {x} %s"})
	check.call("metachar literal", r3["text"] == "<name> {x} %s has died.")
	# absent optional deletes separator
	var r4 := AnnouncementTemplates.render("A caravan from <civ> has arrived.", {}, ["civ"])
	check.call("absent no dangling", r4["text"] == "A caravan has arrived.")
	# numeric cap + huge count narrow exact surviving string
	check.call("count cap", AnnouncementTemplates.format_count(999999) == "9999+")
	check.call("count bare", AnnouncementTemplates.format_count(1) == "1")
	var narrow := AnnouncementTemplates.bottom_line("<name> has died.", {"name": "A".repeat(60)}, 20)
	check.call("narrow exact", narrow == "A".repeat(9) + "> has died." and narrow.length() == 20)
	var tmpl_only := AnnouncementTemplates.bottom_line("The fortress has attracted no migrants this season.", {}, 10)
	check.call("template-only overflow", tmpl_only == "The fortr>" and tmpl_only.length() == 10)
	check.call("budget1 marker", AnnouncementTemplates.bottom_line("<name> has died.", {"name": "Bob"}, 1) == ">")
	# long name 80 hard budget, 1 row, suffix survives
	var long_line := AnnouncementTemplates.bottom_line("<name> has died.", {"name": "B".repeat(100)}, 80)
	check.call("80 exact suffix", long_line.length() == 80 and long_line.ends_with("> has died."))
	# stored form rename + missing slot migration
	var s := AnnouncementTemplates.store("death:0", {"name": 7}, {"name": "Urist"}, 100)
	check.call("stored rename rule", AnnouncementTemplates.render_stored(s)["text"] == "Urist has died.")
	var s2 := AnnouncementTemplates.store("death:0", {}, {}, 100)
	check.call("missing slot default", AnnouncementTemplates.render_stored(s2)["text"] == "Someone has died.")
	# time slots floor/inclusive boundary
	check.call("duration boundary", AnnouncementTemplates.duration_days(0, 1200) == 1 and AnnouncementTemplates.duration_days(0, 1199) == 0)
	# wet/dry replace only where applicable
	check.call("wet replaces", AnnouncementTemplates.season_line(true, true, "Spring has arrived.") == "The wet season has arrived.")
	check.call("ordinary elsewhere", AnnouncementTemplates.season_line(false, true, "Spring has arrived.") == "Spring has arrived.")
	# register rows once each
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-12.22-arrivals","VRF-12.22-seasons-weather","VRF-12.22-death","VRF-12.22-mood","VRF-12.22-slot-grammar","VRF-12.22-string-register","VRF-12.22-slot-truncation","VRF-12.22-template-time-slots","VRF-12.22-template-variants","VRF-12.22-stored-form","VRF-12.22-width-budget","VRF-12.22-slot-failure"]:
		check.call("register once " + id, reg.count("ID: " + id + "\n") == 1)
	check.call("carried 267", reg.count("\nID: VRF-") + (1 if reg.begins_with("ID:") else 0) >= 267)
	if fails.is_empty():
		print("PROMPT_12_22_GATE PASS PARTIAL carried=267 discharged=0")
	else:
		print("PROMPT_12_22_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
