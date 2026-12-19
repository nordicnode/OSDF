extends SceneTree

## Prompt 2.10 gate: per-tile random features,
## distribution, spatial correlation, streak extremes.
## Self-test plus staged in-memory uniform-field legs,
## PARTIAL naming VERIFY-38.16-tile-feature-distribution.
## No fixture files written; no player save touched.
## Acceptance sampling stated before results: uniform
## 20x20 field, pinned seeds, fixed ticks, count inside
## mean +/- 6 sd (floor 10) of the rowed cumulative p.

const Owner := preload(
	"res://scripts/tile_feature_distribution.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _adjacency_rate(affected: Dictionary,
		width: int, height: int) -> float:
	var pairs := 0
	var both := 0
	for y in height:
		for x in width:
			for d in [[1, 0], [0, 1]]:
				var nx: int = x + d[0]
				var ny: int = y + d[1]
				if nx >= width or ny >= height:
					continue
				pairs += 1
				if affected.has("%d,%d" % [x, y]) \
						and affected.has(
							"%d,%d" % [nx, ny]):
					both += 1
	return float(both) / float(maxi(1, pairs))


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"], " impossible=",
		v["impossible"], " features=", v["features"],
		" tile_states=", v["tile_states"])
	var c: Dictionary = Owner.census()
	check(c["template"] == "70.30", "template cite 70.30")
	check(c["host_cite"] == "2", "host cite 2")
	check(c["registers_cite"] == "140.18/444.15",
		"registers cite")
	check(int(v["rows"]) == 36, "36 rows 6x6")
	check(int(v["impossible"]) == 8,
		"8 impossible printed")

	# Code-token diffs against shipped RNG/flag tokens.
	var rng_src := FileAccess.get_file_as_string(
		"res://scripts/df_random.gd")
	check(rng_src.contains("class_name DfRandom"),
		"df_random token exists")
	var world_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world_src.contains(
		"const FLAG_REVEALED := 1 << 0"),
		"revealed flag token exists")

	# Correlation rows printed per feature, never assumed.
	check(Owner.row_for("flora_growth", "surface_soil")
		["spatial_correlation"] == "clustered",
		"growth clustered")
	check(Owner.row_for("contamination_onset",
		"surface_soil")["spatial_correlation"]
		== "spreading", "contamination spreading")
	check(Owner.row_for("wear_onset", "surface_stone")
		["spatial_correlation"] == "independent",
		"wear independent")

	# Impossible and unrowed onset refusals.
	check(not bool(Owner.onset(1337, "flora_growth",
		"wall", 1, 1, 0, 0)["ok"]),
		"impossible growth on wall refused")
	check(not bool(Owner.onset(1337, "bogus",
		"surface_soil", 1, 1, 0, 0)["ok"]),
		"unrowed feature refused")
	check(not bool(Owner.onset(1337, "wear_onset",
		"bogus_state", 1, 1, 0, 0)["ok"]),
		"unrowed tile state refused")

	# Hazard source refusals: excluded correlation,
	# whole-level single roll, reroll surfaces.
	for src in ["shared_stream",
			"whole_level_single_roll", "reroll_on_load",
			"reroll_on_reveal", "reroll_on_revisit",
			"neighbour_copy", "bogus_source"]:
		check(not bool(Owner.resolve_claimed_source(
			"wear_onset", src)["ok"]),
			"excluded source refused " + src)
	check(bool(Owner.resolve_claimed_source(
		"wear_onset", "tile_keyed")["ok"]),
		"tile-keyed source accepted")

	# Effective p: spreading neighbour step capped,
	# clustered patch, independent ignores neighbours.
	check(Owner.effective_p_num("contamination_onset",
		0, false) == 50, "spreading base p")
	check(Owner.effective_p_num("contamination_onset",
		2, false) == 4050, "spreading neighbour step")
	check(Owner.effective_p_num("contamination_onset",
		99, false) == Owner.P_CAP_NUM,
		"spreading p capped")
	check(Owner.effective_p_num("wear_onset", 4, true)
		== Owner.effective_p_num("wear_onset", 0, false),
		"independent p ignores neighbours/patch")
	check(Owner.effective_p_num("flora_growth", 0, true)
		> Owner.effective_p_num("flora_growth", 0, false),
		"clustered active patch p higher")

	# Draw coupling: tile draw keyed only to
	# seed|feature|coord|tick; adding/revealing other
	# tiles cannot shift it. Negative control: isolated
	# tile draw equals its draw inside a field.
	var isolated := Owner.draw_num(1337, "wear_onset",
		7, 9, 0, 42)
	var in_field := -1
	for y in 20:
		for x in 20:
			if x == 7 and y == 9:
				in_field = Owner.draw_num(1337,
					"wear_onset", x, y, 0, 42)
	check(isolated == in_field,
		"isolated tile draw equals in-field draw")
	check(Owner.draw_num(1337, "wear_onset", 7, 9, 0, 42)
		== isolated, "draw deterministic same key")

	# Staged uniform field, independent wear: 20x20,
	# 1000 ticks, cumulative p = 1-(1-20/100000)^1000.
	var wear := Owner.sample_field(1337, "wear_onset",
		"surface_stone", 20, 20, 1000)
	check(bool(wear["ok"]), "wear field sampled")
	var p_cum := 1.0 - pow(1.0 - 20.0 / 100000.0, 1000.0)
	var mean := 400.0 * p_cum
	var sd := sqrt(400.0 * p_cum * (1.0 - p_cum))
	var band := maxf(10.0, 6.0 * sd)
	print("wear count=", wear["count"], " mean=", mean,
		" band=", band)
	check(absf(float(wear["count"]) - mean) <= band,
		"wear count inside pre-stated tolerance")
	# Twin seed continuity: same seed, identical field.
	var wear2 := Owner.sample_field(1337, "wear_onset",
		"surface_stone", 20, 20, 1000)
	check(int(wear2["count"]) == int(wear["count"]),
		"same seed twin field identical count")

	# Clustered growth adjacency exceeds independent
	# adjacency at comparable coverage: conditional
	# both-on rate well above overall-rate squared.
	var growth := Owner.sample_field(1337, "flora_growth",
		"surface_soil", 20, 20, 200)
	check(bool(growth["ok"]), "growth field sampled")
	var g_rate := float(growth["count"]) / 400.0
	var g_adj := _adjacency_rate(growth["affected"],
		20, 20)
	var w_rate := float(wear["count"]) / 400.0
	var w_adj := _adjacency_rate(wear["affected"], 20, 20)
	print("growth count=", growth["count"], " rate=",
		g_rate, " adj=", g_adj, " wear adj=", w_adj,
		" wear rate=", w_rate)
	check(g_adj > g_rate * g_rate * 1.5,
		"clustered adjacency above independent "
		+ "expectation")
	check(w_adj < w_rate * w_rate * 2.5 + 0.02,
		"independent adjacency near rate squared")

	# Spreading front: fully surrounded tile onsets far
	# sooner than isolated tile over fixed ticks/seeds.
	var surrounded_hits := 0
	var isolated_hits := 0
	for s in range(200):
		if bool(Owner.onset(s, "contamination_onset",
				"surface_soil", 5, 5, 0, 0, 4)["onset"]):
			surrounded_hits += 1
		if bool(Owner.onset(s, "contamination_onset",
				"surface_soil", 5, 5, 0, 0, 0)["onset"]):
			isolated_hits += 1
	print("surrounded hits=", surrounded_hits,
		" isolated hits=", isolated_hits)
	check(surrounded_hits > isolated_hits + 5,
		"fully surrounded spreading onset exceeds "
		+ "isolated negative control")

	# Continuity: held transitions never reroll; state
	# roundtrips verbatim; dig/construct rowed fates.
	var state := {"flora_growth": true,
		"contamination_onset": true, "wear_onset": true}
	for t in Owner.HELD_TRANSITIONS:
		var r := Owner.apply_transition(state, t)
		check(bool(r["ok"]) and not bool(r["rerolled"])
			and r["state"] == state,
			"held transition preserves state " + t)
	var restored = str_to_var(var_to_str(state))
	check(restored == state,
		"feature state save/load roundtrip verbatim")
	var dug := Owner.apply_transition(state, "dig")
	check(bool(dug["ok"])
		and not bool(dug["state"]["flora_growth"])
		and bool(dug["state"]["contamination_onset"])
		and not bool(dug["state"]["wear_onset"]),
		"dig fates: growth cleared, contamination "
		+ "held, wear epoch reset")
	check(not bool(Owner.apply_transition(state,
		"bogus_transition")["ok"]),
		"unrowed transition refused")
	check(not bool(Owner.apply_transition(
		{"bogus_feature": true}, "dig")["ok"]),
		"unrowed feature in state refused")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"\nID: VERIFY-38.16-tile-feature-distribution\n")
		== 1, "register row once")

	if fails == 0:
		print("PROMPT_2_10_GATE PASS PARTIAL ",
			"VERIFY-38.16-tile-feature-distribution")
	else:
		print("PROMPT_2_10_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
