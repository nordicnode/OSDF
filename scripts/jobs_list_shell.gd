class_name JobsListShell
extends RefCounted
## Prompt 18 sole owner: jobs list shell. Anatomy/catalogue cited
## 18.1 (names verbatim via JobCancellationCatalogue, never
## paraphrased here); shared keys cited 17.1. Exact evidence:
## ref 26-job-list viewed decent-sized (cyan job / grey Inactive /
## white target, No Job grey rows, olive worker, footer v/z/b/m/x
## r/j/s/c), interface.txt [BIND:D_JOBLIST][KEY:j]. Priority and
## creation-source display are not shown on ref 26, so those fields
## mirror the queue internally behind VRF-18-verify-1..3; PARTIAL.
const JobDisclosureOwner = preload("res://scripts/job_disclosure.gd")
const BlockedFeedbackOwner = preload("res://scripts/blocked_job_feedback.gd")
const ArbitrationOwner = preload("res://scripts/blocked_job_arbitration.gd")
const InputRightsOwner = preload("res://scripts/job_input_rights.gd")
const ClaimStealingOwner = preload("res://scripts/claim_stealing.gd")
const VRF1 := "VRF-18-verify-1"
const VRF2 := "VRF-18-verify-2"
const VRF3 := "VRF-18-verify-3"
const FOOTER := ["v: View Unit", "z: Go to Unit", "b: Go to Bld",
	"m: Manager", "x: Remove Worker", "r: Set Job Repeat",
	"j: View Job", "s: Suspend Job", "c: Cancel Job"]
const SOURCES: Array[String] = ["designation", "workshop",
	"manager", "hauling", "construction", "system"]

static func ensure_fields(job: Dictionary) -> Dictionary:
	if not job.has("repeat"): job["repeat"] = false
	if not job.has("suspended"): job["suspended"] = false
	if not job.has("priority"): job["priority"] = 4
	if not job.has("source"):
		job["source"] = source_for(job)
	if not job.has("cancel_reason"): job["cancel_reason"] = ""
	return job

static func source_for(job: Dictionary) -> String:
	if int(job.get("work_order_id", 0)) > 0: return "manager"
	if int(job.get("building_id", 0)) > 0: return "workshop"
	var t := str(job.get("type", ""))
	if t.begins_with("haul") or t.begins_with("store"): return "hauling"
	if t.begins_with("build") or t.begins_with("construct"):
		return "construction"
	if t in ["mine", "channel", "chop", "smooth", "engrave",
			"fortify", "remove_construction", "gather"]:
		return "designation"
	return "system"

## Rows mirror the real queue: active jobs in queue order, then
## idle living dwarves as No Job rows (ref 26).
static func rows(sim) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var assigned := {}
	for j in sim.get_active_jobs():
		ensure_fields(j)
		# 18.5 disclosure gate: hidden/covert jobs unlisted on
		# every surface; counts see visible rows only.
		var probe: Dictionary = j.duplicate()
		if str(probe.get("job_class", "")) == "" and str(j["source"]) == "hauling":
			probe["job_class"] = "hauling"
		if not probe.has("target_discovered") and sim.get("world") != null:
			probe["target_discovered"] = sim.world.is_revealed(int(j.get("x", 0)), int(j.get("y", 0)), int(j.get("z", 0)))
		if not JobDisclosureOwner.is_listed(probe):
			continue
		var cid := int(j.get("assigned_id", 0))
		var unit: Dictionary = sim.get_creature_by_id(cid) if cid > 0 else {}
		if cid > 0: assigned[cid] = true
		var bf: Dictionary = BlockedFeedbackOwner.row_form(j, {"material_forbidden": bool(j.get("material_forbidden", false)), "material_unreachable": bool(j.get("material_unreachable", false)), "no_path": bool(j.get("no_path", false)), "eligible_workers": int(j.get("eligible_workers", 1))})
		# 18.11 arbitration fields from the sole owner.
		var arb: Dictionary = ArbitrationOwner.arbitrate(j, {"material_forbidden": bool(j.get("material_forbidden", false)), "material_unreachable": bool(j.get("material_unreachable", false)), "no_path": bool(j.get("no_path", false)), "eligible_workers": int(j.get("eligible_workers", 1)), "worker_burrow_blocked": bool(j.get("worker_burrow_blocked", false)), "worker_labour_blocked": bool(j.get("worker_labour_blocked", false)), "worker_path_failed": bool(j.get("worker_path_failed", false)), "blocked_retests": int(j.get("blocked_retests", 0))}, int(sim.tick))
		# 18.13 input-rights fields from the claimed item, if any.
		var claimed_item: Dictionary = sim.get_item_by_id(int(j.get("claimed_item_id", 0))) if int(j.get("claimed_item_id", 0)) > 0 else {}
		var input_class := InputRightsOwner.classify(claimed_item, int(j.get("id", 0))) if not claimed_item.is_empty() else ""
		out.append({"job": j, "unit": unit, "is_job": true,
			"input_class": input_class,
			"input_eligible": InputRightsOwner.is_eligible_input(claimed_item, j) if not claimed_item.is_empty() else true,
			"claim_class": ClaimStealingOwner.classify(claimed_item) if not claimed_item.is_empty() else "",
			"claim_system_verdict": ClaimStealingOwner.verdict(ClaimStealingOwner.classify(claimed_item), "system_preemption") if not claimed_item.is_empty() else "",
			"blocked_state": str(bf["state"]), "blocked_class": str(bf["class"]), "blocked_marker": str(bf["marker"]), "blocked_reason": str(bf["reason"]),
			"arbitration_verdict": str(arb["verdict"]), "arbitration_scope": str(arb["scope"]), "steal_lawful": bool(arb["steal_lawful"]), "retest_tick": int(arb["retest_tick"]),
			"name": JobCancellationCatalogue.get_job_display_name(j),
			"worker_id": cid, "source": str(j["source"]),
			"priority": int(j["priority"]),
			"building_id": int(j.get("building_id", 0)),
			"x": int(j.get("x", 0)), "y": int(j.get("y", 0)),
			"z": int(j.get("z", 0)),
			"suspended": bool(j["suspended"]),
			"cancel_reason": str(j["cancel_reason"])})
	for c in sim.creatures:
		if str(c.get("species", "")) != "dwarf" \
				or not bool(c.get("alive", true)):
			continue
		if assigned.has(int(c.get("id", 0))): continue
		out.append({"job": {}, "unit": c, "is_job": false,
			"name": "No Job", "worker_id": int(c.get("id", 0)),
			"source": "", "priority": 0, "building_id": 0,
			"x": int(c.get("x", 0)), "y": int(c.get("y", 0)),
			"z": int(c.get("z", 0)), "suspended": false,
			"cancel_reason": ""})
	return out

static func zoom_target(row: Dictionary) -> Vector3i:
	return Vector3i(int(row.get("x", 0)), int(row.get("y", 0)),
		int(row.get("z", 0)))

## Suspend/unsuspend: building jobs per spec; other jobs refuse
## here (17.1 shared-key path remains for list surfaces).
static func toggle_suspend(row: Dictionary) -> bool:
	if not bool(row.get("is_job", false)): return false
	var j: Dictionary = row["job"]
	if int(j.get("building_id", 0)) <= 0: return false
	ensure_fields(j)
	j["suspended"] = not bool(j["suspended"])
	row["suspended"] = bool(j["suspended"])
	return true

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FOOTER.size() != 9: errs.append("footer")
	if SOURCES.size() != 6: errs.append("sources")
	var j := ensure_fields({"type": "mine", "x": 1, "y": 2, "z": 3})
	if str(j["source"]) != "designation" or int(j["priority"]) != 4:
		errs.append("ensure")
	return errs
