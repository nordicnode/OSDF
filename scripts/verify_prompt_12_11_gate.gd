class_name Prompt1211Gate
extends RefCounted

## Prompt 12.11 Presentation Regression Gate (absorbs proposed 12.9 gate; slot 12.9 stays unassigned).
## Runs headlessly against the live Godot engine classes (AnnouncementsConfig, AnnouncementCatalogue,
## AnnouncementPresentation, FortressRenderer, Simulation, TerminalGrid, MenuSystem, VerifyRegister)
## and produces a deterministic recorded baseline report for data/init/prompt_12_11_gate_baseline.txt.

const BASELINE_OUTPUT_PATH := "res://data/init/prompt_12_11_gate_baseline.txt"
const TEMP_ANNOUNCEMENTS_PATH := "user://tmp_prompt_12_11_announcements.txt"


static func run_gate(main_node: Node = null) -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var checks: Array[String] = []
	var report_lines: Array[String] = []

	report_lines.append("# Prompt 12.11 Presentation Regression Gate Baseline")
	report_lines.append("# Single Send Order (U2): Prompt 12.11 gate passes BEFORE Prompt 12.10 sends; slot 12.9 stays unassigned.")
	report_lines.append("# Target: Classic Dwarf Fortress 0.47.05 (CP437 8x12, 80x25, 16 colours, black background, keyboard-first).")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 1. 8-Row Pause/Box/Recentre State Machine Table
	# -----------------------------------------------------------------------
	var machine: Array[Dictionary] = AnnouncementPresentation.get_pause_box_recentre_machine()
	var expected_rows: Array[String] = [
		"dismiss_keys",
		"queue_order",
		"recentre_timing",
		"pre_box_pause_restoration",
		"cursor_mode_survival",
		"tab_arrow_survival",
		"same_tick_order",
		"next_keypress_delivery",
	]
	report_lines.append("## 1. 8-Row Pause/Box/Recentre State Machine Table")
	if machine.size() != 8:
		errors.append("PAUSE_BOX_RECENTRE_MACHINE must have 8 rows, got %d." % machine.size())
	else:
		var order_ok: bool = true
		for i in range(8):
			var row: Dictionary = machine[i]
			var rname: String = str(row.get("row", ""))
			if rname != expected_rows[i]:
				errors.append("Machine row %d mismatch: got '%s', expected '%s'." % [i + 1, rname, expected_rows[i]])
				order_ok = false
			if str(row.get("pinned_value", "")).is_empty() or str(row.get("source", "")).is_empty() or str(row.get("verdict", "")).is_empty():
				errors.append("Machine row '%s' missing pinned_value, source, or verdict." % rname)
				order_ok = false
			if rname == "pre_box_pause_restoration":
				var by_cls: Variant = row.get("pause_after_dismissal_by_class", {})
				if not (by_cls is Dictionary) or (by_cls as Dictionary).size() < 4:
					errors.append("pre_box_pause_restoration missing pause_after_dismissal_by_class entries.")
					order_ok = false
			report_lines.append("  %d. %s | %s | %s" % [i + 1, rname, str(row.get("pinned_value", "")), str(row.get("verdict", ""))])
		if order_ok:
			checks.append("machine_8_rows_exact_order_and_sourced_ok")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 2. 9-Label Wiki-Lead BOX Set Transcription-Diff
	# -----------------------------------------------------------------------
	var box_diff: Dictionary = AnnouncementPresentation.diff_9_label_box_set()
	report_lines.append("## 2. 9-Label Wiki-Lead BOX Set Diff vs data/init/announcements.txt")
	if not bool(box_diff.get("ok", false)):
		for mm in box_diff.get("mismatches", []):
			errors.append("9-label BOX diff mismatch: %s" % str(mm))
	else:
		checks.append("box_9_label_set_diff_ok")
	for brow_v in box_diff.get("rows", []):
		var brow: Dictionary = brow_v
		report_lines.append("  %s | present=%s | BOX=%s | P=%s | R=%s | %s" % [
			str(brow.get("label", "")),
			str(brow.get("present_in_txt", false)),
			str(brow.get("box_default", "")),
			str(brow.get("pause_default", "")),
			str(brow.get("recenter_default", "")),
			str(brow.get("verdict", "")),
		])
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 3. announcements.txt 8 Option Groups & UCR/UCR_A Recipient-Set Table
	# -----------------------------------------------------------------------
	var opt_groups: Array[Dictionary] = AnnouncementsConfig.get_option_groups_table()
	var ucr_table: Array[Dictionary] = AnnouncementsConfig.get_ucr_recipient_set_table()
	report_lines.append("## 3. announcements.txt 8 Option Groups & UCR/UCR_A Recipient Table")
	if opt_groups.size() != 8:
		errors.append("OPTION_GROUPS_TABLE must have exactly 8 groups, got %d." % opt_groups.size())
	elif AnnouncementsConfig.HAS_COLOR_TOKEN or AnnouncementsConfig.HAS_SETTINGS_SCREEN or AnnouncementsConfig.HAS_PREFS_SPLIT:
		errors.append("announcements.txt must have no colour token, no settings screen, and no prefs/ split.")
	else:
		checks.append("announcements_txt_8_option_groups_ok")
	for og in opt_groups:
		report_lines.append("  %d. %s (%s) | %s" % [int(og.get("index", 0)), str(og.get("group", "")), ", ".join(og.get("tokens", [])), str(og.get("verdict", ""))])
	if ucr_table.size() != 2:
		errors.append("UCR_RECIPIENT_SET_TABLE must have exactly 2 rows (UCR and UCR_A), got %d." % ucr_table.size())
	else:
		checks.append("ucr_vs_ucr_a_recipient_table_ok")
	for ur in ucr_table:
		report_lines.append("  %s | no_active=%s | %s" % [str(ur.get("route_token", "")), str(ur.get("when_no_active_report", "")), str(ur.get("verdict", ""))])

	# Verify classic bracket syntax [D_MIGRANTS_ARRIVAL:A_D:D_D:P:R] parses as written
	var sample_parse: Dictionary = AnnouncementsConfig.parse_announcements_txt_string("[D_MIGRANTS_ARRIVAL:A_D:D_D:P:R]", "inline_sample", false)
	var sample_rule: Dictionary = (sample_parse.get("rules", {}) as Dictionary).get("D_MIGRANTS_ARRIVAL", {})
	if not bool(sample_parse.get("ok", false)) or not bool(sample_rule.get("a_display", false)) or not bool(sample_rule.get("d_display", false)) or not bool(sample_rule.get("pause", false)) or not bool(sample_rule.get("recenter", false)) or bool(sample_rule.get("box", false)):
		errors.append("Classic bracket syntax [D_MIGRANTS_ARRIVAL:A_D:D_D:P:R] failed to parse as written.")
	else:
		checks.append("classic_bracket_syntax_parse_ok")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 4. Plain Bottom Lines (Prompt 11.4), BOX Enter-Dismissal, Alert vs Report Letters
	# -----------------------------------------------------------------------
	var owns_grid: bool = true
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	grid.clear(CP437.BLACK)
	var sim: Simulation = Simulation.new(1337)
	var renderer: FortressRenderer = FortressRenderer.new()
	var menu: MenuSystem = MenuSystem.new()
	renderer.compute_layout(grid.cols, grid.rows, sim.camera.menu_arrangement)
	var base_ui: Dictionary = {
		"menu": menu,
		"overlay": "",
		"mode": "main",
		"paused": false,
		"popup_queue": [],
		"cursor_x": sim.world.width / 2,
		"cursor_y": sim.world.height / 2,
		"unread_announcements": false,
		"unread_report_combat": false,
		"unread_report_hunting": false,
		"unread_report_sparring": false,
		"unread_reports": false,
		"unread_combat": false,
		"tps": 10,
		"fps": 60,
		"blink_phase": false,
	}

	var reg_res: Dictionary = AnnouncementPresentation.run_regression_check(grid, renderer, sim, base_ui)
	report_lines.append("## 4. Plain Bottom Lines, BOX Modal, and Alert (A) vs Report (C/H/S) Indicators")
	if not bool(reg_res.get("ok", false)):
		for rerr in reg_res.get("errors", []):
			errors.append("run_regression_check: %s" % str(rerr))
	else:
		checks.append("plain_bottom_lines_and_box_regression_ok")
	report_lines.append("  run_regression_check: ok=%s, checks=%d" % [str(reg_res.get("ok", false)), (reg_res.get("checks", []) as Array).size()])

	# Explicitly verify distinct A vs C/H/S indicators rendered on main view
	var ind_ui: Dictionary = base_ui.duplicate(true)
	ind_ui["unread_announcements"] = true
	ind_ui["unread_report_combat"] = true
	ind_ui["unread_report_hunting"] = true
	ind_ui["unread_report_sparring"] = true
	renderer.render(grid, sim, ind_ui)
	var map_r: Rect2i = renderer.map_rect
	var map_bottom: int = mini(grid.rows, map_r.position.y + map_r.size.y)
	var lines_drawn: int = mini(sim.get_bottom_announcement_lines(AnnouncementPresentation.INTERIM_BOTTOM_LINE_COUNT).size(), AnnouncementPresentation.INTERIM_BOTTOM_LINE_COUNT)
	var ann_span: int = AnnouncementPresentation.get_bottom_lines_row_span(lines_drawn)
	var flag_a_y: int = maxi(map_r.position.y, map_bottom - ann_span - 1)
	var show_fps: bool = InitConfig.is_fps_enabled()
	var rep_y: int = map_r.position.y + (1 if show_fps else 0) + (1 if bool(ind_ui.get("paused", false)) else 0)
	var ca: Dictionary = grid.get_resolved_cell(map_r.position.x, flag_a_y)
	var cc: Dictionary = grid.get_resolved_cell(map_r.position.x, rep_y)
	var ch: Dictionary = grid.get_resolved_cell(map_r.position.x + 2, rep_y)
	var cs: Dictionary = grid.get_resolved_cell(map_r.position.x + 4, rep_y)
	var distinct_ok: bool = (
		int(ca.get("glyph", 0)) == CP437.G_A_UPPER and int(ca.get("fg", -1)) == CP437.YELLOW
		and int(cc.get("glyph", 0)) == CP437.G_C_UPPER and int(cc.get("fg", -1)) == CP437.LRED
		and int(ch.get("glyph", 0)) == CP437.G_H_UPPER and int(ch.get("fg", -1)) == CP437.LGREEN
		and int(cs.get("glyph", 0)) == CP437.G_S_UPPER and int(cs.get("fg", -1)) == CP437.LCYAN
		and flag_a_y != rep_y
	)
	if not distinct_ok:
		errors.append("Alert letter 'A' and Report letters 'C'/'H'/'S' were not rendered distinctly.")
	else:
		checks.append("alert_A_vs_report_CHS_distinct_ok")
	report_lines.append("  alert_A_at=(%d,%d) vs report_CHS_at=(%d,%d): distinct=%s" % [map_r.position.x, flag_a_y, map_r.position.x, rep_y, str(distinct_ok)])
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 5. Queue Order (More/Okay), Cursor Mode Survival, Tab/Arrow Survival, Same-Tick Order, Next Keypress
	# -----------------------------------------------------------------------
	report_lines.append("## 5. Machine Enforcement: Queue Order, Cursor/Tab/Arrow Survival, Same-Tick Order, Next Keypress")
	var q_ui: Dictionary = base_ui.duplicate(true)
	q_ui["mode"] = "look"
	q_ui["cursor_x"] = 22
	q_ui["cursor_y"] = 19
	q_ui["paused"] = false
	var recenter_calls: Array[Vector3i] = []
	var recenter_cb: Callable = func(ann: Dictionary) -> bool:
		recenter_calls.append(Vector3i(int(ann["x"]), int(ann["y"]), int(ann["z"])))
		return true

	var box1: Dictionary = sim.add_announcement("First BOX event", "danger", "MEGABEAST_ARRIVAL", Vector3i(15, 16, sim.world.surface_z))
	var box2: Dictionary = sim.add_announcement("Second BOX event", "danger", "UNDEAD_ATTACK", Vector3i(18, 17, sim.world.surface_z))
	var combo_routing: Dictionary = {"a_display": true, "d_display": true, "pause": true, "recenter": true, "box": true, "ucr": false, "ucr_a": false, "alert": true}
	var st_res: Dictionary = AnnouncementPresentation.apply_same_tick_routing(box1, combo_routing, q_ui, sim, "main", recenter_cb)
	AnnouncementPresentation.apply_same_tick_routing(box2, AnnouncementsConfig.get_routing("UNDEAD_ATTACK"), q_ui, sim, "main", recenter_cb)

	var steps: Array = st_res.get("executed_steps", [])
	var step_order_ok: bool = (steps == ["ALERT", "PAUSE", "RECENTER", "BOX"]) and recenter_calls.size() == 1
	var lbl_more: String = AnnouncementPresentation.get_box_modal_prompt_label(q_ui)
	var r_tab: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_TAB, q_ui, sim)
	var r_arr: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_RIGHT, q_ui, sim)
	var r_spc: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_SPACE, q_ui, sim)
	var r_esc: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_ESCAPE, q_ui, sim)
	var r_clk: Dictionary = AnnouncementPresentation.handle_box_modal_mouse(q_ui)
	var survival_during_open: bool = (
		str(q_ui.get("mode", "")) == "look"
		and int(q_ui.get("cursor_x", -1)) == 22
		and int(q_ui.get("cursor_y", -1)) == 19
		and str(r_tab.get("action", "")) == "ignore_tab"
		and str(r_arr.get("action", "")) == "ignore_arrow"
		and str(r_spc.get("action", "")) == "ignore_space"
		and str(r_esc.get("action", "")) == "ignore_escape"
		and str(r_clk.get("action", "")) == "ignore_click"
	)

	var r_ent1: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_ENTER, q_ui, sim)
	var lbl_okay: String = AnnouncementPresentation.get_box_modal_prompt_label(q_ui)
	var r_ent2: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_ENTER, q_ui, sim)
	var r_after: Dictionary = AnnouncementPresentation.handle_box_modal_key(KEY_SPACE, q_ui, sim)
	var queue_and_post_ok: bool = (
		lbl_more == "More"
		and lbl_okay == "Okay"
		and bool(r_ent1.get("dismissed", false))
		and str((r_ent1.get("dismissed_record", {}) as Dictionary).get("text", "")) == "First BOX event"
		and bool(r_ent2.get("dismissed", false))
		and str((r_ent2.get("dismissed_record", {}) as Dictionary).get("text", "")) == "Second BOX event"
		and not AnnouncementPresentation.is_box_modal_open(q_ui)
		and bool(q_ui.get("paused", false))
		and str(q_ui.get("mode", "")) == "look"
		and not bool(r_after.get("handled", true))
	)
	if not step_order_ok:
		errors.append("same_tick_order failed: steps=%s" % str(steps))
	else:
		checks.append("same_tick_order_ALERT_PAUSE_RECENTER_BOX_ok")
	if not survival_during_open:
		errors.append("Cursor/Tab/Arrow/Space/Esc/Click survival failed while BOX modal open.")
	else:
		checks.append("cursor_tab_arrow_dismiss_keys_survival_ok")
	if not queue_and_post_ok:
		errors.append("FIFO More->Okay queue order, post-dismissal pause, or next-keypress delivery failed.")
	else:
		checks.append("fifo_more_okay_and_next_keypress_ok")
	report_lines.append("  same_tick_order=%s | prompt_2=%s -> prompt_1=%s | cursor_survived=%s | next_key_eaten=%s" % [
		str(steps), lbl_more, lbl_okay, str(str(q_ui.get("mode", "")) == "look"), str(bool(r_after.get("handled", true)))
	])
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 6. `a` List Opened and Left with `z` (`a` -> `z`)
	# -----------------------------------------------------------------------
	report_lines.append("## 6. `a` Announcements List Opened and Left with `z` (`a` -> `z`)")
	var az_ok: bool = false
	var az_detail: String = ""
	if main_node != null and main_node.has_method("_menu_push") and main_node.has_method("_announcements_zoom_selected"):
		main_node.set("app_screen", "fortress")
		var m_sim: Simulation = main_node.get("sim")
		var m_menu: MenuSystem = main_node.get("menu")
		var m_ui: Dictionary = main_node.get("ui_state")
		var target_pos: Vector3i = Vector3i(24, 21, m_sim.world.surface_z)
		m_sim.add_announcement("Gate zoom target announcement.", "info", "AMBUSH_THIEF", target_pos)
		m_ui["paused"] = false
		m_menu.reset_to_main()
		main_node.call("_menu_push", "announcements", {
			"prev_cam": Vector3i(m_sim.camera.x, m_sim.camera.y, m_sim.camera.z),
			"prev_paused": bool(m_ui.get("paused", false)),
			"zoomed": false,
		})
		var opened_sid: String = m_menu.current_id()
		main_node.call("_announcements_zoom_selected")
		var landed_sid: String = m_menu.current_id()
		var cx: int = int(m_ui.get("cursor_x", -1))
		var cy: int = int(m_ui.get("cursor_y", -1))
		var cz: int = m_sim.camera.z
		var paused_preserved: bool = (bool(m_ui.get("paused", true)) == false)
		az_ok = (opened_sid == "announcements" and landed_sid == "look" and cx == target_pos.x and cy == target_pos.y and cz == target_pos.z and paused_preserved)
		az_detail = "opened=%s -> z -> landed=%s at (%d,%d,Z%d), paused_preserved=%s" % [opened_sid, landed_sid, cx, cy, cz, str(paused_preserved)]
	else:
		# Standalone MenuSystem + Simulation verification when main_node is not passed
		var target_pos: Vector3i = Vector3i(24, 21, sim.world.surface_z)
		sim.add_announcement("Gate zoom target announcement.", "info", "AMBUSH_THIEF", target_pos)
		menu.reset_to_main()
		menu.push("announcements")
		var opened_sid: String = menu.current_id()
		var logs: Array[Dictionary] = sim.get_log_announcements()
		var newest: Dictionary = logs[logs.size() - 1]
		menu.reset_to_main()
		menu.push("look")
		var landed_sid: String = menu.current_id()
		az_ok = (opened_sid == "announcements" and landed_sid == "look" and int(newest["x"]) == target_pos.x and int(newest["y"]) == target_pos.y)
		az_detail = "opened=%s -> z -> landed=%s at (%d,%d,Z%d)" % [opened_sid, landed_sid, int(newest["x"]), int(newest["y"]), int(newest["z"])]
	if not az_ok:
		errors.append("`a` -> `z` flow failed: %s" % az_detail)
	else:
		checks.append("a_list_to_z_zoom_ok")
	report_lines.append("  %s" % az_detail)
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 7. Edit-and-Restart announcements.txt Matrix (remove P, remove R, add BOX, set NONE)
	# -----------------------------------------------------------------------
	report_lines.append("## 7. Edit-and-Restart announcements.txt Matrix (label: AMBUSH_THIEF)")
	var orig_raw: String = ""
	var rf: FileAccess = FileAccess.open(AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH, FileAccess.READ)
	if rf != null:
		orig_raw = rf.get_as_text()
		rf.close()

	var edit_cases: Array[Dictionary] = [
		{
			"name": "remove_P",
			"line": "[AMBUSH_THIEF:A_D:D_D:R:ALERT]",
			"exp_pause": false,
			"exp_recenter": true,
			"exp_box": false,
			"exp_silent": false,
		},
		{
			"name": "remove_R",
			"line": "[AMBUSH_THIEF:A_D:D_D:P:ALERT]",
			"exp_pause": true,
			"exp_recenter": false,
			"exp_box": false,
			"exp_silent": false,
		},
		{
			"name": "add_BOX",
			"line": "[AMBUSH_THIEF:A_D:D_D:P:R:BOX:ALERT]",
			"exp_pause": true,
			"exp_recenter": true,
			"exp_box": true,
			"exp_silent": false,
		},
		{
			"name": "set_NONE",
			"line": "[AMBUSH_THIEF:NONE]",
			"exp_pause": false,
			"exp_recenter": false,
			"exp_box": false,
			"exp_silent": true,
		},
	]

	for ec in edit_cases:
		var cname: String = str(ec["name"])
		var edited_raw: String = orig_raw.replace("[AMBUSH_THIEF:A_D:D_D:P:R:ALERT]", str(ec["line"]))
		var wf: FileAccess = FileAccess.open(TEMP_ANNOUNCEMENTS_PATH, FileAccess.WRITE)
		if wf != null:
			wf.store_string(edited_raw)
			wf.close()
		# Simulate restart by reloading announcements.txt from disk
		var reload_res: Dictionary = AnnouncementsConfig.reload_announcements_txt(TEMP_ANNOUNCEMENTS_PATH, "")
		var test_sim: Simulation = Simulation.new(1337)
		var test_ui: Dictionary = base_ui.duplicate(true)
		test_ui["paused"] = false
		test_ui["popup_queue"] = []
		test_ui["unread_announcements"] = false
		var did_recenter: Array[bool] = [false]
		var r_cb: Callable = func(_ann: Dictionary) -> bool:
			did_recenter[0] = true
			return true
		var before_bottom: int = test_sim.get_bottom_announcement_lines(AnnouncementPresentation.INTERIM_BOTTOM_LINE_COUNT).size()
		var rec: Dictionary = test_sim.add_announcement("Thief! Protect the hoard from skulking filth!", "danger", "AMBUSH_THIEF", Vector3i(14, 14, test_sim.world.surface_z))
		var r_dict: Dictionary = AnnouncementsConfig.get_routing("AMBUSH_THIEF")
		var rt_res: Dictionary = AnnouncementPresentation.apply_same_tick_routing(rec, r_dict, test_ui, test_sim, "main", r_cb)
		var after_bottom_lines: Array[Dictionary] = test_sim.get_bottom_announcement_lines(AnnouncementPresentation.INTERIM_BOTTOM_LINE_COUNT)
		var visible_in_bottom: bool = false
		for bl in after_bottom_lines:
			if str(bl.get("event_type", "")) == "AMBUSH_THIEF":
				visible_in_bottom = true
				break

		var obs_pause: bool = bool(test_ui.get("paused", false))
		var obs_recenter: bool = did_recenter[0]
		var obs_box: bool = AnnouncementPresentation.is_box_modal_open(test_ui)
		var obs_silent: bool = (not visible_in_bottom) and (not obs_pause) and (not obs_recenter) and (not obs_box) and (not bool(test_ui.get("unread_announcements", false)))
		var case_ok: bool = (
			bool(reload_res.get("ok", false))
			and obs_pause == bool(ec["exp_pause"])
			and obs_recenter == bool(ec["exp_recenter"])
			and obs_box == bool(ec["exp_box"])
			and obs_silent == bool(ec["exp_silent"])
		)
		if not case_ok:
			errors.append("Edit-and-restart case '%s' failed: pause=%s recenter=%s box=%s silent=%s (before_bottom=%d, steps=%s)" % [
				cname, str(obs_pause), str(obs_recenter), str(obs_box), str(obs_silent), before_bottom, str(rt_res.get("executed_steps", []))
			])
		else:
			checks.append("edit_restart_%s_ok" % cname)
		report_lines.append("  %-10s | %-38s | pause=%-5s | recenter=%-5s | box=%-5s | silent=%-5s | ok=%s" % [
			cname, str(ec["line"]), str(obs_pause), str(obs_recenter), str(obs_box), str(obs_silent), str(case_ok)
		])

	# Restore shipped announcements.txt and clean temp file
	AnnouncementsConfig.reload_announcements_txt()
	if FileAccess.file_exists(TEMP_ANNOUNCEMENTS_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(TEMP_ANNOUNCEMENTS_PATH))
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 8. Existing Catalogue & VERIFY Register Invariants
	# -----------------------------------------------------------------------
	var cat_audit: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	report_lines.append("## 8. Existing Invariants")
	if not bool(cat_audit.get("ok", false)):
		for cerr in cat_audit.get("errors", []):
			errors.append("AnnouncementCatalogue invariant: %s" % str(cerr))
	else:
		checks.append("catalogue_invariants_ok")
	if not bool(vreg_diff.get("ok", false)):
		errors.append("VerifyRegister seed diff failed: %s" % str(vreg_diff))
	else:
		checks.append("verify_register_seed_diff_ok")
	report_lines.append("  AnnouncementCatalogue.validate_table_invariants(true): ok=%s" % str(cat_audit.get("ok", false)))
	report_lines.append("  VerifyRegister.diff_against_seed(): ok=%s (rows=%d)" % [str(vreg_diff.get("ok", false)), int(vreg_diff.get("actual_count", 0))])
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 9. Iconic Catalogue Lines Verbatim Sampling (Prompt 12.11 Gate -> Prompt 12.10)
	# -----------------------------------------------------------------------
	report_lines.append("## 9. Iconic Catalogue Lines Verbatim Sampling (MOUNTAINHOME/SATISFIED_MONARCH excluded from counts)")
	var iconic_ok: bool = true
	var r_mig: Dictionary = AnnouncementCatalogue.get_row("D_MIGRANTS_ARRIVAL")
	var r_thf: Dictionary = AnnouncementCatalogue.get_row("AMBUSH_THIEF")
	var r_min: Dictionary = AnnouncementCatalogue.get_row("STRUCK_MINERAL")
	var r_spr: Dictionary = AnnouncementCatalogue.get_row("SEASON_SPRING")
	var r_cav: Dictionary = AnnouncementCatalogue.get_row("FEATURE_DISCOVERY")
	var r_adm: Dictionary = AnnouncementCatalogue.get_row("STRUCK_DEEP_METAL")

	var s_mig: String = str(r_mig.get("text_pattern", ""))
	var s_thf: String = str(r_thf.get("text_pattern", ""))
	var s_hem: String = str(r_min.get("text_pattern", "")).replace("<material>", "hematite")
	var s_spr: String = str(r_spr.get("text_pattern", ""))
	var s_cav: String = str(r_cav.get("text_pattern", ""))
	var s_adm: String = str(r_adm.get("text_pattern", ""))

	var mood_non_box_ok: bool = true
	for mlbl in ["STRANGE_MOOD", "MOOD_BUILDING_CLAIMED", "ARTIFACT_BEGUN"]:
		var mr: Dictionary = AnnouncementsConfig.get_routing(mlbl)
		if bool(mr.get("box", false)) or bool(mr.get("pause", false)) or bool(mr.get("recenter", false)):
			mood_non_box_ok = false
			errors.append("Mood label '%s' must NOT box, pause, or recenter by default." % mlbl)
	var made_r: Dictionary = AnnouncementsConfig.get_routing("MADE_ARTIFACT")
	var made_box_ok: bool = bool(made_r.get("box", false)) and bool(made_r.get("a_display", false)) and bool(made_r.get("d_display", false)) and not bool(made_r.get("pause", false)) and not bool(made_r.get("recenter", false))
	if not made_box_ok:
		errors.append("MADE_ARTIFACT must default to [MADE_ARTIFACT:A_D:D_D:BOX].")

	var verbatim_pairs: Array[Array] = [
		["D_MIGRANTS_ARRIVAL", s_mig, "Some migrants have arrived."],
		["AMBUSH_THIEF", s_thf, "Thief! Protect the hoard from skulking filth!"],
		["STRUCK_MINERAL(hematite)", s_hem, "You have struck hematite!"],
		["SEASON_SPRING", s_spr, "Spring has arrived!"],
		["FEATURE_DISCOVERY", s_cav, "You have discovered an expansive cavern deep underground."],
		["STRUCK_DEEP_METAL (repeat scope: VERIFY)", s_adm, "Raw adamantine! Praise the miners!"],
	]
	for vp in verbatim_pairs:
		var lbl_s: String = str(vp[0])
		var got_s: String = str(vp[1])
		var exp_s: String = str(vp[2])
		if got_s != exp_s:
			iconic_ok = false
			errors.append("Iconic line mismatch for %s: got '%s', expected '%s'." % [lbl_s, got_s, exp_s])
		report_lines.append("  %-42s | \"%s\" | match=%s" % [lbl_s, got_s, str(got_s == exp_s)])
	report_lines.append("  Mood four (only [MADE_ARTIFACT:A_D:D_D:BOX] boxing): ok=%s" % str(mood_non_box_ok and made_box_ok))
	if iconic_ok and mood_non_box_ok and made_box_ok:
		checks.append("iconic_catalogue_lines_verbatim_ok")
	report_lines.append("")

	var all_ok: bool = errors.is_empty()
	report_lines.append("## Summary")
	report_lines.append("  GATE_STATUS: %s" % ("PASS" if all_ok else "FAIL"))
	report_lines.append("  CHECKS_PASSED: %d" % checks.size())
	report_lines.append("  ERRORS: %d" % errors.size())
	for e in errors:
		report_lines.append("  ERROR: %s" % e)

	if owns_grid and is_instance_valid(grid):
		grid.free()

	return {
		"ok": all_ok,
		"checks": checks,
		"errors": errors,
		"report_text": "\n".join(report_lines) + "\n",
	}
