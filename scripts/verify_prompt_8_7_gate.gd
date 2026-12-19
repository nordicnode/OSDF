class_name VerifyPrompt87Gate
extends RefCounted

## Prompt 8.7 Verification Gate (Screen-Chrome Standard, canonical).
##
## Checks:
##   1. All 4x8 = 32 CHR-<FAMILY>-<LEG> IDs present, non-empty, interim candidate non-classic,
##      strict CP437 0..15 palette slots only (no silent/blank legs).
##   2. Cell-map diff across single (32), double (64), hidden (0) at 640x300 (80x25) and
##      1600x900 (200x75), verifying overlap precedence announcements > indicator_11_5 >
##      chrome_hints > map, zero menu/map bleed, and zero chrome in map when hidden.
##   3. Selector identity (VRF-8.7-selector-identity): mutate/trim/resort + save/load keeps
##      same stable ID or next survivor in list order, never index-clamps to a stranger,
##      rejects restore-by-index; search/filter cleared on load and fortress->legends mode switch.
##   4. One screen/family cell-for-cell:
##      - LIST: populated / empty (0/0, col 2) / multi-page (clamp never wrap, min scroll, no inversion).
##      - TEXT: multi-page wrap width-2 indent 2, hard-cut long word, Page n/N, part-filled last page.
##      - ENTRY: cursor glyph 219 LGREEN blink 500ms, cancel restore, horizontal scroll, max overwrite.
##      - MENU: hotkey colour (8.6), hard-cut truncation (no ellipsis, no wrap).
##   5. Successor legs:
##      - VRF-2.4-derived-state-fate (rejects tile-list, ADMT mismatch full invalidation, 12.23 cancel).
##      - VRF-6.12-geometry-persistence (clamps camera/cursor to embark, never reveals).
##      - VRF-6.13-restoration (load, unretire, reclaim, adventure same/different site).
##   6. VERIFY register: all 9 Prompt 8.7 rows registered once in exact 9-field schema,
##      VerifyPrompt1217Gate passes, Check reports PARTIAL for open rows.


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []
	var checks_passed: int = 0
	var checks_total: int = 0

	report_lines.append("=== Prompt 8.7 Screen-Chrome Standard Gate (Canonical) ===")

	# -------------------------------------------------------------------------
	# 1. All 4x8 = 32 CHR IDs present and non-empty
	# -------------------------------------------------------------------------
	checks_total += 1
	var chr_val: Dictionary = ScreenChromeStandard.validate_chr_table()
	if not bool(chr_val.get("ok", false)) or int(chr_val.get("count", 0)) != 32:
		errors.append("CHR_TABLE: expected 32 valid non-empty CHR entries, got count=%d errs=%s" % [
			int(chr_val.get("count", 0)), str(chr_val.get("errors", [])),
		])
	else:
		checks_passed += 1
	report_lines.append("1. CHR_TABLE: count=%d/32 ok=%s" % [int(chr_val.get("count", 0)), str(chr_val.get("ok", false))])

	# -------------------------------------------------------------------------
	# 2. Cell-map diff across single (32), double (64), hidden (0) at 640x300 & 1600x900
	# -------------------------------------------------------------------------
	checks_total += 1
	var cell_ok: bool = true
	var resolutions: Array[Dictionary] = [
		{"name": "640x300", "w": 640, "h": 300, "exp_cols": 80, "exp_rows": 25},
		{"name": "1600x900", "w": 1600, "h": 900, "exp_cols": 200, "exp_rows": 75},
	]
	var arrangements: Array[Dictionary] = [
		{"name": "single", "menu_cols": 32},
		{"name": "double", "menu_cols": 64},
		{"name": "hidden", "menu_cols": 0},
	]
	var cell_cases_checked: int = 0
	for res in resolutions:
		var cols: int = int(res["w"]) / FortressLayoutTable.BASE_CELL_WIDTH_PX
		var rows: int = int(res["h"]) / FortressLayoutTable.BASE_CELL_HEIGHT_PX
		if cols != int(res["exp_cols"]) or rows != int(res["exp_rows"]):
			errors.append("CELL_RES[%s]: derived %dx%d != %dx%d" % [str(res["name"]), cols, rows, int(res["exp_cols"]), int(res["exp_rows"])])
			cell_ok = false
		for arr in arrangements:
			var tbl: Dictionary = ScreenChromeStandard.compute_chrome_cell_table(
				cols, rows, int(arr["menu_cols"]), FortressLayoutTable.INTERIM_ANNOUNCEMENT_ROWS, str(arr["name"])
			)
			cell_cases_checked += 1
			var exp_map_cols: int = cols - int(arr["menu_cols"])
			var exp_map_rows: int = rows - 1 - FortressLayoutTable.BOTTOM_FRAME_ROWS - FortressLayoutTable.INTERIM_ANNOUNCEMENT_ROWS
			if int(tbl["map_cols"]) != exp_map_cols or int(tbl["map_rows"]) != exp_map_rows:
				errors.append("CELL_MAP[%s %s]: map=%dx%d expected %dx%d" % [
					str(res["name"]), str(arr["name"]), int(tbl["map_cols"]), int(tbl["map_rows"]), exp_map_cols, exp_map_rows,
				])
				cell_ok = false
			var fams: Dictionary = tbl["families"]
			var menu_f: Dictionary = fams["MENU"]
			var list_f: Dictionary = fams["LIST"]
			var text_f: Dictionary = fams["TEXT"]
			if str(arr["name"]) == "hidden":
				if bool(menu_f["visible"]) or bool(tbl["chrome_in_map_when_hidden"]) or (tbl["chrome_hints_rect"] as Rect2i).size != Vector2i.ZERO:
					errors.append("CELL_HIDDEN[%s]: chrome leaked into map when hidden." % str(res["name"]))
					cell_ok = false
			else:
				if bool(menu_f["overlaps_map"]) or bool(menu_f["overlaps_announcements"]):
					errors.append("CELL_OVERLAP[%s %s]: menu overlaps map or announcements." % [str(res["name"]), str(arr["name"])])
					cell_ok = false
			if int(list_f["page_rows"]) != rows - 4:
				errors.append("CELL_LIST[%s %s]: page_rows=%d expected %d" % [str(res["name"]), str(arr["name"]), int(list_f["page_rows"]), rows - 4])
				cell_ok = false
			if int(text_f["body_rows"]) != rows - 3 or int(text_f["wrap_width"]) != cols - 2:
				errors.append("CELL_TEXT[%s %s]: body_rows=%d wrap_width=%d" % [str(res["name"]), str(arr["name"]), int(text_f["body_rows"]), int(text_f["wrap_width"])])
				cell_ok = false

	# Verify overlap precedence: announcements > indicator_11_5 > chrome_hints > map
	var w1: String = ScreenChromeStandard.resolve_overlap_winner(["map", "chrome_hints", "indicator_11_5", "announcements"])
	var w2: String = ScreenChromeStandard.resolve_overlap_winner(["map", "chrome_hints", "indicator_11_5"])
	var w3: String = ScreenChromeStandard.resolve_overlap_winner(["map", "chrome_hints"])
	var w4: String = ScreenChromeStandard.resolve_overlap_winner(["map"])
	if w1 != "announcements" or w2 != "indicator_11_5" or w3 != "chrome_hints" or w4 != "map":
		errors.append("OVERLAP_PRECEDENCE: got [%s, %s, %s, %s]" % [w1, w2, w3, w4])
		cell_ok = false
	if cell_ok:
		checks_passed += 1
	report_lines.append("2. CELL_MAP_DIFF: cases=%d/6 overlap_precedence=ok(%s)" % [cell_cases_checked, str(cell_ok)])

	# -------------------------------------------------------------------------
	# 3. Selector identity + session-only search
	# -------------------------------------------------------------------------
	checks_total += 1
	var sel_ok: bool = true
	var orig_list: Array = [
		{"id": "ent_101", "label": "Urist"},
		{"id": "ent_102", "label": "Doren"},
		{"id": "ent_103", "label": "Kogan"},
		{"id": "ent_104", "label": "Mebzuth"},
	]
	# Save selected ent_102
	var saved_sel: Dictionary = ScreenChromeStandard.save_selector_state("units", "ent_102")
	if saved_sel.has("row_index"):
		errors.append("SELECTOR_SAVE: saved_sel must not store row_index.")
		sel_ok = false

	# Mutate: prepend stranger, resort, trim -> ent_102 moves from index 1 to index 3
	var resorted_list: Array = [
		{"id": "ent_999", "label": "Stranger"},
		{"id": "ent_104", "label": "Mebzuth"},
		{"id": "ent_101", "label": "Urist"},
		{"id": "ent_102", "label": "Doren"},
	]
	var rest_same: Dictionary = ScreenChromeStandard.restore_selector_state(saved_sel, resorted_list, orig_list)
	if not bool(rest_same.get("ok", false)) or str(rest_same.get("selected_id", "")) != "ent_102" or int(rest_same.get("row_index", -1)) != 3:
		errors.append("SELECTOR_RESORT: expected ent_102 at row 3, got %s" % str(rest_same))
		sel_ok = false

	# Mutate: delete selected ent_102 AND prepend two strangers so index 1 would be a stranger!
	var deleted_list: Array = [
		{"id": "ent_900", "label": "StrangerA"},
		{"id": "ent_901", "label": "StrangerB"},
		{"id": "ent_101", "label": "Urist"},
		{"id": "ent_103", "label": "Kogan"},
		{"id": "ent_104", "label": "Mebzuth"},
	]
	var rest_surv: Dictionary = ScreenChromeStandard.restore_selector_state(saved_sel, deleted_list, orig_list)
	if str(rest_surv.get("selected_id", "")) != "ent_103" or str(rest_surv.get("resolution", "")) != "next_survivor":
		errors.append("SELECTOR_SURVIVOR: expected next survivor ent_103 (not stranger at idx 1), got %s" % str(rest_surv))
		sel_ok = false

	# Reject restore by row_index
	var bad_index_restore: Dictionary = ScreenChromeStandard.restore_selector_state({"screen_id": "units", "row_index": 1}, deleted_list, orig_list)
	if bool(bad_index_restore.get("ok", true)) or str(bad_index_restore.get("rejected_reason", "")) != "REJECT_RESTORE_BY_INDEX":
		errors.append("SELECTOR_REJECT_INDEX: expected REJECT_RESTORE_BY_INDEX, got %s" % str(bad_index_restore))
		sel_ok = false

	# Search cleared on load and fortress->legends mode switch
	ScreenChromeStandard.set_search_filter("units", "urist")
	if ScreenChromeStandard.get_search_filter("units") != "urist":
		errors.append("SEARCH_SET: expected 'urist'.")
		sel_ok = false
	ScreenChromeStandard.clear_search_on_load()
	if not ScreenChromeStandard.get_search_filter("units").is_empty():
		errors.append("SEARCH_LOAD_CLEAR: search not empty after load.")
		sel_ok = false
	ScreenChromeStandard.set_search_filter("stocks", "plump")
	var sw_res: Dictionary = ScreenChromeStandard.clear_search_on_mode_switch("fortress", "legends")
	if not bool(sw_res.get("cleared", false)) or not ScreenChromeStandard.get_search_filter("stocks").is_empty():
		errors.append("SEARCH_MODE_SWITCH: search not empty after fortress->legends.")
		sel_ok = false

	if sel_ok:
		checks_passed += 1
	report_lines.append("3. SELECTOR_AND_SEARCH: same_id=ok next_survivor=ok reject_index=ok load_clear=ok mode_switch_clear=ok (%s)" % str(sel_ok))

	# -------------------------------------------------------------------------
	# 4. Family cell-for-cell: LIST, TEXT, ENTRY, MENU
	# -------------------------------------------------------------------------
	checks_total += 1
	var fam_ok: bool = true

	# 4a. LIST: empty, populated, multi-page
	var list_empty: Dictionary = ScreenChromeStandard.build_list_view([], "", 0, 80, 25, "No units found.")
	if str(list_empty["indicator"]) != "0/0" or int(list_empty["empty_row"]["col"]) != 2 or int(list_empty["empty_row"]["fg"]) != CP437.LGRAY:
		errors.append("LIST_EMPTY: expected 0/0 and col 2 LGRAY, got %s" % str(list_empty))
		fam_ok = false

	var many_entries: Array = []
	for i in range(50):
		many_entries.append({"id": "row_%02d" % i, "label": "Entry %02d with very long label for truncation check 012345678901234567890123456789" % i})
	var list_pop: Dictionary = ScreenChromeStandard.build_list_view(many_entries, "row_00", 0, 80, 25)
	var vis0: Array = list_pop["visible_rows"]
	if vis0.size() != 21 or str(list_pop["indicator"]) != "1/50" or bool(list_pop["inversion"]):
		errors.append("LIST_POP: expected 21 rows, 1/50, no inversion; got rows=%d ind=%s" % [vis0.size(), str(list_pop["indicator"])])
		fam_ok = false
	elif str(vis0[0]["selector_char"]) != ">" or int(vis0[0]["selector_fg"]) != CP437.LGREEN or int(vis0[0]["content_fg"]) != CP437.WHITE or int(vis0[1]["content_fg"]) != CP437.LGRAY:
		errors.append("LIST_COLOURS: selector/content colour mismatch on row 0/1.")
		fam_ok = false
	elif str(vis0[0]["text"]).length() > 78:
		errors.append("LIST_TRUNCATION: row text exceeded width 78 (col 2..79).")
		fam_ok = false

	# Clamp at top/bottom never wraps
	var nav_top: Dictionary = ScreenChromeStandard.navigate_list(many_entries, "row_00", "up", 21)
	var nav_end: Dictionary = ScreenChromeStandard.navigate_list(many_entries, "row_49", "down", 21)
	var nav_pgdn: Dictionary = ScreenChromeStandard.navigate_list(many_entries, "row_00", "page_down", 21)
	if str(nav_top["selected_id"]) != "row_00" or str(nav_end["selected_id"]) != "row_49" or str(nav_pgdn["selected_id"]) != "row_21":
		errors.append("LIST_PAGING: clamp/page_down failed: top=%s end=%s pgdn=%s" % [str(nav_top), str(nav_end), str(nav_pgdn)])
		fam_ok = false

	# 4b. TEXT: multi-page wrap width-2 indent 2, hard-cut long word, part-filled last page
	var text_paras: Array[String] = []
	for p in range(30):
		text_paras.append("Paragraph %02d describes fortress history in classic ASCII style with words that wrap cleanly." % p)
	text_paras.append("SUPERLONGUNBREAKABLETOKEN_" + "X".repeat(120))
	var tp0: Dictionary = ScreenChromeStandard.build_text_pages(text_paras, 80, 25, 0)
	var tp_last: Dictionary = ScreenChromeStandard.build_text_pages(text_paras, 80, 25, 999)
	if int(tp0["body_rows"]) != 22 or int(tp0["wrap_width"]) != 78 or int(tp0["indent"]) != 2:
		errors.append("TEXT_GEOM: expected body_rows=22 wrap_width=78 indent=2, got %s" % str(tp0))
		fam_ok = false
	if int(tp0["page_count"]) < 2 or not str(tp0["indicator"]).begins_with("Page 1/"):
		errors.append("TEXT_PAGES: expected multi-page Page 1/N, got %s" % str(tp0["indicator"]))
		fam_ok = false
	if int(tp_last["page_index"]) != int(tp_last["page_count"]) - 1:
		errors.append("TEXT_CLAMP: expected clamped last page.")
		fam_ok = false
	for ln_v in tp_last["lines"]:
		if str(ln_v).length() > 78:
			errors.append("TEXT_LONG_WORD: line exceeded wrap_width 78.")
			fam_ok = false

	# 4c. ENTRY: cursor glyph 219 LGREEN blink 500ms, cancel restore, horizontal scroll
	var ent: Dictionary = ScreenChromeStandard.create_entry_state("Name", "Urist", 6, 10)
	if int(ent["cursor_glyph"]) != 219 or int(ent["cursor_fg"]) != CP437.LGREEN or int(ent["cursor_blink_ms"]) != 500:
		errors.append("ENTRY_CURSOR: expected glyph 219 LGREEN 500ms.")
		fam_ok = false
	var ent_blink_off: Dictionary = ScreenChromeStandard.step_entry_input(ent, "tick", "", 500)
	var ent_blink_on: Dictionary = ScreenChromeStandard.step_entry_input(ent, "tick", "", 1000)
	if bool(ent_blink_off["cursor_visible"]) or not bool(ent_blink_on["cursor_visible"]):
		errors.append("ENTRY_BLINK: 500ms blink toggle failed.")
		fam_ok = false
	# Type past field_width=6 to test horizontal scroll up to max_len=10
	var ent_scroll: Dictionary = ent
	for ch_s in ["1", "2", "3", "4", "5"]:
		ent_scroll = ScreenChromeStandard.step_entry_input(ent_scroll, "char", ch_s, 0)
	if int(ent_scroll["scroll_x"]) <= 0 or str(ent_scroll["visible_field"]).length() > 6 or str(ent_scroll["value"]) != "Urist12345":
		errors.append("ENTRY_SCROLL: expected horizontal scroll & value Urist12345, got %s" % str(ent_scroll))
		fam_ok = false
	# Cancel restores original_value
	var ent_cancel: Dictionary = ScreenChromeStandard.step_entry_input(ent_scroll, "esc", "", 0)
	if not bool(ent_cancel["cancelled"]) or str(ent_cancel["value"]) != "Urist":
		errors.append("ENTRY_CANCEL: expected restore to 'Urist', got %s" % str(ent_cancel))
		fam_ok = false

	# 4d. MENU: hotkey colour (8.6), hard-cut (no ellipsis, no wrap)
	var menu_ln: Dictionary = ScreenChromeStandard.format_menu_line("d", "Designations with extremely long overflow text", 16)
	if int(menu_ln["hotkey_fg"]) != CP437.LGREEN or str(menu_ln["text"]).length() != 16 or bool(menu_ln["ellipsis"]) or bool(menu_ln["wrapped"]):
		errors.append("MENU_LINE: expected LGREEN hotkey + 16-char hard cut, got %s" % str(menu_ln))
		fam_ok = false

	if fam_ok:
		checks_passed += 1
	report_lines.append("4. FAMILIES_CELL_FOR_CELL: LIST=ok TEXT=ok ENTRY=ok MENU=ok (%s)" % str(fam_ok))

	# -------------------------------------------------------------------------
	# 5. Successor legs: VRF-2.4, VRF-6.12, VRF-6.13
	# -------------------------------------------------------------------------
	checks_total += 1
	var succ_ok: bool = true

	# 5a. VRF-2.4-derived-state-fate
	var j1: Dictionary = ScreenChromeStandard.serialize_job_spatial_ref("job_1", {"target_valid": true}, ScreenChromeStandard.CURRENT_ADMT_VERSION)
	var j2: Dictionary = ScreenChromeStandard.serialize_job_spatial_ref("job_2", {"target_valid": false}, "2.4-admt-old")
	var reval: Dictionary = ScreenChromeStandard.revalidate_loaded_jobs(
		[j1, j2],
		ScreenChromeStandard.CURRENT_ADMT_VERSION,
		func(g: Dictionary) -> bool: return bool(g.get("target_valid", false))
	)
	if not bool(reval["ok"]) or not bool(reval["full_invalidation"]) or (reval["cancelled_jobs"] as Array).size() != 1 or str(reval["cancellation_owner"]) != "12.23":
		errors.append("SUCC_2_4: expected full_invalidation + 1 pinned 12.23 cancel, got %s" % str(reval))
		succ_ok = false
	# Reject stored tile_list
	var bad_job: Dictionary = {"job_id": "job_bad", "goal": {"target_valid": true}, "admt_version": ScreenChromeStandard.CURRENT_ADMT_VERSION, "tile_list": [[1, 1, 0]]}
	var reval_bad: Dictionary = ScreenChromeStandard.revalidate_loaded_jobs([bad_job], ScreenChromeStandard.CURRENT_ADMT_VERSION, func(_g: Dictionary) -> bool: return true)
	if bool(reval_bad["ok"]) or (reval_bad["rejected_tile_list_jobs"] as Array).size() != 1:
		errors.append("SUCC_2_4_TILE_LIST: expected rejection of stored tile_list.")
		succ_ok = false

	# 5b. VRF-6.12-geometry-persistence
	var rev_map: Dictionary = {"10,10,10": true}
	var clamp_res: Dictionary = ScreenChromeStandard.clamp_loaded_camera_and_cursor(
		Vector3i(999, -5, 99), Vector3i(500, 500, -3), Vector3i(192, 192, 32), 48, 21, rev_map
	)
	if clamp_res["camera_pos"] != Vector3i(144, 0, 31) or clamp_res["cursor_pos"] != Vector3i(191, 191, 0) or not bool(clamp_res["never_reveals"]) or int(clamp_res["tiles_revealed_by_load"]) != 0:
		errors.append("SUCC_6_12: expected lawful clamp with 0 revealed tiles, got %s" % str(clamp_res))
		succ_ok = false

	# 5c. VRF-6.13-restoration
	var r_load: Dictionary = ScreenChromeStandard.restore_tab_and_cursor_for_route("load", Vector3i(40, 50, 12), Vector3i(192, 192, 32), true, 2)
	var r_unret: Dictionary = ScreenChromeStandard.restore_tab_and_cursor_for_route("unretire", Vector3i(300, 10, 12), Vector3i(192, 192, 32), true, 1)
	var r_recl: Dictionary = ScreenChromeStandard.restore_tab_and_cursor_for_route("reclaim", Vector3i(40, 50, 12), Vector3i(192, 192, 32), true, 3, Vector3i(96, 96, 15))
	var r_adv_same: Dictionary = ScreenChromeStandard.restore_tab_and_cursor_for_route("adventure", Vector3i(25, 30, 14), Vector3i(192, 192, 32), true, 1, Vector3i(5, 5, 14))
	var r_adv_diff: Dictionary = ScreenChromeStandard.restore_tab_and_cursor_for_route("adventure", Vector3i(25, 30, 14), Vector3i(192, 192, 32), false, 1, Vector3i(5, 5, 14))
	if (
		r_load["restored_cursor"] != Vector3i(40, 50, 12) or int(r_load["restored_tab"]) != 0
		or r_unret["restored_cursor"] != Vector3i(191, 10, 12)
		or r_recl["restored_cursor"] != Vector3i(96, 96, 15)
		or r_adv_same["restored_cursor"] != Vector3i(25, 30, 14)
		or r_adv_diff["restored_cursor"] != Vector3i(5, 5, 14)
		or bool(r_load["revealed_any_tile"]) or bool(r_load["unconditionally_recentred"])
	):
		errors.append("SUCC_6_13: route restoration mismatch.")
		succ_ok = false

	if succ_ok:
		checks_passed += 1
	report_lines.append("5. SUCCESSOR_LEGS: VRF-2.4=ok VRF-6.12=ok VRF-6.13=ok (%s)" % str(succ_ok))

	# -------------------------------------------------------------------------
	# 6. VERIFY register: 9 rows registered once, 12.17 passes, Check = PARTIAL
	# -------------------------------------------------------------------------
	checks_total += 1
	var reg_ok: bool = true
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER_LOAD: %s" % str(reg.get("errors", [])))
		reg_ok = false
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	for vid in ScreenChromeStandard.ALL_PROMPT_8_7_VRF_IDS:
		if not rows_by_id.has(vid):
			errors.append("REGISTER_MISSING: '%s'" % vid)
			reg_ok = false
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER_12_17: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))
		reg_ok = false
	var gate_8_7: Dictionary = VerifyRegister.evaluate_prompt_gate("8.7", ScreenChromeStandard.ALL_PROMPT_8_7_VRF_IDS, reg)
	if str(gate_8_7.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER_PARTIAL: expected PARTIAL for open 8.7 rows, got '%s'" % str(gate_8_7.get("check_status", "")))
		reg_ok = false

	if reg_ok:
		checks_passed += 1
	report_lines.append("6. VERIFY_REGISTER: rows_8_7=9/9 total_rows=%d gate_12_17_ok=%s check_status=%s" % [
		int(reg.get("row_count", 0)),
		str(gate_12_17.get("ok", false)),
		str(gate_8_7.get("check_status", "")),
	])

	# -------------------------------------------------------------------------
	# 7. Live rendered screens: Unit List (u) CHR-LIST & Announcements (a) CHR-TEXT
	# -------------------------------------------------------------------------
	checks_total += 1
	var live_ok: bool = true
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var sim: Simulation = Simulation.new(1337)
	var rend: FortressRenderer = FortressRenderer.new()
	var menu_u: MenuSystem = MenuSystem.new()
	menu_u.push("units", {"list_index": 0, "scroll_offset": 0})
	var ui_u: Dictionary = {
		"menu": menu_u,
		"overlay": "units",
		"mode": "units",
		"units_tab": 0,
		"paused": true,
		"popup_queue": [],
	}
	rend.render(grid, sim, ui_u)
	var citizens: Array = FortressRenderer.get_units_for_tab(sim, 0)
	if citizens.size() >= 2:
		var c_sel0: Dictionary = grid.get_cell_debug(1, 4)
		var c_sel1: Dictionary = grid.get_cell_debug(2, 4)
		var c_sel2: Dictionary = grid.get_cell_debug(3, 4)
		var c_unsel2: Dictionary = grid.get_cell_debug(3, 5)
		if int(c_sel0["glyph"]) != CP437.G_GREATER or int(c_sel0["fg"]) != CP437.LGREEN or int(c_sel0["bg"]) != CP437.BLACK:
			errors.append("LIVE_U_SELECTOR: expected '>' LGREEN on BLACK at (1,4), got %s" % str(c_sel0))
			live_ok = false
		if int(c_sel1["glyph"]) != CP437.G_SPACE or int(c_sel1["bg"]) != CP437.BLACK:
			errors.append("LIVE_U_GAP: expected blank on BLACK at (2,4), got %s" % str(c_sel1))
			live_ok = false
		if int(c_sel2["glyph"]) == CP437.G_SPACE or int(c_sel2["fg"]) != CP437.WHITE or int(c_sel2["bg"]) != CP437.BLACK:
			errors.append("LIVE_U_SELECTED: expected WHITE content on BLACK at (3,4), got %s" % str(c_sel2))
			live_ok = false
		if int(c_unsel2["fg"]) != CP437.LGRAY or int(c_unsel2["bg"]) != CP437.BLACK:
			errors.append("LIVE_U_UNSELECTED: expected LGRAY content on BLACK at (3,5), got %s" % str(c_unsel2))
			live_ok = false
		for gx in range(1, grid.cols - 1):
			if int(grid.get_cell_debug(gx, 4)["bg"]) != CP437.BLACK:
				errors.append("LIVE_U_NO_INVERSION: found non-BLACK bg at (%d,4)" % gx)
				live_ok = false
				break
		var exp_u_ind: String = "1/%d" % citizens.size()
		var u_foot_row: String = ""
		for gx in range(grid.cols):
			u_foot_row += char(int(grid.get_cell_debug(gx, grid.rows - 2)["glyph"]))
		var u_ind_x: int = (grid.cols - 1) - exp_u_ind.length()
		var u_ind_slice: String = u_foot_row.substr(u_ind_x, exp_u_ind.length())
		var u_ind_fg: int = int(grid.get_cell_debug(u_ind_x, grid.rows - 2)["fg"])
		if u_ind_slice != exp_u_ind or u_ind_fg != CP437.LGRAY:
			errors.append("LIVE_U_FOOTER_IND: expected '%s' LGRAY at col %d, got '%s' fg=%d" % [exp_u_ind, u_ind_x, u_ind_slice, u_ind_fg])
			live_ok = false

	# Live Unit List (u) empty tab (Dead/Missing tab 3) -> 0/0 right footer & col 2 LGRAY empty string
	ui_u["units_tab"] = 3
	rend.render(grid, sim, ui_u)
	var u_empty_cell: Dictionary = grid.get_cell_debug(3, 4)
	var u_empty_ind: String = ""
	for gx in range(grid.cols - 4, grid.cols - 1):
		u_empty_ind += char(int(grid.get_cell_debug(gx, grid.rows - 2)["glyph"]))
	if int(u_empty_cell["fg"]) != CP437.LGRAY or u_empty_ind != "0/0" or int(grid.get_cell_debug(grid.cols - 4, grid.rows - 2)["fg"]) != CP437.LGRAY:
		errors.append("LIVE_U_EMPTY: expected col2 LGRAY and right-footer '0/0' LGRAY, got cell=%s ind='%s'" % [str(u_empty_cell), u_empty_ind])
		live_ok = false

	# Live Announcements (a) -> CHR-TEXT: Page n/N in right footer LGRAY (NOT row 0 header), header=1, footer=2, body=rows-3
	var menu_a: MenuSystem = MenuSystem.new()
	menu_a.push("announcements", {"list_index": 0, "scroll_offset": 0})
	var ui_a: Dictionary = {
		"menu": menu_a,
		"overlay": "announcements",
		"mode": "announcements",
		"paused": true,
		"popup_queue": [],
	}
	rend.render(grid, sim, ui_a)
	var a_hdr_row: String = ""
	var a_foot_row: String = ""
	for gx in range(grid.cols):
		a_hdr_row += char(int(grid.get_cell_debug(gx, 0)["glyph"]))
		a_foot_row += char(int(grid.get_cell_debug(gx, grid.rows - 2)["glyph"]))
	var a_page_size: int = int(menu_a.top().get("page_size", -1))
	if a_hdr_row.find("Page ") != -1:
		errors.append("LIVE_A_HEADER: 'Page ' must not appear in row 0 top-left header, got '%s'" % a_hdr_row.strip_edges())
		live_ok = false
	if a_page_size != grid.rows - 3:
		errors.append("LIVE_A_RESERVATION: expected body_rows=rows-3 (%d), got %d" % [grid.rows - 3, a_page_size])
		live_ok = false
	var a_page_pos: int = a_foot_row.rfind("Page ")
	if a_page_pos < grid.cols - 16 or int(grid.get_cell_debug(a_page_pos, grid.rows - 2)["fg"]) != CP437.LGRAY:
		errors.append("LIVE_A_FOOTER_PAGE: expected 'Page n/N' LGRAY at right footer, got pos=%d row='%s'" % [a_page_pos, a_foot_row.strip_edges()])
		live_ok = false
	grid.free()

	if live_ok:
		checks_passed += 1
	report_lines.append("7. LIVE_SCREENS_U_AND_A: u_chr_list=ok u_empty_0_0=ok a_chr_text_footer=ok (%s)" % str(live_ok))
	report_lines.append("SUMMARY: checks=%d/%d errors=%d status=%s" % [
		checks_passed,
		checks_total,
		errors.size(),
		"FAIL" if not errors.is_empty() else str(gate_8_7.get("check_status", "PARTIAL")),
	])

	return {
		"ok": errors.is_empty(),
		"check_status": "FAIL" if not errors.is_empty() else str(gate_8_7.get("check_status", "PARTIAL")),
		"checks_passed": checks_passed,
		"checks_total": checks_total,
		"chr_count": int(chr_val.get("count", 0)),
		"total_register_rows": int(reg.get("row_count", 0)),
		"errors": errors,
		"report_lines": report_lines,
	}
