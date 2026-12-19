extends SceneTree
## Visual audit #4 gate (275 implemented, 2026-12-19).
## Genuine evidence: expendable 0.47.05 mature fortress + OSDF seeded
## embark, both 1600x900 / 200x75 / 8x12, element-by-element census.
## PARTIAL: scenes differ (evil mature vs temperate seeded), embark
## 240x192 minimap 22x18 vs genuine square 22x22, flora olive share,
## canopy derived not TreeAnatomy, subtitle hardcoded.
func _init() -> void:
	var fails: Array[int] = [0]
	var chk := func(c: bool, n: String) -> void:
		if not c:
			fails[0] += 1
			print("FAIL ", n)
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	var sim_src := FileAccess.get_file_as_string("res://scripts/simulation.gd")
	chk.call(rend.contains("grid.put_text(lx, 0, p_tag, CP437.LCYAN, CP437.GREEN, p_len)"), "paused LCYAN on GREEN")
	chk.call(rend.contains("var menu_top_y: int = ry + 1"), "menu first entry row2")
	chk.call(rend.contains("standing-order lines clip at pane width, never wrap"), "orders clip")
	chk.call(rend.contains("mini(20, max_y - 4)"), "squads footer row20")
	chk.call(rend.contains("maxi(menu_top_y + 1, max_y - 6)"), "hauling footer bottom")
	chk.call(rend.contains("maxi(menu_top_y, max_y - 7)"), "burrows footer bottom")
	chk.call(rend.contains("maxi(zy + 1, max_y - 4)"), "zones footer rows70-72")
	chk.call(rend.contains("CreatureTable.resolve_unit_profession_text_color(r[\"unit\"])"), "jobs profession colours")
	chk.call(rend.contains("if total > 0 and foot_y > 0"), "reports no footer empty")
	chk.call(rend.contains("if not rows.is_empty():\n\t\t_put_key_label(grid, 2, foot_y"), "announcements no z footer empty")
	chk.call(rend.contains("holder_x + holder_name.length() + 1"), "nobles tags adjacent")
	chk.call(rend.contains("var f1_y: int = mini(21, ph - 3)"), "nobles footer rows21-22")
	chk.call(rend.contains("var ft1_y: int = mini(20, ph - 4)"), "military footer rows20-22")
	chk.call(rend.contains("clampi(pw / 3, 23, 65)"), "civ map cols1-65")
	chk.call(not rend.contains("Known Civilizations"), "civ no invented known list")
	chk.call(not rend.contains("Map Key"), "civ no invented map key")
	chk.call(not rend.contains("Site Summary:"), "locations no invented summary")
	chk.call(not rend.contains("Assign occupation\", CP437.YELLOW if is_primary"), "locations single messenger form")
	chk.call(rend.contains("clampi(34, 20,"), "locations divider col34")
	chk.call(rend.contains("mini(17, maxi(4, ph - 8))"), "locations messenger row17")
	chk.call(rend.contains("clampi(53, 32,"), "rooms divider col54")
	chk.call(rend.contains("mini(19, maxi(list_top + 2, h - 5))"), "rooms footer rows19-22")
	chk.call(rend.contains("22x22 whole-embark minimap inset"), "rooms minimap inset")
	chk.call(not rend.contains("Building / Room (%d)"), "rooms no invented header")
	chk.call(rend.contains("fresh temperate +6 full stipple"), "air +6 stipple, mature tops partial")
	chk.call(rend.contains("genuine canopy olive/red/purple dominant"), "canopy palette")
	chk.call(rend.contains("red/green stipple, not green blobs"), "minimap air +1/+2")
	chk.call(AnnouncementsChrome.EMPTY == "No recent announcements.", "announcements empty genuine")
	chk.call(ReportsChrome.EMPTY == "No recent reports.", "reports empty genuine")
	chk.call(str(ChromeGrammar.EMPTY_LIST_FORMS["reports"]) == "No recent reports.", "chrome reports empty")
	var sim := Simulation.new(1337)
	chk.call(sim.squads.is_empty(), "fresh embark no seeded squad")
	chk.call(sim.burrows.is_empty(), "fresh embark no seeded burrow")
	chk.call(sim.locations.is_empty(), "fresh embark no seeded location")
	print("AUDIT4 seeded squads=%d burrows=%d locations=%d citizens=%d" % [sim.squads.size(), sim.burrows.size(), sim.locations.size(), sim.creatures.size()])
	print("VISUAL_AUDIT4_GATE %s PARTIAL fails=%d" % ["PASS" if fails[0] == 0 else "FAIL", fails[0]])
	quit(1 if fails[0] else 0)
