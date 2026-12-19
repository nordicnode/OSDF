extends SceneTree
## Prompt 18.7 gate PARTIAL: staged forbidden-material and
## sealed-site jobs through owner surface only (6.14 fixture
## discipline: staged dicts, cleanup, negative assertion).
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/blocked_job_feedback.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Forbidden material: waiting -> blocked after confirm.
	var job := {"id": 1, "assigned_id": 0}
	var facts := {"material_forbidden": true, "eligible_workers": 3}
	var tr: Dictionary = {}
	tr = O.evaluate(job, facts, 0, tr)
	if str(tr["state"]) != "waiting":
		fails += 1; print("early blocked ", tr)
	for t in range(25, 200, 25):
		tr = O.evaluate(job, facts, t, tr)
	if str(tr["state"]) != "blocked" or str(tr["class"]) != "forbidden_item":
		fails += 1; print("not blocked ", tr)
	var form: Dictionary = O.row_form(job, facts)
	if str(form["marker"]) == "" or str(form["reason"]) != "material forbidden":
		fails += 1; print("row form ", form)
	# Ageing: no announcement before AGE, one at/after.
	var entry := {"job": job, "facts": facts, "tracker": tr,
		"entitled": true, "cause_key": "door1"}
	if not O.announcements_due([entry], O.AGE_TICKS - 25).is_empty():
		fails += 1; print("announced early")
	var due: Array = O.announcements_due([entry], O.AGE_TICKS + 200)
	if due.size() != 1 or int(due[0]["count"]) != 1:
		fails += 1; print("announce due ", due)
	if not O.announcements_due([entry], O.AGE_TICKS + 400).is_empty():
		fails += 1; print("re-announce spam")
	# Unforbid: return to waiting after clear hysteresis.
	facts = {"material_forbidden": false, "eligible_workers": 3}
	for t in range(2000, 2200, 25):
		tr = O.evaluate(job, facts, t, tr)
	if str(tr["state"]) != "waiting":
		fails += 1; print("no return to waiting ", tr)
	# Sealed site + entitlement: hidden material never named.
	var sealed := {"id": 2, "assigned_id": 0}
	var sfacts := {"no_path": true, "eligible_workers": 2}
	var sform: Dictionary = O.row_form(sealed, sfacts, false)
	if "adamantine" in str(sform["reason"]) or \
			str(sform["reason"]) != "site unavailable":
		fails += 1; print("entitlement leak ", sform)
	# Hysteresis: alternating retry facts never flip visible.
	var osc: Dictionary = {}
	for i in range(40):
		var f := {"material_unreachable": i % 2 == 0,
			"eligible_workers": 1}
		osc = O.evaluate({"id": 3}, f, i * 25, osc)
		if str(osc["state"]) == "blocked":
			fails += 1; print("oscillation flip ", i, osc)
			break
	# Suspended only by its acts, never announces.
	var sjob := {"id": 4, "suspended": true}
	var str_tr: Dictionary = O.evaluate(sjob, {}, 0, {})
	if str(str_tr["state"]) != "suspended":
		fails += 1; print("suspended state ", str_tr)
	var sentry := {"job": sjob, "facts": {}, "tracker": str_tr,
		"entitled": true, "cause_key": ""}
	if not O.announcements_due([sentry], 999999).is_empty():
		fails += 1; print("suspended announced")
	sjob["suspended"] = false
	str_tr = O.evaluate(sjob, {"eligible_workers": 1}, 25, str_tr)
	if str(str_tr["state"]) != "waiting":
		fails += 1; print("unsuspend ", str_tr)
	# Coalescing: many jobs, one cause, one signal with count.
	var entries: Array = []
	for i in range(5):
		var j := {"id": 10 + i}
		var t2: Dictionary = {"state": "blocked",
			"class": "no_path_to_site", "since": 0,
			"clear_since": -1, "announced_at": -1, "episode": 1}
		entries.append({"job": j, "facts": {}, "tracker": t2,
			"entitled": true, "cause_key": "locked_door"})
	var coal: Array = O.announcements_due(entries, O.AGE_TICKS)
	if coal.size() != 1 or int(coal[0]["count"]) != 5 or \
			(coal[0]["job_ids"] as Array).size() != 5:
		fails += 1; print("coalesce ", coal)
	# No eligible worker class; waiting differs (unmarked).
	if O.classify({"id": 5}, {"eligible_workers": 0}) != "no_eligible_worker":
		fails += 1; print("no worker class")
	if str(O.row_form({"id": 6}, {"eligible_workers": 2})["marker"]) != "":
		fails += 1; print("waiting marked")
	# Cleanup + register once + negative census.
	entries.clear(); due.clear(); coal.clear()
	if not entries.is_empty():
		fails += 1; print("cleanup")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-18.7-blocked-job-feedback") != 1:
		fails += 1; print("register count")
	print("verify_prompt_18_7_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
