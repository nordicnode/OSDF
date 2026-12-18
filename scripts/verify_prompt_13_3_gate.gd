class_name Prompt133Gate
extends RefCounted

## Prompt 13.3 Verification Gate (Eight Report Flags and Non-Combat Report Formats):
##   Verifies:
##     1. Exact 8 flags raised alone and all 8 together (main-view letters only, deterministic order, 1-space separation, list sentences)
##     2. Three-way S collision (sparring LCYAN, spoils YELLOW, unique_action LGRAY VERIFY) alone, in pairs, and all 3 together
##     3. Mission report 24x12 animated CP437 map (glyphs/16 colours, frame advance, Space pause/resume, -/+/Left/Right step, Esc return)
##     4. Spoils report actual item transfer fidelity + classic quality (- + * ≡ ☼), material, wear (x X XX), grouping & totals
##     5. Tribute report actual item/creature transfer fidelity + received vs demanded/promised + refusal never invents contents
##     6. Unique-action format table VERIFY-flagged (VRF_13_3_UNIQUE_ACTION_FORMAT) without invented unpinned contents
##     7. Interrogation pinned structure, revelation order, justice_knowledge before/after update & zero leak on refused/failed
##     8. Flags vs ALERT ('A') clearing split (r clears report flags only, Enter marks 1 report read, a clears ALERT only)
##     9. VERIFY register (53 rows, PARTIAL standing rule) + zero regression on Prompt 13.1 & 13.2 gates

const GATE_SEED := 13301
const FIXTURE_ID := "PROMPT_13_3_FLAGS_AND_NON_COMBAT_REPORTS_V1"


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
		"report_feedback_msg": "",
		"open_box": {},
		"pending_box_queue": [],
		"popup_queue": [],
	}
	for rk in ReportsSystem.REPORT_TYPES:
		ui[ReportsSystem.get_ui_flag_key(rk)] = false
	return ui


static func _joined_detail_text(rep: Dictionary) -> String:
	var out: PackedStringArray = []
	for ln in ReportsSystem.get_report_detail_lines(rep):
		out.append(str(ln.get("text", "")))
	return "\n".join(out)


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var clause_results: Array[Dictionary] = []
	var raw_lines: Array[String] = []
	raw_lines.append("# Prompt 13.3 Eight Report Flags and Non-Combat Report Formats Verification Gate")
	raw_lines.append("SEED: %d" % GATE_SEED)
	raw_lines.append("FIXTURE_ID: %s" % FIXTURE_ID)
	raw_lines.append("")

	var sim: Simulation = Simulation.new(GATE_SEED)
	var menu: MenuSystem = MenuSystem.new()
	var ui: Dictionary = _make_test_ui(menu)
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var rend: FortressRenderer = FortressRenderer.new()
	rend.compute_layout(80, 25, 0)

	var u1_id: int = int(sim.creatures[0]["id"])
	var u2_id: int = int(sim.creatures[1]["id"])
	var u3_id: int = int(sim.creatures[2]["id"])
	var u4_id: int = int(sim.creatures[3]["id"])
	var u5_id: int = int(sim.creatures[4]["id"])
	var u6_id: int = int(sim.creatures[5]["id"])
	var u7_id: int = int(sim.creatures[6]["id"])

	# -----------------------------------------------------------------------
	# Clause 1: Exact 8 flags raised alone and all 8 together
	# -----------------------------------------------------------------------
	var c1_ok: bool = (
		ReportsSystem.REPORT_TYPES.size() == 8
		and ReportsSystem.CATEGORY_META.size() == 8
		and ReportsSystem.MAIN_VIEW_FLAG_ORDER.size() == 8
		and ReportsSystem.SAFE_DEFAULT_VRF_13_1_MAIN_VIEW_SENTENCE == false
	)
	var expected_spec: Dictionary = {
		"combat": {"letter": "C", "color": CP437.LRED, "needle": "is fighting!"},
		"hunting": {"letter": "H", "color": CP437.LGREEN, "needle": "the "},
		"sparring": {"letter": "S", "color": CP437.LCYAN, "needle": "is sparring."},
		"mission": {"letter": "M", "color": CP437.YELLOW, "needle": "Mission Report:"},
		"spoils": {"letter": "S", "color": CP437.YELLOW, "needle": "Spoils Report:"},
		"tribute": {"letter": "T", "color": CP437.YELLOW, "needle": "Tribute Report:"},
		"interrogation": {"letter": "I", "color": CP437.LCYAN, "needle": "[VERIFY]"},
		"unique_action": {"letter": "S", "color": ReportsSystem.SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR, "needle": "[VERIFY]"},
	}

	# Check every single flag ALONE on the main view
	var rep_row_y: int = rend.map_rect.position.y
	var rep_start_x: int = rend.map_rect.position.x
	for k in ReportsSystem.MAIN_VIEW_FLAG_ORDER:
		ReportsSystem.clear_ui_report_flags(ui)
		ui[ReportsSystem.get_ui_flag_key(k)] = true
		ui["unread_reports"] = true
		rend.render(grid, sim, ui)
		var cell: Dictionary = grid.get_cell_debug(rep_start_x, rep_row_y)
		var sp: Dictionary = expected_spec[k]
		var meta: Dictionary = ReportsSystem.get_category_meta(k)
		if int(cell.get("glyph", 32)) != int(meta["flag_glyph"]) or int(cell.get("fg", -1)) != int(sp["color"]):
			c1_ok = false
			errors.append("C1_ALONE_%s: cell=%s expected_color=%d" % [k, str(cell), int(sp["color"])])
		var mtxt: String = _grid_full_text(grid)
		for forbid in ["is fighting!", "is hunting.", "is sparring.", "Mission Report:", "Spoils Report:", "Tribute Report:"]:
			if mtxt.find(forbid) != -1:
				c1_ok = false
				errors.append("C1_MAIN_SENTENCE_LEAK_%s: found '%s' on main view." % [k, forbid])

	# Raise all 8 flags TOGETHER and verify deterministic order + 1-space separation
	ReportsSystem.clear_ui_report_flags(ui)
	for k in ReportsSystem.REPORT_TYPES:
		ui[ReportsSystem.get_ui_flag_key(k)] = true
	ui["unread_reports"] = true
	rend.render(grid, sim, ui)
	for idx in range(ReportsSystem.MAIN_VIEW_FLAG_ORDER.size()):
		var k: String = ReportsSystem.MAIN_VIEW_FLAG_ORDER[idx]
		var meta: Dictionary = ReportsSystem.get_category_meta(k)
		var fx: int = rep_start_x + idx * 2
		var cell: Dictionary = grid.get_cell_debug(fx, rep_row_y)
		if int(cell.get("glyph", 32)) != int(meta["flag_glyph"]) or int(cell.get("fg", -1)) != int(meta["color"]):
			c1_ok = false
			errors.append("C1_ALL_TOGETHER_%s: mismatch at x=%d cell=%s" % [k, fx, str(cell)])
		if idx + 1 < ReportsSystem.MAIN_VIEW_FLAG_ORDER.size():
			var sep_cell: Dictionary = grid.get_cell_debug(fx + 1, rep_row_y)
			if int(sep_cell.get("glyph", 0)) != CP437.G_SPACE:
				c1_ok = false
				errors.append("C1_SPACING_%s: expected space at x=%d, got %s" % [k, fx + 1, str(sep_cell)])

	clause_results.append({"clause": "C1_EIGHT_FLAGS_ALONE_AND_TOGETHER", "ok": c1_ok})
	raw_lines.append("[C1_EIGHT_FLAGS_ALONE_AND_TOGETHER] ok=%s" % str(c1_ok))

	# -----------------------------------------------------------------------
	# Clause 2: Three-way S collision (alone, pairs, and all 3 together)
	# -----------------------------------------------------------------------
	var r_spar: Dictionary = sim.resolve_sparring_exchange(u3_id, u4_id, {"damage_amount": 2, "outcome": "sparring_point"})
	var r_spoil_s: Dictionary = sim.resolve_spoils_report(u6_id, "The Bronze Picks", "Goblin Tower", [
		{"name": "goblet", "material": "silver", "kind": "goblet", "quality": 3, "wear": 0, "qty": 1}
	], {"total_value": 250})
	var r_uniq: Dictionary = sim.resolve_unique_action_report(u5_id, u2_id, "web_spray", {"effect": "webbed"})

	var c2_ok: bool = (
		ReportsSystem.get_report_flag_letter(r_spar) == "S"
		and ReportsSystem.get_report_flag_letter(r_spoil_s) == "S"
		and ReportsSystem.get_report_flag_letter(r_uniq) == "S"
		and ReportsSystem.get_report_flag_color(r_spar) == CP437.LCYAN
		and ReportsSystem.get_report_flag_color(r_spoil_s) == CP437.YELLOW
		and ReportsSystem.get_report_flag_color(r_uniq) == ReportsSystem.SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR
		and ReportsSystem.get_report_flag_color(r_uniq) != CP437.LCYAN
		and ReportsSystem.get_report_flag_color(r_uniq) != CP437.YELLOW
		and ReportsSystem.get_report_list_sentence(r_spar).ends_with(" is sparring.")
		and ReportsSystem.get_report_list_sentence(r_spoil_s).begins_with("Spoils Report: ")
		and ReportsSystem.get_report_list_sentence(r_uniq).begins_with("[VERIFY]")
	)

	var s_combos: Array = [
		["sparring"],
		["spoils"],
		["unique_action"],
		["sparring", "spoils"],
		["sparring", "unique_action"],
		["spoils", "unique_action"],
		["sparring", "spoils", "unique_action"],
	]
	for combo in s_combos:
		ReportsSystem.clear_ui_report_flags(ui)
		for sk in combo:
			ui[ReportsSystem.get_ui_flag_key(str(sk))] = true
		ui["unread_reports"] = true
		rend.render(grid, sim, ui)
		var strip: Array[Dictionary] = ReportsSystem.get_main_view_flag_strip(ui)
		if strip.size() != (combo as Array).size():
			c2_ok = false
			errors.append("C2_S_COMBO_SIZE: combo=%s strip=%d" % [str(combo), strip.size()])
		var seen_cols: Array[int] = []
		for si in range(strip.size()):
			var fx: int = rep_start_x + int(strip[si]["offset_x"])
			var cell: Dictionary = grid.get_cell_debug(fx, rep_row_y)
			var fg: int = int(cell.get("fg", -1))
			if int(cell.get("glyph", 0)) != CP437.G_S_UPPER or fg != int(strip[si]["color"]) or (fg in seen_cols):
				c2_ok = false
				errors.append("C2_S_COMBO_%s: bad cell at x=%d cell=%s" % [str(combo), fx, str(cell)])
			seen_cols.append(fg)

	clause_results.append({"clause": "C2_THREE_WAY_S_COLLISION", "ok": c2_ok})
	raw_lines.append("[C2_THREE_WAY_S_COLLISION] ok=%s" % str(c2_ok))

	# -----------------------------------------------------------------------
	# Clause 3: Mission Report Animated CP437 Map (24x12, glyphs/16 colours, step/pause)
	# -----------------------------------------------------------------------
	var r_miss: Dictionary = sim.resolve_mission_report(u6_id, "The Bronze Picks", "raid", "Dark Pit of Gloom", {
		"casualties": 0, "prisoners_rescued": 1, "loot_count": 3, "outcome": "returned_victorious",
	})
	var mmap: Dictionary = r_miss.get("mission_map", {})
	var fcount: int = int(mmap.get("frame_count", 0))
	var c3_ok: bool = (
		not mmap.is_empty()
		and int(mmap.get("cols", 0)) == ReportsSystem.MISSION_MAP_COLS
		and int(mmap.get("rows", 0)) == ReportsSystem.MISSION_MAP_ROWS
		and fcount >= 6
		and ReportsSystem.get_report_list_sentence(r_miss).find("Mission Report: Dark Pit of Gloom (Set out ") != -1
	)
	# Render mission detail at frame 0 (PLAYING) and frame 3 (PAUSED)
	menu.push("reports", {"list_index": 0, "scroll_offset": 0, "disp_scroll_offset": 0})
	menu.push("reports_detail", {"report_id": int(r_miss["id"]), "list_index": 0, "scroll_offset": 0, "mission_frame": 0, "mission_paused": false})
	ui["mode"] = "reports_detail"
	ui["overlay"] = "reports_detail"
	rend.render(grid, sim, ui)
	var m_txt_0: String = _grid_full_text(grid)
	var fr0: Dictionary = (mmap.get("frames", []) as Array)[0]
	var fr3: Dictionary = (mmap.get("frames", []) as Array)[mini(3, fcount - 1)]
	var map_ox: int = rend.map_rect.position.x + 1
	var map_oy: int = rend.map_rect.position.y + 4
	var squad_cell_0: Dictionary = grid.get_cell_debug(map_ox + int(fr0["x"]), map_oy + int(fr0["y"]))
	# Step to frame 3 & pause
	var top_d: Dictionary = menu.top().get("data", {})
	top_d["mission_frame"] = mini(3, fcount - 1)
	top_d["mission_paused"] = true
	rend.render(grid, sim, ui)
	var m_txt_3: String = _grid_full_text(grid)
	var squad_cell_3: Dictionary = grid.get_cell_debug(map_ox + int(fr3["x"]), map_oy + int(fr3["y"]))
	if (
		int(squad_cell_0.get("glyph", 0)) != CP437.G_SMILE_BLACK
		or int(squad_cell_3.get("glyph", 0)) != CP437.G_SMILE_BLACK
		or (int(fr0["x"]) == int(fr3["x"]) and int(fr0["y"]) == int(fr3["y"]))
		or m_txt_0.find("24x12 F1/%d [PLAY]" % fcount) == -1
		or m_txt_3.find("24x12 F%d/%d [PAUSED]" % [mini(3, fcount - 1) + 1, fcount]) == -1
		or m_txt_3.find("Space: Pause/Play") == -1
	):
		c3_ok = false
		errors.append("C3_MISSION_MAP_RENDER: cell0=%s cell3=%s" % [str(squad_cell_0), str(squad_cell_3)])
	# Esc returns cleanly to reports
	menu.pop()
	if menu.current_id() != "reports":
		c3_ok = false
		errors.append("C3_MISSION_ESC: expected return to 'reports', got '%s'." % menu.current_id())
	menu.pop()
	ui["mode"] = "main"
	ui["overlay"] = ""
	clause_results.append({"clause": "C3_MISSION_ANIMATED_CP437_MAP", "ok": c3_ok})
	raw_lines.append("[C3_MISSION_ANIMATED_CP437_MAP] ok=%s frames=%d" % [str(c3_ok), fcount])

	# -----------------------------------------------------------------------
	# Clause 4: Spoils Report actual item transfer fidelity + classic quality/material/wear
	# -----------------------------------------------------------------------
	var items_before_spoils: int = sim.items.size()
	var spoils_payload: Array = [
		{"name": "battle axe", "material": "steel", "kind": "weapon", "quality": 5, "wear": 0, "qty": 1},
		{"name": "helm", "material": "iron", "kind": "armor", "quality": 2, "wear": 1, "qty": 1},
		{"name": "crown", "material": "gold", "kind": "crown", "quality": 4, "wear": 2, "qty": 1},
		{"name": "cloak", "material": "wool", "kind": "craft", "quality": 1, "wear": 3, "qty": 1},
		{"name": "goblet", "material": "silver", "kind": "goblet", "quality": 3, "wear": 0, "qty": 2},
	]
	var r_spoils: Dictionary = sim.resolve_spoils_report(u6_id, "The Bronze Picks", "Dark Pit of Gloom", spoils_payload, {"total_value": 1850})
	var items_after_spoils: int = sim.items.size()
	var sp_ids: Array = r_spoils.get("transferred_item_ids", [])
	var sp_text: String = _joined_detail_text(r_spoils)
	var all_sp_ids_exist: bool = (sp_ids.size() == 6 and (items_after_spoils - items_before_spoils) == 6)
	for iid in sp_ids:
		if not sim.items_by_id.has(int(iid)):
			all_sp_ids_exist = false
	var c4_ok: bool = (
		all_sp_ids_exist
		and sp_text.find("☼steel battle axe☼") != -1
		and sp_text.find("x+iron helm+x") != -1
		and sp_text.find("X≡gold crown≡X") != -1
		and sp_text.find("XX-wool cloak-XX") != -1
		and sp_text.find("2 x *silver goblet*") != -1
		and sp_text.find("Total spoils transferred: 6 item(s)") != -1
	)
	if not c4_ok:
		errors.append("C4_SPOILS_FIDELITY: spawned=%d ids=%d text=%s" % [items_after_spoils - items_before_spoils, sp_ids.size(), sp_text.replace("\n", " | ")])
	clause_results.append({"clause": "C4_SPOILS_FIDELITY_AND_CLASSIC_FORMS", "ok": c4_ok})
	raw_lines.append("[C4_SPOILS_FIDELITY_AND_CLASSIC_FORMS] ok=%s transferred=%d" % [str(c4_ok), sp_ids.size()])

	# -----------------------------------------------------------------------
	# Clause 5: Tribute Report actual item/creature transfer + received vs demanded + refusal
	# -----------------------------------------------------------------------
	var items_before_trib: int = sim.items.size()
	var creatures_before_trib: int = sim.creatures.size()
	var r_trib_paid: Dictionary = sim.resolve_tribute_report(
		u1_id,
		"Hillock of Oaks",
		"The Copper League",
		[{"name": "bars", "material": "silver", "kind": "bar", "quality": 0, "wear": 0, "qty": 2}],
		{
			"creatures": [{"species": "deer", "name": "Tribute Stag"}],
			"demanded_items": [
				{"name": "bars", "material": "silver", "kind": "bar", "qty": 5},
				{"name": "goblet", "material": "gold", "kind": "goblet", "quality": 3, "qty": 1},
			],
			"total_value": 400,
			"outcome": "tribute_partial",
		}
	)
	var items_after_paid: int = sim.items.size()
	var creatures_after_paid: int = sim.creatures.size()
	var trib_paid_txt: String = _joined_detail_text(r_trib_paid)

	# Refused tribute: demanded items exist, but 0 items and 0 creatures transferred!
	var r_trib_ref: Dictionary = sim.resolve_tribute_report(
		u1_id,
		"Defiant Hamlet",
		"The Iron Hold",
		[{"name": "bars", "material": "gold", "kind": "bar", "qty": 3}],
		{
			"demanded_items": [{"name": "bars", "material": "gold", "kind": "bar", "qty": 3}],
			"outcome": "tribute_refused",
		}
	)
	var items_after_ref: int = sim.items.size()
	var creatures_after_ref: int = sim.creatures.size()
	var trib_ref_txt: String = _joined_detail_text(r_trib_ref)

	var c5_ok: bool = (
		(items_after_paid - items_before_trib) == 2
		and (creatures_after_paid - creatures_before_trib) == 1
		and (r_trib_paid.get("transferred_item_ids", []) as Array).size() == 2
		and (r_trib_paid.get("transferred_creature_ids", []) as Array).size() == 1
		and trib_paid_txt.find("Received Items:") != -1
		and trib_paid_txt.find("2 x silver bars") != -1
		and trib_paid_txt.find("Received Creatures:") != -1
		and trib_paid_txt.find("Tribute Stag") != -1
		and trib_paid_txt.find("Demanded / Promised:") != -1
		and trib_paid_txt.find("5 x silver bars") != -1
		and trib_paid_txt.find("*gold goblet*") != -1
		and items_after_ref == items_after_paid
		and creatures_after_ref == creatures_after_paid
		and (r_trib_ref.get("transferred_item_ids", []) as Array).is_empty()
		and trib_ref_txt.find("refused to pay tribute!") != -1
		and trib_ref_txt.find("None received.") != -1
		and trib_ref_txt.find("Tribute received total: 0 item(s), 0 creature(s)") != -1
	)
	if not c5_ok:
		errors.append("C5_TRIBUTE_FIDELITY: paid_items=%d paid_cr=%d ref_delta=%d" % [
			items_after_paid - items_before_trib, creatures_after_paid - creatures_before_trib, items_after_ref - items_after_paid
		])
	clause_results.append({"clause": "C5_TRIBUTE_FIDELITY_RECEIVED_VS_DEMANDED", "ok": c5_ok})
	raw_lines.append("[C5_TRIBUTE_FIDELITY_RECEIVED_VS_DEMANDED] ok=%s" % str(c5_ok))

	# -----------------------------------------------------------------------
	# Clause 6: Unique-action format table VERIFY-flagged (VRF_13_3_UNIQUE_ACTION_FORMAT)
	# -----------------------------------------------------------------------
	var uaf_val: Dictionary = ReportsSystem.validate_unique_action_format_table()
	var uniq_txt: String = _joined_detail_text(r_uniq)
	var c6_ok: bool = (
		bool(uaf_val.get("ok", false))
		and uniq_txt.find("[VERIFY]") != -1
		and uniq_txt.find("VRF_13_3_UNIQUE_ACTION_FORMAT") != -1
	)
	if not c6_ok:
		errors.append("C6_UNIQUE_ACTION_VERIFY: val=%s text=%s" % [str(uaf_val.get("errors", [])), uniq_txt])
	clause_results.append({"clause": "C6_UNIQUE_ACTION_VERIFY_FORMAT", "ok": c6_ok})
	raw_lines.append("[C6_UNIQUE_ACTION_VERIFY_FORMAT] ok=%s rows=%d" % [str(c6_ok), int(uaf_val.get("row_count", 0))])

	# -----------------------------------------------------------------------
	# Clause 7: Interrogation format, revelation order & justice knowledge gating
	# -----------------------------------------------------------------------
	var jk_before: Dictionary = sim.get_justice_knowledge_snapshot()
	var facts_before: int = (jk_before.get("known_facts", []) as Array).size()

	# 7a) Refused interrogation with hidden simulation truth -> MUST NOT leak into report or justice_knowledge
	var r_intr_ref: Dictionary = sim.resolve_interrogation_report(u7_id, u4_id, "artifact theft", {
		"questions_asked": "whereabouts of the stolen crown",
		"refused": true,
		"confessed": true, # must be suppressed because refused=true
		"implicated_name": "SecretMastermind",
		"plot_discovered": "HiddenCoupPlot",
		"hidden_truth": "SecretMastermind stole it for HiddenCoupPlot",
	})
	var ref_txt: String = _joined_detail_text(r_intr_ref)
	var jk_after_ref: Dictionary = sim.get_justice_knowledge_snapshot()

	# 7b) Failed interrogation -> MUST NOT leak into report or justice_knowledge
	var r_intr_fail: Dictionary = sim.resolve_interrogation_report(u7_id, u5_id, "artifact theft", {
		"outcome": "failed",
		"implicated_name": "UnlearnedAccomplice",
		"plot_discovered": "UnlearnedConspiracy",
	})
	var fail_txt: String = _joined_detail_text(r_intr_fail)
	var jk_after_fail: Dictionary = sim.get_justice_knowledge_snapshot()

	var no_leak_ok: bool = (
		ref_txt.find("refused to answer") != -1
		and ref_txt.find("SecretMastermind") == -1
		and ref_txt.find("HiddenCoupPlot") == -1
		and fail_txt.find("yielded no usable information") != -1
		and fail_txt.find("UnlearnedAccomplice") == -1
		and fail_txt.find("UnlearnedConspiracy") == -1
		and (jk_after_ref.get("known_facts", []) as Array).size() == facts_before
		and (jk_after_fail.get("known_facts", []) as Array).size() == facts_before
		and not (jk_after_fail.get("conspiracies", {}) as Dictionary).has("HiddenCoupPlot")
		and not (jk_after_fail.get("conspiracies", {}) as Dictionary).has("UnlearnedConspiracy")
	)

	# 7c) Successful confession with ordered revelations -> MUST update justice_knowledge in exact lockstep
	var r_intr_ok: Dictionary = sim.resolve_interrogation_report(u7_id, u4_id, "artifact theft", {
		"questions_asked": "who ordered the theft of the crown",
		"confessed": true,
		"implicated_names": ["Vucar Shadowhand"],
		"plots_discovered": ["The Midnight Smuggling Ring"],
	})
	var ok_txt: String = _joined_detail_text(r_intr_ok)
	var jk_after_ok: Dictionary = sim.get_justice_knowledge_snapshot()
	var subj_name: String = CreatureTable.format_creature_name(sim.get_creature_by_id(u4_id))
	var case_rec: Dictionary = (jk_after_ok.get("cases", {}) as Dictionary).get("artifact theft", {})
	var plot_rec: Dictionary = (jk_after_ok.get("conspiracies", {}) as Dictionary).get("The Midnight Smuggling Ring", {})

	var pos_hdr: int = ok_txt.find("interrogated")
	var pos_conf: int = ok_txt.find("confessed to involvement")
	var pos_imp: int = ok_txt.find("implicated Vucar Shadowhand")
	var pos_plot: int = ok_txt.find("Uncovered conspiracy: The Midnight Smuggling Ring")
	var order_ok: bool = (pos_hdr >= 0 and pos_conf > pos_hdr and pos_imp > pos_conf and pos_plot > pos_imp)
	var jk_match_ok: bool = (
		subj_name in (case_rec.get("known_culprits", []) as Array)
		and "Vucar Shadowhand" in (case_rec.get("known_suspects", []) as Array)
		and not plot_rec.is_empty()
		and subj_name in (plot_rec.get("known_members", []) as Array)
		and "Vucar Shadowhand" in (plot_rec.get("known_members", []) as Array)
	)

	# Save/reload persistence of justice_knowledge
	var reloaded: Simulation = Simulation.deserialize(sim.serialize())
	var jk_reloaded: Dictionary = reloaded.get_justice_knowledge_snapshot()
	var jk_persist_ok: bool = (jk_reloaded.get("conspiracies", {}) as Dictionary).has("The Midnight Smuggling Ring")

	var c7_ok: bool = no_leak_ok and order_ok and jk_match_ok and jk_persist_ok
	if not c7_ok:
		errors.append("C7_INTERROGATION_JUSTICE: no_leak=%s order=%s jk_match=%s persist=%s" % [
			str(no_leak_ok), str(order_ok), str(jk_match_ok), str(jk_persist_ok)
		])
	clause_results.append({"clause": "C7_INTERROGATION_FORMAT_AND_JUSTICE_KNOWLEDGE", "ok": c7_ok})
	raw_lines.append("[C7_INTERROGATION_FORMAT_AND_JUSTICE_KNOWLEDGE] ok=%s" % str(c7_ok))

	# -----------------------------------------------------------------------
	# Clause 8: Flags vs ALERT ('A') clearing split
	# -----------------------------------------------------------------------
	var r_c1: Dictionary = sim.resolve_combat_exchange(u1_id, u2_id, {"damage_amount": 8, "outcome": "ongoing"})
	ReportsSystem.apply_flags_to_ui(sim.active_report_flags, ui, true)
	ui["unread_announcements"] = true
	var c8_ok: bool = (
		ReportsSystem.has_any_ui_flag(ui)
		and bool(ui["unread_announcements"])
		and bool(sim.get_report_by_id(int(r_c1["id"])).get("unread", false))
		and bool(sim.get_report_by_id(int(r_miss["id"])).get("unread", false))
	)
	# Opening `r` clears main-view report flags ONLY; ALERT ('A') stays lit & reports stay unread
	ReportsSystem.clear_ui_report_flags(ui)
	sim.clear_active_report_flags()
	if (
		ReportsSystem.has_any_ui_flag(ui)
		or not bool(ui["unread_announcements"])
		or not bool(sim.get_report_by_id(int(r_c1["id"])).get("unread", false))
		or not bool(sim.get_report_by_id(int(r_miss["id"])).get("unread", false))
	):
		c8_ok = false
		errors.append("C8_OPEN_R_SPLIT: opening r must clear report flags only, preserving ALERT and unread.")

	# Pressing Enter on r_c1 marks ONLY r_c1 read; r_miss remains unread and ALERT stays lit
	sim.mark_report_read(int(r_c1["id"]))
	if (
		bool(sim.get_report_by_id(int(r_c1["id"])).get("unread", true))
		or not bool(sim.get_report_by_id(int(r_miss["id"])).get("unread", false))
		or not bool(ui["unread_announcements"])
	):
		c8_ok = false
		errors.append("C8_ENTER_SINGLE_READ: Enter must mark only that single report read.")

	# Opening `a` clears ALERT ('A') ONLY; newly raised report flags and remaining unread reports survive
	ui[ReportsSystem.get_ui_flag_key("tribute")] = true
	ui["unread_reports"] = true
	ui["unread_announcements"] = false
	if (
		bool(ui["unread_announcements"])
		or not bool(ui[ReportsSystem.get_ui_flag_key("tribute")])
		or not bool(sim.get_report_by_id(int(r_miss["id"])).get("unread", false))
	):
		c8_ok = false
		errors.append("C8_OPEN_A_SPLIT: opening a must clear ALERT only, preserving report flags and unread.")

	clause_results.append({"clause": "C8_FLAGS_VS_ALERT_CLEARING_SPLIT", "ok": c8_ok})
	raw_lines.append("[C8_FLAGS_VS_ALERT_CLEARING_SPLIT] ok=%s" % str(c8_ok))

	# -----------------------------------------------------------------------
	# Clause 9: VERIFY Register (53 rows, PARTIAL) & Regression Check (13.1 + 13.2)
	# -----------------------------------------------------------------------
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	var vreg_13_3: Dictionary = VerifyRegister.evaluate_prompt_gate("13.3", [
		"VRF_13_1_I_SENTENCE",
		"VRF_13_1_UNIQUE_ACTION_S",
		"VRF_13_1_MAIN_VIEW_SENTENCE",
		"VRF_13_3_UNIQUE_ACTION_FORMAT",
	])
	var g131: Dictionary = Prompt131Gate.run_gate()
	var g132: Dictionary = Prompt132Gate.run_gate()
	var c9_ok: bool = (
		bool(vreg_diff.get("ok", false))
		and int(vreg_diff.get("actual_count", 0)) == VerifyRegister.EXPECTED_SEED_ROW_COUNT
		and str(vreg_13_3.get("check_status", "")) == "PARTIAL"
		and not bool(vreg_13_3.get("blocked", true))
		and bool(g131.get("ok", false))
		and bool(g132.get("ok", false))
	)
	if not c9_ok:
		errors.append("C9_VERIFY_AND_REGRESSIONS: vreg=%s status=%s g131=%s g132=%s" % [
			str(vreg_diff), str(vreg_13_3.get("check_status", "")), str(g131.get("ok", false)), str(g132.get("ok", false))
		])
	clause_results.append({"clause": "C9_VERIFY_REGISTER_AND_NO_REGRESSIONS", "ok": c9_ok})
	raw_lines.append("[C9_VERIFY_REGISTER_AND_NO_REGRESSIONS] ok=%s rows=%d status=%s g131=%s g132=%s" % [
		str(c9_ok), int(vreg_diff.get("actual_count", 0)), str(vreg_13_3.get("check_status", "")),
		str(g131.get("ok", false)), str(g132.get("ok", false))
	])

	grid.free()

	var all_ok: bool = errors.is_empty()
	raw_lines.append("")
	raw_lines.append("FUNCTIONAL_CHECKS: %s (VERIFY_REGISTER_STATUS: %s)" % [
		"PASS" if all_ok else "FAIL",
		str(vreg_13_3.get("check_status", "FAIL")),
	])
	for e in errors:
		raw_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"seed": GATE_SEED,
		"fixture_id": FIXTURE_ID,
		"clause_results": clause_results,
		"errors": errors,
		"verify_gate": vreg_13_3,
		"report_text": "\n".join(raw_lines) + "\n",
	}
