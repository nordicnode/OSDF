extends SceneTree
## Prompt 5.8 gate PASS PARTIAL: total order,
## both acquisition orders same winner, no
## blend, preemption cap alternation, winner
## clear recovery, loser fate, hazards, plus
## measured genuine distress evidence from
## VERIFY-35.17 sequential-48 v15/v22 held
## crossings, v18 onset, v14/v19/v20/v21
## absence and 9999/10000 threshold probes.
## Scope notes: v22 1-cell sampler, anywhere
## ch=25 not measured; v22 all 5 overlay
## widgets disabled, overlay glyphs absent by
## design; v22 shutdown abort after DONE, core
## PID 136035, is a caveat not a run crash.
## Mood -1, rating 2, legendary false in both
## held runs, so rank against mood/legendary
## stays interim and unproven. PARTIAL.
const Owner := preload(
	"res://scripts/flashing_state_precedence.gd")
var fails := 0
var checks := 0
func check(cond: bool, msg: String) -> void:
	checks += 1
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 10, "census 10 pairs")
	for r in rows:
		for k in ["claimants", "rank", "composition",
				"exemption", "stacking_ceiling",
				"tie_break", "winner", "loser",
				"loser_fate", "evaluation",
				"feedback", "verify", "label"]:
			check(r.has(k) and str(r[k]) != "",
				"tuple " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify")
		check("interim" in r["label"], "label")
		check("never blend" in r["composition"],
			"no blend genuine cell")
		check(str(Owner.ALTERNATE_PERIOD_TICKS) in
			r["composition"], "printed period")
		# Both acquisition orders, same winner.
		var a: String = r["claimants"][0]
		var b: String = r["claimants"][1]
		check(Owner.resolve([a, b], 0, 0)["winner"]
			== r["winner"], "order ab " + a + b)
		check(Owner.resolve([b, a], 0, 0)["winner"]
			== r["winner"], "order ba " + a + b)
		check(Owner.pair_row(b, a)["winner"]
			== r["winner"], "pair symmetric")
	check(Owner.pair_row("mood", "mood").is_empty(),
		"self pair refused")
	check(Owner.pair_row("bogus", "mood").is_empty(),
		"unknown refused")
	check(Owner.resolve([], 0, 0).is_empty(),
		"empty refused")
	check(Owner.resolve(["bogus"], 0, 0).is_empty(),
		"unknown set refused")
	# Winner clears: next claimant shows.
	var full := ["profession", "legendary", "mood"]
	check(Owner.resolve(full, 0, 0)["shown"] == "mood",
		"top shown")
	check(Owner.resolve(["profession", "legendary"],
		0, 0)["shown"] == "legendary",
		"recovery on winner clear")
	# Cap: before cap transient suppresses; after
	# cap alternation shows persistent identity in
	# second half-period, never permanently hidden.
	check(Owner.resolve(["mood", "profession"], 0,
		Owner.PREEMPT_CAP_TICKS - 1)["shown"]
		== "mood", "pre-cap suppress")
	check(Owner.resolve(["mood", "profession"],
		Owner.ALTERNATE_PERIOD_TICKS,
		Owner.PREEMPT_CAP_TICKS)["shown"]
		== "profession", "post-cap alternate")
	check(Owner.resolve(["mood", "profession"], 0,
		Owner.PREEMPT_CAP_TICKS)["shown"] == "mood",
		"post-cap first phase")
	# Losers recorded, never dropped.
	var res: Dictionary = Owner.resolve(full, 0, 0)
	check(res["losers"].size() == 2, "losers kept")
	for l in res["losers"]:
		check("suppressed-recorded" in l[1],
			"loser fate printed")
	check(Owner.hazards().size() == 4, "hazards 4")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim", "hazard label")
	# Measured distress threshold: absent below
	# 10000, entitled at/above 10000 exactly.
	check(Owner.DISTRESS_STRESS_THRESHOLD == 10000,
		"distress threshold 10000")
	check(Owner.DISTRESS_GLYPH == 25, "distress ch25")
	check(Owner.IDENTITY_GLYPH == 1, "identity ch1")
	check(not Owner.distress_entitled(286),
		"baseline 286 not entitled")
	check(not Owner.distress_entitled(9999),
		"9999 not entitled")
	check(Owner.distress_entitled(10000),
		"10000 entitled")
	check(Owner.distress_entitled(10002),
		"v22 crossing 10002 entitled")
	check(Owner.distress_entitled(10031),
		"v15 crossing 10031 entitled")
	var dc: Dictionary = Owner.distress_claimant(10000)
	check(dc["claimant"] == "distress"
		and dc["entitled"] == true
		and dc["glyph"] == 25
		and dc["identity_glyph"] == 1
		and dc["threshold"] == 10000
		and dc["verify"] == Owner.VERIFY_ROW,
		"distress claimant row")
	check("interim" in dc["label"],
		"rank period cap still interim")
	# Threshold probes: clean 9999 absence 0/2002,
	# held 10000 presence 299/2001.
	var ev: Dictionary = Owner.measured_evidence()
	var probes: Array = ev["threshold_probes"]
	check(probes.size() == 2, "threshold probes 2")
	check(probes[0]["stress"] == 9999
		and probes[0]["ch25"] == 0
		and probes[0]["total"] == 2002,
		"clean 9999 absence 0 of 2002")
	check(probes[1]["stress"] == 10000
		and probes[1]["ch25"] == 299
		and probes[1]["total"] == 2001,
		"held 10000 presence 299 of 2001")
	# Below-threshold stationary absence rows.
	var absence: Array = ev["absence"]
	var want_absence := [
		["v14", 11740, 4497], ["v19", 24740, 4364],
		["v20", 19517, 4985], ["v21", 16581, 3950],
	]
	check(absence.size() == 4, "absence rows 4")
	for i in want_absence.size():
		var a: Dictionary = absence[i]
		check(a["run"] == want_absence[i][0]
			and a["stationary_ch25"] == 0
			and a["stationary_total"]
				== want_absence[i][1]
			and a["stress_max"] == want_absence[i][2]
			and a["stress_max"] < 10000,
			"absence " + str(want_absence[i][0]))
		check(Owner.crossing_classification(0,
			a["stationary_ch25"]) == "absent",
			"absence class " + str(a["run"]))
	# v18 onset, distinct from held crossing.
	var onset: Dictionary = ev["onset"]
	check(onset["run"] == "v18"
		and onset["supplied"] == 40
		and onset["stress_poll"] == 9999
		and onset["first_ch25_after_poll_ticks"] == 28
		and onset["identified_ch25"] == 18
		and onset["identified_total"] == 169913
		and onset["stationary_ch25"] == 0
		and onset["stationary_total"] == 127808
		and onset["crossing_polls"] == 0
		and onset["ch25_runs"] == 3
		and onset["ch25_max_run"] == 11
		and onset["adj_1_to_25"] == 2
		and onset["adj_25_to_1"] == 0,
		"v18 onset exact")
	check(Owner.crossing_classification(
		onset["crossing_polls"],
		onset["identified_ch25"])
		== "onset-not-held", "v18 onset not held")
	# 2 held crossing runs, exact measured rows.
	var held: Array = ev["held_runs"]
	check(held.size() == 2, "held runs 2")
	var want_held := [
		{"run": "v15", "span": 144000,
			"sampler_cells": 25,
			"overlay_widgets_enabled": 5,
			"crossing_supplied": 31,
			"crossing_death": 37, "crossing_wave": 36,
			"crossing_poll_tick": 210746,
			"crossing_poll_stress": 10031,
			"previous_poll_tick": 210641,
			"previous_poll_stress": 9980,
			"first_ch25_tick": 210702,
			"crossing_polls": 571, "polls": 1675,
			"identified_ch25": 9982,
			"identified_total": 181388,
			"anywhere_ch25": 10055,
			"anywhere_total": 181388,
			"stationary_ch25": 7096,
			"stationary_total": 120041,
			"stationary_ch25_before_crossing": 0,
			"stationary_before_total": -1,
			"ch25_runs": 561, "ch25_max_run": 23,
			"adj_1_to_25": 500, "adj_25_to_1": 493,
			"stress_max": 11936,
			"stress_verify": 11936,
			"mood": -1, "rating": 2,
			"legendary": false,
			"shutdown_abort_after_done": false},
		{"run": "v22", "span": 144000,
			"sampler_cells": 1,
			"overlay_widgets_enabled": 0,
			"crossing_supplied": 38,
			"crossing_death": 44, "crossing_wave": 43,
			"crossing_poll_tick": 230712,
			"crossing_poll_stress": 10002,
			"previous_poll_tick": 230605,
			"previous_poll_stress": 9972,
			"first_ch25_tick": 230732,
			"crossing_polls": 139, "polls": 1623,
			"identified_ch25": 5812,
			"identified_total": 176039,
			"anywhere_ch25": -1, "anywhere_total": -1,
			"stationary_ch25": 4026,
			"stationary_total": 137080,
			"stationary_ch25_before_crossing": 0,
			"stationary_before_total": 126756,
			"ch25_runs": 274, "ch25_max_run": 35,
			"adj_1_to_25": 252, "adj_25_to_1": 247,
			"stress_max": 11175,
			"stress_verify": 11177,
			"mood": -1, "rating": 2,
			"legendary": false,
			"shutdown_abort_after_done": true},
	]
	for i in want_held.size():
		var h: Dictionary = held[i]
		var w: Dictionary = want_held[i]
		for k in w:
			check(h.has(k) and h[k] == w[k],
				"held " + str(w["run"]) + " " + k)
		# Stationary absence below crossing, then
		# recurring ch=25 runs after crossing with
		# clean ch1 adjacencies both directions.
		check(h["stationary_ch25_before_crossing"] == 0
			and h["previous_poll_stress"] < 10000
			and h["crossing_poll_stress"] >= 10000
			and h["ch25_runs"] > 1
			and h["adj_1_to_25"] > 0
			and h["adj_25_to_1"] > 0
			and h["identified_ch25"] > 0
			and h["stationary_ch25"] > 0,
			"held structure " + str(w["run"]))
		# First ch=25 inside or immediately after
		# the crossing poll interval.
		check(h["first_ch25_tick"]
				> h["previous_poll_tick"]
			and h["first_ch25_tick"]
				- h["crossing_poll_tick"] <= 20,
			"first ch25 timing " + str(w["run"]))
		# Unconfounded: no mood/legendary claimant.
		check(h["mood"] == -1 and h["rating"] == 2
			and h["legendary"] == false,
			"unconfounded " + str(w["run"]))
		check(Owner.crossing_classification(
			h["crossing_polls"],
			h["identified_ch25"])
			== "held-crossing",
			"held class " + str(w["run"]))
	# v15 first ch=25 inside interval, v22 20
	# ticks after crossing poll, exactly.
	check(held[0]["first_ch25_tick"]
		< held[0]["crossing_poll_tick"],
		"v15 first ch25 inside interval")
	check(held[1]["first_ch25_tick"]
		- held[1]["crossing_poll_tick"] == 20,
		"v22 first ch25 20 after poll")
	# Crossing ranges are trajectory variance,
	# never a single exact death/supplied/wave.
	check(ev["crossing_supplied_range"] == [31, 38],
		"crossing supplied range 31 to 38")
	check(ev["crossing_death_range"] == [37, 44],
		"crossing death range 37 to 44")
	check(ev["crossing_wave_range"] == [36, 43],
		"crossing wave range 36 to 43")
	check(held[0]["crossing_death"]
		!= held[1]["crossing_death"],
		"crossing death not single exact")
	# Scope: v22 anywhere not measured, overlay
	# off, shutdown abort caveat only.
	check(held[1]["anywhere_ch25"] == -1
		and held[1]["sampler_cells"] == 1
		and held[1]["overlay_widgets_enabled"] == 0
		and held[1]["shutdown_abort_after_done"]
			== true,
		"v22 scope notes")
	check(held[0]["anywhere_ch25"] == 10055
		and held[0]["sampler_cells"] == 25
		and held[0]["overlay_widgets_enabled"] == 5,
		"v15 anywhere measured")
	# Stress-driven resolution: distress absent
	# below 10000 even if listed, present and
	# shown over profession at/above 10000.
	check(Owner.resolve_at_stress(
		["distress", "profession"], 9999, 0, 0)
		["shown"] == "profession",
		"below 10000 distress absent")
	check(Owner.resolve_at_stress(
		["profession"], 9999, 0, 0)
		["distress_entitled"] == false,
		"below 10000 not entitled resolve")
	check(Owner.resolve_at_stress(
		["profession"], 10000, 0, 0)
		["shown"] == "distress",
		"at 10000 distress shown")
	check(Owner.resolve_at_stress(
		["profession"], 10031, 0, 0)
		["distress_entitled"] == true,
		"above 10000 entitled resolve")
	# Pinned genuine ch=25 colour: sampler cell
	# fg 4 bg 0 bold true, displayed slot 12/0.
	check(Owner.DISTRESS_FG == 4
		and Owner.DISTRESS_BG == 0
		and Owner.DISTRESS_BOLD == true
		and Owner.DISTRESS_DISPLAY_FG == 12
		and Owner.DISTRESS_DISPLAY_BG == 0,
		"pinned ch25 fg4 bg0 bold display 12/0")
	check(dc["fg"] == 4 and dc["bg"] == 0
		and dc["bold"] == true
		and dc["display_fg"] == 12
		and dc["display_bg"] == 0,
		"distress claimant colour row")
	# Live wiring: CreatureTable decision at the
	# 5 pinned stress values, both flash phases
	# through TerminalGrid resolution. Miner
	# identity glyph 1 fg 7 bg 0.
	for stress in [286, 9999, 10000, 10031, 11936]:
		var c := {"species": "dwarf",
			"profession": "Miner", "stress": stress}
		var vis: Dictionary = \
			CreatureTable.resolve_creature_visual(c)
		check(vis["glyph"] == 1 and vis["fg"] == 7
			and vis["bg"] == 0,
			"live identity stress " + str(stress))
		var grid = TerminalGrid.new()
		grid.size = Vector2(
			80 * TerminalGrid.BASE_CELL_W,
			25 * TerminalGrid.BASE_CELL_H)
		grid._rebuild_grid_size()
		grid.set_flashing_cell(12, 12, vis["glyph"],
			vis["fg"], vis["bg"], vis["flash_mode"],
			vis["alt_glyph"], vis["alt_fg"],
			vis["alt_bg"])
		grid.set_flash_phase(false)
		grid.set_distress_phase(false)
		var ph0: Dictionary = grid.get_resolved_cell(12, 12)
		grid.set_flash_phase(true)
		grid.set_distress_phase(true)
		var ph1: Dictionary = grid.get_resolved_cell(12, 12)
		check(ph0["glyph"] == 1 and ph0["fg"] == 7
			and ph0["bg"] == 0,
			"live phase0 identity " + str(stress))
		if stress < 10000:
			check(vis["flash_mode"]
				== TerminalGrid.FLASH_NONE
				and vis["alt_glyph"] == 1,
				"live below 10000 no distress "
				+ str(stress))
			check(ph1["glyph"] == 1
				and ph1["fg"] == 7,
				"live phase1 below " + str(stress))
		else:
			check(vis["flash_mode"]
				== TerminalGrid.FLASH_DISTRESS
				and vis["alt_glyph"] == 25
				and vis["alt_fg"] == 12
				and vis["alt_bg"] == 0,
				"live at/above distress "
				+ str(stress))
			check(ph1["glyph"] == 25
				and ph1["fg"] == 12
				and ph1["bg"] == 0,
				"live phase1 ch25 12/0 "
				+ str(stress))
	# No stress key: default 0, never distress.
	var vis_none: Dictionary = \
		CreatureTable.resolve_creature_visual(
			{"species": "dwarf", "profession": "Miner"})
	check(vis_none["flash_mode"]
		== TerminalGrid.FLASH_NONE
		and vis_none["alt_glyph"] == 1,
		"live no stress key no distress")
	# Precedence, explicit interim order:
	# on_fire, berserk, distress, legendary,
	# notable, undead. All at stress 11936.
	var base := {"species": "dwarf",
		"profession": "Miner", "stress": 11936}
	var v_fire: Dictionary = CreatureTable\
		.resolve_creature_visual(base.merged(
			{"on_fire": true, "berserk": true,
				"legendary": true}, true))
	check(v_fire["flash_mode"]
		== TerminalGrid.FLASH_FIRE_DISTRESS
		and v_fire["fg"] == 12
		and v_fire["bg"] == 0
		and v_fire["alt_glyph"] == 25
		and v_fire["alt_fg"] == 12
		and v_fire["alt_bg"] == 0,
		"precedence on_fire distress outer legendary suppressed")
	var v_ber: Dictionary = CreatureTable\
		.resolve_creature_visual(base.merged(
			{"berserk": true, "legendary": true}, true))
	check(v_ber["alt_glyph"] == CP437.G_AT
		and v_ber["alt_fg"] == 12,
		"precedence berserk over distress")
	var v_dis: Dictionary = CreatureTable\
		.resolve_creature_visual(base.merged(
			{"legendary": true, "notable": true,
				"undead": true}, true))
	check(v_dis["alt_glyph"] == 25
		and v_dis["alt_fg"] == 12
		and v_dis["alt_bg"] == 0
		and v_dis["flash_mode"]
			== TerminalGrid.FLASH_LEGENDARY_DISTRESS
		and v_dis["fg"] == 7 and v_dis["bg"] == 0,
		"precedence distress over legendary notable undead")
	var calm := {"species": "dwarf",
		"profession": "Miner", "stress": 286}
	var v_leg: Dictionary = CreatureTable\
		.resolve_creature_visual(calm.merged(
			{"legendary": true, "notable": true,
				"undead": true}, true))
	check(v_leg["flash_mode"]
		== TerminalGrid.FLASH_LEGENDARY
		and v_leg["alt_glyph"] == 1
		and v_leg["fg"] == 7 and v_leg["bg"] == 0
		and v_leg["alt_fg"] == 15
		and v_leg["alt_bg"] == 0,
		"precedence legendary when calm")
	var v_not: Dictionary = CreatureTable\
		.resolve_creature_visual(calm.merged(
			{"notable": true, "undead": true}, true))
	check(v_not["flash_mode"]
		== TerminalGrid.FLASH_COLOR
		and v_not["alt_glyph"] == 1,
		"precedence notable over undead calm")
	var v_und: Dictionary = CreatureTable\
		.resolve_creature_visual(calm.merged(
			{"undead": true}, true))
	check(v_und["flash_mode"]
		== TerminalGrid.FLASH_COLOR
		and v_und["alt_glyph"] == 1,
		"precedence undead last calm")
	# Flash duty cycle (VERIFY-35.17): measured
	# genuine stressed 20000 succession identity
	# 40 ticks then distress 20, cycle 60, 14
	# clean cycles; combined outer 40/20 with
	# legendary phase inside; held 10000 ch25
	# 299 of 2001, 19 runs, 10 exact-20 runs,
	# adjacencies 4 and 6. Implemented in
	# graphical ticks; phase origin and exact
	# graphical-frame to game-tick mapping at
	# every speed stay PARTIAL. Other overlays
	# keep global 50/50 and are not distress mode.
	check(Owner.DISTRESS_IDENTITY_TICKS == 40
		and Owner.DISTRESS_TICKS == 20
		and Owner.DISTRESS_CYCLE_TICKS == 60,
		"duty constants 40/20/60")
	var md: Dictionary = Owner.MEASURED_DUTY
	check(int(md["clean_cycles"]) == 14
		and int(md["combined_clean_cycles_total"]) == 15
		and int(md["held_ch25"]) == 299
		and int(md["held_total"]) == 2001
		and int(md["held_runs"]) == 19
		and int(md["held_exact_20_runs"]) == 10
		and int(md["held_adj_1_to_25"]) == 4
		and int(md["held_adj_25_to_1"]) == 6,
		"measured duty evidence rows")
	check(not Owner.distress_phase_at(0)
		and not Owner.distress_phase_at(39)
		and Owner.distress_phase_at(40)
		and Owner.distress_phase_at(59)
		and not Owner.distress_phase_at(60)
		and not Owner.distress_phase_at(99)
		and Owner.distress_phase_at(100)
		and Owner.distress_phase_at(119)
		and not Owner.distress_phase_at(120),
		"duty boundaries 0/39/40/59/60/99/100/119/120")
	var id_count := 0
	var dis_count := 0
	var runs: Array = []
	var adj_1_25 := 0
	var adj_25_1 := 0
	var prev_g := -1
	var run_len := 0
	for t in range(180):
		var g: int = Owner.distress_glyph_at(11936, t)
		if g == 1:
			id_count += 1
		else:
			dis_count += 1
		if g == prev_g:
			run_len += 1
		else:
			if prev_g != -1:
				runs.append(run_len)
				if prev_g == 1:
					adj_1_25 += 1
				else:
					adj_25_1 += 1
			prev_g = g
			run_len = 1
	runs.append(run_len)
	check(id_count == 120 and dis_count == 60,
		"duty counts 180 ticks 120/60")
	check(runs == [40, 20, 40, 20, 40, 20],
		"duty runs 40/20 recurring " + str(runs))
	check(adj_1_25 == 3 and adj_25_1 == 2,
		"duty adjacencies clean 3/2 in 180")
	for stress in [286, 9999]:
		var below_ok := true
		for t in range(180):
			if Owner.distress_glyph_at(stress, t) != 1:
				below_ok = false
		check(below_ok,
			"duty below threshold never distress "
			+ str(stress))
	for stress in [10000, 10031, 11936]:
		var c25 := 0
		for t in range(60):
			if Owner.distress_glyph_at(stress, t) == 25:
				c25 += 1
		check(c25 == 20,
			"duty at/above 20 of 60 stress "
			+ str(stress))
	# Grid level: global phase alone never shows
	# distress, distress phase alone does, and a
	# FLASH_BOTH berserk-style cell follows only
	# the global phase (divergence at tick 60:
	# global true, distress false).
	var dvis: Dictionary = CreatureTable\
		.resolve_creature_visual(base)
	var dgrid = TerminalGrid.new()
	dgrid.size = Vector2(
		80 * TerminalGrid.BASE_CELL_W,
		25 * TerminalGrid.BASE_CELL_H)
	dgrid._rebuild_grid_size()
	dgrid.set_flashing_cell(12, 12, dvis["glyph"],
		dvis["fg"], dvis["bg"], dvis["flash_mode"],
		dvis["alt_glyph"], dvis["alt_fg"],
		dvis["alt_bg"])
	dgrid.set_flashing_cell(13, 12, 1, 7, 0,
		TerminalGrid.FLASH_BOTH, CP437.G_AT, 12, 0)
	dgrid.set_flash_phase(true)
	dgrid.set_distress_phase(false)
	check(dgrid.get_resolved_cell(12, 12)["glyph"] == 1
		and dgrid.get_resolved_cell(13, 12)["glyph"]
		== CP437.G_AT,
		"global phase only: identity plus berserk alt")
	dgrid.set_flash_phase(false)
	dgrid.set_distress_phase(true)
	check(dgrid.get_resolved_cell(12, 12)["glyph"] == 25
		and dgrid.get_resolved_cell(12, 12)["fg"] == 12
		and dgrid.get_resolved_cell(13, 12)["glyph"] == 1,
		"distress phase only: ch25, berserk identity")
	check((v_fire["flash_mode"]
			& TerminalGrid.FLASH_FIRE_BIT) != 0
		and (v_fire["flash_mode"]
			& TerminalGrid.FLASH_DISTRESS_BIT) != 0
		and (v_fire["flash_mode"]
			& TerminalGrid.FLASH_LEGENDARY_BIT) == 0
		and v_ber["flash_mode"] != TerminalGrid.FLASH_DISTRESS
		and v_leg["flash_mode"] != TerminalGrid.FLASH_DISTRESS,
		"fire distress bits, berserk legendary not distress duty")
	# Legendary phase inside distress identity
	# (VERIFY-35.17): genuine legendary alone
	# ch=1 1937 of 2002, ch=25 0, foreground 7
	# background 0 bold false 66 to 70 ticks then
	# bold true 32 to 34, cycle about 100;
	# combined outer 40/20, 14 clean moving and
	# 15 total cycles, identity slices in order
	# 20 white plus 20 grey, 26 grey plus 14
	# white, 40 grey, 6 grey plus 34 white, 40
	# grey, recurring about 300 ticks. Model 66
	# grey / 34 white offset white ticks 86 to
	# 119 reproduces all 5 slices exactly.
	# Absolute origin and frame mapping PARTIAL.
	check(Owner.LEGENDARY_GREY_TICKS == 66
		and Owner.LEGENDARY_WHITE_TICKS == 34
		and Owner.LEGENDARY_CYCLE_TICKS == 100
		and Owner.LEGENDARY_FG == 7
		and Owner.LEGENDARY_BG == 0
		and Owner.LEGENDARY_GREY_DISPLAY_FG == 7
		and Owner.LEGENDARY_WHITE_DISPLAY_FG == 15,
		"legendary constants 66/34/100 slots 7/15")
	var ml: Dictionary = Owner.MEASURED_LEGENDARY
	check(int(ml["alone_ch1"]) == 1937
		and int(ml["alone_total"]) == 2002
		and int(ml["alone_ch25"]) == 0
		and int(ml["grey_min"]) == 66
		and int(ml["grey_max"]) == 70
		and int(ml["white_min"]) == 32
		and int(ml["white_max"]) == 34
		and int(ml["combined_moving_bold_false"]) == 709
		and int(ml["combined_moving_bold_true"]) == 363
		and int(ml["combined_ch25"]) == 574,
		"measured legendary evidence rows")
	check(Owner.legendary_phase_at(0)
		and Owner.legendary_phase_at(19)
		and not Owner.legendary_phase_at(20)
		and not Owner.legendary_phase_at(85)
		and Owner.legendary_phase_at(86)
		and Owner.legendary_phase_at(99)
		and Owner.legendary_phase_at(100)
		and Owner.legendary_phase_at(119)
		and not Owner.legendary_phase_at(120),
		"legendary boundaries 0/19/20/85/86/119/120")
	for stress in [286, 9999]:
		var grey := 0
		var white := 0
		var ch25 := 0
		for t in range(100):
			var cell: Array = Owner.legendary_cell_at(stress, t)
			if cell[0] == 25:
				ch25 += 1
			elif cell[1] == 15:
				white += 1
			elif cell[1] == 7:
				grey += 1
		check(grey == 66 and white == 34 and ch25 == 0,
			"legendary alone 66/34 no ch25 stress "
			+ str(stress))
	for stress in [10000, 10031, 11936]:
		var grey2 := 0
		var white2 := 0
		var ch25b := 0
		for t in range(300):
			var cell2: Array = Owner.legendary_cell_at(stress, t)
			if cell2[0] == 25 and cell2[1] == 12:
				ch25b += 1
			elif cell2[0] == 1 and cell2[1] == 15:
				white2 += 1
			elif cell2[0] == 1 and cell2[1] == 7:
				grey2 += 1
		check(ch25b == 100 and grey2 == 132
			and white2 == 68,
			"combined 300 ticks ch25 100 grey 132 white 68 stress "
			+ str(stress))
	var slices: Array = []
	for block in range(5):
		var sg := 0
		var sw := 0
		for t in range(block * 60, block * 60 + 40):
			var cell3: Array = Owner.legendary_cell_at(11936, t)
			if cell3[1] == 15:
				sw += 1
			elif cell3[1] == 7:
				sg += 1
		slices.append([sg, sw])
	check(slices == ml["combined_slice_grey_white"],
		"combined identity slices exact " + str(slices))
	check(Owner.legendary_cell_at(11936, 0) == [1, 15, 0]
		and Owner.legendary_cell_at(11936, 20) == [1, 7, 0]
		and Owner.legendary_cell_at(11936, 40) == [25, 12, 0]
		and Owner.legendary_cell_at(11936, 60) == [1, 7, 0]
		and Owner.legendary_cell_at(11936, 86) == [1, 15, 0]
		and Owner.legendary_cell_at(11936, 120) == [1, 7, 0]
		and Owner.legendary_cell_at(11936, 180) == [1, 7, 0]
		and Owner.legendary_cell_at(11936, 186) == [1, 15, 0]
		and Owner.legendary_cell_at(11936, 240) == [1, 7, 0]
		and Owner.legendary_cell_at(11936, 280) == [25, 12, 0],
		"combined slice positions and colours")
	# Grid level combined cycle: global phase held
	# true throughout proves neither distress nor
	# legendary follows the global 50/50 phase.
	var farmer_leg := {"species": "dwarf",
		"profession": "Farmer", "stress": 11936,
		"legendary": true}
	var fvis: Dictionary = CreatureTable\
		.resolve_creature_visual(farmer_leg)
	check(fvis["fg"] == 7 and fvis["bg"] == 0
		and fvis["flash_mode"]
			== TerminalGrid.FLASH_LEGENDARY_DISTRESS,
		"legendary farmer identity grey not profession")
	var lgrid = TerminalGrid.new()
	lgrid.size = Vector2(
		80 * TerminalGrid.BASE_CELL_W,
		25 * TerminalGrid.BASE_CELL_H)
	lgrid._rebuild_grid_size()
	lgrid.set_flashing_cell(12, 12, fvis["glyph"],
		fvis["fg"], fvis["bg"], fvis["flash_mode"],
		fvis["alt_glyph"], fvis["alt_fg"],
		fvis["alt_bg"])
	var g_grey := 0
	var g_white := 0
	var g_ch25 := 0
	for t in range(300):
		lgrid.set_flash_phase(true)
		lgrid.set_distress_phase(Owner.distress_phase_at(t))
		lgrid.set_legendary_phase(Owner.legendary_phase_at(t))
		var rc: Dictionary = lgrid.get_resolved_cell(12, 12)
		if rc["glyph"] == 25 and rc["fg"] == 12:
			g_ch25 += 1
		elif rc["glyph"] == 1 and rc["fg"] == 15:
			g_white += 1
		elif rc["glyph"] == 1 and rc["fg"] == 7:
			g_grey += 1
	check(g_ch25 == 100 and g_grey == 132
		and g_white == 68,
		"grid combined 300 ticks 100/132/68 global ignored")
	# Legendary alone on grid: distress phase and
	# global phase never change grey/white.
	var avis: Dictionary = CreatureTable\
		.resolve_creature_visual(
			{"species": "dwarf", "profession": "Farmer",
			"stress": 286, "legendary": true})
	check(avis["fg"] == 7
		and avis["flash_mode"]
			== TerminalGrid.FLASH_LEGENDARY
		and avis["alt_fg"] == 15,
		"legendary alone farmer grey/white mode")
	lgrid.set_flashing_cell(12, 12, avis["glyph"],
		avis["fg"], avis["bg"], avis["flash_mode"],
		avis["alt_glyph"], avis["alt_fg"],
		avis["alt_bg"])
	lgrid.set_flash_phase(true)
	lgrid.set_distress_phase(true)
	lgrid.set_legendary_phase(false)
	check(lgrid.get_resolved_cell(12, 12)["fg"] == 7,
		"legendary alone grey ignores global distress")
	lgrid.set_legendary_phase(true)
	check(lgrid.get_resolved_cell(12, 12)["fg"] == 15
		and lgrid.get_resolved_cell(12, 12)["glyph"] == 1,
		"legendary alone white slot 15")
	# Non-legendary distress unchanged: profession
	# identity colour and FLASH_DISTRESS mode.
	var nvis: Dictionary = CreatureTable\
		.resolve_creature_visual(
			{"species": "dwarf", "profession": "Farmer",
			"stress": 11936})
	check(nvis["flash_mode"] == TerminalGrid.FLASH_DISTRESS
		and nvis["fg"] == CP437.BROWN,
		"non-legendary distress unchanged profession")
	check((v_ber["flash_mode"] & 28) == 0
		and (v_not["flash_mode"] & 28) == 0
		and (v_und["flash_mode"] & 28) == 0,
		"berserk notable undead no fire legendary distress bits")
	# On-fire succession (VERIFY-35.17): direct
	# on_fire writes cleared (identity fg7 in
	# 1865, verify count 0); re-applied every
	# frame, identity ch=1 fg4 bg0 bold true
	# slot 12 and fg6 bg0 bold true slot 14,
	# rapid irregular runs mean 3.5 to 4.2,
	# roughly half each. Alone moving yellow
	# 894 red 738 adjacencies 211/209; fire
	# plus legendary red 876 yellow 778 grey/
	# white 0; fire plus stressed ch25 530 red
	# 561 yellow 546, ch25 exact-20 runs 23,
	# identity exact-40 blocks 22; all 3 ch25
	# 505 yellow 585 red 513, exact-20 runs 17,
	# exact-40 blocks 19, grey/white 0. Exact
	# flicker sequence and frame mapping PARTIAL;
	# pattern reproduces colours, proportion and
	# run scale: 64 yellow / 64 red per 128.
	check(Owner.FIRE_RED_FG == 4
		and Owner.FIRE_YELLOW_FG == 6
		and Owner.FIRE_BG == 0
		and Owner.FIRE_BOLD
		and Owner.FIRE_RED_DISPLAY_FG == 12
		and Owner.FIRE_YELLOW_DISPLAY_FG == 14
		and Owner.FIRE_BLOCK_TICKS == 2
		and Owner.FIRE_CYCLE_TICKS == 128
		and Owner.FIRE_PATTERN.length() == 64,
		"fire constants slots 12/14 cycle 128")
	var mf: Dictionary = Owner.MEASURED_FIRE
	check(int(mf["alone_yellow"]) == 894
		and int(mf["alone_red"]) == 738
		and int(mf["legendary_red"]) == 876
		and int(mf["legendary_yellow"]) == 778
		and int(mf["legendary_grey_white"]) == 0
		and int(mf["stressed_ch25"]) == 530
		and int(mf["stressed_ch25_exact_20_runs"]) == 23
		and int(mf["stressed_identity_exact_40_blocks"]) == 22
		and int(mf["all3_ch25"]) == 505
		and int(mf["all3_grey_white"]) == 0
		and int(mf["direct_write_identity_fg7"]) == 1865
		and int(mf["on_fire_count_staged"]) == 89
		and int(mf["on_fire_count_verify"]) == 0,
		"measured fire evidence rows")
	check(not Owner.fire_phase_at(0)
		and not Owner.fire_phase_at(5)
		and Owner.fire_phase_at(6)
		and Owner.fire_phase_at(11)
		and not Owner.fire_phase_at(12)
		and Owner.fire_phase_at(14)
		and not Owner.fire_phase_at(16)
		and Owner.fire_phase_at(128 + 6),
		"fire phase positions 0/5/6/11/12/14/16")
	for stress in [286, 9999]:
		var fy := 0
		var fr := 0
		var f25 := 0
		var fother := 0
		for t in range(128):
			var fcell: Array = Owner.fire_cell_at(stress, t)
			if fcell[0] == 25:
				f25 += 1
			elif fcell[0] == 1 and fcell[1] == 14:
				fy += 1
			elif fcell[0] == 1 and fcell[1] == 12:
				fr += 1
			else:
				fother += 1
		check(fy == 64 and fr == 64 and f25 == 0
			and fother == 0,
			"fire alone 64/64 no ch25 stress "
			+ str(stress))
	for stress in [10000, 10031, 11936]:
		var cy := 0
		var cr := 0
		var c25f := 0
		var cother := 0
		for t in range(1920):
			var ccell: Array = Owner.fire_cell_at(stress, t)
			if ccell[0] == 25 and ccell[1] == 12:
				c25f += 1
			elif ccell[0] == 1 and ccell[1] == 14:
				cy += 1
			elif ccell[0] == 1 and ccell[1] == 12:
				cr += 1
			else:
				cother += 1
		check(c25f == 640 and cy == 640 and cr == 640
			and cother == 0,
			"fire distress 1920 ch25/yellow/red 640 each stress "
			+ str(stress))
	check(Owner.fire_cell_at(11936, 0) == [1, 12, 0]
		and Owner.fire_cell_at(11936, 6) == [1, 14, 0]
		and Owner.fire_cell_at(11936, 40) == [25, 12, 0]
		and Owner.fire_cell_at(11936, 59) == [25, 12, 0]
		and Owner.fire_cell_at(9999, 40) == [1, 12, 0]
		and Owner.fire_cell_at(286, 6) == [1, 14, 0],
		"fire slice positions and colours")
	# Creature-level composition: fire alone and
	# fire plus legendary calm are FLASH_FIRE
	# with no legendary bit; fire plus distress
	# with or without legendary is
	# FLASH_FIRE_DISTRESS; below 10000 no ch25.
	var fire_calm: Dictionary = CreatureTable\
		.resolve_creature_visual(calm.merged(
			{"on_fire": true}, true))
	var fire_leg: Dictionary = CreatureTable\
		.resolve_creature_visual(calm.merged(
			{"on_fire": true, "legendary": true}, true))
	var fire_dis: Dictionary = CreatureTable\
		.resolve_creature_visual(base.merged(
			{"on_fire": true}, true))
	check(fire_calm["flash_mode"]
			== TerminalGrid.FLASH_FIRE
		and fire_calm["fg"] == 12
		and fire_calm["alt_glyph"] == 1
		and fire_calm["alt_fg"] == 14
		and fire_leg["flash_mode"]
			== TerminalGrid.FLASH_FIRE
		and (fire_leg["flash_mode"]
			& TerminalGrid.FLASH_LEGENDARY_BIT) == 0
		and fire_dis["flash_mode"]
			== TerminalGrid.FLASH_FIRE_DISTRESS
		and fire_dis["alt_glyph"] == 25,
		"fire composition modes legendary suppressed")
	# Grid level combined cycle: global and
	# legendary phases held true throughout prove
	# fire/distress follow only their own phases
	# and legendary grey/white never shows.
	var fgrid = TerminalGrid.new()
	fgrid.size = Vector2(
		80 * TerminalGrid.BASE_CELL_W,
		25 * TerminalGrid.BASE_CELL_H)
	fgrid._rebuild_grid_size()
	fgrid.set_flashing_cell(12, 12, v_fire["glyph"],
		v_fire["fg"], v_fire["bg"], v_fire["flash_mode"],
		v_fire["alt_glyph"], v_fire["alt_fg"],
		v_fire["alt_bg"])
	var fg_yellow := 0
	var fg_red := 0
	var fg_ch25 := 0
	var fg_other := 0
	for t in range(1920):
		fgrid.set_flash_phase(true)
		fgrid.set_legendary_phase(true)
		fgrid.set_distress_phase(Owner.distress_phase_at(t))
		fgrid.set_fire_phase(Owner.fire_phase_at(t))
		var frc: Dictionary = fgrid.get_resolved_cell(12, 12)
		if frc["glyph"] == 25 and frc["fg"] == 12:
			fg_ch25 += 1
		elif frc["glyph"] == 1 and frc["fg"] == 14:
			fg_yellow += 1
		elif frc["glyph"] == 1 and frc["fg"] == 12:
			fg_red += 1
		else:
			fg_other += 1
	check(fg_ch25 == 640 and fg_yellow == 640
		and fg_red == 640 and fg_other == 0,
		"grid fire distress 1920 counts global legendary ignored")
	fgrid.set_flashing_cell(12, 12, fire_leg["glyph"],
		fire_leg["fg"], fire_leg["bg"],
		fire_leg["flash_mode"], fire_leg["alt_glyph"],
		fire_leg["alt_fg"], fire_leg["alt_bg"])
	fgrid.set_flash_phase(true)
	fgrid.set_distress_phase(true)
	fgrid.set_legendary_phase(true)
	fgrid.set_fire_phase(false)
	check(fgrid.get_resolved_cell(12, 12)["fg"] == 12
		and fgrid.get_resolved_cell(12, 12)["glyph"] == 1,
		"fire legendary calm red ignores global distress legendary")
	fgrid.set_fire_phase(true)
	check(fgrid.get_resolved_cell(12, 12)["fg"] == 14,
		"fire legendary calm yellow slot 14")
	# Stress accumulation live path (VERIFY-35.17):
	# measured founder jump means 588.2 to 602.5,
	# window means 594.5 to 617.3; supplied jump
	# means 139.8 to 156.9, window means 158.4 to
	# 206.2; crossing death 37 to 44 spacing 3000;
	# uninduced 286 max 302 final 167 over 20000.
	check(Simulation.STRESS_KNOWN_JUMP >= 588
		and Simulation.STRESS_KNOWN_JUMP <= 603,
		"known jump in founder jump mean range")
	check(Simulation.STRESS_KNOWN_JUMP
		+ Simulation.STRESS_KNOWN_ACCRUAL >= 595
		and Simulation.STRESS_KNOWN_JUMP
		+ Simulation.STRESS_KNOWN_ACCRUAL <= 617,
		"known window in founder window mean range")
	check(Simulation.STRESS_STRANGER_JUMP >= 140
		and Simulation.STRESS_STRANGER_JUMP <= 157,
		"stranger jump in supplied jump mean range")
	check(Simulation.STRESS_STRANGER_JUMP
		+ Simulation.STRESS_STRANGER_ACCRUAL >= 159
		and Simulation.STRESS_STRANGER_JUMP
		+ Simulation.STRESS_STRANGER_ACCRUAL <= 206,
		"stranger window in supplied window range")
	check(Simulation.clamp_stress(-50) == 0
		and Simulation.clamp_stress(286) == 286
		and Simulation.clamp_stress(999999)
		== Simulation.STRESS_MAX, "stress clamp")
	# Live-path simulation: witness founder at the
	# measured baseline 286 (staging setup only, no
	# direct stress write after this), 6 fellow
	# founders then supplied strangers, spacing
	# 3000, deaths through kill_creature, accrual
	# and decay through _step_stress_tick.
	var sim := Simulation.new(1337)
	var witness: Dictionary = {}
	var founders: Array = []
	for c in sim.creatures:
		if sim.is_citizen_hint(c):
			if witness.is_empty():
				witness = c
			else:
				founders.append(c)
	check(founders.size() == 6, "6 fellow founders")
	check(bool(witness.get("founder", false)),
		"witness founder flag live")
	witness["stress"] = 286
	var deaths := 0
	var crossing_death := 0
	var pre_crossing_stress := 0
	var first_jump := 0
	var first_window := 0
	var supplied_jump := 0
	var queue: Array = founders.duplicate()
	while crossing_death == 0 and deaths < 60:
		var victim: Dictionary
		if not queue.is_empty():
			victim = queue.pop_front()
		else:
			victim = sim.spawn_creature("dwarf",
				"Supplied Stranger", "Peasant",
				"fortress", "worker",
				Vector3i(int(witness["x"]) + 1,
					int(witness["y"]),
					int(witness["z"])))
		var before: int = int(witness["stress"])
		sim.kill_creature(int(victim["id"]),
			"witnessed death probe", true)
		deaths += 1
		var jumped: int = int(witness["stress"]) - before
		if deaths == 1:
			first_jump = jumped
		if deaths == 7:
			supplied_jump = jumped
		var peak: int = int(witness["stress"])
		for t in 3000:
			sim.tick += 1
			sim._step_stress_tick()
			peak = maxi(peak, int(witness["stress"]))
		if deaths == 1:
			first_window = peak - before
		if peak >= 10000 and crossing_death == 0:
			crossing_death = deaths
			pre_crossing_stress = before
	check(first_jump >= 588 and first_jump <= 603,
		"live founder jump " + str(first_jump))
	check(first_window >= 595 and first_window <= 617,
		"live founder window " + str(first_window))
	check(supplied_jump >= 140 and supplied_jump <= 157,
		"live supplied jump " + str(supplied_jump))
	check(crossing_death >= 37 and crossing_death <= 44,
		"live crossing death " + str(crossing_death)
		+ " in measured 37 to 44")
	check(pre_crossing_stress < 10000,
		"below threshold before crossing death")
	check(int(witness["stress"]) >= 10000,
		"accumulated stress at/above 10000")
	# Distress renders from accumulated stress alone.
	var wvis: Dictionary = CreatureTable\
		.resolve_creature_visual(witness)
	check(wvis["alt_glyph"] == 25
		and wvis["alt_fg"] == 12
		and wvis["flash_mode"] == TerminalGrid.FLASH_DISTRESS,
		"accumulated stress renders ch25")
	# Uninduced drift: baseline 286, 20000 ticks,
	# no deaths; final inside measured bounds
	# (genuine max 302, final 167, ch25 0).
	var calm_sim := Simulation.new(1337)
	var calm_w: Dictionary = {}
	for c in calm_sim.creatures:
		if calm_sim.is_citizen_hint(c):
			calm_w = c
			break
	calm_w["stress"] = 286
	var calm_max := 286
	for t in 20000:
		calm_sim.tick += 1
		calm_sim._step_stress_tick()
		calm_max = maxi(calm_max, int(calm_w["stress"]))
	check(calm_max <= 302, "uninduced max bound")
	check(int(calm_w["stress"]) >= 167
		and int(calm_w["stress"]) <= 286,
		"uninduced final " + str(calm_w["stress"]))
	check(not Owner.distress_entitled(
		int(calm_w["stress"])),
		"uninduced never distress entitled")
	# Persistence: accumulated stress, pending and
	# founder survive serialize/deserialize; legacy
	# records missing the keys default 0/0/false.
	var saved: Dictionary = sim.serialize()
	var loaded := Simulation.deserialize(saved)
	var lw: Dictionary = loaded.get_creature_by_id(
		int(witness["id"]))
	check(int(lw.get("stress", -1))
		== int(witness["stress"])
		and bool(lw.get("founder", false)),
		"stress and founder persist save/load")
	var legacy: Dictionary = saved.duplicate(true)
	for c in legacy["creatures"]:
		c.erase("stress")
		c.erase("stress_pending")
		c.erase("founder")
	var legacy_sim := Simulation.deserialize(legacy)
	var leg: Dictionary = legacy_sim.get_creature_by_id(
		int(witness["id"]))
	check(int(leg.get("stress", -1)) == 0
		and int(leg.get("stress_pending", -1)) == 0
		and bool(leg.get("founder", true)) == false,
		"legacy load defaults stress 0")
	if fails == 0:
		print("verify_prompt_5_8_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " pairs=", rows.size(),
			" held=2 threshold=10000 checks=", checks)
	else:
		print("verify_prompt_5_8_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
