extends SceneTree
func _init() -> void:
	var AR = load("res://scripts/announcement_retention.gd")
	var fails: Array[String] = []
	var entries: Array = []
	for i in 101: entries.append({"text": "line%d" % i})
	var kept: Array = AR.trim(entries)
	if kept.size() != 100 or kept[0]["text"] != "line1": fails.append("R+1")
	var dup: Array = [{"text": "lethal distinct"}]
	for i in 200: dup.append({"text": "spam"})
	var kd: Array = AR.trim(dup)
	if not kd.any(func(e): return e["text"] == "lethal distinct"): fails.append("distinct survives flood")
	if kd.filter(func(e): return e["text"] == "spam").size() != 25: fails.append("dup subcap")
	var bl: Array = AR.bottom_lines([{"text":"a"},{"text":"b"},{"text":"b"},{"text":"c"},{"text":"d"},{"text":"e"}])
	if bl != ["c","d","e"]: fails.append("bottom N+3 %s" % str(bl))
	if AR.bottom_lines([{"text":"x".repeat(90)}])[0].length() != 80: fails.append("span")
	var fw = AR.FoodWarning.new()
	# sealed fixture: reachable F=0 fires; accessible identical store reachable F=100 silent
	if not fw.check(0, 0, 10): fails.append("sealed fires")
	if fw.check(1200, 0, 10): fails.append("no repeat")
	if fw.check(2400, 40, 10): fails.append("recovery check no fire")
	if not fw.check(3600, 19, 10): fails.append("rearm refire")
	var fw2 = AR.FoodWarning.new()
	if fw2.check(0, 100, 10): fails.append("accessible silent")
	if fw2.check(600, 0, 10): fails.append("transient between checks")
	for pair in [[0,"none"],[1,"single"],[2,"some"],[12,"some"],[13,"most"],[25,"most"]]:
		if AR.tier(pair[0]) != pair[1]: fails.append("tier %d" % pair[0])
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-12.18-retention-cap","VRF-12.18-bottom-line-count","VRF-12.18-expiry-duplicate","VRF-12.18-food-warning-threshold","VRF-12.18-cancellation-tier-counts","VRF-12.18-food-scope","VRF-12.18-retention-duplicates","VRF-12.18-food-warning-cadence"]:
		if reg.count("\n" + id + "\n") + (1 if reg.begins_with(id + "\n") else 0) != 1: fails.append("register " + id)
	var ann := FileAccess.get_file_as_string("res://data/init/announcements.txt")
	if "[MOUNTAINHOME" in ann or "[GEODE" in ann.to_upper(): fails.append("struck live")
	if fails.is_empty(): print("PROMPT_12_18_GATE PASS PARTIAL carried=358 discharged=0 k=0")
	else: print("PROMPT_12_18_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
