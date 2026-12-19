extends SceneTree

## Prompt 1.14 gate: core selection record. PARTIAL
## naming VERIFY-50.15-1-14-selection, template 70.45.

const Owner := preload("res://scripts/core_selection_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _pool(reg, pool_id: String, members: Array,
		timing: String = "live",
		persistence: String = "rerun",
		churn: int = 5,
		tie_break: String = "deterministic_id",
		filters: Array = [],
		criteria: Array = [{"name": "score",
			"direction": "desc", "weight": 1.0}],
		combination: String = "weighted_sum",
		persists: Array = ["save", "load", "transfer"]) -> Dictionary:
	return reg.define_pool(pool_id, "chooser", "entities",
		timing, members, filters, criteria, combination,
		tie_break, persistence, churn, ["world_changed"],
		persists)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 216, "census 6x6x6=216 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["selection_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "site_chooser",
				"pool_definition_timing",
				"eligibility_filters", "ranking",
				"tie_breaking", "exclusion",
				"empty_pool_outcome",
				"persistence_reselection",
				"crossing_persistence",
				"unknown_unrankable", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 12, "impossible printed %d" % impossible)

	# Undisturbed clear winner negative control, every
	# surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(reg.register_candidate("a", surface, true,
			{}, {"score": 1.0})["ok"], "cand a " + surface)
		check(reg.register_candidate("b", surface, true,
			{}, {"score": 2.0})["ok"], "cand b " + surface)
		check(reg.define_pool("p", "chooser", surface,
			"live", ["a", "b"], [],
			[{"name": "score", "direction": "desc",
				"weight": 1.0}], "weighted_sum",
			"deterministic_id", "rerun", 5,
			["world_changed"], ["save", "load"])["ok"],
			"pool " + surface)
		var sel = reg.select("p")
		check(sel["selection"] == "b" \
			and sel["outcome"] == "clear_winner",
			"clear winner " + surface)

	var reg = Owner.new()
	for spec in [["top", 10.0], ["mid", 5.0], ["low", 1.0],
			["tie1", 7.0], ["tie2", 7.0]]:
		check(reg.register_candidate(spec[0], "entities",
			true, {"alive": true, "near": true},
			{"score": spec[1]})["ok"], "register " + spec[0])
	check(reg.register_candidate("dead_top", "entities",
		true, {"alive": false, "near": true},
		{"score": 99.0})["ok"], "dead top")
	check(reg.register_candidate("far", "entities", true,
		{"alive": true, "near": false},
		{"score": 8.0})["ok"], "far")
	check(reg.register_candidate("mystery", "entities",
		false, {}, {})["ok"], "unknown")
	check(not reg.register_candidate("x", "bogus", true,
		{}, {})["ok"], "unrowed surface refused")

	# Definition refusals: no chooser, no timing, member
	# outside pool definition, unnamed filter kind, no
	# criteria, iteration-order tie-break, no persistence
	# policy, negative churn.
	check(not reg.define_pool("bad1", "", "entities",
		"live", ["top"], [], [{"name": "score",
			"direction": "desc", "weight": 1.0}],
		"weighted_sum", "deterministic_id", "rerun", 5,
		[], [])["ok"], "no chooser refused")
	check(not _pool(reg, "bad2", ["top"], "whenever")["ok"],
		"no timing refused")
	check(not _pool(reg, "bad3", ["ghost"])["ok"],
		"outside candidate refused")
	check(not _pool(reg, "bad4", ["top"], "live", "rerun",
		5, "deterministic_id",
		[{"name": "f", "kind": "maybe", "fact": "alive",
			"required": true}])["ok"],
		"unnamed filter kind refused")
	check(not _pool(reg, "bad5", ["top"], "live", "rerun",
		5, "deterministic_id", [], [])["ok"],
		"no criteria refused")
	check(not _pool(reg, "bad6", ["top"], "live", "rerun",
		5, "iteration_order")["ok"],
		"iteration-order tie-break refused")
	check(not _pool(reg, "bad7", ["top"], "live",
		"sometimes")["ok"], "no persistence policy refused")
	check(not _pool(reg, "bad8", ["top"], "live", "rerun",
		-1)["ok"], "negative churn refused")

	# Empty pool invents no fallback; single distinct.
	check(_pool(reg, "empty", [])["ok"], "empty pool")
	var sel = reg.select("empty")
	check(sel["selection"] == "" \
		and sel["outcome"] == "empty_pool_no_selection",
		"empty pool no fallback")
	check(_pool(reg, "single", ["low"])["ok"], "single pool")
	sel = reg.select("single")
	check(sel["selection"] == "low" \
		and sel["outcome"] == "single", "single outcome")
	check(not reg.select("nope")["ok"],
		"unrowed selection no invented pool")
	check(not reg.display("nope")["ok"],
		"unrowed display refused")

	# Hard filter removes ineligible top-ranked outright;
	# filter order printed; soft filter only deprioritises.
	var filters := [
		{"name": "alive_hard", "kind": "hard",
			"fact": "alive", "required": true},
		{"name": "near_soft", "kind": "soft",
			"fact": "near", "required": true}]
	check(_pool(reg, "filtered",
		["dead_top", "far", "mid"], "live", "rerun", 5,
		"deterministic_id", filters)["ok"], "filtered pool")
	sel = reg.select("filtered")
	check(sel["selection"] == "mid" \
		and sel["ineligible_top_ranked"] \
		and sel["raw_top"] == "dead_top" \
		and sel["filtered_out"].size() == 1 \
		and sel["filtered_out"][0]["filter"] == "alive_hard" \
		and sel["filter_order"] == ["alive_hard", "near_soft"],
		"hard removes top, soft deprioritises far")

	# Exact tie: tie set printed, deterministic rule
	# picks independent of member order.
	check(_pool(reg, "tied", ["tie2", "tie1", "low"])["ok"],
		"tied pool")
	sel = reg.select("tied")
	check(sel["outcome"] == "tied_then_tiebreak" \
		and sel["tie_set"].size() == 2 \
		and sel["selection"] == "tie1",
		"tie broken by rowed rule not iteration order")
	check(_pool(reg, "tied_drawn", ["tie2", "tie1"],
		"live", "rerun", 5, "drawn:seed-1")["ok"],
		"drawn pool")
	var drawn1 = reg.select("tied_drawn")["selection"]
	var drawn2 = reg.select("tied_drawn")["selection"]
	check(drawn1 != "" and drawn1 == drawn2,
		"drawn tie-break stable for its seed")

	# Unknown/unrankable never silently ranked.
	check(_pool(reg, "unknown_pool", ["mystery"])["ok"],
		"unknown pool")
	sel = reg.select("unknown_pool")
	check(sel["selection"] == "" \
		and sel["outcome"] == "no_eligible_no_selection" \
		and sel["unknown_unrankable"] == ["mystery"],
		"unknown not ranked, distinct from empty")

	# Exclusion kinds: reserved top not taken, release
	# only on named condition, permanent never releases.
	check(_pool(reg, "excl", ["top", "mid", "low"])["ok"],
		"exclusion pool")
	check(not reg.exclude("excl", "top", "reserved",
		"")["ok"], "unnamed release refused")
	check(reg.exclude("excl", "top", "reserved",
		"job_done")["ok"], "reserve top")
	sel = reg.select("excl")
	check(sel["selection"] == "mid" \
		and sel["excluded_out"] == ["top"] \
		and sel["ineligible_top_ranked"],
		"reserved candidate not taken")
	check(not reg.release_exclusion("excl", "top",
		"whim")["ok"], "wrong release condition refused")
	check(reg.release_exclusion("excl", "top",
		"job_done")["ok"], "named release")
	check(reg.select("excl")["selection"] == "top",
		"released candidate selectable again")
	check(reg.exclude("excl", "top", "permanent", "")["ok"],
		"permanent exclusion")
	check(not reg.release_exclusion("excl", "top",
		"job_done")["ok"], "permanent never releases")
	check(reg.select("excl")["selection"] == "mid",
		"permanent exclusion holds")
	check(not reg.exclude("excl", "ghost", "deferred",
		"later")["ok"], "exclusion outside pool refused")

	# Snapshot frozen, live entry/exit.
	check(_pool(reg, "snap", ["low"], "snapshot")["ok"],
		"snapshot pool")
	check(not reg.add_member("snap", "top")["ok"],
		"snapshot entry refused")
	check(not reg.remove_member("snap", "low")["ok"],
		"snapshot exit refused")
	check(_pool(reg, "live_pool", ["low"])["ok"], "live pool")
	check(reg.add_member("live_pool", "top")["ok"],
		"live entry")
	check(reg.select("live_pool")["selection"] == "top",
		"live entrant selectable")
	check(reg.remove_member("live_pool", "top")["ok"],
		"live exit")
	check(reg.select("live_pool")["selection"] == "low",
		"re-selection after pool exit")

	# Ranking combination: weighted sum and
	# lexicographic disagree where rowed so.
	check(reg.register_candidate("heavy", "entities", true,
		{}, {"score": 3.0, "bonus": 100.0})["ok"], "heavy")
	check(reg.register_candidate("sharp", "entities", true,
		{}, {"score": 9.0, "bonus": 0.0})["ok"], "sharp")
	var crit := [{"name": "score", "direction": "desc",
			"weight": 1.0},
		{"name": "bonus", "direction": "desc",
			"weight": 1.0}]
	check(_pool(reg, "weighted", ["heavy", "sharp"],
		"live", "rerun", 5, "deterministic_id", [], crit,
		"weighted_sum")["ok"], "weighted pool")
	check(reg.select("weighted")["selection"] == "heavy",
		"weighted sum combines criteria")
	check(_pool(reg, "lexi", ["heavy", "sharp"], "live",
		"rerun", 5, "deterministic_id", [], crit,
		"lexicographic")["ok"], "lexicographic pool")
	check(reg.select("lexi")["selection"] == "sharp",
		"lexicographic ranks first criterion first")

	# Sticky holds, refuses forced re-selection, and
	# re-runs only after rowed invalidation.
	check(_pool(reg, "sticky_pool", ["mid", "low"], "live",
		"sticky")["ok"], "sticky pool")
	check(reg.select("sticky_pool")["selection"] == "mid",
		"sticky first selection")
	check(reg.add_member("sticky_pool", "top")["ok"],
		"sticky pool live entry")
	sel = reg.select("sticky_pool")
	check(sel["selection"] == "mid" \
		and sel["outcome"] == "sticky_held",
		"sticky held against better entrant")
	check(not reg.select("sticky_pool", true)["ok"],
		"forced re-selection refused while sticky")
	check(not reg.invalidate("sticky_pool", "whim")["ok"],
		"unrowed invalidation refused")
	check(reg.invalidate("sticky_pool",
		"world_changed")["ok"], "rowed invalidation")
	check(reg.select("sticky_pool")["selection"] == "top",
		"re-selection after invalidation")

	# Churn bound holds prior selection past the bound.
	check(_pool(reg, "churn_pool", ["mid", "low"], "live",
		"rerun", 0)["ok"], "churn pool")
	check(reg.select("churn_pool")["selection"] == "mid",
		"churn first selection")
	check(reg.add_member("churn_pool", "top")["ok"],
		"churn entrant")
	sel = reg.select("churn_pool")
	check(sel["selection"] == "mid" \
		and sel["outcome"] == "churn_bound_held",
		"churn bound held")

	# Crossing points: rowed persistence persists, the
	# rest invalidates at the printed point.
	check(reg.cross_point("sticky_pool",
		"transfer")["persisted"], "transfer persistence rowed")
	var cross = reg.cross_point("sticky_pool",
		"mode_transfer")
	check(cross["ok"] and not cross["persisted"] \
		and cross["invalidated_at"] == "mode_transfer",
		"mode transfer invalidates unrowed")
	check(not reg.cross_point("sticky_pool", "save")["ok"],
		"unrowed crossing point refused")

	# Save/load roundtrip preserves pool, filters order,
	# ranking, tie-break, exclusion and outcome.
	var saved = reg.serialize()
	var reg2 = Owner.new()
	check(reg2.deserialize(saved)["ok"], "roundtrip load")
	check(reg2.display("excl")["pool"]["selection"] == "mid" \
		and reg2.display("filtered")["pool"]["filters"][0]["name"] \
			== "alive_hard" \
		and reg2.display("tied")["pool"]["tie_break"] \
			== "deterministic_id",
		"roundtrip preserved")

	# Forged saves refused.
	var bad1 = reg.serialize()
	bad1["pools"]["excl"]["selection"] = "top"
	check(not Owner.new().deserialize(bad1)["ok"],
		"excluded selection in save refused")
	var bad2 = reg.serialize()
	bad2["pools"]["single"]["selection"] = "ghost"
	check(not Owner.new().deserialize(bad2)["ok"],
		"selection outside pool in save refused")
	var bad3 = reg.serialize()
	bad3["pools"]["tied"]["tie_break"] = "iteration_order"
	check(not Owner.new().deserialize(bad3)["ok"],
		"iteration-order tie-break in save refused")
	var bad4 = reg.serialize()
	bad4["pools"].erase("single")
	check(not Owner.new().deserialize(bad4)["ok"],
		"truncated pool set refused")
	var bad5 = reg.serialize()
	bad5["pools"]["unknown_pool"]["selection"] = "mystery"
	check(not Owner.new().deserialize(bad5)["ok"],
		"unknown selection in save refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_14_gate census=216 impossible=12")
	else:
		print("FAIL verify_prompt_1_14_gate fails=", fails)
	quit(1 if fails > 0 else 0)
