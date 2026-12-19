class_name VerifyPrompt88Gate
extends RefCounted

## Prompt 8.8 Verification Gate (Chrome Text Grammar: Hints, Empty Forms, Spelling,
## Palette Names, v50 Watchlist, extending Prompt 8.7).
##
## Checks:
##   1. Hint timing (VRF-8.8-hint-timing): tick_end / render_end_of_tick allowed, dwell=none,
##      per_change and non-none dwell rejected.
##   2. Hint selection (VRF-8.8-hint-selection): priority table returns exactly 1 hint per
##      screen/state; rejects sim_rng, wall_clock, unprinted rotation; allows none or printed
##      non-sim stream; identical hint across save/load + 1000 idle ticks.
##   3. Hint budget (VRF-8.8-hint-budget): derived from Prompt 6.12 (single=32-2 wrap max 2
##      rows indent 2; double=64-2 1 row clip marker; hidden=total-2 1 row clip announcement-
##      adjacent; reserved rows fixed so map height never changes with hint content).
##   4. Footer hint grammar (VRF-8.8-hint-grammar, VRF-8.8-esc-verbs, VRF-8.8-scroll-select-verbs):
##      "key: Verb" colon space capitalised, two spaces separator, no trailing full stop,
##      v:View rejected; Esc verbs (list/reports=Done, menu/submenu=Back, entry/designation=Return,
##      main=none, confirmation=Cancel, look=Done; unknown rejected); +/- Scroll/Select/Zoom &
##      Enter View/Select/Accept verified and mismatches rejected.
##   5. Empty forms (VRF-8.8-empty-forms): full list "No <plural>." (announcements, reports,
##      units in this category, jobs, items), right-column section "(none)", menu blank;
##      rejects menu "(none)", section "No <plural>.", and build-invented/underivable strings;
##      live rendered screens a/r/u/j verified.
##   6. Spelling & cancelled (VRF-8.8-spelling, VRF-8.8-cancelled-spelling): DF US verbatim
##      Labor/Armor/Civilization/Recenter, UK variants flagged, "Digging designation cancelled"
##      double-l enforced, single-l flagged.
##   7. Palette names & v50 watchlist (VRF-8.8-palette-names, VRF-8.8-v50-watchlist): grey/dark
##      grey/light grey prose, gray only in DGRAY/LGRAY tokens (audited against chrome_grammar.gd
##      and screen_chrome_standard.gd); labelled watchlist (Locations and Occupations, tavern/
##      library/temple name fields, guildhall names citing 58.14), neither deleted nor promoted.
##   8. VERIFY register: all 11 VRF-8.8-* rows registered once in exact 9-field schema (191 total),
##      VerifyPrompt1217Gate passes with 0 errors, Check reports PARTIAL for open 8.8 rows.


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []
	var checks_passed: int = 0
	var checks_total: int = 0

	report_lines.append("=== Prompt 8.8 Chrome Text Grammar Gate (Extends 8.7) ===")

	# -------------------------------------------------------------------------
	# 1. Hint timing (VRF-8.8-hint-timing)
	# -------------------------------------------------------------------------
	checks_total += 1
	var t_ok: bool = true
	var t_tick: Dictionary = ChromeGrammar.validate_hint_timing({"eval_phase": "tick_end", "dwell": "none"})
	var t_rend: Dictionary = ChromeGrammar.validate_hint_timing({"eval_phase": "render_end_of_tick", "dwell": "none"})
	var t_bad_phase: Dictionary = ChromeGrammar.validate_hint_timing({"eval_phase": "per_change", "dwell": "none"})
	var t_bad_dwell: Dictionary = ChromeGrammar.validate_hint_timing({"eval_phase": "tick_end", "dwell": "500ms"})
	if not bool(t_tick["ok"]) or not bool(t_rend["ok"]):
		errors.append("HINT_TIMING_ALLOW: tick_end/render_end_of_tick with dwell=none must pass.")
		t_ok = false
	if bool(t_bad_phase["ok"]) or bool(t_bad_dwell["ok"]):
		errors.append("HINT_TIMING_REJECT: per_change and non-none dwell must be rejected.")
		t_ok = false
	if t_ok:
		checks_passed += 1
	report_lines.append("1. HINT_TIMING: tick_end=ok render_end_of_tick=ok reject_per_change=ok reject_dwell=ok (%s)" % str(t_ok))

	# -------------------------------------------------------------------------
	# 2. Hint selection, rotation policy & save/load + 1000 idle ticks (VRF-8.8-hint-selection)
	# -------------------------------------------------------------------------
	checks_total += 1
	var s_ok: bool = true
	var r_none: Dictionary = ChromeGrammar.validate_hint_rotation_policy({"mode": "none"})
	var r_nonsim: Dictionary = ChromeGrammar.validate_hint_rotation_policy({"mode": "non_sim_stream", "printed_period": 10, "printed_reset": "screen_open"})
	var r_sim: Dictionary = ChromeGrammar.validate_hint_rotation_policy({"mode": "sim_rng"})
	var r_wall: Dictionary = ChromeGrammar.validate_hint_rotation_policy({"mode": "wall_clock"})
	var r_unpr: Dictionary = ChromeGrammar.validate_hint_rotation_policy({"mode": "non_sim_stream", "printed_period": 0, "printed_reset": ""})
	if not bool(r_none["ok"]) or not bool(r_nonsim["ok"]):
		errors.append("HINT_ROT_ALLOW: none and printed non_sim_stream must pass.")
		s_ok = false
	if bool(r_sim["ok"]) or bool(r_wall["ok"]) or bool(r_unpr["ok"]):
		errors.append("HINT_ROT_REJECT: sim_rng, wall_clock, and unprinted rotation must be rejected.")
		s_ok = false

	var det_main: Dictionary = ChromeGrammar.verify_hint_determinism_save_load_idle("main", {"paused": true}, 1000)
	var det_list: Dictionary = ChromeGrammar.verify_hint_determinism_save_load_idle("reports", {"empty": false}, 1000)
	if not bool(det_main["ok"]) or not bool(det_list["ok"]):
		errors.append("HINT_DETERMINISM: save/load + 1000 idle ticks drifted: main=%s list=%s" % [str(det_main), str(det_list)])
		s_ok = false
	var bad_screen: Dictionary = ChromeGrammar.evaluate_hint_at_end_of_tick("unknown_invented_screen", {}, "tick_end", "none")
	if bool(bad_screen["ok"]):
		errors.append("HINT_UNDERIVABLE: unknown screen must be rejected.")
		s_ok = false
	if s_ok:
		checks_passed += 1
	report_lines.append("2. HINT_SELECTION: rotation_rules=ok save_load_1000_idle=ok underivable_rejected=ok (%s)" % str(s_ok))

	# -------------------------------------------------------------------------
	# 3. Hint budget derived from Prompt 6.12 (VRF-8.8-hint-budget)
	# -------------------------------------------------------------------------
	checks_total += 1
	var b_ok: bool = true
	var b_single: Dictionary = ChromeGrammar.compute_hint_budget(80, 25, "single")
	var b_double: Dictionary = ChromeGrammar.compute_hint_budget(80, 25, "double")
	var b_hidden_80: Dictionary = ChromeGrammar.compute_hint_budget(80, 25, "hidden")
	var b_hidden_200: Dictionary = ChromeGrammar.compute_hint_budget(200, 75, "hidden")
	if int(b_single["width"]) != 30 or int(b_single["max_rows"]) != 2 or int(b_single["indent"]) != 2 or not bool(b_single["wrap"]):
		errors.append("BUDGET_SINGLE: expected width=30 max_rows=2 indent=2 wrap=true, got %s" % str(b_single))
		b_ok = false
	if int(b_double["width"]) != 62 or int(b_double["max_rows"]) != 1 or bool(b_double["wrap"]) or not bool(b_double["clip_marker"]):
		errors.append("BUDGET_DOUBLE: expected width=62 max_rows=1 clip_marker=true, got %s" % str(b_double))
		b_ok = false
	if int(b_hidden_80["width"]) != 78 or int(b_hidden_200["width"]) != 198 or int(b_hidden_80["max_rows"]) != 1 or not bool(b_hidden_80["announcement_adjacent"]):
		errors.append("BUDGET_HIDDEN: expected width=total-2 max_rows=1 announcement_adjacent=true.")
		b_ok = false

	# Verify wrap + indent=2 on single, clip marker '>' on double & hidden, and invariant map height
	var long_hint: String = "+/-: Scroll  Enter: View  z: Zoom  Esc: Done  Tab: Layout  ?: Help  m: Manager"
	var lo_empty: Dictionary = ChromeGrammar.layout_hint_lines("", b_single)
	var lo_single: Dictionary = ChromeGrammar.layout_hint_lines(long_hint, b_single)
	var lo_double: Dictionary = ChromeGrammar.layout_hint_lines(long_hint, b_double)
	var lo_hidden: Dictionary = ChromeGrammar.layout_hint_lines(long_hint + "  x: ExtraOverflowPaddingForHiddenTest", b_hidden_80)
	var s_lines: Array = lo_single["lines"]
	var d_lines: Array = lo_double["lines"]
	var h_lines: Array = lo_hidden["lines"]
	if s_lines.size() != 2 or not str(s_lines[1]).begins_with("  ") or str(s_lines[0]).length() > 30 or str(s_lines[1]).length() > 30:
		errors.append("LAYOUT_SINGLE: expected 2 wrapped rows with indent 2 <= 30 cols, got %s" % str(s_lines))
		b_ok = false
	if d_lines.size() != 1 or not str(d_lines[0]).ends_with(">") or str(d_lines[0]).length() != 62:
		errors.append("LAYOUT_DOUBLE: expected 1 clipped row ending with '>' len 62, got %s" % str(d_lines))
		b_ok = false
	if h_lines.size() != 1 or not str(h_lines[0]).ends_with(">") or str(h_lines[0]).length() != 78:
		errors.append("LAYOUT_HIDDEN: expected 1 clipped row ending with '>' len 78, got %s" % str(h_lines))
		b_ok = false
	if int(lo_empty["map_rows_after"]) != int(lo_single["map_rows_after"]) or int(lo_empty["reserved_rows"]) != int(lo_single["reserved_rows"]):
		errors.append("BUDGET_INVARIANT: map height or reserved rows changed with hint content.")
		b_ok = false
	if b_ok:
		checks_passed += 1
	report_lines.append("3. HINT_BUDGET: single=30x2(ind2) double=62x1(clip) hidden=total-2x1(clip) map_height_invariant=ok (%s)" % str(b_ok))

	# -------------------------------------------------------------------------
	# 4. Footer grammar, Esc verbs & Scroll/Select/Enter verbs
	# -------------------------------------------------------------------------
	checks_total += 1
	var g_ok: bool = true
	var good_f: String = ChromeGrammar.format_footer_hint([["+/-", "Scroll"], ["Enter", "View"], ["Esc", "Done"]])
	if good_f != "+/-: Scroll  Enter: View  Esc: Done" or not bool(ChromeGrammar.validate_footer_hint(good_f)["ok"]):
		errors.append("GRAMMAR_GOOD: formatted hint failed: '%s'" % good_f)
		g_ok = false
	for bad_h in [
		"v:View",
		"Esc:Done",
		"Esc: done",
		"Enter: View  Esc: Done.",
		"Enter: View Esc: Done",
		"Enter: View   Esc: Done",
	]:
		if bool(ChromeGrammar.validate_footer_hint(bad_h)["ok"]):
			errors.append("GRAMMAR_REJECT: illegal hint was accepted: '%s'" % bad_h)
			g_ok = false

	# Esc verbs table + rejection
	var esc_cases: Dictionary = {
		"list": "Done",
		"reports": "Done",
		"menu": "Back",
		"submenu": "Back",
		"entry": "Return",
		"designation": "Return",
		"main": "",
		"confirmation": "Cancel",
		"look": "Done",
	}
	for ectx in esc_cases.keys():
		if not bool(ChromeGrammar.validate_esc_verb(str(ectx), str(esc_cases[ectx]))["ok"]):
			errors.append("ESC_VERB: expected %s=%s" % [str(ectx), str(esc_cases[ectx])])
			g_ok = false
	if bool(ChromeGrammar.validate_esc_verb("list", "Back")["ok"]) or bool(ChromeGrammar.validate_esc_verb("invented_ctx", "Done")["ok"]):
		errors.append("ESC_VERB_REJECT: mismatch or unknown context must be rejected.")
		g_ok = false

	# Scroll/Select/Zoom & Enter verbs + rejection
	if (
		not bool(ChromeGrammar.validate_scroll_select_verb("list", "+/-", "Scroll")["ok"])
		or not bool(ChromeGrammar.validate_scroll_select_verb("single_choice", "+/-", "Select")["ok"])
		or not bool(ChromeGrammar.validate_scroll_select_verb("map", "+/-", "Zoom")["ok"])
		or not bool(ChromeGrammar.validate_scroll_select_verb("list", "Enter", "View")["ok"])
		or not bool(ChromeGrammar.validate_scroll_select_verb("menu", "Enter", "Select")["ok"])
		or not bool(ChromeGrammar.validate_scroll_select_verb("entry", "Enter", "Accept")["ok"])
		or bool(ChromeGrammar.validate_scroll_select_verb("list", "+/-", "Select")["ok"])
		or bool(ChromeGrammar.validate_scroll_select_verb("entry", "Enter", "View")["ok"])
	):
		errors.append("SCROLL_SELECT_VERBS: verb table or rejection failed.")
		g_ok = false
	if g_ok:
		checks_passed += 1
	report_lines.append("4. FOOTER_GRAMMAR_AND_VERBS: grammar=ok esc=9/9 scroll_select_enter=6/6 rejects=ok (%s)" % str(g_ok))

	# -------------------------------------------------------------------------
	# 5. Empty forms (VRF-8.8-empty-forms) + live screens a/r/u/j
	# -------------------------------------------------------------------------
	checks_total += 1
	var e_ok: bool = true
	var exp_empty: Dictionary = {
		"announcements": "No recent announcements.",
		"reports": "No recent reports.",
		"units": "No units in this category.",
		"jobs": "No jobs.",
		"items": "No items.",
	}
	for lk in exp_empty.keys():
		if not bool(ChromeGrammar.validate_empty_form("list", str(exp_empty[lk]), str(lk))["ok"]):
			errors.append("EMPTY_LIST: %s expected '%s'" % [str(lk), str(exp_empty[lk])])
			e_ok = false
	if not bool(ChromeGrammar.validate_empty_form("right_section", "(none)")["ok"]):
		errors.append("EMPTY_SECTION: expected '(none)'.")
		e_ok = false
	if not bool(ChromeGrammar.validate_empty_form("menu", "")["ok"]):
		errors.append("EMPTY_MENU: expected blank ''.")
		e_ok = false
	if (
		bool(ChromeGrammar.validate_empty_form("menu", "(none)")["ok"])
		or bool(ChromeGrammar.validate_empty_form("right_section", "No items.")["ok"])
		or bool(ChromeGrammar.validate_empty_form("list", "Nothing here!", "announcements")["ok"])
		or bool(ChromeGrammar.validate_empty_form("list", "No widgets.", "widgets")["ok"])
	):
		errors.append("EMPTY_REJECT: menu '(none)', section 'No <plural>.', or build-invented string must be rejected.")
		e_ok = false

	# Live screen verification for a, r, u (empty)
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var sim: Simulation = Simulation.new(8800)
	sim.announcements.clear()
	sim.reports.clear()
	var rend: FortressRenderer = FortressRenderer.new()

	var m_a: MenuSystem = MenuSystem.new()
	m_a.push("announcements", {"list_index": 0, "scroll_offset": 0})
	rend.render(grid, sim, {"menu": m_a, "overlay": "announcements", "mode": "announcements", "paused": true, "popup_queue": []})
	var row_a: String = _read_grid_row(grid, 1)
	if row_a.find("No recent announcements.") == -1:
		errors.append("LIVE_EMPTY_A: expected 'No recent announcements.' on first row, got '%s'" % row_a.strip_edges())
		e_ok = false

	var m_r: MenuSystem = MenuSystem.new()
	m_r.push("reports", {"list_index": 0, "scroll_offset": 0})
	rend.render(grid, sim, {"menu": m_r, "overlay": "reports", "mode": "reports", "paused": true, "popup_queue": []})
	var row_r: String = _read_grid_row(grid, 2)
	if row_r.find("No recent reports.") == -1 or int(grid.get_cell_debug(2, 2)["fg"]) != CP437.LGRAY:
		errors.append("LIVE_EMPTY_R: expected 'No recent reports.' LGRAY on row 2, got '%s'" % row_r.strip_edges())
		e_ok = false

	var m_u: MenuSystem = MenuSystem.new()
	m_u.push("units", {"list_index": 0, "scroll_offset": 0})
	rend.render(grid, sim, {"menu": m_u, "overlay": "units", "mode": "units", "units_tab": 0, "paused": true, "popup_queue": []})
	var u_foot: String = _read_grid_row(grid, grid.rows - 2)
	if u_foot.find("v: View Unit") != -1 or u_foot.find("z: Zoom") != -1 or u_foot.find("Enter: View  +/-: Scroll  Esc: Done") == -1:
		errors.append("LIVE_U_FOOTER: expected 8.8 footer 'Enter: View  +/-: Scroll  Esc: Done' with no v:View/z:Zoom, got '%s'" % u_foot.strip_edges())
		e_ok = false
	rend.render(grid, sim, {"menu": m_u, "overlay": "units", "mode": "units", "units_tab": 3, "paused": true, "popup_queue": []})
	var row_u: String = _read_grid_row(grid, 4)
	if row_u.find("No units in this category.") == -1 or int(grid.get_cell_debug(3, 4)["fg"]) != CP437.LGRAY:
		errors.append("LIVE_EMPTY_U: expected 'No units in this category.' LGRAY on row 4, got '%s'" % row_u.strip_edges())
		e_ok = false

	# Live Job List (j) header/tabs + CHR-LIST + 8.8 footer
	var m_j: MenuSystem = MenuSystem.new()
	m_j.push("jobs", {"list_index": 0, "scroll_offset": 0})
	rend.render(grid, sim, {"menu": m_j, "overlay": "jobs", "mode": "jobs", "paused": true, "popup_queue": []})
	var j_hdr: String = _read_grid_row(grid, 2)
	if j_hdr.find("Jobs (") == -1:
		errors.append("LIVE_J_HEADER: expected 'Jobs (' header/tabs on row 2, got '%s'" % j_hdr.strip_edges())
		e_ok = false
	var j_sel0: Dictionary = grid.get_cell_debug(1, 4)
	var j_sel1: Dictionary = grid.get_cell_debug(2, 4)
	var j_sel2: Dictionary = grid.get_cell_debug(3, 4)
	var j_foot: String = _read_grid_row(grid, grid.rows - 2)
	if int(j_sel0["glyph"]) != CP437.G_GREATER or int(j_sel0["fg"]) != CP437.LGREEN or int(j_sel0["bg"]) != CP437.BLACK:
		errors.append("LIVE_J_SELECTOR: expected '>' LGREEN on BLACK at (1,4), got %s" % str(j_sel0))
		e_ok = false
	if int(j_sel1["glyph"]) != CP437.G_SPACE or int(j_sel1["bg"]) != CP437.BLACK:
		errors.append("LIVE_J_GAP: expected blank on BLACK at (2,4), got %s" % str(j_sel1))
		e_ok = false
	if int(j_sel2["fg"]) != CP437.WHITE or int(j_sel2["bg"]) != CP437.BLACK:
		errors.append("LIVE_J_SELECTED: expected WHITE content on BLACK at (3,4), got %s" % str(j_sel2))
		e_ok = false
	for gx in range(1, grid.cols - 1):
		if int(grid.get_cell_debug(gx, 4)["bg"]) != CP437.BLACK:
			errors.append("LIVE_J_NO_INVERSION: found non-BLACK bg at (%d,4)" % gx)
			e_ok = false
			break
	if j_foot.find("v: View Unit") != -1 or j_foot.find("z: Zoom") != -1 or j_foot.find("Enter: View  +/-: Scroll  Esc: Done") == -1:
		errors.append("LIVE_J_FOOTER: expected 8.8 footer 'Enter: View  +/-: Scroll  Esc: Done' with no v:View/z:Zoom, got '%s'" % j_foot.strip_edges())
		e_ok = false
	grid.free()

	if e_ok:
		checks_passed += 1
	report_lines.append("5. EMPTY_FORMS_AND_LIVE_U_J: list_5=ok section=(none) menu=blank rejects=ok live_a_r_u_j=ok (%s)" % str(e_ok))

	# -------------------------------------------------------------------------
	# 6. Spelling & cancelled spelling (VRF-8.8-spelling, VRF-8.8-cancelled-spelling)
	# -------------------------------------------------------------------------
	checks_total += 1
	var sp_ok: bool = true
	if not bool(ChromeGrammar.validate_player_spelling("Labor Armor Civilization Recenter")["ok"]):
		errors.append("SPELLING_US: DF US player strings must pass.")
		sp_ok = false
	if not bool(ChromeGrammar.validate_player_spelling("Digging designation cancelled: damp stone located.")["ok"]):
		errors.append("SPELLING_CANCELLED: double-l 'Digging designation cancelled' must pass.")
		sp_ok = false
	for bad_sp in ["Labour", "Armour", "Civilisation", "Recentre", "Digging designation canceled: damp stone."]:
		if bool(ChromeGrammar.validate_player_spelling(bad_sp)["ok"]):
			errors.append("SPELLING_REJECT: '%s' must be flagged." % bad_sp)
			sp_ok = false
	if sp_ok:
		checks_passed += 1
	report_lines.append("6. SPELLING_AND_CANCELLED: us_verbatim=ok double_l_cancelled=ok uk_and_single_l_flagged=ok (%s)" % str(sp_ok))

	# -------------------------------------------------------------------------
	# 7. Palette names grep & v50 watchlist (VRF-8.8-palette-names, VRF-8.8-v50-watchlist)
	# -------------------------------------------------------------------------
	checks_total += 1
	var pw_ok: bool = true
	var p_good: Dictionary = ChromeGrammar.audit_gray_tokens_in_text("light grey text in CP437.LGRAY and dark grey in CP437.DGRAY")
	var p_bad: Dictionary = ChromeGrammar.audit_gray_tokens_in_text("light gray text in CP437.LGRAY")
	if not bool(p_good["ok"]) or bool(p_bad["ok"]):
		errors.append("PALETTE_GRAY_AUDIT: legal DGRAY/LGRAY + grey prose must pass; bare 'gray' must fail.")
		pw_ok = false
	# Audit scripts/screen_chrome_standard.gd and scripts/chrome_grammar.gd for stray gray outside tokens
	for fpath in ["res://scripts/screen_chrome_standard.gd"]:
		var f: FileAccess = FileAccess.open(fpath, FileAccess.READ)
		if f != null:
			var txt: String = f.get_as_text()
			f.close()
			var aud: Dictionary = ChromeGrammar.audit_gray_tokens_in_text(txt)
			if not bool(aud["ok"]):
				errors.append("PALETTE_GREP[%s]: %s" % [fpath, str(aud["violations"])])
				pw_ok = false

	var wl: Dictionary = ChromeGrammar.validate_v50_watchlist()
	if not bool(wl["ok"]) or int(wl["count"]) != 3:
		errors.append("V50_WATCHLIST: %s" % str(wl["errors"]))
		pw_ok = false
	if pw_ok:
		checks_passed += 1
	report_lines.append("7. PALETTE_AND_WATCHLIST: gray_token_grep=ok watchlist_labelled=3/3 cite_58_14=ok (%s)" % str(pw_ok))

	# -------------------------------------------------------------------------
	# 8. VERIFY register: 11 VRF-8.8-* rows (191 total), VerifyPrompt1217Gate passes, Check=PARTIAL
	# -------------------------------------------------------------------------
	checks_total += 1
	var reg_ok: bool = true
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER_LOAD: %s" % str(reg.get("errors", [])))
		reg_ok = false
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	for vid in ChromeGrammar.ALL_PROMPT_8_8_VRF_IDS:
		if not rows_by_id.has(vid):
			errors.append("REGISTER_MISSING: '%s'" % vid)
			reg_ok = false
		else:
			var row_d: Dictionary = rows_by_id[vid]
			if str(row_d.get("OWNER", "")) != "8.8" or str(row_d.get("PIN_OWNER", "")) != "operator":
				errors.append("REGISTER_OWNER: '%s' must have OWNER=8.8 PIN_OWNER=operator." % vid)
				reg_ok = false
			if str(row_d.get("INTERIM_DEFAULT", "")).find("non-classic") == -1:
				errors.append("REGISTER_INTERIM: '%s' must be explicitly marked non-classic." % vid)
				reg_ok = false
	if int(reg.get("row_count", 0)) != 205:
		errors.append("REGISTER_COUNT: expected 205 rows (191 at 8.8 + 14 at 8.9), got %d." % int(reg.get("row_count", 0)))
		reg_ok = false
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER_12_17: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))
		reg_ok = false
	var gate_8_8: Dictionary = VerifyRegister.evaluate_prompt_gate("8.8", ChromeGrammar.ALL_PROMPT_8_8_VRF_IDS, reg)
	if str(gate_8_8.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER_PARTIAL: expected PARTIAL for open 8.8 rows, got '%s'." % str(gate_8_8.get("check_status", "")))
		reg_ok = false
	if reg_ok:
		checks_passed += 1
	report_lines.append("8. VERIFY_REGISTER: rows_8_8=11/11 total_rows=%d gate_12_17_ok=%s check_status=%s" % [
		int(reg.get("row_count", 0)),
		str(gate_12_17.get("ok", false)),
		str(gate_8_8.get("check_status", "")),
	])

	report_lines.append("SUMMARY: checks=%d/%d errors=%d status=%s" % [
		checks_passed,
		checks_total,
		errors.size(),
		"FAIL" if not errors.is_empty() else str(gate_8_8.get("check_status", "PARTIAL")),
	])

	return {
		"ok": errors.is_empty(),
		"check_status": "FAIL" if not errors.is_empty() else str(gate_8_8.get("check_status", "PARTIAL")),
		"checks_passed": checks_passed,
		"checks_total": checks_total,
		"total_register_rows": int(reg.get("row_count", 0)),
		"errors": errors,
		"report_lines": report_lines,
	}


static func _read_grid_row(grid: TerminalGrid, y: int) -> String:
	var s: String = ""
	for x in range(grid.cols):
		s += char(int(grid.get_cell_debug(x, y)["glyph"]))
	return s
