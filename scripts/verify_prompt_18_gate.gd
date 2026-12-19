extends SceneTree
## Prompt 18 gate PARTIAL VRF-18-verify-1..3 open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var O = load("res://scripts/jobs_list_shell.gd")
	if not O.validate().is_empty():
		fails += 1; lines.append("validate " + str(O.validate()))
	var sim = Simulation.new(180018)
	# Designating mining + a workshop job: both appear, claimed rows
	# carry workers.
	var mine: Dictionary = sim.queue_job("mine", 10, 10, sim.camera.z,
		{"source": "designation", "priority": 2})
	var shop: Dictionary = sim.queue_job("make_bed", 12, 12, sim.camera.z,
		{"building_id": 4242, "source": "workshop", "priority": 4})
	var dwarf: Dictionary = {}
	for c in sim.creatures:
		if str(c.get("species", "")) == "dwarf":
			dwarf = c; break
	if dwarf.is_empty():
		fails += 1; lines.append("no dwarf")
	else:
		mine["assigned_id"] = int(dwarf["id"])
		dwarf["job_id"] = int(mine["id"])
	var rows: Array[Dictionary] = O.rows(sim)
	var names: Array[String] = []
	var mine_row := {}
	var shop_row := {}
	var nojob := 0
	for r in rows:
		names.append(str(r["name"]))
		if bool(r["is_job"]) and int(r["job"]["id"]) == int(mine["id"]):
			mine_row = r
		if bool(r["is_job"]) and int(r["job"]["id"]) == int(shop["id"]):
			shop_row = r
		if not bool(r["is_job"]): nojob += 1
	if mine_row.is_empty() or shop_row.is_empty():
		fails += 1; lines.append("rows missing " + str(names))
	if int(mine_row.get("worker_id", 0)) != int(dwarf.get("id", -1)):
		fails += 1; lines.append("worker claim")
	if str(mine_row.get("source", "")) != "designation" \
			or int(mine_row.get("priority", 0)) != 2:
		fails += 1; lines.append("source/priority")
	if nojob <= 0:
		fails += 1; lines.append("no idle No Job rows")
	# Suspend: building job toggles, designation job refuses here.
	if not O.toggle_suspend(shop_row) or not bool(shop["suspended"]):
		fails += 1; lines.append("suspend building")
	if O.toggle_suspend(mine_row):
		fails += 1; lines.append("suspend non-building allowed")
	if not O.toggle_suspend(shop_row) or bool(shop["suspended"]):
		fails += 1; lines.append("unsuspend")
	# Zoom target is the job location.
	if O.zoom_target(shop_row) != Vector3i(12, 12, sim.camera.z):
		fails += 1; lines.append("zoom target")
	# Removal cancels cleanly: worker and claimed material freed,
	# cancelled job never executes (gone from active queue).
	var item := {"id": 987001, "claimed_by_job_id": int(mine["id"])}
	sim.items.append(item)
	sim.items_by_id[987001] = item
	mine["claimed_item_id"] = 987001
	if not sim.cancel_job_by_id(int(mine["id"]), "gate"):
		fails += 1; lines.append("cancel refused")
	if int(dwarf.get("job_id", -1)) != 0:
		fails += 1; lines.append("worker not freed")
	if int(item.get("claimed_by_job_id", -1)) != 0:
		fails += 1; lines.append("material not freed")
	for j in sim.get_active_jobs():
		if int(j["id"]) == int(mine["id"]):
			fails += 1; lines.append("cancelled still active")
	# Persistence round-trip: queue/claims/priority/suspension.
	shop["suspended"] = true
	var sim2 = Simulation.deserialize(sim.serialize())
	var found := {}
	for j in sim2.get_active_jobs():
		if int(j["id"]) == int(shop["id"]): found = j
	if found.is_empty() or not bool(found.get("suspended", false)) \
			or int(found.get("priority", 0)) != 4 \
			or str(found.get("source", "")) != "workshop":
		fails += 1; lines.append("persistence " + str(found))
	# Negative census: no search/sort tokens in owner.
	var src := FileAccess.get_file_as_string(
		"res://scripts/jobs_list_shell.gd")
	for tok in ["search_jobs", "sort_jobs", "work_orders_panel"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	# Register rows once each.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for vrf in ["VRF-18-verify-1", "VRF-18-verify-2", "VRF-18-verify-3"]:
		if reg.count("ID: " + vrf) != 1:
			fails += 1; lines.append("register " + vrf)
	print("PROMPT18_GATE %s fails=%d rows=%d nojob=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails, rows.size(), nojob])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
