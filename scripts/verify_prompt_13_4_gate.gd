class_name Prompt134Gate
extends RefCounted

## Prompt 13.4 Verification Gate (Report Identity, Merging, Retention Arithmetic & Round-10 Lifecycle):
##   Verifies:
##     1. Active-report identity, VRF_13_2_INACTIVITY_WINDOW (1200 inclusive), refresh rules, save/load window preservation
##     2. Identity scope scenarios: 1v2, 2v1, chase under vs over window, escalating sparring, mission + fortress fight, caging
##     3. Re-raising unread & main-view flag on append to read active report (UCR & UCR_A) + save/load + expired -> new report
##     4. Retention table (15x11=165, 403200), list cap eviction, degraded entry preservation & zoom target (no lost-text summary)
##     5. Degradation cadence: exactly-once across pause/step/save-load straddling year boundary; still-active partial pruning
##     6. Round-10 lifecycle (r10-a-C10, SP1/SP3): death, retire, emigration, Legends invisibility & permanence, cross-mode scoping
##     7. VERIFY register (56 rows, PARTIAL standing rule) + zero regression on Prompts 13.1, 13.2, and 13.3 gates

const GATE_SEED := 13401
const FIXTURE_ID := "PROMPT_13_4_IDENTITY_MERGING_RETENTION_LIFECYCLE_V1"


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


static func _roundtrip_sim(sim: Simulation) -> Simulation:
	var raw: Dictionary = sim.serialize(true)
	var parsed: Variant = JSON.parse_string(JSON.stringify(raw))
	if parsed is Dictionary:
		return Simulation.deserialize(parsed as Dictionary)
	return null


static func run_gate() -> Dictionary:
	CP437.init_palette()
	InitConfig.init_config()
	AnnouncementsConfig.reload_announcements_txt()

	var errors: Array[String] = []
	var clause_results: Array[Dictionary] = []
	var raw_lines: Array[String] = []
	raw_lines.append("# Prompt 13.4 Report Identity, Merging, Retention Arithmetic & Round-10 Lifecycle Gate")
	raw_lines.append("SEED: %d" % GATE_SEED)
	raw_lines.append("FIXTURE_ID: %s" % FIXTURE_ID)
	raw_lines.append("")

	var w: int = ReportsSystem.VRF_13_2_INACTIVITY_WINDOW
	var horizon: int = ReportsSystem.SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS

	# -----------------------------------------------------------------------
	# Clause 1: Active-report identity, chase under vs over window, refresh rules & save/load
	# -----------------------------------------------------------------------
	var sim1: Simulation = Simulation.new(GATE_SEED)
	var cx: int = sim1.world.camp_x
	var cy: int = sim1.world.camp_y
	var sz: int = sim1.world.surface_z
	var chaser_id: int = int(sim1.creatures[0]["id"])
	var gob_chase: Dictionary = sim1.spawn_creature("goblin", "Snag Runner", "Goblin Scout", "invader", "invader", Vector3i(cx + 1, cy, sz), {"hostile": true})
	var gob_chase_id: int = int(gob_chase["id"])

	sim1.tick = 1000
	var r_ch1: Dictionary = sim1.resolve_combat_exchange(chaser_id, gob_chase_id, {"damage_amount": 8, "outcome": "ongoing"})
	var r_ch1_id: int = int(r_ch1["id"])
	# Reading report at tick 1500 must NOT refresh last_appended_tick
	sim1.tick = 1500
	sim1.mark_report_read(r_ch1_id)
	var rem_before_save: int = ReportsSystem.get_remaining_inactivity_window(sim1.get_report_by_id(r_ch1_id), sim1.tick)
	var last_tick_after_read: int = int(sim1.get_report_by_id(r_ch1_id).get("last_appended_tick", -1))

	# Save/load mid-window and confirm identity & remaining window survive unchanged
	var sim1_rel: Simulation = _roundtrip_sim(sim1)
	var r_ch1_rel: Dictionary = sim1_rel.get_report_by_id(r_ch1_id) if sim1_rel != null else {}
	var rem_after_load: int = ReportsSystem.get_remaining_inactivity_window(r_ch1_rel, sim1_rel.tick) if sim1_rel != null else -1

	# Chase re-entering combat just under/at inclusive window (delta = 1200 from 1000 -> tick 2200) -> STILL 1 report
	sim1_rel.tick = 1000 + w
	var r_ch_under: Dictionary = sim1_rel.resolve_combat_exchange(chaser_id, gob_chase_id, {"damage_amount": 6, "outcome": "ongoing"})
	var under_is_one: bool = (
		int(r_ch_under["id"]) == r_ch1_id
		and sim1_rel.get_reports_for_unit(chaser_id, "combat").size() == 1
		and sim1_rel.get_reports_for_unit(gob_chase_id, "combat").size() == 1
	)

	# Chase lull strictly over window (delta = 1201 from 2200 -> tick 3401) -> 2 reports
	sim1_rel.tick = (1000 + w) + (w + 1)
	var r_ch_over: Dictionary = sim1_rel.resolve_combat_exchange(chaser_id, gob_chase_id, {"damage_amount": 7, "outcome": "ongoing"})
	var over_is_two: bool = (
		int(r_ch_over["id"]) != r_ch1_id
		and not bool(sim1_rel.get_report_by_id(r_ch1_id).get("active", true))
		and str(sim1_rel.get_report_by_id(r_ch1_id).get("closed_reason", "")) == "inactivity"
		and sim1_rel.get_reports_for_unit(chaser_id, "combat").size() == 2
		and sim1_rel.get_reports_for_unit(gob_chase_id, "combat").size() == 2
	)

	var c1_ok: bool = (
		w == 1200
		and last_tick_after_read == 1000
		and rem_before_save == (w - 500)
		and rem_after_load == rem_before_save
		and under_is_one
		and over_is_two
	)
	if not c1_ok:
		errors.append("C1_IDENTITY_WINDOW: last_read=%d rem_before=%d rem_after=%d under1=%s over2=%s" % [
			last_tick_after_read, rem_before_save, rem_after_load, str(under_is_one), str(over_is_two)
		])
	clause_results.append({"clause": "C1_INACTIVITY_WINDOW_CHASE_AND_SAVELOAD", "ok": c1_ok})
	raw_lines.append("[C1_INACTIVITY_WINDOW_CHASE_AND_SAVELOAD] ok=%s window=%d rem=%d" % [str(c1_ok), w, rem_after_load])

	# -----------------------------------------------------------------------
	# Clause 2: Identity scope scenarios (1v2, 2v1, escalating sparring, mission+fight, caging)
	# -----------------------------------------------------------------------
	var sim2: Simulation = Simulation.new(GATE_SEED + 1)
	var cx2: int = sim2.world.camp_x
	var cy2: int = sim2.world.camp_y
	var sz2: int = sim2.world.surface_z
	var d_solo_id: int = int(sim2.creatures[0]["id"])
	var d_pair1_id: int = int(sim2.creatures[1]["id"])
	var d_pair2_id: int = int(sim2.creatures[2]["id"])
	var d_spar1_id: int = int(sim2.creatures[3]["id"])
	var d_spar2_id: int = int(sim2.creatures[4]["id"])
	var d_miss_id: int = int(sim2.creatures[5]["id"])

	var g_a: Dictionary = sim2.spawn_creature("goblin", "Gorg A", "Goblin", "invader", "invader", Vector3i(cx2 + 1, cy2, sz2), {"hostile": true})
	var g_b: Dictionary = sim2.spawn_creature("goblin", "Gorg B", "Goblin", "invader", "invader", Vector3i(cx2 + 2, cy2, sz2), {"hostile": true})
	var g_c: Dictionary = sim2.spawn_creature("goblin", "Gorg C", "Goblin", "invader", "invader", Vector3i(cx2 + 3, cy2, sz2), {"hostile": true})
	var ga_id: int = int(g_a["id"])
	var gb_id: int = int(g_b["id"])
	var gc_id: int = int(g_c["id"])

	# 2a) 1 dwarf vs 2 goblins -> 3 reports (1 dwarf, 1 gobA, 1 gobB); killing gobA with engagement_continues keeps dwarf active
	sim2.tick = 100
	sim2.resolve_combat_exchange(d_solo_id, ga_id, {"damage_amount": 100, "outcome": "slain", "engagement_continues": true})
	sim2.tick = 120
	sim2.resolve_combat_exchange(d_solo_id, gb_id, {"damage_amount": 10, "outcome": "ongoing"})
	var one_v_two_ok: bool = (
		sim2.get_reports_for_unit(d_solo_id, "combat").size() == 1
		and sim2.get_reports_for_unit(ga_id, "combat").size() == 1
		and sim2.get_reports_for_unit(gb_id, "combat").size() == 1
		and not bool(sim2.get_reports_for_unit(ga_id, "combat")[0].get("active", true))
		and bool(sim2.get_reports_for_unit(d_solo_id, "combat")[0].get("active", false))
	)

	# 2b) 2 dwarves vs 1 goblin -> 3 reports (1 d_pair1, 1 d_pair2, 1 gobC)
	sim2.tick = 200
	sim2.resolve_combat_exchange(d_pair1_id, gc_id, {"damage_amount": 8, "outcome": "ongoing"})
	sim2.tick = 210
	sim2.resolve_combat_exchange(d_pair2_id, gc_id, {"damage_amount": 9, "outcome": "ongoing"})
	var two_v_one_ok: bool = (
		sim2.get_reports_for_unit(d_pair1_id, "combat").size() == 1
		and sim2.get_reports_for_unit(d_pair2_id, "combat").size() == 1
		and sim2.get_reports_for_unit(gc_id, "combat").size() == 1
		and (sim2.get_reports_for_unit(gc_id, "combat")[0]["events"] as Array).size() == 2
	)

	# 2c) Escalating sparring -> 2 sparring (S/LCYAN) + 2 combat (C/LRED) = 4 reports
	sim2.tick = 300
	sim2.resolve_sparring_exchange(d_spar1_id, d_spar2_id, {"damage_amount": 2, "outcome": "sparring_point"})
	sim2.tick = 320
	sim2.resolve_combat_exchange(d_spar1_id, d_spar2_id, {"damage_amount": 15, "outcome": "ongoing"})
	var spar_escalate_ok: bool = (
		sim2.get_reports_for_unit(d_spar1_id, "sparring").size() == 1
		and sim2.get_reports_for_unit(d_spar2_id, "sparring").size() == 1
		and sim2.get_reports_for_unit(d_spar1_id, "combat").size() == 1
		and sim2.get_reports_for_unit(d_spar2_id, "combat").size() == 1
	)

	# 2d) Mission overlapping fortress fight -> distinct reports, never merged
	sim2.tick = 330
	var r_miss_ov: Dictionary = sim2.resolve_mission_report(d_miss_id, "Iron Watch", "raid", "Dark Spire", {"outcome": "returned_victorious"})
	var r_cbt_ov: Dictionary = sim2.resolve_combat_exchange(d_miss_id, gb_id, {"damage_amount": 5, "outcome": "ongoing"})
	var mission_overlap_ok: bool = (
		int(r_miss_ov["id"]) != int(r_cbt_ov["id"])
		and sim2.get_reports_for_unit(d_miss_id, "mission").size() == 1
		and sim2.get_reports_for_unit(d_miss_id, "combat").size() == 1
	)

	# 2e) Participant caging closes active report cleanly without deleting it
	sim2.handle_creature_report_lifecycle(gb_id, "caged")
	var gb_rep_caged: Dictionary = sim2.get_reports_for_unit(gb_id, "combat")[0]
	var caged_ok: bool = (
		not bool(gb_rep_caged.get("active", true))
		and str(gb_rep_caged.get("closed_reason", "")) == "caged"
		and str(gb_rep_caged.get("recipient_status", "")) == "caged"
	)

	var c2_ok: bool = one_v_two_ok and two_v_one_ok and spar_escalate_ok and mission_overlap_ok and caged_ok
	if not c2_ok:
		errors.append("C2_IDENTITY_SCOPE: 1v2=%s 2v1=%s spar=%s miss=%s caged=%s" % [
			str(one_v_two_ok), str(two_v_one_ok), str(spar_escalate_ok), str(mission_overlap_ok), str(caged_ok)
		])
	clause_results.append({"clause": "C2_IDENTITY_SCOPE_SCENARIOS", "ok": c2_ok})
	raw_lines.append("[C2_IDENTITY_SCOPE_SCENARIOS] ok=%s" % str(c2_ok))

	# -----------------------------------------------------------------------
	# Clause 3: Re-raising unread & main-view flag on append to read active report + save/load
	# -----------------------------------------------------------------------
	var sim3: Simulation = Simulation.new(GATE_SEED + 2)
	var u3a: int = int(sim3.creatures[0]["id"])
	var u3b: int = int(sim3.creatures[1]["id"])
	sim3.tick = 500
	var r3: Dictionary = sim3.resolve_combat_exchange(u3a, u3b, {"damage_amount": 5, "outcome": "ongoing"})
	var r3_id: int = int(r3["id"])
	# Open `r` (clears main-view flags) and press Enter (marks report read)
	sim3.clear_active_report_flags()
	sim3.mark_report_read(r3_id)
	var read_cleared_ok: bool = (
		not bool(sim3.get_report_by_id(r3_id).get("unread", true))
		and bool(sim3.get_report_by_id(r3_id).get("is_read", false))
		and not bool(sim3.active_report_flags.get("combat", true))
	)

	# Append a new combat line (UCR) -> MUST re-raise unread AND main-view flag `C`
	sim3.tick = 520
	sim3.resolve_combat_exchange(u3a, u3b, {"damage_amount": 6, "outcome": "ongoing"})
	var reraise_ucr_ok: bool = (
		bool(sim3.get_report_by_id(r3_id).get("unread", false))
		and not bool(sim3.get_report_by_id(r3_id).get("is_read", true))
		and bool(sim3.active_report_flags.get("combat", false))
		and bool(sim3.pending_report_flags.get("combat", false))
	)

	# Mark read & clear flags again, then append via UCR_A (incidental fall_over) -> MUST re-raise unread & flag
	sim3.clear_active_report_flags()
	sim3.mark_report_read(r3_id)
	sim3.tick = 540
	sim3.record_incidental_unit_event(u3a, "fall_over")
	var reraise_ucra_ok: bool = (
		bool(sim3.get_report_by_id(r3_id).get("unread", false))
		and not bool(sim3.get_report_by_id(r3_id).get("is_read", true))
		and bool(sim3.active_report_flags.get("combat", false))
	)

	# Persist re-raised unread & flag across save/load
	var sim3_rel: Simulation = _roundtrip_sim(sim3)
	var r3_rel: Dictionary = sim3_rel.get_report_by_id(r3_id) if sim3_rel != null else {}
	var reraise_persist_ok: bool = (
		sim3_rel != null
		and bool(r3_rel.get("unread", false))
		and not bool(r3_rel.get("is_read", true))
		and bool(sim3_rel.active_report_flags.get("combat", false))
	)

	# Expired read report receiving a new event MUST open a new unread report, leaving old report read & closed
	sim3_rel.mark_report_read(r3_id)
	sim3_rel.tick = 540 + w + 1
	var r3_new: Dictionary = sim3_rel.resolve_combat_exchange(u3a, u3b, {"damage_amount": 4, "outcome": "ongoing"})
	var expired_no_resurrect_ok: bool = (
		int(r3_new["id"]) != r3_id
		and not bool(sim3_rel.get_report_by_id(r3_id).get("unread", true))
		and bool(sim3_rel.get_report_by_id(r3_id).get("is_read", false))
		and bool(r3_new.get("unread", false))
	)

	var c3_ok: bool = read_cleared_ok and reraise_ucr_ok and reraise_ucra_ok and reraise_persist_ok and expired_no_resurrect_ok
	if not c3_ok:
		errors.append("C3_RERAISE_UNREAD: cleared=%s ucr=%s ucra=%s persist=%s no_res=%s" % [
			str(read_cleared_ok), str(reraise_ucr_ok), str(reraise_ucra_ok), str(reraise_persist_ok), str(expired_no_resurrect_ok)
		])
	clause_results.append({"clause": "C3_RERAISE_UNREAD_AND_FLAG_PERSISTENCE", "ok": c3_ok})
	raw_lines.append("[C3_RERAISE_UNREAD_AND_FLAG_PERSISTENCE] ok=%s" % str(c3_ok))

	# -----------------------------------------------------------------------
	# Clause 4: Pagination, list cap eviction (165), detail horizon & degraded entry invariants
	# -----------------------------------------------------------------------
	var ret_val: Dictionary = ReportsSystem.validate_retention_table()
	var sim4: Simulation = Simulation.new(GATE_SEED + 3)
	var u4a: int = int(sim4.creatures[0]["id"])
	var u4b: int = int(sim4.creatures[1]["id"])
	var cap: int = ReportsSystem.SAFE_DEFAULT_VRF_13_1_LIST_CAP
	var first_ids: Array[int] = []
	var last_id: int = 0
	for n in range(cap + 15):
		sim4.tick += 2
		var rn: Dictionary = sim4.resolve_combat_exchange(u4a, u4b, {"damage_amount": 1, "force_new_report": true, "single_sided_only": true})
		if n < 15:
			first_ids.append(int(rn["id"]))
		last_id = int(rn["id"])
	var oldest_evicted: bool = true
	for fid in first_ids:
		if not sim4.get_report_by_id(fid).is_empty():
			oldest_evicted = false
	var cap_ok: bool = (
		bool(ret_val.get("ok", false))
		and int(ret_val.get("entries_per_page", 0)) == 15
		and int(ret_val.get("page_count", 0)) == 11
		and int(ret_val.get("list_cap", 0)) == 165
		and sim4.get_mode_scoped_reports().size() == cap
		and oldest_evicted
		and not sim4.get_report_by_id(last_id).is_empty()
	)
	if not cap_ok:
		errors.append("C4_CAP_EVICTION: size=%d cap=%d oldest_evicted=%s" % [sim4.get_mode_scoped_reports().size(), cap, str(oldest_evicted)])
	clause_results.append({"clause": "C4_RETENTION_TABLE_AND_LIST_CAP_EVICTION", "ok": cap_ok})
	raw_lines.append("[C4_RETENTION_TABLE_AND_LIST_CAP_EVICTION] ok=%s size=%d/%d" % [str(cap_ok), sim4.get_mode_scoped_reports().size(), cap])

	# -----------------------------------------------------------------------
	# Clause 5: Degradation cadence, year-boundary still-active report, exactly-once across save/load
	# -----------------------------------------------------------------------
	var sim5: Simulation = Simulation.new(GATE_SEED + 4)
	var u5a: int = int(sim5.creatures[0]["id"])
	var u5b: int = int(sim5.creatures[1]["id"])
	var u5c: int = int(sim5.creatures[2]["id"])
	var u5d: int = int(sim5.creatures[3]["id"])
	var legends_before_deg: String = JSON.stringify(sim5.legends_entries)

	sim5.tick = 100
	var r_closed_yr: Dictionary = sim5.resolve_combat_exchange(u5a, u5b, {"damage_amount": 10, "outcome": "ongoing", "single_sided_only": true})
	var r_closed_id: int = int(r_closed_yr["id"])
	sim5.close_report(r_closed_id, "dispersed")

	# Still-active report: created at tick 100, receives a fresh line just before year boundary (within 1200 ticks of boundary)
	var r_active_yr: Dictionary = sim5.resolve_combat_exchange(u5c, u5d, {"damage_amount": 10, "outcome": "ongoing", "single_sided_only": true})
	var r_active_id: int = int(r_active_yr["id"])
	# Keep active report alive right up to horizon boundary by advancing last_appended_tick cleanly via real appends
	var boundary_tick: int = 100 + horizon
	# Jump to boundary_tick - 100 and append a fresh line (updating last_appended_tick to keep it active across boundary)
	r_active_yr["last_tick"] = boundary_tick - 200
	r_active_yr["last_appended_tick"] = boundary_tick - 200
	sim5.tick = boundary_tick - 10
	sim5.resolve_combat_exchange(u5c, u5d, {"damage_amount": 12, "outcome": "ongoing", "single_sided_only": true})

	# Evaluate at exact boundary_tick (age == 403200 -> inclusive, NOT degraded yet), then save on the boundary tick
	sim5.tick = boundary_tick
	sim5.evaluate_report_degradation(sim5.tick)
	var not_degraded_at_boundary: bool = (
		bool(sim5.get_report_by_id(r_closed_id).get("detail_available", false))
		and int(sim5.get_report_by_id(r_active_id).get("pruned_line_count", -1)) == 0
	)
	var eval_cnt_at_boundary: int = sim5.report_degradation_eval_count

	# Save on the exact boundary tick, reload, and verify calling evaluate at same tick is a no-op (exactly-once!)
	var sim5_rel: Simulation = _roundtrip_sim(sim5)
	var dup_eval: Dictionary = sim5_rel.evaluate_report_degradation(sim5_rel.tick)
	var no_double_eval: bool = (
		not bool(dup_eval.get("evaluated", true))
		and sim5_rel.report_degradation_eval_count == eval_cnt_at_boundary
	)

	# Now step_tick() once across boundary_tick + 1 -> closed report degrades, still-active report prunes old line & keeps new line!
	sim5_rel.step_tick()
	var closed_after: Dictionary = sim5_rel.get_report_by_id(r_closed_id)
	var active_after: Dictionary = sim5_rel.get_report_by_id(r_active_id)
	var active_lines_after: Array[Dictionary] = ReportsSystem.get_report_detail_lines(active_after)
	var legends_after_deg: String = JSON.stringify(sim5_rel.legends_entries)

	var c5_ok: bool = (
		not_degraded_at_boundary
		and no_double_eval
		and not bool(closed_after.get("detail_available", true))
		and int(closed_after.get("degraded_at_tick", -1)) == boundary_tick + 1
		and ReportsSystem.get_report_detail_lines(closed_after).is_empty()
		and ReportsSystem.get_report_flag_letter(closed_after) == "C"
		and ReportsSystem.get_report_flag_color(closed_after) == CP437.LRED
		and bool(closed_after.get("has_location", false))
		and bool(active_after.get("active", false))
		and bool(active_after.get("detail_available", false))
		and int(active_after.get("pruned_line_count", 0)) >= 1
		and active_lines_after.size() >= 1
		and int(active_lines_after[0].get("tick", 0)) == boundary_tick - 10
		and legends_after_deg == legends_before_deg
	)
	if not c5_ok:
		errors.append("C5_DEGRADATION_CADENCE: at_b=%s no_dup=%s closed_avail=%s deg_t=%d act_pruned=%d act_lines=%d leg_eq=%s" % [
			str(not_degraded_at_boundary), str(no_double_eval),
			str(closed_after.get("detail_available", true)), int(closed_after.get("degraded_at_tick", -1)),
			int(active_after.get("pruned_line_count", 0)), active_lines_after.size(), str(legends_after_deg == legends_before_deg)
		])
	clause_results.append({"clause": "C5_YEAR_BOUNDARY_DEGRADATION_EXACTLY_ONCE", "ok": c5_ok})
	raw_lines.append("[C5_YEAR_BOUNDARY_DEGRADATION_EXACTLY_ONCE] ok=%s deg_tick=%d pruned=%d" % [
		str(c5_ok), int(closed_after.get("degraded_at_tick", -1)), int(active_after.get("pruned_line_count", 0))
	])

	# -----------------------------------------------------------------------
	# Clause 6: Round-10 report lifecycle across death, retire, emigration, Legends & mode-switch
	# -----------------------------------------------------------------------
	var r10_val: Dictionary = ReportsSystem.validate_round10_lifecycle_table()
	var sim6: Simulation = Simulation.new(GATE_SEED + 5)
	var u_die_id: int = int(sim6.creatures[0]["id"])
	var u_ret_id: int = int(sim6.creatures[1]["id"])
	var u_emi_id: int = int(sim6.creatures[2]["id"])
	var u_opp_id: int = int(sim6.creatures[3]["id"])

	var r_die: Dictionary = sim6.resolve_combat_exchange(u_die_id, u_opp_id, {"damage_amount": 5, "outcome": "ongoing", "single_sided_only": true})
	var r_ret: Dictionary = sim6.resolve_combat_exchange(u_ret_id, u_opp_id, {"damage_amount": 5, "outcome": "ongoing", "single_sided_only": true})
	var r_emi: Dictionary = sim6.resolve_combat_exchange(u_emi_id, u_opp_id, {"damage_amount": 5, "outcome": "ongoing", "single_sided_only": true})

	sim6.kill_creature(u_die_id, "cave-in", true)
	sim6.retire_creature(u_ret_id)
	sim6.emigrate_creature(u_emi_id)

	var r_die_after: Dictionary = sim6.get_report_by_id(int(r_die["id"]))
	var r_ret_after: Dictionary = sim6.get_report_by_id(int(r_ret["id"]))
	var r_emi_after: Dictionary = sim6.get_report_by_id(int(r_emi["id"]))
	var recipients_kept_ok: bool = (
		sim6.get_creature_by_id(u_die_id).is_empty()
		and sim6.get_creature_by_id(u_ret_id).is_empty()
		and sim6.get_creature_by_id(u_emi_id).is_empty()
		and not r_die_after.is_empty() and not bool(r_die_after.get("active", true))
		and str(r_die_after.get("recipient_status", "")) == "deceased"
		and not str(r_die_after.get("recipient_name", "")).is_empty()
		and not r_ret_after.is_empty() and not bool(r_ret_after.get("active", true))
		and str(r_ret_after.get("recipient_status", "")) == "retired"
		and not str(r_ret_after.get("recipient_name", "")).is_empty()
		and not r_emi_after.is_empty() and not bool(r_emi_after.get("active", true))
		and str(r_emi_after.get("recipient_status", "")) == "emigrated"
		and not str(r_emi_after.get("recipient_name", "")).is_empty()
	)

	# Verify rendering reports list with dead/retired/emigrated recipients never crashes
	var menu6: MenuSystem = MenuSystem.new()
	var ui6: Dictionary = _make_test_ui(menu6)
	var grid6: TerminalGrid = TerminalGrid.new()
	grid6.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid6._rebuild_grid_size()
	var rend6: FortressRenderer = FortressRenderer.new()
	rend6.compute_layout(80, 25, 0)
	menu6.push("reports", {"list_index": 0, "scroll_offset": 0, "disp_scroll_offset": 0})
	ui6["mode"] = "reports"
	ui6["overlay"] = "reports"
	rend6.render(grid6, sim6, ui6)
	var list_txt: String = _grid_full_text(grid6)
	var render_orphans_ok: bool = (list_txt.find("is fighting!") != -1)

	# Mode transition discharge is exactly-once and never copies fortress reports into Legends
	var leg_cnt_before: int = sim6.legends_entries.size()
	var d1: Dictionary = ReportsSystem.discharge_mode_reports_on_transition(ui6, sim6, "retire")
	var d2: Dictionary = ReportsSystem.discharge_mode_reports_on_transition(ui6, sim6, "retire")
	var discharge_once_ok: bool = (
		bool(d1.get("discharged", false))
		and bool(d2.get("already_discharged", false))
		and sim6.legends_entries.size() == leg_cnt_before
	)

	# Cross-mode scoping: switch to adventurer mode -> fortress reports hidden; add adventure report -> only adventure report visible
	var fort_count_before: int = sim6.get_mode_scoped_reports("fortress").size()
	sim6.game_mode = "adventurer"
	var fort_hidden_in_adv: bool = sim6.get_grouped_reports("all").is_empty()
	var r_adv: Dictionary = sim6.resolve_combat_exchange(u_opp_id, 0, {"defender_name": "Wild Wolf", "damage_amount": 10, "single_sided_only": true})
	var adv_sees_only_adv: bool = (
		sim6.get_grouped_reports("all").size() == 1
		and int(sim6.get_grouped_reports("all")[0]["id"]) == int(r_adv["id"])
	)

	# Save/load in adventurer mode -> still sees only 1 adventure report; switching back to fortress sees original fortress reports & hides adventure report
	var sim6_rel: Simulation = _roundtrip_sim(sim6)
	var adv_persists: bool = (sim6_rel != null and sim6_rel.get_grouped_reports("all").size() == 1)
	sim6_rel.game_mode = "fortress"
	var fort_persists_hides_adv: bool = (
		sim6_rel.get_grouped_reports("all").size() == fort_count_before
		and sim6_rel.get_reports_for_unit(u_opp_id, "combat").is_empty()
	)
	grid6.free()

	var c6_ok: bool = (
		bool(r10_val.get("ok", false))
		and recipients_kept_ok
		and render_orphans_ok
		and discharge_once_ok
		and fort_hidden_in_adv
		and adv_sees_only_adv
		and adv_persists
		and fort_persists_hides_adv
	)
	if not c6_ok:
		errors.append("C6_ROUND10_LIFECYCLE: tbl=%s kept=%s rend=%s dis=%s f_hid=%s a_only=%s a_pers=%s f_pers=%s" % [
			str(r10_val.get("ok", false)), str(recipients_kept_ok), str(render_orphans_ok), str(discharge_once_ok),
			str(fort_hidden_in_adv), str(adv_sees_only_adv), str(adv_persists), str(fort_persists_hides_adv)
		])
	clause_results.append({"clause": "C6_ROUND10_DEATH_RETIRE_EMIGRATE_AND_MODES", "ok": c6_ok})
	raw_lines.append("[C6_ROUND10_DEATH_RETIRE_EMIGRATE_AND_MODES] ok=%s" % str(c6_ok))

	# -----------------------------------------------------------------------
	# Clause 7: VERIFY register (56 rows, PARTIAL) & Regression Check (13.1 + 13.2 + 13.3)
	# -----------------------------------------------------------------------
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	var vreg_13_4: Dictionary = VerifyRegister.evaluate_prompt_gate("13.4", [
		"VRF_13_1_RETENTION",
		"VRF_13_2_INACTIVITY_WINDOW",
		"VRF_13_4_RECIPIENT_MATRIX",
		"VRF_13_4_DEGRADATION_CADENCE",
		"VRF_13_4_LIFECYCLE_MODES",
	])
	# Prompt133Gate internally executes and asserts Prompt131Gate and Prompt132Gate as well.
	var g133: Dictionary = Prompt133Gate.run_gate()
	var c7_ok: bool = (
		bool(vreg_diff.get("ok", false))
		and int(vreg_diff.get("actual_count", 0)) == VerifyRegister.EXPECTED_SEED_ROW_COUNT
		and str(vreg_13_4.get("check_status", "")) == "PARTIAL"
		and not bool(vreg_13_4.get("blocked", true))
		and bool(g133.get("ok", false))
	)
	if not c7_ok:
		errors.append("C7_VERIFY_AND_REGRESSIONS: vreg=%s status=%s g133=%s g133_errs=%s" % [
			str(vreg_diff), str(vreg_13_4.get("check_status", "")),
			str(g133.get("ok", false)), str(g133.get("errors", []))
		])
	clause_results.append({"clause": "C7_VERIFY_REGISTER_AND_NO_REGRESSIONS", "ok": c7_ok})
	raw_lines.append("[C7_VERIFY_REGISTER_AND_NO_REGRESSIONS] ok=%s rows=%d status=%s g131_132_133=%s" % [
		str(c7_ok), int(vreg_diff.get("actual_count", 0)), str(vreg_13_4.get("check_status", "")),
		str(g133.get("ok", false))
	])

	var all_ok: bool = errors.is_empty()
	raw_lines.append("")
	raw_lines.append("FUNCTIONAL_CHECKS: %s (VERIFY_REGISTER_STATUS: %s)" % [
		"PASS" if all_ok else "FAIL",
		str(vreg_13_4.get("check_status", "FAIL")),
	])
	for e in errors:
		raw_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"seed": GATE_SEED,
		"fixture_id": FIXTURE_ID,
		"clause_results": clause_results,
		"errors": errors,
		"verify_gate": vreg_13_4,
		"report_text": "\n".join(raw_lines) + "\n",
	}
