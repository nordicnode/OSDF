extends SceneTree

## Prompt 13.9 headless gate. Run:
## godot --headless --path . --script tests/test_prompt_13_9.gd
var failures: Array[String] = []
var passed: int = 0

func check(cond: bool, label: String) -> void:
	if cond:
		passed += 1
		print("PASS ", label)
	else:
		failures.append(label)
		print("FAIL ", label)

func _init() -> void:
	# (a) list column map
	var rep := {"id": 7, "unread": true, "flag_letter": "C", "date_str": "28th of Obsidian, 251", "subject": "Urist is fighting!"}
	var r: Dictionary = ReportsChrome.format_entry(rep, true)
	var row: String = r["row"]
	check(row.length() == 80, "row width 80")
	check(row[0] == ">" and row[1] == " ", "selector col0")
	check(row[2] == "*" and row[3] == " ", "unread * col2")
	check(row[4] == "C" and row[5] == " ", "flag col4")
	check(row.substr(6, 22).strip_edges() == "28th of Obsidian, 251", "date cols6-27 whole 3-digit year")
	check(not bool(r["date_overflow"]), "no date overflow 251")
	check(row.substr(29, 51).strip_edges() == "Urist is fighting!", "subject col29")
	var rep4 := rep.duplicate()
	rep4["date_str"] = "28th of Obsidian, 1251"
	rep4["unread"] = false
	var r4: Dictionary = ReportsChrome.format_entry(rep4, false)
	check((r4["row"] as String).substr(6, 22).strip_edges() == "28th of Obsidian, 1251", "4-digit year whole")
	check((r4["row"] as String)[2] == " ", "read blank col2")
	var long_subj := rep.duplicate()
	long_subj["subject"] = "x".repeat(90)
	var rl: Dictionary = ReportsChrome.format_entry(long_subj, false)
	check((rl["row"] as String).length() == 80 and (rl["row"] as String).substr(29, 51) == "x".repeat(51), "subject hard-cut 51 no wrap")
	# group count reserved
	var g: String = ReportsChrome.format_group("A very long group label that would clip the count away entirely here", 300, "C", false)
	check(g.ends_with("(300)"), "group count never clipped")
	check(g[2] == " " and g[4] == "C", "group no unread, flag col4")
	var g3: String = ReportsChrome.format_group("A very long group label that would clip the count away entirely here", 3, "C", false)
	check(g != g3, "group 3 vs 300 distinguishable")
	# disambiguator suffix-differing
	var a := {"id": 11, "subject": "s".repeat(60) + "Alpha"}
	var b := {"id": 12, "subject": "s".repeat(60) + "Omega"}
	var dis: Dictionary = ReportsChrome.disambiguators([a, b])
	check(dis.has(11) and dis.has(12), "identical-after-truncation disambiguators")
	var ra: String = ReportsChrome.format_entry(a, false, 80, str(dis[11]))["row"]
	var rb: String = ReportsChrome.format_entry(b, false, 80, str(dis[12]))["row"]
	check(ra != rb and ra.contains("#11") and rb.contains("#12"), "disambiguated rows exact")
	# geometry
	check(ReportsChrome.visible_rows(25) == 19, "visible rows 80x25 = 19")
	check(ReportsChrome.visible_rows(75) == 69, "visible rows 200x75 = 69")
	check(ReportsChrome.page_step(25) == 19, "page step = visible")
	check(ReportsChrome.clamp_selector(-5, 10) == 0 and ReportsChrome.clamp_selector(99, 10) == 9, "selector clamp never wrap")
	check(ReportsChrome.indicator(0, 0) == "0/0" and ReportsChrome.indicator(2, 10) == "3/10", "indicator n/N 0/0")
	# unread semantics
	var u := {"id": 1, "unread": true}
	ReportsChrome.on_list_open(u)
	ReportsChrome.on_cursor_pass(u)
	check(bool(u["unread"]), "list/cursor do not mark read")
	ReportsChrome.on_detail_open(u)
	check(not bool(u["unread"]), "detail open marks read")
	# eviction order + tick-end + same-tick protection + identity
	var reps: Array = []
	for i in range(1, 11):
		reps.append({"id": i, "tick": 100, "unread": i % 2 == 0})
	var survivors: Array = ReportsChrome.trim_at_tick_end(reps, 5, 101)
	check(survivors.size() == 5 and int(survivors[0]["id"]) == 6, "eviction (tick,id) survivor set")
	check(bool(survivors[0]["unread"]) == true, "flags keyed by ID survive trim")
	var same_tick: Array = ReportsChrome.trim_at_tick_end(reps, 5, 100)
	check(same_tick.size() == 10, "same-tick mints never evicted same tick")
	check(ReportsChrome.restore_selector(survivors, 6, [1,2,3,4,5,6,7,8,9,10]) == 0, "selector restore by ID")
	check(ReportsChrome.restore_selector(survivors, 3, [1,2,3,4,5,6,7,8,9,10]) == 0, "deleted selector next survivor")
	# (b) detail
	check(ReportsChrome.detail_header("Subj", "1st Granite, 125") == "Subj  1st Granite, 125", "detail header subject+date")
	var wrapped: Array[String] = ReportsChrome.wrap_detail("word ".repeat(60).strip_edges(), 80)
	check(wrapped.size() > 1 and wrapped[0].begins_with("  "), "detail wrap indent2")
	var ok_w: bool = true
	for ln in wrapped:
		if ln.length() > 78:
			ok_w = false
	check(ok_w, "detail wrap width cols-2")
	check(ReportsChrome.clamp_page(99, 3) == 3 and ReportsChrome.clamp_page(0, 3) == 1, "detail paging clamp")
	# (c) empty + strings
	check(ReportsChrome.EMPTY == "No reports." and ReportsChrome.HEADER == "Reports", "empty/header exact")
	check(ReportsChrome.FOOTER == "Enter: View  Esc: Done", "footer grammar")
	check(ReportsChrome.VRF_IDS.size() == 12, "12 VRF rows named")
	print("RESULT passed=%d failed=%d PARTIAL open=%s flood-leg=Prompt13.10" % [passed, failures.size(), ",".join(ReportsChrome.VRF_IDS)])
	quit(1 if failures.size() > 0 else 0)
