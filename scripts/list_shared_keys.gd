class_name ListSharedKeys
extends RefCounted
## Prompt 17.1 sole owner: unit-list / job-list shared key set.
## Exact evidence refs 53-unit-list + 26-job-list (genuine 0.47.05):
## identical two-row footer v/z/b/m/x + r/j/s/c, unavailable verbs grey.
## Ref53 citizen No Job: v/z/m live, b/x/r/j/s/c grey.
## Ref26 inactive building job, no worker: b/j/s/c/m live, z/x/r grey,
## v olive (live form uncaptured, VRF-17.1-key-liveness).
## No typed search/sort/filter in either list (v50, not built).
const FOOTER := [["v","View Unit"],["z","Go to Unit"],["b","Go to Bld"],
	["m","Manager"],["x","Remove Worker"],["r","Set Job Repeat"],
	["j","View Job"],["s","Suspend Job"],["c","Cancel Job"]]
const KEYS := ["v","z","b","m","x","r","j","s","c"]
const VRF_LIVENESS := "VRF-17.1-key-liveness"
const VRF_SELECTION := "VRF-17.1-selection-memory"
const VRF_MIGRANT := "VRF-17.1-migrant-presence"
const VRF_ZLAND := "VRF-17.1-z-landing"

static func is_repeatable(j: Dictionary) -> bool:
	if j.is_empty(): return false
	if j.has("repeatable"): return bool(j["repeatable"])
	# Interim: workshop/building production jobs repeat; designation,
	# construction, planting and hauling jobs do not (ref26 r grey).
	var t := str(j.get("type", j.get("kind", "")))
	return int(j.get("building_id", 0)) > 0 and t in ["craft","workshop","produce","brew","cook","forge","make","work_order"]

static func context(unit: Dictionary, job: Dictionary) -> Dictionary:
	var dead := bool(unit.get("deceased", false)) or bool(unit.get("dead", false)) or bool(unit.get("missing", false)) or not bool(unit.get("alive", true))
	return {"has_unit": not unit.is_empty(), "unit_dead": dead,
		"has_job": not job.is_empty(),
		"has_building": int(job.get("building_id", 0)) > 0,
		"has_worker": int(job.get("assigned_id", 0)) > 0 or (not unit.is_empty() and not job.is_empty()),
		"repeatable": is_repeatable(job)}

static func availability(ctx: Dictionary) -> Dictionary:
	var hu := bool(ctx.get("has_unit", false))
	var hj := bool(ctx.get("has_job", false))
	return {
		# v live with living unit; dead/missing v grey captured 17.2;
		# interim also live on job rows (ref26 olive).
		"v": (hu and not bool(ctx.get("unit_dead", false))) or (hj and not hu),
		# z interim inert for dead/missing (VRF liveness), live living unit.
		"z": hu and not bool(ctx.get("unit_dead", false)),
		"b": hj and bool(ctx.get("has_building", false)),
		"m": true,
		"x": hj and bool(ctx.get("has_worker", false)),
		"r": hj and bool(ctx.get("repeatable", false)),
		"j": hj, "s": hj, "c": hj}

static func live(ctx: Dictionary, key: String) -> bool:
	return bool(availability(ctx).get(key, false))

## Job verbs shared by both lists; same dictionaries, so state is
## visible in the other list without a tick. c returns "cancel" for
## the sim cancellation owner; x keeps the job, frees the worker.
static func apply_job_verb(job: Dictionary, unit: Dictionary, verb: String) -> String:
	if job.is_empty(): return ""
	match verb:
		"toggle_repeat":
			if not is_repeatable(job): return ""
			job["repeat"] = not bool(job.get("repeat", false)); return "repeat"
		"toggle_suspend":
			job["suspended"] = not bool(job.get("suspended", false)); return "suspend"
		"remove_worker":
			if int(job.get("assigned_id", 0)) <= 0 and unit.is_empty(): return ""
			job["assigned_id"] = 0
			if not unit.is_empty():
				unit["job_id"] = 0; unit["state"] = "Idle"; unit["path"] = []
			return "removed"
		"cancel_job":
			return "cancel"
	return ""

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FOOTER.size() != 9 or KEYS.size() != 9: errs.append("footer size")
	var nojob := availability(context({"id":1,"alive":true}, {}))
	if not (nojob["v"] and nojob["z"] and nojob["m"]): errs.append("nojob live")
	if nojob["b"] or nojob["x"] or nojob["r"] or nojob["j"] or nojob["s"] or nojob["c"]: errs.append("nojob grey")
	return errs
