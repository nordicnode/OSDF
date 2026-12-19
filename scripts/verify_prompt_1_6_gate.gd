extends SceneTree

## Prompt 1.6 gate: core causal provenance record. PASS PARTIAL
## naming VERIFY-42.15-1-6-causality and Prompt 70.37.

const Owner := preload("res://scripts/causal_provenance_record.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _sum(d: Dictionary) -> float:
	var s := 0.0
	for k in d:
		s += float(d[k])
	return s


func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 216, "census 6 classes x 6 forms x 6 chain lengths = 216")
	var impossible := 0
	for r in rows:
		for key in ["effect_class", "causal_form", "chain_length", "chain_cutoff",
				"direct_cause", "indirect_cause", "environmental_cause",
				"intervening_agents", "chain_break_rule", "counterfactual_form",
				"no_cause_marking", "credit_recipients", "blame_recipients",
				"liability_recipients", "split_rule", "persistence_decay",
				"save_load_retire_mode", "visible_surface", "verify_row",
				"template_owner", "label"]:
			check(r.has(key) and str(r[key]) != "", "tuple key %s" % key)
		check(r["verify_row"] == "VERIFY-42.15-1-6-causality", "verify named")
		check(r["template_owner"] == "Prompt 70.37", "template cited")
		if r["impossible"]:
			impossible += 1
	# Per class: direct 5 + indirect 5 + environmental 5 +
	# multi 3 + counterfactual 1 + no-cause 5 = 24; x6 classes.
	check(impossible == 144, "144 impossible combinations")

	var reg = Owner.new()
	# Blank/missing cause refused; missing distinct from no-cause.
	check(reg.record_effect(1, "combat", "").has("error"), "blank cause refused")
	check(reg.query(99)["marking"] == "missing_data", "unknown id is missing data")
	check(reg.record_effect(2, "combat", "explicit_no_cause").has("ok"), "explicit no-cause recorded")
	check(reg.query(2)["marking"] == "explicit_no_cause", "no-cause distinct from missing")
	check(reg.query(2)["record"]["attribution"]["credit"].is_empty(), "no-cause no recipients")
	check(reg.record_effect(3, "combat", "explicit_no_cause", 7).has("error"),
		"no-cause with agent impossible")
	check(reg.record_effect(2, "combat", "direct", 7).has("error"),
		"re-record refused, correction only")

	# Direct, ordered, environmental, multi-agent, counterfactual.
	check(reg.record_effect(10, "combat", "direct", 7).has("ok"), "direct recorded")
	check(reg.query(10)["record"]["attribution"]["credit"] == {7: 1.0}, "direct whole credit")
	check(reg.record_effect(11, "industry", "indirect_ordered", 7, 8).has("ok"), "ordered recorded")
	var a11: Dictionary = reg.query(11)["record"]["attribution"]
	check(a11["credit"] == {7: 0.5, 8: 0.5} and a11["blame"] == a11["credit"],
		"orderer shares, not last-toucher only")
	check(reg.record_effect(12, "health", "environmental", -1, -1, "cave-in").has("ok"),
		"environmental recorded")
	var a12: Dictionary = reg.query(12)["record"]["attribution"]
	check(a12["credit"].is_empty() and a12["blame"].is_empty()
		and a12["liability"].is_empty(), "environmental blames no owner/agent")
	check(reg.record_effect(13, "health", "environmental").has("error"),
		"environmental without named cause refused")
	check(reg.record_effect(14, "justice", "multi_agent", 1, 2, "", [3, 4, 5]).has("ok"),
		"multi-agent beyond cutoff recorded")
	var a14: Dictionary = reg.query(14)["record"]["attribution"]
	check(a14["beyond_cutoff_context"] == [5], "beyond-cutoff agent is context only")
	check(not a14["credit"].has(5) and abs(_sum(a14["credit"]) - 1.0) < 0.0001,
		"split over within-cutoff recipients sums to 1")
	check(reg.record_effect(15, "legends", "counterfactual", 9, -1, "", [], "siege").has("ok"),
		"counterfactual recorded")
	var a15: Dictionary = reg.query(15)["record"]["attribution"]
	check(a15["credit"] == {9: 1.0} and a15["blame"].is_empty(),
		"preventer credited, no blame")
	check(reg.record_effect(16, "legends", "counterfactual", 9).has("error"),
		"counterfactual without prevented effect refused")

	# Identical shape attributes identically across consumers.
	var reg_b = Owner.new()
	reg_b.record_effect(1, "combat", "multi_agent", 1, 2, "", [3])
	reg_b.record_effect(2, "legends", "multi_agent", 1, 2, "", [3])
	check(reg_b.query(1)["record"]["attribution"]
		== reg_b.query(2)["record"]["attribution"], "same shape, same attribution")

	# Correction supersession preserves earlier attribution.
	check(reg.correct(10, "indirect_ordered", 7, 8).has("ok"), "correction supersedes")
	var r10: Dictionary = reg.query(10)["record"]
	check(r10["history"].size() == 1 and r10["history"][0]["form"] == "direct",
		"earlier attribution preserved in history")
	check(reg.correct(99, "direct", 7).has("error"), "correcting missing data refused")

	# Decay retires recipients, keeps record and no-cause marking.
	check(reg.decay(11).has("ok"), "decay")
	check(reg.query(11)["record"]["attribution"]["blame"].is_empty(), "decayed blame retired")
	check(reg.decay(11).has("error"), "double decay refused")
	check(reg.decay(2).has("ok") and reg.query(2)["marking"] == "explicit_no_cause",
		"decay never drops no-cause marking")

	# Save/load preserves as-of moment; forged refused.
	var snap: Dictionary = reg.snapshot()
	var reg2 = Owner.new()
	check(reg2.restore(snap).has("ok"), "restore")
	check(reg2.query(2)["marking"] == "explicit_no_cause", "no-cause survives load")
	check(reg2.query(11)["record"]["decayed"], "decayed blame not revived by load")
	check(reg2.query(14)["record"]["attribution"]["beyond_cutoff_context"] == [5],
		"chain not extended by load")
	var forged: Dictionary = snap.duplicate(true)
	forged["records"][14]["attribution"]["credit"][5] = 0.5
	check(Owner.new().restore(forged).has("error"),
		"forged beyond-cutoff recipient refused")
	var forged2: Dictionary = snap.duplicate(true)
	forged2["records"][2]["form"] = ""
	check(Owner.new().restore(forged2).has("error"), "forged blank form refused")

	if fails == 0:
		print("PASS PARTIAL prompt 1.6 gate fails=0 naming VERIFY-42.15-1-6-causality Prompt 70.37")
	else:
		print("FAIL prompt 1.6 gate fails=", fails)
	quit(1 if fails > 0 else 0)
