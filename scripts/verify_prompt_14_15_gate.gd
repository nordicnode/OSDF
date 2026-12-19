extends SceneTree
## Prompt 14.15 gate: phase order, cadence offsets, latency verdicts,
## month names/date grammar, year-boundary exactly-once. PARTIAL while
## VRF-14.15-* rows open (named in output), never pass.
const SEED := 141501
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var T = load("res://scripts/tick_phase_calendar.gd")
	# Calendar constants exact
	if T.TICKS_PER_DAY != 1200 or T.TICKS_PER_WEEK != 8400 or T.TICKS_PER_MONTH != 33600 \
			or T.TICKS_PER_SEASON != 100800 or T.TICKS_PER_YEAR != 403200 \
			or T.TICKS_PER_ADVENTURE_DAY != 172800 or T.DAYS_PER_MONTH != 28:
		fails += 1; lines.append("calendar constants wrong")
	# Thirteen phases printed order
	var want_phases: Array = ["input and orders", "job assignment", "creature actions",
		"combat", "movement and pathing", "fluids", "temperature and fire",
		"items and stockpiles", "buildings and mechanisms", "designations",
		"vegetation and weather", "announcements", "rendering"]
	if T.PHASES.size() != 13:
		fails += 1
	else:
		for i in 13:
			if str(T.PHASES[i]["system"]) != want_phases[i] or int(T.PHASES[i]["position"]) != i + 1:
				fails += 1; lines.append("phase %d mismatch" % i)
	if T.IMPLEMENTATION_ORDER != ["14", "14.15", "14.16", "14.1"]:
		fails += 1; lines.append("implementation order")
	var verrs: Array = T.validate()
	if not verrs.is_empty():
		fails += 1; lines.append("validate %s" % str(verrs))
	# Cadence: 10,000 ticks, exact counts only at printed offsets
	var staggered: Array = [
		["season check", 10, 0], ["weather", 10, 3], ["plot checks", 10, 6],
		["locations", 50, 0], ["stockpiles", 50, 10], ["storage", 50, 20],
		["item deletion", 50, 30], ["building use", 50, 40],
		["job assignment", 100, 0], ["army movement", 100, 12],
		["mood checks", 100, 25], ["applications", 100, 50],
		["rotting", 100, 75], ["unit deletion", 1000, 500],
	]
	for row in staggered:
		var sys_name: String = row[0]
		var period: int = row[1]
		var offset: int = row[2]
		var r: Dictionary = T.cadence_row(sys_name)
		if int(r.get("period", -1)) != period or int(r.get("offset", -1)) != offset:
			fails += 1; lines.append("cadence row " + sys_name)
		if T.count_firings(sys_name, 0, 10000) != 10000 / period:
			fails += 1; lines.append("firing count " + sys_name)
		for t in range(0, 2000):
			if T.fires_at(sys_name, t) != (t % period == offset):
				fails += 1; lines.append("firing tick %s %d" % [sys_name, t]); break
	lines.append("cadence 14 staggered rows counts exact over 10000 ticks; army 100/12")
	# Diff both directions: self zero, mutated nonzero (14.4 leg deferred)
	var d0: Dictionary = T.diff_cadence(T.CADENCE)
	if not (d0["missing"].is_empty() and d0["extra"].is_empty() and d0["disagree"].is_empty()):
		fails += 1; lines.append("self diff nonzero %s" % str(d0))
	var mutated: Array = T.CADENCE.duplicate(true)
	mutated[13]["offset"] = 1
	mutated.append({"system": "invented system", "period": 7, "offset": 0})
	var d1: Dictionary = T.diff_cadence(mutated)
	if d1["disagree"].is_empty() or d1["extra"].is_empty():
		fails += 1; lines.append("mutated diff not detected")
	# Verdicts VERIFY, safe defaults exactly once
	if T.VERDICTS.size() != 2:
		fails += 1
	for v in T.VERDICTS:
		if str(v["verdict"]) != "VERIFY":
			fails += 1; lines.append("verdict not VERIFY " + str(v["constant"]))
	if T.announcement_visible_tick(12345) != 12345:
		fails += 1
	if T.season_window(403200) != [403200, 403209]:
		fails += 1
	# Month names + ordinals 1..28 + exact captured date forms (no "of")
	var want_months: Array = ["Granite", "Slate", "Felsite", "Hematite", "Malachite",
		"Galena", "Limestone", "Sandstone", "Timber", "Moonstone", "Opal", "Obsidian"]
	if Array(T.MONTHS) != want_months:
		fails += 1; lines.append("months %s" % str(T.MONTHS))
	var want_suffix: Array = ["st", "nd", "rd", "th", "th", "th", "th", "th", "th", "th",
		"th", "th", "th", "th", "th", "th", "th", "th", "th", "th",
		"st", "nd", "rd", "th", "th", "th", "th", "th"]
	for day in range(1, 29):
		if T.ordinal_suffix(day) != want_suffix[day - 1]:
			fails += 1; lines.append("ordinal %d" % day)
	for mi in range(12):
		if T.format_date(1, want_months[mi], 1053) != "1st %s, 1053" % want_months[mi]:
			fails += 1; lines.append("month date form %s" % want_months[mi])
	if T.format_date(4, "Hematite", 1053) != "4th Hematite, 1053":
		fails += 1; lines.append("ref16/17 date form")
	if T.format_date(14, "Granite", 250) != "14th Granite, 250":
		fails += 1; lines.append("spec lead corrected, no of")
	var status_d: Dictionary = {"day": 4, "month": "Hematite", "month_idx": 3, "year": 1053}
	if T.format_status_date_dict(status_d) != "4th Hematite, 1053, Early Summer":
		fails += 1; lines.append("ref45 status date form")
	for s in T.DATE_SURFACES:
		if str(s["verdict"]) == "pinned" and str(s["example"]).is_empty():
			fails += 1; lines.append("pinned surface no example")
	lines.append("dates: announcements/reports/status pinned refs16/17/45; legends VERIFY")
	# Tick->date mapping exact 1200/day; boundary dates
	if T.format_date_for_tick(0, 251) != "1st Granite, 251": fails += 1
	if T.format_date_for_tick(1199, 251) != "1st Granite, 251": fails += 1
	if T.format_date_for_tick(1200, 251) != "2nd Granite, 251": fails += 1
	if T.format_date_for_tick(403199, 251) != "28th Obsidian, 251": fails += 1
	if T.format_date_for_tick(403200, 251) != "1st Granite, 252": fails += 1
	# Live sim boundary exactly-once + save/reload + pause/step (step_tick)
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(SEED)
	sim.tick = 403199
	sim.last_announced_season_key = str(sim._compute_current_season_state()["key"])
	var before: int = 0
	for a in sim.announcements:
		if str(a.get("text", "")) == "Spring has arrived!":
			before += 1
	sim.step_tick()
	if sim.tick != 403200: fails += 1; lines.append("boundary tick %d" % sim.tick)
	if sim.get_date_string() != "1st Granite, 252":
		fails += 1; lines.append("boundary date " + sim.get_date_string())
	var after: int = 0
	for a in sim.announcements:
		if str(a.get("text", "")) == "Spring has arrived!":
			after += 1
	if after != before + 1:
		fails += 1; lines.append("season line count %d->%d" % [before, after])
	var committed_spring: bool = false
	for a in sim.last_tick_committed_announcements:
		if str(a.get("text", "")) == "Spring has arrived!":
			committed_spring = true
	if not committed_spring:
		fails += 1; lines.append("season line not committed on boundary tick")
	var data: Dictionary = sim.serialize(true)
	var sim2 = Simulation.deserialize(data)
	if sim2.tick != 403200 or sim2.get_date_string() != "1st Granite, 252":
		fails += 1; lines.append("reload boundary date/tick")
	sim2.step_tick()
	var after2: int = 0
	for a in sim2.announcements:
		if str(a.get("text", "")) == "Spring has arrived!":
			after2 += 1
	if after2 != after:
		fails += 1; lines.append("season line duplicated after reload %d->%d" % [after, after2])
	lines.append("boundary 28 Obsidian->1 Granite exactly once, reload no duplicate")
	# Consumers cite owner, no rival Yr/of forms in live code paths
	for path in ["res://scripts/simulation.gd", "res://scripts/announcements_chrome.gd",
			"res://scripts/announcement_presentation.gd"]:
		var txt := FileAccess.get_file_as_string(path)
		if txt.contains("Yr %d") or txt.contains("Yr <Y>") or txt.contains("%d%s of %s"):
			fails += 1; lines.append("rival date form in " + path)
	# Register rows exactly once; discharged evidence quoted
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in T.OPEN_IDS + T.DISCHARGED_IDS:
		if reg.count("ID: " + id + "\n") != 1:
			fails += 1; lines.append("reg %s count=%d" % [id, reg.count("ID: " + id + "\n")])
	for l in lines:
		print(l)
	print("OPEN: " + ", ".join(T.OPEN_IDS))
	print("DISCHARGED: " + ", ".join(T.DISCHARGED_IDS))
	print("PROMPT_14_15_GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
