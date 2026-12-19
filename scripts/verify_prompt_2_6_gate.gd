extends SceneTree

## Prompt 2.6 gate: revealed-flag writer precedence.
## Self-test plus staged in-memory competing-claimant
## legs in permuted orders, PARTIAL naming
## VERIFY-35.15-precedence. No fixture files are
## written and no player save, gamelog, legends or
## records are touched.

const Owner := preload(
	"res://scripts/revealed_flag_precedence.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census pair_rows=", v["pair_rows"],
		" fate_rows=", v["fate_rows"],
		" claimants=", v["claimants"])
	var census: Dictionary = Owner.census()
	check(census["template"] == "70.27", "template cite 70.27")
	for row in census["pair_rows"]:
		for field in ["claimant_classes", "rank_composition",
				"exemption_scope_duration", "stacking_ceiling",
				"tie_break", "loser_fate", "evaluation_order",
				"feedback", "winner", "provenance",
				"monotonic", "save_fate"]:
			check(row.has(field) and str(row[field]) != "",
				"tuple field " + field)
	# Code-token diffs against the shipped writers.
	var sim_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(sim_src.contains("can reveal, never un-reveal"),
		"monotonic setter token exists")
	var arena_src := FileAccess.get_file_as_string(
		"res://scripts/arena_layout.gd")
	check(arena_src.contains("SimWorld.FLAG_REVEALED"),
		"arena mode-local writer token exists")
	var census_src := FileAccess.get_file_as_string(
		"res://scripts/revealed_flag_census.gd")
	for wid in ["w-digging-adjacency", "w-creature-movement",
			"w-debug-edit-shape", "w-arena-layout",
			"w-collapse", "w-fixture-staging"]:
		check(census_src.contains(wid),
			"2.3 writer cite exists " + wid)

	# Hazards, as decisions.
	check(Owner.fortress_unreveal_refused(),
		"fortress un-reveal refused")
	check(Owner.arena_leak_refused(),
		"arena leak into fortress flag refused")
	check(Owner.provenance_order_independent(),
		"provenance order-independent")
	# Reveal beats conceal in both orders; conceal
	# alone never reveals and never un-reveals.
	for claims in [["mining", "conceal_unreveal"],
			["conceal_unreveal", "mining"],
			["collapse_exposure", "conceal_unreveal"],
			["conceal_unreveal", "scouting_knowledge"]]:
		var out: Dictionary = Owner.resolve(
			"fortress", false, claims)
		check(bool(out["revealed"])
			and bool(out["fortress_flag_written"]),
			"reveal beats conceal " + str(claims))
	check(not bool(Owner.resolve("fortress", false,
		["conceal_unreveal"])["revealed"]),
		"conceal alone reveals nothing")
	check(bool(Owner.resolve("fortress", true,
		["conceal_unreveal", "arena"])["revealed"]),
		"revealed base survives conceal and arena claims")
	# Arena exemption is mode-local; legends writes
	# nothing; unrowed claimant refused.
	var arena_out: Dictionary = Owner.resolve(
		"arena", false, ["arena", "conceal_unreveal"])
	check(bool(arena_out["revealed"])
		and not bool(arena_out["fortress_flag_written"])
		and String(arena_out["exemption_scope"]) \
			== "arena world only",
		"arena exemption mode-local")
	for token in ["mining", "scouting_knowledge", "debug",
			"arena", "collapse_exposure",
			"conceal_unreveal"]:
		var leg: Dictionary = Owner.resolve(
			"legends", false, [token])
		check(not bool(leg["revealed"])
			and leg["losers"].size() == 1,
			"legends claimant impossible " + token)
	check(not bool(Owner.resolve("fortress", false,
		["unrowed-claimant"])["revealed"]),
		"unrowed claimant refused")
	# Every loser has a printed fate; none vanishes.
	var all_claims := ["mining", "scouting_knowledge",
		"debug", "arena", "collapse_exposure",
		"conceal_unreveal"]
	var full: Dictionary = Owner.resolve(
		"fortress", false, all_claims)
	check(full["provenance"].size() == 4
		and full["losers"].size() == 2,
		"full claim set: 4 provenance, 2 loser fates")
	var reversed_claims := all_claims.duplicate()
	reversed_claims.reverse()
	var full_rev: Dictionary = Owner.resolve(
		"fortress", false, reversed_claims)
	check(full["winner"] == full_rev["winner"]
		and full["provenance"] == full_rev["provenance"]
		and str(full["losers"]) == str(full_rev["losers"]),
		"permuted full set resolves identically")

	# Staged legs on a live world tile: competing
	# claims applied through the resolver, flag written
	# only where the row permits, save/load fate.
	CP437.init_palette()
	InitConfig.init_config()
	var sim = Simulation.new(1337)
	var w = sim.world
	var x := 13
	var y := 13
	var z: int = w.surface_z - 3
	var ti: int = w.idx(x, y, z)
	w.tile_flags[ti] = w.tile_flags[ti] \
		& ~SimWorld.FLAG_REVEALED
	# Arena + conceal claims on a fortress tile: no leak.
	var leak: Dictionary = Owner.resolve("fortress",
		w.is_revealed(x, y, z), ["arena", "conceal_unreveal"])
	if bool(leak["fortress_flag_written"]):
		w.set_revealed(x, y, z, true)
	check(not w.is_revealed(x, y, z),
		"staged arena/conceal claims do not reveal fortress tile")
	# Mining claim reveals; conceal afterwards cannot
	# un-reveal through the public setter either.
	var mine: Dictionary = Owner.resolve("fortress",
		w.is_revealed(x, y, z),
		["conceal_unreveal", "mining"])
	if bool(mine["fortress_flag_written"]):
		w.set_revealed(x, y, z, true)
	check(w.is_revealed(x, y, z),
		"staged mining claim reveals tile")
	w.set_revealed(x, y, z, false)
	check(w.is_revealed(x, y, z),
		"staged conceal via setter cannot un-reveal")
	# Save/load: flag verbatim, conceal/arena claims
	# do not resurrect or reverse it after load.
	var data: Dictionary = w.serialize()
	var w2 = SimWorld.deserialize(data)
	check(w2 != null and w2.is_revealed(x, y, z),
		"load preserves revealed flag verbatim")
	var after: Dictionary = Owner.resolve("fortress",
		w2.is_revealed(x, y, z), ["conceal_unreveal", "arena"])
	check(bool(after["revealed"]),
		"post-load conceal/arena claims do not reverse flag")
	# Unrevealed neighbour stays unrevealed across load.
	var nx := 14
	w.tile_flags[w.idx(nx, y, z)] = \
		w.tile_flags[w.idx(nx, y, z)] & ~SimWorld.FLAG_REVEALED
	var w3 = SimWorld.deserialize(w.serialize())
	check(w3 != null and not w3.is_revealed(nx, y, z),
		"load does not reveal unrevealed tile")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("\nID: VERIFY-35.15-precedence\n") == 1,
		"register row once")

	if fails == 0:
		print("PROMPT_2_6_GATE PASS PARTIAL ",
			"VERIFY-35.15-precedence")
	else:
		print("PROMPT_2_6_GATE FAIL fails=", fails)
	quit(0 if fails == 0 else 1)
