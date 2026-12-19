extends SceneTree

## Prompt 1.11 gate: core failure record. PARTIAL
## naming VERIFY-47.15-1-11-failure, template 70.42.

const Owner := preload("res://scripts/core_failure_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func steps() -> Array:
	return [{"key": "a", "value": 1}, {"key": "b", "value": 2},
		{"key": "c", "value": 3}]


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 120, "census 5x8x3=120 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["failure_form"], r["failure_point"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "operation_class",
				"failure_class", "atomicity_unit",
				"observable_intermediates",
				"persisted_vs_undone", "recovery_rule",
				"retry_rule", "degraded_mode",
				"corruption_detection", "surfacing",
				"recovery_invariant", "persistence",
				"distinction", "verify_row",
				"template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 9, "impossible printed %d" % impossible)

	# Undisturbed success negative control.
	var rec = Owner.new()
	var ok = rec.execute("op", "tick_operations", steps(), -1,
		{"recovery_rule": "rollback"})
	check(ok["ok"] and rec.state() == {"a": 1, "b": 2, "c": 3},
		"undisturbed success")

	# Failure before/during/after under rollback: nothing
	# persists, persisted sub-effects undone.
	for at in [0, 1, 3]:
		var r = Owner.new()
		var out = r.execute("op", "multi_step_mutations",
			steps(), at, {"recovery_rule": "rollback"})
		check(not out["ok"] and out["surfaced"]
			and r.state().is_empty(),
			"rollback at %d" % at)
		check(out["persisted"].is_empty(), "rollback persisted")

	# Forward-repair completes forward; leave-standing
	# keeps exactly the sub-effects before the point.
	var fwd = Owner.new()
	var fout = fwd.execute("op", "multi_step_mutations",
		steps(), 1, {"recovery_rule": "forward_repair"})
	check(fwd.state() == {"a": 1, "b": 2, "c": 3}
		and fout["persisted"].size() == 3, "forward repair")
	var leave = Owner.new()
	var lout = leave.execute("op", "multi_step_mutations",
		steps(), 2, {"recovery_rule": "leave_standing"})
	check(leave.state() == {"a": 1, "b": 2}
		and lout["persisted"] == ["a", "b"], "leave standing")

	# Unrowed surface and unpicked recovery rule refused.
	check(not rec.execute("op", "bogus", steps(), -1,
		{"recovery_rule": "rollback"})["ok"], "unrowed refused")
	check(not rec.execute("op", "tick_operations", steps(),
		-1, {})["ok"], "unpicked rule refused")

	# Idempotent retry never double-applies; retry bound
	# detects loops.
	var idem = Owner.new()
	var opts := {"recovery_rule": "rollback",
		"idempotence_key": "k1", "retry_bound": 3}
	check(idem.execute("op", "tick_operations", steps(),
		-1, opts)["ok"], "first apply")
	var again = idem.execute("op", "tick_operations",
		[{"key": "a", "value": 99}], -1, opts)
	check(again["ok"] and again["already_applied"]
		and idem.state()["a"] == 1, "idempotent retry")
	var loop = Owner.new()
	var lopts := {"recovery_rule": "rollback",
		"idempotence_key": "k2", "retry_bound": 2}
	loop.execute("op", "tick_operations", steps(), 0, lopts)
	loop.execute("op", "tick_operations", steps(), 0, lopts)
	var third = loop.execute("op", "tick_operations",
		steps(), 0, lopts)
	check(not third["ok"]
		and String(third["detail"]).contains("bound"),
		"retry bound loop detection")

	# Silent swallow only with justification; unjustified
	# failure surfaces. Reporting reports its own failure.
	var sw = Owner.new()
	var sout = sw.execute("op", "tick_operations", steps(), 0,
		{"recovery_rule": "rollback",
			"swallow_justification": "known benign probe"})
	check(sout["swallowed"] and sw.swallowed().size() == 1
		and sw.failures().is_empty(), "justified swallow")
	var meta = sw.report_failure("op2", true)
	check(meta["surfaced"] and meta["channel"] == "meta",
		"reporting own failure")

	# Degraded mode needs bounds and exit; exit only on
	# its condition.
	var deg = Owner.new()
	var dout = deg.execute("op", "mode_transitions", steps(),
		1, {"recovery_rule": "leave_standing",
			"degraded_mode": "read_only",
			"degraded_bounds": "no mutation",
			"degraded_exit": "mode restored"})
	check(dout["degraded_mode"] == "read_only", "degraded entered")
	check(not deg.exit_degraded("read_only", false)["ok"],
		"degraded exit condition")
	check(deg.exit_degraded("read_only", true)["ok"],
		"degraded exit")
	check(not Owner.new().execute("op", "mode_transitions",
		steps(), 1, {"recovery_rule": "leave_standing",
			"degraded_mode": "x"})["ok"],
		"unbounded degraded refused")

	# Corruption detected at load, refused, never
	# half-loaded; clean load is the negative control.
	var data := {"a": 1, "b": 2}
	var good = Owner.new()
	check(good.load_checked(data, Owner.checksum(data))["ok"],
		"clean load")
	var bad = Owner.new()
	var bout = bad.load_checked(data, Owner.checksum(data) + 1)
	check(not bout["ok"] and bout["refused"]
		and not bout["half_loaded"] and bad.state().is_empty()
		and bad.failures().size() == 1, "corruption refused")

	# Persistence: failure/recovery state survives;
	# forged surface, unjustified swallow and unbounded
	# degraded mode refused on deserialize.
	var back = Owner.deserialize(sw.serialize())
	check(back["ok"]
		and back["record"].swallowed().size() == 1,
		"roundtrip swallow")
	var forged = sw.serialize()
	forged["swallowed"][0]["justification"] = ""
	check(not Owner.deserialize(forged)["ok"],
		"forged swallow refused")
	var forged2 = deg.serialize()
	forged2["degraded"] = {"x": {"bounds": "",
		"exit_condition": ""}}
	check(not Owner.deserialize(forged2)["ok"],
		"forged degraded refused")

	print("verify_prompt_1_11_gate: %s fails=%d census=%d impossible=%d PARTIAL VERIFY-47.15-1-11-failure template 70.42" % [
		"PASS" if fails == 0 else "FAIL", fails, rows.size(),
		impossible])
	quit(1 if fails else 0)
