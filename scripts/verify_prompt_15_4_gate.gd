extends SceneTree
## Prompt 15.4 gate PARTIAL: six fixtures exact, absent slots vanish,
## header discharged no-header ref25, register 6 rows.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var N = load("res://scripts/look_naming.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("validate " + str(N.validate()))
	var fixtures := {
		"granite floor, 3/7 water, engraved, designated for digging": N.tile_line("granite", "floor", 3, "water", "", true, "digging"),
		"sandstone wall, blood spatter": N.tile_line("sandstone", "wall", 0, "", "blood", false, ""),
		"open space": N.tile_line("", "", 0, "", "", false, ""),
		"a ☼xsteel sword☼": N.item_row("steel", "sword", 5, 1),
		"a steel bolts [25]": N.item_row("steel", "bolts", 0, 0, 25),
		"a granite door": N.building_row("granite", "door"),
	}
	for want in fixtures:
		lines.append("fixture=%s" % fixtures[want])
		if fixtures[want] != want: fails += 1; lines.append("fixture want " + want)
		if fixtures[want].contains(", ,") or fixtures[want].ends_with(","): fails += 1; lines.append("separator")
	if N.SLOTS.size() != 6: fails += 1; lines.append("slots")
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15415)
	var renderer = FortressRenderer.new()
	var ents: Array = LookMode.entries(sim, renderer, sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	lines.append("entries=%d first=%s" % [ents.size(), str(ents[0].get("label", "")) if not ents.is_empty() else ""])
	if ents.is_empty(): fails += 1; lines.append("no entries")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in ["VRF-15.4-tile-line", "VRF-15.4-absent-slots", "VRF-15.4-header-string", "VRF-15.4-creature-row", "VRF-15.4-item-row", "VRF-15.4-building-row"]:
		if reg.count("ID: " + rid) != 1: fails += 1; lines.append("register " + rid)
	print("verify_prompt_15_4_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
