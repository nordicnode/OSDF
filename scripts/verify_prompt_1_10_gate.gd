extends SceneTree

## Prompt 1.10 gate: core aggregation record. PARTIAL
## naming VERIFY-46.15-1-10-aggregation, template 70.41.

const Owner := preload("res://scripts/core_aggregation_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 48, "census 6x8=48 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s" % [r["surface"], r["aggregation_form"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "whole_class",
				"member_class", "member_set", "unit",
				"denominator", "weights", "shared_member_rule",
				"attribution", "emergent_divergence",
				"decomposition_loss", "display", "persistence",
				"membership_rows", "distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 4, "impossible printed %d" % impossible)

	# Members in one whole, shared across two, in no whole:
	# three distinct membership rows, never merged.
	var reg = Owner.new()
	check(reg.add_whole("a", "inventories", "split")["ok"], "whole a")
	check(reg.add_whole("b", "inventories", "split")["ok"], "whole b")
	check(not reg.add_whole("c", "inventories", "")["ok"],
		"unpicked shared rule refused")
	reg.add_member("m1", 10.0, 1.0)
	reg.add_member("m2", 20.0, 3.0)
	reg.add_member("m3", 5.0)
	reg.enter("m1", "a")
	reg.enter("m2", "a")
	reg.enter("m2", "b")
	check(reg.membership("m1") == "in_one_whole", "one whole")
	check(reg.membership("m2") == "shared_across_wholes", "shared")
	check(reg.membership("m3") == "in_no_whole", "no whole")

	# Split attribution: shared m2 counts half in each
	# whole; neither double-counted nor dropped.
	check(reg.compute("a", "sum")["total"] == 20.0, "split sum a")
	check(reg.compute("b", "sum")["total"] == 10.0, "split sum b")

	# Sum, average, weighted rollup, count, max/min are
	# distinct forms with distinct results.
	var avg = reg.compute("a", "average", {"denominator": 4.0})
	check(avg["ok"] and avg["total"] == 5.0, "average divides")
	check(not reg.compute("a", "average")["ok"],
		"average without denominator refused")
	var wr = reg.compute("a", "weighted_rollup")
	check(wr["ok"] and wr["total"] == 10.0, "weighted rollup")
	check(not reg.compute("a", "count")["ok"],
		"count without rule refused")
	check(reg.compute("a", "count", {"count_rule": "all"})["total"] == 2.0,
		"count all")
	var mm = reg.compute("a", "maximum_minimum")
	check(mm["minimum"] == 10.0 and mm["maximum"] == 10.0,
		"max/min select attributed values")

	# Emergent total needs divergence proof; zero
	# divergence collapses to sum in words.
	check(not reg.compute("a", "emergent_total")["ok"],
		"emergent without proof refused")
	var em = reg.compute("a", "emergent_total",
		{"derivation": "interaction term", "divergence": 3.0})
	check(em["total"] == 23.0 and not em["collapsed_to_sum"],
		"emergent diverges")
	var em0 = reg.compute("a", "emergent_total",
		{"derivation": "none", "divergence": 0.0})
	check(em0["collapsed_to_sum"] and em0["total"] == 20.0,
		"emergent zero collapses")

	# Display rounding separate from member truth, no
	# feedback into the next compute.
	reg.add_member("m4", 1.0 / 3.0)
	reg.enter("m4", "b")
	var disp = reg.display("b", "sum", {"display_places": 1})
	check(disp["ok"] and not disp["feeds_back"], "display no feedback")
	check(absf(float(disp["member_truth"])
		- float(reg.compute("b", "sum")["total"])) < 0.000001,
		"member truth unchanged after display")

	# Transfer is exit plus entry, never a copy.
	check(reg.transfer("m1", "a", "b")["ok"], "transfer")
	check(reg.membership("m1") == "in_one_whole", "transfer one whole")
	reg.transfer("m1", "b", "a")

	# Decompose/recompose: lossless only by member
	# equality; dropped member is named loss.
	var dec = reg.decompose("a", [["m1"], ["m2"]])
	check(dec["ok"] and dec["lossless"], "decompose lossless")
	var rec = reg.recompose(dec["parts"])
	check(rec["ok"] and rec["members"] == ["m1", "m2"],
		"recompose members equal")
	var lossy = reg.decompose("a", [["m1"]])
	check(lossy["ok"] and not lossy["lossless"]
		and lossy["missing"] == ["m2"], "lossy named")
	check(not reg.decompose("a", [["m1", "m2"], ["m2"]])["ok"],
		"member in two parts refused")

	# Impossible and unrowed refused.
	var cap = Owner.new()
	cap.add_whole("w", "capacities", "each_whole")
	check(not cap.compute("w", "count")["ok"], "impossible refused")
	check(not reg.compute("a", "bogus")["ok"], "unrowed refused")

	# Shared rules distinct: each_whole double-counts only
	# where rowed, excluded drops shared only where rowed.
	for rule in ["each_whole", "one_owner", "excluded"]:
		var r2 = Owner.new()
		r2.add_whole("x", "populations", rule)
		r2.add_whole("y", "populations", rule)
		r2.add_member("s", 8.0)
		r2.enter("s", "x")
		r2.enter("s", "y")
		var expect: float = {"each_whole": 8.0, "one_owner": 8.0,
			"excluded": 0.0}[rule]
		check(r2.compute("x", "sum")["total"] == expect,
			"shared rule " + rule)

	# Persistence: composed state survives; forged shared
	# rule refused; stored-total divergence reported.
	var back = Owner.deserialize(reg.serialize())
	check(back["ok"] and back["divergences"].is_empty(),
		"roundtrip totals equal")
	check(back["registry"].compute("a", "sum")["total"] == 20.0,
		"roundtrip sum")
	var forged = reg.serialize()
	forged["wholes"]["a"]["shared_rule"] = ""
	check(not Owner.deserialize(forged)["ok"], "forged rule refused")
	var diverged = reg.serialize()
	diverged["stored_totals"]["a"] = 999.0
	var dback = Owner.deserialize(diverged)
	check(dback["ok"] and dback["divergences"].has("a"),
		"divergence reported")

	print("verify_prompt_1_10_gate: %s fails=%d census=%d impossible=%d PARTIAL VERIFY-46.15-1-10-aggregation template 70.41" % [
		"PASS" if fails == 0 else "FAIL", fails, rows.size(),
		impossible])
	quit(1 if fails else 0)
