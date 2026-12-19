extends SceneTree

## Prompt 1.9 gate: core boundary record. PARTIAL naming
## VERIFY-45.15-1-9-boundary and template owner 70.40.

const Owner := preload("res://scripts/core_boundary_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 72, "census 6x12=72 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s" % [r["subject_value_class"], r["boundary_form"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "threshold_unit", "below",
				"exactly_at", "above", "approach_from_below",
				"approach_from_above", "boundary_ownership",
				"overflow_fate", "rounding", "persistence",
				"distinction", "verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank field %s %s" % [key, f])
		check(int(r["threshold_value"]) == 10, "interim threshold printed " + key)
	check(impossible == 4, "impossible rows printed %d" % impossible)

	var t := 10
	# Inclusive vs exclusive at T-1/T/T+1, never collapsed.
	check(Owner.probe("count", "inclusive_edge", t, t - 1)["inside"], "inclusive below inside")
	check(Owner.probe("count", "inclusive_edge", t, t)["inside"], "inclusive at inside")
	check(not Owner.probe("count", "inclusive_edge", t, t + 1)["inside"], "inclusive above outside")
	check(Owner.probe("count", "exclusive_edge", t, t - 1)["inside"], "exclusive below inside")
	check(not Owner.probe("count", "exclusive_edge", t, t)["inside"], "exclusive at outside")
	check(not Owner.probe("count", "exclusive_edge", t, t + 1)["inside"], "exclusive above outside")

	# Cliff flips between adjacent values; gradient increments.
	check(Owner.probe("level", "cliff", t, t - 1)["outcome"] == "below", "cliff below")
	check(Owner.probe("level", "cliff", t, t)["outcome"] == "above", "cliff at flips")
	check(Owner.probe("level", "gradient", t, t - 1)["outcome_level"] == -1, "gradient below increment")
	check(Owner.probe("level", "gradient", t, t)["outcome_level"] == 0, "gradient at increment")
	check(Owner.probe("level", "gradient", t, t + 1)["outcome_level"] == 1, "gradient above increment")

	# Cap retains excess, saturation discards, truncation drops
	# with amount, refusal rejects whole, wraparound re-enters.
	var cap := Owner.probe("capacity", "cap", t, t + 3)
	check(cap["result"] == t and cap["retained_by_source"] == 3 and cap["discarded"] == 0, "cap retains")
	check(Owner.probe("capacity", "cap", t, t)["result"] == t, "cap at")
	check(not Owner.probe("capacity", "cap", t, t + 1, {"overflow_fate": ""})["ok"], "cap without fate refused")
	var sat := Owner.probe("capacity", "saturation", t, t + 3)
	check(sat["result"] == t and sat["discarded"] == 3 and sat["held"], "saturation discards")
	check(Owner.probe("capacity", "saturation", t, t - 1)["result"] == t - 1, "saturation below")
	var tr := Owner.probe("count", "truncation", t, t + 3)
	check(tr["result"] == t and tr["dropped"] == 3, "truncation drops printed")
	var ref := Owner.probe("count", "refusal", t, t + 1, {"prior": 4})
	check(ref["refused"] and ref["result"] == 4, "refusal whole, prior untouched")
	check(not Owner.probe("count", "refusal", t, t, {"prior": 4})["refused"], "refusal at admitted")
	var wrap := Owner.probe("count", "overflow_wraparound", t, t + 1)
	check(wrap["result"] == 0 and wrap["wrapped"], "wraparound re-enters")
	check(Owner.probe("count", "overflow_wraparound", t, t)["result"] == t, "wraparound at top")
	check(Owner.probe("level", "floor", t, t - 3)["result"] == t, "floor raises")
	check(Owner.probe("level", "floor", t, t + 3)["result"] == t + 3, "floor above admitted")

	# Hysteresis: two crossings, dead band holds prior side
	# from both approaches; one crossing value refused.
	check(Owner.probe("rate", "hysteresis", t, t + 2, {"prior_side": "below"})["side"] == "above", "hyst up crossing")
	check(Owner.probe("rate", "hysteresis", t, t, {"prior_side": "below"})["side"] == "below", "hyst band from below")
	check(Owner.probe("rate", "hysteresis", t, t, {"prior_side": "above"})["side"] == "above", "hyst band from above")
	check(Owner.probe("rate", "hysteresis", t, t - 2, {"prior_side": "above"})["side"] == "below", "hyst down crossing")
	check(not Owner.probe("rate", "hysteresis", t, t, {"up": t, "down": t})["ok"], "hyst one crossing refused")

	# Latch holds on return below, named release only.
	var lat := Owner.probe("count", "latch", t, t, {"release_name": "manual reset"})
	check(lat["latched"], "latch sets at threshold")
	check(Owner.probe("count", "latch", t, t - 5,
		{"latched": true, "release_name": "manual reset"})["latched"], "latch holds below")
	check(not Owner.probe("count", "latch", t, t - 5,
		{"latched": true, "release": true, "release_name": "manual reset"})["latched"], "latch releases")
	check(not Owner.probe("count", "latch", t, t)["ok"], "unnamed latch refused")

	# Impossible/unrowed refused.
	check(not Owner.probe("coordinate", "overflow_wraparound", t, t)["ok"], "coordinate wrap impossible")
	check(not Owner.probe("rate", "latch", t, t, {"release_name": "x"})["ok"], "rate latch impossible")
	check(not Owner.probe("count", "bogus", t, t)["ok"], "unrowed refused")

	# Persistence: hysteresis side and latch survive as saved,
	# not re-derived; forged hysteresis refused.
	var h := Owner.probe("rate", "hysteresis", t, t, {"prior_side": "above"})
	var hback := Owner.deserialize(Owner.serialize(h))
	check(hback["ok"] and hback["side"] == "above", "hyst side roundtrip")
	var forged := Owner.serialize(h)
	forged["up"] = t
	forged["down"] = t
	check(not Owner.deserialize(forged)["ok"], "forged one-crossing refused")
	var lback := Owner.deserialize(Owner.serialize(lat))
	check(lback["ok"] and lback["latched"], "latch roundtrip")

	# Same shape, same ruling.
	check(Owner.probe("count", "cap", t, t + 3) == Owner.probe("count", "cap", t, t + 3),
		"identical shapes identical")

	print("verify_prompt_1_9_gate: %s fails=%d census=%d impossible=%d PARTIAL VERIFY-45.15-1-9-boundary template 70.40" % [
		"PASS" if fails == 0 else "FAIL", fails, rows.size(), impossible])
	quit(1 if fails else 0)
