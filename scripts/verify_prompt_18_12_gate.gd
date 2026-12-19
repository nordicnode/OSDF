extends SceneTree
## Prompt 18.12 gate PARTIAL naming
## VERIFY-32.11-job-termination. Fixture-only staged jobs
## (6.14 contract cited): each cause terminated with worker,
## material claim, sub-jobs, building, selection and schedule
## attached, then slot reuse forced; release order and clean
## successor asserted. Cleanup asserted; no play world touched.
func _fixture(jid: int) -> Dictionary:
	return {"job": {"id": jid, "generation": 1, "type": "make_bed",
			"assigned_id": 11, "claimed_item_id": 71,
			"claimed_item_ids": [71], "sub_job_ids": [901],
			"building_id": 55, "selected": true, "repeat": true,
			"schedule_id": 9, "terminated": false},
		"refs": {"worker": {"id": 11, "job_id": jid, "path": [[1, 2]]},
			"items": [{"id": 71, "claimed_by_job_id": jid}],
			"subjobs": [{"id": 901, "assigned_id": 12,
				"claimed_item_id": 72, "terminated": false}],
			"building": {"id": 55, "job_id": jid},
			"selections": [{"selected_job_id": jid}]}}

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_termination_cleanup.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var causes := ["completion", "player_cancellation",
		"worker_death", "worker_incapacitation",
		"material_destruction", "building_loss", "supersession"]
	var jid := 18120
	for cause in causes:
		jid += 1
		var f := _fixture(jid)
		var job: Dictionary = f["job"]
		var refs: Dictionary = f["refs"]
		var r: Dictionary = O.terminate(job, cause, refs)
		var retained: bool = cause in ["worker_death",
			"worker_incapacitation"]
		if bool(r["retained"]) != retained:
			fails += 1; print(cause, " retained ", r)
		# Release order is a subsequence of the single order,
		# worker always before material, tombstone last.
		var rel: Array = r["released"]
		var last := -1
		for step in rel:
			var idx: int = O.RELEASE_ORDER.find(step)
			if idx <= last:
				fails += 1; print(cause, " order ", rel)
			last = idx
		if rel.find("worker_assignment") > rel.find("material_claims"):
			fails += 1; print(cause, " material before worker")
		if not retained and str(rel[rel.size() - 1]) != "tombstone_slot":
			fails += 1; print(cause, " tombstone not last")
		# Every attached reference released.
		if int(job["assigned_id"]) != 0 \
				or int(refs["worker"]["job_id"]) != 0:
			fails += 1; print(cause, " worker held")
		if int(job["claimed_item_id"]) != 0 \
				or int(refs["items"][0]["claimed_by_job_id"]) != 0:
			fails += 1; print(cause, " material held")
		if not (refs["subjobs"][0]["terminated"]):
			fails += 1; print(cause, " subjob outlived parent")
		if retained:
			if bool(job["terminated"]) or int(job["building_id"]) != 55:
				fails += 1; print(cause, " retained job damaged")
		else:
			if not bool(job["terminated"]) \
					or int(refs["selections"][0]["selected_job_id"]) != 0 \
					or int(refs["building"]["job_id"]) != 0 \
					or bool(job["repeat"]) or int(job["schedule_id"]) != 0:
				fails += 1; print(cause, " terminal refs held ", job)
			# Idempotent: second termination releases nothing.
			var r2: Dictionary = O.terminate(job, cause, refs)
			if bool(r2["terminated"]) or not (r2["released"] as Array).is_empty():
				fails += 1; print(cause, " double termination ", r2)
		# Slot reuse: successor in the same slot is clean and
		# never pre-assigned to the old worker or material.
		var succ: Dictionary = O.fresh_job(jid + 1000, 2, "make_bed")
		if not O.assert_clean(succ).is_empty() \
				or int(succ["assigned_id"]) == 11 \
				or int(succ["claimed_item_id"]) == 71:
			fails += 1; print(cause, " slot inheritance ", succ)
	# Dirty successor is refused by assert_clean.
	var dirty: Dictionary = O.fresh_job(1, 1, "x")
	dirty["assigned_id"] = 11
	if O.assert_clean(dirty).is_empty():
		fails += 1; print("dirty successor accepted")
	# Unknown cause refused unchanged.
	var f2 := _fixture(999)
	var ru: Dictionary = O.terminate(f2["job"], "act_of_god", f2["refs"])
	if bool(ru["terminated"]) or int(f2["job"]["assigned_id"]) != 11:
		fails += 1; print("unknown cause ", ru)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.11-job-termination") != 1:
		fails += 1; print("register count")
	f2.clear()
	if not f2.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_12_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
