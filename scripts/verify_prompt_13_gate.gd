class_name Prompt13Gate
extends RefCounted

## Prompt 13 Verification Gate (Reports Screen `r`):
##   Tests all 8 report types, unit grouping, unread indicators, procedural blow-by-blow
##   text generation (attacker, defender, weapon, body part, tissue damage, miss/dodge/
##   parry/block/deflection, severing, bleeding/artery, outcome), category filtering
##   (flag & filter only, never clear), flag-clear vs unread-clear split, main-view flag
##   letters only vs reports-list flag sentences, keyboard navigation, save/quit/reload
##   persistence, and Prompt 12.14 VERIFY register + 12.11/12.12/12.13 regression checks.

const GATE_SEED := 13001
const FIXTURE_ID := "PROMPT_13_REPORTS_V1"


static func _grid_row_text(grid: TerminalGrid, y: int) -> String:
	var s: String = ""
	for x in range(grid.cols):
		var code: int = int(grid.get_cell_debug(x, y).get("glyph", 32))
		if code >= 32 and code <= 126:
			s += char(code)
		else:
			s += " "
	return s


static func _grid_full_text(grid: TerminalGrid) -> String:
	var rows: PackedStringArray = []
	for y in range(grid.rows):
		rows.append(_grid_row_text(grid, y))
	return "\n".join(rows)


static func _make_test_ui(menu: MenuSystem) -> Dictionary:
	var ui: Dictionary = {
		"mode": menu.current_id(),
		"overlay": menu.current_id() if menu.is_fullscreen() else "",
		"menu": menu,
		"paused": false,
		"tps": 10,
		"fps": 60,
		"blink_phase": false,
		"cursor_x": 10,
		"cursor_y": 10,
		"current_z": 0,
		"list_index": int(menu.top().get("list_index", 0)),
		"scroll_offset": int(menu.top().get("scroll_offset", 0)),
		"unread_announcements": false,
		"unread_reports": false,
		"unread_combat": false,
		"report_filter": "all",
		"report_flag_banner_cats": [],
		"open_box": {},
		"pending_box_queue": [],
		"popup_queue": [],
	}
	for rk in ReportsSystem.REPORT_TYPES:
		ui[ReportsSystem.get_ui_flag_key(rk)] = false
	return ui


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var clause_results: Array[Dictionary] = []
	var raw_lines: Array[String] = []
	raw_lines.append("# Prompt 13 Reports Screen Verification Gate")
	raw_lines.append("SEED: %d" % GATE_SEED)
	raw_lines.append("FIXTURE_ID: %s" % FIXTURE_ID)
	raw_lines.append("")

	# -----------------------------------------------------------------------
	# Clause 1: No phantom reports at startup
	# -----------------------------------------------------------------------
	var sim: Simulation = Simulation.new(GATE_SEED)
	var c1_ok: bool = sim.reports.is_empty()
	for rk in ReportsSystem.REPORT_TYPES:
		if bool(sim.active_report_flags.get(rk, false)) or bool(sim.pending_report_flags.get(rk, false)):
			c1_ok = false
	if not c1_ok:
		errors.append("C1_NO_PHANTOM_REPORTS: Fresh simulation had non-empty reports or lit report flags.")
	clause_results.append({
		"clause": "C1_NO_PHANTOM_REPORTS",
		"ok": c1_ok,
		"detail": "initial_reports=%d" % sim.reports.size(),
	})
	raw_lines.append("[C1_NO_PHANTOM_REPORTS] ok=%s initial_reports=%d" % [str(c1_ok), sim.reports.size()])

	# Pick live creatures from simulation for authentic unit-grouped reports
	var u1_id: int = int(sim.creatures[0]["id"]) if sim.creatures.size() > 0 else 1
	var u2_id: int = int(sim.creatures[1]["id"]) if sim.creatures.size() > 1 else 2
	var u3_id: int = int(sim.creatures[2]["id"]) if sim.creatures.size() > 2 else 3
	var u4_id: int = int(sim.creatures[3]["id"]) if sim.creatures.size() > 3 else 4
	var u5_id: int = int(sim.creatures[4]["id"]) if sim.creatures.size() > 4 else 5
	var u6_id: int = int(sim.creatures[5]["id"]) if sim.creatures.size() > 5 else 6
	var u7_id: int = int(sim.creatures[6]["id"]) if sim.creatures.size() > 6 else 7

	# -----------------------------------------------------------------------
	# Clause 2: All 8 report types appended by resolving systems, grouped per unit, unread=true
	# -----------------------------------------------------------------------
	# 1) Combat: 7 exchanges grouped into u1's combat report (hit+sever+artery+bleed, miss, dodge, parry, block, deflect, fatal)
	var r_combat: Dictionary = sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "left lower arm",
		"hit_result": "hit",
		"tissue_layers": ["skin", "fat", "muscle"],
		"damage_severity": "torn",
		"damage_amount": 38,
		"severed": true,
		"bleeding": "arterial",
		"artery_torn": true,
		"outcome": "unable_to_stand",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "head",
		"hit_result": "miss",
		"outcome": "ongoing",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "upper body",
		"hit_result": "dodged",
		"outcome": "ongoing",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "right upper arm",
		"hit_result": "parried",
		"defense_item": "iron short sword",
		"outcome": "ongoing",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "bash",
		"body_part": "upper body",
		"hit_result": "blocked",
		"defense_item": "copper buckler",
		"outcome": "ongoing",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "head",
		"hit_result": "deflected",
		"defense_item": "steel helm",
		"outcome": "stunned",
	})
	sim.resolve_combat_exchange(u1_id, u2_id, {
		"weapon_name": "battle axe",
		"weapon_material": "steel",
		"attack_type": "slash",
		"body_part": "neck",
		"hit_result": "hit",
		"tissue_layers": ["skin", "muscle", "bone"],
		"damage_severity": "fractured",
		"damage_amount": 95,
		"bleeding": "heavy",
		"outcome": "slain",
	})

	# 2) Sparring
	var r_spar: Dictionary = sim.resolve_sparring_exchange(u3_id, u4_id, {
		"weapon_name": "training spear",
		"weapon_material": "wood",
		"attack_type": "stab",
		"body_part": "right lower leg",
		"hit_result": "hit",
		"tissue_layers": ["skin", "muscle"],
		"damage_severity": "bruised",
		"damage_amount": 4,
		"outcome": "sparring_point",
	})

	# 3) Hunting
	var r_hunt: Dictionary = sim.resolve_hunting_exchange(u5_id, 0, {
		"defender_name": "Wild Boar",
		"weapon_name": "copper bolt",
		"weapon_material": "copper",
		"attack_type": "shoot",
		"body_part": "upper body",
		"hit_result": "hit",
		"tissue_layers": ["skin", "fat", "muscle"],
		"damage_severity": "pierced",
		"damage_amount": 44,
		"bleeding": "heavy",
		"outcome": "prey_slain",
	})

	# 4) Mission
	var r_miss: Dictionary = sim.resolve_mission_report(u6_id, "The Iron Hammers", "raid", "Goblin Pit of Doom", {
		"casualties": 0,
		"prisoners_rescued": 2,
		"loot_count": 5,
		"outcome": "returned_victorious",
	})

	# 5) Interrogation
	var r_intr: Dictionary = sim.resolve_interrogation_report(u7_id, u4_id, "artifact theft", {
		"confessed": true,
		"implicated_name": "Zulban the Shady",
		"plot_discovered": "vault smuggling ring",
		"outcome": "implicated_accomplice",
	})

	# 6) Spoils
	var r_spoil: Dictionary = sim.resolve_spoils_report(u6_id, "The Iron Hammers", "Goblin Pit of Doom", [
		{"name": "crown", "material": "gold", "qty": 1},
		{"name": "battle axe", "material": "iron", "qty": 3},
	], {
		"total_value": 1850,
		"outcome": "delivered_to_fortress",
	})

	# 7) Tribute
	var r_trib: Dictionary = sim.resolve_tribute_report(u1_id, "Hillock of Oaks", "The Copper League", [
		{"name": "silver bars", "material": "silver", "qty": 4},
	], {
		"total_value": 600,
		"outcome": "tribute_paid",
	})

	# 8) Unique Action
	var r_uniq: Dictionary = sim.resolve_unique_action_report(u3_id, u5_id, "necromancy_raise", {
		"instrument_or_item": "slab of dark secrets",
		"body_part": "left hand",
		"effect": "summoned spectral mist",
		"outcome": "corpse_animated",
	})

	var c2_ok: bool = (sim.reports.size() == 8)
	var combat_events_cnt: int = (r_combat.get("events", []) as Array).size()
	if combat_events_cnt != 7:
		c2_ok = false
		errors.append("C2_GROUPING: Expected 7 combat events grouped into u1's single combat report, got %d." % combat_events_cnt)
	var found_kinds: Dictionary = {}
	for rep in sim.reports:
		var rk: String = str(rep.get("kind", ""))
		found_kinds[rk] = true
		if not bool(rep.get("unread", false)):
			c2_ok = false
			errors.append("C2_UNREAD: Newly created %s report did not start unread=true." % rk)
		if str(rep.get("unit_name", "")).is_empty():
			c2_ok = false
			errors.append("C2_UNIT: Report %s missing unit_name." % rk)
	for rk in ReportsSystem.REPORT_TYPES:
		if not found_kinds.has(rk):
			c2_ok = false
			errors.append("C2_TYPES: Missing report type '%s'." % rk)
		if not bool(sim.active_report_flags.get(rk, false)):
			c2_ok = false
			errors.append("C2_FLAGS: Active report flag not lit for '%s'." % rk)
	clause_results.append({
		"clause": "C2_EIGHT_TYPES_UNIT_GROUPED_UNREAD",
		"ok": c2_ok,
		"detail": "reports=%d combat_grouped_events=%d types=%d" % [sim.reports.size(), combat_events_cnt, found_kinds.size()],
	})
	raw_lines.append("[C2_EIGHT_TYPES_UNIT_GROUPED_UNREAD] ok=%s reports=%d combat_events=%d" % [str(c2_ok), sim.reports.size(), combat_events_cnt])

	# -----------------------------------------------------------------------
	# Clause 3: Blow-by-blow procedural generation (zero canned paragraphs)
	# -----------------------------------------------------------------------
	var combat_lines: Array[Dictionary] = ReportsSystem.generate_report_lines(r_combat)
	var joined_combat: String = ""
	for ln in combat_lines:
		joined_combat += str(ln.get("text", "")) + "\n"
	var u1_name: String = CreatureTable.format_creature_name(sim.get_creature_by_id(u1_id))
	var u2_name: String = CreatureTable.format_creature_name(sim.get_creature_by_id(u2_id))
	var required_fragments: Array[String] = [
		u1_name,
		u2_name,
		"steel battle axe",
		"left lower arm",
		"tearing the skin, fat and muscle",
		"severed and sails off in an arc",
		"major artery",
		"Blood sprays",
		"no longer able to stand",
		"misses!",
		"jumps away!",
		"parries the attack",
		"blocks the attack",
		"glances away off the steel helm",
		"bleeding heavily",
		"has been struck down",
	]
	var c3_ok: bool = true
	for frag in required_fragments:
		if joined_combat.find(frag) == -1:
			c3_ok = false
			errors.append("C3_BLOW_BY_BLOW: Missing expected generated fragment '%s' in combat detail." % frag)

	# Dynamic non-canned proof: mutate structured event fields and verify generated text changes verbatim
	var mutated_ev: Dictionary = (r_combat["events"][0] as Dictionary).duplicate(true)
	mutated_ev["attacker_name"] = "Zuglar Testforge"
	mutated_ev["defender_name"] = "Kogan Targetstone"
	mutated_ev["weapon_name"] = "war hammer"
	mutated_ev["weapon_material"] = "silver"
	mutated_ev["attack_type"] = "bash"
	mutated_ev["body_part"] = "right foot"
	mutated_ev["tissue_layers"] = ["bone"]
	mutated_ev["damage_severity"] = "shattered"
	var mut_lines: Array[Dictionary] = ReportsSystem.generate_event_lines(mutated_ev)
	var mut_joined: String = ""
	for ml in mut_lines:
		mut_joined += str(ml["text"]) + "\n"
	if mut_joined.find("Zuglar Testforge strikes Kogan Targetstone in the right foot with the silver war hammer, shattering the bone") == -1:
		c3_ok = false
		errors.append("C3_DYNAMIC_GEN: Mutated structured record did not regenerate expected blow-by-blow text: %s" % mut_joined)

	# Verify all other 7 report types also generate non-empty procedural lines
	for rep_other in [r_spar, r_hunt, r_miss, r_intr, r_spoil, r_trib, r_uniq]:
		var olines: Array[Dictionary] = ReportsSystem.generate_report_lines(rep_other)
		if olines.is_empty():
			c3_ok = false
			errors.append("C3_OTHER_TYPE: Report kind '%s' generated 0 lines." % str(rep_other.get("kind", "")))
	clause_results.append({
		"clause": "C3_BLOW_BY_BLOW_PROCEDURAL",
		"ok": c3_ok,
		"detail": "combat_lines=%d fragments_checked=%d" % [combat_lines.size(), required_fragments.size()],
	})
	raw_lines.append("[C3_BLOW_BY_BLOW_PROCEDURAL] ok=%s combat_lines=%d" % [str(c3_ok), combat_lines.size()])
	raw_lines.append("--- Sample generated combat blow-by-blow ---")
	for ln in combat_lines:
		raw_lines.append("  " + str(ln["text"]))

	# -----------------------------------------------------------------------
	# Clause 4: Category filtering flags & filters only, NEVER clears reports
	# -----------------------------------------------------------------------
	var c4_ok: bool = true
	for rk in ReportsSystem.REPORT_TYPES:
		var flt: Array[Dictionary] = sim.get_filtered_reports(rk)
		if flt.size() != 1 or str(flt[0].get("kind", "")) != rk:
			c4_ok = false
			errors.append("C4_FILTER: Filter '%s' returned %d items." % [rk, flt.size()])
	if sim.get_filtered_reports("all").size() != 8 or sim.reports.size() != 8:
		c4_ok = false
		errors.append("C4_NO_CLEAR: Filtering mutated total report count (%d)." % sim.reports.size())
	for rep in sim.reports:
		if not bool(rep.get("unread", false)):
			c4_ok = false
			errors.append("C4_NO_UNREAD_CLEAR: Filtering cleared unread flag on report %d." % int(rep["id"]))
	clause_results.append({
		"clause": "C4_CATEGORY_FILTER_ONLY",
		"ok": c4_ok,
		"detail": "filtered_all=%d total=%d" % [sim.get_filtered_reports("all").size(), sim.reports.size()],
	})
	raw_lines.append("[C4_CATEGORY_FILTER_ONLY] ok=%s" % str(c4_ok))

	# -----------------------------------------------------------------------
	# Clause 5: Flag-clear (opening r) vs Unread-clear (Enter) + Main letters ONLY vs List sentences
	# -----------------------------------------------------------------------
	var menu: MenuSystem = MenuSystem.new()
	var ui: Dictionary = _make_test_ui(menu)
	ReportsSystem.apply_flags_to_ui(sim.active_report_flags, ui, true)

	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	grid.clear(CP437.BLACK)
	var rend: FortressRenderer = FortressRenderer.new()
	rend.compute_layout(80, 25, 0)
	rend.render(grid, sim, ui)
	var main_text: String = _grid_full_text(grid)

	var c5_ok: bool = true
	# Main view must render flag letters C H S M I P T U and ZERO flag sentences
	var rep_row_y: int = rend.map_rect.position.y
	var rfx: int = rend.map_rect.position.x
	for rcat in ReportsSystem.MAIN_VIEW_FLAG_ORDER:
		var expected_glyph: int = int(ReportsSystem.get_category_meta(rcat)["flag_glyph"])
		var got_glyph: int = int(grid.get_cell_debug(rfx, rep_row_y).get("glyph", 32))
		if got_glyph != expected_glyph:
			c5_ok = false
			errors.append("C5_MAIN_FLAG_LETTER: Expected glyph %d for %s at (%d,%d), got %d." % [expected_glyph, rcat, rfx, rep_row_y, got_glyph])
		rfx += 2
	if main_text.find("There have been new") != -1:
		c5_ok = false
		errors.append("C5_NO_MAIN_SENTENCE: Found flag sentence on main view!")

	# Simulate opening `r`: clears main-view flags, keeps ALL per-report unread=true, shows flag sentences in `r`
	var lit_cats: Array[String] = ReportsSystem.clear_ui_report_flags(ui)
	var lit_sim_cats: Array[String] = sim.clear_active_report_flags()
	ui["report_flag_banner_cats"] = lit_cats if not lit_cats.is_empty() else lit_sim_cats
	menu.push("reports", {"list_index": 0})
	ui["mode"] = menu.current_id()
	ui["overlay"] = "reports"

	if ReportsSystem.has_any_ui_flag(ui):
		c5_ok = false
		errors.append("C5_FLAG_CLEAR: Opening `r` did not clear all main-view UI report flags.")
	for rk in ReportsSystem.REPORT_TYPES:
		if bool(sim.active_report_flags.get(rk, false)):
			c5_ok = false
			errors.append("C5_SIM_FLAG_CLEAR: Opening `r` did not clear sim.active_report_flags[%s]." % rk)
	var unread_after_r: int = int(ReportsSystem.count_unread_by_category(sim.reports)["all"])
	if unread_after_r != 8:
		c5_ok = false
		errors.append("C5_UNREAD_PRESERVED: Opening `r` cleared per-report unread flags! Expected 8, got %d." % unread_after_r)

	rend.render(grid, sim, ui)
	var reports_list_text: String = _grid_full_text(grid)
	if reports_list_text.find("is fighting!") == -1:
		c5_ok = false
		errors.append("C5_LIST_FLAG_SENTENCE: Reports list (`r`) missing classic combat list sentence.")

	# Simulate pressing Enter on report 0 (combat): clears ONLY report 0's unread=false, pushes reports_detail
	var open_id: int = int(r_combat["id"])
	sim.mark_report_read(open_id)
	menu.push("reports_detail", {"report_id": open_id, "list_index": 0})
	ui["mode"] = menu.current_id()
	ui["overlay"] = "reports_detail"

	if bool(sim.get_report_by_id(open_id).get("unread", true)):
		c5_ok = false
		errors.append("C5_ENTER_UNREAD_CLEAR: Pressing Enter did not clear selected report's unread flag.")
	var unread_after_enter: int = int(ReportsSystem.count_unread_by_category(sim.reports)["all"])
	if unread_after_enter != 7:
		c5_ok = false
		errors.append("C5_OTHER_UNREAD_KEPT: Expected 7 remaining unread reports, got %d." % unread_after_enter)

	rend.render(grid, sim, ui)
	var detail_text: String = _grid_full_text(grid)
	if detail_text.find("steel battle axe") == -1 or detail_text.find("severed") == -1:
		c5_ok = false
		errors.append("C5_DETAIL_RENDER: Report Detail view did not render blow-by-blow generated text.")
	grid.free()

	clause_results.append({
		"clause": "C5_FLAG_VS_UNREAD_SPLIT",
		"ok": c5_ok,
		"detail": "main_letters=8 unread_after_r=%d unread_after_enter=%d" % [unread_after_r, unread_after_enter],
	})
	raw_lines.append("[C5_FLAG_VS_UNREAD_SPLIT] ok=%s unread_after_r=%d unread_after_enter=%d" % [str(c5_ok), unread_after_r, unread_after_enter])

	# -----------------------------------------------------------------------
	# Clause 6: Keyboard navigation (Up/Down, -/+, /* paging, filter keys, Esc back out 1 level)
	# -----------------------------------------------------------------------
	var c6_ok: bool = true
	var nav_up: Dictionary = MenuSystem.decode_list_nav(KEY_UP, "")
	var nav_dn: Dictionary = MenuSystem.decode_list_nav(KEY_DOWN, "")
	var nav_m: Dictionary = MenuSystem.decode_list_nav(KEY_MINUS, "-")
	var nav_p: Dictionary = MenuSystem.decode_list_nav(KEY_PLUS, "+")
	var nav_pgup: Dictionary = MenuSystem.decode_list_nav(KEY_SLASH, "/")
	var nav_pgdn: Dictionary = MenuSystem.decode_list_nav(KEY_ASTERISK, "*")
	var nav_no_pg: Dictionary = MenuSystem.decode_list_nav(KEY_PAGEUP, "")
	if int(nav_up.get("dir", 0)) != -1 or int(nav_dn.get("dir", 0)) != 1:
		c6_ok = false
	if int(nav_m.get("dir", 0)) != -1 or int(nav_p.get("dir", 0)) != 1:
		c6_ok = false
	if not bool(nav_pgup.get("page", false)) or not bool(nav_pgdn.get("page", false)):
		c6_ok = false
	if not nav_no_pg.is_empty():
		c6_ok = false

	var rep_entries: Array[Dictionary] = MenuSystem.get_screen_entries("reports", sim, ui)
	for fk in ["a", "c", "s", "h", "m", "i", "p", "t", "u"]:
		if MenuSystem.find_entry_by_key(rep_entries, fk).is_empty():
			c6_ok = false
			errors.append("C6_FILTER_KEY: Missing reports screen hotkey '%s'." % fk)

	# Esc backs out 1 level at a time: reports_detail -> reports -> main
	if menu.current_id() != "reports_detail" or menu.depth() != 3:
		c6_ok = false
	menu.pop()
	if menu.current_id() != "reports" or menu.depth() != 2:
		c6_ok = false
	menu.pop()
	if menu.current_id() != "main" or menu.depth() != 1:
		c6_ok = false

	clause_results.append({
		"clause": "C6_KEYBOARD_NAVIGATION",
		"ok": c6_ok,
		"detail": "stack_pop_ok=%s filter_keys=9" % str(c6_ok),
	})
	raw_lines.append("[C6_KEYBOARD_NAVIGATION] ok=%s" % str(c6_ok))

	# -----------------------------------------------------------------------
	# Clause 7: Save / Quit / Reload persistence
	# -----------------------------------------------------------------------
	# Light one flag before saving to prove active_report_flags also persist across reload
	sim.active_report_flags["tribute"] = true
	var saved_dict: Dictionary = sim.serialize(true)
	var json_str: String = JSON.stringify(saved_dict)
	var parsed: Variant = JSON.parse_string(json_str)
	var reloaded: Simulation = Simulation.deserialize(parsed as Dictionary) if parsed is Dictionary else null

	var c7_ok: bool = (reloaded != null)
	if reloaded != null:
		if reloaded.reports.size() != 8:
			c7_ok = false
			errors.append("C7_RELOAD_COUNT: Expected 8 reports after reload, got %d." % reloaded.reports.size())
		var rel_combat: Dictionary = reloaded.get_report_by_id(open_id)
		if rel_combat.is_empty() or bool(rel_combat.get("unread", true)):
			c7_ok = false
			errors.append("C7_RELOAD_READ_STATE: Read combat report did not stay unread=false after reload.")
		if (rel_combat.get("events", []) as Array).size() != 7:
			c7_ok = false
			errors.append("C7_RELOAD_EVENTS: Reloaded combat report lost structured events.")
		var rel_lines: Array[Dictionary] = ReportsSystem.generate_report_lines(rel_combat)
		if rel_lines.size() != combat_lines.size():
			c7_ok = false
			errors.append("C7_RELOAD_LINES: Reloaded combat blow-by-blow line count changed (%d vs %d)." % [rel_lines.size(), combat_lines.size()])
		var rel_unread_cnt: int = int(ReportsSystem.count_unread_by_category(reloaded.reports)["all"])
		if rel_unread_cnt != 7:
			c7_ok = false
			errors.append("C7_RELOAD_UNREAD_CNT: Expected 7 unread reports after reload, got %d." % rel_unread_cnt)
		if not bool(reloaded.active_report_flags.get("tribute", false)):
			c7_ok = false
			errors.append("C7_RELOAD_ACTIVE_FLAG: active_report_flags['tribute'] did not survive reload.")
	clause_results.append({
		"clause": "C7_SAVE_QUIT_RELOAD_PERSISTENCE",
		"ok": c7_ok,
		"detail": "reloaded_reports=%d json_bytes=%d" % [reloaded.reports.size() if reloaded != null else 0, json_str.length()],
	})
	raw_lines.append("[C7_SAVE_QUIT_RELOAD_PERSISTENCE] ok=%s json_bytes=%d" % [str(c7_ok), json_str.length()])

	# -----------------------------------------------------------------------
	# Clause 8: Existing Invariants + Prompt 12.14 VERIFY Register Discharged vs Carried
	# -----------------------------------------------------------------------
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	var vreg_gate: Dictionary = VerifyRegister.evaluate_prompt_gate("13", [])
	var cat_audit: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	var jc_audit: Dictionary = JobCancellationCatalogue.validate_prompt_12_13_invariants()
	var c8_ok: bool = (
		bool(vreg_diff.get("ok", false))
		and bool(cat_audit.get("ok", false))
		and bool(jc_audit.get("ok", false))
	)
	if not c8_ok:
		errors.append("C8_REGRESSION: vreg=%s cat=%s jc=%s" % [
			str(vreg_diff.get("ok", false)),
			str(cat_audit.get("ok", false)),
			str(jc_audit.get("ok", false)),
		])
	clause_results.append({
		"clause": "C8_REGRESSION_AND_VERIFY_REGISTER",
		"ok": c8_ok,
		"detail": "vreg_rows=%d discharged=%d carried=%d" % [
			int(vreg_diff.get("actual_count", 0)),
			(vreg_gate.get("discharged", []) as Array).size(),
			(vreg_gate.get("carried", []) as Array).size(),
		],
	})
	raw_lines.append("[C8_REGRESSION_AND_VERIFY_REGISTER] ok=%s vreg=%d discharged=%d carried=%d" % [
		str(c8_ok),
		int(vreg_diff.get("actual_count", 0)),
		(vreg_gate.get("discharged", []) as Array).size(),
		(vreg_gate.get("carried", []) as Array).size(),
	])

	var all_ok: bool = errors.is_empty()
	raw_lines.append("")
	raw_lines.append("GATE_STATUS: %s" % ("PASS" if all_ok else "FAIL"))
	raw_lines.append("ERRORS: %d" % errors.size())
	for e in errors:
		raw_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"seed": GATE_SEED,
		"fixture_id": FIXTURE_ID,
		"clause_results": clause_results,
		"errors": errors,
		"verify_gate": vreg_gate,
		"report_text": "\n".join(raw_lines) + "\n",
	}
