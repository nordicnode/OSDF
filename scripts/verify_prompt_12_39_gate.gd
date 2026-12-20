extends SceneTree
## Prompt 12.39 gate. PASS PARTIAL only:
## VERIFY-29.10-cancellation-learning open.
const Owner := preload("res://scripts/cancellation_communication.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 30, "census 6 rows + 24 reports")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["cancel_job_dd"], "CANCEL_JOB pin")
	check(not Owner.GENUINE["cancel_job_pause"], "no pause")
	check(Owner.GENUINE["dig_cancel_pause_recenter"], "dig cancel pin")
	check(Owner.GENUINE["line_form_pinned"], "line form capture 16")
	check(Owner.GENUINE["serial_repeats_fire"], "x395 repeats fire genuine")
	check(not Owner.GENUINE["shared_learning_evidenced"], "learning interim")
	check(not Owner.GENUINE["suppression_evidenced"], "suppression repaired ruling")
	for c in Owner.CLASSES:
		var r := Owner.row(c)
		check(r["ok"], "row " + c)
		for k in ["source", "channel", "range", "occlusion",
				"eligible", "delay", "failure", "ceiling",
				"sharing"]:
			check(r.has(k), "tuple " + c + " " + k)
		check(r["sharing"].contains("faithful candidate"),
			"faithful candidate printed " + c)
		check(Owner.report(c, "within_ceiling", false, false)["verdict"]
			== "fire_named_reason", "first reports " + c)
		check(Owner.report(c, "past_ceiling", false, false)["verdict"]
			== "fire_vague_reason", "undiscovered vague " + c)
		check(Owner.report(c, "past_ceiling", false, false)["reason_form"]
			== Owner.VAGUE[c], "vague form " + c)
		check(Owner.report(c, "within_ceiling", true, false)["verdict"]
			== "suppress_identical_informed", "informed suppresses " + c)
		check(Owner.report(c, "within_ceiling", true, true)["verdict"]
			== "fire_changed_reason", "changed re-reports " + c)
	# Check leg: three dwarves, one unreachable job. First
	# reports, informed second suppressed, uninformed third
	# reports own line (no silent inheritance).
	var s := Owner.sequence("unreachable_target",
		[false, true, false], "within_ceiling")
	check(s["verdicts"] == ["fire_named_reason",
		"suppress_identical_informed", "fire_named_reason"],
		"three-dwarf sequence")
	# Undiscovered blocker leg: every line vague, none names it.
	var u := Owner.sequence("unreachable_target",
		[false, false], "past_ceiling")
	check(u["verdicts"] == ["fire_vague_reason",
		"fire_vague_reason"], "undiscovered blocker vague")
	check(not Owner.row("bogus")["ok"], "unknown class refused")
	check(not Owner.report("bogus", "within_ceiling", false, false)["ok"],
		"unknown report class refused")
	check(not Owner.report("unreachable_target", "omniscient",
		false, false)["ok"], "omniscient knowledge refused")
	check(not Owner.sequence("bogus", [false], "within_ceiling")["ok"],
		"unknown sequence class refused")
	if fails == 0:
		print("verify_prompt_12_39_gate PASS PARTIAL census=30 VERIFY-29.10-cancellation-learning open")
		quit(0)
	else:
		print("verify_prompt_12_39_gate FAIL count=", fails)
		quit(1)
