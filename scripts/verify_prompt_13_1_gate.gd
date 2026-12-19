class_name Prompt131Gate
extends RefCounted

## Prompt 13.1 Verification Gate (Full Reports Screen Anatomy, Type Flags & Retention Rules):
##   Verifies:
##     1. Honest empty state before combat/events exist (no fabricated sample reports)
##     2. All 8 report types with classic flag letters, colours, list sentences & S-collision disambiguation
##     3. Main view renders flag letters ONLY (no flag sentences; VRF_13_1_MAIN_VIEW_SENTENCE)
##     4. Per-creature grouping (3 separate engagements for one dwarf grouped under their name)
##     5. Immutable creation-time categorization & recorded text (never regenerated on open)
##     6. Unread state persistence, flag-clear vs unread-clear split, Esc list-position restore, zoom & clean refusal
##     7. Retention VERIFY table arithmetic closure (15 * 11 = 165), detail horizon unavailability, list cap, filter-only
##     8. Save / Quit / Reload persistence with stable identity
##     9. VERIFY register (51 rows) + standing-rule PARTIAL evaluation for Prompt 13.1

const GATE_SEED := 13101
const FIXTURE_ID := "PROMPT_13_1_REPORTS_ANATOMY_V1"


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


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var clause_results: Array[Dictionary] = []
	var raw_lines: Array[String] = []
	raw_lines.append("# Prompt 13.1 Full Reports Screen Anatomy & Retention Verification Gate")
	raw_lines.append("SEED: %d" % GATE_SEED)
	raw_lines.append("FIXTURE_ID: %s" % FIXTURE_ID)
	raw_lines.append("")

	# -----------------------------------------------------------------------
	# Clause 1: Honest Empty State (no fabricated sample reports)
	# -----------------------------------------------------------------------
	var sim: Simulation = Simulation.new(GATE_SEED)
	var menu: MenuSystem = MenuSystem.new()
	var ui: Dictionary = _make_test_ui(menu)
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var rend: FortressRenderer = FortressRenderer.new()
	rend.compute_layout(80, 25, 0)

	menu.push("reports", {"list_index": 0, "scroll_offset": 0, "disp_scroll_offset": 0})
	ui["mode"] = "reports"
	ui["overlay"] = "reports"
	rend.render(grid, sim, ui)
	var empty_text: String = _grid_full_text(grid)
	var c1_ok: bool = (
		sim.reports.is_empty()
		and not ReportsSystem.has_any_ui_flag(ui)
		and (empty_text.find("No recent reports.") != -1 or empty_text.find("No reports recorded yet.") != -1)
		and empty_text.find("is fighting!") == -1
	)
	if not c1_ok:
		errors.append("C1_HONEST_EMPTY: Fresh sim must have 0 reports and honest empty screen.")
	menu.pop()
	ui["mode"] = "main"
	ui["overlay"] = ""
	clause_results.append({"clause": "C1_HONEST_EMPTY_STATE", "ok": c1_ok})
	raw_lines.append("[C1_HONEST_EMPTY_STATE] ok=%s" % str(c1_ok))

	# -----------------------------------------------------------------------
	# Clause 2: All 8 report types, flag letters, colours, list sentences & S-collision disambiguation
	# -----------------------------------------------------------------------
	var u1: Dictionary = sim.creatures[0]
	var u2: Dictionary = sim.creatures[1]
	var u3: Dictionary = sim.creatures[2]
	var u4: Dictionary = sim.creatures[3]
	var u5: Dictionary = sim.creatures[4]
	var u6: Dictionary = sim.creatures[5]
	var u7: Dictionary = sim.creatures[6]
	var u1_id: int = int(u1["id"])
	var u2_id: int = int(u2["id"])
	var u3_id: int = int(u3["id"])
	var u4_id: int = int(u4["id"])
	var u5_id: int = int(u5["id"])
	var u6_id: int = int(u6["id"])
	var u7_id: int = int(u7["id"])

	var r_combat: Dictionary = sim.resolve_combat_exchange(u1_id, u2_id, {"damage_amount": 15, "outcome": "ongoing"})
	var r_hunt: Dictionary = sim.resolve_hunting_exchange(u5_id, 0, {"defender_name": "Wild Boar", "damage_amount": 20, "outcome": "prey_slain"})
	var r_spar: Dictionary = sim.resolve_sparring_exchange(u3_id, u4_id, {"damage_amount": 2, "outcome": "sparring_point"})
	var r_miss: Dictionary = sim.resolve_mission_report(u6_id, "The Iron Hammers", "raid", "Goblin Pit of Doom", {"outcome": "returned_victorious"})
	var r_spoil: Dictionary = sim.resolve_spoils_report(u6_id, "The Iron Hammers", "Goblin Pit of Doom", [{"name": "crown", "material": "gold", "qty": 1}], {"total_value": 1000})
	var r_trib: Dictionary = sim.resolve_tribute_report(u1_id, "Hillock of Oaks", "The Copper League", [{"name": "silver bars", "material": "silver", "qty": 4}], {"total_value": 600})
	var r_intr: Dictionary = sim.resolve_interrogation_report(u7_id, u4_id, "artifact theft", {"confessed": true})
	var r_uniq: Dictionary = sim.resolve_unique_action_report(u3_id, u5_id, "necromancy_raise", {"effect": "spectral mist"})

	var c2_ok: bool = true
	var expected_flags: Dictionary = {
		"combat": ["C", CP437.LRED, "is fighting!"],
		"hunting": ["H", CP437.LGREEN, "is hunting."],
		"sparring": ["S", CP437.LCYAN, "is sparring."],
		"mission": ["M", CP437.YELLOW, "Mission Report:"],
		"spoils": ["S", CP437.YELLOW, "Spoils Report:"],
		"tribute": ["T", CP437.YELLOW, "Tribute Report:"],
		"interrogation": ["I", CP437.LCYAN, "[VERIFY]"],
		"unique_action": ["S", ReportsSystem.SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR, "[VERIFY]"],
	}
	var reps_by_kind: Dictionary = {
		"combat": r_combat,
		"hunting": r_hunt,
		"sparring": r_spar,
		"mission": r_miss,
		"spoils": r_spoil,
		"tribute": r_trib,
		"interrogation": r_intr,
		"unique_action": r_uniq,
	}
	for k in ReportsSystem.REPORT_TYPES:
		var exp_arr: Array = expected_flags[k]
		var rep: Dictionary = reps_by_kind[k]
		var fl: String = ReportsSystem.get_report_flag_letter(rep)
		var fc: int = ReportsSystem.get_report_flag_color(rep)
		var ls: String = ReportsSystem.get_report_list_sentence(rep)
		if fl != str(exp_arr[0]) or fc != int(exp_arr[1]) or ls.find(str(exp_arr[2])) == -1:
			c2_ok = false
			errors.append("C2_TYPE_%s: got letter='%s' color=%d sentence='%s'." % [k, fl, fc, ls])
	# S-collision disambiguation check: unique_action S must NOT borrow sparring LCYAN or spoils YELLOW
	var uniq_col: int = ReportsSystem.get_report_flag_color(r_uniq)
	if uniq_col == CP437.LCYAN or uniq_col == CP437.YELLOW:
		c2_ok = false
		errors.append("C2_S_COLLISION: unique_action S borrowed sparring LCYAN or spoils YELLOW!")
	if str(ReportsSystem.CATEGORY_META["interrogation"].get("sentence_status", "")) != "VERIFY":
		c2_ok = false
		errors.append("C2_I_VERIFY: Interrogation sentence_status must be VERIFY.")
	if str(ReportsSystem.CATEGORY_META["unique_action"].get("color_status", "")) != "VERIFY" or str(ReportsSystem.CATEGORY_META["unique_action"].get("sentence_status", "")) != "VERIFY":
		c2_ok = false
		errors.append("C2_UNIQ_VERIFY: Unique-action color_status and sentence_status must be VERIFY.")
	if not ReportsSystem.get_report_list_sentence(r_hunt).begins_with("the "):
		c2_ok = false
		errors.append("C2_HUNT_PREFIX: Hunting sentence must begin with 'the '.")
	if ReportsSystem.get_report_list_sentence(r_miss).find("(Set out ") == -1:
		c2_ok = false
		errors.append("C2_MISSION_FORMAT: Mission sentence must contain '(Set out ...)'.")

	clause_results.append({"clause": "C2_EIGHT_TYPES_AND_S_DISAMBIGUATION", "ok": c2_ok})
	raw_lines.append("[C2_EIGHT_TYPES_AND_S_DISAMBIGUATION] ok=%s" % str(c2_ok))

	# -----------------------------------------------------------------------
	# Clause 3: Main view shows flag letters ONLY (no report-flag sentence on main view)
	# -----------------------------------------------------------------------
	ReportsSystem.apply_flags_to_ui(sim.active_report_flags, ui, true)
	rend.render(grid, sim, ui)
	var main_text: String = _grid_full_text(grid)
	var c3_ok: bool = (ReportsSystem.SAFE_DEFAULT_VRF_13_1_MAIN_VIEW_SENTENCE == false)
	var rep_row_y: int = rend.map_rect.position.y
	var rfx: int = rend.map_rect.position.x
	for rcat in ReportsSystem.MAIN_VIEW_FLAG_ORDER:
		var rmeta: Dictionary = ReportsSystem.get_category_meta(rcat)
		var cell: Dictionary = grid.get_cell_debug(rfx, rep_row_y)
		if int(cell.get("glyph", 32)) != int(rmeta["flag_glyph"]) or int(cell.get("fg", -1)) != int(rmeta["color"]):
			c3_ok = false
			errors.append("C3_MAIN_FLAG: %s mismatch at (%d,%d): got %s" % [rcat, rfx, rep_row_y, str(cell)])
		rfx += 2
	for forbidden in ["is fighting!", "is hunting.", "is sparring.", "Mission Report:", "Spoils Report:", "Tribute Report:"]:
		if main_text.find(forbidden) != -1:
			c3_ok = false
			errors.append("C3_MAIN_NO_SENTENCE: Found report sentence '%s' on main view!" % forbidden)
	clause_results.append({"clause": "C3_MAIN_VIEW_FLAG_LETTERS_ONLY", "ok": c3_ok})
	raw_lines.append("[C3_MAIN_VIEW_FLAG_LETTERS_ONLY] ok=%s" % str(c3_ok))

	# -----------------------------------------------------------------------
	# Clause 4: Per-creature grouping (3 separate engagements for u1 grouped consecutively under u1)
	# -----------------------------------------------------------------------
	sim.close_report(int(r_combat["id"]))
	sim.tick += 50
	var r_combat_2: Dictionary = sim.resolve_combat_exchange(u1_id, u2_id, {"damage_amount": 10, "force_new_report": true})
	sim.close_report(int(r_combat_2["id"]))
	sim.tick += 50
	var r_combat_other: Dictionary = sim.resolve_combat_exchange(u2_id, u3_id, {"damage_amount": 8, "force_new_report": true})
	sim.close_report(int(r_combat_other["id"]))
	# Trigger 3rd engagement for u1 via inactivity window expiration (> 1200 ticks)
	sim.tick += ReportsSystem.SAFE_DEFAULT_VRF_13_1_ACTIVE_INACTIVITY_TICKS + 10
	var r_combat_3: Dictionary = sim.resolve_combat_exchange(u1_id, u4_id, {"damage_amount": 12})

	var c4_ok: bool = true
	var u1_combat_ids: Array[int] = [int(r_combat["id"]), int(r_combat_2["id"]), int(r_combat_3["id"])]
	if u1_combat_ids[0] == u1_combat_ids[1] or u1_combat_ids[1] == u1_combat_ids[2] or u1_combat_ids[0] == u1_combat_ids[2]:
		c4_ok = false
		errors.append("C4_SEPARATE_ENGAGEMENTS: 3 engagements for u1 were merged into one blob!")
	var grouped_combat: Array[Dictionary] = sim.get_grouped_reports("combat")
	var u1_positions: Array[int] = []
	for gi in range(grouped_combat.size()):
		if int(grouped_combat[gi].get("unit_id", 0)) == u1_id:
			u1_positions.append(gi)
	if u1_positions.size() != 3 or (u1_positions[2] - u1_positions[0]) != 2:
		c4_ok = false
		errors.append("C4_CONSECUTIVE_GROUP: u1's 3 combat engagements are not grouped consecutively: %s" % str(u1_positions))
	var disp_rows: Array[Dictionary] = ReportsSystem.build_grouped_display_rows(sim.reports, "combat")
	var u1_header_found: bool = false
	for dr in disp_rows:
		if str(dr.get("row_type", "")) == "header" and int(dr.get("unit_id", 0)) == u1_id and int(dr.get("count", 0)) == 3:
			u1_header_found = true
	if not u1_header_found:
		c4_ok = false
		errors.append("C4_GROUP_HEADER: Expected creature group header for u1 with count=3.")
	clause_results.append({"clause": "C4_PER_CREATURE_GROUPING", "ok": c4_ok})
	raw_lines.append("[C4_PER_CREATURE_GROUPING] ok=%s u1_positions=%s" % [str(c4_ok), str(u1_positions)])

	# -----------------------------------------------------------------------
	# Clause 5: Immutable categorization & recorded text (never regenerated on open)
	# -----------------------------------------------------------------------
	var orig_flag: String = ReportsSystem.get_report_flag_letter(r_combat)
	var orig_col: int = ReportsSystem.get_report_flag_color(r_combat)
	var orig_sent: String = ReportsSystem.get_report_list_sentence(r_combat)
	var orig_lines: Array[Dictionary] = ReportsSystem.get_report_detail_lines(r_combat)
	var orig_line0: String = str(orig_lines[0]["text"]) if not orig_lines.is_empty() else ""

	# Mutate creature's name, profession, squad, allegiance, and raw event dict
	u1["name"] = "Changed Name"
	u1["profession"] = "Legendary Bard"
	u1["squad"] = "New Squad"
	u1["allegiance"] = "Hostile Invaders"
	if not (r_combat["events"] as Array).is_empty():
		(r_combat["events"][0] as Dictionary)["attacker_name"] = "MUTATED_EVENT_NAME"

	var after_lines: Array[Dictionary] = ReportsSystem.get_report_detail_lines(r_combat)
	var after_line0: String = str(after_lines[0]["text"]) if not after_lines.is_empty() else ""
	var c5_ok: bool = (
		ReportsSystem.get_report_flag_letter(r_combat) == orig_flag
		and ReportsSystem.get_report_flag_color(r_combat) == orig_col
		and ReportsSystem.get_report_list_sentence(r_combat) == orig_sent
		and after_line0 == orig_line0
		and after_line0.find("MUTATED_EVENT_NAME") == -1
	)
	if not c5_ok:
		errors.append("C5_IMMUTABLE_RECORDED: Report flag/colour/sentence or recorded detail text mutated after creature/event change.")
	clause_results.append({"clause": "C5_IMMUTABLE_RECORDED_TEXT", "ok": c5_ok})
	raw_lines.append("[C5_IMMUTABLE_RECORDED_TEXT] ok=%s" % str(c5_ok))

	# -----------------------------------------------------------------------
	# Clause 6: Unread state split, Esc list restore, Zoom & clean refusal
	# -----------------------------------------------------------------------
	var total_reports_now: int = sim.reports.size()
	ReportsSystem.clear_ui_report_flags(ui)
	sim.clear_active_report_flags()
	var unread_after_open_r: int = int(ReportsSystem.count_unread_by_category(sim.reports)["all"])
	var c6_ok: bool = (unread_after_open_r == total_reports_now and not ReportsSystem.has_any_ui_flag(ui))

	# Open report at list_index=2, mark ONLY that one read, push detail, then Esc back
	menu.push("reports", {"list_index": 2, "scroll_offset": 0, "disp_scroll_offset": 0})
	var grouped_all: Array[Dictionary] = sim.get_grouped_reports("all")
	var chosen_rep: Dictionary = grouped_all[2]
	var chosen_id: int = int(chosen_rep["id"])
	sim.mark_report_read(chosen_id)
	menu.push("reports_detail", {"report_id": chosen_id, "list_index": 0, "scroll_offset": 0})
	menu.pop()
	var restored_idx: int = int(menu.top().get("list_index", -1))
	if restored_idx != 2:
		c6_ok = false
		errors.append("C6_ESC_RESTORE: Expected list_index=2 after Esc from detail, got %d." % restored_idx)
	if int(ReportsSystem.count_unread_by_category(sim.reports)["all"]) != total_reports_now - 1:
		c6_ok = false
		errors.append("C6_SINGLE_READ: Opening one report should mark only that report read.")
	menu.pop()

	# Clean zoom refusal for locationless report
	var r_noloc: Dictionary = sim.resolve_mission_report(0, "Remote Scouts", "recon", "Far Peak", {"leader_name": "Offmap Scout"})
	if bool(r_noloc.get("has_location", true)):
		c6_ok = false
		errors.append("C6_NOLOC: Offmap mission report unexpectedly had has_location=true.")
	clause_results.append({"clause": "C6_UNREAD_SPLIT_RESTORE_ZOOM", "ok": c6_ok})
	raw_lines.append("[C6_UNREAD_SPLIT_RESTORE_ZOOM] ok=%s restored_idx=%d" % [str(c6_ok), restored_idx])

	# -----------------------------------------------------------------------
	# Clause 7: Retention VERIFY Table Arithmetic Closure, Detail Horizon, List Cap, Filter-only
	# -----------------------------------------------------------------------
	var ret_val: Dictionary = ReportsSystem.validate_retention_table()
	var c7_ok: bool = bool(ret_val.get("ok", false)) and int(ret_val.get("row_count", 0)) == 5
	if not c7_ok:
		errors.append("C7_RETENTION_TABLE: %s" % str(ret_val.get("errors", [])))

	# Advance time past detail horizon (~1 year = 403200 ticks) and verify detail becomes unavailable
	var old_rep_id: int = int(r_combat["id"])
	var old_last_tick: int = int(r_combat["last_tick"])
	sim.tick = old_last_tick + ReportsSystem.SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS - 10
	sim.enforce_report_retention()
	if not bool(sim.get_report_by_id(old_rep_id).get("detail_available", false)):
		c7_ok = false
		errors.append("C7_HORIZON_EARLY: Detail expired before detail_horizon_ticks!")

	sim.tick = old_last_tick + ReportsSystem.SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS + 1
	sim.enforce_report_retention()
	var expired_rep: Dictionary = sim.get_report_by_id(old_rep_id)
	if bool(expired_rep.get("detail_available", true)) or not ReportsSystem.get_report_detail_lines(expired_rep).is_empty():
		c7_ok = false
		errors.append("C7_HORIZON_EXPIRE: Detail did not become unavailable past detail_horizon_ticks!")

	# Verify detail overlay renders "Detail no longer available." (not degraded summary)
	menu.push("reports_detail", {"report_id": old_rep_id, "list_index": 0, "scroll_offset": 0})
	ui["mode"] = "reports_detail"
	ui["overlay"] = "reports_detail"
	rend.render(grid, sim, ui)
	var expired_screen: String = _grid_full_text(grid)
	if expired_screen.find(ReportsSystem.DETAIL_UNAVAILABLE_TEXT) == -1:
		c7_ok = false
		errors.append("C7_UNAVAIL_RENDER: Detail view did not render '%s'." % ReportsSystem.DETAIL_UNAVAILABLE_TEXT)
	menu.pop()
	ui["mode"] = "main"
	ui["overlay"] = ""

	# Save/reload persistence test BEFORE cap flood (so both expired and non-expired + read/unread survive!)
	var fresh_rep: Dictionary = sim.resolve_combat_exchange(u2_id, u3_id, {"damage_amount": 9, "force_new_report": true})
	var fresh_id: int = int(fresh_rep["id"])
	var fresh_lines_before: Array[Dictionary] = ReportsSystem.get_report_detail_lines(fresh_rep)
	var saved_dict: Dictionary = sim.serialize(true)
	var parsed: Variant = JSON.parse_string(JSON.stringify(saved_dict))
	var reloaded: Simulation = Simulation.deserialize(parsed as Dictionary) if parsed is Dictionary else null
	var c8_ok: bool = (reloaded != null and reloaded.reports.size() == sim.reports.size())
	if reloaded != null:
		var rel_expired: Dictionary = reloaded.get_report_by_id(old_rep_id)
		var rel_fresh: Dictionary = reloaded.get_report_by_id(fresh_id)
		var rel_read: Dictionary = reloaded.get_report_by_id(chosen_id)
		if rel_expired.is_empty() or bool(rel_expired.get("detail_available", true)):
			c8_ok = false
			errors.append("C8_RELOAD_EXPIRED: detail_available=false did not persist across reload.")
		if rel_fresh.is_empty() or not bool(rel_fresh.get("unread", false)) or not bool(rel_fresh.get("detail_available", false)):
			c8_ok = false
			errors.append("C8_RELOAD_FRESH: Fresh unread report did not persist across reload.")
		if ReportsSystem.get_report_detail_lines(rel_fresh).size() != fresh_lines_before.size():
			c8_ok = false
			errors.append("C8_RELOAD_TEXT: Fresh report recorded detail lines changed on reload.")
		if rel_read.is_empty() or bool(rel_read.get("unread", true)):
			c8_ok = false
			errors.append("C8_RELOAD_READ: Read report did not stay unread=false across reload.")

	# Now test list cap (165 = 15 * 11): push 180 reports and verify cap drops oldest cleanly
	var cap: int = ReportsSystem.SAFE_DEFAULT_VRF_13_1_LIST_CAP
	for n in range(180):
		sim.tick += 5
		sim.resolve_combat_exchange(u1_id, u2_id, {"damage_amount": 1, "force_new_report": true})
	if sim.reports.size() != cap:
		c7_ok = false
		errors.append("C7_LIST_CAP: Expected reports.size()==%d, got %d." % [cap, sim.reports.size()])
	# Filtering never clears
	var cnt_before_filter: int = sim.reports.size()
	var _f_c: Array[Dictionary] = sim.get_grouped_reports("combat")
	var _f_t: Array[Dictionary] = sim.get_grouped_reports("tribute")
	if sim.reports.size() != cnt_before_filter:
		c7_ok = false
		errors.append("C7_FILTER_CLEARED: Category filtering mutated reports count.")

	grid.free()

	clause_results.append({"clause": "C7_RETENTION_TABLE_HORIZON_AND_CAP", "ok": c7_ok})
	clause_results.append({"clause": "C8_SAVE_RELOAD_PERSISTENCE", "ok": c8_ok})
	raw_lines.append("[C7_RETENTION_TABLE_HORIZON_AND_CAP] ok=%s cap=%d" % [str(c7_ok), sim.reports.size()])
	raw_lines.append("[C8_SAVE_RELOAD_PERSISTENCE] ok=%s" % str(c8_ok))

	# -----------------------------------------------------------------------
	# Clause 9: VERIFY Register (51 rows) & Prompt 13.1 PARTIAL standing-rule gate
	# -----------------------------------------------------------------------
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	var vreg_13_1: Dictionary = VerifyRegister.evaluate_prompt_gate("13.1", [
		"VRF_13_1_I_SENTENCE",
		"VRF_13_1_UNIQUE_ACTION_S",
		"VRF_13_1_MAIN_VIEW_SENTENCE",
		"VRF_13_1_RETENTION",
	])
	var c9_ok: bool = (
		bool(vreg_diff.get("ok", false))
		and int(vreg_diff.get("actual_count", 0)) == VerifyRegister.EXPECTED_SEED_ROW_COUNT
		and str(vreg_13_1.get("check_status", "")) == "PARTIAL"
		and not bool(vreg_13_1.get("blocked", true))
	)
	if not c9_ok:
		errors.append("C9_VERIFY_REGISTER: diff=%s gate=%s" % [str(vreg_diff), str(vreg_13_1.get("check_status", ""))])
	clause_results.append({"clause": "C9_VERIFY_REGISTER_51_ROWS_PARTIAL", "ok": c9_ok})
	raw_lines.append("[C9_VERIFY_REGISTER_51_ROWS_PARTIAL] ok=%s rows=%d status=%s" % [
		str(c9_ok), int(vreg_diff.get("actual_count", 0)), str(vreg_13_1.get("check_status", ""))
	])

	var all_ok: bool = errors.is_empty()
	raw_lines.append("")
	raw_lines.append("FUNCTIONAL_CHECKS: %s (VERIFY_REGISTER_STATUS: %s)" % [
		"PASS" if all_ok else "FAIL",
		str(vreg_13_1.get("check_status", "FAIL")),
	])
	for e in errors:
		raw_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"seed": GATE_SEED,
		"fixture_id": FIXTURE_ID,
		"clause_results": clause_results,
		"errors": errors,
		"verify_gate": vreg_13_1,
		"report_text": "\n".join(raw_lines) + "\n",
	}
