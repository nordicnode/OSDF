class_name JobIdentity
extends RefCounted
## Prompt 18.8 sole owner: job identity through merge, split,
## worker change and slot reuse.
## Exact evidence: genuine ref 26-job-list and fresh real-DF
## 200x75 jobs capture viewed decent-sized. They pin repeated
## identical labels, Inactive/worker/target columns and footer
## verbs only; no merge/split/slot-reuse identity behaviour is
## observable there. Every ruling below is therefore candidate
## interim, project-chosen and non-classic behind
## VRF-18.8-job-identity. Cites 18.6 stale feedback, 20.14
## stable IDs/tombstones and 8.11 selector transitions; creates
## no rival identity, name or reference register.
const StaleRowActionsOwner = preload("res://scripts/stale_row_actions.gd")
const VRF := "VRF-18.8-job-identity"
const ACTIONS := ["cancel", "suspend", "zoom", "confirmation"]
const FATE_TUPLE := {
	"rename": "job ID persists; worker label renders live by worker ID, never by name",
	"merge": "earliest stable job ID survives; merged-away IDs tombstone with successor recorded for history, stale actions never follow successor",
	"split": "original stable ID keeps first product; split product mints a fresh ID and is not the original for stale actions",
	"transform": "job ID persists only when the same job record transforms; a replacement job mints a fresh ID and predecessor tombstones",
	"death_or_destruction": "worker death leaves job ID live and unassigned; job destruction tombstones its ID",
	"culling": "culled job ID stays tombstoned and is never reused; references render historical fate only",
}
const HAZARD_ROWS := [
	{"hazard": "name-keyed grouping", "ruling": "repaired interim", "rule": "identical labels never merge or retarget identity; grouping key is stable job ID"},
	{"hazard": "silent retargeting", "ruling": "repaired interim", "rule": "stale action refuses through 18.6 and affects neither successor nor merged survivor"},
	{"hazard": "re-minted lookalike", "ruling": "repaired interim", "rule": "same row and label with a different ID/generation is a different job"},
]

static func stamp(job: Dictionary) -> Dictionary:
	if int(job.get("generation", 0)) <= 0:
		job["generation"] = 1
	if str(job.get("identity_state", "")).is_empty():
		job["identity_state"] = "live"
	return job

static func action_token(job: Dictionary, row: int = -1, label: String = "") -> Dictionary:
	stamp(job)
	# Row/label are diagnostic fixture surface only, never keys.
	return {"job_id": int(job.get("id", 0)),
		"generation": int(job.get("generation", 1)),
		"row": row, "label": label}

static func _find(jobs: Array, job_id: int) -> Dictionary:
	for j in jobs:
		if j is Dictionary and int(j.get("id", 0)) == job_id:
			return j
	return {}

static func tombstone(tombstones: Dictionary, job: Dictionary,
		fate: String, successor_id: int = 0) -> Dictionary:
	var out := tombstones.duplicate(true)
	var jid := int(job.get("id", 0))
	if jid > 0:
		out[str(jid)] = {"job_id": jid,
			"generation": int(job.get("generation", 1)),
			"fate": fate, "successor_id": successor_id,
			"label": str(job.get("label", job.get("type", "")))}
	return out

static func resolve_action(token: Dictionary, jobs: Array,
		tombstones: Dictionary, action: String,
		entitled: bool = true) -> Dictionary:
	var jid := int(token.get("job_id", 0))
	var gen := int(token.get("generation", 0))
	var base := {"outcome": "refuse_refresh", "acted_id": 0,
		"target_id": jid, "action": action,
		"selector": "keeps place, clamped (8.11/18.6)"}
	if action not in ACTIONS or jid <= 0:
		base["class"] = "removed"
		base["feedback"] = StaleRowActionsOwner.feedback("jobs", action, "removed", entitled)
		return base
	if tombstones.has(str(jid)):
		var fate := str(tombstones[str(jid)].get("fate", "removed"))
		var cls := "cancelled_elsewhere" if fate in ["cancelled", "merged"] else "removed"
		if fate == "completed":
			cls = "completed"
		base["class"] = cls
		base["fate"] = fate
		base["feedback"] = StaleRowActionsOwner.feedback("jobs", action, cls, entitled)
		return base
	var job := _find(jobs, jid)
	if job.is_empty() or int(job.get("generation", 1)) != gen:
		base["class"] = "removed"
		base["feedback"] = StaleRowActionsOwner.feedback("jobs", action, "removed", entitled)
		return base
	if bool(job.get("done", false)) or bool(job.get("cancelled", false)):
		var cls2 := "completed" if bool(job.get("done", false)) else "cancelled_elsewhere"
		base["class"] = cls2
		base["feedback"] = StaleRowActionsOwner.feedback("jobs", action, cls2, entitled)
		return base
	return {"outcome": "act", "acted_id": jid, "target_id": jid,
		"action": action, "class": "", "feedback": "",
		"selector": "unchanged"}

static func merge_jobs(jobs: Array, tombstones: Dictionary,
		job_ids: Array) -> Dictionary:
	var ids: Array[int] = []
	for v in job_ids:
		var jid := int(v)
		if jid > 0 and jid not in ids and not _find(jobs, jid).is_empty() \
				and not tombstones.has(str(jid)):
			ids.append(jid)
	ids.sort()
	if ids.size() < 2:
		return {"ok": false, "reason": "merge_needs_two_live_jobs",
			"jobs": jobs, "tombstones": tombstones}
	var survivor := _find(jobs, ids[0])
	stamp(survivor)
	var required := 0
	var progress := 0
	var worker := int(survivor.get("assigned_id", 0))
	for jid in ids:
		var j := _find(jobs, jid)
		required += maxi(0, int(j.get("required", 0)))
		progress += maxi(0, int(j.get("progress", 0)))
		if worker <= 0:
			worker = int(j.get("assigned_id", 0))
	survivor["required"] = required
	survivor["progress"] = mini(progress, required)
	survivor["assigned_id"] = worker
	survivor["merged_from_ids"] = ids.slice(1)
	var out_jobs: Array = []
	var out_tombs := tombstones.duplicate(true)
	for j in jobs:
		var jid := int(j.get("id", 0))
		if jid in ids and jid != ids[0]:
			out_tombs = tombstone(out_tombs, j, "merged", ids[0])
		else:
			out_jobs.append(j)
	return {"ok": true, "survivor_id": ids[0],
		"tombstoned_ids": ids.slice(1), "jobs": out_jobs,
		"tombstones": out_tombs,
		"progress_credit_id": ids[0], "worker_id": worker}

static func split_job(jobs: Array, tombstones: Dictionary,
		job_id: int, next_job_id: int, split_required: int) -> Dictionary:
	var job := _find(jobs, job_id)
	if job.is_empty() or tombstones.has(str(job_id)) or next_job_id <= 0 \
			or next_job_id == job_id or tombstones.has(str(next_job_id)) \
			or not _find(jobs, next_job_id).is_empty():
		return {"ok": false, "reason": "split_identity_refused",
			"jobs": jobs, "tombstones": tombstones}
	var required := int(job.get("required", 0))
	if split_required <= 0 or split_required >= required:
		return {"ok": false, "reason": "split_amount_refused",
			"jobs": jobs, "tombstones": tombstones}
	stamp(job)
	var product: Dictionary = job.duplicate(true)
	job["required"] = required - split_required
	job["progress"] = mini(int(job.get("progress", 0)), int(job["required"]))
	product["id"] = next_job_id
	product["generation"] = 1
	product["identity_state"] = "live"
	product["required"] = split_required
	product["progress"] = 0
	product["assigned_id"] = 0
	product["split_from_id"] = job_id
	product.erase("merged_from_ids")
	var out_jobs: Array = []
	for j in jobs:
		out_jobs.append(j)
		if int(j.get("id", 0)) == job_id:
			out_jobs.append(product)
	return {"ok": true, "original_id": job_id,
		"product_id": next_job_id, "jobs": out_jobs,
		"tombstones": tombstones.duplicate(true),
		"progress_credit_id": job_id,
		"worker_id": int(job.get("assigned_id", 0))}

static func worker_transition(job: Dictionary, worker: Dictionary,
		event: String, replacement: Dictionary = {}) -> Dictionary:
	stamp(job)
	var jid := int(job.get("id", 0))
	var wid := int(worker.get("id", 0))
	var assigned := int(job.get("assigned_id", 0))
	var out := {"job_id": jid, "job_persists": true,
		"assigned_id": assigned, "worker_render": "live",
		"zoom_worker_id": 0, "zoom_refused": true}
	match event:
		"renamed", "transformed":
			if wid > 0 and wid == assigned:
				out["worker_label"] = str(worker.get("name", ""))
				out["zoom_worker_id"] = wid
				out["zoom_refused"] = false
		"died", "left":
			if wid == assigned:
				job["assigned_id"] = 0
				out["assigned_id"] = 0
			out["worker_render"] = "dangling_cleared"
		"replaced":
			var rid := int(replacement.get("id", 0))
			if rid > 0 and bool(replacement.get("alive", true)):
				job["assigned_id"] = rid
				out["assigned_id"] = rid
				out["worker_label"] = str(replacement.get("name", ""))
				out["zoom_worker_id"] = rid
				out["zoom_refused"] = false
		_:
			out["job_persists"] = false
			out["reason"] = "unknown_worker_event"
	return out

static func reference_resolve(ref_id: int, jobs: Array,
		tombstones: Dictionary) -> Dictionary:
	var job := _find(jobs, ref_id)
	if not job.is_empty():
		return {"state": "live", "job_id": ref_id,
			"successor_id": 0, "actionable": true}
	if tombstones.has(str(ref_id)):
		var t: Dictionary = tombstones[str(ref_id)]
		return {"state": "tombstoned", "job_id": ref_id,
			"fate": str(t.get("fate", "removed")),
			"successor_id": int(t.get("successor_id", 0)),
			"actionable": false}
	return {"state": "dangling", "job_id": ref_id,
		"successor_id": 0, "actionable": false}

static func assertable_surface(jobs: Array, tombstones: Dictionary,
		last_action: Dictionary = {}) -> Dictionary:
	var live: Array[int] = []
	for j in jobs:
		if j is Dictionary:
			live.append(int(j.get("id", 0)))
	live.sort()
	var dead: Array[int] = []
	for k in tombstones.keys():
		dead.append(int(k))
	dead.sort()
	return {"live_job_ids": live, "tombstoned_job_ids": dead,
		"last_action_target_id": int(last_action.get("target_id", 0)),
		"last_action_acted_id": int(last_action.get("acted_id", 0)),
		"fate_tuple": FATE_TUPLE.duplicate(true)}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	for k in ["rename", "merge", "split", "transform",
			"death_or_destruction", "culling"]:
		if not FATE_TUPLE.has(k):
			errs.append("fate tuple " + k)
	if HAZARD_ROWS.size() != 3:
		errs.append("hazard rows")
	for r in HAZARD_ROWS:
		if str(r.get("ruling", "")) != "repaired interim":
			errs.append("hazard ruling")
	return errs
