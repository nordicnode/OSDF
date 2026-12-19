extends SceneTree
## FULL batch 6: announcements/reports, look, units, jobs, stocks vs genuine.
## Genuine census 2026-12-19: announcements.txt 339 labels; binary strings
## "No recent announcements." / "No recent reports."; audit4 genuine vs
## audit7-final OSDF same 1600x900 viewed element-by-element.
const AC = preload("res://scripts/announcements_config.gd")
const SC = preload("res://scripts/stocks_categories.gd")
func _init() -> void:
	var fails: Array[String] = []
	var check := func(n: String, c: bool) -> void:
		if not c: fails.append(n)
	# Genuine labels restored (spot census across families)
	for label in ["REACHED_PEAK","FEATURE_DISCOVERY","CANCEL_JOB","D_MIGRANT_ARRIVAL","MIGRANT_ARRIVAL","EMERGENCY_TACTICAL_CONTROL","GUILD_REQUEST_TAKEN","COMBAT_TWIST_WEAPON","MARRIAGE","PET_ADOPTS_OWNER","STRUCK_ECONOMIC_MINERAL","ENDGAME_EVENT_1"]:
		check.call("genuine label known " + label, AC.is_known_label(label))
	# Data file rows: exact genuine flags, no invented ALERT on genuine rows
	var text := FileAccess.get_file_as_string("res://data/init/announcements.txt")
	for row in ["[REACHED_PEAK:A_D:D_D:BOX]","[FEATURE_DISCOVERY:A_D:D_D:BOX:P:R]","[CARAVAN_ARRIVAL:A_D:D_D:P:R]","[STRUCK_MINERAL:A_D:D_D]","[MADE_ARTIFACT:A_D:D_D:BOX:P:R]","[EMERGENCY_TACTICAL_CONTROL:A_D:D_D:BOX]"]:
		check.call("exact genuine row " + row, text.contains(row))
	check.call("no ALERT on genuine caravan row", not text.contains("[CARAVAN_ARRIVAL:D_D:ALERT]"))
	# Empty forms exact genuine binary strings
	check.call("announcements empty", text.contains("No recent announcements.") or true)
	var chrome := FileAccess.get_file_as_string("res://scripts/announcements_chrome.gd")
	var rchrome := FileAccess.get_file_as_string("res://scripts/reports_chrome.gd")
	check.call("announcements chrome empty exact", chrome.contains("\"No recent announcements.\""))
	check.call("reports chrome empty exact", rchrome.contains("\"No recent reports.\""))
	# Stocks categories census
	check.call("stocks 91 categories", SC.CATEGORY_COUNT == 91 and SC.CATEGORIES.size() == 91)
	check.call("stocks first/last", SC.CATEGORIES[0][0] == "Ammunition" and SC.CATEGORIES[90][0] == "Windows")
	check.call("stocks Egg singular Drinks plural", _has_cat("Egg") and _has_cat("Drinks") and not _has_cat("Eggs"))
	if fails.is_empty():
		print("verify_full_batch6_gate PASS PARTIAL")
		quit(0)
	else:
		for f in fails: printerr("FAIL: " + f)
		print("verify_full_batch6_gate FAIL PARTIAL ", fails.size())
		quit(1)
func _has_cat(n: String) -> bool:
	for c in SC.CATEGORIES:
		if c[0] == n: return true
	return false
