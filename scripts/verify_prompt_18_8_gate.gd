extends SceneTree
## Prompt 18.8 gate PARTIAL. Fixture-only staged dictionaries
## (6.14 contract cited): no play world, save, gamelog, legends
## or records touched; cleanup asserted at end. Negative surface:
## successor state unchanged and hidden worker identity absent.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_identity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Cancel predecessor, replacement same row + identical label,
	# replay stale cancel/suspend/zoom/confirmation: no effect.
	var old := {"id": 41, "type": "plant", "label": "Plant Seeds",
		"generation": 1, "assigned_id": 7, "progress": 2, "required": 5}
	var token: Dictionary = O.action_token(old, 3, "Plant Seeds")
	var tombs: Dictionary = O.tombstone({}, old, "cancelled")
	var successor := {"id": 42, "type": "plant", "label": "Plant Seeds",
		"generation": 1, "assigned_id": 8, "progress": 0,
		"required": 5, "suspended": false}
	var jobs: Array = [successor]
	var before: Dictionary = successor.duplicate(true)
	for action in ["cancel", "suspend", "zoom", "confirmation"]:
		var r: Dictionary = O.resolve_action(token, jobs, tombs, action)
		if r["outcome"] != "refuse_refresh" or int(r["acted_id"]) != 0 \
				or int(r["target_id"]) != 41:
			fails += 1; print("stale replay ", action, r)
	if successor != before:
		fails += 1; print("successor changed ", successor)
	# Generation guard: same ID lookalike, wrong generation.
	var gen_token := {"job_id": 42, "generation": 99, "row": 3}
	if O.resolve_action(gen_token, jobs, tombs, "cancel")["outcome"] != "refuse_refresh":
		fails += 1; print("generation guard")
	# Merge stacked jobs: earliest ID survives, others tombstone,
	# progress/worker follow survivor, stale merged action refuses.
	var a := {"id": 50, "label": "Plant Seeds", "generation": 1,
		"assigned_id": 0, "progress": 2, "required": 5}
	var b := {"id": 51, "label": "Plant Seeds", "generation": 1,
		"assigned_id": 9, "progress": 4, "required": 5}
	var b_token: Dictionary = O.action_token(b, 4, "Plant Seeds")
	var merged: Dictionary = O.merge_jobs([b, a], {}, [51, 50])
	if not bool(merged.get("ok", false)) or int(merged["survivor_id"]) != 50 \
			or merged["tombstoned_ids"] != [51] \
			or int(merged["progress_credit_id"]) != 50 \
			or int(merged["worker_id"]) != 9:
		fails += 1; print("merge fate ", merged)
	var mjobs: Array = merged["jobs"]
	if mjobs.size() != 1 or int(mjobs[0]["required"]) != 10 \
			or int(mjobs[0]["progress"]) != 6:
		fails += 1; print("merge totals ", mjobs)
	var mr: Dictionary = O.resolve_action(b_token, mjobs, merged["tombstones"], "cancel")
	if mr["outcome"] != "refuse_refresh" or int(mjobs[0]["progress"]) != 6:
		fails += 1; print("merged stale retarget ", mr)
	var ref: Dictionary = O.reference_resolve(51, mjobs, merged["tombstones"])
	if ref["state"] != "tombstoned" or int(ref["successor_id"]) != 50 \
			or bool(ref["actionable"]):
		fails += 1; print("merged reference ", ref)
	# Split: original keeps ID/progress/worker, product fresh ID,
	# product is not original for stale-action purposes.
	var split: Dictionary = O.split_job(mjobs, merged["tombstones"], 50, 52, 4)
	if not bool(split.get("ok", false)) or int(split["original_id"]) != 50 \
			or int(split["product_id"]) != 52:
		fails += 1; print("split fate ", split)
	var sjobs: Array = split["jobs"]
	if sjobs.size() != 2 or int(sjobs[0]["required"]) != 6 \
			or int(sjobs[0]["progress"]) != 6 \
			or int(sjobs[1]["required"]) != 4 \
			or int(sjobs[1]["progress"]) != 0 \
			or int(sjobs[1]["assigned_id"]) != 0:
		fails += 1; print("split totals ", sjobs)
	var orig_token := {"job_id": 50, "generation": 1, "row": 0}
	var sr: Dictionary = O.resolve_action(orig_token, sjobs, split["tombstones"], "suspend")
	if sr["outcome"] != "act" or int(sr["acted_id"]) != 50:
		fails += 1; print("split original action ", sr)
	# Worker death/rename/transform/leave/replace: job ID persists,
	# zoom only to same live worker ID, never namesake.
	var job := {"id": 60, "generation": 1, "assigned_id": 7}
	var worker := {"id": 7, "name": "Hidden Worker", "alive": true}
	var renamed: Dictionary = O.worker_transition(job, {"id": 7, "name": "Renamed", "alive": true}, "renamed")
	if int(renamed["job_id"]) != 60 or int(renamed["zoom_worker_id"]) != 7:
		fails += 1; print("rename ", renamed)
	var namesake: Dictionary = O.worker_transition(job, {"id": 99, "name": "Renamed", "alive": true}, "renamed")
	if int(namesake["zoom_worker_id"]) != 0:
		fails += 1; print("namesake zoom ", namesake)
	var died: Dictionary = O.worker_transition(job, worker, "died")
	if not bool(died["job_persists"]) or int(job["assigned_id"]) != 0 \
			or int(died["zoom_worker_id"]) != 0:
		fails += 1; print("worker death ", died)
	job["assigned_id"] = 7
	var replaced: Dictionary = O.worker_transition(job, worker, "replaced",
		{"id": 10, "name": "Replacement", "alive": true})
	if int(replaced["assigned_id"]) != 10 or int(replaced["job_id"]) != 60:
		fails += 1; print("worker replace ", replaced)
	# Assertable surface + save-shaped tombstone round-trip.
	var surface: Dictionary = O.assertable_surface(sjobs, split["tombstones"], mr)
	if surface["live_job_ids"] != [50, 52] \
			or surface["tombstoned_job_ids"] != [51] \
			or int(surface["last_action_target_id"]) != 51:
		fails += 1; print("surface ", surface)
	var encoded := JSON.stringify(split["tombstones"])
	var decoded: Dictionary = JSON.parse_string(encoded)
	var after_load: Dictionary = O.resolve_action(b_token, sjobs, decoded, "cancel")
	if after_load["outcome"] != "refuse_refresh":
		fails += 1; print("reload stale ", after_load)
	# Negative: hidden worker identity never in surface/feedback.
	if "Hidden Worker" in JSON.stringify(surface) \
			or "Hidden Worker" in str(mr.get("feedback", "")):
		fails += 1; print("hidden worker leak")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VRF-18.8-job-identity") != 1:
		fails += 1; print("register count")
	# Cleanup: fixture dictionaries only, nothing staged remains.
	jobs.clear(); mjobs.clear(); sjobs.clear(); tombs.clear()
	if not jobs.is_empty() or not sjobs.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_8_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
