extends SceneTree

## Prompt 1.13 gate: core equivalence record. PARTIAL
## naming VERIFY-49.15-1-13-equivalence, template 70.44.

const Owner := preload("res://scripts/core_equivalence_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 180, "census 6x6x5=180 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["equivalence_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "thing_and_classes",
				"counts_as_rule", "fungible_vs_individual",
				"exact_vs_near", "substitution_terms",
				"symmetry_transitivity", "breaking_events",
				"persistence", "non_unknown_representation",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 10, "impossible printed %d" % impossible)

	# Undisturbed exact equivalent negative control,
	# every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		check(reg.register_thing("t", surface, "cls",
			"individual")["ok"], "thing on " + surface)
		check(reg.define_equivalence("r", "t", "cls",
			"use", "ctx", "exact", [], "same thing",
			"none", "none", true, true,
			["save", "load"])["ok"], "exact on " + surface)
		check(reg.query("t", "use", "ctx")["result"] == "exact",
			"query " + surface)
		check(reg.query("t", "other", "ctx")["result"]
			== "non_equivalent", "scope held " + surface)

	var reg = Owner.new()
	# Class and fungibility boundary mandatory.
	check(not reg.register_thing("a", "items", "",
		"individual")["ok"], "no class refused")
	check(not reg.register_thing("a", "items", "cls",
		"")["ok"], "no fungibility refused")
	check(not reg.register_thing("a", "bogus", "cls",
		"individual")["ok"], "unrowed surface refused")

	# Fungible units interchange unit-for-unit.
	check(reg.register_thing("coin1", "items", "copper_coin",
		"fungible")["ok"], "coin1")
	check(reg.register_thing("coin2", "items", "copper_coin",
		"fungible")["ok"], "coin2")
	check(reg.define_equivalence("coin_rule", "coin1",
		"copper_coin", "payment", "trade", "exact", [],
		"unit for unit", "none", "none", true, true,
		["save", "load", "transfer"])["ok"], "coin rule")
	var sub = reg.substitute("coin_rule", "coin2")
	check(sub["ok"] and sub["identity_loss"] == "none"
		and not sub["substitute_is_original"],
		"fungible substitution")

	# Individual things never fungible for shared type.
	check(reg.register_thing("sword", "items", "steel_sword",
		"individual")["ok"], "sword")
	check(reg.register_thing("sword2", "items", "steel_sword",
		"individual")["ok"], "sword2")
	check(reg.define_equivalence("sword_exact", "sword",
		"steel_sword", "arming", "militia", "exact", [],
		"same sword only", "none", "none", false, false,
		["save", "load"])["ok"], "sword exact rule")
	check(not reg.substitute("sword_exact", "sword2")["ok"],
		"individual exact substitution refused")
	check(reg.substitute("sword_exact", "sword")["ok"],
		"same individual substitution")

	# Near-equivalence names differing fields, cost and
	# loss; never promoted to exact by silence.
	check(not reg.define_equivalence("bad_near", "sword",
		"iron_sword", "arming", "militia", "near", [],
		"swap", "value", "quality", false, false,
		[])["ok"], "near without differing fields refused")
	check(not reg.define_equivalence("bad_near2", "sword",
		"iron_sword", "arming", "militia", "near",
		["material"], "swap", "none", "none", false,
		false, [])["ok"], "near at no stated cost refused")
	check(not reg.define_equivalence("bad_exact", "sword",
		"iron_sword", "arming", "militia", "exact",
		["material"], "swap", "none", "none", false,
		false, [])["ok"], "exact with differing fields refused")
	check(not reg.define_equivalence("bad_cost", "sword",
		"iron_sword", "arming", "militia", "near",
		["material"], "swap", "", "", false, false,
		[])["ok"], "substitution without cost/loss refused")
	check(reg.register_thing("iron_sword", "items",
		"iron_sword", "individual")["ok"], "iron sword")
	check(reg.define_equivalence("sword_near", "sword",
		"iron_sword", "arming", "militia", "near",
		["material", "quality"], "swap at stated terms",
		"degraded edge", "steel quality forfeited",
		false, false, ["save", "load", "transform"])["ok"],
		"near rule")
	var near_q = reg.query("sword", "arming", "militia")
	# First matching rule for the scope answers; the near
	# rule is checked through substitution terms below.
	check(near_q["ok"], "scoped query answers")
	var near_sub = reg.substitute("sword_near", "iron_sword")
	check(near_sub["ok"]
		and near_sub["cost"] == "degraded edge"
		and near_sub["loss"] == "steel quality forfeited"
		and near_sub["differing_fields"].size() == 2
		and not near_sub["substitute_is_original"],
		"near substitution at stated cost/loss")

	# Non-equivalence explicit, substitution refused.
	check(reg.define_equivalence("sword_non", "sword",
		"wooden_sword", "arming", "ceremony",
		"non_equivalent", ["material", "edge"],
		"refused outright", "refused", "refused",
		false, false, [])["ok"], "non-equivalent rule")
	check(reg.query("sword", "arming", "ceremony")["result"]
		== "non_equivalent", "non-equivalent query")
	check(not reg.substitute("sword_non", "iron_sword")["ok"],
		"non-equivalent substitution refused")

	# Symmetry and transitivity only where rowed.
	check(reg.query_reverse("coin_rule")["result"] == "exact",
		"symmetric reverse")
	check(reg.query_reverse("sword_near")["result"]
		== "non_equivalent", "one-way never mutual")
	check(reg.define_equivalence("coin_chain", "copper_coin",
		"copper_coin", "payment", "trade", "exact", [],
		"unit", "none", "none", true, true, [])["ok"] == false,
		"rule for unrowed thing refused")
	check(reg.register_thing("copper_coin", "items",
		"copper_coin", "fungible")["ok"], "class thing")
	check(reg.define_equivalence("coin_chain", "copper_coin",
		"copper_coin", "payment", "trade", "exact", [],
		"unit", "none", "none", true, true, [])["ok"],
		"chain rule")
	check(reg.query_chain("coin_rule", "coin_chain")["result"]
		== "exact", "transitive chain")
	check(reg.query_chain("sword_near", "coin_chain")["result"]
		== "non_equivalent", "unrowed transitivity refused")

	# Unknown distinct from non-equivalent, never
	# backfilled, never established interchangeability.
	check(reg.register_unknown("mystery", "entities")["ok"],
		"unknown")
	check(reg.query("mystery", "payment", "trade")["result"]
		== "unknown", "unknown query")
	check(not reg.define_equivalence("mystery_rule",
		"mystery", "copper_coin", "payment", "trade",
		"exact", [], "swap", "none", "none", true, true,
		[])["ok"], "unknown backfill refused")
	check(not reg.substitute("coin_rule", "mystery")["ok"],
		"unknown substitute refused")
	check(not reg.query("nonexistent", "payment",
		"trade")["ok"], "unrowed query no invented claim")

	# Breaking: named event and detection, broken
	# distinct, substitution refused afterwards.
	check(not reg.break_equivalence("sword_near", "damage",
		"")["ok"], "unnamed detection refused")
	check(not reg.break_equivalence("sword_near", "whim",
		"seen")["ok"], "unrowed breaking event refused")
	check(reg.break_equivalence("sword_near", "damage",
		"edge inspection")["ok"], "break near rule")
	check(not reg.substitute("sword_near", "iron_sword")["ok"],
		"broken substitution refused")
	check(not reg.break_equivalence("sword_near", "damage",
		"again")["ok"], "double break refused")

	# Crossing points: rowed persistence persists, the
	# rest breaks, never persisting without a row.
	var cross = reg.cross_point("coin1", "transfer")
	check(cross["ok"] and cross["persisted"] == 1
		and cross["broken"] == 0, "transfer persistence rowed")
	cross = reg.cross_point("sword", "mode_transfer")
	check(cross["ok"] and cross["broken"] == 2,
		"mode transfer breaks unrowed rules")
	check(reg.query("sword", "arming", "militia")["result"]
		== "broken", "broken query after mode transfer")
	check(not reg.cross_point("sword", "save")["ok"],
		"unrowed crossing point refused")

	# Save/load roundtrip preserves every form verbatim.
	var saved = reg.serialize()
	var reg2 = Owner.new()
	check(reg2.deserialize(saved)["ok"], "roundtrip load")
	check(reg2.query("coin1", "payment", "trade")["result"]
		== "exact"
		and reg2.query("sword", "arming", "militia")["result"]
		== "broken"
		and reg2.query("mystery", "payment", "trade")["result"]
		== "unknown"
		and reg2.display("coin1")["fungibility"] == "fungible"
		and reg2.display("sword")["fungibility"] == "individual",
		"roundtrip preserved")

	# Forged saves refused.
	var bad1 = reg.serialize()
	bad1["rules"]["sword_non"]["differing_fields"] = []
	check(not Owner.new().deserialize(bad1)["ok"],
		"near/non promoted by dropping fields refused")
	var bad2 = reg.serialize()
	bad2["rules"]["coin_rule"]["cost"] = ""
	check(not Owner.new().deserialize(bad2)["ok"],
		"substitution at no stated cost in save refused")
	var bad3 = reg.serialize()
	bad3["things"]["mystery"]["class_id"] = "copper_coin"
	check(not Owner.new().deserialize(bad3)["ok"],
		"backfilled unknown in save refused")
	var bad4 = reg.serialize()
	bad4["rules"]["coin_rule"]["status"] = "broken"
	check(not Owner.new().deserialize(bad4)["ok"],
		"broken without event in save refused")
	var bad5 = reg.serialize()
	bad5["rules"].erase("coin_rule")
	check(not Owner.new().deserialize(bad5)["ok"],
		"truncated rule set refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_13_gate census=180 impossible=10")
	else:
		print("FAIL verify_prompt_1_13_gate fails=", fails)
	quit(1 if fails > 0 else 0)
