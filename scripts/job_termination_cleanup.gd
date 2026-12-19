class_name JobTerminationCleanup
extends RefCounted
## Prompt 18.12 sole owner: job termination cleanup - claim
## release order and slot-reuse hygiene. Cites 18.8 identity,
## 18.6 stale-row actions, 15.10/16.12 selections and 20.21
## tombstones; restates none of them.
## Exact-DF check first: ref 26-job-list and the fresh real
## 200x75 jobs capture show live/Inactive rows only; no staged
## genuine 0.47.05 record pins claim release per termination
## cause or slot reuse. Every row below is candidate interim
## project-chosen non-classic behind
## VERIFY-32.11-job-termination. PARTIAL while open.
const VERIFY := "VERIFY-32.11-job-termination"
const IdentityOwner = preload("res://scripts/job_identity.gd")
const CLASSES := ["selections", "hauling_subjobs",
	"worker_assignment", "material_claims",
	"target_building", "schedule"]
## The single stated release order. Selections freeze first so
## no screen can act mid-cleanup (18.6); sub-jobs die before
## their parent; the worker detaches before material frees, so
## no rival job can claim material a worker still holds;
## building and schedule release next; tombstone/slot release
## is last, after every reference class is clean. Consumers
## cite this order and never re-derive it; iteration order of
## any container never decides it.
const RELEASE_ORDER := ["selections", "hauling_subjobs",
	"worker_assignment", "material_claims",
	"target_building", "schedule", "tombstone_slot"]
const HAZARDS := [
	{"hazard": "cancelled job keeps material claimed forever",
		"ruling": "repaired interim",
		"rule": "material_claims release is a named step in RELEASE_ORDER for every cause that held a claim"},
	{"hazard": "reused slot inherits assignments",
		"ruling": "repaired interim",
		"rule": "fresh_job mints a clean record; assert_clean refuses any inherited worker, claim, sub-job, selection or schedule"},
	{"hazard": "sub-jobs outlive their parent",
		"ruling": "repaired interim",
		"rule": "hauling_subjobs release precedes worker/material release; orphaned sub-jobs are tombstoned with the parent"},
]
## One row per termination cause. cleanup names every
## reference class or marks it not_applicable with a reason;
## no cause inherits another cause's cleanup by default.
## Worker death/incapacitation terminate the assignment, not
## the job (18.8: job ID live and unassigned); the job
## re-pools and is never tombstoned for those causes.
const CAUSES: Array[Dictionary] = [
	{"cause": "completion", "state_before": "active, worker performing final step",
		"trigger": "work amount reaches completion",
		"fate": "retained_completed_record", "performer": "job engine",
		"resurrection": "never; repeat production mints a fresh job ID",
		"observable": "row leaves [j]; worker shows next job or No Job; product remains",
		"cleanup": {"selections": "release", "hauling_subjobs": "release",
			"worker_assignment": "release", "material_claims": "release_consumed_or_dropped",
			"target_building": "release", "schedule": "release_or_remint_repeat"}},
	{"cause": "player_cancellation", "state_before": "queued or active",
		"trigger": "player cancels via [j]/[q] shared keys (17.1)",
		"fate": "tombstoned", "performer": "player action handler",
		"resurrection": "re-queue only as a fresh job ID; stale row never revives it (18.6)",
		"observable": "row leaves [j]; worker/material present unclaimed; cancellation surface cites 12.23",
		"cleanup": {"selections": "release", "hauling_subjobs": "release",
			"worker_assignment": "release", "material_claims": "release",
			"target_building": "release", "schedule": "release"}},
	{"cause": "worker_death", "state_before": "active, worker assigned",
		"trigger": "assigned worker dies",
		"fate": "job_retained_unassigned", "performer": "creature death handling",
		"resurrection": "not applicable; job never terminated, re-pools for a new worker",
		"observable": "row stays in [j] as Inactive; dead worker never shown assigned",
		"cleanup": {"selections": "not_applicable: job remains listed and selectable",
			"hauling_subjobs": "release_worker_held_only",
			"worker_assignment": "release", "material_claims": "release_carried_only",
			"target_building": "not_applicable: building target unchanged",
			"schedule": "not_applicable: schedule belongs to the retained job"}},
	{"cause": "worker_incapacitation", "state_before": "active, worker assigned",
		"trigger": "worker becomes unable to work (unconscious, rest, treatment)",
		"fate": "job_retained_unassigned", "performer": "creature state handling",
		"resurrection": "not applicable; job never terminated, re-pools",
		"observable": "row stays in [j] as Inactive until re-claimed",
		"cleanup": {"selections": "not_applicable: job remains listed and selectable",
			"hauling_subjobs": "release_worker_held_only",
			"worker_assignment": "release", "material_claims": "release_carried_only",
			"target_building": "not_applicable: building target unchanged",
			"schedule": "not_applicable: schedule belongs to the retained job"}},
	{"cause": "material_destruction", "state_before": "queued or active with claimed material",
		"trigger": "claimed material destroyed or consumed elsewhere",
		"fate": "tombstoned", "performer": "item destruction handling",
		"resurrection": "fresh job ID only if the order still stands; never the same ID",
		"observable": "row leaves [j]; cancellation surface cites 12.23/18.9 specificity",
		"cleanup": {"selections": "release", "hauling_subjobs": "release",
			"worker_assignment": "release", "material_claims": "release_destroyed_and_surviving",
			"target_building": "release", "schedule": "release"}},
	{"cause": "building_loss", "state_before": "queued or active targeting a building",
		"trigger": "target building deconstructed or destroyed",
		"fate": "tombstoned", "performer": "building removal handling",
		"resurrection": "fresh job ID only against a new building",
		"observable": "row leaves [j]; worker/material present unclaimed",
		"cleanup": {"selections": "release", "hauling_subjobs": "release",
			"worker_assignment": "release", "material_claims": "release",
			"target_building": "release_destroyed", "schedule": "release"}},
	{"cause": "supersession", "state_before": "live job merged or split (18.8)",
		"trigger": "merge/split supersedes this job ID",
		"fate": "tombstoned_with_successor", "performer": "18.8 identity owner",
		"resurrection": "never; successor carries the work under its own ID",
		"observable": "row replaced by successor row; stale actions refuse (18.6), never follow successor",
		"cleanup": {"selections": "release", "hauling_subjobs": "transfer_or_release_per_18.8",
			"worker_assignment": "release_or_transfer_per_18.8",
			"material_claims": "release_or_transfer_per_18.8",
			"target_building": "release_or_transfer_per_18.8",
			"schedule": "release_or_transfer_per_18.8"}},
]

static func row_for(cause: String) -> Dictionary:
	for r in CAUSES:
		if str(r["cause"]) == cause:
			return r
	return {}

## Terminate (or, for worker causes, unassign) a job fixture /
## live record, applying RELEASE_ORDER exactly. refs may carry
## worker/items/subjobs/building/selections dictionaries that
## are cleaned in place. Idempotent: a second termination of
## the same record refuses and releases nothing twice.
static func terminate(job: Dictionary, cause: String,
		refs: Dictionary = {}) -> Dictionary:
	var row := row_for(cause)
	if row.is_empty():
		return {"terminated": false, "reason": "unknown_cause",
			"released": []}
	if bool(job.get("terminated", false)):
		return {"terminated": false, "reason": "already_terminated",
			"released": []}
	var fate := str(row["fate"])
	var retained := fate == "job_retained_unassigned"
	var released: Array[String] = []
	for step in RELEASE_ORDER:
		match step:
			"selections":
				if retained:
					continue
				for s in refs.get("selections", []):
					if s is Dictionary and int(s.get(
							"selected_job_id", 0)) == int(job.get("id", 0)):
						s["selected_job_id"] = 0
				job["selected"] = false
			"hauling_subjobs":
				for sj in refs.get("subjobs", []):
					if sj is Dictionary:
						sj["terminated"] = true
						sj["assigned_id"] = 0
						sj["claimed_item_id"] = 0
				job["sub_job_ids"] = []
			"worker_assignment":
				var w: Dictionary = refs.get("worker", {})
				if not w.is_empty() and int(w.get("job_id", 0)) \
						== int(job.get("id", 0)):
					w["job_id"] = 0
					w["path"] = []
				job["assigned_id"] = 0
			"material_claims":
				for it in refs.get("items", []):
					if it is Dictionary and int(it.get(
							"claimed_by_job_id", 0)) == int(job.get("id", 0)):
						it["claimed_by_job_id"] = 0
				job["claimed_item_id"] = 0
				job["claimed_item_ids"] = []
			"target_building":
				if retained:
					continue
				var b: Dictionary = refs.get("building", {})
				if not b.is_empty() and int(b.get(
						"job_id", 0)) == int(job.get("id", 0)):
					b["job_id"] = 0
				job["building_id"] = 0
			"schedule":
				if retained:
					continue
				job["repeat"] = false
				job["schedule_id"] = 0
			"tombstone_slot":
				if retained:
					continue
				job["terminated"] = true
				job["identity_state"] = "tombstoned" \
					if fate.begins_with("tombstoned") else "completed"
		released.append(step)
	job["termination_cause"] = cause
	job["termination_fate"] = fate
	return {"terminated": not retained, "retained": retained,
		"cause": cause, "fate": fate, "released": released,
		"resurrection": str(row["resurrection"])}

## A reused slot starts clean: no worker, claim, sub-jobs,
## selection or schedule inherited (18.8 identity, 20.21
## tombstones cited). Fresh ID/generation are the caller's.
static func fresh_job(job_id: int, generation: int,
		jtype: String) -> Dictionary:
	return {"id": job_id, "generation": generation, "type": jtype,
		"assigned_id": 0, "claimed_item_id": 0,
		"claimed_item_ids": [], "sub_job_ids": [],
		"building_id": 0, "selected": false, "repeat": false,
		"schedule_id": 0, "terminated": false,
		"identity_state": "live"}

static func assert_clean(job: Dictionary) -> Array[String]:
	var bad: Array[String] = []
	if int(job.get("assigned_id", 0)) != 0:
		bad.append("inherited worker")
	if int(job.get("claimed_item_id", 0)) != 0 \
			or not (job.get("claimed_item_ids", []) as Array).is_empty():
		bad.append("inherited material claim")
	if not (job.get("sub_job_ids", []) as Array).is_empty():
		bad.append("inherited sub-jobs")
	if bool(job.get("selected", false)):
		bad.append("inherited selection")
	if bool(job.get("repeat", false)) \
			or int(job.get("schedule_id", 0)) != 0:
		bad.append("inherited schedule")
	if bool(job.get("terminated", false)):
		bad.append("born terminated")
	return bad

static func validate() -> Array[String]:
	var bad: Array[String] = []
	if CAUSES.size() != 7:
		bad.append("cause census != 7")
	var seen := {}
	for r in CAUSES:
		if seen.has(r["cause"]):
			bad.append("duplicate cause " + str(r["cause"]))
		seen[r["cause"]] = true
		for c in CLASSES:
			if not (r["cleanup"] as Dictionary).has(c):
				bad.append(str(r["cause"]) + " missing " + c)
		for k in ["state_before", "trigger", "fate", "performer",
				"resurrection", "observable"]:
			if str(r.get(k, "")).is_empty():
				bad.append(str(r["cause"]) + " missing " + k)
	if RELEASE_ORDER.size() != 7 \
			or RELEASE_ORDER[RELEASE_ORDER.size() - 1] != "tombstone_slot":
		bad.append("release order malformed")
	if RELEASE_ORDER.find("worker_assignment") \
			> RELEASE_ORDER.find("material_claims"):
		bad.append("material frees before worker detaches")
	if HAZARDS.size() != 3:
		bad.append("hazard rows != 3")
	return bad
