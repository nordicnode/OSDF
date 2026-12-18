class_name Prompt132Gate
extends RefCounted

## Prompt 13.2 Verification Gate (Combat Report Identity and Routing):
##   Verifies all 7 requirements:
##     1. One report per creature per engagement (both sides, including hunted animals; never per-strike or shared)
##     2. Creation vs Append (UCR vs UCR_A; incidental outside-combat fall/slip/vomit/falling-item create NO report)
##     3. Categorisation by context, not participants (sparring S/LCYAN, hunting H/LGREEN incl. prey, combat C/LRED;
##        same two creatures sparring vs real fight; identical text generation)
##     4. Start/end conditions & VRF_13_2_INACTIVITY_WINDOW inclusive boundary (window-1 & window same report,
##        window+1 new report; wound->flee->kill stays one report; verify_register.txt row VERIFY/PARTIAL)
##     5. Death & aftermath lines (killing blow & bleeding out append & close both; preserved in r;
##        found dead later, ghosts, memorials, corpse hauling create NO combat reports)
##     6. Adventure mode upper-centre perception-limited feed vs Fortress mode absence
##     7. Separation from announcements (disabling announcement display never suppresses report recording)

const GATE_SEED := 13201
const FIXTURE_ID := "PROMPT_13_2_COMBAT_REPORT_ROUTING_V1"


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
	raw_lines.append("# Prompt 13.2 Combat Report Identity and Routing Verification Gate")
	raw_lines.append("SEED: %d" % GATE_SEED)
	raw_lines.append("FIXTURE_ID: %s" % FIXTURE_ID)
	raw_lines.append("")

	var sim: Simulation = Simulation.new(GATE_SEED)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var sz: int = sim.world.surface_z

	# Spawn live test creatures
	var dwarf1: Dictionary = sim.creatures[0]
	var dwarf2: Dictionary = sim.creatures[1]
	var hunter: Dictionary = sim.creatures[2]
	var civilian: Dictionary = sim.creatures[3]
	var d1_id: int = int(dwarf1["id"])
	var d2_id: int = int(dwarf2["id"])
	var hunter_id: int = int(hunter["id"])
	var civ_id: int = int(civilian["id"])

	var goblin: Dictionary = sim.spawn_creature("goblin", "Ushrir Darktooth", "Goblin Spearman", "invader", "invader", Vector3i(cx + 1, cy, sz), {"hostile": true})
	var gob_id: int = int(goblin["id"])
	var deer: Dictionary = sim.spawn_creature("deer", "White-tailed Deer", "Animal", "wildlife", "wildlife", Vector3i(cx + 2, cy, sz), {})
	var deer_id: int = int(deer["id"])

	# -----------------------------------------------------------------------
	# Req 1: One report per creature per engagement (both sides, chronological, brief lulls stay 1)
	# -----------------------------------------------------------------------
	sim.tick = 100
	var r1_d1: Dictionary = sim.resolve_combat_exchange(d1_id, gob_id, {
		"weapon_name": "iron battle axe", "weapon_material": "iron", "attack_type": "slash",
		"body_part": "left arm", "damage_amount": 10, "outcome": "ongoing",
	})
	sim.tick = 108 # brief lull
	sim.resolve_combat_exchange(gob_id, d1_id, {
		"weapon_name": "copper spear", "weapon_material": "copper", "attack_type": "stab",
		"body_part": "upper body", "hit_result": "parried", "defense_item": "iron battle axe", "outcome": "ongoing",
	})
	sim.tick = 120
	sim.resolve_combat_exchange(d1_id, gob_id, {
		"weapon_name": "iron battle axe", "weapon_material": "iron", "attack_type": "slash",
		"body_part": "right leg", "damage_amount": 12, "outcome": "ongoing",
	})
	var d1_reps: Array[Dictionary] = sim.get_reports_for_unit(d1_id, "combat")
	var gob_reps: Array[Dictionary] = sim.get_reports_for_unit(gob_id, "combat")
	var r1_ok: bool = (
		d1_reps.size() == 1
		and gob_reps.size() == 1
		and int(d1_reps[0]["id"]) != int(gob_reps[0]["id"])
		and (d1_reps[0]["events"] as Array).size() == 3
		and (gob_reps[0]["events"] as Array).size() == 3
	)
	if r1_ok:
		# Verify chronological order of recorded ticks
		var d1_ents: Array = d1_reps[0]["entries"]
		var prev_t: int = -1
		for ent_v in d1_ents:
			var t_v: int = int((ent_v as Dictionary).get("tick", 0))
			if t_v < prev_t:
				r1_ok = false
			prev_t = t_v
	if not r1_ok:
		errors.append("R1_ONE_PER_CREATURE: d1_reps=%d gob_reps=%d" % [d1_reps.size(), gob_reps.size()])
	clause_results.append({"clause": "R1_ONE_REPORT_PER_CREATURE_BOTH_SIDES", "ok": r1_ok})
	raw_lines.append("[R1_ONE_REPORT_PER_CREATURE_BOTH_SIDES] ok=%s d1_id=%d gob_id=%d" % [
		str(r1_ok), int(d1_reps[0]["id"]) if not d1_reps.is_empty() else -1, int(gob_reps[0]["id"]) if not gob_reps.is_empty() else -1
	])

	# -----------------------------------------------------------------------
	# Req 2: Creation vs Append (UCR vs UCR_A) & Incidental outside-combat events
	# -----------------------------------------------------------------------
	var reports_before_inc: int = sim.reports.size()
	var d1_entries_before: int = (d1_reps[0]["entries"] as Array).size()
	# Civilian has NO active report: fall_over, slip, vomit, falling_item MUST create NO report and NOT leak onto d1
	var inc_fall: Dictionary = sim.record_incidental_unit_event(civ_id, "fall_over")
	var inc_slip: Dictionary = sim.record_incidental_unit_event(civ_id, "slip")
	var inc_vomit: Dictionary = sim.record_incidental_unit_event(civ_id, "vomit")
	var inc_item: Dictionary = sim.record_incidental_unit_event(civ_id, "falling_item", "", {"item_name": "a falling boulder"})
	# Also test UCR_A via announcement routing for a unit with NO active report
	sim.add_announcement(
		"%s falls over!" % str(civilian["name"]),
		CP437.YELLOW,
		"FALL_OVER",
		Vector3i(int(civilian["x"]), int(civilian["y"]), int(civilian["z"])),
		[{"id": civ_id, "name": str(civilian["name"]), "kind": "creature"}]
	)
	var civ_reps_after_inc: Array[Dictionary] = sim.get_reports_for_unit(civ_id)
	var d1_entries_after_other_inc: int = (d1_reps[0]["entries"] as Array).size()

	# Now test UCR_A for d1 who DOES have an active report -> MUST append to d1's active report
	var inc_d1_active: Dictionary = sim.record_incidental_unit_event(d1_id, "fall_over")
	var d1_entries_after_own_inc: int = (d1_reps[0]["entries"] as Array).size()

	var r2_ok: bool = (
		inc_fall.is_empty()
		and inc_slip.is_empty()
		and inc_vomit.is_empty()
		and inc_item.is_empty()
		and civ_reps_after_inc.is_empty()
		and sim.reports.size() == reports_before_inc
		and d1_entries_after_other_inc == d1_entries_before
		and not inc_d1_active.is_empty()
		and int(inc_d1_active["id"]) == int(d1_reps[0]["id"])
		and d1_entries_after_own_inc == d1_entries_before + 1
	)
	if not r2_ok:
		errors.append("R2_UCR_VS_UCR_A: civ_reps=%d total_before=%d total_now=%d d1_before=%d d1_other=%d d1_own=%d" % [
			civ_reps_after_inc.size(), reports_before_inc, sim.reports.size(),
			d1_entries_before, d1_entries_after_other_inc, d1_entries_after_own_inc
		])
	clause_results.append({"clause": "R2_UCR_VS_UCR_A_INCIDENTAL_DROP", "ok": r2_ok})
	raw_lines.append("[R2_UCR_VS_UCR_A_INCIDENTAL_DROP] ok=%s" % str(r2_ok))

	# -----------------------------------------------------------------------
	# Req 3: Categorisation by context, not participants + identical text generation
	# -----------------------------------------------------------------------
	# 3a) Sparring in barracks: d2 (soldier) vs d1 (stronger partner) -> sparring (S, LCYAN) for BOTH
	sim.tick = 200
	var r_spar: Dictionary = sim.resolve_martial_exchange_by_context("sparring", d2_id, d1_id, {
		"weapon_name": "wooden training sword", "weapon_material": "wood", "attack_type": "slash",
		"body_part": "upper body", "damage_amount": 3, "outcome": "ongoing",
	})
	var d2_spar_reps: Array[Dictionary] = sim.get_reports_for_unit(d2_id, "sparring")
	var d1_spar_reps: Array[Dictionary] = sim.get_reports_for_unit(d1_id, "sparring")

	# 3b) Same two creatures (d2 and d1) fighting for real the next day -> combat (C, LRED)
	sim.tick = 2000
	var r_real: Dictionary = sim.resolve_martial_exchange_by_context("combat", d2_id, d1_id, {
		"weapon_name": "iron short sword", "weapon_material": "iron", "attack_type": "slash",
		"body_part": "upper body", "damage_amount": 14, "outcome": "ongoing",
	})
	var d2_combat_reps: Array[Dictionary] = sim.get_reports_for_unit(d2_id, "combat")

	# 3c) Hunting: hunter shooting deer -> hunting (H, LGREEN) for BOTH hunter AND deer!
	sim.tick = 2050
	var r_hunt: Dictionary = sim.resolve_martial_exchange_by_context("hunting", hunter_id, deer_id, {
		"weapon_name": "copper bolt", "weapon_material": "copper", "attack_type": "shoot",
		"body_part": "upper body", "damage_amount": 18, "outcome": "ongoing",
	})
	var hunter_reps: Array[Dictionary] = sim.get_reports_for_unit(hunter_id, "hunting")
	var deer_reps: Array[Dictionary] = sim.get_reports_for_unit(deer_id, "hunting")

	# 3d) Civilian brawling goblin in dining hall -> combat (C, LRED) for BOTH
	var goblin2: Dictionary = sim.spawn_creature("goblin", "Ngok Mug", "Goblin Brawler", "invader", "invader", Vector3i(cx, cy + 1, sz), {"hostile": true})
	var gob2_id: int = int(goblin2["id"])
	var r_brawl: Dictionary = sim.resolve_martial_exchange_by_context("combat", civ_id, gob2_id, {
		"weapon_name": "fist", "weapon_material": "", "attack_type": "punch",
		"body_part": "head", "damage_amount": 6, "outcome": "ongoing",
	})
	var civ_combat_reps: Array[Dictionary] = sim.get_reports_for_unit(civ_id, "combat")

	# 3e) Identical text generation for combat, hunting, and sparring given identical event fields
	var base_ev: Dictionary = {
		"event_id": 999, "tick": 2100, "date_str": "1st Granite, 251",
		"attacker_name": "Urist", "defender_name": "Goblin",
		"weapon_name": "short sword", "weapon_material": "iron", "attack_type": "slash",
		"body_part": "left arm", "hit_result": "hit",
		"tissue_layers": ["skin", "muscle"], "damage_severity": "torn", "damage_amount": 12,
		"outcome": "ongoing",
	}
	var ev_c: Dictionary = base_ev.duplicate(true)
	ev_c["kind"] = "combat"
	var ev_h: Dictionary = base_ev.duplicate(true)
	ev_h["kind"] = "hunting"
	var ev_s: Dictionary = base_ev.duplicate(true)
	ev_s["kind"] = "sparring"
	var txt_c: Array[Dictionary] = ReportsSystem.generate_event_lines(ev_c)
	var txt_h: Array[Dictionary] = ReportsSystem.generate_event_lines(ev_h)
	var txt_s: Array[Dictionary] = ReportsSystem.generate_event_lines(ev_s)
	var text_identical: bool = (
		txt_c.size() == 1 and txt_h.size() == 1 and txt_s.size() == 1
		and str(txt_c[0]["text"]) == str(txt_h[0]["text"])
		and str(txt_c[0]["text"]) == str(txt_s[0]["text"])
		and int(txt_c[0]["color_slot"]) == int(txt_h[0]["color_slot"])
		and int(txt_c[0]["color_slot"]) == int(txt_s[0]["color_slot"])
	)

	var r3_ok: bool = (
		d2_spar_reps.size() == 1 and d1_spar_reps.size() == 1
		and ReportsSystem.get_report_flag_letter(r_spar) == "S"
		and ReportsSystem.get_report_flag_color(r_spar) == CP437.LCYAN
		and d2_combat_reps.size() == 1
		and ReportsSystem.get_report_flag_letter(r_real) == "C"
		and ReportsSystem.get_report_flag_color(r_real) == CP437.LRED
		and hunter_reps.size() == 1 and deer_reps.size() == 1
		and ReportsSystem.get_report_flag_letter(r_hunt) == "H"
		and ReportsSystem.get_report_flag_color(r_hunt) == CP437.LGREEN
		and ReportsSystem.get_report_flag_letter(deer_reps[0]) == "H"
		and ReportsSystem.get_report_flag_color(deer_reps[0]) == CP437.LGREEN
		and civ_combat_reps.size() == 1
		and ReportsSystem.get_report_flag_letter(r_brawl) == "C"
		and ReportsSystem.get_report_flag_color(r_brawl) == CP437.LRED
		and text_identical
	)
	if not r3_ok:
		errors.append("R3_CONTEXT_CATEGORISATION: spar=(%d,%d) hunt=(%d,%d) civ=%d text_eq=%s" % [
			d2_spar_reps.size(), d1_spar_reps.size(), hunter_reps.size(), deer_reps.size(),
			civ_combat_reps.size(), str(text_identical)
		])
	clause_results.append({"clause": "R3_CONTEXT_CATEGORISATION_AND_IDENTICAL_TEXT", "ok": r3_ok})
	raw_lines.append("[R3_CONTEXT_CATEGORISATION_AND_IDENTICAL_TEXT] ok=%s" % str(r3_ok))

	# -----------------------------------------------------------------------
	# Req 4: Start/end conditions, Wound->Flee->Kill = 1 report, & VRF_13_2_INACTIVITY_WINDOW boundary
	# -----------------------------------------------------------------------
	var w: int = ReportsSystem.VRF_13_2_INACTIVITY_WINDOW
	var fighter_a: Dictionary = sim.spawn_creature("dwarf", "Kadol Axehand", "Axedwarf", "fortress", "worker", Vector3i(cx + 3, cy, sz), {})
	var runner_g: Dictionary = sim.spawn_creature("goblin", "Smoog Runner", "Goblin Thief", "invader", "invader", Vector3i(cx + 4, cy, sz), {"hostile": true})
	var fa_id: int = int(fighter_a["id"])
	var rg_id: int = int(runner_g["id"])

	# 4a) Wound -> Flee -> Kill in same engagement = ONE report containing all three
	sim.tick = 5000
	var r_wfk_1: Dictionary = sim.resolve_combat_exchange(fa_id, rg_id, {
		"damage_amount": 25, "bleeding": "heavy", "outcome": "ongoing",
	})
	sim.tick = 5040
	sim.resolve_combat_exchange(fa_id, rg_id, {
		"hit_result": "miss", "outcome": "fled",
	})
	sim.tick = 5400 # chased across map, still within VRF_13_2_INACTIVITY_WINDOW
	sim.resolve_combat_exchange(fa_id, rg_id, {
		"damage_amount": 90, "outcome": "slain",
	})
	var rg_reps: Array[Dictionary] = sim.get_reports_for_unit(rg_id, "combat")
	var fa_reps: Array[Dictionary] = sim.get_reports_for_unit(fa_id, "combat")
	var rg_lines_joined: String = ""
	if rg_reps.size() == 1:
		for ln in ReportsSystem.get_report_detail_lines(rg_reps[0]):
			rg_lines_joined += str(ln["text"]) + "\n"
	var wfk_ok: bool = (
		rg_reps.size() == 1
		and fa_reps.size() == 1
		and rg_lines_joined.find("bleeding heavily") != -1
		and rg_lines_joined.find("flees in terror") != -1
		and rg_lines_joined.find("has been struck down") != -1
	)

	# 4b) Exact inclusive boundary test: window-1 (1199), window (1200), window+1 (1201)
	var b_u1: Dictionary = sim.spawn_creature("dwarf", "Rith Watch", "Speardwarf", "fortress", "worker", Vector3i(cx + 5, cy, sz), {})
	var b_u2: Dictionary = sim.spawn_creature("goblin", "Gash Probe", "Goblin Lasher", "invader", "invader", Vector3i(cx + 6, cy, sz), {"hostile": true})
	var bu1_id: int = int(b_u1["id"])
	var bu2_id: int = int(b_u2["id"])

	sim.tick = 10000
	var rb_0: Dictionary = sim.resolve_combat_exchange(bu1_id, bu2_id, {"damage_amount": 5, "outcome": "ongoing"})
	var rb_0_id: int = int(rb_0["id"])

	# Delta = window - 1 (1199) -> MUST stay same report
	sim.tick = 10000 + (w - 1)
	var rb_wm1: Dictionary = sim.resolve_combat_exchange(bu1_id, bu2_id, {"damage_amount": 5, "outcome": "ongoing"})
	var wm1_same: bool = (int(rb_wm1["id"]) == rb_0_id)

	# Delta = window (1200, inclusive boundary) -> MUST stay same report
	var t_base_eq: int = sim.tick
	sim.tick = t_base_eq + w
	var rb_w: Dictionary = sim.resolve_combat_exchange(bu1_id, bu2_id, {"damage_amount": 5, "outcome": "ongoing"})
	var w_same: bool = (int(rb_w["id"]) == rb_0_id)

	# Delta = window + 1 (1201) -> MUST close old report and start NEW report
	var t_base_gt: int = sim.tick
	sim.tick = t_base_gt + (w + 1)
	var rb_wp1: Dictionary = sim.resolve_combat_exchange(bu1_id, bu2_id, {"damage_amount": 5, "outcome": "ongoing"})
	var wp1_new: bool = (
		int(rb_wp1["id"]) != rb_0_id
		and not bool(sim.get_report_by_id(rb_0_id).get("active", true))
		and sim.get_reports_for_unit(bu1_id, "combat").size() == 2
		and sim.get_reports_for_unit(bu2_id, "combat").size() == 2
	)

	# 4c) VERIFY register check for VRF_13_2_INACTIVITY_WINDOW
	var vreg_diff: Dictionary = VerifyRegister.diff_against_seed()
	var vreg_13_2: Dictionary = VerifyRegister.evaluate_prompt_gate("13.2", ["VRF_13_2_INACTIVITY_WINDOW"])
	var vreg_ok: bool = (
		w == 1200
		and bool(vreg_diff.get("ok", false))
		and int(vreg_diff.get("actual_count", 0)) == VerifyRegister.EXPECTED_SEED_ROW_COUNT
		and str(vreg_13_2.get("check_status", "")) == "PARTIAL"
		and not bool(vreg_13_2.get("blocked", true))
	)

	var r4_ok: bool = wfk_ok and wm1_same and w_same and wp1_new and vreg_ok
	if not r4_ok:
		errors.append("R4_BOUNDARY_AND_LIFECYCLE: wfk=%s wm1=%s w=%s wp1=%s vreg=%s (status=%s)" % [
			str(wfk_ok), str(wm1_same), str(w_same), str(wp1_new), str(vreg_ok), str(vreg_13_2.get("check_status", ""))
		])
	clause_results.append({"clause": "R4_LIFECYCLE_AND_VRF_13_2_INACTIVITY_WINDOW", "ok": r4_ok})
	raw_lines.append("[R4_LIFECYCLE_AND_VRF_13_2_INACTIVITY_WINDOW] ok=%s window=%d wm1_same=%s w_same=%s wp1_new=%s vreg_status=%s" % [
		str(r4_ok), w, str(wm1_same), str(w_same), str(wp1_new), str(vreg_13_2.get("check_status", ""))
	])

	# -----------------------------------------------------------------------
	# Req 5: Death & aftermath lines (bleeding out) + preservation in r + non-combat exclusion
	# -----------------------------------------------------------------------
	# 5a) From 4a: killing blow closed BOTH victim's (rg) and killer's (fa) reports, yet both remain readable in r
	var death_closed_and_preserved: bool = (
		rg_reps.size() == 1
		and not bool(rg_reps[0].get("active", true))
		and not bool(fa_reps[0].get("active", true))
		and not sim.get_report_by_id(int(rg_reps[0]["id"])).is_empty()
		and not ReportsSystem.get_report_detail_lines(rg_reps[0]).is_empty()
	)

	# 5b) Bleeding-out aftermath appends to BOTH victim's and killer's active reports and closes both
	var bleed_v: Dictionary = sim.spawn_creature("goblin", "Zul Bleeder", "Goblin Lasher", "invader", "invader", Vector3i(cx + 2, cy + 2, sz), {"hostile": true})
	var bleed_k: Dictionary = sim.spawn_creature("dwarf", "Mistem Edge", "Sworddwarf", "fortress", "worker", Vector3i(cx + 1, cy + 2, sz), {})
	var bv_id: int = int(bleed_v["id"])
	var bk_id: int = int(bleed_k["id"])
	sim.tick = 15000
	var r_bk: Dictionary = sim.resolve_combat_exchange(bk_id, bv_id, {
		"damage_amount": 40, "artery_torn": true, "bleeding": "arterial", "outcome": "ongoing",
	})
	sim.tick = 15060
	var after_res: Dictionary = sim.resolve_combat_aftermath(bv_id, "bled_to_death")
	var bv_rep: Dictionary = sim.get_reports_for_unit(bv_id, "combat")[0]
	var bk_rep: Dictionary = sim.get_report_by_id(int(r_bk["id"]))
	var bv_has_bleed_death: bool = false
	for ln in ReportsSystem.get_report_detail_lines(bv_rep):
		if str(ln["text"]).find("bled to death") != -1:
			bv_has_bleed_death = true
	var bk_has_bleed_death: bool = false
	for ln in ReportsSystem.get_report_detail_lines(bk_rep):
		if str(ln["text"]).find("bled to death") != -1:
			bk_has_bleed_death = true
	var bleed_ok: bool = (
		bool(after_res.get("appended", false))
		and bv_has_bleed_death
		and bk_has_bleed_death
		and not bool(bv_rep.get("active", true))
		and not bool(bk_rep.get("active", true))
	)

	# 5c) Found dead later, ghosts, memorials, and corpse hauling create NO combat reports
	var non_combat_u: Dictionary = sim.spawn_creature("dwarf", "Onul Quiet", "Mason", "fortress", "worker", Vector3i(cx + 4, cy + 4, sz), {})
	var ncu_id: int = int(non_combat_u["id"])
	var reps_before_nc: int = sim.reports.size()
	sim.kill_creature(ncu_id, "starvation", false) # undiscovered death outside combat
	var corpse_id: int = 0
	for it in sim.items:
		if str(it.get("kind", "")) == "corpse" and int(it.get("deceased_id", 0)) == ncu_id:
			corpse_id = int(it["id"])
			break
	sim.discover_corpse(corpse_id) # found dead later
	sim.record_non_combat_post_death_event("ghost", ncu_id, "Onul Quiet has risen as a ghost!")
	sim.record_non_combat_post_death_event("memorial", ncu_id, "A memorial slab to Onul Quiet has been engraved.")
	sim.record_non_combat_post_death_event("corpse_haul", ncu_id, "Hauling Onul Quiet's corpse.")
	var non_combat_ok: bool = (
		sim.reports.size() == reps_before_nc
		and sim.get_reports_for_unit(ncu_id).is_empty()
	)

	var r5_ok: bool = death_closed_and_preserved and bleed_ok and non_combat_ok
	if not r5_ok:
		errors.append("R5_DEATH_AND_AFTERMATH: preserved=%s bleed=%s non_combat=%s" % [
			str(death_closed_and_preserved), str(bleed_ok), str(non_combat_ok)
		])
	clause_results.append({"clause": "R5_DEATH_AFTERMATH_AND_NON_COMBAT_EXCLUSION", "ok": r5_ok})
	raw_lines.append("[R5_DEATH_AFTERMATH_AND_NON_COMBAT_EXCLUSION] ok=%s" % str(r5_ok))

	# -----------------------------------------------------------------------
	# Req 6: Adventure mode upper-centre perception-limited feed vs Fortress mode absence
	# -----------------------------------------------------------------------
	# 6a) Fortress mode NEVER populates adventure_combat_feed and NEVER draws upper-centre combat feed
	var fort_feed_empty: bool = sim.adventure_combat_feed.is_empty()
	var menu: MenuSystem = MenuSystem.new()
	var f_ui: Dictionary = _make_test_ui(menu)
	var grid: TerminalGrid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var rend: FortressRenderer = FortressRenderer.new()
	rend.compute_layout(80, 25, 0)
	rend.render(grid, sim, f_ui)
	var fort_top_rows: String = _grid_row_text(grid, 1) + "\n" + _grid_row_text(grid, 2) + "\n" + _grid_row_text(grid, 3)
	var fort_no_feed: bool = (
		fort_feed_empty
		and fort_top_rows.find("slashes") == -1
		and fort_top_rows.find("bled to death") == -1
		and ReportsSystem.render_adventure_combat_feed(grid, sim, rend.map_rect) == 0
	)

	# 6b) Adventure mode: player, companion, and nearby combat display in upper-centre; distant combat does NOT
	var adv_sim: Simulation = Simulation.new(GATE_SEED + 1)
	adv_sim.game_mode = "adventurer"
	var acx: int = adv_sim.world.camp_x
	var acy: int = adv_sim.world.camp_y
	var asz: int = adv_sim.world.surface_z
	var adv_hero: Dictionary = adv_sim.spawn_creature("dwarf", "Bembul Wanderer", "Adventurer", "fortress", "worker", Vector3i(acx, acy, asz), {})
	var adv_comp: Dictionary = adv_sim.spawn_creature("dwarf", "Lorbam Ally", "Companion", "fortress", "worker", Vector3i(acx + 2, acy, asz), {})
	var adv_near_enemy: Dictionary = adv_sim.spawn_creature("goblin", "Near Goblin", "Goblin", "invader", "invader", Vector3i(acx + 3, acy, asz), {"hostile": true})
	var adv_far_a: Dictionary = adv_sim.spawn_creature("goblin", "Distant Raider A", "Goblin", "invader", "invader", Vector3i(mini(adv_sim.world.width - 2, acx + 30), acy, asz), {"hostile": true})
	var adv_far_b: Dictionary = adv_sim.spawn_creature("goblin", "Distant Raider B", "Goblin", "invader", "invader", Vector3i(mini(adv_sim.world.width - 2, acx + 31), acy, asz), {"hostile": true})
	# Ensure distant fighters are strictly > ADVENTURE_PERCEPTION_RADIUS away from hero
	adv_far_a["x"] = acx + ReportsSystem.ADVENTURE_PERCEPTION_RADIUS + 10
	adv_far_b["x"] = acx + ReportsSystem.ADVENTURE_PERCEPTION_RADIUS + 11
	adv_sim.set_adventure_context(int(adv_hero["id"]), Vector3i(acx, acy, asz), [int(adv_comp["id"])])

	# Distant combat: recorded in reports, MUST NOT appear in adventure_combat_feed
	adv_sim.resolve_combat_exchange(int(adv_far_a["id"]), int(adv_far_b["id"]), {
		"weapon_name": "bronze mace", "weapon_material": "bronze", "attack_type": "bash",
		"body_part": "head", "damage_amount": 10, "outcome": "ongoing",
		"has_location": true, "x": int(adv_far_a["x"]), "y": acy, "z": asz,
	})
	var distant_recorded: bool = (
		adv_sim.get_reports_for_unit(int(adv_far_a["id"]), "combat").size() == 1
		and adv_sim.get_reports_for_unit(int(adv_far_b["id"]), "combat").size() == 1
	)
	var distant_hidden_from_feed: bool = adv_sim.adventure_combat_feed.is_empty()

	# Player / Companion nearby combat: recorded AND displayed in upper-centre!
	adv_sim.resolve_combat_exchange(int(adv_hero["id"]), int(adv_near_enemy["id"]), {
		"weapon_name": "steel sword", "weapon_material": "steel", "attack_type": "slash",
		"body_part": "upper body", "damage_amount": 15, "outcome": "ongoing",
	})
	adv_sim.resolve_combat_exchange(int(adv_comp["id"]), int(adv_near_enemy["id"]), {
		"weapon_name": "iron spear", "weapon_material": "iron", "attack_type": "stab",
		"body_part": "left leg", "damage_amount": 12, "outcome": "ongoing",
	})
	var adv_ui: Dictionary = {
		"cam_x": 0, "cam_y": 0, "current_z": asz,
		"cursor_x": acx, "cursor_y": acy, "cursor_active": false,
		"mode": "main", "paused": false,
		"adv_x": acx, "adv_y": acy, "adv_z": asz, "adv_turns": 1,
	}
	TitleRenderer.render_adventurer(grid, rend, adv_sim, adv_ui)
	var adv_upper_text: String = _grid_row_text(grid, 1) + "\n" + _grid_row_text(grid, 2) + "\n" + _grid_row_text(grid, 3)
	var adv_feed_shown: bool = (
		adv_sim.adventure_combat_feed.size() >= 2
		and adv_upper_text.find("Bembul Wanderer") != -1
		and adv_upper_text.find("Lorbam Ally") != -1
		and adv_upper_text.find("Distant Raider") == -1
	)

	var r6_ok: bool = fort_no_feed and distant_recorded and distant_hidden_from_feed and adv_feed_shown
	if not r6_ok:
		errors.append("R6_ADVENTURE_VS_FORTRESS_DISPLAY: fort_no_feed=%s dist_rec=%s dist_hid=%s adv_shown=%s" % [
			str(fort_no_feed), str(distant_recorded), str(distant_hidden_from_feed), str(adv_feed_shown)
		])
	clause_results.append({"clause": "R6_ADVENTURE_UPPER_CENTRE_AND_FORTRESS_ABSENCE", "ok": r6_ok})
	raw_lines.append("[R6_ADVENTURE_UPPER_CENTRE_AND_FORTRESS_ABSENCE] ok=%s" % str(r6_ok))

	# -----------------------------------------------------------------------
	# Req 7: Interaction with announcements (separate systems; disabling display never suppresses reports)
	# -----------------------------------------------------------------------
	var sep_sim: Simulation = Simulation.new(GATE_SEED + 2)
	var s_u1: int = int(sep_sim.creatures[0]["id"])
	var s_u2: int = int(sep_sim.creatures[1]["id"])
	# Disable announcement display (d_display=false, a_display=false) for COMBAT_STRIKE
	sep_sim.set_announcement_routing_override("COMBAT_STRIKE", {
		"a_display": false, "d_display": false, "pause": false, "recenter": false,
		"box": false, "alert": false, "ucr": true, "ucr_a": false,
	})
	var ann_before: int = sep_sim.announcements.size()
	var bot_before: int = sep_sim.bottom_announcement_lines.size()
	sep_sim.resolve_combat_exchange(s_u1, s_u2, {"damage_amount": 11, "outcome": "ongoing"})
	var ann_after_direct: int = sep_sim.announcements.size()
	var bot_after_direct: int = sep_sim.bottom_announcement_lines.size()
	var direct_rep_recorded: bool = (
		sep_sim.get_reports_for_unit(s_u1, "combat").size() == 1
		and sep_sim.get_reports_for_unit(s_u2, "combat").size() == 1
	)
	# Also trigger via announcement with display disabled -> bottom_announcement_lines stays unchanged, report STILL recorded!
	var s_u3: int = int(sep_sim.creatures[2]["id"])
	var s_u4: int = int(sep_sim.creatures[3]["id"])
	sep_sim.trigger_combat_event(s_u3, s_u4, "COMBAT_STRIKE", "strikes")
	var display_suppressed_but_report_recorded: bool = (
		sep_sim.bottom_announcement_lines.size() == bot_before
		and sep_sim.get_reports_for_unit(s_u3, "combat").size() == 1
		and sep_sim.get_reports_for_unit(s_u4, "combat").size() == 1
	)
	var r7_ok: bool = (
		direct_rep_recorded
		and ann_after_direct == ann_before
		and bot_after_direct == bot_before
		and display_suppressed_but_report_recorded
	)
	if not r7_ok:
		errors.append("R7_ANNOUNCEMENTS_SEPARATE: direct=%s ann_delta=%d bot_delta=%d suppressed_rec=%s" % [
			str(direct_rep_recorded), ann_after_direct - ann_before, bot_after_direct - bot_before,
			str(display_suppressed_but_report_recorded)
		])
	clause_results.append({"clause": "R7_ANNOUNCEMENTS_AND_REPORTS_SEPARATE", "ok": r7_ok})
	raw_lines.append("[R7_ANNOUNCEMENTS_AND_REPORTS_SEPARATE] ok=%s" % str(r7_ok))

	grid.free()

	var all_ok: bool = errors.is_empty()
	raw_lines.append("")
	raw_lines.append("FUNCTIONAL_CHECKS: %s (VERIFY_REGISTER_STATUS: %s)" % [
		"PASS" if all_ok else "FAIL",
		str(vreg_13_2.get("check_status", "FAIL")),
	])
	for e in errors:
		raw_lines.append("  ERROR: %s" % e)

	return {
		"ok": all_ok,
		"seed": GATE_SEED,
		"fixture_id": FIXTURE_ID,
		"clause_results": clause_results,
		"errors": errors,
		"verify_gate": vreg_13_2,
		"report_text": "\n".join(raw_lines) + "\n",
	}
