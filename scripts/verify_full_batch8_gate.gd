extends SceneTree
## FULL batch 8: tile reveal/freshness/precedence staged genuine census +
## announcement producer migration onto genuine 339 labels. PARTIAL:
## reveal writer timings/un-reveal/precedence unproven genuine; named
## announcement labels have no genuine equivalent; ALERT/NONE options and
## presentation family still invented in config (genuine file has neither).
const AC = preload("res://scripts/announcements_config.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(n: String, c: bool) -> void:
		if not c: fails.append(n)
	check.call("genuine labels 339", AC.GENUINE_LABELS.size() == 339)
	var seen := {}
	for l in AC.GENUINE_LABELS:
		check.call("genuine unique " + l, not seen.has(l))
		seen[l] = true
	for k in AC.INVENTED_TO_GENUINE:
		check.call("alias target genuine " + k, AC.is_genuine_label(str(AC.INVENTED_TO_GENUINE[k])))
		check.call("alias source invented " + k, not AC.is_genuine_label(k))
	check.call("resolve mayor", AC.resolve_label("MAYOR_ELECTED") == "ELECTION_RESULTS")
	check.call("resolve caravan", AC.resolve_label("CARAVAN_EMBARKED") == "MERCHANTS_EMBARKED")
	check.call("resolve genuine passthrough", AC.resolve_label("CANCEL_JOB") == "CANCEL_JOB")
	check.call("no-equiv named", "FOOD_WARNING" in AC.NO_GENUINE_EQUIVALENT)
	# Data file: exactly genuine 339 rows, no invented rows, no ALERT rows
	var text := FileAccess.get_file_as_string("res://data/init/announcements.txt")
	var rows := 0
	for line in text.split("\n"):
		if line.begins_with("["):
			rows += 1
			var label := line.substr(1).split(":")[0].split("]")[0]
			check.call("data row genuine " + label, AC.is_genuine_label(label))
			check.call("data row no ALERT " + label, not line.contains(":ALERT"))
	check.call("data rows 339", rows == 339)
	# Simulation producers resolve genuine or named no-equivalent
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	check.call("sim choke point resolves", sim.contains("AnnouncementsConfig.resolve_label(producer_label)"))
	check.call("sim keeps producer_label", sim.contains("\"producer_label\": producer_label"))
	# Reveal staged genuine census recorded in all three owners
	for f in ["res://scripts/revealed_flag_census.gd", "res://scripts/revealed_content_freshness.gd", "res://scripts/revealed_flag_precedence.gd"]:
		var t := FileAccess.get_file_as_string(f)
		check.call("reveal census in " + f, t.contains("hidden FLOOR 99308") and t.contains("36864/36864"))
		check.call("reveal PARTIAL in " + f, t.contains("PARTIAL"))
	if fails.is_empty():
		print("verify_full_batch8_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails: printerr("FAIL: " + f)
		print("verify_full_batch8_gate FAIL PARTIAL ", fails.size())
		quit(1)
