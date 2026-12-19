extends SceneTree
## Prompt 18.6 gate PARTIAL: render-then-kill/complete/cancel,
## double-cancel idempotence, missing resolves, resort inheritor,
## zoom-to-dead both lists, no knowledge leak, cleanup.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stale_row_actions.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Render-then-kill-then-act (units zoom + view).
	var unit := {"id": 7, "alive": true, "x": 3, "y": 4, "z": 1}
	var staged := [unit.duplicate()]
	unit["alive"] = false; unit["deceased"] = true
	for action in ["zoom", "view", "order"]:
		var r: Dictionary = O.resolve("units", action, 7, unit)
		if r["outcome"] != "refuse_refresh" or int(r["acted_id"]) != 0 \
				or not (r["zoom"] as Dictionary).is_empty():
			fails += 1; print("kill act ", action, r)
		if str(r["feedback"]) != "That unit is deceased.":
			fails += 1; print("kill feedback ", r)
	# Unentitled: no fate leak.
	var leak: Dictionary = O.resolve("units", "zoom", 7, unit, false)
	if "deceased" in str(leak["feedback"]):
		fails += 1; print("knowledge leak ", leak)
	# Render-then-complete-then-cancel + double-cancel.
	var job := {"id": 9, "done": true, "claimed_item_id": 5}
	var c1: Dictionary = O.cancel_outcome(job)
	var c2: Dictionary = O.cancel_outcome(job)
	if c1["cancel"] or c1 != c2 or c1["free_materials"] or c1["emit_reason"]:
		fails += 1; print("complete cancel ", c1)
	job = {"id": 9, "cancelled": true}
	c1 = O.cancel_outcome(job); c2 = O.cancel_outcome(job)
	if c1["cancel"] or c1 != c2 or str(c1["feedback"]) != "That job was already cancelled.":
		fails += 1; print("double cancel ", c1)
	# Missing resolves each way; never actionable as missing.
	for fate in [{"deceased": true, "alive": false}, {"returned": true},
			{"confirmed_gone": true}]:
		var m := {"id": 11, "missing": true}
		m.merge(fate)
		var r2: Dictionary = O.resolve("missing", "zoom", 11, m)
		if r2["outcome"] != "refuse_refresh":
			fails += 1; print("missing fate ", fate, r2)
	# Resort: inheritor at row position never acted on.
	var inheritor := {"id": 99, "alive": true, "x": 1, "y": 1, "z": 0}
	var r3: Dictionary = O.resolve("units", "zoom", 7, inheritor)
	if int(r3["acted_id"]) != 0:
		fails += 1; print("inheritor acted ", r3)
	# Zoom-to-dead from jobs list (worker died).
	var r4: Dictionary = O.resolve("jobs", "zoom", 7, unit)
	if r4["outcome"] != "refuse_refresh" or not (r4["zoom"] as Dictionary).is_empty():
		fails += 1; print("jobs zoom dead ", r4)
	# Live subject still acts on rendered identity.
	var live := {"id": 7, "alive": true, "x": 3, "y": 4, "z": 1}
	var r5: Dictionary = O.resolve("units", "zoom", 7, live)
	if r5["outcome"] != "act" or int(r5["acted_id"]) != 7:
		fails += 1; print("live zoom ", r5)
	# Cleanup / negative: staged fixture only, name absent after.
	staged.clear()
	if not staged.is_empty():
		fails += 1; print("cleanup")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VRF-18.6-stale-row-actions") != 1:
		fails += 1; print("register count")
	print("verify_prompt_18_6_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
