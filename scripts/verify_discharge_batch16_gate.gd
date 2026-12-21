extends SceneTree
## Discharge batch 16 gate PASS PARTIAL: R9 pinned corrections.
const R = preload("res://scripts/r9_pinned_constants.gd")
func _init() -> void:
	var fails: Array = []
	if R.BIND_ACTIONS != 1579 or R.BIND_KEY_LINES != 1696 or R.REPEAT_SPLIT != [1272, 271, 36]: fails.append("bind census")
	if R.ANNOUNCEMENT_TYPES != 339 or R.ANNOUNCEMENT_FLAG_CENSUS["BOX"] != 26 or R.ANNOUNCEMENT_FLAG_CENSUS["P"] != R.ANNOUNCEMENT_FLAG_CENSUS["R"]: fails.append("announcement census")
	if R.announcement_flag_valid("ALERT") or R.announcement_flag_valid("ZOOM") or not R.announcement_flag_valid("BOX") or not R.announcement_flag_valid("NONE"): fails.append("flags")
	if R.keyboard_zoom_exists() or R.ZOOM_SPEED != 10: fails.append("zoom")
	if R.GRID != [80, 25] or R.CELL != [8, 12] or R.GRAPHICS_DEFAULT or R.PRINT_MODE_DEFAULT != "2D": fails.append("grid/render")
	if R.FPS_CAP != 100 or R.G_FPS_CAP != 50 or R.VOLUME != 255 or R.TRUETYPE != 24: fails.append("init defaults")
	if R.autosave_valid("SEMIANNUAL") or not R.autosave_valid("SEASONAL") or not R.AUTOBACKUP_DEFAULT or not R.PAUSE_ON_LOAD: fails.append("autosave")
	if R.CAPS["population"] != 200 or R.CAPS["strict_population"] != 220 or R.CAPS["visitor"] != 100 or R.CAPS["invasion_soldiers"] != 120 or R.CAPS["invasion_monsters"] != 40: fails.append("caps")
	if R.EMBARK_POINTS != 1504: fails.append("embark points")
	var gob: Dictionary = R.civ_traits("goblin")
	if gob["sieger"] or gob["ambusher"] or not gob["babysnatcher"] or gob["peace_stops_harassment"]: fails.append("goblin")
	if R.civ_traits("elf")["season"] != "spring" or R.civ_traits("human")["fixed_values"] or not R.civ_traits("human")["variable_positions"]: fails.append("elf/human")
	if R.messenger_diplomacy_exists() or not R.diplomat_needs_baron() or R.MISSION_TYPES.size() != 9: fails.append("diplomacy")
	if not R.visitor_cap_reached(100) or R.visitor_cap_reached(99): fails.append("visitor cap")
	if R.MEGABEASTS != ["dragon", "bronze colossus", "hydra", "roc"] or R.SEMI_MEGABEASTS.size() != 4: fails.append("roster")
	if R.trigger_magnitudes("megabeast") != [80, 10000, 100000] or R.trigger_magnitudes("titan") != [80, 0, 100000] or R.trigger_magnitudes("forgotten_beast") != [0, 0, 50000]: fails.append("triggers")
	if R.trigger_conjunction_known() or R.shipped_power_token() or R.curious_structure_exists(): fails.append("unknowns honest")
	if R.DRAGON_FULL_SIZE_AGE != 1000 or R.only_domesticable_megabeast() != "roc" or R.BEAST_VALUE_MULTIPLIER != 1: fails.append("beast facts")
	if R.FACET_COUNT != 50 or R.VALUE_COUNT != 33 or R.DREAM_TYPES != 15 or R.MAX_DREAMS_PER_CREATURE != 1: fails.append("personality census")
	if R.facet_described(40) or R.facet_described(60) or not R.facet_described(39) or not R.facet_described(61): fails.append("facet neutral")
	if R.SPECIES_FACET_BIASES != {"dwarf": 5, "elf": 8, "goblin": 11, "kobold": 4, "human": 0} or R.human_facet_bias_exists(): fails.append("biases")
	for f in ["res://scripts/announcement_catalogue.gd", "res://scripts/announcement_families.gd", "res://data/init/announcements.txt"]:
		if ":ALERT" in FileAccess.get_file_as_string(f): fails.append("ALERT remains " + f)
	var sim := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	if "R9Owner.announcement_flag_valid" not in sim or "R9Owner.visitor_cap_reached" not in sim or "R9Owner.trigger_magnitudes" not in sim: fails.append("live wiring")
	if fails.is_empty(): print("verify_discharge_batch16_gate PASS PARTIAL interface init diplomacy megabeasts personality"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
