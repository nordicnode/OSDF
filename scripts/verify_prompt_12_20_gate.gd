extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var check := func(name: String, cond: bool) -> void:
		if not cond: fails.append(name)
	# populated frame anchors 80x25
	var entries := [
		{"id": 1, "seq": 1, "tick": 10, "date_str": "1st Granite, 251", "text": "Spring has arrived.", "color_slot": 7},
		{"id": 2, "seq": 2, "tick": 20, "date_str": "28th Obsidian, 251", "text": "A vile force of darkness has arrived!", "color_slot": 12},
	]
	var f := AnnouncementsChrome.frame(entries, 80, 25)
	var rows: Array = f["rows"]
	check.call("header row0 col0", str(rows[0]).begins_with("Announcements"))
	check.call("footer exact", str(rows[24]).begins_with("+/-: Scroll  Enter: Zoom to location  Esc: Done"))
	check.call("indicator 2/2", str(rows[24]).ends_with("2/2"))
	check.call("oldest top date col2", str(rows[2]).substr(2, 22).strip_edges() == "1st Granite, 251")
	check.call("text col25", str(rows[2]).substr(25).begins_with("Spring has arrived."))
	check.call("newest selected selector", str(rows[3])[0] == ">" and str(rows[3]).substr(25).begins_with("A vile force"))
	check.call("opening newest", int(f["selected"]) == 1)
	# wrapped + hard break
	var long_text := "word ".repeat(14).strip_edges() + " " + "x".repeat(70)
	var f2 := AnnouncementsChrome.frame([{"id": 1, "seq": 1, "tick": 1, "date_str": "1st Granite, 251", "text": long_text}], 80, 25, 0)
	var r2: Array = f2["rows"]
	check.call("wrap cont indent25 date once", str(r2[3]).substr(0, 25).strip_edges() == "" and not str(r2[3]).substr(25).strip_edges().is_empty())
	var joined := ""
	for r in range(2, 10): joined += str(r2[r]).substr(25).strip_edges()
	check.call("hard break preserved", joined.contains("x".repeat(55)))
	# empty
	var fe := AnnouncementsChrome.frame([], 80, 25)
	check.call("empty exact row2 col2", str(fe["rows"][2]).substr(2).begins_with("No recent announcements."))
	check.call("empty indicator", str(fe["rows"][24]).ends_with("0/0"))
	# date overflow widens, never truncates; threshold arithmetic
	check.call("date exact length 19", AnnouncementsChrome.format_date(28, "Limestone", 999).length() == 19) # ref16 no-of
	check.call("date overflow 1000000", AnnouncementsChrome.date_overflow(AnnouncementsChrome.format_date(28, "Limestone", 1000000)))
	var fo := AnnouncementsChrome.frame([{"id": 1, "seq": 1, "tick": 1, "day": 28, "month": "Limestone", "year": 1000000, "text": "Old world."}], 80, 25, 0)
	check.call("overflow widens text col26", int(fo["text_col"]) == 26 and str(fo["rows"][2]).substr(2, 23) == "28th Limestone, 1000000")
	# over-page entry reachable, selector whole entry
	var big := {"id": 1, "seq": 1, "tick": 1, "date_str": "1st Granite, 251", "text": "line ".repeat(300)}
	var fb := AnnouncementsChrome.frame([big, {"id": 2, "seq": 2, "tick": 2, "date_str": "2nd Granite, 251", "text": "After."}], 80, 25, 0)
	check.call("overpage first visible", str(fb["rows"][2])[0] == ">")
	var fb2 := AnnouncementsChrome.frame([big, {"id": 2, "seq": 2, "tick": 2, "date_str": "2nd Granite, 251", "text": "After."}], 80, 25, 1)
	check.call("overpage next reachable", str(fb2["rows"][2]).substr(25).begins_with("After.") or str(fb2["rows"][22]).substr(25).begins_with("After."))
	# identity: trim/append anchored by ID, fallback next/prev
	var old_ids := [1, 2, 3, 4]
	var trimmed := [{"id": 3, "seq": 3, "tick": 3, "text": "c"}, {"id": 4, "seq": 4, "tick": 4, "text": "d"}]
	check.call("evicted fallback next", AnnouncementsChrome.restore_selector(trimmed, 2, old_ids) == 0)
	check.call("append anchored", AnnouncementsChrome.restore_selector(trimmed, 4, old_ids) == 1)
	# same-tick order seq, stored date unchanged
	var st := AnnouncementsChrome.ordered([
		{"id": 9, "seq": 9, "tick": 5, "date_str": "1st Granite, 251", "text": "b"},
		{"id": 8, "seq": 8, "tick": 5, "date_str": "1st Granite, 251", "text": "a"}])
	check.call("same tick seq order", int(st[0]["id"]) == 8)
	# malformed: duplicate, truncated, bad date; identity preserved
	var mal := AnnouncementsChrome.ordered([
		{"id": 1, "seq": 1, "tick": 1, "date_str": "1st Granite, 251", "text": "real"},
		{"id": 1, "seq": 2, "tick": 2, "date_str": "1st Granite, 251", "text": "dupe"},
		{"id": 3, "seq": 3, "tick": 3, "text": "no date"}])
	check.call("malformed marker", str(mal[1]["text"]) == AnnouncementsChrome.MALFORMED)
	check.call("bad date marker", AnnouncementsChrome.entry_date(mal[2]) == "Date unknown")
	# location precedence + abstract no-op
	check.call("tile wins", AnnouncementsChrome.recentre_target({"has_location": true, "x": 1, "y": 2, "z": 3, "involved_entities": [{"id": 9}]})["kind"] == "tile")
	check.call("abstract noop", AnnouncementsChrome.recentre_target({"text": "x"}).is_empty())
	# row budget scales
	check.call("visible 80x25=21", AnnouncementsChrome.visible_rows(25) == 21)
	check.call("visible 200x75=71", AnnouncementsChrome.visible_rows(75) == 71)
	# register
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in AnnouncementsChrome.VRF_IDS:
		check.call("register " + id, reg.count("ID: " + id + "\n") == 1)
	check.call("vrf 11", AnnouncementsChrome.VRF_IDS.size() == 11)
	if fails.is_empty():
		print("PROMPT_12_20_GATE PASS PARTIAL carried=255 discharged=0 open=", ",".join(AnnouncementsChrome.VRF_IDS))
		quit(0)
	else:
		print("PROMPT_12_20_GATE FAIL ", fails)
		quit(1)
