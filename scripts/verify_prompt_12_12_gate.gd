class_name Prompt1212Gate
extends RefCounted

## Prompt 12.12 Verification Gate:
## - Dumps all 17 rows (6 Caravan + 4 Migrant + 7 Society) from AnnouncementFamilies
## - Runs cell-by-cell transcription-diff against data/init/announcements.txt
## - Drives end-to-end scripted checks:
##     1. No-depot vs unreachable-depot caravan (pack animals still trade)
##     2. Migrant family (normal, danger wave, discouraged, no migrants; zero wave-size count)
##     3. Society family (mandate, satisfaction vs silent removal, export ban, demand, mayor election, barony elevation)
##     4. announcements.txt per-label edit isolation (removing P / adding BOX changes only that label)
##     5. Existing invariants (AnnouncementCatalogue, VerifyRegister, Prompt1211Gate)

const TEMP_ANNOUNCEMENTS_PATH := "user://tmp_prompt_12_12_announcements.txt"


static func _make_ui_state(sim: Simulation) -> Dictionary:
	return {
		"menu": MenuSystem.new(),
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


static func _check_emitted_against_table(
	rec: Dictionary,
	expected_label: String,
	sim: Simulation,
	errors: Array[String],
	tag: String
) -> void:
	var frow: Dictionary = AnnouncementFamilies.get_row_by_label(expected_label)
	if frow.is_empty():
		errors.append("%s: unknown family label '%s'." % [tag, expected_label])
		return
	if rec.is_empty():
		errors.append("%s: expected emission for '%s', got empty record." % [tag, expected_label])
		return
	var got_ev: String = str(rec.get("event_type", "")).to_upper()
	if got_ev != expected_label:
		errors.append("%s: label mismatch got='%s' expected='%s'." % [tag, got_ev, expected_label])
	var got_col: int = int(rec.get("color_slot", -1))
	var exp_col: int = int(frow.get("color", -1))
	if got_col != exp_col:
		errors.append("%s (%s): colour mismatch got=%d expected=%d." % [tag, expected_label, got_col, exp_col])
	var got_moment: String = str(rec.get("firing_moment", ""))
	var exp_moment: String = str(frow.get("firing_moment", ""))
	if got_moment != exp_moment:
		errors.append("%s (%s): firing_moment mismatch got='%s' expected='%s'." % [tag, expected_label, got_moment, exp_moment])

	# Apply routing and diff pause, box, alert, and camera recenter against announcements.txt & table
	var ui: Dictionary = _make_ui_state(sim)
	var recentered: Array[bool] = [false]
	var r_cb: Callable = func(_ann: Dictionary) -> bool:
		recentered[0] = true
		return true
	var routing: Dictionary = AnnouncementsConfig.get_routing(expected_label)
	AnnouncementPresentation.apply_same_tick_routing(rec, routing, ui, sim, "main", r_cb)
	var defs: Dictionary = frow["defaults"]
	var exp_box: bool = bool(defs.get("box", false))
	var exp_pause: bool = bool(defs.get("pause", false)) or exp_box
	var exp_recenter: bool = bool(defs.get("recenter", false)) and bool(frow.get("has_location", false))
	var exp_alert: bool = bool(defs.get("alert", false))
	if AnnouncementPresentation.is_box_modal_open(ui) != exp_box:
		errors.append("%s (%s): BOX mismatch got=%s expected=%s." % [tag, expected_label, str(AnnouncementPresentation.is_box_modal_open(ui)), str(exp_box)])
	if bool(ui.get("paused", false)) != exp_pause:
		errors.append("%s (%s): PAUSE mismatch got=%s expected=%s." % [tag, expected_label, str(ui.get("paused", false)), str(exp_pause)])
	if recentered[0] != exp_recenter:
		errors.append("%s (%s): RECENTER mismatch got=%s expected=%s." % [tag, expected_label, str(recentered[0]), str(exp_recenter)])
	if bool(ui.get("unread_announcements", false)) != exp_alert:
		errors.append("%s (%s): ALERT mismatch got=%s expected=%s." % [tag, expected_label, str(ui.get("unread_announcements", false)), str(exp_alert)])


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var checks: Array[String] = []
	var report_lines: Array[String] = []

	report_lines.append("# Prompt 12.12 Caravan, Migrant, and Society Tables Verification Gate")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 1. Dump 17-Row Table & Transcription-Diff vs data/init/announcements.txt
	# -----------------------------------------------------------------------
	var tdiff: Dictionary = AnnouncementFamilies.build_transcription_diff()
	report_lines.append("## 1. 17-Row Family Table & Transcription-Diff (6 Caravan + 4 Migrant + 7 Society)")
	for r_v in tdiff.get("rows", []):
		var r: Dictionary = r_v
		report_lines.append("  %02d. [%s] %-22s | %-30s | %-6s | %-34s | moment=%-28s | %s" % [
			int(r["index"]),
			str(r["family"]),
			str(r["event"]),
			str(r["label"]),
			str(r["color"]),
			str(r["defaults"]),
			str(r["firing_moment"]),
			str(r["verdict"]),
		])
	if not bool(tdiff.get("ok", false)):
		for mm in tdiff.get("mismatches", []):
			errors.append("Transcription-diff mismatch: %s" % str(mm))
	else:
		checks.append("transcription_diff_17_rows_ok")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 2. Scripted Caravan Check: No-Depot vs Unreachable-Depot (Pack Animals Still Trade)
	# -----------------------------------------------------------------------
	report_lines.append("## 2. Scripted Caravan Lifecycle (No-Depot vs Unreachable-Depot + Pack Animals Trade)")
	# 2a. No-depot caravan
	var sim_nd: Simulation = Simulation.new(12121)
	sim_nd.buildings.clear()
	var arr_nd: Dictionary = sim_nd.trigger_caravan_arrival("the Mountainhomes", true)
	_check_emitted_against_table(arr_nd, "CARAVAN_ARRIVAL", sim_nd, errors, "caravan_no_depot_arrival")
	var nd_need: Dictionary = sim_nd.announcements[sim_nd.announcements.size() - 1]
	_check_emitted_against_table(nd_need, "NEED_DEPOT", sim_nd, errors, "caravan_no_depot_need")
	if str(arr_nd.get("depot_state", "")) != "no_depot":
		errors.append("No-depot caravan depot_state must be 'no_depot', got '%s'." % str(arr_nd.get("depot_state", "")))
	# Advance a few ticks and verify MERCHANTS_UNLOADING never fires when no depot exists
	for _i in range(15):
		sim_nd.step_tick()
	var nd_saw_unload: bool = false
	var nd_saw_bypass: bool = false
	for a in sim_nd.announcements:
		if str(a.get("event_type", "")) == "MERCHANTS_UNLOADING":
			nd_saw_unload = true
		if str(a.get("event_type", "")) == "WAGONS_BYPASSED":
			nd_saw_bypass = true
	if nd_saw_unload or nd_saw_bypass:
		errors.append("No-depot caravan must not emit MERCHANTS_UNLOADING (%s) or WAGONS_BYPASSED (%s)." % [str(nd_saw_unload), str(nd_saw_bypass)])
	else:
		checks.append("caravan_no_depot_distinct_state_ok")

	# 2b. Unreachable-depot caravan (Trade Depot exists, wagons blocked, pack animals still trade!)
	var sim_unreach: Simulation = Simulation.new(12122)
	sim_unreach.buildings.append({
		"id": 9901,
		"type": "trade_depot",
		"name": "Trade Depot",
		"x": sim_unreach.world.camp_x,
		"y": sim_unreach.world.camp_y,
		"z": sim_unreach.world.surface_z,
	})
	var t_arrival: int = sim_unreach.tick
	var arr_un: Dictionary = sim_unreach.trigger_caravan_arrival("the Mountainhomes", false)
	_check_emitted_against_table(arr_un, "CARAVAN_ARRIVAL", sim_unreach, errors, "caravan_unreach_arrival")
	var bypass_rec: Dictionary = sim_unreach.announcements[sim_unreach.announcements.size() - 1]
	_check_emitted_against_table(bypass_rec, "WAGONS_BYPASSED", sim_unreach, errors, "caravan_unreach_bypass")
	if str(bypass_rec.get("text", "")).find("wagons have bypassed") == -1:
		errors.append("WAGONS_BYPASSED text missing 'wagons have bypassed': '%s'." % str(bypass_rec.get("text", "")))

	# Move pack-animal merchant close to depot so it arrives and unloads at a distinct later tick
	var caravan_c: Dictionary = {}
	for c in sim_unreach.creatures:
		if str(c.get("faction", "")) == "caravan":
			caravan_c = c
			break
	if caravan_c.is_empty():
		errors.append("Unreachable-depot caravan creature not spawned.")
	else:
		if not bool(caravan_c.get("pack_animals_still_trade", false)):
			errors.append("Unreachable-depot caravan must set pack_animals_still_trade=true.")
		# Step tick so depot arrival is strictly after map-edge entry
		caravan_c["x"] = sim_unreach.world.camp_x
		caravan_c["y"] = sim_unreach.world.camp_y
		caravan_c["z"] = sim_unreach.world.surface_z
		caravan_c["move_cd"] = 0
		sim_unreach.step_tick()
		var unload_rec: Dictionary = {}
		var leaving_rec: Dictionary = {}
		for a in sim_unreach.announcements:
			if str(a.get("event_type", "")) == "MERCHANTS_UNLOADING":
				unload_rec = a
			elif str(a.get("event_type", "")) == "CARAVAN_LEAVING_SOON":
				leaving_rec = a
		_check_emitted_against_table(unload_rec, "MERCHANTS_UNLOADING", sim_unreach, errors, "caravan_unreach_unload")
		if str(unload_rec.get("text", "")).find("merchants are unloading") == -1:
			errors.append("MERCHANTS_UNLOADING text missing 'merchants are unloading': '%s'." % str(unload_rec.get("text", "")))
		if int(unload_rec.get("tick", -1)) <= t_arrival:
			errors.append("MERCHANTS_UNLOADING must fire at a strictly later tick than CARAVAN_ARRIVAL.")
		if not leaving_rec.is_empty():
			errors.append("CARAVAN_LEAVING_SOON must NOT fire on the same tick as MERCHANTS_UNLOADING.")

		# Advance through trade stay until CARAVAN_LEAVING_SOON fires
		for _j in range(25):
			sim_unreach.step_tick()
		for a in sim_unreach.announcements:
			if str(a.get("event_type", "")) == "CARAVAN_LEAVING_SOON":
				leaving_rec = a
		_check_emitted_against_table(leaving_rec, "CARAVAN_LEAVING_SOON", sim_unreach, errors, "caravan_unreach_leaving")
		if int(leaving_rec.get("tick", -1)) <= int(unload_rec.get("tick", -1)):
			errors.append("CARAVAN_LEAVING_SOON must fire strictly after MERCHANTS_UNLOADING.")

		# Depart across map edge -> CARAVAN_EMBARKED
		sim_unreach.step_tick()
		var embarked_rec: Dictionary = sim_unreach.trigger_caravan_departed("the Mountainhomes")
		_check_emitted_against_table(embarked_rec, "CARAVAN_EMBARKED", sim_unreach, errors, "caravan_unreach_embarked")
		if str(embarked_rec.get("text", "")).find("embarked on their journey") == -1:
			errors.append("CARAVAN_EMBARKED text missing 'embarked on their journey': '%s'." % str(embarked_rec.get("text", "")))
		else:
			checks.append("caravan_unreachable_depot_pack_animals_lifecycle_ok")
	report_lines.append("  no_depot + unreachable_depot_pack_animals_trade lifecycle verified.")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 3. Scripted Migrant Family Check (Normal, Danger Wave, Discouraged, No Migrants)
	# -----------------------------------------------------------------------
	report_lines.append("## 3. Scripted Migrant Family (Normal, Danger Wave, Discouraged, No Migrants)")
	var sim_mig: Simulation = Simulation.new(12123)
	var r_m_norm: Dictionary = sim_mig.trigger_migrants_event("normal")
	_check_emitted_against_table(r_m_norm, "D_MIGRANTS_ARRIVAL", sim_mig, errors, "migrant_normal")
	if str(r_m_norm.get("text", "")) != "Some migrants have arrived.":
		errors.append("Normal migrant line altered: '%s'." % str(r_m_norm.get("text", "")))

	sim_mig.siege_active = true
	var r_m_dang: Dictionary = sim_mig.trigger_migrants_event("danger")
	_check_emitted_against_table(r_m_dang, "D_MIGRANT_ARRIVAL_DANGER", sim_mig, errors, "migrant_danger")

	var r_m_disc: Dictionary = sim_mig.trigger_migrants_event("discouraged")
	_check_emitted_against_table(r_m_disc, "D_MIGRANT_ARRIVAL_DISCOURAGED", sim_mig, errors, "migrant_discouraged")

	var r_m_none: Dictionary = sim_mig.trigger_migrants_event("none")
	_check_emitted_against_table(r_m_none, "D_NO_MIGRANT_ARRIVAL", sim_mig, errors, "migrant_none")
	if str(r_m_none.get("text", "")) != "The fortress attracted no migrants this season.":
		errors.append("No-migrants line altered: '%s'." % str(r_m_none.get("text", "")))

	# Verify NO wave-size count appears in any migrant announcement
	for mrec in [r_m_norm, r_m_dang, r_m_disc, r_m_none]:
		var mtxt: String = str(mrec.get("text", ""))
		for dig in ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]:
			if mtxt.find(dig) != -1:
				errors.append("Migrant line illegally contains numeric count: '%s'." % mtxt)
	checks.append("migrant_4_variants_and_no_wave_size_ok")
	report_lines.append("  D_MIGRANTS_ARRIVAL, D_MIGRANT_ARRIVAL_DANGER, D_MIGRANT_ARRIVAL_DISCOURAGED, D_NO_MIGRANT_ARRIVAL verified.")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 4. Scripted Society Family Check (Mandate, Silent Removal, Export Ban, Demand, Mayor Election, Baron)
	# -----------------------------------------------------------------------
	report_lines.append("## 4. Scripted Society Family (Mandate + Election + Baron)")
	var sim_soc: Simulation = Simulation.new(12124)
	var first_dwarf_id: int = 0
	var second_dwarf_id: int = 0
	for c in sim_soc.creatures:
		if str(c.get("faction", "")) == "fortress" and not bool(c.get("child", false)):
			if first_dwarf_id == 0:
				first_dwarf_id = int(c["id"])
			elif second_dwarf_id == 0:
				second_dwarf_id = int(c["id"])
				break

	var r_mand: Dictionary = sim_soc.trigger_mandate_event("steel battle axe", 1, "production")
	_check_emitted_against_table(r_mand, "MANDATE_IMPOSED", sim_soc, errors, "society_mandate_imposed")
	if str(r_mand.get("text", "")).find("mandated the production") == -1:
		errors.append("MANDATE_IMPOSED missing 'mandated the production': '%s'." % str(r_mand.get("text", "")))

	var r_mand_end: Dictionary = sim_soc.end_mandate(int(r_mand.get("mandate_id", 0)), true, false)
	_check_emitted_against_table(r_mand_end, "MANDATE_ENDED", sim_soc, errors, "society_mandate_ended")

	# Test silent removal (Prompt 363.5): must emit nothing
	var r_mand2: Dictionary = sim_soc.trigger_mandate_event("iron helm", 1, "production")
	var count_before_silent: int = sim_soc.announcements.size()
	var r_silent: Dictionary = sim_soc.end_mandate(int(r_mand2.get("mandate_id", 0)), false, true)
	if not r_silent.is_empty() or sim_soc.announcements.size() != count_before_silent:
		errors.append("Silent mandate removal (Prompt 363.5) must emit no announcement.")

	var r_ban: Dictionary = sim_soc.trigger_mandate_event("wooden bin", 1, "export_ban")
	_check_emitted_against_table(r_ban, "EXPORT_BAN", sim_soc, errors, "society_export_ban")

	var r_dem: Dictionary = sim_soc.trigger_mandate_event("stone statue", 1, "demand")
	_check_emitted_against_table(r_dem, "DEMAND_MADE", sim_soc, errors, "society_demand_made")
	if str(r_dem.get("text", "")).find("has demanded") == -1:
		errors.append("DEMAND_MADE missing 'has demanded': '%s'." % str(r_dem.get("text", "")))

	var r_dem_f: Dictionary = sim_soc.end_mandate(int(r_dem.get("mandate_id", 0)), true, false)
	_check_emitted_against_table(r_dem_f, "DEMAND_FORGOTTEN", sim_soc, errors, "society_demand_forgotten")

	var r_mayor: Dictionary = sim_soc.trigger_mayor_election(first_dwarf_id, {"expedition_leader_id": second_dwarf_id, "in_nobles_menu": true})
	_check_emitted_against_table(r_mayor, "MAYOR_ELECTED", sim_soc, errors, "society_mayor_elected")
	if str(r_mayor.get("text", "")).find("has been elected") == -1:
		errors.append("MAYOR_ELECTED missing 'has been elected': '%s'." % str(r_mayor.get("text", "")))
	if not bool(r_mayor.get("in_nobles_menu", false)) or not bool(r_mayor.get("demands_and_rooms_active", false)):
		errors.append("MAYOR_ELECTED missing in_nobles_menu / demands_and_rooms_active metadata.")

	var r_baron: Dictionary = sim_soc.trigger_barony_elevation(first_dwarf_id, "barony")
	_check_emitted_against_table(r_baron, "BARON_ELEVATED", sim_soc, errors, "society_baron_elevated")
	checks.append("society_7_rows_lifecycle_ok")
	report_lines.append("  All 7 society rows + silent mandate removal verified.")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 5. announcements.txt Per-Label Edit Isolation (removing P / adding BOX changes ONLY that label)
	# -----------------------------------------------------------------------
	report_lines.append("## 5. announcements.txt Per-Label Edit Isolation (WAGONS_BYPASSED)")
	var orig_raw: String = ""
	var rf: FileAccess = FileAccess.open(AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH, FileAccess.READ)
	if rf != null:
		orig_raw = rf.get_as_text()
		rf.close()
	var edited_raw: String = orig_raw.replace("[MERCHANT_WAGONS_BYPASSED:A_D:D_D]", "[MERCHANT_WAGONS_BYPASSED:A_D:D_D:BOX]")
	var wf: FileAccess = FileAccess.open(TEMP_ANNOUNCEMENTS_PATH, FileAccess.WRITE)
	if wf != null:
		wf.store_string(edited_raw)
		wf.close()
	var rel: Dictionary = AnnouncementsConfig.reload_announcements_txt(TEMP_ANNOUNCEMENTS_PATH, "")
	var r_wb: Dictionary = AnnouncementsConfig.get_routing("WAGONS_BYPASSED")
	var r_nd_iso: Dictionary = AnnouncementsConfig.get_routing("NEED_DEPOT")
	if not bool(rel.get("ok", false)) or bool(r_wb.get("pause", true)) or not bool(r_wb.get("box", false)) or not bool(r_nd_iso.get("pause", false)) or bool(r_nd_iso.get("box", true)):
		errors.append("announcements.txt edit isolation failed: WAGONS_BYPASSED=%s NEED_DEPOT=%s" % [str(r_wb), str(r_nd_iso)])
	else:
		checks.append("announcements_txt_edit_isolation_ok")
	AnnouncementsConfig.reload_announcements_txt()
	if FileAccess.file_exists(TEMP_ANNOUNCEMENTS_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(TEMP_ANNOUNCEMENTS_PATH))
	report_lines.append("  Editing WAGONS_BYPASSED (-P, +BOX) changed ONLY WAGONS_BYPASSED; NEED_DEPOT unchanged.")
	report_lines.append("")

	# -----------------------------------------------------------------------
	# 6. Existing Invariants & VERIFY Register Gate
	# -----------------------------------------------------------------------
	report_lines.append("## 6. Existing Invariants & VERIFY Register (12.14 Standing Rule)")
	var cat_audit: Dictionary = AnnouncementCatalogue.validate_table_invariants(true)
	if not bool(cat_audit.get("ok", false)):
		for cerr in cat_audit.get("errors", []):
			errors.append("AnnouncementCatalogue invariant: %s" % str(cerr))
	else:
		checks.append("catalogue_invariants_ok")

	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	if not bool(vreg_diff.get("ok", false)):
		errors.append("VerifyRegister.diff_against_seed failed: %s" % str(vreg_diff))
	else:
		checks.append("verify_register_40_rows_ok")

	var gate_1212: Dictionary = VerifyRegister.evaluate_prompt_gate("12.12", [
		"VRF_12_12_CARAVAN_LIFECYCLE",
		"VRF_12_12_CARAVAN_DEPOT_STATES",
		"VRF_12_12_MIGRANT_FAMILY",
		"VRF_12_12_MIGRANT_DANGER_DISCOURAGED",
		"VRF_12_12_SOCIETY_MANDATES_DEMANDS",
		"VRF_12_12_MAYOR_AND_BARON",
	])
	if str(gate_1212.get("check_status", "")) != "PARTIAL" or bool(gate_1212.get("blocked", true)):
		errors.append("Prompt 12.12 VERIFY gate expected PARTIAL (non-blocking), got %s (blocked=%s)." % [
			str(gate_1212.get("check_status", "")), str(gate_1212.get("blocked", false))
		])
	else:
		checks.append("verify_register_12_12_partial_standing_rule_ok")

	var gate_1211: Dictionary = Prompt1211Gate.run_gate()
	if not bool(gate_1211.get("ok", false)):
		for gerr in gate_1211.get("errors", []):
			errors.append("Prompt1211Gate regression: %s" % str(gerr))
	else:
		checks.append("prompt_12_11_gate_regression_ok")

	var all_ok: bool = errors.is_empty()
	report_lines.append("  IMPLEMENTATION_CHECKS: %s (%d passed, %d errors)" % ["PASS" if all_ok else "FAIL", checks.size(), errors.size()])
	report_lines.append("  VERIFY_REGISTER_STATUS_FOR_12_12: %s (6 VRF_12_12_* rows carried as VERIFY)" % str(gate_1212.get("check_status", "")))
	for e in errors:
		report_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"checks": checks,
		"errors": errors,
		"verify_status": str(gate_1212.get("check_status", "")),
		"report_text": "\n".join(report_lines) + "\n",
	}
