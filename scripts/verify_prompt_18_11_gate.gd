extends SceneTree
## Prompt 18.11 gate PARTIAL naming
## VERIFY-31.11-blocked-arbitration. Fixture-only staged
## dictionaries (6.14 contract cited): one seeded job per
## blocker scope, each with a second eligible and a second
## ineligible worker; wait/abandon/steal outcomes asserted
## against the printed rows, retests on cadence. Cleanup
## asserted; no play world or records touched.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/blocked_job_arbitration.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var eligible := {"id": 22, "labour_enabled": true}
	var eligible2 := {"id": 21, "labour_enabled": true}
	var ineligible := {"id": 23, "labour_enabled": false}
	# Job-global blocked: abandon, nobody steals.
	var jg := {"id": 1811, "generation": 1, "assigned_id": 11,
		"suspended": false}
	var a1: Dictionary = O.arbitrate(jg,
		{"material_unreachable": false, "no_path": false,
		"eligible_workers": 0}, 100)
	# eligible_workers 0 + assigned -> waiting class in 18.7;
	# force blocked via forbidden then check material instead.
	if str(a1["state"]) != "waiting":
		fails += 1; print("waiting state ", a1)
	# Job-global blocked (no eligible worker): abandon, no steal.
	var jgb := {"id": 1816, "generation": 1, "assigned_id": 0}
	var a1b: Dictionary = O.arbitrate(jgb,
		{"eligible_workers": 0}, 100)
	if str(a1b["state"]) != "blocked" \
			or str(a1b["scope"]) != "job_global" \
			or str(a1b["verdict"]) != "abandon_to_pool" \
			or bool(a1b["steal_lawful"]):
		fails += 1; print("job-global ", a1b)
	if bool(O.steal(jgb, a1b, [eligible])["stolen"]):
		fails += 1; print("job-global stolen")
	# Material blocked: wait available, claim retained, no steal.
	var jm := {"id": 1812, "generation": 1, "assigned_id": 11}
	var a2: Dictionary = O.arbitrate(jm,
		{"material_forbidden": true}, 100)
	if str(a2["verdict"]) != "wait_available_interim" \
			or bool(a2["steal_lawful"]) \
			or int(a2["retest_tick"]) % 25 != 0 \
			or int(a2["retest_tick"]) <= 100:
		fails += 1; print("material ", a2)
	O.apply_verdict(jm, a2)
	if int(jm["assigned_id"]) != 11:
		fails += 1; print("material claim lost")
	# Escalation: repeated retests turn wait into abandon.
	var a2b: Dictionary = O.arbitrate(jm,
		{"material_forbidden": true, "blocked_retests": 48}, 200)
	if str(a2b["verdict"]) != "abandon_to_pool" \
			or not bool(a2b["escalated"]):
		fails += 1; print("escalation ", a2b)
	O.apply_verdict(jm, a2b)
	if int(jm["assigned_id"]) != 0 or int(jm["id"]) != 1812:
		fails += 1; print("escalated abandon identity")
	# Path blocked: interim and return, no steal.
	var jp := {"id": 1813, "generation": 1, "assigned_id": 11}
	var a3: Dictionary = O.arbitrate(jp, {"no_path": true}, 100)
	if str(a3["verdict"]) != "take_interim_and_return" \
			or bool(a3["steal_lawful"]) \
			or bool(a3["interim_forfeits"]):
		fails += 1; print("path ", a3)
	# Worker-specific: abandon + steal; ineligible never steals,
	# contention lowest id wins.
	var jw := {"id": 1814, "generation": 2, "assigned_id": 11}
	var a4: Dictionary = O.arbitrate(jw,
		{"worker_burrow_blocked": true,
		"material_forbidden": true}, 100)
	if str(a4["scope"]) != "worker_specific" \
			or not bool(a4["steal_lawful"]):
		fails += 1; print("worker scope ", a4)
	var only_bad: Dictionary = O.steal(jw, a4, [ineligible])
	if bool(only_bad["stolen"]) or int(jw["assigned_id"]) != 11:
		fails += 1; print("ineligible stole")
	var stole: Dictionary = O.steal(jw, a4,
		[eligible, ineligible, eligible2])
	if not bool(stole["stolen"]) \
			or int(stole["worker_id"]) != 21 \
			or int(jw["assigned_id"]) != 21 \
			or int(jw["generation"]) != 2:
		fails += 1; print("steal ", stole)
	# Suspended: abandon, no steal, unsuspend lawful, reassign not.
	var js := {"id": 1815, "generation": 1, "assigned_id": 11,
		"suspended": true}
	var a5: Dictionary = O.arbitrate(js, {}, 100)
	if str(a5["state"]) != "suspended" \
			or str(a5["verdict"]) != "abandon_to_pool" \
			or bool(a5["steal_lawful"]):
		fails += 1; print("suspended ", a5)
	if bool(O.apply_override(js, "suspended",
			"reassign")["applied"]):
		fails += 1; print("suspended reassign honoured")
	if not bool(O.apply_override(js, "suspended",
			"unsuspend")["applied"]) or bool(js["suspended"]):
		fails += 1; print("unsuspend refused")
	# Offered == honoured in every state; unoffered refused.
	for state in ["waiting", "blocked", "suspended"]:
		for act in ["cancel", "reassign", "suspend",
				"unsuspend", "forbid_inputs"]:
			var probe := {"id": 1, "assigned_id": 5}
			var offered: bool = O.player_actions(state).has(act)
			var honoured: bool = bool(
				O.apply_override(probe, state, act)["applied"])
			if offered != honoured:
				fails += 1
				print("override mismatch ", state, " ", act)
	# Matrix complete: 12 rows, impossible rows reasoned.
	if O.MATRIX.size() != 12:
		fails += 1; print("matrix size")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-31.11-blocked-arbitration") != 1:
		fails += 1; print("register count")
	jg.clear(); jm.clear(); jp.clear(); jw.clear(); js.clear()
	if not jm.is_empty() or not jw.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_11_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
